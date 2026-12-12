// lib/services/standing_orders/standing_orders_provider.dart
//
// The standing orders of the spending wallet (standing_order.dart), kept
// durably and driven by the venues' own queued-order machinery:
//
//  * ACCEPT. The moment a funded prediction or Investing order is queued
//    behind its money (`awaitingBalance`, the state the slips set right
//    after the one Face ID), a standing order is created here. For a
//    prediction the CLOB order is SIGNED NOW under that approval (a child
//    grant chained from the autofire grant, consumed against exactly this
//    order; `PmGrants.consumeOrder` as `placeOrder` does) and the signed
//    bytes go to secure storage: no new approval is ever asked, and the
//    signed limit is the price bound. For an Investing order the exact
//    approved intent goes to secure storage and the action is signed when
//    it is posted (the nonce window would allow a pre-signed action, the
//    live mid does not: see the report). The queued intent is marked with
//    the standing order's id, so the autofires post the stored order and
//    never sign a second one.
//  * MIRROR. The pending providers' statuses map onto the standing states
//    ([standingStateForBet], [standingStateForHlOrder]); every change is
//    persisted and published to [StandingOrderProgress].
//  * CANCEL. Before posting only: the queued intent is cleared (which drops
//    its grant), the secret deleted, the money already moved left on the
//    venue, available.
//  * NOT PLACED, KEPT (founder, 8 December 2026: "tried to place and it
//    failed. it should show in the overview the failed prediction"). An
//    order whose funding stopped is kept on record as failed, with what
//    it was (the market, the side, the stake), so the Overview's card can
//    stay in its slot saying so and open its ticket again
//    (dollars_activity_tab.dart, standing_order_slips.dart). One stopped
//    before any of its money moved is kept QUIETLY ([_dropped]): no toast,
//    its ticket's own notice is the only word, as before, where it used to
//    be taken off the list. A prediction approved whose funding stopped
//    before it was ever queued behind its money (so it never had a record)
//    is given one then, failed, quietly too ([_keepUnqueuedBet]). A kept
//    failure is never resumed, signs nothing and moves nothing; whether a
//    card is shown for it is the ticket's to say (its stop), never this
//    list's.
//  * RESUME. On start and on unlock: the wallet's records are loaded; one
//    past its life is settled as expired; one that was posting is looked
//    up at the venue by its hash (and the order guard reconciles its own
//    journal before anything is posted again); one still waiting for its
//    money is queued again with its id, and the autofire posts the stored
//    order when the venue counts the money. An Investing order is queued
//    on the very market it was approved on, found by its position coin (a
//    builder dex's "xyz:NVDA", never the first "NVDA" listed); one kept
//    before that coin was, whose ticker more than one dex lists, or whose
//    market is gone, is settled as not resumable, never placed on a guess.
//  * NOTHING STAYS "PLACING" ONCE THE VENUE HAS THE ORDER (founder, 11
//    November 2026, on 2.2.0 (109): a placed Bitcoin short kept its
//    ticket, Sal's "Placing your investment" and the Overview's "Placing"
//    while the Portfolio already listed it). An Investing order that left
//    for the venue with no end known here (its answer never came, came
//    with no fill, or was lost with a restart) is read from the account's
//    fills ([standingHlPlacedBy]: its coin, its side, after its accept):
//    its fill is placed (Sal's "Order placed"), none is over quietly (the
//    toast and its slip go), never "not placed" and never resumed. A limit
//    resting on the book is said once, calmly ([restedInvesting]). The
//    Overview settles the same way from the fills it already shows
//    ([settleInvestingFromFills]). An order over quietly is never written
//    back by a save still on its way ([_save]) nor loaded again.
//    A prediction likewise (founder, 12 November 2026, on 2.2.0 (110): a
//    live game's bet "got stuck here at placing"): looked up by the
//    venue's own id for it ([noteVenueOrderId]) and read beside the
//    account's own trades of it ([standingPmPlacedBy]); a trade of its own
//    is placed; past the last look one the venue does not know with no
//    trade is not placed (its money in Predictions), one still held is
//    over quietly ([_settleSent]).
//
// Analytics (exact amounts, never ids or text): `standing_order_created`,
// `standing_order_resumed`, `standing_order_cancelled`; the venues' own
// `polymarket_bet_*` / `hyperliquid_order_*` keep their names and carry
// `wait_ms` for a standing order (the autofires add it).

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/services/hyperliquid/hl_exposure_rule.dart'
    show HlSettingSource;
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/l10n.dart' show l10nForLanguage;
import 'package:kute/models/hyperliquid_market.dart'
    show HlFill, HlMarket, HlMarketKind;
import 'package:kute/providers/hyperliquid_account_provider.dart'
    show hyperliquidAddressProvider;
import 'package:kute/providers/hyperliquid_markets_provider.dart'
    show
        hyperliquidPerpMarketsProvider,
        hyperliquidSpotMarketsProvider,
        hyperliquidTradingModelProvider;
import 'package:kute/services/hyperliquid/hyperliquid_exchange_service.dart'
    show HlOrderResultKind;
import 'package:kute/providers/pending_bet_autofire.dart'
    show kPendingBetAutofireId, pendingBetAutoFireProvider, polymarketFundedWorstPrice;
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/services/one_balance/funded_orders.dart'
    show
        FundedMoneyAt,
        FundedOrderRecord,
        FundedOrderStage,
        fundedOrdersProvider;
import 'package:kute/services/one_balance/money_steps.dart'
    show MoneyStepKind, MoneyStepStatus;
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/one_balance/order_funding.dart'
    show OrderFundingJourney;
import 'package:kute/services/one_balance/prediction_funding_ledger.dart';
import 'package:kute/services/polymarket/market_buy_quote.dart'
    show PolymarketOrderPlan;
import 'package:kute/services/polymarket/market_terms_store.dart';
import 'package:kute/services/standing_orders/polymarket_signed_order.dart';
import 'package:kute/services/standing_orders/standing_order.dart';
import 'package:kute/services/standing_orders/standing_order_progress.dart';
import 'package:kute/services/standing_orders/standing_order_store.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show OrderType;

export 'package:kute/services/standing_orders/standing_order.dart';

/// The store the notifier persists through. Tests override it with one
/// over an in-memory secret store.
final standingOrderStoreProvider =
    Provider<StandingOrderStore>((_) => StandingOrderStore());

/// Signs a prediction's standing order under [grant] (the chained child):
/// the trading notifier's `signStandingOrder`. Null when the account
/// cannot sign now. Tests fake it.
typedef StandingPredictionSigner = Future<StandingSignedOrder?> Function({
  required String tokenId,
  required double size,
  required double price,
  required double spendUsd,
  required bool negRisk,
  required OrderType orderType,
  required AuthGrant grant,
});

final standingPredictionSignerProvider =
    Provider<StandingPredictionSigner>((ref) => ({
          required tokenId,
          required size,
          required price,
          required spendUsd,
          required negRisk,
          required orderType,
          required grant,
        }) =>
            ref.read(polymarketTradingProvider.notifier).signStandingOrder(
                  tokenId: tokenId,
                  size: size,
                  price: price,
                  spendUsd: spendUsd,
                  negRisk: negRisk,
                  orderType: orderType,
                  grant: grant,
                ));

/// Looks a prediction order up at the venue by its hash (`GET
/// /data/order/{id}`); null when the venue does not know it. Tests fake it.
typedef StandingOrderLookup = Future<Map<String, dynamic>?> Function(
    String orderHash);

final standingOrderLookupProvider = Provider<StandingOrderLookup>((ref) =>
    (hash) async {
      final backend =
          ref.read(polymarketTradingProvider.notifier).backendService;
      if (backend == null) throw StateError('Predictions account not ready');
      return backend.getOrderById(hash);
    });

/// The venue's markets of a kind ([spot] or the perps of every dex), for
/// a resumed Investing order to find its own in. Tests fake it.
typedef StandingHlMarkets = Future<List<HlMarket>> Function({
  required bool spot,
});

final standingHlMarketsProvider = Provider<StandingHlMarkets>((ref) =>
    ({required bool spot}) => spot
        ? ref.read(hyperliquidSpotMarketsProvider.future)
        : ref.read(hyperliquidPerpMarketsProvider.future));

/// The Investing account's recent fills, newest first, for an order that
/// left for the venue with no end known here: placed is a fill of its
/// coin and side after it was accepted ([standingHlPlacedBy]). Throws when
/// the account cannot be read. Tests fake it.
typedef StandingHlFills = Future<List<HlFill>> Function();

final standingHlFillsProvider = Provider<StandingHlFills>((ref) => () async {
      final address = await ref
          .read(hyperliquidAddressProvider.future)
          .timeout(const Duration(seconds: 8));
      if (address == null) throw StateError('Investing account not ready');
      return ref
          .read(hyperliquidTradingModelProvider)
          .getUserFills(address)
          .timeout(const Duration(seconds: 8));
    });

/// How early before an Investing order's accept a fill may be stamped and
/// still be its own: the venue's clock against the phone's.
const Duration kStandingHlFillSkew = Duration(seconds: 5);

/// The fills of [fills] that are [order]'s own placement (founder, 11
/// November 2026, on 2.2.0 (109): an order the account already shows must
/// never stay "Placing"): an Investing perp order's coin (the coin the
/// account holds it by, [StandingOrder.positionCoin]), its side, stamped
/// at or after its accept. Empty when none, or for anything else (a
/// prediction is settled from the venue's own record, by its hash). Pure
/// for the tests.
List<HlFill> standingHlPlacedBy(StandingOrder order, List<HlFill> fills) {
  if (order.venue != StandingOrderVenue.investing ||
      order.marketKind == 'spot') {
    return const [];
  }
  final coin = order.positionCoin ?? order.marketKey;
  final side = order.isBuy ? 'B' : 'A';
  final since = order.createdAt.subtract(kStandingHlFillSkew);
  return [
    for (final f in fills)
      if (f.coin == coin &&
          f.side == side &&
          !f.liquidated &&
          f.sz > 0 &&
          !DateTime.fromMillisecondsSinceEpoch(f.time, isUtc: true)
              .isBefore(since))
        f,
  ];
}

/// This Predictions account's trades on a token since a moment (`GET
/// /data/trades?asset_id=&after=`), for a prediction that went to the
/// venue with no end known here: placed is a trade of its own order
/// ([standingPmPlacedBy]). Throws when the account cannot be read. Tests
/// fake it.
typedef StandingPmTrades = Future<List<Map<String, dynamic>>> Function(
    String tokenId, DateTime since);

final standingPmTradesProvider = Provider<StandingPmTrades>((ref) =>
    (tokenId, since) async {
      final backend =
          ref.read(polymarketTradingProvider.notifier).backendService;
      if (backend == null) throw StateError('Predictions account not ready');
      return backend.getTradesFor(assetId: tokenId, after: since);
    });

/// How early before a prediction's accept a trade may be stamped and still
/// be read: the venue's clock against the phone's.
const Duration kStandingPmTradeSkew = Duration(seconds: 30);

bool _isOrder(Object? id, String hash) =>
    '${id ?? ''}'.toLowerCase() == hash;

/// The trades of [trades] that are [order]'s own fill (founder, 12
/// November 2026, on 2.2.0 (110): a bet the venue matched must never stay
/// "Placing"): its order (by its hash, the venue's own id for it) as the
/// taker or among the makers, not failed on chain. Empty when none, or
/// for an order with no hash. Pure for the tests.
List<Map<String, dynamic>> standingPmPlacedBy(
    StandingOrder order, List<Map<String, dynamic>> trades) {
  final hash = order.orderHash?.toLowerCase();
  if (order.venue != StandingOrderVenue.predictions || hash == null) {
    return const [];
  }
  return [
    for (final t in trades)
      if ('${t['status'] ?? ''}'.toUpperCase() != 'FAILED' &&
          (_isOrder(t['taker_order_id'], hash) ||
              ((t['maker_orders'] as List?) ?? const [])
                  .any((m) => m is Map && _isOrder(m['order_id'], hash))))
        t,
  ];
}

/// The shares [order]'s own trades ([own], [standingPmPlacedBy]) bought
/// and what they cost, by the venue's own figures: as the taker, the
/// trade's size at its price; as a maker, its matched amount at its price.
({double shares, double usd}) standingPmTradeFigures(
    StandingOrder order, List<Map<String, dynamic>> own) {
  final hash = order.orderHash?.toLowerCase() ?? '';
  double n(Object? v) =>
      v is num ? v.toDouble() : double.tryParse('${v ?? ''}') ?? 0;
  var shares = 0.0;
  var usd = 0.0;
  for (final t in own) {
    if (_isOrder(t['taker_order_id'], hash)) {
      final size = n(t['size']);
      shares += size;
      usd += size * n(t['price']);
      continue;
    }
    for (final m in (t['maker_orders'] as List?) ?? const []) {
      if (m is! Map || !_isOrder(m['order_id'], hash)) continue;
      final size = n(m['matched_amount']);
      shares += size;
      usd += size * n(m['price']);
    }
  }
  return (shares: shares, usd: usd);
}

/// What a resume wakes once it has queued a standing order again: the
/// venue's watcher that posts it when the money is counted. Tests, which
/// have no venue, override it with nothing.
class StandingOrderWatchers {
  const StandingOrderWatchers(
      {required this.wakePredictions, required this.wakeInvesting});
  final void Function() wakePredictions;
  final void Function() wakeInvesting;
}

final standingOrderWatchersProvider = Provider<StandingOrderWatchers>(
  (ref) => StandingOrderWatchers(
    wakePredictions: () => ref.read(pendingBetAutoFireProvider),
    wakeInvesting: () => ref.read(pendingHlOrderAutoFireProvider),
  ),
);

/// The Investing approval a standing order keeps: the exact intent the
/// person approved and how (the step-up method), rebuilt into a grant at
/// post time when the in-memory one is gone (a restart).
class StandingHlApproval {
  const StandingHlApproval({required this.intent, required this.method});
  final SensitiveIntent intent;
  final AuthGrantMethod method;

  Map<String, Object?> toJson() => {
        'venue': 'investing',
        'method': method.name,
        'intent': sensitiveIntentToJson(intent),
      };

  static StandingHlApproval? fromJson(Map<String, Object?> json) {
    try {
      if (json['venue'] != 'investing') return null;
      return StandingHlApproval(
        intent: sensitiveIntentFromJson(
            (json['intent'] as Map).cast<String, Object?>()),
        method:
            AuthGrantMethod.values.firstWhere((m) => m.name == json['method']),
      );
    } catch (_) {
      return null;
    }
  }
}

/// A [SensitiveIntent] as JSON: BigInt as decimal strings. Reading it back
/// keeps them as strings, which the grant drift check compares equal to
/// the live intent's BigInts (`AuthGrants.canonicalJsonOf` does the same).
Map<String, Object?> sensitiveIntentToJson(SensitiveIntent i) => {
      'action': i.action.name,
      'walletId': i.walletId,
      'venue': i.venue,
      'account': i.account,
      'destination': i.destination,
      'asset': i.asset,
      'amountMax': i.amountMax.toString(),
      'limits': _plain(i.limits),
    };

SensitiveIntent sensitiveIntentFromJson(Map<String, Object?> json) =>
    SensitiveIntent(
      action: SensitiveAction.values.firstWhere((a) => a.name == json['action']),
      walletId: json['walletId'] as String,
      venue: json['venue'] as String,
      account: json['account'] as String?,
      destination: json['destination'] as String?,
      asset: json['asset'] as String,
      amountMax: BigInt.parse(json['amountMax'] as String),
      limits: (json['limits'] as Map).cast<String, Object?>(),
    );

Object? _plain(Object? v) {
  if (v is BigInt) return v.toString();
  if (v is Enum) return v.name;
  if (v is Map) return {for (final e in v.entries) '${e.key}': _plain(e.value)};
  if (v is Iterable) return [for (final e in v) _plain(e)];
  return v;
}

/// The signed order of a prediction's standing order, or null when it has
/// none (posted, cancelled, expired, or never signed).
typedef StandingSignedReader = Future<StandingSignedOrder?> Function(String id);

class StandingOrdersNotifier extends Notifier<List<StandingOrder>> {
  final StreamController<StandingOrder> _outcomes =
      StreamController<StandingOrder>.broadcast();

  /// The orders that just ended (filled or failed), for the notices.
  Stream<StandingOrder> get outcomes => _outcomes.stream;

  /// Test seam: the clock.
  static DateTime Function() clock = DateTime.now;

  /// When a prediction that went to the venue with no end known here is
  /// looked up there ([_settleSent]): at once, then spaced out, a little
  /// over a minute in all. Past it, the next resume looks again.
  static const List<Duration> defaultSettleLooks = [
    Duration.zero,
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
    Duration(seconds: 15),
    Duration(seconds: 30),
  ];

  /// Test seam: [defaultSettleLooks].
  @visibleForTesting
  static List<Duration> settleLooks = defaultSettleLooks;

  /// The ids whose standing order is being created right now (its secret
  /// not written yet): the autofire waits for it.
  final Set<String> _creating = {};

  bool _disposed = false;

  @override
  List<StandingOrder> build() {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    ref.onDispose(_outcomes.close);
    ref.listen<PendingBetIntent?>(pendingPolymarketBetProvider, _onBet);
    ref.listen<PendingHlOrderIntent?>(
        pendingHyperliquidOrderProvider, _onHlOrder);
    return const [];
  }

  StandingOrderStore get _store => ref.read(standingOrderStoreProvider);

  StandingOrder? byId(String id) {
    for (final o in state) {
      if (o.id == id) return o;
    }
    return null;
  }

  /// The orders still in flight, oldest first.
  List<StandingOrder> get open => [for (final o in state) if (o.isOpen) o];

  String? _walletId() {
    try {
      return pickSpendingWallet(ref.read(settingsProvider))?.id;
    } catch (_) {
      return null;
    }
  }

  void _publish(List<StandingOrder> next) {
    state = next;
    try {
      ref.read(standingOrderProgressProvider).update(next);
    } catch (_) {}
  }

  void _put(StandingOrder order) {
    _publish([for (final o in state) if (o.id != order.id) o, order]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt)));
  }

  static String newId() =>
      'so_${clock().microsecondsSinceEpoch}_${math.Random().nextInt(1 << 20)}';

  // ── Accept ───────────────────────────────────────────────────────────

  void _onBet(PendingBetIntent? prev, PendingBetIntent? next) {
    if (next == null) {
      final id = prev?.standingOrderId;
      if (id != null) {
        _dropped(id, nothingMoved: prev != null && _betMovedNothing(prev));
      } else if (prev != null && prev.fundedRunId != null) {
        // Approved, its funding begun, never queued behind it: once
        // whatever cleared it has said how its funding ended (the same
        // turn: the run's stop, or its record dropped), kept as not
        // placed where it stopped ([_keepUnqueuedBet]).
        scheduleMicrotask(() => unawaited(_keepUnqueuedBet(prev)));
      }
      return;
    }
    final id = next.standingOrderId;
    if (id != null) {
      // A limit the venue took and holds on its book, nothing bought yet:
      // the standing order's part is over, said once ([rested]).
      if (next.status == PendingBetStatus.done &&
          next.isLimit &&
          (next.filledShares ?? 0) <= 0 &&
          prev?.status != PendingBetStatus.done) {
        unawaited(rested(id));
        return;
      }
      final mapped = standingStateForBet(next.status,
          readiness: next.readiness, isLimit: next.isLimit);
      // A stop for a price past the approval is the person's to settle
      // (needsApproval), never a failure by itself.
      if (mapped != null &&
          !(mapped == StandingOrderState.failed &&
              byId(id)?.state == StandingOrderState.needsApproval)) {
        unawaited(advance(id, mapped,
            failureCode: next.failureCode,
            filledSize: next.filledShares,
            filledUsd: next.filledCost));
      }
      // Sent, and its answer proved nothing: the slip that settled it may
      // be gone (the person may leave it now), so the venue's own record
      // of the order is read here.
      if (next.status == PendingBetStatus.awaitingConfirmation) {
        unawaited(_settleSent(id, atOnce: false));
      }
      return;
    }
    // The accept: queued behind its own funding, no standing order yet.
    if (next.status == PendingBetStatus.awaitingBalance &&
        next.funded &&
        (prev == null ||
            prev.status != PendingBetStatus.awaitingBalance ||
            prev.queuedAt != next.queuedAt)) {
      _standPrediction(next);
    }
  }

  void _onHlOrder(PendingHlOrderIntent? prev, PendingHlOrderIntent? next) {
    if (next == null) {
      final id = prev?.standingOrderId;
      if (id != null) {
        // The funding controller answers before anything is marked on
        // the intent: no answer on it, nothing left Dollars (its refusal,
        // a Dollars shortfall, an error before the move).
        _dropped(id,
            nothingMoved: prev != null &&
                prev.fundedAt == null &&
                prev.fundQuoteId == null);
      }
      return;
    }
    final id = next.standingOrderId;
    if (id != null) {
      // A limit the exchange took and holds on its book, nothing filled:
      // placed, said once, calmly ([restedInvesting]), as a prediction
      // resting on its book is.
      if (next.status == PendingHlOrderStatus.done &&
          next.result?.kind == HlOrderResultKind.resting &&
          (next.result?.filledSz ?? 0) <= 0) {
        unawaited(restedInvesting(id));
        return;
      }
      final mapped = standingStateForHlOrder(next.status,
          readiness: next.readiness, result: next.result?.kind);
      final fill = next.result;
      if (mapped != null) {
        unawaited(advance(id, mapped,
            filledSize: fill != null && fill.filledSz > 0 ? fill.filledSz : null,
            filledUsd: fill != null && fill.filledSz > 0 && fill.avgPx > 0
                ? fill.filledSz * fill.avgPx
                : null));
      }
      return;
    }
    if (next.status == PendingHlOrderStatus.awaitingBalance &&
        next.fundUsd > 0 &&
        prev?.status != PendingHlOrderStatus.awaitingBalance) {
      _standInvestingOrder(next);
    }
  }

  /// A queued intent cleared while its standing order was still open and
  /// nobody cancelled it (the funding runner dropped it before any money
  /// moved): nothing will be placed, said so.
  ///
  /// One that already left for the venue (posting, or posted: a resting
  /// limit, an order whose answer never came) is not dropped: its queued
  /// intent ending is the pending provider's normal end (the Investing
  /// notifier clears a finished order at once, the bet's autofire 600 ms
  /// after `done`), and saying "wasn't placed" then was a second, false
  /// outcome for an order the venue holds. A prediction is settled from
  /// the venue's record of it, by its hash ([_settleSent]); an
  /// Investing order has nothing to be looked up by, so its standing
  /// order ends there, quietly: the account's own orders and positions
  /// say the rest, and nothing is left to place or to resume.
  ///
  /// [nothingMoved]: it was stopped before any of its money moved (the
  /// funding refused, Dollars short): the slip's own message is the only
  /// one (its Add door, its stop), so it ends quietly instead of a second
  /// "wasn't placed, the money is in ..." toast for one refusal. Kept on
  /// record as not placed (founder, 8 December 2026: the Overview's card
  /// stays in its slot saying so while its ticket does; until then it was
  /// taken off the list, and the card went with it): never resumed, its
  /// approval gone.
  void _dropped(String id, {bool nothingMoved = false}) {
    final order = byId(id);
    if (order == null || !order.isOpen || _cancelling.contains(id)) return;
    if (nothingMoved && order.state == StandingOrderState.funding) {
      unawaited(advance(id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.notFunded, quiet: true));
      return;
    }
    if (order.state == StandingOrderState.posting ||
        order.state == StandingOrderState.posted) {
      if (order.venue == StandingOrderVenue.investing) {
        // Its answer proved nothing (unconfirmed, or accepted with no
        // fill yet): the account's own fills say whether it was placed.
        unawaited(_settleInvestingSent(id));
      } else {
        // A prediction: the venue's own record of the order, by its hash,
        // says how it ended (matched, killed, or resting on the book).
        unawaited(_settleSent(id));
      }
      return;
    }
    unawaited(advance(id, StandingOrderState.failed, failureCode: 'dropped'));
  }

  /// [order] is over with nothing to say (see [_dropped]): off the list,
  /// its approval and its record gone, so a restart never queues it again.
  /// Remembered as gone ([_forgotten]): a write still on its way for it
  /// (the accept's own, a transition's) never puts it back, and a resume
  /// never loads it again.
  Future<void> _forget(StandingOrder order) async {
    _forgotten.add(order.id);
    _publish([for (final o in state) if (o.id != order.id) o]);
    try {
      await _store.deleteSecret(order.id);
      await _store.remove(order);
    } catch (_) {}
  }

  /// The orders ended with nothing to say ([_forget]) this session.
  final Set<String> _forgotten = {};

  /// Saves [order]'s record unless it was forgotten meanwhile ([_forget]):
  /// a save that lands after the removal brought a placed order back as
  /// "Placing" on the next unlock (founder, 11 November 2026, on 2.2.0
  /// (109)).
  Future<void> _save(StandingOrder order) async {
    if (_forgotten.contains(order.id)) return;
    await _store.save(order);
    if (_forgotten.contains(order.id)) {
      try {
        await _store.remove(order);
      } catch (_) {}
    }
  }

  /// An Investing limit the exchange took and holds on its book, nothing
  /// filled: placed, said ONCE, calmly ([outcomes] hears it in
  /// [StandingOrderState.posted]: the shell's "Order placed", resting on
  /// the book), then off the list as [_forget] does, as a prediction's
  /// [rested]. Its fills later list its position as any other.
  Future<void> restedInvesting(String id) async {
    final order = byId(id);
    if (order == null ||
        !order.isOpen ||
        order.venue != StandingOrderVenue.investing) {
      return;
    }
    if (!_outcomes.isClosed) {
      _outcomes.add(order.copyWith(
          state: StandingOrderState.posted, updatedAt: clock()));
    }
    await _forget(order);
  }

  /// The Investing orders whose end is being read from the account.
  final Set<String> _settlingHl = {};

  /// An Investing order that left for the venue ([StandingOrderState.
  /// posting] or [StandingOrderState.posted]) with no end known here (its
  /// answer never came, or came with no fill): the account's fills say
  /// it. A fill of its own ([standingHlPlacedBy]) is placed (Sal's "Order
  /// placed", the slip closes); none is over quietly ([_forget]: the toast
  /// and any slip on it go, the account's own orders say the rest).
  /// Unreadable: [keepUnread] leaves it for the next look (a resume),
  /// else it ends quietly too. Never "Placing" for good, never "not
  /// placed" for an order the venue may hold. Never throws.
  Future<void> _settleInvestingSent(String id, {bool keepUnread = false}) async {
    if (!_settlingHl.add(id)) return;
    try {
      List<HlFill>? fills;
      try {
        fills = await ref.read(standingHlFillsProvider)();
      } catch (_) {
        fills = null;
      }
      if (_disposed) return;
      final order = byId(id);
      if (order == null ||
          (order.state != StandingOrderState.posting &&
              order.state != StandingOrderState.posted)) {
        return;
      }
      // Still being placed by its queued order: that path owns the end.
      final queued = ref.read(pendingHyperliquidOrderProvider);
      if (queued != null &&
          queued.standingOrderId == id &&
          queued.status == PendingHlOrderStatus.placing) {
        return;
      }
      if (fills == null) {
        if (keepUnread) {
          if (order.state == StandingOrderState.posting) {
            await advance(id, StandingOrderState.posted);
          }
          return;
        }
        await _forget(order);
        return;
      }
      final own = standingHlPlacedBy(order, fills);
      if (own.isNotEmpty) {
        await _placedFrom(order, own);
        return;
      }
      await _forget(order);
    } catch (_) {
      // Left as it is: the next resume reads it.
    } finally {
      _settlingHl.remove(id);
    }
  }

  /// Every open Investing order the account already shows placed
  /// ([standingHlPlacedBy] over [fills], the account's recent fills) is
  /// settled as placed now (founder, 11 November 2026, on 2.2.0 (109):
  /// "it updates instantly in the Portfolio but not on the Overview"):
  /// Sal's "Order placed", the slip on it closes, the Overview's card is
  /// the position's own. Only one that left for the venue, or one no
  /// queued order follows any more ([placedInAccount]). The ids settled.
  List<String> settleInvestingFromFills(List<HlFill> fills) {
    if (fills.isEmpty) return const [];
    final settled = <String>[];
    for (final order in [...state]) {
      if (!placedInAccount(order, fills)) continue;
      settled.add(order.id);
      unawaited(_placedFrom(order, standingHlPlacedBy(order, fills)));
    }
    return settled;
  }

  /// Whether the open Investing [order] is already placed by the account's
  /// [fills] ([standingHlPlacedBy]): one that left for the venue, or one
  /// waiting for its money that no queued order follows any more (loaded
  /// again after a restart). One still queued behind its money is its
  /// queued order's: a fill of another order on its market never ends it.
  bool placedInAccount(StandingOrder order, List<HlFill> fills) {
    if (!order.isOpen || order.venue != StandingOrderVenue.investing) {
      return false;
    }
    final left = order.state == StandingOrderState.posting ||
        order.state == StandingOrderState.posted;
    if (!left) {
      if (order.state == StandingOrderState.needsApproval) return false;
      if (ref.read(pendingHyperliquidOrderProvider) != null) return false;
    }
    return standingHlPlacedBy(order, fills).isNotEmpty;
  }

  /// [order] placed, by its own fills ([own]): filled with their figures,
  /// said once ([outcomes]: Sal's "Order placed").
  Future<void> _placedFrom(StandingOrder order, List<HlFill> own) async {
    final current = byId(order.id);
    if (current == null || !current.isOpen) return;
    var size = 0.0;
    var usd = 0.0;
    for (final f in own) {
      size += f.sz;
      usd += f.sz * f.px;
    }
    final next = current.copyWith(
      state: StandingOrderState.filled,
      updatedAt: clock(),
      filledSize: size > 0 ? size : null,
      filledUsd: usd > 0 ? usd : null,
    );
    _put(next);
    await _store.deleteSecret(order.id);
    if (!_outcomes.isClosed) _outcomes.add(next);
    try {
      await _save(next);
    } catch (_) {}
  }

  /// A prediction limit the venue took and holds on its book, nothing
  /// bought yet: placed, and said ONCE, calmly (founder, 11 November
  /// 2026): [outcomes] hears it in [StandingOrderState.posted] (the
  /// shell's "Order placed", resting on the book, a tap opens the
  /// orders). Then it is off the list with its record and approval, as
  /// [_forget] does: no Overview card (no position exists), never resumed,
  /// never counted as a failure. If it fills later, its position lists as
  /// any other; cancelled or expired unfilled, nothing more is said.
  Future<void> rested(String id) async {
    final order = byId(id);
    if (order == null ||
        !order.isOpen ||
        order.venue != StandingOrderVenue.predictions) {
      return;
    }
    if (!_outcomes.isClosed) {
      _outcomes.add(order.copyWith(
          state: StandingOrderState.posted, updatedAt: clock()));
    }
    await _forget(order);
  }

  /// Whether [bet], cleared, had none of its money reach Predictions:
  /// no Dollars move recorded on it, and its funded run stopped with no
  /// leg landed and the money not at the venue. A bet with no run on
  /// record is not known to have moved nothing.
  bool _betMovedNothing(PendingBetIntent bet) {
    if (bet.fundQuoteRef != null) return false;
    final runId = bet.fundedRunId;
    if (runId == null) return false;
    FundedOrderRecord? run;
    try {
      run = ref.read(fundedOrdersProvider.notifier).byId(runId);
    } catch (_) {
      return false;
    }
    if (run == null || run.stage.active) return false;
    if (run.moneyAt == FundedMoneyAt.venue) return false;
    return !run.steps.steps.any((s) =>
        s.kind == MoneyStepKind.leg && s.status == MoneyStepStatus.done);
  }

  /// A prediction approved whose funding stopped before it was queued
  /// behind its money ([bet], just cleared: the move from Dollars refused,
  /// a Bitcoin leg or the other venue's cash that never left) had no
  /// record: it is given one now, not placed, with what it was, so the
  /// Overview can show it where the person looks for their orders and
  /// open its ticket again (founder, 8 December 2026). Only where its
  /// funded run stopped and says so on the ticket (a run dropped, because
  /// the person declined or the Add door opened, left nothing to say; one
  /// that placed is no failure), and only once per run. Quiet: no toast,
  /// the ticket's own notice is the only word. Nothing is signed, queued
  /// or moved by this, and it is never resumed.
  Future<void> _keepUnqueuedBet(PendingBetIntent bet) async {
    if (_disposed) return;
    final runId = bet.fundedRunId;
    final walletId = _walletId();
    if (runId == null || walletId == null) return;
    FundedOrderRecord? run;
    try {
      run = ref.read(fundedOrdersProvider.notifier).byId(runId);
    } catch (_) {
      return;
    }
    if (run == null ||
        run.cleared ||
        run.stoppedAt == null ||
        run.stage.active ||
        run.stage == FundedOrderStage.done) {
      return;
    }
    final began = run.createdAt;
    if (state.any((o) =>
        o.venue == StandingOrderVenue.predictions &&
        o.marketKey == bet.tokenId &&
        !o.updatedAt.isBefore(began))) {
      return;
    }
    final now = clock();
    final price = bet.isLimit ? bet.limitPrice : bet.expectedPrice;
    final record = StandingOrder(
      id: newId(),
      walletId: walletId,
      venue: StandingOrderVenue.predictions,
      marketKey: bet.tokenId,
      marketTitle: bet.marketQuestion,
      sideLabel: bet.outcomeName,
      isBuy: true,
      size: price > 0 ? PolymarketOrderPlan.sharesFor(bet.amount, price) : 0,
      approvedPrice: price,
      amountUsd: bet.amount,
      orderKind: bet.isLimit ? 'limit' : 'market',
      state: StandingOrderState.failed,
      createdAt: now,
      updatedAt: now,
      fundUsd: bet.fundUsd ?? 0,
      slippagePct: bet.slippagePct,
      marketImage: bet.marketImage,
      marketCategory: bet.marketCategory,
      eventSlug: bet.eventSlug,
      roundWindow: bet.roundWindow,
      marketEndAt: bet.marketEndAt,
      negRisk: bet.negRisk,
      failureCode: StandingOrderFailure.notFunded,
      entrySource: bet.entrySource,
    );
    _put(record);
    try {
      await _save(record);
    } catch (_) {}
  }

  /// The predictions whose end is being read from the venue.
  final Set<String> _settling = {};

  /// A prediction that went to the venue ([StandingOrderState.posting] or
  /// [StandingOrderState.posted]) with no end known here: its end is the
  /// venue's own record of the order, by its hash ([settleFromVenue], as
  /// a resume reads it), looked up at [settleLooks]. Matched is filled;
  /// ended with nothing matched is failed; a limit resting on the book
  /// has done its part and ends quietly (it is in Open orders). Held or
  /// unknown is looked up again, and the account's own trades of it are
  /// read beside it ([standingPmPlacedBy]): a trade of its own is placed
  /// with the trade's figures, whatever the order's record says yet.
  ///
  /// Past the last look (founder, 12 November 2026, on 2.2.0 (110): a
  /// live game's bet stayed "Placing" for good) nothing stays "Placing":
  /// an order the venue does not know with no trade of its own was never
  /// placed (the venue keeps every order it took, matched or killed;
  /// hot_order_guard.dart), said so with its money in Predictions; a
  /// market order still held or open with no trade of its own ends
  /// quietly (its toast and slip go, the Portfolio says the rest). Only a
  /// venue that never answered leaves it as it is (the next resume reads
  /// it). A queued bet still waiting for this confirmation ends with it,
  /// so it never holds the next bet back ("a previous prediction is still
  /// being confirmed") with no slip left to settle it. Not [atOnce]: the
  /// first look is left out, so a slip still up settles its own order
  /// first. One run per order; never throws.
  Future<void> _settleSent(String id, {bool atOnce = true}) async {
    if (!_settling.add(id)) return;
    try {
      // What the venue said of it so far: it does not know it; it holds
      // it (delayed, live or unmatched) with nothing traded.
      var unknownToVenue = false;
      var held = false;
      // Whether the account's trades could be read, at least once.
      var tradesRead = false;
      for (final wait in settleLooks.skip(atOnce ? 0 : 1)) {
        await Future<void>.delayed(wait);
        if (_disposed) return;
        final order = byId(id);
        final hash = order?.orderHash;
        if (order == null ||
            hash == null ||
            (order.state != StandingOrderState.posting &&
                order.state != StandingOrderState.posted)) {
          return;
        }
        // Still being placed by its queued bet: that path owns the end.
        final queued = ref.read(pendingPolymarketBetProvider);
        if (queued != null &&
            queued.standingOrderId == id &&
            queued.status == PendingBetStatus.placing) {
          continue;
        }
        Map<String, dynamic>? found;
        var answered = true;
        try {
          found = await ref.read(standingOrderLookupProvider)(hash);
        } catch (_) {
          answered = false;
        }
        if (_disposed) return;
        final settled =
            answered ? settleFromVenue(byId(id) ?? order, found) : null;
        if (settled != null && settled.state != StandingOrderState.posted) {
          _endQueuedBet(id, settled.state);
          await advance(id, settled.state, failureCode: settled.code);
          return;
        }
        if (settled != null && order.orderKind == 'limit') {
          final bet = ref.read(pendingPolymarketBetProvider);
          if (bet != null && bet.standingOrderId == id) continue;
          // Resting on the book: its part is over, never "not placed".
          await rested(id);
          return;
        }
        if (answered && found == null) unknownToVenue = true;
        if (settled != null) held = true;
        // Nothing proven by its record: the account's own trades of it.
        final own = await _ownTrades(order);
        if (_disposed) return;
        if (own != null) tradesRead = true;
        if (own != null && own.isNotEmpty) {
          await _placedFromTrades(id, own);
          return;
        }
      }
      if (_disposed) return;
      final order = byId(id);
      if (order == null ||
          (order.state != StandingOrderState.posting &&
              order.state != StandingOrderState.posted)) {
        return;
      }
      final queued = ref.read(pendingPolymarketBetProvider);
      if (queued != null &&
          queued.standingOrderId == id &&
          queued.status == PendingBetStatus.placing) {
        return;
      }
      if (held && order.orderKind != 'limit') {
        // Still held or open past every look, nothing traded: over
        // quietly, never "Placing" for good, never "not placed" for an
        // order the venue holds.
        _endQueuedBetQuietly(id);
        await _forget(order);
        return;
      }
      if (unknownToVenue && tradesRead) {
        // The venue does not know it and nothing of it traded: it was
        // never placed (a live game's order killed at the end of its
        // in-play delay, the price gone past it). Its money is in
        // Predictions.
        _endQueuedBet(id, StandingOrderState.failed);
        await advance(id, StandingOrderState.failed,
            failureCode: StandingOrderFailure.notFilled);
      }
    } catch (_) {
      // Left as it is: the next resume reads it.
    } finally {
      _settling.remove(id);
    }
  }

  /// [order]'s own trades in the account since it was accepted
  /// ([standingPmPlacedBy]); null when they cannot be read. Never throws.
  Future<List<Map<String, dynamic>>?> _ownTrades(StandingOrder order) async {
    try {
      final trades = await ref.read(standingPmTradesProvider)(order.marketKey,
          order.createdAt.subtract(kStandingPmTradeSkew));
      return standingPmPlacedBy(order, trades);
    } catch (_) {
      return null;
    }
  }

  /// [id] placed, by its own trades ([own]): filled with their figures,
  /// said once (Sal's "Prediction placed"), its queued bet placed with it.
  Future<void> _placedFromTrades(
      String id, List<Map<String, dynamic>> own) async {
    final order = byId(id);
    if (order == null) return;
    final figures = standingPmTradeFigures(order, own);
    await advance(id, StandingOrderState.filled,
        filledSize: figures.shares > 0 ? figures.shares : null,
        filledUsd: figures.usd > 0 ? figures.usd : null);
    _endQueuedBet(id, StandingOrderState.filled);
  }

  /// The queued bet of [id], still waiting for its order's confirmation,
  /// goes with no word of its own (its order ended quietly).
  void _endQueuedBetQuietly(String id) {
    final current = ref.read(pendingPolymarketBetProvider);
    if (current == null ||
        current.standingOrderId != id ||
        current.status != PendingBetStatus.awaitingConfirmation) {
      return;
    }
    ref.read(pendingPolymarketBetProvider.notifier).clear();
  }

  /// The venue's own id for [id]'s order, from its answer to the post
  /// ([orderId]): the order is looked up by it from then on (it is the
  /// hash the order was signed with; where they differ, the venue's word
  /// is what its records and trades name).
  Future<void> noteVenueOrderId(String id, String? orderId) async {
    final order = byId(id);
    final venueId = orderId?.toLowerCase();
    if (order == null ||
        !order.isOpen ||
        venueId == null ||
        !RegExp(r'^0x[0-9a-f]{64}$').hasMatch(venueId) ||
        order.orderHash == venueId) {
      return;
    }
    final next = order.copyWith(orderHash: venueId, updatedAt: clock());
    _put(next);
    try {
      await _save(next);
    } catch (_) {}
  }

  /// The queued bet of [id], still waiting for its order's confirmation,
  /// ends as the venue's record says ([to]): placed, or nothing bought.
  void _endQueuedBet(String id, StandingOrderState to) {
    final current = ref.read(pendingPolymarketBetProvider);
    if (current == null ||
        current.standingOrderId != id ||
        current.status != PendingBetStatus.awaitingConfirmation) {
      return;
    }
    final notifier = ref.read(pendingPolymarketBetProvider.notifier);
    if (to == StandingOrderState.filled) {
      notifier.updateStatus(PendingBetStatus.done);
      Future<void>.delayed(const Duration(milliseconds: 600), () {
        try {
          if (_disposed) return;
          final now = ref.read(pendingPolymarketBetProvider);
          if (now != null &&
              now.standingOrderId == id &&
              now.status == PendingBetStatus.done) {
            notifier.clear();
          }
        } catch (_) {}
      });
    } else if (to == StandingOrderState.failed) {
      notifier.updateStatus(PendingBetStatus.failed,
          errorMessage: l10nForLanguage(ref.read(settingsProvider).language)
              .betBuyNotMatched,
          failureCode: StandingOrderFailure.notFilled);
    }
  }

  final Set<String> _cancelling = {};

  /// Signs the prediction now and keeps it (see the file header). Nothing
  /// here moves money: the funding legs run on their own, in parallel.
  void _standPrediction(PendingBetIntent intent) {
    final walletId = _walletId();
    if (walletId == null) return;
    final parent =
        AuthGrantRegistry.instance.peekAutofire(kPendingBetAutofireId);
    if (parent == null) return;
    final now = clock();
    final id = newId();
    final isLimit = intent.isLimit;
    final price = isLimit
        ? intent.limitPrice.clamp(0.0001, 0.9999).toDouble()
        : _onTick(polymarketFundedWorstPrice(intent), intent);
    final shares = PolymarketOrderPlan.sharesFor(intent.amount, price);
    if (shares <= 0 || price <= 0) return;
    final orderType = isLimit ? OrderType.gtc : OrderType.fak;
    final spend = isLimit ? shares * price : intent.amount;
    final actual = PmGrants.executedOrder(
      parent,
      walletId: walletId,
      tokenId: intent.tokenId,
      isBuy: true,
      size: shares,
      price: price,
      orderType: orderType.name,
      spendUsd: isLimit ? null : spend,
    );
    final AuthGrant child;
    try {
      AuthGrants.check(parent, actual);
      child = GrantGuard.chain(parent, actual);
    } on AuthGrantException {
      // Outside what was approved: the autofire's own path decides.
      return;
    }
    final record = StandingOrder(
      id: id,
      walletId: walletId,
      venue: StandingOrderVenue.predictions,
      marketKey: intent.tokenId,
      marketTitle: intent.marketQuestion,
      sideLabel: intent.outcomeName,
      isBuy: true,
      size: shares,
      approvedPrice: price,
      amountUsd: intent.amount,
      orderKind: isLimit ? 'limit' : 'market',
      state: standingStateForBet(intent.status, readiness: intent.readiness) ??
          StandingOrderState.funding,
      createdAt: intent.queuedAt ?? now,
      updatedAt: now,
      fundUsd: intent.fundUsd ?? 0,
      arrivingUsd: intent.fundArrivingUsd ?? 0,
      readyUsd: intent.fundReadyUsd ?? 0,
      slippagePct: intent.slippagePct,
      marketImage: intent.marketImage,
      marketCategory: intent.marketCategory,
      eventSlug: intent.eventSlug,
      roundWindow: intent.roundWindow,
      marketEndAt: intent.marketEndAt,
      negRisk: intent.marketQuote?.tokenId == intent.tokenId
          ? intent.marketQuote!.negRisk
          : intent.negRisk,
      entrySource: intent.entrySource,
    );
    // Marked before the signature: the autofire sees the id at once and
    // posts the stored order, never one of its own.
    _creating.add(id);
    _put(record);
    final notifier = ref.read(pendingPolymarketBetProvider.notifier);
    final current = ref.read(pendingPolymarketBetProvider);
    if (current == null || !_sameBet(current, intent)) {
      _creating.remove(id);
      _publish([for (final o in state) if (o.id != id) o]);
      return;
    }
    notifier.setIntent(current.copyWith(standingOrderId: id));
    unawaited(_signPrediction(record, intent, child,
        shares: shares, price: price, spend: spend, orderType: orderType));
  }

  Future<void> _signPrediction(
    StandingOrder record,
    PendingBetIntent intent,
    AuthGrant child, {
    required double shares,
    required double price,
    required double spend,
    required OrderType orderType,
  }) async {
    StandingSignedOrder? signed;
    try {
      signed = await ref.read(standingPredictionSignerProvider)(
        tokenId: intent.tokenId,
        size: shares,
        price: price,
        spendUsd: spend,
        negRisk: record.negRisk,
        orderType: orderType,
        grant: child,
      );
      if (signed != null) {
        await _store.writeSecret(record.id, signed.toJson());
        final withHash = (byId(record.id) ?? record)
            .copyWith(orderHash: signed.orderHash, updatedAt: clock());
        _put(withHash);
        await _store.save(withHash);
      }
    } catch (_) {
      signed = null;
    } finally {
      _creating.remove(record.id);
    }
    if (signed == null) {
      // Nothing was signed: the money on its way stays as venue cash, the
      // person is told nothing was placed. Never a second attempt.
      await _store.save(byId(record.id) ?? record);
      _failBet(record.id, StandingOrderFailure.approvalMissing);
      return;
    }
    TrackingService.track('standing_order_created', params: {
      'venue': record.venue.analyticsName,
      'amount_usd': record.amountUsd,
      'fund_usd': record.fundUsd,
      'stage': (byId(record.id) ?? record).state.name,
      'order_kind': record.orderKind,
      // Kept for the event's shape: no order waits for a round to open
      // any more (standing_order.dart).
      'waits_for_round': false,
    });
  }

  /// The approved worst price on the market's increment (rounded down),
  /// so the venue takes the signed order as is. Never above [price]: the
  /// approval's price bound is exact, and a multiple of the increment in
  /// floating point can land a hair over the very price it stands for
  /// (57 × 0.01 is 0.5700000000000001). An order priced there was outside
  /// its own approval, so none was kept and the Overview had no Placing
  /// card while the bet funded (founder, 8 December 2026). The price is
  /// written the way the quote writes its cap (market_buy_quote.dart).
  double _onTick(double price, PendingBetIntent intent) {
    final quote = intent.marketQuote;
    final raw = quote != null && quote.tokenId == intent.tokenId
        ? quote.tickSize
        : PolymarketMarketTermsStore.currentTickSize(intent.tokenId,
            referencePrice: price);
    final tick = double.tryParse(raw ?? '') ?? 0.01;
    if (tick <= 0) return price.clamp(0.01, 0.99).toDouble();
    double at(int steps) => double.parse((steps * tick).toStringAsFixed(6));
    final top = math.max(1, (1 / tick).round() - 1);
    var steps = (price / tick + 1e-9).floor().clamp(1, top);
    // The line above takes a price a hair under a multiple as on it: the
    // order then goes one increment down, never over the approval.
    if (steps > 1 && at(steps) > price) steps--;
    return at(steps);
  }

  static bool _sameBet(PendingBetIntent a, PendingBetIntent b) =>
      a.tokenId == b.tokenId &&
      a.queuedAt == b.queuedAt &&
      a.fundedRunId == b.fundedRunId;

  void _failBet(String id, String code) {
    final current = ref.read(pendingPolymarketBetProvider);
    if (current != null && current.standingOrderId == id) {
      PredictionFundingLedger.instance
          .release(current.fundQuoteRef, reason: 'failed');
      if (current.funded) {
        OrderFundingJourney.instance.abandoned(OneBalanceVenue.predictions);
      }
      ref.read(pendingPolymarketBetProvider.notifier).updateStatus(
          PendingBetStatus.failed,
          errorMessage: l10nForLanguage(ref.read(settingsProvider).language)
              .standingPredictionFailed,
          failureCode: code);
    } else {
      unawaited(advance(id, StandingOrderState.failed, failureCode: code));
    }
  }

  /// Keeps the Investing order's exact approval (see the file header).
  void _standInvestingOrder(PendingHlOrderIntent intent) {
    final walletId = _walletId();
    final market = intent.market;
    if (walletId == null || market == null) return;
    final parent =
        AuthGrantRegistry.instance.peekAutofire(kPendingHlOrderAutofireId);
    if (parent == null) return;
    final approved =
        pendingHlOrderAutofireIntent(intent, market, walletId: walletId);
    if (AuthGrants.driftError(parent.boundIntent, approved) != null) return;
    final now = clock();
    final id = newId();
    final record = StandingOrder(
      id: id,
      walletId: walletId,
      venue: StandingOrderVenue.investing,
      marketKey: intent.coin,
      marketTitle: intent.marketLabel,
      sideLabel: intent.isLong ? 'long' : 'short',
      isBuy: intent.isLong,
      size: intent.marginUsd,
      approvedPrice: intent.expectedPx,
      amountUsd: intent.marginUsd,
      orderKind: intent.orderKind,
      state: standingStateForHlOrder(intent.status, readiness: intent.readiness) ??
          StandingOrderState.funding,
      createdAt: intent.createdAt,
      updatedAt: now,
      fundUsd: intent.fundUsd,
      arrivingUsd: intent.arrivingUsd,
      requiredUsd: intent.requiredUsd,
      readyUsd: intent.readyAtQueueUsd,
      slippagePct: intent.slippagePct,
      leverage: intent.leverage,
      isCross: intent.isCross,
      sizedUnder: intent.sizedUnder?.name,
      marketKind: intent.kind == HlMarketKind.spot ? 'spot' : 'perp',
      // The coin the account will list the position under: a builder
      // dex's perp is held dex-qualified ("xyz:NVDA"), not under the
      // displayed coin (the Overview's slot, dollars_activity_tab.dart).
      positionCoin: market.isSpot ? market.coin : market.wireCoin,
      entrySource: intent.entrySource ?? intent.source,
    );
    final notifier = ref.read(pendingHyperliquidOrderProvider.notifier);
    final current = ref.read(pendingHyperliquidOrderProvider);
    if (current == null || !identical(current.placement, intent.placement)) {
      return;
    }
    _creating.add(id);
    _put(record);
    notifier.setIntent(current.copyWith(standingOrderId: id));
    unawaited(() async {
      try {
        await _store.writeSecret(
            id,
            StandingHlApproval(intent: approved, method: parent.method)
                .toJson());
        if (_forgotten.contains(id)) {
          // Placed and over before its approval was written: nothing
          // may queue it again.
          await _store.deleteSecret(id);
        } else {
          await _save(byId(id) ?? record);
        }
        TrackingService.track('standing_order_created', params: {
          'venue': record.venue.analyticsName,
          'amount_usd': record.amountUsd,
          'fund_usd': record.fundUsd,
          'stage': (byId(id) ?? record).state.name,
          'order_kind': record.orderKind,
          'waits_for_round': false,
        });
      } catch (_) {
        // The in-memory approval still places it this session; only a
        // restart would lose it, and settles it honestly.
      } finally {
        _creating.remove(id);
      }
    }());
  }

  // ── What the autofires read ──────────────────────────────────────────

  /// The signed order of [id], waiting up to [patience] for one still
  /// being written at the accept. Null when there is none.
  Future<StandingSignedOrder?> signedOrderFor(String id,
      {Duration patience = const Duration(seconds: 10)}) async {
    final until = clock().add(patience);
    while (_creating.contains(id) && clock().isBefore(until)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    final json = await _store.readSecret(id);
    return json == null ? null : StandingSignedOrder.fromJson(json);
  }

  /// The Investing approval of [id], or null when there is none or the
  /// order is past its life.
  Future<StandingHlApproval?> approvalFor(String id) async {
    final order = byId(id);
    if (order == null || order.isExpiredAt(clock())) return null;
    final json = await _store.readSecret(id);
    return json == null ? null : StandingHlApproval.fromJson(json);
  }

  /// The approval of [id] was used (the action signed): gone from storage.
  Future<void> approvalUsed(String id) => _store.deleteSecret(id);

  // ── Transitions ──────────────────────────────────────────────────────

  /// Moves [id] to [to] when the state machine allows it; persists; a
  /// terminal state deletes the secret and is reported to [outcomes]
  /// (unless [quiet]: the person acted on it themselves).
  Future<void> advance(String id, StandingOrderState to,
      {String? failureCode,
      String? orderHash,
      double? movedToPrice,
      double? filledSize,
      double? filledUsd,
      bool quiet = false}) async {
    final order = byId(id);
    if (order == null) return;
    // The fill's figures can come after the fill itself (the venue's
    // settlement read): noted on the record, nothing else moves.
    if (order.state == StandingOrderState.filled &&
        to == StandingOrderState.filled) {
      if (order.filledUsd == null && filledUsd != null) {
        final noted = order.copyWith(
            filledSize: filledSize, filledUsd: filledUsd);
        _put(noted);
        try {
          await _store.save(noted);
        } catch (_) {}
      }
      return;
    }
    if (!StandingOrder.canMove(order.state, to)) return;
    final filled = to == StandingOrderState.filled;
    final next = order.copyWith(
      state: to,
      updatedAt: clock(),
      orderHash: orderHash,
      movedToPrice: movedToPrice,
      // The fill's own figures, only for the fill.
      filledSize: filled ? filledSize : null,
      filledUsd: filled ? filledUsd : null,
      failureCode: to == StandingOrderState.failed ? failureCode : null,
    );
    _put(next);
    if (to.isTerminal || to == StandingOrderState.needsApproval) {
      await _store.deleteSecret(id);
      if (to.isTerminal && to != StandingOrderState.cancelled && !quiet) {
        _outcomes.add(next);
      }
    }
    try {
      await _save(next);
    } catch (_) {}
  }

  /// The price moved past the approved worst price ([priceNow]): stopped
  /// with the money on the venue, waiting for the person (see the shell).
  Future<void> needsApproval(String id, {double? priceNow}) =>
      advance(id, StandingOrderState.needsApproval, movedToPrice: priceNow);

  /// A re-price (founder, 9 November 2026: "we try again at a different
  /// price"): the earlier order proven not accepted, a NEW order for the
  /// same bet is signed at [price] under the same approval (a child of the
  /// autofire grant still held this session), its secret replacing the
  /// old one, and [attempts] counted. Null when nothing may be signed: no
  /// approval in memory (a restart), the new order outside what was
  /// approved, too many re-prices ([kStandingReprices]) or past the
  /// window ([kStandingRepriceWindow] from the first post, [since]).
  Future<StandingSignedOrder?> reprice(
    String id, {
    required PendingBetIntent intent,
    required double price,
    required double shares,
    required double spendUsd,
    required DateTime since,
  }) async {
    final order = byId(id);
    if (order == null || !order.isOpen) return null;
    if (order.attempts > kStandingReprices ||
        clock().difference(since) > kStandingRepriceWindow) {
      return null;
    }
    return _signAgain(id,
        intent: intent, price: price, shares: shares, spendUsd: spendUsd);
  }

  /// A landing short of the stake (a reviewer's finding on the short
  /// landing hold, 11 November 2026: the order signed at the accept is for
  /// the whole stake, so one that landed a few cents short sat in
  /// `placing` until the 12-minute funds wait and failed generically).
  /// The order kept was never accepted (never posted, or refused for its
  /// balance), so a NEW order for the same bet is signed for [spendUsd],
  /// never more than the stake approved, at the very limit price the
  /// order kept was signed at ([StandingOrder.approvedPrice], never
  /// worse), under the same approval (a child of the autofire grant still
  /// held this session); its secret replaces the old one and [attempts]
  /// is counted. Null when nothing may be signed: no approval in memory
  /// (a restart), a limit order (its price and size are the person's:
  /// short is short), or the new order outside what was approved.
  Future<StandingSignedOrder?> resize(
    String id, {
    required PendingBetIntent intent,
    required double spendUsd,
  }) async {
    final order = byId(id);
    if (order == null || !order.isOpen || order.orderKind != 'market') {
      return null;
    }
    final price = order.approvedPrice;
    if (!spendUsd.isFinite ||
        spendUsd <= 0 ||
        spendUsd > order.amountUsd + 1e-9 ||
        !price.isFinite ||
        price <= 0) {
      return null;
    }
    final shares = PolymarketOrderPlan.sharesFor(spendUsd, price);
    if (shares <= 0) return null;
    return _signAgain(id,
        intent: intent, price: price, shares: shares, spendUsd: spendUsd);
  }

  /// Signs a new market order for [id]'s bet under the approval still
  /// held this session and keeps it in place of the old one ([reprice],
  /// [resize]). Null when there is no approval, the order is outside it,
  /// or the signature fails: the old secret stays.
  Future<StandingSignedOrder?> _signAgain(
    String id, {
    required PendingBetIntent intent,
    required double price,
    required double shares,
    required double spendUsd,
  }) async {
    final order = byId(id);
    final walletId = _walletId();
    if (order == null || walletId == null || !order.isOpen) return null;
    final parent =
        AuthGrantRegistry.instance.peekAutofire(kPendingBetAutofireId);
    if (parent == null) return null;
    final actual = PmGrants.executedOrder(
      parent,
      walletId: walletId,
      tokenId: intent.tokenId,
      isBuy: true,
      size: shares,
      price: price,
      orderType: OrderType.fak.name,
      spendUsd: spendUsd,
    );
    final AuthGrant child;
    try {
      AuthGrants.check(parent, actual);
      child = GrantGuard.chain(parent, actual);
    } on AuthGrantException {
      return null;
    }
    StandingSignedOrder? signed;
    try {
      signed = await ref.read(standingPredictionSignerProvider)(
        tokenId: intent.tokenId,
        size: shares,
        price: price,
        spendUsd: spendUsd,
        negRisk: order.negRisk,
        orderType: OrderType.fak,
        grant: child,
      );
    } catch (_) {
      signed = null;
    }
    if (signed == null) return null;
    // The old order is proven not accepted: its secret goes, the new one
    // takes its place (one signature unaccounted for at a time).
    await _store.deleteSecret(id);
    await _store.writeSecret(id, signed.toJson());
    final next = (byId(id) ?? order).copyWith(
      orderHash: signed.orderHash,
      approvedPrice: price,
      size: shares,
      attempts: order.attempts + 1,
      updatedAt: clock(),
    );
    _put(next);
    try {
      await _store.save(next);
    } catch (_) {}
    return signed;
  }

  /// Cancels [id] before it is posted: the queued intent is cleared (its
  /// grant with it), the secret deleted, the money already moved left on
  /// the venue, available. False when it is too late (posting or later).
  Future<bool> cancel(String id) async {
    final order = byId(id);
    if (order == null || !order.canCancel) return false;
    _cancelling.add(id);
    try {
      switch (order.venue) {
        case StandingOrderVenue.predictions:
          final current = ref.read(pendingPolymarketBetProvider);
          if (current != null && current.standingOrderId == id) {
            PredictionFundingLedger.instance
                .release(current.fundQuoteRef, reason: 'abandoned');
            if (current.funded) {
              OrderFundingJourney.instance
                  .abandoned(OneBalanceVenue.predictions);
            }
            ref.read(pendingPolymarketBetProvider.notifier).clear();
            // Nothing may sign for it any more, watcher alive or not.
            AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
          }
        case StandingOrderVenue.investing:
          final current = ref.read(pendingHyperliquidOrderProvider);
          if (current != null && current.standingOrderId == id) {
            OrderFundingJourney.instance.abandoned(OneBalanceVenue.investing);
            ref.read(pendingHyperliquidOrderProvider.notifier).clear();
            AuthGrantRegistry.instance
                .cancelAutofire(kPendingHlOrderAutofireId);
          }
      }
      await advance(id, StandingOrderState.cancelled);
      TrackingService.track('standing_order_cancelled', params: {
        'venue': order.venue.analyticsName,
        'amount_usd': order.amountUsd,
        'fund_usd': order.fundUsd,
        'stage': order.state.name,
        'wait_ms': clock().difference(order.createdAt).inMilliseconds,
      });
      return true;
    } finally {
      _cancelling.remove(id);
    }
  }

  // ── Resume ───────────────────────────────────────────────────────────

  /// Loads the spending wallet's standing orders and carries every open
  /// one on (see the file header). Safe to call at any time; one run at a
  /// time.
  Future<void> resume() async {
    if (_resuming) return;
    _resuming = true;
    try {
      final walletId = _walletId();
      if (walletId == null) return;
      final stored = [
        for (final o in await _store.load(walletId))
          if (!_forgotten.contains(o.id)) o,
      ];
      final known = {for (final o in state) o.id};
      _publish([...state, for (final o in stored) if (!known.contains(o.id)) o]
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt)));
      for (final order in stored) {
        if (!order.isOpen || known.contains(order.id)) continue;
        await _resumeOne(order);
      }
      // One already here that left for the venue and that no queued
      // order follows any more: read from the account again, so nothing
      // says "Placing" past what the account shows.
      final queued = ref.read(pendingHyperliquidOrderProvider)?.standingOrderId;
      for (final order in [...state]) {
        if (!known.contains(order.id) ||
            order.venue != StandingOrderVenue.investing ||
            order.state != StandingOrderState.posted ||
            order.id == queued) {
          continue;
        }
        await _settleInvestingSent(order.id,
            keepUnread: !order.isExpiredAt(clock()));
      }
    } finally {
      _resuming = false;
    }
  }

  bool _resuming = false;

  Future<void> _resumeOne(StandingOrder order) async {
    final now = clock();
    TrackingService.track('standing_order_resumed', params: {
      'venue': order.venue.analyticsName,
      'amount_usd': order.amountUsd,
      'fund_usd': order.fundUsd,
      'stage': order.state.name,
      'wait_ms': now.difference(order.createdAt).inMilliseconds,
    });
    // An Investing order that left for the venue before the app stopped:
    // the account's fills say how it ended, past its life or not (never
    // "not placed" for an order the venue may have filled, never
    // "Placing" for good).
    if (order.venue == StandingOrderVenue.investing &&
        (order.state == StandingOrderState.posting ||
            order.state == StandingOrderState.posted)) {
      await _settleInvestingSent(order.id, keepUnread: !order.isExpiredAt(now));
      return;
    }
    if (order.isExpiredAt(now)) {
      await advance(order.id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.expired);
      return;
    }
    switch (order.venue) {
      case StandingOrderVenue.predictions:
        await _resumePrediction(order);
      case StandingOrderVenue.investing:
        await _resumeInvestingOrder(order);
    }
  }

  Future<void> _resumePrediction(StandingOrder order) async {
    if (order.state == StandingOrderState.posting ||
        order.state == StandingOrderState.posted) {
      final hash = order.orderHash;
      if (hash == null) {
        await advance(order.id, StandingOrderState.failed,
            failureCode: StandingOrderFailure.approvalMissing);
        return;
      }
      Map<String, dynamic>? found;
      try {
        found = await ref.read(standingOrderLookupProvider)(hash);
      } catch (_) {
        // Unreadable now: left as it is, looked up again next time.
        return;
      }
      final settled = settleFromVenue(order, found);
      if (settled != null &&
          settled.state == StandingOrderState.posted &&
          order.orderKind != 'limit') {
        // A market order the venue still holds or lists open: its end is
        // read as a sent one's ([_settleSent]), never "Placing" for good.
        await advance(order.id, StandingOrderState.posted);
        unawaited(_settleSent(order.id));
        return;
      }
      if (settled != null) {
        await advance(order.id, settled.state, failureCode: settled.code);
        return;
      }
      // The venue does not know it: a trade of its own in the account
      // says it was placed all the same.
      final own = await _ownTrades(order);
      if (own != null && own.isNotEmpty) {
        await _placedFromTrades(order.id, own);
        return;
      }
      // Never reached the venue: posted again below when the money is
      // counted (the order guard reconciles its own journal first).
    }
    if (!await _store.hasSecret(order.id)) {
      await advance(order.id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.approvalMissing);
      return;
    }
    final current = ref.read(pendingPolymarketBetProvider);
    if (current != null && current.standingOrderId == order.id) return;
    if (current != null &&
        (current.status == PendingBetStatus.awaitingBalance ||
            current.status == PendingBetStatus.placing)) {
      // Another queued bet holds the slot: this one waits for the next
      // resume (one funded bet at a time, as the slips enforce).
      return;
    }
    ref.read(pendingPolymarketBetProvider.notifier).setIntent(PendingBetIntent(
          tokenId: order.marketKey,
          amount: order.amountUsd,
          slippagePct: order.slippagePct,
          marketQuestion: order.marketTitle,
          outcomeName: order.sideLabel,
          expectedPrice: order.approvedPrice,
          marketImage: order.marketImage,
          marketEndAt: order.marketEndAt,
          marketCategory: order.marketCategory,
          status: PendingBetStatus.awaitingBalance,
          eventSlug: order.eventSlug,
          roundWindow: order.roundWindow,
          isLimit: order.orderKind == 'limit',
          limitPrice: order.orderKind == 'limit' ? order.approvedPrice : 0,
          negRisk: order.negRisk,
          entrySource: order.entrySource,
          fundUsd: order.fundUsd > 0 ? order.fundUsd : 0.0,
          fundReadyUsd: order.readyUsd,
          fundArrivingUsd: order.arrivingUsd > 0 ? order.arrivingUsd : null,
          queuedAt: order.createdAt,
          standingOrderId: order.id,
        ));
    // The watcher that posts it once the venue counts the money.
    ref.read(standingOrderWatchersProvider).wakePredictions();
  }

  Future<void> _resumeInvestingOrder(StandingOrder order) async {
    // Sent before the restart (posting or posted) is read from the
    // account's fills in [_resumeOne], never sent again.
    if (order.state == StandingOrderState.posting ||
        order.state == StandingOrderState.posted) {
      return;
    }
    if (order.orderKind != 'market') {
      // Only the plain market order can be rebuilt without the slip.
      await advance(order.id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.notResumable);
      return;
    }
    if (!await _store.hasSecret(order.id)) {
      await advance(order.id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.approvalMissing);
      return;
    }
    final current = ref.read(pendingHyperliquidOrderProvider);
    if (current != null && current.standingOrderId == order.id) return;
    if (PendingHyperliquidOrderNotifier.isActive(current)) return;
    // The very market it was approved on: by the coin the account holds
    // it by (a builder dex's "xyz:NVDA", never the first "NVDA" listed).
    final List<HlMarket> markets;
    try {
      markets = await ref.read(standingHlMarketsProvider)(
          spot: order.marketKind == 'spot');
    } catch (_) {
      // Unreadable now: left as it is, resumed again next time.
      return;
    }
    final market = resumeMarketFor(order, markets);
    if (market == null) {
      // Gone, or an order kept before its position coin was whose coin
      // more than one dex lists: never a guess, never another market.
      await advance(order.id, StandingOrderState.failed,
          failureCode: StandingOrderFailure.notResumable);
      return;
    }
    ref.read(pendingHyperliquidOrderProvider.notifier).setIntent(
          PendingHlOrderIntent(
            coin: order.marketKey,
            market: market,
            kind: order.marketKind == 'spot'
                ? HlMarketKind.spot
                : HlMarketKind.perp,
            isLong: order.isBuy,
            marginUsd: order.amountUsd,
            leverage: order.leverage,
            isCross: order.isCross,
            // An unknown name (a newer app's) is never read as "chosen":
            // the order then requires a position's setting, the stricter.
            sizedUnder: switch (order.sizedUnder) {
              null => null,
              'restingOrders' => HlSettingSource.restingOrders,
              _ => HlSettingSource.position,
            },
            slippagePct: order.slippagePct,
            expectedPx: order.approvedPrice,
            marketLabel: order.marketTitle,
            source: order.entrySource,
            status: PendingHlOrderStatus.awaitingBalance,
            createdAt: order.createdAt,
            fundUsd: order.fundUsd,
            requiredUsd: order.requiredUsd,
            readyAtQueueUsd: order.readyUsd,
            arrivingUsd: order.arrivingUsd,
            orderKind: order.orderKind,
            entrySource: order.entrySource,
            fundedAt: order.createdAt,
            standingOrderId: order.id,
          ),
        );
    ref.read(standingOrderWatchersProvider).wakeInvesting();
  }

  /// The market a resumed Investing [order] places on, among [markets] (of
  /// its kind): the one its position coin names ([StandingOrder.
  /// positionCoin]: a perp's wire coin, "xyz:NVDA"; the token for spot);
  /// for an order kept before that was, the only market of its coin. Null
  /// when there is none, or several (the same ticker on more than one
  /// dex): the order is never placed on a guess.
  static HlMarket? resumeMarketFor(
      StandingOrder order, List<HlMarket> markets) {
    final spot = order.marketKind == 'spot';
    final positionCoin = order.positionCoin;
    final found = [
      for (final m in markets)
        if (m.isSpot == spot &&
            (positionCoin == null
                ? m.coin == order.marketKey
                : (spot ? m.coin : m.wireCoin) == positionCoin))
          m,
    ];
    return found.length == 1 ? found.single : null;
  }

  /// What the venue's record of a posted prediction settles it as:
  /// matched (or ended after a part fill) is filled; live, delayed or
  /// unmatched is posted; ended with nothing matched is failed. Null when
  /// the venue does not know it (never posted) or the record proves
  /// nothing.
  @visibleForTesting
  static ({StandingOrderState state, String? code})? settleFromVenue(
      StandingOrder order, Map<String, dynamic>? found) {
    if (found == null) return null;
    final id = found['id']?.toString().toLowerCase();
    if (id != null && order.orderHash != null && id != order.orderHash) {
      return null;
    }
    final status = found['status']?.toString().toUpperCase();
    if (status == null) return null;
    if (status == 'MATCHED') return (state: StandingOrderState.filled, code: null);
    if (const {'LIVE', 'DELAYED', 'UNMATCHED'}.contains(status)) {
      return (state: StandingOrderState.posted, code: null);
    }
    if (const {'CANCELED', 'CANCELLED', 'EXPIRED'}.contains(status)) {
      final matched = double.tryParse('${found['size_matched']}') ?? 0;
      return matched > 0
          ? (state: StandingOrderState.filled, code: null)
          : (state: StandingOrderState.failed, code: StandingOrderFailure.notFilled);
    }
    return null;
  }

  @visibleForTesting
  void debugReplace(List<StandingOrder> orders) => _publish(orders);
}

final standingOrdersProvider =
    NotifierProvider<StandingOrdersNotifier, List<StandingOrder>>(
  StandingOrdersNotifier.new,
);
