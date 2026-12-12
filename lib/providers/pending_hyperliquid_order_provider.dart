import 'package:kute/helpers/hyperliquid_error_message.dart';
// lib/providers/pending_hyperliquid_order_provider.dart
//
// Holds a Hyperliquid order intent while its margin travels from Dollars
// to Investing — the order slip stores the intent when the user confirms
// an order the venue cannot cover yet, the one-balance controller moves
// the shortfall, and the auto-fire watcher below fires the order the
// moment the account's available cash covers the margin. Mirrors
// pending_polymarket_bet_provider.dart + pending_bet_autofire.dart,
// folded into one file (the HL flow has no swap leg — a deposit credits
// perp USDC directly, so the state machine is smaller).
//
// Auto-fire consent rule (same as Polymarket's): only `awaitingBalance`
// fires — the state the slip sets AFTER the user explicitly confirmed
// the order and the funding was handed to the controller.
// `awaitingDeposit` (picker open) must NEVER auto-fire.
//
// Balance watching is a BOUNDED POLL (1 s for the first 30 s, then 4 s,
// 12 min ceiling) plus the rail's own `credited` stream, not a permanent
// ref.listen on hyperliquidWithdrawableProvider: the watcher is a
// non-autoDispose Provider bootstrapped by whatever UI surface reads it,
// and a build-time listen would pin the whole account stack (address
// derivation + API polling) alive for every user forever. The poll only
// runs while an intent is actually awaiting funds, and each tick reads a
// fresh account snapshot — exactly what PM's `_startAwaitPolling` does
// for swaps that settle off-screen.
//
// Step-up (Wallet Hardening Phase 1b.5, D-10): the order fires on the grant
// the user gave at confirm time (`requireFreshAuthGrant(autofireIntentId:
// kPendingHlOrderAutofireId)` on the slip), held 30 minutes in memory only
// and consumed against the exact order only while the session is
// unlocked. The same grant, extended with the dollars allowed to leave for
// the order (`kFundUsdLimit`), is what the rail's step-up hook honours for
// the funding leg. No grant (for example after a restart) or an expired
// one cancels the order and asks the user to confirm it again.
//
// Sizing: a market order may shrink to what actually arrived
// (`hypercoreMaxOrderUsd`) as long as its notional still meets the venue
// minimum; a limit, pro, TP/SL or reduce-only order is placed exactly as
// approved or not at all, and what arrived stays for the sweeper.
//
// Delivered is not usable: the rail's credit says Orchestra delivered,
// the account read is what the order can draw on. The order fires only
// once that read covers it (`HlReadiness.crediting` while the credit was
// said but the account does not show it), and a market order the venue
// still refuses for margin right after the credit is not final: it waits
// for the account again and is sent again under the same approval, a few
// times at most ([kHlNotReadyRetries]). Cash credited to spot for a perp
// order (or to perps for a spot buy) is usable: the order moves it under
// its own grant before it is placed (`_fundPerpAction`,
// `hlSpotBuyPerpTransferUsd`).

import 'dart:async';
import 'package:kute/constants/hyperliquid_constants.dart';
import 'package:kute/services/hyperliquid/hl_exposure_rule.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/hyperliquid/hl_failure_analytics.dart';
import 'package:kute/services/hyperliquid/hypercore_cash.dart';
import 'package:kute/services/hyperliquid/hypercore_dex_cash.dart';
import 'package:kute/services/hyperliquid/hl_sent_order_trace.dart';
import 'package:kute/services/hyperliquid/hyperliquid_onboarding_service.dart';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/require_fresh_auth.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/providers/auth_provider.dart' show sessionUnlockedProvider;
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/providers/placing_hyperliquid_order_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/services/hyperliquid/hyperliquid_exchange_service.dart'
    show
        HlOrderResult,
        hlScaleLegCloids,
        HyperliquidInsufficientMarginException,
        HyperliquidOrderNotPlacedException,
        HyperliquidOrderUnconfirmedException;
import 'package:kute/services/one_balance/committed_funds.dart'
    show committedFundsProvider;
import 'package:kute/services/one_balance/money_steps.dart' show MoneyPlace;
import 'package:kute/services/one_balance/funded_orders.dart'
    show FundedOrderRecord, FundedOrdersNotifier, fundedOrdersProvider;
import 'package:kute/services/one_balance/hyperliquid_move_rail.dart';
import 'package:kute/services/one_balance/hyperliquid_venue_funder.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/one_balance/venue_cash_released.dart';
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/standing_orders/standing_orders_provider.dart'
    show StandingHlApproval, standingOrdersProvider;
import 'package:kute/services/venue_analytics.dart';
import 'package:kute/services/tracking_service.dart';

export 'package:kute/services/hyperliquid/hl_sent_order_trace.dart'
    show HlSentOrderTrace, hlSentOrderTraceProvider, hlTraceOf;

enum PendingHlOrderStatus {
  /// Initial state. User sees the funding CTA; nothing committed yet.
  /// NEVER auto-fires.
  awaitingDeposit,

  /// Deposit initiated (permit signed / onramp kicked); waiting for the
  /// USDC to credit the perp clearinghouse.
  awaitingBalance,

  /// Funds arrived; submitting the order to the exchange.
  placing,

  /// Order submitted successfully — the overlay transitions to the
  /// order-placed state shortly.
  done,

  /// Submission (or the wait) failed. The overlay shows a retry CTA;
  /// any deposited funds stay on the user's exchange account.
  failed,

  /// The order went out and its answer never came, and the account could
  /// not be read well enough to say whether the exchange took it
  /// (`HyperliquidOrderUnconfirmedException`). Finished like [done] and
  /// [failed], but neither: the slip says the result is not confirmed
  /// (never that it failed) and keeps listening for the fill. Nothing is
  /// sent again, and the venue's cash is not released (an order may be
  /// using it).
  unconfirmed,
}

/// The exact notifier call the slip built for a queued order, so a funded
/// limit, pro, TP/SL or reduce-only order is placed exactly as approved.
/// [intentAt] and [placeAt] take the margin so a [resizable] market order
/// can shrink to what arrived; the others ignore it.
/// Where a queued order's money is, as the auto-fire checks it: not
/// arrived, delivered (the rail said so) but not yet showing in the
/// account the order draws on, or ready (set right before `placing`).
enum HlReadiness { waitingFunds, crediting, ready }

class PendingHlOrderPlacement {
  const PendingHlOrderPlacement({
    required this.intentAt,
    required this.placeAt,
    required this.resizable,
    this.cloid,
    this.scaleLegs,
  });

  final SensitiveIntent Function(double marginUsd) intentAt;
  final Future<HlOrderResult> Function(AuthGrant grant, double marginUsd)
      placeAt;

  /// Market orders only: may shrink to what arrived.
  final bool resizable;

  /// The client order id the slip's fill listener matches on.
  final String? cloid;

  /// A scale order's leg count: its legs carry the ids derived from the
  /// cloid sent ([hlScaleLegCloids]), never that cloid itself, so a send
  /// is looked up by them. Null for a single order.
  final int? scaleLegs;
}

/// The client order ids every send of the order first sent as
/// [firstCloid] carries on the venue: each send's own cloid
/// ([HlResendCloids]), or, for a scale order of [scaleLegs] legs, the legs'
/// ids derived from it.
@visibleForTesting
List<String> hlSentOrderCloids(String firstCloid, {int? scaleLegs}) => [
      for (final sent in HlResendCloids.all(firstCloid))
        ...(scaleLegs != null && scaleLegs >= 2
            ? hlScaleLegCloids(sent, scaleLegs)
            : [sent]),
    ];

/// What [trace] found of the order first sent as [firstCloid]: a scale
/// order of [scaleLegs] legs said "N of M" over every leg the account
/// shows ([hlScaleLegsFound]), as its own answer would say it, never one
/// leg standing for the ladder.
@visibleForTesting
HlOrderResult? hlSentOrderFound(HlSentOrderTrace trace, String firstCloid,
    {int? scaleLegs}) {
  final found = trace.found;
  if (found == null || scaleLegs == null || scaleLegs < 2) return found;
  return hlScaleLegsFound(found,
      matched: trace.matched,
      cloids: hlSentOrderCloids(firstCloid, scaleLegs: scaleLegs),
      legs: scaleLegs);
}

class PendingHlOrderIntent {
  final String coin;
  final HlMarketKind kind;

  /// Long/buy = true. Spot buys register as long.
  final bool isLong;
  final double marginUsd;

  /// 1 for spot.
  final int leverage;

  /// Cross ("shared balance") margin, as the order was approved. False for
  /// spot and for every isolated order.
  final bool isCross;

  /// The ticket sized this order under a setting it could not choose (a
  /// held position's, or resting orders'): it must still be in force when
  /// the order fires, else it is refused (never written fresh).
  final HlSettingSource? sizedUnder;
  final double slippagePct;

  /// The mid the user saw in the slip when they confirmed — display
  /// continuity for the overlay (the fire path re-reads the live mid).
  final double expectedPx;

  /// Tile label, e.g. 'BTC-PERP'.
  final String marketLabel;

  /// Analytics source ('market' | 'advisor' | …).
  final String? source;
  final PendingHlOrderStatus status;
  final String? errorMessage;

  /// When the user CONFIRMED this order in the slip. The auto-fire
  /// refuses intents older than [PendingHlOrderAutoFire.kMaxIntentAge]:
  /// a leveraged order placing itself hours/days after confirmation at
  /// a price the user never saw is a consent violation (review
  /// finding on the fiat bank-transfer rail, whose deposits settle in
  /// days) — stale intents ask for a fresh confirm instead.
  final DateTime createdAt;

  /// The market, when the slip handed it over (saves a list read).
  final HlMarket? market;

  /// The slip's own call, or null for the plain market order the
  /// auto-fire builds itself.
  final PendingHlOrderPlacement? placement;

  /// Dollars approved to leave the spending account for this order (the
  /// grant's [kFundUsdLimit]). Zero when the venue already held enough.
  final double fundUsd;

  /// The other venue's cash approved to go straight into the Investing
  /// account for this order (`VenueLimit.directLegs`: a cap per venue and
  /// the total), bound into the same one approval. Null when none.
  final Map<String, Object?>? directLegs;

  /// The Bitcoin → Dollars leg approved to top Dollars up before the
  /// funding move (`VenueLimit.fundBtc`, [BitcoinLegGrants.limit]), bound
  /// into the same one approval. Null when Dollars already covered it.
  final Map<String, Object?>? btcLeg;

  /// What the venue must hold for the order (margin with its headroom
  /// and fees). Zero means "the margin itself", as before funding.
  final double requiredUsd;

  /// The venue's available cash when the order was queued, and what the
  /// funding was sized to deliver: together they say when the money
  /// visibly arrived, which is when a market order may be resized.
  final double readyAtQueueUsd;
  final double arrivingUsd;

  /// market | limit | pro (analytics `order_kind`).
  final String orderKind;

  /// open | add | reduce | close | flip (perps), analytics only.
  final String? positionEffect;
  final String? entrySource;

  /// The funding move, once the controller sent it.
  final String? fundQuoteId;
  final String? fundOrderId;

  /// Milliseconds the slip spent quoting and funding, for the one
  /// `order_funding_completed` the auto-fire emits.
  final int quoteMs;
  final int fundMs;

  /// When the funding was handed over (the credit wait starts here).
  final DateTime? fundedAt;

  /// When the order started placing (the order timing starts here).
  final DateTime? placingAt;

  /// The margin the order was actually placed with (smaller than
  /// [marginUsd] when a market order was resized to what arrived).
  final double? placedMarginUsd;

  /// The venue's answer, once placed.
  final HlOrderResult? result;

  /// The account could not sign the one-time builder-fee approval before
  /// its first money landed (an account Hyperliquid has never seen cannot
  /// post a signed action): the auto-fire signs it once the funds are
  /// there, retried with backoff, before it places the order.
  final bool needsBuilderApproval;

  /// `bitcoin` for an order funded from the person's own bitcoin (its
  /// Dollars topped up by a Bitcoin leg first), else null.
  final String? fundingSource;

  /// The Bitcoin leg's sats left, and its dollars landed in Dollars.
  final DateTime? bitcoinSentAt;
  final DateTime? bitcoinLandedAt;

  /// Where the money behind the order is (see [HlReadiness]); null before
  /// the auto-fire checked it.
  final HlReadiness? readiness;

  /// The standing order this queued order is (standing_orders/): its
  /// approval is kept durably, so a restart places it once the money is
  /// counted. Null for an order held in memory only, as before.
  final String? standingOrderId;

  /// The funded-order record (`funded_orders.dart`) following this order,
  /// when the ticket queued it behind a funding move; null otherwise. Its
  /// outcome is read by that id once the order is cleared
  /// ([PendingHyperliquidOrderNotifier.settledFor]).
  final String? fundedRunId;

  PendingHlOrderIntent({
    required this.coin,
    required this.kind,
    required this.isLong,
    required this.marginUsd,
    required this.leverage,
    this.isCross = false,
    this.sizedUnder,
    required this.slippagePct,
    required this.expectedPx,
    required this.marketLabel,
    this.source,
    this.status = PendingHlOrderStatus.awaitingDeposit,
    this.errorMessage,
    DateTime? createdAt,
    this.market,
    this.placement,
    this.fundUsd = 0,
    this.directLegs,
    this.btcLeg,
    this.requiredUsd = 0,
    this.readyAtQueueUsd = 0,
    this.arrivingUsd = 0,
    this.orderKind = 'market',
    this.positionEffect,
    this.entrySource,
    this.fundQuoteId,
    this.fundOrderId,
    this.quoteMs = 0,
    this.fundMs = 0,
    this.fundedAt,
    this.placingAt,
    this.placedMarginUsd,
    this.result,
    this.needsBuilderApproval = false,
    this.fundingSource,
    this.bitcoinSentAt,
    this.bitcoinLandedAt,
    this.readiness,
    this.standingOrderId,
    this.fundedRunId,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Whether the auto-fire may shrink this order to what arrived.
  bool get resizable => placement?.resizable ?? (orderKind == 'market');

  PendingHlOrderIntent copyWith({
    PendingHlOrderStatus? status,
    String? errorMessage,
    String? fundQuoteId,
    String? fundOrderId,
    int? quoteMs,
    int? fundMs,
    DateTime? fundedAt,
    DateTime? placingAt,
    double? placedMarginUsd,
    HlOrderResult? result,
    String? fundingSource,
    DateTime? bitcoinSentAt,
    DateTime? bitcoinLandedAt,
    HlReadiness? readiness,
    String? standingOrderId,
    String? fundedRunId,
  }) {
    return PendingHlOrderIntent(
      coin: coin,
      kind: kind,
      isLong: isLong,
      marginUsd: marginUsd,
      leverage: leverage,
      isCross: isCross,
      sizedUnder: sizedUnder,
      slippagePct: slippagePct,
      expectedPx: expectedPx,
      marketLabel: marketLabel,
      source: source,
      status: status ?? this.status,
      errorMessage: errorMessage,
      createdAt: createdAt,
      market: market,
      placement: placement,
      fundUsd: fundUsd,
      directLegs: directLegs,
      btcLeg: btcLeg,
      requiredUsd: requiredUsd,
      readyAtQueueUsd: readyAtQueueUsd,
      arrivingUsd: arrivingUsd,
      orderKind: orderKind,
      positionEffect: positionEffect,
      entrySource: entrySource,
      fundQuoteId: fundQuoteId ?? this.fundQuoteId,
      fundOrderId: fundOrderId ?? this.fundOrderId,
      quoteMs: quoteMs ?? this.quoteMs,
      fundMs: fundMs ?? this.fundMs,
      fundedAt: fundedAt ?? this.fundedAt,
      placingAt: placingAt ?? this.placingAt,
      placedMarginUsd: placedMarginUsd ?? this.placedMarginUsd,
      result: result ?? this.result,
      needsBuilderApproval: needsBuilderApproval,
      fundingSource: fundingSource ?? this.fundingSource,
      bitcoinSentAt: bitcoinSentAt ?? this.bitcoinSentAt,
      bitcoinLandedAt: bitcoinLandedAt ?? this.bitcoinLandedAt,
      readiness: readiness ?? this.readiness,
      standingOrderId: standingOrderId ?? this.standingOrderId,
      fundedRunId: fundedRunId ?? this.fundedRunId,
    );
  }
}

class PendingHyperliquidOrderNotifier extends Notifier<PendingHlOrderIntent?> {
  @override
  PendingHlOrderIntent? build() => null;

  void setIntent(PendingHlOrderIntent intent) {
    state = intent;
    _settleIfTerminal();
  }

  void updateStatus(PendingHlOrderStatus status, {String? errorMessage}) {
    final current = state;
    if (current == null) return;
    state = current.copyWith(status: status, errorMessage: errorMessage);
    _settleIfTerminal();
  }

  void clear() {
    state = null;
  }

  /// The last few orders that finished (done, unconfirmed or failed), with
  /// when, newest last. A finished order is cleared at once
  /// ([_settleIfTerminal]), so a follower that attaches after that (the
  /// order placed while its funding move was still awaited) reads its
  /// outcome here instead of taking "cleared" for "not placed".
  final List<({PendingHlOrderIntent intent, DateTime at})> _settled = [];
  static const int _kSettledKept = 8;

  /// The finished order that belongs to the funded run [fundedRunId]: the
  /// one queued under that id, or, for an order queued without one (a
  /// chain that does not stamp it), one on [coin] that finished at or
  /// after [since] (the run's start: one live funded run per venue).
  /// Null when none did: the order was dropped unplaced, or has not
  /// finished.
  PendingHlOrderIntent? settledFor(String? fundedRunId,
      {DateTime? since, String? coin}) {
    for (final s in _settled.reversed) {
      final runId = s.intent.fundedRunId;
      if (runId != null) {
        if (runId == fundedRunId) return s.intent;
        continue;
      }
      if (since == null || s.at.isBefore(since)) continue;
      if (coin != null && s.intent.coin != coin) continue;
      return s.intent;
    }
    return null;
  }

  /// The auto-fire's latest look at the order's money (see
  /// [HlReadiness]). Status and message are kept.
  void setReadiness(HlReadiness readiness) {
    final current = state;
    if (current == null || current.readiness == readiness) return;
    state = current.copyWith(
        status: current.status,
        errorMessage: current.errorMessage,
        readiness: readiness);
  }

  /// Whether an order is queued behind its money or being placed right
  /// now: the one state that holds the venue's cash for it. A finished
  /// order (done or failed) never holds it.
  static bool isActive(PendingHlOrderIntent? intent) =>
      intent != null &&
      (intent.status == PendingHlOrderStatus.awaitingBalance ||
          intent.status == PendingHlOrderStatus.placing);

  /// Whether [intent] is an order the person already ACCEPTED and whose
  /// money is on its way, so a second funded order must be refused (one
  /// queued intent, one approval slot) instead of overwriting it: queued
  /// or placing ([isActive]), or held (`awaitingDeposit` with its funding)
  /// while an Investing funding chain is live ([runs]): a venue-cash or
  /// Bitcoin-funded order waits there while its legs run, and overwritten
  /// its chain lost its order after its money had moved.
  static bool blocksNewOrder(
          PendingHlOrderIntent? intent, List<FundedOrderRecord> runs) =>
      isActive(intent) ||
      (intent != null &&
          intent.status == PendingHlOrderStatus.awaitingDeposit &&
          intent.fundUsd > 0 &&
          FundedOrdersNotifier.activeOf(runs, OneBalanceVenue.investing) !=
              null);

  /// A done or failed order is reported to every listener (the slip shows
  /// its receipt or its message from that change) and then cleared, so
  /// nothing reads a finished order as one still holding the venue's cash
  /// (the sweeper, the next slip). A failure leaves whatever landed at the
  /// venue as its cash, released at once (`order_failed`).
  void _settleIfTerminal() {
    final current = state;
    if (current == null) return;
    if (current.status != PendingHlOrderStatus.done &&
        current.status != PendingHlOrderStatus.failed &&
        current.status != PendingHlOrderStatus.unconfirmed) {
      return;
    }
    final failed = current.status == PendingHlOrderStatus.failed;
    _settled.add((intent: current, at: FundedOrdersNotifier.clock()));
    if (_settled.length > _kSettledKept) _settled.removeAt(0);
    state = null;
    if (failed) {
      VenueCashReleased.emit(OneBalanceVenue.investing, 'order_failed');
    }
  }

  /// Queues [intent] behind its funding: the order is marked
  /// `awaitingBalance` (the one state the auto-fire places from), the
  /// controller moves exactly the approved [PendingHlOrderIntent.fundUsd]
  /// from Dollars under [grant] (the confirm-time autofire grant, which
  /// the rail's step-up hook honours), and the auto-fire places the order
  /// once the venue holds the money.
  ///
  /// A refusal, a Dollars shortfall or an error before any funds left
  /// clears the intent and the grant: nothing is queued, Dollars are
  /// untouched. A move the rail could not confirm either way
  /// ([OrderFundingUnconfirmed]) keeps the order queued and watched: the
  /// money may be on its way, and a retry must not fund it twice. A
  /// second order while one is queued or placing is refused
  /// ([kHlOrderQueuedReason]) with nothing changed. The outcome is
  /// returned for the slip to show. [fundedRunId] names the funded-order
  /// record following the order (its outcome is read by it).
  Future<OrderFundingOutcome> fundAndQueue(
    PendingHlOrderIntent intent, {
    required AuthGrant grant,
    required OrderFundingController controller,
    required double orderUsd,
    required double requiredUsd,
    required double readyUsd,
    void Function(OrderFundingStage)? onStage,
    double? fundUsd,
    bool continueJourney = false,
    String? fundedRunId,
  }) async {
    final current = state;
    if (isActive(current) ||
        (current != null &&
            !identical(current.placement, intent.placement) &&
            blocksNewOrder(current, ref.read(fundedOrdersProvider)))) {
      // One funded order at a time: the queued (or held) one's grant and
      // money are not this one's to take.
      return const OrderFundingRefused(kHlOrderQueuedReason);
    }
    // The exposure rule before any money moves: a funded order is new
    // exposure, so on a market held outside what the app offers (above its leverage, or cross while not offered), or whose
    // position cannot be read, nothing is queued and Dollars stay put.
    final exposure =
        ensureHlQueuedOrderExposure(ref.read(hlHeldPositionProvider), intent);
    if (exposure is Future<void>) await exposure;
    // The whole leverage decision too, on fresh reads, before any money
    // moves: an add at another setting than the held position's, a
    // setting that is gone, or resting orders at another (or an unread)
    // setting refuse here, not after Dollars crossed. Locked, the decision
    // is the old 1x isolated one and needs no read.
    final m = intent.market;
    if (intent.kind != HlMarketKind.spot &&
        m != null &&
        RuntimeCapabilitiesService.instance.hlLeverageUnlocked) {
      await ref.read(hlLeverageDecisionProvider)(m, intent);
    }
    // The watcher ([pendingHlOrderAutoFireProvider]) must be alive: the
    // slip reads it before calling, and every state change below reaches
    // its listener, so the first check runs as soon as the move is sent.
    state = intent.copyWith(
        status: PendingHlOrderStatus.awaitingBalance,
        fundedRunId: fundedRunId);
    final startedAt = DateTime.now();
    OrderFundingOutcome outcome;
    try {
      outcome = await controller.fundAndQueue(
        venue: OneBalanceVenue.investing,
        orderUsd: orderUsd,
        requiredUsd: requiredUsd,
        readyUsd: readyUsd,
        auth: UserGrantAuthorization(grant),
        onStage: onStage,
        // The amount the person approved, never a second sizing: the
        // grant's funding limit is exactly this figure. [fundUsd] is less
        // when other venue cash already went straight to the account.
        fundUsd: fundUsd ?? (intent.fundUsd > 0 ? intent.fundUsd : null),
        entrySource: intent.entrySource,
        keepUnconfirmed: true,
        continueJourney: continueJourney,
      );
    } catch (e) {
      _dropQueued(intent);
      rethrow;
    }
    final fundMs = DateTime.now().difference(startedAt).inMilliseconds;
    switch (outcome) {
      case OrderFundingFunded(:final move):
        final current = state;
        if (current != null && identical(current.placement, intent.placement)) {
          state = current.copyWith(
            fundQuoteId: move.quoteId,
            fundOrderId: move.orderId,
            fundMs: fundMs,
            fundedAt: PendingHlOrderAutoFire.clock(),
          );
          final registration = move.registration;
          if (registration != null && move.orderId == null) {
            unawaited(registration.then((id) {
              final s = state;
              if (id != null &&
                  s != null &&
                  identical(s.placement, intent.placement)) {
                state = s.copyWith(fundOrderId: id);
              }
            }));
          }
        }
      case OrderFundingNotNeeded():
      case OrderFundingUnconfirmed():
        // Unconfirmed: the order stays queued and the auto-fire keeps
        // watching the venue; the credit wait starts now.
        final current = state;
        if (current != null && identical(current.placement, intent.placement)) {
          state = current.copyWith(
              fundMs: fundMs, fundedAt: PendingHlOrderAutoFire.clock());
        }
      case OrderFundingRefused():
      case OrderFundingNeedsDollars():
        _dropQueued(intent);
    }
    return outcome;
  }

  /// Clears [intent] if it is still the queued one, with its grant.
  void _dropQueued(PendingHlOrderIntent intent) {
    final current = state;
    if (current != null && identical(current.placement, intent.placement)) {
      state = null;
    }
  }
}

/// The exposure rule (hl_exposure_rule.dart) for a queued Investing order,
/// at [marginUsd] (its approved margin by default) on [market] (its own by
/// default), under [limits] (what the app offers on that market NOW, at
/// fire time; RuntimeCapabilitiesService.hlLeverageLimitsFor by default).
/// A queued order is funded new exposure, never reduce-only, so it passes
/// only where the rule allows it as asked. Its own leverage and margin mode
/// are judged against the same limits first: one above what is offered now
/// (Advanced withdrawn since it was approved) is refused, never placed at
/// less. Throws [HlExposureRefusedException],
/// [LeverageCapExceededException] or [CrossMarginUnavailableException];
/// spot passes.
FutureOr<void> ensureHlQueuedOrderExposure(
  FutureOr<HlHeldPosition> Function(HlMarket market) heldPosition,
  PendingHlOrderIntent intent, {
  HlMarket? market,
  double? marginUsd,
  HlLeverageLimits Function(HlMarket market)? limits,
}) {
  if (intent.kind == HlMarketKind.spot) return null;
  final m = market ?? intent.market;
  if (m == null) {
    throw const HlExposureRefusedException(HlExposureRefusal.positionUnknown);
  }
  if (m.isSpot) return null;
  final offer = (limits ??
      RuntimeCapabilitiesService.instance.hlLeverageLimitsFor)(m);
  if (intent.leverage > offer.maxLeverage) {
    throw LeverageCapExceededException(offer.maxLeverage,
        marketMaximum: offer.unlocked);
  }
  if (intent.isCross && !offer.crossAllowed) {
    throw const CrossMarginUnavailableException();
  }
  final margin = marginUsd ?? intent.marginUsd;
  final px = intent.expectedPx > 0
      ? intent.expectedPx
      : (m.midPx > 0 ? m.midPx : m.markPx);
  final size = px > 0 ? margin * intent.leverage / px : 0.0;
  void judge(HlHeldPosition held) => hlExposureCheck(
        market: m,
        held: held,
        isBuy: intent.isLong,
        size: size,
        limits: offer,
      ).ensureAllows(sentReduceOnly: false);
  final held = heldPosition(m);
  // Known now (a loaded account): judged in this same turn.
  if (held is HlHeldPosition) {
    judge(held);
    return null;
  }
  return held.then(judge);
}

/// The full leverage decision for a queued order before it is funded
/// ([HyperliquidTradingNotifier.ensureLeverageDecision]). Throws.
final hlLeverageDecisionProvider =
    Provider<Future<void> Function(HlMarket market, PendingHlOrderIntent intent)>(
  (ref) => (market, intent) => ref
      .read(hyperliquidTradingProvider.notifier)
      .ensureLeverageDecision(market,
          isLong: intent.isLong,
          leverage: intent.leverage,
          isCross: intent.isCross ? true : null,
          sizedUnder: intent.sizedUnder),
);

/// [OrderFundingRefused.reason] for a funded order refused because
/// another one is still queued or placing.
const String kHlOrderQueuedReason = 'order_queued';

final pendingHyperliquidOrderProvider =
    NotifierProvider<PendingHyperliquidOrderNotifier, PendingHlOrderIntent?>(
  PendingHyperliquidOrderNotifier.new,
);

/// The autofire grant slot for the one pending Hyperliquid order (D-10).
const String kPendingHlOrderAutofireId = 'hyperliquid_pending_order';

/// The waits between the auto-fire's builder-fee approval attempts on a
/// first order: the venue accepts a signed action from a new account a
/// few seconds after its first money credits, rarely at once.
const List<Duration> kHlBuilderApprovalBackoff = [
  Duration(seconds: 2),
  Duration(seconds: 5),
  Duration(seconds: 10),
];

/// Signs the one-time builder-fee approval once the account holds money,
/// retried on [kHlBuilderApprovalBackoff]. True once approved (or nothing
/// is published to approve). Never throws. Overridden in tests.
final hlBuilderApprovalAfterFundingProvider =
    Provider<Future<bool> Function()>((ref) => () async {
          for (var attempt = 0;; attempt++) {
            try {
              await ref
                  .read(hyperliquidTradingProvider.notifier)
                  .approveBuilderAfterFunding();
              final walletId =
                  pickSpendingWallet(ref.read(settingsProvider))?.id;
              if (walletId != null &&
                  await HyperliquidOnboardingService.hasApprovedBuilderFee(
                      walletId)) {
                return true;
              }
            } catch (_) {
              // Retried below.
            }
            if (attempt >= kHlBuilderApprovalBackoff.length) return false;
            await Future<void>.delayed(kHlBuilderApprovalBackoff[attempt]);
          }
        });

/// How many times a market order is sent again after the venue refused
/// it for margin right after its money was credited.
const int kHlNotReadyRetries = 5;

/// The client order ids one queued order went out under: the first (the
/// slip's own), then a FRESH one for every send again. A cloid is never
/// reused, so a late answer to an earlier send can never be taken for the
/// new one. The slip's fill listener and its placement read through here.
abstract final class HlResendCloids {
  static final Map<String, List<String>> _next = {};

  /// The cloid the next send of the order first sent as [first] uses.
  static String current(String first) => _next[first]?.last ?? first;

  /// A fresh cloid for the next send of [first]'s order.
  static String renew(String first) {
    final next = newHlCloid();
    (_next[first] ??= []).add(next);
    return next;
  }

  /// Every cloid [first]'s order went out under.
  static List<String> all(String first) => [first, ...?_next[first]];

  /// Whether [cloid] is one of [first]'s order's.
  static bool owns(String first, String? cloid) =>
      cloid != null && all(first).contains(cloid);

  @visibleForTesting
  static void reset() => _next.clear();
}


/// The approval behind an order that waited for its money ran out (or the
/// order outlived its age): it asks to be confirmed again.
class _HlApprovalLapsed implements Exception {
  const _HlApprovalLapsed();
}

/// The order the auto-fire places for [intent] at [marginUsd]: the slip's
/// own call when it handed one over, else the plain market order.
SensitiveIntent pendingHlOrderPlacementIntent(
  PendingHlOrderIntent intent,
  HlMarket market, {
  required String walletId,
  double? marginUsd,
}) {
  final margin = marginUsd ?? intent.marginUsd;
  final placement = intent.placement;
  if (placement != null) return placement.intentAt(margin);
  return intent.kind == HlMarketKind.spot
      ? HlIntents.spotOrder(
          walletId: walletId,
          market: market,
          isBuy: intent.isLong,
          usd: margin,
          slippagePct: intent.slippagePct,
        )
      : HlIntents.openPosition(
          walletId: walletId,
          market: market,
          isLong: intent.isLong,
          marginUsd: margin,
          leverage: intent.leverage,
          slippagePct: intent.slippagePct,
          // Null for isolated: the binding an order approved before the
          // margin mode was carried had, so it still matches.
          isCross: intent.isCross ? true : null,
        );
}

/// The child grant for a queued order sent again after a margin refusal
/// right after its credit: bound to [placed], and only while [approved]
/// (the same order with its funding limits) stays inside what [parent]
/// (the confirm-time grant, consumed by the first send) approved. A
/// lapsed or revoked approval, or any drift, throws; nothing is signed.
AuthGrant hlAutofireRetryGrant(
    AuthGrant parent, SensitiveIntent approved, SensitiveIntent placed) {
  if (parent.revoked) throw const GrantRevoked();
  if (parent.isExpiredAt(AuthGrants.clock())) throw const GrantExpired();
  final drift = AuthGrants.driftError(parent.boundIntent, approved);
  if (drift != null) throw drift;
  return GrantGuard.chain(parent, placed);
}

/// What a queued order is approved for at confirm time (D-10): exactly the
/// order the autofire places (market, side, margin, leverage, slippage)
/// plus, when Dollars fund it, the most that may leave the spending
/// account for it ([kFundUsdLimit]) and where it goes ([kFundVenueLimit]),
/// and, when Bitcoin tops Dollars up first, that leg ([VenueLimit.fundBtc]).
/// The rail's step-up hook reads those two; the placement consumes the
/// grant against this same intent.
SensitiveIntent pendingHlOrderAutofireIntent(
  PendingHlOrderIntent intent,
  HlMarket market, {
  required String walletId,
  double? marginUsd,
}) {
  final order = pendingHlOrderPlacementIntent(intent, market,
      walletId: walletId, marginUsd: marginUsd);
  if (intent.fundUsd <= 0) return order;
  final legs = intent.directLegs;
  final btc = intent.btcLeg;
  return order.copyWith(limits: {
    ...order.limits,
    kFundUsdLimit: dollarsBaseUnits(intent.fundUsd),
    kFundVenueLimit: kFundVenueInvesting,
    if (legs != null) VenueLimit.directLegs: legs,
    if (btc != null) VenueLimit.fundBtc: btc,
  });
}

// ───────────────────────────── auto-fire ─────────────────────────────

/// Long-lived watcher that fires the pending order the moment perp USDC
/// covers the margin — even if the user dismissed the overlay. Bootstrap
/// it from the Hyperliquid screen (`ref.watch(pendingHlOrderAutoFireProvider)`);
/// once created it stays alive for the session.
final pendingHlOrderAutoFireProvider = Provider<PendingHlOrderAutoFire>((ref) {
  final svc = PendingHlOrderAutoFire(ref);
  ref.onDispose(svc.dispose);
  return svc;
});

class PendingHlOrderAutoFire {
  final Ref ref;
  bool _firing = false;

  Timer? _awaitPoll;
  DateTime? _awaitStart;
  StreamSubscription<void>? _credited;

  /// The rail said the queued order's move was credited: an account that
  /// does not show it yet is crediting, not still waiting.
  bool _creditSeen = false;

  /// See [PendingHlOrderIntent.createdAt] — intents older than this
  /// never auto-place.
  static const kMaxIntentAge = Duration(minutes: 30);

  /// Test seam: the clock the credit wait is timed by (the tick's
  /// cadence, the fresh-read window, the funding time).
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  /// The poll runs every second while the money is expected any moment,
  /// then settles to every four.
  static const Duration kAwaitFastInterval = Duration(seconds: 1);
  static const Duration kAwaitSlowInterval = Duration(seconds: 4);
  static const Duration kAwaitFastFor = Duration(seconds: 30);
  static const Duration kAwaitMaxWait = Duration(minutes: 12);

  /// The share of the sized arrival that must show before a market order
  /// is resized to what arrived: the money visibly landed, not a stale
  /// snapshot read a moment after the rail said it had.
  static const double kArrivedShare = 0.9;

  /// After a credit signal ([creditLanded]) whose first read did not show
  /// the money yet, the account is read again this long after the one
  /// before (1 s, then 2 s, then 4 s later): bounded, the regular poll
  /// carries on after them.
  static const List<Duration> kCreditFollowUps = [
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 4),
  ];

  /// The pending reads [creditLanded] scheduled.
  final List<Timer> _creditFollowUps = [];

  PendingHlOrderAutoFire(this.ref) {
    // Re-evaluate whenever the intent itself changes — a fresh setIntent
    // or a status flip to awaitingBalance should immediately check the
    // balance (the deposit might already have landed).
    ref.listen(pendingHyperliquidOrderProvider, (prev, next) {
      // A cleared order never fires: drop its confirm-time grant.
      if (next == null) {
        AuthGrantRegistry.instance.cancelAutofire(kPendingHlOrderAutofireId);
      }
      if (next == null || !PendingHyperliquidOrderNotifier.isActive(next)) {
        _creditSeen = false;
      }
      // The funding was just handed over: the second-by-second credit
      // watch starts NOW ([_scheduleTick]), not on whatever is left of a
      // four-second tick scheduled while the legs before it ran.
      if (next != null &&
          next.fundedAt != null &&
          prev?.fundedAt != next.fundedAt &&
          _awaitPoll != null) {
        _awaitPoll?.cancel();
        _scheduleTick();
      }
      unawaited(_maybeFire());
    });
    AuthGrantRegistry.instance.addAutofireExpiredListener(_onAutofireExpired);
    // The rail says a move was credited: read the account at once instead
    // of waiting for the next tick.
    try {
      _credited = ref
          .read(hyperliquidMoveRailProvider)
          .credited
          .listen((_) => creditLanded(source: HlCreditedBy.status));
    } catch (_) {
      // No rail bound (a test container): the poll alone watches.
    }
  }

  void dispose() {
    _stopAwaitPolling();
    _cancelCreditFollowUps();
    _credited?.cancel();
    _credited = null;
    AuthGrantRegistry.instance
        .removeAutofireExpiredListener(_onAutofireExpired);
  }

  /// Checks the balance now (the slip calls it once the funding was
  /// handed over). Safe to call at any time.
  Future<void> checkNow() => _maybeFire();

  bool get _awaiting =>
      ref.read(pendingHyperliquidOrderProvider)?.status ==
      PendingHlOrderStatus.awaitingBalance;

  /// A move into Investing was credited (Orchestra's status said its
  /// order delivered, or the rail said so): the account is read again
  /// now, not on its next poll, and the queued order fires on that read.
  /// While the order still cannot go, the account is read again a few
  /// times ([kCreditFollowUps]) in case the venue's read lags the credit.
  /// Without a queued order the read alone runs (the balances on screen).
  /// Safe to call at any time.
  void creditLanded({String source = HlCreditedBy.status}) {
    final awaiting = _awaiting;
    if (awaiting) _creditSeen = true;
    _readAgain(source: source);
    if (!awaiting) return;
    _cancelCreditFollowUps();
    var at = Duration.zero;
    for (final gap in kCreditFollowUps) {
      at += gap;
      _creditFollowUps.add(Timer(at, () {
        if (!_awaiting) return _cancelCreditFollowUps();
        _readAgain(source: source);
      }));
    }
  }

  /// The account's cash moved (a ledger update on the venue's socket):
  /// read it again now and fire the queued order on it. A [credited]
  /// update is the queued order's money landing (`userNonFundingLedgerUpdates`
  /// with a deposit or a transfer into the account): it is taken as the
  /// credit itself ([creditLanded]), so an account read that lags the
  /// ledger by a moment is read again 1, 2 and 4 s on instead of on the
  /// next poll tick (up to 4 s on after the first 30 s). Safe to call at
  /// any time.
  void accountMoved({bool credited = false}) {
    if (credited) {
      final intent = ref.read(pendingHyperliquidOrderProvider);
      final fundedAt = intent?.fundedAt;
      if (_awaiting && fundedAt != null) {
        OrderFundingJourney.instance.timing(
            OneBalanceVenue.investing,
            HlCreditTiming.fundedToLedgerPush,
            DateTime.now().difference(fundedAt).inMilliseconds);
      }
      return creditLanded(source: HlCreditedBy.ledgerPush);
    }
    _readAgain(source: HlCreditedBy.ledgerPush);
  }

  /// One fresh account read now (when something holds the account, or an
  /// order waits on it), and the queued order checked against it.
  void _readAgain({String source = HlCreditedBy.accountPoll}) {
    try {
      if (ref.exists(hyperliquidAccountProvider)) {
        ref.invalidate(hyperliquidAccountProvider);
      }
    } catch (_) {}
    if (_awaiting) unawaited(_maybeFire(source: source));
  }

  /// How long after funding the queued order's tick reads the account
  /// fresh ([HlAccountNotifier.freshRead]) instead of taking the cached
  /// snapshot; then today's cadence (the 4 s account poll).
  static const Duration kFreshReadFor = Duration(seconds: 30);

  /// Fresh reads asked and failed for the current order (`account_reads`,
  /// `account_read_errors` on its funding outcome).
  int _freshReads = 0;
  int _freshReadErrors = 0;
  DateTime? _freshCountedFor;

  bool _inFreshWindow(PendingHlOrderIntent intent) {
    final fundedAt = intent.fundedAt;
    return fundedAt != null && clock().difference(fundedAt) < kFreshReadFor;
  }

  /// The account as the queued order reads it: within [kFreshReadFor]
  /// after funding a FRESH read, one in flight at a time and shared with
  /// the ledger push and the account poll ([HlAccountReads]); otherwise
  /// the provider's snapshot, as before.
  ///
  /// `exact`: the figures are the venue's answer to a read made for this
  /// look and cover the whole account. Not so for the provider's held
  /// snapshot (as old as its last poll; an account holding only cash is
  /// not polled at all), for the last snapshot standing in while the
  /// fresh read backs off or fails, and for the light fresh read of an
  /// account with anything on a builder dex (that part is as the last
  /// full read saw it, up to 15 s old). An order is only PLACED on exact
  /// figures ([_maybeFire] reads the account in full first otherwise);
  /// waiting needs no more than these.
  Future<({HlAccountSnapshot snap, bool exact})> _readAccount(
      PendingHlOrderIntent intent, String source) async {
    if (!_inFreshWindow(intent) || !ref.exists(hyperliquidAccountProvider)) {
      // Not alive, or reading right now: the answer is its own read's.
      final reading = !ref.exists(hyperliquidAccountProvider) ||
          ref.read(hyperliquidAccountProvider).isLoading;
      final snap = await ref.read(hyperliquidAccountProvider.future);
      return (snap: snap, exact: reading);
    }
    if (_freshCountedFor != intent.fundedAt) {
      _freshCountedFor = intent.fundedAt;
      _freshReads = 0;
      _freshReadErrors = 0;
    }
    final read = await ref.read(hyperliquidAccountProvider.notifier).freshRead(
        reuse: source != HlCreditedBy.ledgerPush &&
            source != HlCreditedBy.status);
    if (read.sent) _freshReads++;
    if (read.failed) _freshReadErrors++;
    final journey = OrderFundingJourney.instance;
    journey.count(
        OneBalanceVenue.investing, HlCreditCount.accountReads, _freshReads);
    journey.count(OneBalanceVenue.investing, HlCreditCount.accountReadErrors,
        _freshReadErrors);
    return (
      snap: read.snap,
      exact: read.sent && !read.failed && read.snap.activeDexes.isEmpty,
    );
  }

  void _cancelCreditFollowUps() {
    for (final t in _creditFollowUps) {
      t.cancel();
    }
    _creditFollowUps.clear();
  }

  /// D-10: the confirm-time grant lapsed before the order could fire.
  void _onAutofireExpired(String intentId, String venue) {
    if (intentId != kPendingHlOrderAutofireId) return;
    _cancelForReconfirm(venue: venue);
  }

  /// Cancels the queued order with nothing placed and asks the user to
  /// confirm it again. [drift] means the order no longer matched the
  /// approval.
  void _cancelForReconfirm({
    String venue = IntentVenue.hyperliquid,
    String? placementId,
    bool drift = false,
  }) {
    final intent = ref.read(pendingHyperliquidOrderProvider);
    if (intent == null ||
        intent.status == PendingHlOrderStatus.done ||
        intent.status == PendingHlOrderStatus.failed ||
        intent.status == PendingHlOrderStatus.unconfirmed) {
      return;
    }
    _stopAwaitPolling();
    final l10n = l10nForLanguage(ref.read(settingsProvider).language);
    final msg = drift ? l10n.stepUpDetailsChanged : l10n.pendingIntentExpired;
    if (placementId != null) {
      ref
          .read(placingHyperliquidOrderProvider.notifier)
          .markFailed(placementId, msg);
    }
    _trackFundingFailed(intent,
        stage: 'order', reason: drift ? 'drift' : 'expired');
    ref
        .read(pendingHyperliquidOrderProvider.notifier)
        .updateStatus(PendingHlOrderStatus.failed, errorMessage: msg);
    if (!drift) {
      TrackingService.track('pending_intent_expired', params: {'venue': venue});
    }
  }

  /// Consumes the confirm-time grant against [approved] (the order with
  /// its funding limits) and returns it with the single-use grant the
  /// trading notifier takes, bound to [placed] (the bare order). Null when the
  /// order must not fire now: locked (it waits for the unlock), or no
  /// live grant or drift (cancelled, the user confirms again).
  ({AuthGrant parent, AuthGrant grant})? _autofireGrant(
      SensitiveIntent approved, SensitiveIntent placed,
      {String? placementId, StandingHlApproval? standing}) {
    try {
      final parent = AuthGrantRegistry.instance.consumeAutofire(
        kPendingHlOrderAutofireId,
        approved,
        session: ref.read(stepUpSessionStateProvider),
      );
      return (parent: parent, grant: GrantGuard.chain(parent, placed));
    } on GrantMissing {
      if (standing == null) {
        _cancelForReconfirm(placementId: placementId);
        return null;
      }
      // A standing order after a restart (standing_orders/): the approval
      // the person gave is kept durably. The order placed now must be
      // exactly what was approved (no drift at all); the grant is rebuilt
      // from it with the method of the original step-up, and the stored
      // approval is spent (one order per approval).
      if (!ref.read(sessionUnlockedProvider)) {
        if (placementId != null) {
          ref.read(placingHyperliquidOrderProvider.notifier).clear(placementId);
        }
        ref
            .read(pendingHyperliquidOrderProvider.notifier)
            .updateStatus(PendingHlOrderStatus.awaitingBalance);
        _startAwaitPolling();
        return null;
      }
      final drift = AuthGrants.driftError(standing.intent, approved);
      if (drift != null) {
        trackGrantFailure(drift, action: SensitiveAction.hlOrder);
        _cancelForReconfirm(placementId: placementId, drift: true);
        return null;
      }
      final parent = AuthGrants.issue(
          approved.copyWith(ttl: AuthGrants.defaultTtl),
          method: standing.method);
      AuthGrants.consume(parent, approved);
      final id = ref.read(pendingHyperliquidOrderProvider)?.standingOrderId;
      if (id != null) {
        unawaited(ref.read(standingOrdersProvider.notifier).approvalUsed(id));
      }
      return (parent: parent, grant: GrantGuard.chain(parent, placed));
    } on GrantSessionLocked {
      if (placementId != null) {
        ref.read(placingHyperliquidOrderProvider.notifier).clear(placementId);
      }
      ref
          .read(pendingHyperliquidOrderProvider.notifier)
          .updateStatus(PendingHlOrderStatus.awaitingBalance);
      _startAwaitPolling();
      return null;
    } on AuthGrantException catch (e) {
      trackGrantFailure(e, action: SensitiveAction.hlOrder);
      _cancelForReconfirm(placementId: placementId, drift: e is ReauthRequired);
      return null;
    }
  }

  /// The venue cash the order needs before it is placed as approved.
  static double requiredFor(PendingHlOrderIntent intent) =>
      intent.requiredUsd > 0 ? intent.requiredUsd : intent.marginUsd * 0.99;

  /// The margin the order goes out with for [withdrawable], or null while
  /// the money has not arrived: the approved margin once the account
  /// covers what the order needs; for a resizable market order whose
  /// funding has visibly landed, what the account can fund instead, as
  /// long as its notional still meets the venue minimum.
  static double? placeableMargin(
      PendingHlOrderIntent intent, double withdrawable) {
    if (withdrawable + 1e-6 >= requiredFor(intent)) return intent.marginUsd;
    if (!intent.resizable) return null;
    final arrived = intent.arrivingUsd > 0 &&
        withdrawable + 1e-6 >=
            intent.readyAtQueueUsd + intent.arrivingUsd * kArrivedShare;
    if (!arrived) return null;
    final lev = intent.kind == HlMarketKind.spot ? 1 : intent.leverage;
    final margin = hypercoreMaxOrderUsd(
      availableUsd: withdrawable,
      leverage: lev,
      slippagePct: intent.slippagePct,
    );
    if (margin <= 0 || margin >= intent.marginUsd) return null;
    if (margin * lev + 1e-9 < HyperliquidConstants.minOrderNotionalUsd) {
      return null;
    }
    return margin;
  }

  /// The account's cash the queued order may count as its own: perp
  /// withdrawable plus unheld spot USDC, less what a prediction accepted
  /// meanwhile is about to pull out of Investing (committed_funds.dart;
  /// the slip sized this order's move on the same net figure,
  /// `_hlReadyUsd`). Counted whole, the order placed at once on cash that
  /// was the bet's, whose leg then found no money.
  double _usableUsd(HlAccountSnapshot snap) {
    final cash = hypercoreAvailableUsdc(snap.withdrawable, snap.spotBalances);
    var held = 0.0;
    try {
      held = ref.read(committedFundsProvider.notifier).heldUsd(
          MoneyPlace.investing,
          exceptHeldOn: OneBalanceVenue.investing);
    } catch (_) {}
    if (!held.isFinite || held <= 0) return cash;
    return cash > held ? cash - held : 0;
  }

  Future<void> _maybeFire({String source = HlCreditedBy.accountPoll}) async {
    if (_firing) return;
    var intent = ref.read(pendingHyperliquidOrderProvider);
    if (intent == null) {
      _stopAwaitPolling();
      return;
    }
    // Only the post-confirm state fires (see consent rule in header).
    if (intent.status != PendingHlOrderStatus.awaitingBalance) {
      _stopAwaitPolling();
      return;
    }
    // Nothing signs behind the lock: keep polling so the first check
    // after unlock fires.
    if (!ref.read(sessionUnlockedProvider)) {
      _startAwaitPolling();
      return;
    }

    // Fresh withdrawable read. `.future` forces a fetch when the account
    // provider isn't currently alive, so an off-screen deposit is still
    // detected — the reason PM grew _startAwaitPolling in the first
    // place.
    double withdrawable = 0;
    try {
      final read = await _readAccount(intent, source);
      withdrawable = _usableUsd(read.snap);
      if (!read.exact && placeableMargin(intent, withdrawable) != null) {
        // The figures say the order can go, but they are not the venue's
        // answer for the whole account as of now (see [_readAccount]):
        // one full read first. Placed on money that had already left (a
        // builder dex's cash turned margin, cash moved since the last
        // poll), the order was refused for margin after the accept.
        withdrawable = 0;
        ref.invalidate(hyperliquidAccountProvider);
        withdrawable =
            _usableUsd(await ref.read(hyperliquidAccountProvider.future));
      }
    } catch (_) {
      // Transient read failure — the poll below retries.
    }
    // Two looks can share one read (the tick and a ledger push join the
    // same request): only the first that resumes may place; the other
    // finds the order firing, or no longer waiting, and stops.
    if (_firing) return;
    final still = ref.read(pendingHyperliquidOrderProvider);
    if (still == null ||
        !identical(still.placement, intent.placement) ||
        still.status != PendingHlOrderStatus.awaitingBalance) {
      return;
    }
    // The order as it is NOW, not the copy read before the wait: while
    // the read was out it may have gained its standing order's id, its
    // move's ids or its funding time. Placed from the old copy it lost
    // them: its standing order stayed "Placing" for good and was queued
    // again after a restart.
    intent = still;

    // The account must cover what the order needs (balances are
    // floating-point, so an epsilon keeps an "almost there" race out);
    // a market order whose funding landed short goes out smaller.
    final margin = placeableMargin(intent, withdrawable);
    if (margin == null) {
      ref.read(pendingHyperliquidOrderProvider.notifier).setReadiness(
          _creditSeen ? HlReadiness.crediting : HlReadiness.waitingFunds);
      _startAwaitPolling();
      return;
    }

    _stopAwaitPolling();
    // The account shows the order's money: when, and which read saw it.
    final fundedAt = intent.fundedAt;
    if (fundedAt != null) {
      final journey = OrderFundingJourney.instance;
      journey.timing(OneBalanceVenue.investing, HlCreditTiming.fundedToAccountShows,
          DateTime.now().difference(fundedAt).inMilliseconds);
      journey.creditedBy(OneBalanceVenue.investing, source);
    }
    // Consent staleness guard: only fire orders confirmed RECENTLY.
    // In-session flows (deposit sheet → funds land in minutes) pass;
    // a fiat bank-transfer continuation settling days later must NOT
    // place a leveraged position at then-current prices — clear the
    // intent and tell the user to reconfirm in the slip.
    if (DateTime.now().difference(intent.createdAt) > kMaxIntentAge) {
      _trackAutofireFailed('stale_intent', intent);
      _trackFundingFailed(intent, stage: 'order', reason: 'stale_intent');
      ref.read(pendingHyperliquidOrderProvider.notifier).updateStatus(
            PendingHlOrderStatus.failed,
            errorMessage: l10nForLanguage(ref.read(settingsProvider).language)
                .hlDepositArrivedPricesMoved,
          );
      return;
    }
    _firing = true;
    try {
      await _placeOrder(intent, margin);
    } catch (_) {
      // _placeOrder owns its error reporting; swallow so a throw doesn't
      // block subsequent attempts.
    } finally {
      _firing = false;
    }
  }

  Future<void> _placeOrder(PendingHlOrderIntent intent, double margin) async {
    final pending = ref.read(pendingHyperliquidOrderProvider.notifier);
    final placing = ref.read(placingHyperliquidOrderProvider.notifier);
    // D-10: never fire without the confirm-time grant (a restart drops it).
    // A standing order keeps its approval durably (standing_orders/): it
    // stands in for the grant after a restart.
    final standingId = intent.standingOrderId;
    final standingApproval = standingId == null
        ? null
        : await ref.read(standingOrdersProvider.notifier).approvalFor(standingId);
    if (!AuthGrantRegistry.instance
            .hasAutofireGrant(kPendingHlOrderAutofireId) &&
        standingApproval == null) {
      _cancelForReconfirm();
      return;
    }
    final placingAt = OrderFundingJourney.clock();
    DateTime? collateralReadyAt;
    DateTime? dexCreditStartedAt;
    pending.setIntent(intent.copyWith(
      status: PendingHlOrderStatus.placing,
      placingAt: placingAt,
      placedMarginUsd: margin,
      readiness: intent.market?.dex.isNotEmpty == true
          ? HlReadiness.crediting
          : HlReadiness.ready,
    ));

    // Re-use the slip's early-registered tile when present (markPlacing
    // is idempotent per coin+side) so the user sees one continuous tile.
    final placementId = placing.markPlacing(
      coin: intent.coin,
      marketLabel: intent.marketLabel,
      isLong: intent.isLong,
      marginUsd: margin,
      leverage: intent.leverage,
      sizeRequested: intent.expectedPx > 0
          ? margin * intent.leverage / intent.expectedPx
          : 0,
      cloid: intent.placement?.cloid,
    );

    try {
      final market = intent.market ?? await _resolveMarket(intent);
      if (market.dex.isEmpty) collateralReadyAt = placingAt;
      // The exposure rule again, before anything is signed: the market's
      // position may have changed while the money was on its way (a
      // position opened elsewhere at more leverage), and a standing order
      // resumed after a restart is placed by this path alone.
      await ensureHlQueuedOrderExposure(
          ref.read(hlHeldPositionProvider), intent,
          market: market, marginUsd: margin);
      if (intent.needsBuilderApproval) {
        // First order on a new account: the approval the slip could not
        // sign before the money landed. A failure is not final here: the
        // order path asks once more and names the obstacle if it stays.
        final approved =
            await ref.read(hlBuilderApprovalAfterFundingProvider)();
        TrackingService.track('hl_builder_fee_after_funding',
            params: {'approved': approved});
      }
      final walletId = pickSpendingWallet(ref.read(settingsProvider))?.id ?? '';
      // The consumed approval, kept for a send again after a margin
      // refusal right after the credit ([_waitAfterNotReady]).
      AuthGrant? approval;
      var notReady = 0;
      late HlOrderResult result;
      // The first send's cloid: the slip's own, or one of ours for the
      // plain market order. Every send again takes a fresh one.
      final firstCloid = intent.placement?.cloid ??
          (intent.placement == null ? newHlCloid() : null);
      while (true) {
        final approved = pendingHlOrderAutofireIntent(intent, market,
            walletId: walletId, marginUsd: margin);
        final placed = pendingHlOrderPlacementIntent(intent, market,
            walletId: walletId, marginUsd: margin);
        final AuthGrant grant;
        final parent = approval;
        if (parent == null) {
          final granted = _autofireGrant(approved, placed,
              placementId: placementId, standing: standingApproval);
          if (granted == null) return;
          approval = granted.parent;
          grant = granted.grant;
          VenueAnalytics.stage('hl', intent.coin, {
            'origin': intent.source ?? 'unknown',
            'entry_source': 'autofire',
            'funding_source': intent.fundingSource ??
                (intent.fundUsd > 0 ? 'dollars' : 'venue_balance'),
            'slippage_bps': VenueAnalytics.bps(intent.slippagePct),
            ..._standingAnalytics(intent),
          });
        } else {
          // Sent again: inside the same approval (no larger margin, the
          // same market, side and funding cap), never wider.
          grant = hlAutofireRetryGrant(parent, approved, placed);
        }
        try {
          result = await OwnDexReadiness.follow(
              () => _send(intent, market, grant, margin,
                  cloid: firstCloid == null
                      ? null
                      : HlResendCloids.current(firstCloid)), () {
            collateralReadyAt = OrderFundingJourney.clock();
            pending.setReadiness(HlReadiness.ready);
          }, waiting: () {
            dexCreditStartedAt = OrderFundingJourney.clock();
          });
          break;
        } catch (e) {
          // Without a cloid of its own the order cannot be told apart
          // from a send again: never sent twice.
          if (firstCloid == null) rethrow;
          // No answer from the venue (the POST timed out, the connection
          // broke): it may well have taken the order. Looked up before
          // anything is said, still `placing`: found, the order is done
          // as it stands; nowhere, it was not placed; unreadable, the
          // order ends `unconfirmed` (never failed). Never sent again.
          if (hlOrderOutcomeUnknown(e)) {
            // The trading notifier already looked an order it sent up for
            // the whole window before saying unconfirmed: one quick read
            // more. A raw "no answer" from anywhere else gets the whole
            // window here. Found is placed; nowhere for the window is not
            // placed; unreadable is unconfirmed, never failed.
            final looked = e is HyperliquidOrderUnconfirmedException;
            final trace = looked
                ? await _traceSent(firstCloid, market,
                    scaleLegs: intent.placement?.scaleLegs)
                : await hlReconcileSentOrder(ref.read(hlSentOrderTraceProvider),
                    hlSentOrderCloids(firstCloid,
                        scaleLegs: intent.placement?.scaleLegs),
                    market);
            final found = hlSentOrderFound(trace, firstCloid,
                scaleLegs: intent.placement?.scaleLegs);
            if (found != null) {
              result = found;
              break;
            }
            if (looked) rethrow;
            if (trace.known) throw HyperliquidOrderNotPlacedException(cause: e);
            throw HyperliquidOrderUnconfirmedException(cause: e);
          }
          final next =
              await _waitAfterNotReady(e, intent, approval, notReady++);
          if (next == null) rethrow;
          // Never twice: an earlier send that rested or filled after all
          // is followed instead; one that cannot be read is not resent.
          final trace = await _traceSent(firstCloid, market,
              scaleLegs: intent.placement?.scaleLegs);
          final found = hlSentOrderFound(trace, firstCloid,
              scaleLegs: intent.placement?.scaleLegs);
          if (found != null) {
            result = found;
            break;
          }
          if (!trace.known) rethrow;
          margin = next;
          final fresh = HlResendCloids.renew(firstCloid);
          placing.attachCloid(placementId, fresh);
        }
      }
      placing.markSucceeded(placementId);
      final current = ref.read(pendingHyperliquidOrderProvider) ?? intent;
      pending.setIntent(current.copyWith(
        status: PendingHlOrderStatus.done,
        result: result,
      ));
      _trackFundingCompleted(current,
          margin: margin,
          resized: margin < intent.marginUsd - 1e-9,
          placingAt: placingAt,
          collateralReadyAt: collateralReadyAt,
          dexCreditStartedAt: dexCreditStartedAt);
    } catch (e, st) {
      if (e is _HlApprovalLapsed) {
        _cancelForReconfirm(placementId: placementId);
        return;
      }
      if (e is HyperliquidOrderUnconfirmedException) {
        // Sent, looked up, and still nobody can say: never "failed". The
        // tile keeps confirming, the slip says the result is unconfirmed
        // and keeps listening for the fill (hl_order_outcome_reconciled
        // carries the lookup).
        placing.markConfirming(placementId);
        pending.updateStatus(
          PendingHlOrderStatus.unconfirmed,
          errorMessage: l10nForLanguage(ref.read(settingsProvider).language)
              .investingSubmissionUnknown,
        );
        return;
      }
      _trackAutofireFailed('error', intent, error: e);
      _trackFundingFailed(intent,
          stage: e is OwnDexCreditPending ? 'credit' : 'order',
          error: e,
          startedBy: placingAt,
          reason: e is OwnDexCreditPending ? 'dex_credit_pending' : null,
          extra: {
            if (dexCreditStartedAt != null)
              'ms_dex_credit': OrderFundingJourney.clock()
                  .difference(dexCreditStartedAt!)
                  .inMilliseconds
                  .clamp(0, 1 << 31),
          });
      TrackingService.hyperliquidOrderFailed(
        coin: intent.coin,
        reason: TrackingService.errorCategory(e),
        action: 'open',
        orderType: intent.orderKind,
        isBuy: intent.isLong,
        notionalUsd: margin * intent.leverage,
        leverage: intent.leverage,
        walletKind: 'hot',
        stackTrace: st,
        extra: {
          'origin': intent.source ?? 'unknown',
          'entry_source': 'autofire',
          ...hlFailureParams(e),
          ..._standingAnalytics(intent),
        },
      );
      // A funded order's stop says where the money is in its own line
      // (fundedStopLine): the refusal's own words only, never twice.
      final message = hlTradeErrorMessage(
          l10nForLanguage(ref.read(settingsProvider).language),
          e is HlRefusedAfterFunding ? e.cause : e);
      placing.markFailed(placementId, message);
      pending.updateStatus(
        PendingHlOrderStatus.failed,
        errorMessage: message,
      );
    }
  }

  /// Places [intent]'s order at [margin] under [grant]: the slip's own
  /// call (which reads its current cloid through [HlResendCloids]), else
  /// the plain market order under [cloid].
  Future<HlOrderResult> _send(PendingHlOrderIntent intent, HlMarket market,
      AuthGrant grant, double margin,
      {String? cloid}) {
    final placement = intent.placement;
    if (placement != null) return placement.placeAt(grant, margin);
    final trading = ref.read(hyperliquidTradingProvider.notifier);
    if (intent.kind == HlMarketKind.spot) {
      return trading.placeSpotOrder(
        market: market,
        isBuy: intent.isLong,
        usd: margin,
        slippagePct: intent.slippagePct,
        source: 'autofire',
        cloid: cloid,
        grant: grant,
      );
    }
    return trading.openPosition(
      market: market,
      isLong: intent.isLong,
      marginUsd: margin,
      leverage: intent.leverage,
      isCross: intent.isCross ? true : null,
      sizedUnder: intent.sizedUnder,
      slippagePct: intent.slippagePct,
      source: 'autofire',
      cloid: cloid,
      grant: grant,
    );
  }

  /// Every earlier send of the order first sent as [firstCloid], looked up
  /// (three reads at most, a second apart, before giving up as unknown).
  Future<HlSentOrderTrace> _traceSent(String firstCloid, HlMarket market,
          {int? scaleLegs}) =>
      hlTraceSentOrder(ref.read(hlSentOrderTraceProvider),
          hlSentOrderCloids(firstCloid, scaleLegs: scaleLegs), market,
          every: kAwaitFastInterval);

  /// After [e]: a market order the venue refused for margin right after
  /// its money was credited (nothing was placed; the account the order
  /// draws on had not caught up) is not final. Waits, the order still
  /// `placing`, until a fresh account read covers it again (read every
  /// [kAwaitFastInterval]), and returns the margin to send it again with
  /// (never more than approved). At most [kHlNotReadyRetries] times; only
  /// a resizable (single, plain market) order, so nothing that may have
  /// partly gone through is ever sent twice. Null leaves [e] to the
  /// failure path; an approval that ran out meanwhile throws
  /// [_HlApprovalLapsed].
  Future<double?> _waitAfterNotReady(Object e, PendingHlOrderIntent intent,
      AuthGrant? approval, int attempt) async {
    if (e is! HyperliquidInsufficientMarginException ||
        !intent.resizable ||
        approval == null ||
        attempt >= kHlNotReadyRetries) {
      return null;
    }
    final pending = ref.read(pendingHyperliquidOrderProvider.notifier);
    pending.setReadiness(HlReadiness.crediting);
    final until = DateTime.now().add(kAwaitMaxWait);
    while (true) {
      await Future<void>.delayed(kAwaitFastInterval);
      if (approval.revoked ||
          approval.isExpiredAt(AuthGrants.clock()) ||
          DateTime.now().difference(intent.createdAt) > kMaxIntentAge) {
        throw const _HlApprovalLapsed();
      }
      final now = ref.read(pendingHyperliquidOrderProvider);
      if (now == null ||
          now.status != PendingHlOrderStatus.placing ||
          DateTime.now().isAfter(until)) {
        return null;
      }
      // Nothing signs behind the lock: the wait goes on.
      if (!ref.read(sessionUnlockedProvider)) continue;
      ref.invalidate(hyperliquidAccountProvider);
      double available;
      try {
        final snap = await ref.read(hyperliquidAccountProvider.future);
        available = _usableUsd(snap);
      } catch (_) {
        continue;
      }
      final margin = placeableMargin(intent, available);
      if (margin != null) {
        pending.setReadiness(intent.market?.dex.isNotEmpty == true
            ? HlReadiness.crediting
            : HlReadiness.ready);
        return margin;
      }
    }
  }

  /// A standing order's figures on its outcome: how long from the accept,
  /// how many orders were sent for it. Exact, nothing identifying.
  Map<String, Object> _standingAnalytics(PendingHlOrderIntent intent) {
    final id = intent.standingOrderId;
    if (id == null) return const {};
    final record = ref.read(standingOrdersProvider.notifier).byId(id);
    return {
      'standing_order': true,
      'wait_ms': DateTime.now().difference(intent.createdAt).inMilliseconds,
      'attempts': record?.attempts ?? 1,
    };
  }

  /// A confirmed pending order that did not fire. No amounts or ids.
  void _trackAutofireFailed(String reason, PendingHlOrderIntent intent,
      {Object? error}) {
    TrackingService.track('hyperliquid_autofire_failed', params: {
      'reason': reason,
      'kind': intent.kind.name,
      'coin': intent.coin,
      if (error != null) 'error_category': TrackingService.errorCategory(error),
    });
  }

  /// The one `order_funding_completed` for an order Dollars funded: the
  /// whole journey's timings, and whether it went out smaller.
  void _trackFundingCompleted(PendingHlOrderIntent intent,
      {required double margin,
      required bool resized,
      required DateTime placingAt,
      DateTime? collateralReadyAt,
      DateTime? dexCreditStartedAt}) {
    final journey = OrderFundingJourney.instance;
    final journeyFund =
        journey.fundUsdOf(OneBalanceVenue.investing, startedBy: placingAt);
    if (intent.fundUsd <= 0 && journeyFund == null) return;
    final now = OrderFundingJourney.clock();
    final fundedAt = intent.fundedAt;
    final readyAt = collateralReadyAt ??
        (intent.market?.dex.isNotEmpty == true ? null : placingAt);
    final creditMs = fundedAt != null && readyAt != null
        ? readyAt.difference(fundedAt).inMilliseconds.clamp(0, 1 << 31)
        : null;
    final orderMs = readyAt != null
        ? now.difference(readyAt).inMilliseconds.clamp(0, 1 << 31)
        : null;
    final dexCreditMs = dexCreditStartedAt != null && readyAt != null
        ? readyAt.difference(dexCreditStartedAt).inMilliseconds.clamp(0, 1 << 31)
        : null;
    TrackingService.track('order_funding_completed', params: {
      'venue': 'hyperliquid',
      'fund_usd': intent.fundUsd > 0 ? intent.fundUsd : journeyFund!,
      'amount_usd': margin,
      'ms_quote': intent.quoteMs,
      'ms_fund': intent.fundMs,
      if (creditMs != null) 'ms_credit': creditMs,
      if (orderMs != null) 'ms_order': orderMs,
      if (dexCreditMs != null) 'ms_dex_credit': dexCreditMs,
      // Where the seconds went, one exact figure per leg
      // ([OrderFundingJourney.legsBreakdown]).
      'legs': OrderFundingJourney.legsBreakdown(
        quoteMs: intent.quoteMs,
        fundMs: intent.fundMs,
        creditMs: creditMs,
        orderMs: orderMs,
        extra: {if (dexCreditMs != null) OrderFundingLeg.dexCredit: dexCreditMs},
      ),
      'duration_ms': now.difference(intent.createdAt).inMilliseconds,
      'resized': resized,
      'order_kind': intent.orderKind,
      if (intent.positionEffect != null)
        'position_effect': intent.positionEffect!,
      if (intent.fundingSource != null) 'funding_source': intent.fundingSource!,
      ...OrderFundingJourney.bitcoinTimings(
        sentAt: intent.bitcoinSentAt,
        landedAt: intent.bitcoinLandedAt,
        creditedAt: intent.fundingSource == null ? null : readyAt,
        placedAt: intent.fundingSource == null ? null : now,
      ),
      ...journey.takeOutcomeParams(OneBalanceVenue.investing,
          startedBy: placingAt),
    });
  }

  /// `order_funding_failed` for an order Dollars funded that stopped
  /// after the money left: at the credit wait or at the placement.
  void _trackFundingFailed(PendingHlOrderIntent intent,
      {required String stage,
      Object? error,
      String? reason,
      DateTime? startedBy,
      Map<String, Object> extra = const {}}) {
    final journey = OrderFundingJourney.instance;
    final bound = startedBy ?? intent.placingAt;
    final journeyFund =
        journey.fundUsdOf(OneBalanceVenue.investing, startedBy: bound);
    if (intent.fundUsd <= 0 && journeyFund == null) return;
    TrackingService.track('order_funding_failed', params: {
      'venue': 'hyperliquid',
      'fund_usd': intent.fundUsd > 0 ? intent.fundUsd : journeyFund!,
      'stage': stage,
      'error_category': reason ?? TrackingService.errorCategory(error),
      'duration_ms': DateTime.now().difference(intent.createdAt).inMilliseconds,
      'order_kind': intent.orderKind,
      if (intent.fundingSource != null) 'funding_source': intent.fundingSource!,
      ...journey.takeOutcomeParams(OneBalanceVenue.investing, startedBy: bound),
      ...extra,
    });
  }

  Future<HlMarket> _resolveMarket(PendingHlOrderIntent intent) async {
    final markets = intent.kind == HlMarketKind.spot
        ? await ref.read(hyperliquidSpotMarketsProvider.future)
        : await ref.read(hyperliquidPerpMarketsProvider.future);
    for (final m in markets) {
      if (m.coin == intent.coin) return m;
    }
    throw StateError('Unknown Hyperliquid market: ${intent.coin}');
  }

  /// Begin (or keep) the bounded balance poll while a deposit is in
  /// flight: every second at first and for [kFreshReadFor] after the
  /// funding was handed over, every four seconds otherwise. Idempotent — repeated _maybeFire calls won't stack
  /// timers.
  void _startAwaitPolling() {
    if (_awaitPoll != null) return;
    _awaitStart = clock();
    _scheduleTick();
  }

  void _scheduleTick() {
    final start = _awaitStart;
    if (start == null) return;
    final elapsed = clock().difference(start);
    // Fast from the start of the wait, and again for the fresh-read
    // window after the funding was handed over: the order is queued from
    // the accept, so a funding that took its time (a Bitcoin leg first, a
    // slow quote) used to leave the money only after the fast phase had
    // run out, and its credit was then looked for every four seconds.
    final intent = ref.read(pendingHyperliquidOrderProvider);
    final fast = elapsed < kAwaitFastFor ||
        (intent != null && _inFreshWindow(intent));
    _awaitPoll =
        Timer(fast ? kAwaitFastInterval : kAwaitSlowInterval, _onTick);
  }

  void _onTick() {
    _awaitPoll = null;
    final intent = ref.read(pendingHyperliquidOrderProvider);
    if (intent == null ||
        intent.status != PendingHlOrderStatus.awaitingBalance) {
      _stopAwaitPolling();
      return;
    }
    // Give up after a sane ceiling so a never-arriving deposit doesn't
    // poll forever. The funds are safe on the exchange account
    // regardless (the sweeper brings them home); surface an actionable
    // failure so the user can retry (instant once the USDC is there).
    final start = _awaitStart;
    if (start != null && clock().difference(start) > kAwaitMaxWait) {
      _stopAwaitPolling();
      _trackAutofireFailed('funds_timeout', intent);
      _trackFundingFailed(intent, stage: 'credit', reason: 'timeout');
      ref.read(pendingHyperliquidOrderProvider.notifier).updateStatus(
            PendingHlOrderStatus.failed,
            errorMessage: l10nForLanguage(ref.read(settingsProvider).language)
                .hlFundsTimeout,
          );
      return;
    }
    _scheduleTick();
    unawaited(_maybeFire(
        source: _inFreshWindow(intent)
            ? HlCreditedBy.freshRead
            : HlCreditedBy.accountPoll));
  }

  void _stopAwaitPolling() {
    _awaitPoll?.cancel();
    _awaitPoll = null;
    _awaitStart = null;
    _cancelCreditFollowUps();
  }
}

/// Which read showed a queued Investing order's credit (`credited_by` on
/// its funding outcome): the venue's websocket ledger push, Orchestra's
/// status (the rail's credit), the autofire's fresh 1 s read in the first
/// 30 s after funding, or the account's own poll / snapshot.
abstract final class HlCreditedBy {
  static const String ledgerPush = 'ledger_push';
  static const String status = 'status';
  static const String freshRead = 'fresh_read';
  static const String accountPoll = 'account_poll';
}

/// The exact credit timings of a funded Investing order (milliseconds).
abstract final class HlCreditTiming {
  static const String fundedToLedgerPush = 'ms_funded_to_ledger_push';
  static const String fundedToAccountShows = 'ms_funded_to_account_shows';
}

/// The funded Investing order's fresh account reads, and the failed ones.
abstract final class HlCreditCount {
  static const String accountReads = 'account_reads';
  static const String accountReadErrors = 'account_read_errors';
}
