import 'package:kute/screens/share/share_wallet_gate.dart';
import 'package:kute/services/share_target.dart';
import 'package:kute/screens/shared/kute_form_panel_route.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart' show showKuteModalSheet;
import 'package:kute/helpers/root_navigator.dart' show kuteRootContext;
import 'package:kute/screens/shared/kute_side_panel.dart';
import 'package:kute/platform/kute_wide_frames.dart'
    show KuteDialogSurfaceMark, KuteSideFlow;
import 'package:kute/screens/shared/side_tint_palette.dart';
import 'package:kute/screens/shared/standing_order_slips.dart'
    show StandingOrderSlips;
import 'package:kute/screens/shared/standing_order_toasts.dart'
    show PlacingToastHold, StandingOrderToasts;
import 'package:kute/services/standing_orders/standing_orders_provider.dart'
    show
        StandingOrder,
        StandingOrderState,
        StandingOrderVenue,
        standingOrdersProvider;
import 'package:kute/screens/polymarket/components/outcome_leading.dart'
    show polyOutcomeFill;
import 'package:kute/services/polymarket/polymarket_fee_terms.dart';
import 'package:kute/services/polymarket/market_buy_quote.dart'
    show
        PolymarketMarketBuyQuote,
        PolymarketThinBook,
        polymarketBuyCap,
        polymarketWalkAsks,
        polymarketCentsLabel,
        polymarketEstimatedTick;
import 'package:kute/services/polymarket/placement_timeline.dart';
import 'package:kute/services/polymarket/market_terms_store.dart'
    show PolymarketMarketTermsStore;
import 'package:kute/services/polymarket_clob_websocket.dart'
    show PolymarketLiveBooks;
import 'package:kute/services/polymarket/polymarket_slippage_defaults.dart';
import 'package:kute/services/polymarket/placement_diagnostics.dart';
import 'package:kute/services/polymarket/placement_waits.dart';
import 'package:kute/services/polymarket/selected_outcome_guard.dart';
import 'package:kute/screens/polymarket/components/fast_bet_scope.dart';
import 'package:kute/services/polymarket/fast_bet_window.dart';
import 'package:kute/screens/shared/polymarket_fee_summary.dart';
import 'package:kute/screens/shared/kute_motion.dart';
import 'package:kute/screens/polymarket/components/slip_chrome.dart';
import 'package:kute/screens/shared/advanced_ticket.dart';
import 'package:kute/screens/polymarket/components/bet_slip_in_place.dart';
// lib/screens/polymarket/components/bet_slip_sheet.dart
//
// Bet slip bottom sheet for placing bets on Polymarket outcomes.
// Supports binary (Yes/No toggle) and multi-outcome (scrollable list).
// Wired to real trading via polymarketTradingProvider.
//
// MONEY MOVES ONLY AFTER CONFIRM. Founder decision, 11 November 2026:
// pre-funding is removed (on 2.2.0 (106) an amount tapped on a Bitcoin
// 5-minute round started a swap into Predictions before Confirm: "Don't
// do this automatically ... never ever"). Nothing on this slip starts a
// funding move, a swap, a venue pull, a deposit or an order, asks a
// step-up or issues an approval, at slip open or when an amount is
// typed, tapped (the chips, Max) or held, on any market, fast rounds and
// games in play included. The only way in is the tap on the slip's own
// button ([_handleBuy]) and the approval it asks ([_approveBet]); a fast
// market is then funded exactly as every other one (the standing order
// after the accept). An approval left from an earlier bet authorises
// nothing here. Free warm-ups stay (quotes, the funding plan's estimate,
// sockets, the Spark address). test/architecture/
// no_money_before_confirm_test.dart holds this.

import 'dart:async';
import 'dart:math';

import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/require_fresh_auth.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/screens/portfolio/open_investments_screen.dart'
    show InvestmentsProduct;
import 'package:kute/screens/ledger/ledger_portfolio_screen.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolymarketPosition;
import 'package:kute/providers/unified_search_provider.dart'
    show SearchCategory;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/share/send_pick_session.dart';
import 'package:kute/screens/share/slip_share.dart';

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/helpers/formatters/polymarket_side_labels.dart';
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_bet_controller.dart';
import 'package:kute/screens/home/home_feature_carousel.dart'
    show checkPolymarketGeoblock;
import 'package:kute/screens/polymarket/components/price_format.dart';
import 'package:kute/screens/polymarket/market_detail_sheet.dart'
    show MarketDetailSheet;
import 'package:kute/platform/kute_layout.dart' show KuteLayout;
import 'package:kute/services/polymarket/crypto_round.dart'
    show
        polyRoundBuyClosed,
        kCryptoUpDown5mKind,
        polyIsCryptoUpDown5m,
        polyRoundWindowParam,
        polyRoundWindowParams;
import 'package:kute/screens/polymarket/components/round_window_label.dart';
import 'package:kute/services/polymarket/current_round.dart';
import 'package:kute/services/polymarket/live_game/game_sides.dart'
    show gameIsDrawName;
import 'package:kute/screens/home/components/deposit_sheet.dart'
    show showDepositSheet, MoveLockedSide;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_limit_terms_provider.dart';
import 'package:kute/providers/polymarket_open_orders_provider.dart';
import 'package:kute/screens/polymarket/components/open_orders_sheet.dart'
    show PolyMarketOrders;
import 'package:kute/services/polymarket/limit_order_rules.dart';
import 'package:kute/screens/polymarket/components/limit_copy.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart' show Order;
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/ledger/ledger_pm_buying_power_provider.dart';
import 'package:kute/screens/ledger/polymarket/ledger_pm_bet_target.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/kute_success_overlay.dart';
import 'package:kute/screens/usd/usd_account_screen.dart'
    show openInvestmentsOrders;
import 'package:kute/services/polymarket/sell_settlement.dart'
    show pmLiveOrderDelaySeconds;
import 'package:kute/screens/shared/kute_back_button.dart';

import 'package:kute/screens/shared/decimal_input_formatter.dart';
import 'package:kute/screens/shared/message_display.dart';
import 'package:kute/services/investment_provider_availability.dart'
    show ProviderAvailabilityException, ProviderAvailabilityStatus;
import 'package:kute/screens/shared/capability_block_note.dart';
import 'package:kute/screens/shared/capability_unavailable_sheet.dart';
import 'package:kute/screens/ledger/ledger_investment_gate.dart'
    show
        ledgerPredictionsCapability,
        ledgerInvestmentAllowed,
        showLedgerInvestmentUnavailable;
import 'package:kute/services/region_freshness.dart';
import 'package:kute/services/success_feedback.dart'
    show moneyFailureFeedbackAfterBand;
import 'package:kute/services/runtime_capabilities_service.dart'
    show
        CapabilityUnavailableException,
        confirmCapability,
        RuntimeCapabilitiesService,
        runtimeCapabilitiesProvider;
import 'package:kute/theme/app_theme.dart';
import 'package:kute/screens/polymarket/components/poly_crest_image.dart';
import 'package:kute/screens/polymarket/components/bet_placed_overlay.dart';
import 'package:kute/screens/polymarket/components/earlier_prediction_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/screens/shared/slip_shortfall.dart';
import 'package:kute/screens/shared/max_choice_sheet.dart';
import 'package:kute/screens/shared/slip_form_body.dart';
import 'package:kute/screens/shared/slip_stat_tiles.dart';
import 'package:kute/screens/shared/money_fee_summary.dart'
    show MoneyFeeFigure, MoneyFeeLeg, fundingLegFeeLabel;
import 'package:kute/services/one_balance/money_steps.dart'
    show MoneyPlace;
import 'package:kute/screens/shared/rubber_band_progress.dart';
import 'package:kute/services/funding/venue_shortfall.dart';
import 'package:kute/providers/pending_bet_autofire.dart'
    show
        autofireOrderPrice,
        autofireRoundClosed,
        autofireSlippagePct,
        kPendingBetAutofireId,
        pendingBetAutoFireProvider,
        polymarketFundedWorstPrice;
import 'package:kute/helpers/auth_grant_registry.dart' show AuthGrantRegistry;
import 'package:kute/providers/spark_address_provider.dart'
    show sparkSelfAddressProvider;
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/investments_spendable.dart'
    show investmentsSpendableExcludingProvider, venueCashRefreshProvider;
import 'package:kute/services/one_balance/gift_funding.dart'
    show giftSpendableProvider;
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart'
    show BitcoinLegPlan, BitcoinLegRules;
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/funding_fees.dart';
import 'package:kute/providers/venue_sweeper_provider.dart'
    show pendingBetBlocksNewBet, venueSweeperProvider;
import 'package:kute/services/one_balance/prediction_funding_ledger.dart';
import 'package:kute/services/one_balance/committed_funds.dart'
    show committedFundsProvider, orderDollarsProvider;
import 'package:kute/services/funding/hot_settlement.dart' show HotSettlement;
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/one_balance/bet_funding_plan.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart'
    show
        VenueCashDestination,
        VenueCashPlan,
        VenueCashPuller,
        venueCashPullerProvider,
        venueCashReachExcludingProvider;
import 'package:kute/services/one_balance/multi_source_move.dart'
    show MultiSourceMoveStore;
import 'package:kute/services/one_balance/venue_cash_funded_order.dart'
    show venueCashFundedOrderRunnerProvider;
import 'package:kute/services/one_balance/predictions_venue_cash_order.dart'
    show predictionsVenueCashRequest;
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/predictions_venue_funder.dart'
    show predictionsVenueFunderProvider;
import 'package:kute/services/one_balance/venue_funder.dart'
    show UserGrantAuthorization;
import 'package:kute/services/polymarket/polymarket_category_gate.dart';
import 'package:kute/services/polymarket/predictions_funding_window.dart';
import 'package:kute/services/venue_analytics.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';

// Polymarket brand colors. The earlier `_kPolyGreen` / `_kPolyRed`
// were too pastel and scored under 3:1 against white, which forced
// the contrast helper into black text — looked cheap next to
// polymarket.com's saturated green/red CTAs. The deeper tones used
// on the Up/Down buttons live here too so the bet slip CTA matches.
const Color _kPolyGreen = AppColors.marketUp;
const Color _kPolyRed = AppColors.marketDown;
const Color _kPolyPurple = Color(0xFF3B82F6);

/// Outcome leading-thumb fallback palette. Mirrors the colour tier
/// used on the detail sheet's `_ExpandableOutcomeLegend` so the
/// price-rank ordering still reads when an outcome has no
/// `groupItemImage` (or the network image fails to load).
const _kOutcomeFallbackColors = [
  Color(0xFF4FC3F7),
  Color(0xFFCE93D8),
  Color(0xFFFFB74D),
  Color(0xFF81C784),
  Color(0xFFE57373),
  Color(0xFF64B5F6),
  Color(0xFFFFD54F),
  Color(0xFF4DB6AC),
  Color(0xFFBA68C8),
  Color(0xFFFF8A65),
];

Color _outcomeFallbackColor(int i) =>
    _kOutcomeFallbackColors[i % _kOutcomeFallbackColors.length];

/// The CLOB's own floor for a single order, and now ours.
///
/// It used to be doubled to \$2. That padding was for a flow that
/// funded and converted in the same step: the amount that actually
/// landed was only ever an estimate, so an order sized against it could
/// slip under the floor and be rejected after the person had already
/// confirmed. A prediction is placed from the Predictions balance now,
/// so the amount is exact when it is signed and there is nothing to pad
/// against.
///
/// A market whose own minimum order size costs more than this still
/// raises the floor for that market, which is what
/// [_BetSlipSheetState._effectiveMinBetUsd] is for.
const double _kMinBetUsd = 1.0;

/// The disc icon of a side button, from the label it shows: a check and a
/// cross only for a literal Yes/No, arrows for up and down sides (the
/// browse card's Up/Down arrows, Over/Under), a neutral bolt for a team or
/// any other named outcome.
IconData _sideGlyphIcon(String label) => switch (polymarketSideGlyph(label)) {
      PolymarketSideGlyph.yes => Icons.check_rounded,
      PolymarketSideGlyph.no => Icons.close_rounded,
      PolymarketSideGlyph.up => Icons.arrow_upward_rounded,
      PolymarketSideGlyph.down => Icons.arrow_downward_rounded,
      PolymarketSideGlyph.neutral => Icons.bolt_rounded,
    };

/// Pair of side labels for the YES/NO toggle + Predict CTA. Mapped from
/// the selected outcome's `name` via `_BetSlipSheetState._sideLabelFor`
/// so semantic shapes (Over/Under, Odd/Even, team handicap) read with
/// meaningful copy instead of generic YES/NO.
class _SideLabel {
  final String yes;
  final String no;
  const _SideLabel({required this.yes, required this.no});
}

/// The simple ticket and advanced page edit one draft. Navigating between
/// them never creates a second amount, order type, or selected outcome.
class _BetSlipDraft extends ChangeNotifier {
  _BetSlipDraft(
      {required this.selectedIndex,
      required this.buyNo,
      required this.amount,
      required String amountText})
      : amountController = TextEditingController(text: amountText);

  int selectedIndex;
  bool buyNo;
  double amount;
  bool isLimitMode = false;
  double limitPrice = 0;
  String? limitSideKey;

  /// The slip in place this draft's plain slip is (bet_slip_in_place
  /// .dart), for the Advanced page over it: a limit placed there resets
  /// that slip and keeps the market page, never closes it.
  BetSlipInPlaceLink? inPlaceParent;

  /// The limit price was stepped by hand: it is no longer re-seeded when
  /// the market's tick arrives.
  bool limitEdited = false;
  /// The slippage the person picked; null while the market's own default
  /// applies (polymarketDefaultSlippagePct: wider on a short crypto round).
  double? slippageChoice;
  bool orderPlaced = false;

  /// `current` or `next` for a 5-minute window ([polyRoundWindowParam]).
  String? roundWindow;
  bool amountEnteredTracked = false;
  bool ledgerBusy = false;
  bool ledgerPending = false;

  /// The stake the Max choice's "Dollars" row wrote (max_choice_sheet
  /// .dart). While the stake is that figure or less the bet's funding
  /// takes no Bitcoin leg (founder, 8 December 2026: picking Dollars must
  /// really not swap Bitcoin). Null: no such pick stands (a larger stake
  /// typed since, the other row picked, or Max filled with nothing to
  /// choose).
  double? dollarsOnlyMaxUsd;

  /// A Ledger market buy stopped because the price moved past the signed
  /// maximum: the maximum a new review would name, for "Retry at 85¢".
  double? ledgerRetryPrice;

  /// The open gate's refusal, shared with the Advanced page: see
  /// `_BetSlipSheetState._capabilityBlockMessage`.
  String? openBlockMessage;

  /// [openBlockMessage] is a region refusal: the slip's one button is
  /// "Check connection" (`_BetSlipSheetState._checkConnection`).
  bool openBlockRegion = false;

  /// The policy could not be reached and the last check still allows a
  /// prediction: the decision's own words, shown above the button without
  /// disabling it. Null when the policy answered.
  String? openOfflineNote;
  final TextEditingController amountController;

  // Analytics: where the ticket is, how the amount was entered and why it
  // stopped, for the step / submitted / abandoned events.
  final DateTime openedAt = DateTime.now();
  String flowStep = 'amount';
  // none (opened empty) | prefill (carried in) | keypad | max |
  // min (the under-the-floor button wrote and placed the minimum) |
  // min_direct (the empty slip's button placed the minimum)
  String amountMethod = 'prefill';
  String? stopReason;
  String? lastErrorCategory;

  void changed() => notifyListeners();

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}

/// Test seam: stands in for the ONE approval a funded bet asks (the
/// prompt that issues its autofire grant): the intent in, a grant or null
/// (declined) out.
@visibleForTesting
Future<AuthGrant?> Function(SensitiveIntent intent)? debugPmBetFundingApproval;

/// Test seam: stands in for a bet's own approval (no funding leg), as
/// [debugPmBetFundingApproval] does for a funded one.
@visibleForTesting
Future<AuthGrant?> Function(SensitiveIntent intent)? debugPmBetApproval;

/// Whether [pending]'s stop retries on its series' next round: a short
/// round with a slug per window (`btc-updown-5m-…`) that has ended at
/// [now] (it ended while its money was moving, or its price moved past
/// the approval and the round is over since), or that is past its cutoff
/// by now ([polyRoundBuyClosed]: from then on only the next round is bet;
/// founder, 12 November 2026). Its own market takes no more from this
/// person; the money is Predictions cash.
bool betSlipRetriesNextRound(PendingBetIntent pending, {DateTime? now}) =>
    pending.status == PendingBetStatus.failed &&
    polyRoundSeriesOf(pending.eventSlug) != null &&
    (autofireRoundClosed(pending, now: now) ||
        polyRoundBuyClosed(pending.eventSlug,
            endDate: pending.marketEndAt, now: now ?? DateTime.now()));

/// The slip's button once a placement stopped ([pending] failed). A short
/// round that has ended ([betSlipRetriesNextRound]): Retry on the series'
/// next round ([nextRound]: a new slip on it, the same side and stake,
/// the money already in Predictions); a round in play by now retries
/// there too. "Retry at 81%" for a 5-minute round not started yet whose
/// price moved past the approval meanwhile (the tap
/// approves again at the price now and places it); "Retry at 85¢" when
/// the price moved past an approved maximum elsewhere; else Retry. A
/// retry always asks for a new approval; nothing places by itself, and
/// never on a market the person did not confirm.
({String label, bool nextRound}) betSlipStopAction(
    AppLocalizations l10n, PendingBetIntent? pending, {DateTime? now}) {
  if (pending != null && betSlipRetriesNextRound(pending, now: now)) {
    return (label: l10n.retry, nextRound: true);
  }
  final code = pending?.failureCode;
  final movedTo = pending?.movedToPrice;
  if (code == 'round_price_moved' && movedTo != null) {
    return (
      label: l10n.betRetryAtPrice(formatPolyChance(movedTo)),
      nextRound: false
    );
  }
  final retry = pending?.retryMaxPrice;
  return (
    label: retry != null
        ? l10n.betRetryAtPrice(polymarketCentsLabel(retry))
        : l10n.retry,
    nextRound: false,
  );
}

class BetSlipSheet extends ConsumerStatefulWidget {
  final String marketQuestion;
  final String? marketSlug;
  final String? marketImage;
  final List<PolymarketOutcome> outcomes;
  final int initialOutcomeIndex;
  final VoidCallback? onDeposit;

  /// Pins the account throughout review; never resolves through the hot wallet.
  final String? ledgerWalletId;

  /// When the market resolves. Threaded through to `PendingBetIntent`
  /// so the placement overlay can gate sub-5-minute markets to
  /// USDC-only (BTC→USDC swap won't finish in time).
  final DateTime? marketEndAt;

  /// Optional Polymarket category (`crypto` | `sports` | `politics` |
  /// `science` | `other`). Threaded into PendingBetIntent so the
  /// placement event can include it for analytics. Callers that don't
  /// have a PolymarketEvent in scope can leave this null.
  final String? marketCategory;

  /// Pre-selected Yes/No side for the chosen outcome. The market screen
  /// now resolves the side (binary Yes/No bar, or the per-candidate Yes/No
  /// step) before opening the slip, so the slip opens already scoped.
  final bool initialBuyNo;

  /// Resolved side labels from the market screen (moneyline → team names,
  /// O/U → OVER/UNDER …). When set, the binary toggle + CTA use these
  /// instead of re-parsing the market name (which is unreliable for teams).
  final String? sideLabelPos;
  final String? sideLabelNeg;

  /// The colour of each outcome's line on the market's chart, by index
  /// into [outcomes] (null where it has none). An outcome with one tints
  /// the slip in it ([polyOutcomeFill]: the line's own colour wherever
  /// dark ink reads on it) instead of the green and red of Yes and No;
  /// flipping to an outcome without one goes back to those.
  final List<Color?>? outcomeColors;

  /// The label each outcome's button writes, by index into [outcomes]. A
  /// three-way match (team, draw, team: three winner markets, each bought
  /// on its Yes) passes one per outcome, and the slip shows the three as
  /// side buttons ("Leeds | Draw | Man Utd") in place of a Yes / No pair.
  final List<String>? outcomeLabels;

  /// Optional amount (USDC) to prefill the slip with — e.g. an AI "bet $20 on
  /// Portugal" recommendation. Null leaves the default $10 seed.
  final double? initialAmountUsd;

  /// The event's Gamma negRisk flag — negRisk markets sign against a
  /// different exchange contract. Used as the fallback when the CLOB
  /// probe fails at placement time. Callers without an event in scope
  /// leave the default false (matches the old fail-open behavior).
  final bool negRisk;

  /// Surface the slip was opened from (feed_card | search | hot_events |
  /// group_landing | ledger | market_detail | ...). Analytics only:
  /// polymarket_bet_slip_opened.source and polymarket_bet_placed.entry_source.
  final String source;

  /// The market's event, when the opener has it: a candidate's own Yes /
  /// No page ([PolymarketEvent.isSyntheticBinary]) sends its candidate,
  /// not "Yes" (screens/share/slip_share.dart).
  final PolymarketEvent? event;

  /// SEND MODE (screens/share/send_pick_session.dart): the slip opened
  /// from Send's market search. Its primary sends this pick to a friend
  /// ("Send $10 · Yes", slip_share.dart) and nothing is ever placed;
  /// null: the ordinary slip.
  final SendPickSession? sendPick;

  /// REOPENED from Sal's placing toast (founder, 10 November 2026, on
  /// 2.2.0 (101): "we should just reuse the betslip, the red or green
  /// one"): the slip opens locked on the standing order the slip that was
  /// left had accepted, exactly as it was left (its side's colour, the
  /// money's journey in the keypad's place, the "OK"), following that
  /// order: the orders on its market it looks past (every other one,
  /// [StandingOrderToasts.followSet]). Every way back to an order on its
  /// way opens it so (founder, 11 November 2026, on 2.2.0 (104): no white
  /// journey sheet, no Cancel, "OK", its haptics running again;
  /// standing_order_slips.dart), rebuilt from the order's record where
  /// the left slip was not kept. Null: the ordinary slip.
  final Set<String>? standingEndedBefore;

  final _BetSlipDraft? _sharedDraft;
  final bool _advanced;

  const BetSlipSheet({
    super.key,
    required this.marketQuestion,
    this.marketSlug,
    this.marketImage,
    required this.outcomes,
    this.initialOutcomeIndex = 0,
    this.onDeposit,
    this.ledgerWalletId,
    this.marketEndAt,
    this.marketCategory,
    this.initialBuyNo = false,
    this.sideLabelPos,
    this.sideLabelNeg,
    this.outcomeColors,
    this.outcomeLabels,
    this.initialAmountUsd,
    this.negRisk = false,
    this.source = 'unknown',
    this.event,
    this.sendPick,
    this.standingEndedBefore,
  })  : _sharedDraft = null,
        _advanced = false;

  BetSlipSheet._advanced(BetSlipSheet source, _BetSlipDraft draft)
      : marketQuestion = source.marketQuestion,
        marketSlug = source.marketSlug,
        marketImage = source.marketImage,
        outcomes = source.outcomes,
        initialOutcomeIndex = source.initialOutcomeIndex,
        onDeposit = source.onDeposit,
        ledgerWalletId = source.ledgerWalletId,
        marketEndAt = source.marketEndAt,
        marketCategory = source.marketCategory,
        initialBuyNo = source.initialBuyNo,
        sideLabelPos = source.sideLabelPos,
        sideLabelNeg = source.sideLabelNeg,
        outcomeColors = source.outcomeColors,
        outcomeLabels = source.outcomeLabels,
        initialAmountUsd = source.initialAmountUsd,
        negRisk = source.negRisk,
        source = source.source,
        event = source.event,
        sendPick = source.sendPick,
        standingEndedBefore = null,
        _sharedDraft = draft,
        _advanced = true;

  /// Route name used to identify the bet-slip route when popping back after
  /// an order is placed — see [popAllSheetsDownToBetSlipHost].
  static const routeName = 'polymarket-bet-slip';

  /// The clock the slip's door reads a window by (has it ended, is it still
  /// to start). Tests move it by hand.
  @visibleForTesting
  static DateTime Function() debugClock = DateTime.now;

  static Future<void> show(
    BuildContext context, {
    required String marketQuestion,
    String? marketSlug,
    String? marketImage,
    required List<PolymarketOutcome> outcomes,
    int initialOutcomeIndex = 0,
    VoidCallback? onDeposit,
    String? ledgerWalletId,
    DateTime? marketEndAt,
    String? marketCategory,
    bool initialBuyNo = false,
    String? sideLabelPos,
    String? sideLabelNeg,
    List<Color?>? outcomeColors,
    List<String>? outcomeLabels,
    double? initialAmountUsd,
    bool negRisk = false,
    String source = 'unknown',
    PolymarketEvent? event,
    SendPickSession? sendPick,
    void Function(BetSlipSheet slip)? widePage,
  }) async {
    // A wide market page with the slip in its pane (bet_slip_in_place.dart)
    // takes the slip there instead of a sheet, after the same guards. Its
    // own quiet open (the pane opening on the market on screen, no tap)
    // shows no notice and counts nothing.
    final inPlace = BetSlipInPlaceHost.maybeOf(context);
    final quiet = inPlace?.quietOpen ?? false;
    // No wallet at all (a shared market's guest page): the wallet comes
    // first, then this same slip (share_wallet_gate.dart). A quiet open
    // (the wide page's pane on its own) shows nothing.
    if (ledgerWalletId == null &&
        sendPick == null &&
        ShareWalletGate.needsWallet(context)) {
      if (quiet) return;
      return ShareWalletGate.open(context,
          target: ShareTarget.of(
              investing: false,
              slug: event?.slug ?? marketSlug,
              outcome: outcomes.isNotEmpty &&
                      initialOutcomeIndex >= 0 &&
                      initialOutcomeIndex < outcomes.length &&
                      outcomes.length > 1 &&
                      event != null &&
                      event.outcomes.length > 2
                  ? outcomes[initialOutcomeIndex].name
                  : null),
          pick: ShareWalletPick(
              outcome: outcomes.isNotEmpty &&
                      initialOutcomeIndex >= 0 &&
                      initialOutcomeIndex < outcomes.length
                  ? outcomes[initialOutcomeIndex].name
                  : null,
              buyNo: initialBuyNo),
          resume: () => BetSlipSheet.show(context,
              marketQuestion: marketQuestion,
              marketSlug: marketSlug,
              marketImage: marketImage,
              outcomes: outcomes,
              initialOutcomeIndex: initialOutcomeIndex,
              onDeposit: onDeposit,
              marketEndAt: marketEndAt,
              marketCategory: marketCategory,
              initialBuyNo: initialBuyNo,
              sideLabelPos: sideLabelPos,
              sideLabelNeg: sideLabelNeg,
              outcomeColors: outcomeColors,
              outcomeLabels: outcomeLabels,
              initialAmountUsd: initialAmountUsd,
              negRisk: negRisk,
              source: source,
              event: event,
              widePage: widePage));
    }
    // A Ledger bet answers to Ledger Predictions (`ledger.polymarket`)
    // first, wherever the slip was opened from (the Ledger Predictions
    // tab, search, a market page). Sells, claims and withdrawals keep
    // their own capabilities and never come through here.
    if (ledgerWalletId != null &&
        !ledgerInvestmentAllowed(ledgerPredictionsCapability)) {
      if (!quiet) {
        unawaited(showLedgerInvestmentUnavailable(
            context, ledgerPredictionsCapability));
      }
      return;
    }
    // A market already over (closed, ended, or a short round past its
    // end) never opens a slip: nothing could be placed, and a funded bet
    // would only move money for nothing.
    if (polymarketSlipEnded(
        event: event,
        slug: marketSlug,
        question: marketQuestion,
        endAt: marketEndAt,
        now: debugClock())) {
      if (!quiet) {
        showMessageSnackBar(
            context: context,
            message: context.l10n.builderMarketGone,
            error: true);
      }
      return;
    }
    // A crypto Up-or-Down round past its cutoff (two minutes into a
    // five-minute round, the last 3, 5 and 10 minutes of a 15-minute,
    // hourly and four-hour one: crypto_round.dart's polyRoundBetCutoff) is
    // never bought, from any door (a list's pill, a shared pick, a
    // standing order, a link): from then on only the next round is bet
    // (founder, 12 November 2026). Its market opens instead, unless it is
    // already on screen: the round card has rolled to the next round, any
    // other round's page is read-only with a way to the next one. Before
    // the cutoff the round in play is bet as any market. Sales never come
    // through here.
    if (polyRoundBuyClosed(marketSlug,
        endDate: marketEndAt, now: debugClock())) {
      if (!quiet &&
          event != null &&
          MarketDetailSheet.openRouteFor(event.slug) == null &&
          context.mounted) {
        MarketDetailSheet.show(context,
            event: event,
            onDeposit: onDeposit,
            ledgerWalletId: ledgerWalletId,
            source: source);
      }
      return;
    }
    if (event != null) VenueAnalytics.rememberPolymarketEvent(event);
    final ids = [
      for (final o in outcomes) ...[o.tokenId, o.noTokenId, o.conditionId],
    ];
    if (!ids.any(VenueAnalytics.knowsPolymarket)) {
      final shortLived = marketEndAt != null &&
          marketEndAt.difference(DateTime.now()) < const Duration(hours: 1);
      if (marketCategory != null) {
        VenueAnalytics.rememberPolymarket(
            ids: ids,
            category: marketCategory,
            slug: marketSlug,
            endDate: marketEndAt);
      }
      if (marketCategory == null || !shortLived) {
        unawaited(VenueAnalytics.ensurePolymarket(slug: marketSlug, ids: ids));
      }
    }
    final walletKind = ledgerWalletId != null ? 'ledger' : 'hot';
    TrackingService.setFlowContext(
        flow: 'polymarket_bet',
        step: 'amount',
        venue: 'polymarket',
        walletKind: walletKind);
    if (!quiet) {
    TrackingService.screenView('bet_slip');
    TrackingService.polymarketBetSlipOpened(
      // Same id the placement events use for this market's outcome.
      outcomes.isNotEmpty &&
              initialOutcomeIndex >= 0 &&
              initialOutcomeIndex < outcomes.length
          ? (outcomes[initialOutcomeIndex].tokenId ?? marketSlug ?? '')
          : (marketSlug ?? ''),
      source: source,
      category: marketCategory,
      walletKind: walletKind,
      // The parent event, the market's own question and the side the slip
      // opened on (public Gamma data). An outcome opened as its own screen
      // passes a stand-in event: the parent's id and title are then the
      // ones on record for its tokens.
      eventId: event != null &&
              !event.isSyntheticBinary &&
              RegExp(r'^\d+$').hasMatch(event.id)
          ? event.id
          : null,
      eventSlug: event?.slug ?? marketSlug,
      eventTitle:
          event != null && !event.isSyntheticBinary ? event.title : null,
      marketTitle: marketQuestion,
      outcome: outcomes.isNotEmpty &&
              initialOutcomeIndex >= 0 &&
              initialOutcomeIndex < outcomes.length
          ? outcomes[initialOutcomeIndex].name
          : null,
      extra: {
        'entry_source': source,
        'funding_source': 'venue_balance',
        'prefilled_amount': initialAmountUsd != null && initialAmountUsd > 0,
        'outcome_count': outcomes.length,
        // Which 5-minute window the tap bet on: the card's buttons roll to
        // the next one partway through a window.
        ...polyRoundWindowParams(marketSlug, at: debugClock()),
      },
    );
    }
    // NOTHING is awaited before the sheet is shown. The regional gate
    // used to run here, which meant a tap on an outcome sat on the old
    // screen for up to two network round-trips (provider availability
    // + the capabilities policy fetch, 5s timeouts each) before any
    // pixel of the slip appeared. The gate now runs INSIDE the slip,
    // which paints its chrome, outcome, price and amount immediately
    // and swaps to its own "unavailable here" wall the moment the
    // answer lands — see `_resolveCapabilityGate`. Placement is still
    // gated: `_handleBuyInner` and `_handleLedgerBuy` each re-run
    // `checkPolymarketGeoblock` before any order moves, unchanged.
    // Bet slip is a bottom modal sheet stacked over the market detail.
    // `enableDrag: false` because swipe-to-dismiss BYPASSES PopScope
    // (a long-standing Flutter gap) — that let a user swipe the sheet
    // away mid-placement. Dismissal is via tap-outside (isDismissible),
    // which DOES go through PopScope, so the placing-state lock holds.
    final slip = BetSlipSheet(
        marketQuestion: marketQuestion,
        marketSlug: marketSlug,
        marketImage: marketImage,
        outcomes: outcomes,
        initialOutcomeIndex: initialOutcomeIndex,
        onDeposit: onDeposit,
        ledgerWalletId: ledgerWalletId,
        marketEndAt: marketEndAt,
        marketCategory: marketCategory,
        initialBuyNo: initialBuyNo,
        sideLabelPos: sideLabelPos,
        sideLabelNeg: sideLabelNeg,
        outcomeColors: outcomeColors,
        outcomeLabels: outcomeLabels,
        initialAmountUsd: initialAmountUsd,
        negRisk: negRisk,
        source: source,
        event: event,
        sendPick: ledgerWalletId == null ? sendPick : null,
      );
    if (inPlace != null && inPlace.present(slip)) return;
    // EXPANDED, a browse card's button ([widePage]): never a slip floating
    // over the browse. The market's own page opens with this slip, already
    // counted above, in its side panel ([presentOnPage]).
    if (widePage != null && KuteLayout.isExpanded(context)) {
      widePage(slip);
      return;
    }
    _present(context, slip);
  }

  /// A market page's first slip handed to it by the door that opened the
  /// page ([show]'s `widePage`): into the page's side panel under [under],
  /// as a tap on the page opens it; as the sheet where the page takes no
  /// slips (the window narrowed meanwhile). Nothing is counted again.
  static void presentOnPage(BuildContext under, BetSlipSheet slip) {
    final host = BetSlipInPlaceHost.maybeOf(under);
    if (host != null && host.present(slip)) return;
    _present(under, slip);
  }

  /// The slip's sheet over everything (the root navigator), as [show]
  /// opens it.
  static Future<void> _present(BuildContext context, BetSlipSheet slip) =>
      showKuteModalSheet(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        isDismissible: true,
        enableDrag: false,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.black.withValues(alpha: 0.4),
        routeSettings: const RouteSettings(name: routeName),
        builder: (_) => FastBetScope(
          active: slip.ledgerWalletId == null &&
              polyIsFastBetRound(slip.marketSlug),
          child: slip,
        ),
      );

  /// Opens the slip [left] again, locked on its standing order (Sal's
  /// placing toast's tap, [standingEndedBefore]): the same market, side
  /// and stake as it was left. Nothing is counted again (it is the same
  /// slip, not a new one opened) and no gate runs (nothing new can be
  /// placed from it while its order is on its way).
  static Future<void> reopenStanding(
    BuildContext context,
    BetSlipSheet left, {
    required int selectedIndex,
    required bool buyNo,
    required double amountUsd,
    required Set<String> endedBefore,
  }) =>
      _present(
        context,
        BetSlipSheet(
          marketQuestion: left.marketQuestion,
          marketSlug: left.marketSlug,
          marketImage: left.marketImage,
          outcomes: left.outcomes,
          initialOutcomeIndex: selectedIndex,
          onDeposit: left.onDeposit,
          marketEndAt: left.marketEndAt,
          marketCategory: left.marketCategory,
          initialBuyNo: buyNo,
          sideLabelPos: left.sideLabelPos,
          sideLabelNeg: left.sideLabelNeg,
          outcomeColors: left.outcomeColors,
          outcomeLabels: left.outcomeLabels,
          initialAmountUsd: amountUsd,
          negRisk: left.negRisk,
          source: left.source,
          event: left.event,
          standingEndedBefore: endedBefore,
        ),
      );

  /// Pop the bet slip plus any modal sheets / fullscreen routes that
  /// were stacked above the host (Polymarket / Home). Used before
  /// pushing a result overlay so the user doesn't see the stale slip
  /// or market detail behind it. Pops every ModalBottomSheetRoute
  /// (the slip is one) plus any opaque dialog/fullscreen routes
  /// above the host listing.
  static void popAllSheetsDownToBetSlipHost(NavigatorState navigator) {
    navigator.popUntil((route) {
      if (route is ModalBottomSheetRoute) return false;
      if (route is PopupRoute) return false;
      if (route.settings.name == routeName) return false;
      // PageRouteBuilder used by MarketDetailSheet — pop it too.
      if (route is PageRoute && route.fullscreenDialog) return false;
      return true;
    });
  }

  @override
  ConsumerState<BetSlipSheet> createState() => _BetSlipSheetState();
}

class _BetSlipSheetState extends ConsumerState<BetSlipSheet>
    with SlipIncomingDeposit<BetSlipSheet> {
  late final _BetSlipDraft _draft;
  bool _openingAdvanced = false;

  /// Advanced page only: whether the rarely-touched Details group is
  /// expanded. Purely presentational, so it stays on the page rather
  /// than on the shared draft.
  bool _expertOpen = false;

  /// The slip open in place on a wide market page (bet_slip_in_place
  /// .dart): no sheet around it, no close, its button drawn in it, and a
  /// placed bet or an OK resets it instead of closing it. Null in a sheet
  /// (and on the Advanced page, a route of its own).
  BetSlipInPlaceLink? _inPlace;
  bool _inPlaceRead = false;
  bool get _isInPlace => _inPlace != null;

  /// The keypad took no keys at the last build (a placement, a Ledger
  /// lock): a hardware keyboard types nothing either.
  bool _keypadLocked = false;

  /// Reads the pane's link once (didChangeDependencies).
  void _readInPlace() {
    if (_inPlaceRead) return;
    _inPlaceRead = true;
    if (widget._advanced) return;
    _inPlace = BetSlipInPlaceHost.linkOf(context);
    if (_ownsDraft) _draft.inPlaceParent = _inPlace;
    if (_inPlace != null) HardwareKeyboard.instance.addHandler(_onHardwareKey);
  }

  /// A hardware keyboard types the amount on a slip in place (digits, the
  /// point, backspace), through the keypad's own rules; never while a
  /// text field has the focus, the keypad is locked or another route
  /// covers the page.
  bool _onHardwareKey(KeyEvent event) {
    if (!mounted || !_isInPlace || _keypadLocked) return false;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return false;
    if (ModalRoute.of(context)?.isCurrent == false) return false;
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused != null &&
        (focused.widget is EditableText ||
            focused.findAncestorWidgetOfExactType<EditableText>() != null)) {
      return false;
    }
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isMetaPressed ||
        keyboard.isControlPressed ||
        keyboard.isAltPressed) {
      return false;
    }
    final text = _amountController.text;
    String? next;
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      next = amountBackspace(text);
    } else {
      final ch = event.character;
      if (ch == null || ch.length != 1) return false;
      if (RegExp(r'[0-9]').hasMatch(ch)) {
        next = amountAppendKey(text, ch, maxDecimals: 2);
      } else if (ch == '.' || ch == ',') {
        next = amountAppendKey(text, '.', maxDecimals: 2);
      }
    }
    if (next == null) return false;
    if (next != text) _amountController.text = next;
    return true;
  }

  /// In place, the slip's end (an OK, a placed bet on a page that stays)
  /// gives the pane a fresh slip on the same market; in a sheet, the
  /// sheet closes.
  ///
  /// The panel stays on this market, the fresh slip in it still showing
  /// the money on its way, so Sal's placing toast waits with the page
  /// until that panel goes (founder, 7 December 2026: "If user closes it
  /// show this"; bet_slip_in_place.dart, PlacingToastHold).
  void _leaveInPlace() {
    _onLeave(hold: _inPlace?.toastHold);
    _inPlace?.reset();
  }

  bool get _ownsDraft => widget._sharedDraft == null;

  /// A resting order on one of this slip's outcomes.
  bool _orderIsHere(Order order) {
    for (final o in widget.outcomes) {
      if (order.assetId.isNotEmpty &&
          (o.tokenId == order.assetId || o.noTokenId == order.assetId)) {
        return true;
      }
    }
    return false;
  }

  /// The slip in place a placement ends on: this slip's own, or (the
  /// Advanced page over it) the one it was opened from.
  BetSlipInPlaceLink? get _placeHost =>
      _inPlace ?? (widget._advanced ? _draft.inPlaceParent : null);

  /// The selected token's limit terms (its tick and minimum), read while
  /// a limit is set ([polymarketLimitTermsProvider]); null otherwise.
  PolymarketLimitTerms? _limitTerms;

  /// The tick a limit price is snapped to and checked against: the
  /// market's, else the saved one, else a whole cent.
  double get _limitTick {
    final token = _selectedTokenId;
    final saved = token == null || token.isEmpty
        ? null
        : polymarketTickValue(PolymarketMarketTermsStore.currentTickSize(
            token,
            referencePrice: _limitPrice > 0 ? _limitPrice : null));
    return polymarketUsableTick(_limitTerms?.tick ?? saved);
  }

  /// The venue's minimum for a limit, in shares: the book's, else the
  /// market's, else the usual 5.
  double get _limitMinShares {
    final cid = widget.outcomes[_selectedIndex].conditionId;
    final market = cid == null || cid.isEmpty || _isLedger
        ? null
        : ref.read(polymarketMinOrderSizeProvider(cid)).valueOrNull;
    final min = _limitTerms?.minShares ?? market;
    return min != null && min > 0 ? min : kPolymarketDefaultMinOrderShares;
  }

  /// A limit price at [price] seeded on the tick: at or under it (a buy
  /// never seeds above the market).
  double _limitSeed(double price) => polymarketSnapToTick(
      price, _limitTick,
      snap: PolymarketTickSnap.down);

  /// Why the limit price cannot be placed as it stands (off the tick, out
  /// of range), in the words the page shows under it; null when it can.
  String? get _limitPriceIssue {
    if (!_isLimitMode || _limitPrice <= 0) return null;
    return polymarketLimitIssueText(context.l10n, _limitPrice, _limitTick);
  }
  bool get _showAdvanced => widget._advanced;
  bool get _isLedger => widget.ledgerWalletId != null;
  int get _selectedIndex => _draft.selectedIndex;
  set _selectedIndex(int value) => _draft.selectedIndex = value;
  bool get _buyNo => _draft.buyNo;
  set _buyNo(bool value) => _draft.buyNo = value;
  double get _amount => _draft.amount;
  set _amount(double value) => _draft.amount = value;
  bool get _isLimitMode => _draft.isLimitMode;
  set _isLimitMode(bool value) => _draft.isLimitMode = value;
  double get _limitPrice => _draft.limitPrice;
  set _limitPrice(double value) => _draft.limitPrice = value;
  String? get _limitSideKey => _draft.limitSideKey;
  set _limitSideKey(String? value) => _draft.limitSideKey = value;
  TextEditingController get _amountController => _draft.amountController;

  /// Live-feed hold — the slip can open OUTSIDE the Predictions tab
  /// (Home hot-events feed, AI recommendations) where the shell has the
  /// CLOB stream paused; acquire()/release() keeps it live while up.
  LivePriceNotifier? _livePrices;
  /// The controller this slip warmed the placement on (paired release in
  /// dispose, where `ref` is no longer read).
  PolymarketBetController? _warmedSlip;
  bool _isPlacing = false;

  /// In-play order delay (s) by market while its game is on, read from the
  /// CLOB so the button can say why a live game's order takes a moment.
  final Map<String, int> _liveDelays = {};

  /// When each market's delay was last asked for. A "no delay" answer (a
  /// game not started yet, or a read that failed) is asked again after
  /// [_kLiveDelayReread]: kept for the slip's life, a game that kicked off
  /// while it was open was never seen as live (its wider slippage default
  /// and the button's in-play wait line).
  final Map<String, DateTime> _liveDelayReadAt = {};
  static const Duration _kLiveDelayReread = Duration(seconds: 20);

  void _loadLiveDelay(String? conditionId) {
    if (conditionId == null || conditionId.isEmpty) return;
    final readAt = _liveDelayReadAt[conditionId];
    if (readAt != null &&
        ((_liveDelays[conditionId] ?? 0) > 0 ||
            DateTime.now().difference(readAt) < _kLiveDelayReread)) {
      return;
    }
    _liveDelayReadAt[conditionId] = DateTime.now();
    _liveDelays.putIfAbsent(conditionId, () => 0);
    unawaited(pmLiveOrderDelaySeconds(conditionId).then((seconds) {
      if (!mounted || seconds <= 0) return;
      _updateState(() => _liveDelays[conditionId] = seconds);
    }));
  }

  /// Non-null once the regional / capability gate has come back with a
  /// refusal: the reason to show the user, in the policy's own words.
  /// The gate resolves behind the slip's first frame instead of in
  /// front of it, so a refusal is told INSIDE the sheet rather than
  /// after a blank wait: the market, outcome and amount stay on screen
  /// and the one action is disabled with this reason above it. Null
  /// means "allowed, or not answered yet" — it never unlocks anything,
  /// placement still re-checks. Lives on the draft so the Advanced page
  /// shows the same state.
  String? get _capabilityBlockMessage => _draft.openBlockMessage;

  /// The refusal the action wears now: none while a placement that
  /// passed its own place-time gate is running.
  String? get _tradeBlock => _isPlacing ? null : _capabilityBlockMessage;

  /// The tap stopped before its order existed: the account's one-time
  /// setup (or the price read) failed or ran out of time. Shows the same
  /// "Could not place prediction" notice and Retry a failed placement
  /// does; the status alone was set but nothing on the slip showed it, so
  /// the spinner just stopped.
  bool _prepareFailed = false;

  /// Synchronous re-entrancy guard for [_handleBuy]. `_isPlacing` only
  /// flips AFTER the awaited geoblock check, so a double-tap during that
  /// network round-trip would otherwise run two placements (two intents,
  /// two BTC swaps). Set before the first await, cleared in finally.
  bool _buyInFlight = false;

  /// The under-the-floor button just wrote the market's minimum: the next
  /// build places it when the button there is the bet itself (the same
  /// tap a typed minimum would get), and leaves it written when the
  /// minimum needs the deposit door instead ([_fillMinimum]).
  bool _placeMinimumOnBuild = false;

  /// "Check connection" is asking the venues and the policy again.
  bool _checkingConnection = false;

  /// A send's tap is asking the open gate again ([_sendTapped]).
  bool _sendAsking = false;

  /// From a Deposit door tap until the Move sheet opens (or the tap ends
  /// without one): the top-up is being worked out, and the door says so.
  /// The form is already frozen by [_buyInFlight] for the same span, so
  /// the bet queued behind the deposit is the one on the slip at the tap.
  bool _doorCalculating = false;

  /// The "Add $X to Investments" tap is running the bet through the
  /// normal tap, to be funded from the person's own bitcoin
  /// ([_fundAndPlaceFromBitcoin]) where Dollars fall short.
  bool _bitcoinArmed = false;

  /// The bitcoin genuinely could not cover it at the tap: the Dollars door
  /// opens, prefilled with [_bitcoinFallbackUsd].
  bool _bitcoinFellBack = false;

  /// What the Dollars door is prefilled with when [_bitcoinFellBack]: the
  /// X the tap found missing.
  double? _bitcoinFallbackUsd;

  /// The leg [decideSlipFunding] sized at the "Add" tap, reused by the
  /// confirm it runs when it is for the same X.
  BitcoinLegPlan? _bitcoinTapPlan;

  /// Holds the wallet's own Spark address from when "Add" first shows, so
  /// a tap never waits on the SDK for it (see [_warmBitcoinLeg]).
  ProviderSubscription<AsyncValue<String>>? _ownSparkWarm;

  /// The Bitcoin-funded run this slip started, if any.
  String? _bitcoinRunId;

  /// True while a swap leg is part of the active placement — drives the
  /// 3-step vs single-step progress bar in the placing panel.
  bool _swapNeeded = false;

  /// One balance: the move a short bet would make from Dollars, from the
  /// venue's live estimate (the "Move fee" row, the "Add $X to
  /// Investments" button). Worked out for [_fundingPlanAmount]; null
  /// until read, or while the bet is covered by venue cash.
  OrderFundingPlan? _fundingPlan;
  double? _fundingPlanAmount;
  bool _fundingPlanReading = false;

  /// The Bitcoin conversion's share Orchestra quoted when the plan was
  /// read (null: the fallback spread), for the Bitcoin leg's fee line.
  double? _fundingBitcoinSpread;

  /// The Dollars to Predictions route as Max sizes on it: the venue's
  /// live estimate for a move of the whole reach ([_maxRouteForUsd]), read
  /// once when the ticket first needs it ([_wantMaxRoute]) and again when
  /// that reach changes. "Available" is the figure Max writes (founder, 8
  /// December 2026), so it must not shift when the plan of the stake just
  /// written is read. A read: it moves nothing.
  OrderFundingPlan? _maxRoute;
  double? _maxRouteForUsd;
  bool _maxRouteReading = false;
  DateTime? _maxRouteFailedAt;

  /// A failed read of [_maxRoute] is not asked again for this long; the
  /// figures stand on the stake's own plan, else the fallback share.
  static const _kMaxRouteRetryAfter = Duration(seconds: 30);

  /// What funding the placed bet cost (every leg, estimated), held from
  /// its approval for the receipt's fee. Null when nothing moved.
  double? _placedFundingFeeUsd;

  /// What the spending Bitcoin lands, as the Max chip last counted it
  /// (zero on a Ledger, and while it is too small to swap):
  /// `bet_slip_available_tapped`'s `bitcoin_usd`.
  double _maxBitcoinUsd = 0;

  /// Read once in initState: dispose must not touch `ref`.
  late final VenueCashPuller _venueCashPuller;

  /// The multi-source move a Confirm-time funding's venue cash went under,
  /// and the funding it was for: a Confirm again for the same funding
  /// continues it, so Investing cash already sent straight to Predictions
  /// is never pulled twice.
  String? _moveId;
  double? _moveUsd;
  late final Future<PolymarketMarketWindow?> Function(String conditionId)
      _marketWindowReader;

  /// Latches the success state so the ticket stays locked while the slip
  /// closes, even after the intent provider clears (the BTC auto-fire
  /// nulls it ~600ms after `done`).
  bool _placedSuccess = false;

  /// True once the user has tapped Place Order successfully — used by
  /// `dispose()` to distinguish a "user abandoned the slip" from a
  /// "user placed the bet" close. Without this flag every successful
  /// bet would also emit `bet_slip_abandoned`, inflating drop-off.
  bool get _orderPlaced => _draft.orderPlaced;
  set _orderPlaced(bool value) => _draft.orderPlaced = value;

  /// One-shot guard so `polymarketBetAmountEntered` fires once per slip
  /// lifetime (the first time the amount crosses above 0), not on every
  /// keystroke / rebuild. Reset only on a fresh slip instance.
  bool get _amountEnteredTracked => _draft.amountEnteredTracked;
  set _amountEnteredTracked(bool value) => _draft.amountEnteredTracked = value;
  /// The market order's slippage: the person's pick, else the market's
  /// default (10% on a 5- or 15-minute crypto round, 12% in its last
  /// minute, 5% elsewhere), shown as the maximum price before approval.
  double get _slippagePct =>
      _draft.slippageChoice ??
      polymarketDefaultSlippagePct(
          slug: widget.marketSlug,
          question: widget.marketQuestion,
          endAt: widget.marketEndAt,
          // A game in play (the venue holds its orders for an in-play
          // delay) moves like a short round and starts as wide.
          live: (_liveDelays[
                      widget.outcomes[_selectedIndex].conditionId ?? ''] ??
                  0) >
              0);
  set _slippagePct(double value) => _draft.slippageChoice = value;

  static const _slippageOptions = [1.0, 2.0, 5.0, 10.0];

  /// A market is "binary" whenever it has exactly two outcomes that price
  /// against each other (complementary odds summing to ~1). That covers
  /// Yes/No and every other two-sided market Polymarket hosts: Day/Night,
  /// Even/Odd, On/Off, Heads/Tails, Up/Down, etc. Keying off the structure
  /// instead of the string "yes" stops those markets from flopping into
  /// the less-useful multi-outcome list layout.
  bool get _isBinary {
    if (widget.outcomes.length != 2) return false;
    final a = widget.outcomes[0].price;
    final b = widget.outcomes[1].price;
    // Allow a generous tolerance — thin markets can show sums as far as
    // 0.85–1.15 when the book is quiet.
    return (a + b) > 0.8 && (a + b) < 1.2;
  }

  /// Index of the "positive / yes-equivalent" side for binary rendering
  /// (green, check or up arrow): Yes, Up or Over wherever it sits, else
  /// the first outcome. Colour and glyph only — the order always buys the
  /// outcome at [_selectedIndex].
  int get _positiveIndex =>
      polymarketPositiveIndex([for (final o in widget.outcomes) o.name]);

  /// The label of the binary side at outcome [index]: the title's
  /// semantic pair (UP / DOWN, teams, OVER / UNDER …) matched to the
  /// outcome it names, else the outcome's own name (null). The toggle and
  /// the button both read it, so they always name the outcome that is
  /// bought.
  String? _sideLabelAt(int index) {
    if (widget.outcomes.length != 2 || index < 0 || index > 1) return null;
    final l = _effectiveSideLabels;
    return polymarketBinarySideLabels(
        [for (final o in widget.outcomes) o.name], (pos: l.yes, neg: l.no))?[
      index];
  }

  int get _negativeIndex => 1 - _positiveIndex;

  /// A three-way match ([BetSlipSheet.outcomeLabels]): three side buttons,
  /// each buying its own winner market's Yes.
  bool get _isThreeWay =>
      widget.outcomes.length == 3 &&
      widget.outcomeLabels?.length == 3 &&
      !widget.outcomes.any((o) => o.hasYesNo);

  /// Map an outcome's `name` to the pair of side labels that should appear
  /// on the YES/NO toggle and in the "Predict [side]" CTA. Most candidate
  /// markets are plain YES/NO, but several common shapes read much better
  /// with semantic labels:
  ///
  ///   - Over/Under sub-markets (player props, totals) → OVER / UNDER
  ///   - Odd/Even markets → ODD / EVEN
  ///   - Team-vs-team handicap (e.g. "LGC (-1.5) vs Team Falcons (+1.5)")
  ///     → first-team + sign / second-team + sign ("LGC -1.5" / "FAL +1.5")
  ///
  /// Returns a [_SideLabel] always — defaults to ("YES", "NO") when no
  /// shape matches so callers don't have to null-check.
  _SideLabel _sideLabelFor(String outcomeName) {
    // Centralised in `polymarket_side_labels.dart` so the bet slip and the
    // market-detail buttons always agree (Over/Under, moneyline teams,
    // spread lines, handicap, Odd/Even, else Yes/No).
    final l = polymarketSideLabels(outcomeName);
    return _SideLabel(yes: l.pos, no: l.neg);
  }

  /// Binary-market side labels — caller-resolved override from the market
  /// screen (reliable team names for moneyline) when present, else parsed
  /// from the market name.
  _SideLabel get _effectiveSideLabels {
    if (widget.sideLabelPos != null && widget.sideLabelNeg != null) {
      return _SideLabel(yes: widget.sideLabelPos!, no: widget.sideLabelNeg!);
    }
    return _sideLabelFor(widget.marketQuestion);
  }

  /// True when the SELECTED outcome exposes its own Yes/No sub-market so the
  /// sheet can render the YES/NO side-flip toggle + a "Predict YES/NO" CTA
  /// for that candidate. Used to require `every` outcome to expose hasYesNo,
  /// but Gamma sometimes omits the `noTokenId` on thin or resolved variants
  /// of an event (e.g. handicap sub-markets on Counter-Strike where one side
  /// has no book) — which collapsed the whole sheet back to the bland
  /// "Predict · $X" fallback even when the user's pick had a perfectly
  /// valid Yes/No pair. Keying off the selected row only unlocks the
  /// toggle on a per-row basis. `_isBinary` is still excluded because the
  /// top-of-sheet binary toggle already exposes both sides there.
  bool get _isCandidatePicker =>
      !_isBinary &&
      widget.outcomes.isNotEmpty &&
      _selectedIndex >= 0 &&
      _selectedIndex < widget.outcomes.length &&
      widget.outcomes[_selectedIndex].hasYesNo;

  /// What this slip names its market by: a 5-minute window's own name
  /// ("BTC up or down · 7:20–7:25"), so a bet on the next window is never
  /// read as one on the window the card shows. The slip's market itself
  /// never changes under it.
  String get _shownQuestion =>
      _shownFor(widget.marketQuestion, widget.marketSlug);

  /// The same for an order's own [question] and [slug], without a context:
  /// the receipt comes after awaits, and the funded label runs on.
  String _shownFor(String question, String? slug) =>
      polyRoundWindowName(_windowL10n, slug, use24h: _window24h) ?? question;
  late AppLocalizations _windowL10n;
  bool _window24h = false;

  /// Which window this slip opened on (`current` or `next`), for its
  /// events: read once when it opens, its Advanced page reading the same,
  /// so a slip on the next window stays a bet placed for it after that
  /// window has started.
  String? get _roundWindow => _draft.roundWindow;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _readInPlace();
    _windowL10n = context.l10n;
    _window24h = MediaQuery.maybeAlwaysUse24HourFormatOf(context) ?? false;
    _draft.roundWindow ??=
        polyRoundWindowParam(widget.marketSlug, BetSlipSheet.debugClock());
  }

  @override
  void initState() {
    super.initState();
    if (widget._sharedDraft case final draft?) {
      _draft = draft;
    } else {
      // An amount carried in (a deposit's come-back, a builder leg, Sal)
      // opens the slip on it; otherwise it opens empty, typed from zero,
      // and the button offers the market's minimum ([_placeMinimum]).
      final carried =
          widget.initialAmountUsd != null && widget.initialAmountUsd! > 0;
      final amount = carried ? widget.initialAmountUsd! : 0.0;
      _draft = _BetSlipDraft(
        selectedIndex:
            widget.initialOutcomeIndex.clamp(0, widget.outcomes.length - 1),
        buyNo: widget.initialBuyNo,
        amount: amount,
        amountText: !carried
            ? ''
            : amount == amount.roundToDouble()
                ? amount.toStringAsFixed(0)
                : amount.toStringAsFixed(2),
      )..amountMethod = carried ? 'prefill' : 'none';
      _amountController.addListener(_onAmountChanged);
    }
    _draft.addListener(_onDraftChanged);
    // Reopened from Sal's placing toast: locked on the order the left
    // slip accepted, as that slip was once it accepted.
    if (widget.standingEndedBefore case final ended?) {
      _standingAccepted = true;
      _standingTokenId = _selectedTokenId;
      _standingEndedBefore = ended;
      // Reopened on an order on record: its record going is its end.
      final token = _standingTokenId;
      _standingSeen = token != null &&
          _standingOrderIn(ref.read(standingOrdersProvider), token, ended) !=
              null;
    }
    if (!_isLedger) _loadLiveDelay(widget.outcomes[_selectedIndex].conditionId);
    _venueCashPuller = ref.read(venueCashPullerProvider);
    _marketWindowReader = ref.read(polymarketMarketWindowReaderProvider);

    // Hold the live-price feed while the slip is up — it can open from
    // surfaces outside the Predictions tab (Home hot-events feed, AI
    // recommendations) where the shell has the stream paused. acquire()
    // BEFORE addTokens so the tokens subscribe on the revived socket;
    // paired release() in dispose.
    _livePrices = ref.read(livePriceProvider.notifier);
    _livePrices!.acquire();

    // Subscribe this market's tokens to live price WebSocket. For
    // candidate-picker events each outcome also has a `noTokenId`; we
    // must subscribe to those too, otherwise the No-leg's live price
    // never populates and the share-calc fallback lands on the Yes
    // price instead, which produces wildly wrong share counts.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tokenIds = <String>[];
      for (final o in widget.outcomes) {
        if (o.tokenId != null && o.tokenId!.isNotEmpty) {
          tokenIds.add(o.tokenId!);
        }
        if (o.noTokenId != null && o.noTokenId!.isNotEmpty) {
          tokenIds.add(o.noTokenId!);
        }
      }
      if (tokenIds.isNotEmpty) {
        _livePrices?.addTokens(tokenIds);
      }
      // Warm what the tap would otherwise fetch: the venue connection,
      // the saved market terms and fee curve, the builder code. The
      // live book comes through the feed subscribed above.
      if (_warmedSlip == null) {
        final controller = ref.read(polymarketBetControllerProvider);
        _warmedSlip = controller;
        controller.warmSlip(
            tokenId: widget.outcomes[_selectedIndex].tokenId ?? '');
      }
    });

    // Resolve the regional / capability gate behind the first frame.
    // Only the root slip runs it — Advanced is pushed from an already
    // resolved slip and shares its draft.
    if (!widget._advanced) {
      unawaited(_resolveCapabilityGate());
      // A refusal worked out at open belongs to the network it was asked
      // on: after a resume, a network or VPN change, or a venue answer
      // that flipped, the gate asks again and lifts it when it is gone.
      RegionFreshness.answers.addListener(_onRegionAnswers);
    }
  }

  void _onRegionAnswers() {
    if (!mounted || _isPlacing || _buyInFlight) return;
    if (_draft.openBlockMessage == null && _draft.openOfflineNote == null) {
      return;
    }
    unawaited(_resolveCapabilityGate());
  }

  /// Ask the policy whether this user may place a prediction at all.
  ///
  /// Same two checks (and the same refusal copy) that
  /// `checkPolymarketGeoblock` runs — they just no longer hold the
  /// sheet back. A refusal disables the slip's one action and puts the
  /// reason above it ([CapabilityBlockNote]); the market stays readable.
  /// This
  /// grants nothing: placement still calls `checkPolymarketGeoblock`
  /// at its own choke points.
  Future<void> _resolveCapabilityGate() async {
    String? message;
    var regionBlocked = false;
    // The policy's own reason (country_blocked, policy_unavailable,
    // offline_grace, …), so bet_slip_abandoned says why the slip stopped.
    var reason = 'capability_unavailable';
    var offline = false;
    CapabilityUnavailableException? denial;
    try {
      await RuntimeCapabilitiesService.instance
          .ensureAllAllowed(_betCapabilities());
    } on ProviderAvailabilityException catch (error) {
      message = error.availability.message;
      regionBlocked =
          error.availability.status == ProviderAvailabilityStatus.restricted;
    } on CapabilityUnavailableException catch (error) {
      final decision = error.decision;
      message = decision.message;
      regionBlocked = decision.regionBlocked;
      if (decision.reason.isNotEmpty) reason = decision.reason;
      offline = decision.offline;
      denial = error;
    }
    if (!mounted || _isPlacing || _buyInFlight) return;
    if (message == null) {
      // Allowed. A refusal shown earlier (a stale region answer, asked
      // again after a network change or resume) goes away. When that is
      // the last check standing in for a policy that cannot be reached
      // (offline grace), say so above the button, which stays enabled.
      String? offlineNote;
      for (final id in _betCapabilities()) {
        final decision = RuntimeCapabilitiesService.instance.decision(id);
        if (decision.offline) {
          offlineNote = decision.message;
          break;
        }
      }
      if (_draft.openBlockMessage != null) {
        // The refusal no longer stands, so it is not why the slip stops.
        _draft.stopReason = null;
        _draft.lastErrorCategory = null;
      }
      if (_draft.openBlockMessage != null ||
          _draft.openOfflineNote != offlineNote) {
        _updateState(() {
          _draft.openBlockMessage = null;
          _draft.openBlockRegion = false;
          _draft.openOfflineNote = offlineNote;
        });
      }
      return;
    }
    // Gone, or the user already committed — leave the slip be. A refusal
    // that lands mid-placement is caught by the place-time gate, so the
    // UI must not be swapped out from under it.
    if (offline) {
      _updateState(() => _draft.openOfflineNote = message);
      return;
    }
    // Counted once per refusal shown, not again for each re-check that
    // confirms it.
    if (regionBlocked && _draft.openBlockMessage == null) {
      TrackingService.polymarketGeoblockedShown();
      if (denial != null) {
        TrackingService.capabilityRegionBlocked(denial.capability,
            blockedBy: denial.decision.blockedBy,
            surface: widget.sendPick != null ? kSendModeSlipSource : 'bet_slip');
      }
    }
    _stopped(regionBlocked ? 'geoblocked' : reason);
    _draft.lastErrorCategory = reason;
    _updateState(() {
      _draft.openBlockMessage = message;
      _draft.openBlockRegion = regionBlocked;
    });
  }

  /// "Check connection" on a region refusal (founder decision, October
  /// 2026): the person says their connection changed, so the venues and
  /// Kute's policy are asked again ([RegionFreshness.checkConnection]).
  /// Allowed now: the refusal goes and the button is the bet again,
  /// ready to place. Still restricted: the refusal stays, with the soft
  /// failure tap, and the button can be tapped again. A check that could
  /// not be made never shows restricted.
  Future<void> _checkConnection() async {
    if (_checkingConnection) return;
    setState(() => _checkingConnection = true);
    await RegionFreshness.checkConnection();
    if (!mounted) return;
    if (!RegionFreshness.regionRefused(capabilities: _betCapabilities())) {
      _draft.stopReason = null;
      _draft.lastErrorCategory = null;
      _updateState(() {
        _checkingConnection = false;
        _draft.openBlockMessage = null;
        _draft.openBlockRegion = false;
      });
      // The rest of the open gate (an offline note), as when the slip
      // opened.
      if (!widget._advanced) unawaited(_resolveCapabilityGate());
      return;
    }
    setState(() => _checkingConnection = false);
    moneyFailureFeedbackAfterBand(() => mounted && _checkingConnection);
  }

  /// Founder decision, 11 November 2026: pre-funding is removed. A change
  /// on the slip (an amount typed, tapped or held, the outcome, the order)
  /// only repaints it: no money moves, no approval is asked and nothing
  /// is queued before Confirm.
  void _onDraftChanged() {
    if (!mounted) return;
    setState(() {});
    // The outcome picked now may be another market of the game (each
    // team's own): its in-play delay is read here, not only at open. A
    // free read; it moves nothing.
    if (_ownsDraft && !_isLedger) {
      _loadLiveDelay(widget.outcomes[_selectedIndex].conditionId);
    }
  }

  /// A 5- or 15-minute round, or a game in play, else null: the
  /// `market_kind` a funded order's analytics carry. A label only.
  FastMarketKind? get _fastMarketKind => fastMarketKind(
      slug: widget.marketSlug,
      question: widget.marketQuestion,
      endAt: widget.marketEndAt,
      live: (_liveDelays[widget.outcomes[_selectedIndex].conditionId ?? ''] ??
              0) >
          0);

  /// The accept is done and the bet's money is on its way as a standing
  /// order (standing_orders/). The slip stays up, locked as it always was
  /// while placing (founder, 10 November 2026: "the same bottom modal
  /// sheet we had before when it was locked ... only difference is that
  /// we allow the user to leave"): the keypad folded, the money's journey
  /// in its place, the bar's button on the running step, then the result.
  /// From here the person can leave it (a tap above it, or back), which
  /// never cancels the order ([_onLeave]); the bar's button is "OK", which
  /// leaves it too, while the order is on its way ([_standingOkCta]).
  void _closeForStandingOrder() {
    if (!mounted) return;
    _standingTokenId = _selectedTokenId;
    if (!_standingAccepted) _updateState(() => _standingAccepted = true);
  }

  /// The orders on the slip's market that had already ended when it first
  /// looked after its accept: never this accept's own. Null: not looked
  /// yet.
  Set<String>? _standingEndedBefore;

  /// The accept made a standing order of this slip's bet (see
  /// [_closeForStandingOrder]): the slip may be left while it places.
  /// Reset by every new try.
  bool _standingAccepted = false;

  /// The market the standing order is on (the outcome's token).
  String? _standingTokenId;

  /// The person left the slip while its order goes on: every progress
  /// haptic of the slip (the band's pull, the steps' taps) stops at once,
  /// and nothing the slip still hears navigates.
  bool _left = false;

  /// A new try on this slip: the lock is the placing lock again until
  /// its own accept.
  void _resetStanding() {
    _standingAccepted = false;
    _standingTokenId = null;
    _standingEndedBefore = null;
    _standingSeen = false;
  }

  /// Whether this slip's accepted order is still on its way: from the
  /// accept (before its record exists) until it ends. Watched, so the
  /// button gives way to the result the moment it is known.
  bool _standingOnItsWay() {
    if (!_standingAccepted || _left || _placedSuccess) return false;
    final token = _standingTokenId;
    if (token == null) return false;
    final ended = _standingEndedBefore ??= {
      for (final o in ref.read(standingOrdersProvider))
        if (o.venue == StandingOrderVenue.predictions &&
            o.marketKey == token &&
            !o.isOpen)
          o.id,
    };
    // This accept's order (newest on the market that had not ended
    // before it); null until its record exists, which is on its way too
    // while its queued bet is. A record seen and then gone ended quietly
    // (resting on the book, or over with nothing to say): never "on its
    // way" for good (founder, 12 November 2026, on 2.2.0 (110): a live
    // game's bet "got stuck here at placing").
    final state = ref.watch(standingOrdersProvider
        .select((all) => _standingOrderIn(all, token, ended)?.state));
    if (state != null) {
      _standingSeen = true;
      return !state.isTerminal;
    }
    if (_standingSeen) return false;
    return ref.watch(pendingPolymarketBetProvider.select((p) => p != null)) ||
        _isPlacing;
  }

  /// This slip's accepted order has been on record ([_standingOnItsWay]).
  bool _standingSeen = false;

  /// This slip's accepted order, when on record.
  StandingOrder? _standingOrder() {
    final token = _standingTokenId;
    final ended = _standingEndedBefore;
    if (!_standingAccepted || token == null || ended == null) return null;
    return _standingOrderIn(ref.read(standingOrdersProvider), token, ended);
  }

  /// This slip's accepted order among [all]: the newest on [token] not in
  /// [ended].
  static StandingOrder? _standingOrderIn(
      List<StandingOrder> all, String token, Set<String> ended) {
    StandingOrder? found;
    for (final o in all) {
      if (o.venue == StandingOrderVenue.predictions &&
          o.marketKey == token &&
          !ended.contains(o.id)) {
        found = o;
      }
    }
    return found;
  }

  /// The bar's button while the order is on its way: the busy button as
  /// it is (Sal working on it, in the slip's own look), saying "OK" and
  /// taking the tap, which closes the slip exactly as leaving it does
  /// (founder, 10 November 2026, on 2.2.0 (99): "instead of cancel, we
  /// should say ok"): the order goes on, nothing is cancelled. There is
  /// no Cancel anywhere (founder, 11 November 2026, on 2.2.0 (104): "Say
  /// OK, don't allow for cancel"). Null once the result is known.
  Widget? _standingOkCta(Color selectedColor) {
    if (!_standingOnItsWay()) return null;
    return PolySlipCta(
      key: const ValueKey('bet-slip-standing-ok'),
      color: selectedColor,
      // Dark on the white button, as the busy step (founder decision).
      neutral: true,
      isBusy: true,
      tapWhileBusy: true,
      busyLabel: context.l10n.ok,
      enabled: true,
      onTap: _isInPlace
          ? _leaveInPlace
          : () => Navigator.of(context).maybePop(),
      label: context.l10n.ok,
      band: false,
    );
  }

  /// The slip is going (didPop; OK, the X, a tap above, back or a swipe
  /// down): once it had a standing order, its haptics stop now, and while
  /// that order is still on its way Sal's placing toast takes over at the
  /// top (standing_order_toasts.dart: Sal and the words, no spinner, no
  /// Cancel, closable). While the slip is up it never shows. [hold]: the
  /// slip's panel stays on its market (a laptop's "OK", [_leaveInPlace]),
  /// so the toast is handed to the page, which shows it once the panel
  /// goes.
  void _onLeave({PlacingToastHold? hold}) {
    if (!_standingAccepted || _left) return;
    _updateState(() => _left = true);
    final token = _standingTokenId;
    if (_placedSuccess || token == null) return;
    final container = ProviderScope.containerOf(context, listen: false);
    final ended = _standingEndedBefore;
    final now = _placingToastNow(container, token, ended);
    if (!now.show) return;
    final order = now.order;
    // Any tap on this order (the toast, its Overview card, its Activity
    // row) opens this slip again, locked on this order, as it is being
    // left (founder, on 2.2.0 (101): "we should just reuse the betslip,
    // the red or green one"; on 2.2.0 (104): never the white journey
    // sheet, no Cancel, the haptics running again):
    // standing_order_slips.dart.
    final left = widget;
    final selectedIndex = _selectedIndex;
    final buyNo = _buyNo;
    final amount = _amount;
    StandingOrderSlips.remember(
      venue: StandingOrderVenue.predictions,
      marketKey: token,
      orderId: order?.id,
      endedBefore: _standingEndedBefore,
      open: (root, follow) => BetSlipSheet.reopenStanding(root, left,
          selectedIndex: selectedIndex,
          buyNo: buyNo,
          amountUsd: amount,
          endedBefore: follow),
    );
    final l10n = context.l10n;
    final title = widget.marketQuestion;
    if (hold != null) {
      // Asked again when the panel goes: an order that ended meanwhile
      // has its own toast, or none.
      hold.keep(StandingOrderVenue.predictions, token, (at) {
        final root = kuteRootContext(at);
        if (root == null) return;
        final later = _placingToastNow(
            ProviderScope.containerOf(root, listen: false), token, ended);
        if (!later.show) return;
        StandingOrderToasts.placing(root, l10n,
            venue: StandingOrderVenue.predictions,
            marketKey: token,
            marketTitle: title,
            order: later.order);
      });
      return;
    }
    // The root overlay (root_navigator.dart); this slip's own context
    // only where the app has no root key.
    StandingOrderToasts.placing(kuteRootContext(context), l10n,
        venue: StandingOrderVenue.predictions,
        marketKey: token,
        marketTitle: title,
        order: order);
  }

  /// Whether Sal's placing toast has something to say about the slip's
  /// order on [token] now, and the order it is about ([ended]: the orders
  /// there the slip looks past). This slip's own order when it is on
  /// record, else the open one on its market. Only a bet still on its way
  /// gets the toast: not one that ended on the slip, nor one waiting on a
  /// new price (Sal asks about that).
  static ({bool show, StandingOrder? order}) _placingToastNow(
      ProviderContainer container, String token, Set<String>? ended) {
    final mine = ended == null
        ? null
        : _standingOrderIn(container.read(standingOrdersProvider), token, ended);
    if (mine != null && mine.state.isTerminal) return (show: false, order: mine);
    final order = mine ??
        StandingOrderToasts.openOn(
            container, StandingOrderVenue.predictions, token);
    final status = container.read(pendingPolymarketBetProvider)?.status;
    final over = status == PendingBetStatus.failed ||
        status == PendingBetStatus.done ||
        order?.state == StandingOrderState.needsApproval ||
        (order == null && status == null);
    return (show: !over, order: order);
  }

  /// Reopened from the placing toast ([BetSlipSheet.standingEndedBefore])
  /// and its order still on its way: the slip is locked as the left one
  /// was while it placed (the ticket inert, the "OK" its button).
  bool _followingStanding() =>
      widget.standingEndedBefore != null && _standingOnItsWay();

  /// The legs a funding of [fundUsd] takes (Dollars first, then the
  /// Investing cash), less what an earlier try of [moveId] already sent
  /// straight here. Moves nothing; null when it cannot be read.
  Future<VenueCashPlan?> _planVenueCashLegs(double fundUsd,
      {String? moveId}) async {
    try {
      final earlier = moveId == null ? null : MultiSourceMoveStore.get(moveId);
      return await _venueCashPuller
          .plan(
            neededUsd: max(0.0, fundUsd - (earlier?.directDeliveredUsd ?? 0)),
            exclude: OneBalanceVenue.predictions,
            destination: VenueCashDestination.predictions,
          )
          .timeout(const Duration(seconds: 8));
    } catch (_) {
      return null;
    }
  }

  /// The CLOB's word on this slip's market, or null when unread.
  Future<PolymarketMarketWindow?> _readMarketWindow() async {
    final conditionId = widget.outcomes[_selectedIndex].conditionId;
    if (conditionId == null || conditionId.isEmpty) return null;
    try {
      return await _marketWindowReader(conditionId);
    } catch (_) {
      return null;
    }
  }

  /// Whether this market can take a funded bet, asked at Confirm (audit
  /// P1-5): it takes orders, by the CLOB's own word, and a short round
  /// has not ended. One that may end before the money lands is funded all
  /// the same: the standing order places nothing on a round that ended or
  /// a price past the approval, and the slip's Retry opens the series'
  /// next round (founder, 23 October 2026). An unread market does not
  /// block.
  /// A crypto round that reached its cutoff while the slip was open
  /// ([polyRoundBuyClosed]) is over for this bet too: nothing moves for it.
  PredictionsFundingBlock? _fundingBlockFor(PolymarketMarketWindow? market) =>
      predictionsFundingBlock(
        market: market,
        endAt: widget.marketEndAt,
        fastRound: isPolymarketFastRound(
            slug: widget.marketSlug,
            question: widget.marketQuestion,
            endAt: widget.marketEndAt),
      ) ??
      (polyRoundBuyClosed(widget.marketSlug,
              endDate: widget.marketEndAt, now: BetSlipSheet.debugClock())
          ? PredictionsFundingBlock.ended
          : null);

  /// Says why nothing was funded: the market is over.
  void _showFundingBlock(PredictionsFundingBlock block) {
    _stopped('market_ended');
    PolymarketPlacementDiagnostics.declined('market_${block.name}');
    PolymarketPlacementTimeline.finish('declined',
        reason: 'market_${block.name}');
    if (!mounted) return;
    showMessageSnackBar(
      context: context,
      message: context.l10n.builderMarketGone,
      error: true,
    );
  }

  void _updateState(VoidCallback update) {
    setState(update);
    _draft.changed();
  }

  Future<void> _openAdvanced() async {
    if (_openingAdvanced ||
        _isPlacing ||
        _buyInFlight ||
        _draft.ledgerBusy ||
        _draft.ledgerPending) {
      return;
    }
    // Withheld Advanced opens nothing; the shared sheet says why.
    if (!advancedTradingOffered(
        context, ref.read(runtimeCapabilitiesProvider))) {
      return;
    }
    _openingAdvanced = true;
    FocusManager.instance.primaryFocus?.unfocus();
    HapticFeedback.selectionClick();
    _trackStep('advanced');
    // From the market page's side panel (EXPANDED) Advanced opens as the
    // same side panel, over it (kute_wide_frames.dart, KuteSideFlow).
    if (_isInPlace) KuteSideFlow.arm();
    try {
      await Navigator.of(context, rootNavigator: true).push<void>(
        // The page; the shared panel on EXPANDED (kute_form_panel_route).
        kuteFormPanelRoute(
          context,
          settings: const RouteSettings(name: BetSlipSheet.routeName),
          builder: (_) => BetSlipSheet._advanced(widget, _draft),
        ),
      );
    } finally {
      _openingAdvanced = false;
      // Back from Advanced discards what was set there: the plain slip is
      // always a plain market prediction (owner decision). Limit orders
      // are placed from the Advanced page itself.
      if (mounted) _resetAdvancedDraft();
    }
  }

  /// Returns every Advanced-only setting to the slip's opening state; the
  /// side, amount and outcome stay as they were.
  void _resetAdvancedDraft() {
    _updateState(() {
      _draft.isLimitMode = false;
      _draft.limitPrice = 0;
      _draft.limitSideKey = null;
      _draft.limitEdited = false;
      _draft.slippageChoice = null;
    });
  }

  void _onAmountChanged() {
    // The typed value is dollars, whatever the Settings currency: 10 is
    // $10 of USDC, and that is the stake the order is built from.
    final usdc = double.tryParse(_amountController.text) ?? 0.0;
    if (!_fillingAmount) {
      _draft.amountMethod = 'keypad';
      _spendAllBudgetUsd = null;
    }
    // A stake above what the "Dollars" row wrote is no longer that pick.
    final dollarsPick = _draft.dollarsOnlyMaxUsd;
    if (dollarsPick != null && usdc > dollarsPick + 1e-9) {
      _draft.dollarsOnlyMaxUsd = null;
    }
    // The keypad writes the raw typed string, so a keystroke that leaves
    // the parsed value alone ('10' -> '10.' -> '10.0') still has to
    // repaint the big figure. Always rebuild, only assign when it moved.
    _updateState(() {
      if (usdc != _amount) _amount = usdc;
    });
    _maybeTrackAmountEntered();
  }

  /// Fire `polymarketBetAmountEntered` once, the first time the user
  /// enters a positive amount. Guarded by `_amountEnteredTracked` so
  /// it never repeats on subsequent keystrokes. marketId follows the
  /// slip's convention of using the (public) market question.
  void _maybeTrackAmountEntered() {
    if (_amountEnteredTracked || _amount <= 0) return;
    _amountEnteredTracked = true;
    TrackingService.polymarketBetAmountEntered(
      marketId: widget.marketQuestion,
    );
  }

  /// Fire `polymarketOutcomeChipTapped` from every outcome-selection
  /// site (binary toggle, candidate rows, Over/Under pills). Lives in
  /// onTap handlers (never build()), so each call maps to a real user
  /// tap — no rebuild dedupe needed.
  void _trackOutcomeChip(String outcome) {
    TrackingService.polymarketOutcomeChipTapped(
      marketId: widget.marketQuestion,
      outcome: outcome,
    );
  }

  // ── Analytics: flow + inputs ────────────────────────────────────────

  bool _fillingAmount = false;

  /// The spendable cash when Max was tapped, kept until the amount is
  /// edited. It rides the pending bet so preparation re-sizes the stake
  /// against the executable best ask (see `PendingBetIntent`).
  double? _spendAllBudgetUsd;

  /// The stake on the slip is the one the Max choice's "Dollars" row
  /// wrote, or less ([_BetSlipDraft.dollarsOnlyMaxUsd]): this bet's
  /// funding takes no Bitcoin leg, the Investing cash covers what Dollars
  /// lack ([decideOrderSources], `useBitcoin: false`). A typed stake with
  /// no such pick keeps the founder's order (Bitcoin before the other
  /// venue).
  bool get _fundDollarsOnly {
    final pick = _draft.dollarsOnlyMaxUsd;
    return !_isLedger && pick != null && _amount > 0 && _amount <= pick + 1e-9;
  }

  /// The price Max sized its fee reserve at, which the Deposit-door check
  /// below uses too so a Max stake never reads as unaffordable.
  double? _maxFeePrice;
  String get _settingsScope => 'bet_slip_${identityHashCode(_draft)}';

  String? get _selectedTokenId => polymarketSelectedTokenId(
      widget.outcomes, _selectedIndex,
      buyNo: _isCandidatePicker && _buyNo);

  String get _outcomeSide {
    if (_isBinary) return _selectedIndex == _positiveIndex ? 'yes' : 'no';
    if (_isCandidatePicker) return _buyNo ? 'no' : 'yes';
    return 'multi';
  }

  /// What the person has entered so far. No ref reads: also used from
  /// dispose.
  Map<String, Object> _slipInputs() {
    final hasOutcome =
        _selectedIndex >= 0 && _selectedIndex < widget.outcomes.length;
    return {
      ...polyRoundWindowParams(widget.marketSlug,
          window: _roundWindow, at: BetSlipSheet.debugClock()),
      'venue': 'polymarket',
      'entry_source': widget.source,
      'wallet_kind': _isLedger ? 'ledger' : 'hot',
      'funding_source': 'venue_balance',
      'smart_funding': false,
      ...TrackingService.moneyParams(
          amountUsd: _amount, asset: 'usdc', amount: _amount),
      'amount_method': _draft.amountMethod,
      'order_type': _isLimitMode ? 'limit' : 'market',
      if (_isLimitMode && _limitPrice > 0)
        'limit_price': (_limitPrice * 10000).round() / 10000,
      if (!_isLimitMode) 'slippage_bps': VenueAnalytics.bps(_slippagePct),
      'advanced_used': _usesAdvanced,
      'outcome_side': _outcomeSide,
      if (hasOutcome)
        'market_outcome': widget.outcomes[_selectedIndex].name.toLowerCase(),
      'bet_type': polymarketMarketType(widget.marketQuestion,
          outcome: hasOutcome ? widget.outcomes[_selectedIndex].name : null),
      if (widget.marketSlug != null) 'market_slug': widget.marketSlug!,
    };
  }

  Map<String, Object> _kindParams() => VenueAnalytics.pmKindParams([
        _selectedTokenId,
        if (_selectedIndex >= 0 && _selectedIndex < widget.outcomes.length)
          widget.outcomes[_selectedIndex].conditionId,
        widget.marketSlug,
      ], fallbackCategory: widget.marketCategory);

  /// Every policy gate this bet needs: opening predictions, plus the
  /// sports or politics gate when the market is one. The same list is
  /// checked when the slip opens and at the tap, for the spending wallet
  /// and for a Ledger alike.
  List<String> _betCapabilities() => polymarketBetCapabilities(
      _kindParams()['market_category'] as String?, const []);

  /// A real step transition: amount → advanced → review → approval →
  /// deposit | placing.
  void _trackStep(String step) {
    if (_draft.flowStep == step) return;
    _draft.flowStep = step;
    TrackingService.setFlowStep(step);
    TrackingService.track('polymarket_bet_step', params: {
      'step': step,
      ..._kindParams(),
      ..._slipInputs(),
    });
  }

  /// Why the ticket stopped short of an order (the abandon reason).
  void _stopped(String reason, {Object? error}) {
    _draft.stopReason = reason;
    if (error != null) {
      _draft.lastErrorCategory = TrackingService.errorCategory(error);
    }
  }

  /// The person committed: one polymarket_bet_submitted per order, and the
  /// ticket's settings staged so the placed / failed event carries them.
  void _trackSubmitted({Map<String, Object> extra = const {}}) {
    final inputs = {..._slipInputs(), ..._feeEstimateParams()};
    final token = _selectedTokenId;
    if (token != null) {
      VenueAnalytics.stage('pm', token, {
        for (final k in const [
          'entry_source',
          'funding_source',
          'smart_funding',
          'amount_method',
          'limit_price',
          'slippage_bps',
          'advanced_used',
          'outcome_side',
          'bet_type',
          'fee_shown_usd',
          'fee_shown_basis',
          'funding_fee_estimated_usd',
          'funding_legs',
          'funding_sources',
          'window',
        ])
          if (inputs[k] != null) k: inputs[k]!,
      });
    }
    _draft.flowStep = 'submitted';
    TrackingService.setFlowStep('submitted');
    TrackingService.track('polymarket_bet_submitted', params: {
      ..._kindParams(),
      ...inputs,
      'time_in_flow_ms':
          DateTime.now().difference(_draft.openedAt).inMilliseconds,
      'time_in_flow_bucket': VenueAnalytics.timeInFlowBucket(
          DateTime.now().difference(_draft.openedAt)),
      ...extra,
    });
  }

  /// The fees the slip showed at submit, for the submitted event and the
  /// staged ticket (so the placed / failed event carries them):
  /// `fee_shown_usd` with `fee_shown_basis: estimate`, the venue's fee
  /// curve with Kute's at the price the slip shows for the stake (the
  /// venue reports no fee with the fill, so what the slip shows is always
  /// an estimate, named as one; UX analytics, never revenue), and the
  /// funding legs ([fundingFeeAnalytics]) when the stake needs a move.
  /// Never a balance; reads nothing new.
  Map<String, Object> _feeEstimateParams() {
    final out = <String, Object>{};
    if (_amount <= 0) return out;
    final token = _selectedTokenId;
    if (token != null && token.isNotEmpty) {
      try {
        final terms = ref.read(polymarketFeeTermsProvider(token)).valueOrNull;
        final price = _slipIntent()?.expectedPrice;
        if (terms != null && price != null && price > 0) {
          final fee = terms.totalFee(_amount / price, price);
          if (fee.isFinite && fee > 0) {
            out['fee_shown_usd'] = (fee * 100).ceil() / 100;
            out['fee_shown_basis'] = 'estimate';
          }
        }
      } catch (_) {
        // An estimate only; the event goes without it.
      }
    }
    if (!_isLedger) {
      final plan = _fundingPlanAmount == _amount ? _fundingPlan : null;
      if (plan != null && plan.fundUsd > 0) {
        try {
          out.addAll(fundingFeeAnalytics(_fundingFees(plan)));
        } catch (_) {}
      }
    }
    return out;
  }

  /// Switch between USDC and BTC entry. Carries the current `_amount` across
  /// modes — flipping to BTC converts USDC → sats via the live rate, flipping
  /// back converts sats → USDC. If the rate is unavailable we no-op the
  /// switch so the user can't end up entering sats with a zero rate.

  @override
  void dispose() {
    _maxChoiceAmounts.dispose();
    if (!widget._advanced) {
      RegionFreshness.answers.removeListener(_onRegionAnswers);
    }
    if (_isInPlace) HardwareKeyboard.instance.removeHandler(_onHardwareKey);
    // Abandonment funnel signal — fires only when the user dismissed
    // the slip without proceeding to place an order. We pass the
    // market question as `market_id` (truncated to 80 chars by the
    // service) since BetSlipSheet doesn't carry a true marketId; the
    // question is already public-facing on Polymarket so this is
    // analytics-safe. `had_amount` / `had_outcome_selected` give the
    // dashboard a 4-way breakdown of abandonment shape (no amount,
    // no outcome, partial, full-intent).
    // The pane's own quiet slip (bet_slip_in_place.dart) was never opened
    // by a tap: left without an amount, it is not an abandoned slip.
    final quietUntouched =
        (_inPlace?.quiet ?? false) && !(_amount > 0);
    if (_ownsDraft && !_orderPlaced && !quietUntouched) {
      try {
        TrackingService.betSlipAbandoned(
          marketId: widget.marketQuestion,
          hadAmount: _amount > 0,
          hadOutcomeSelected: widget.outcomes.isNotEmpty,
          extra: {
            ..._slipInputs(),
            'step': _draft.flowStep,
            'reason': _draft.stopReason ?? 'user_closed',
            if (_draft.lastErrorCategory != null)
              'last_error_category': _draft.lastErrorCategory!,
            'time_in_flow_ms':
                DateTime.now().difference(_draft.openedAt).inMilliseconds,
            'time_in_flow_bucket': VenueAnalytics.timeInFlowBucket(
                DateTime.now().difference(_draft.openedAt)),
          },
        );
      } catch (_) {}
    }
    if (_ownsDraft) {
      TrackingService.clearFlowContext('polymarket_bet');
      VenueAnalytics.resetSettings(_settingsScope);
    }
    _ownSparkWarm?.close();
    _ownSparkWarm = null;
    // Release the live-feed hold exactly once (nulled to guard a double
    // dispose from decrementing another surface's hold).
    _livePrices?.release();
    _livePrices = null;
    _warmedSlip?.releaseSlip();
    _warmedSlip = null;
    _draft.removeListener(_onDraftChanged);
    if (_ownsDraft) {
      _amountController.removeListener(_onAmountChanged);
      _draft.dispose();
    }
    super.dispose();
  }

  Color _colorForOutcome(int index) {
    // An outcome with a line on the chart wears its line's colour (its
    // Yes; a candidate's No stays red).
    final colors = widget.outcomeColors;
    final line = colors != null && index >= 0 && index < colors.length
        ? colors[index]
        : null;
    if (line != null && !(_isCandidatePicker && _buyNo)) {
      return polyOutcomeFill(line);
    }
    if (_isBinary) {
      // First leg = positive side (green), second = negative (red). The
      // labels can be anything (Yes/No, Day/Night, Even/Odd, …) — we
      // colour by structural role, not name.
      return index == _positiveIndex ? _kPolyGreen : _kPolyRed;
    }
    if (_isCandidatePicker) {
      return _buyNo ? _kPolyRed : _kPolyGreen;
    }
    return _kPolyPurple;
  }

  /// Until the REST book is prepared, show an estimate at the selected
  /// slippage. Preparation and signing use the same executable price cap.
  /// A resting limit or custom slippage is Advanced. While the policy
  /// withholds Advanced the page does not open (the tap shows the shared
  /// sheet); if it is withdrawn while the page is open, the slip cannot
  /// place until the order is back to a plain market buy.
  /// A picked slippage other than 5% is Advanced; the market's own wider
  /// default on a short crypto round is not.
  bool get _usesAdvanced =>
      _isLimitMode ||
      (_draft.slippageChoice ?? kPolymarketDefaultSlippagePct) !=
          kPolymarketDefaultSlippagePct;

  String? get _advancedBlock => _usesAdvanced
      ? ref.watch(runtimeCapabilitiesProvider).blockReason('trading.advanced')
      : null;

  /// Why the Deposit door is shut, or null while `polymarket.deposit` is
  /// allowed. Watched, so the door follows the admin switch live.
  String? get _depositBlock =>
      ref.watch(runtimeCapabilitiesProvider).blockReason('polymarket.deposit');

  /// The slip's Deposit door. While the policy withholds
  /// `polymarket.deposit` it stays listed, disabled, wearing its reason
  /// ([CapabilityBlockNote]), and never opens a deposit.
  Widget _depositDoor(
      {required bool busy,
      required bool enabled,
      required VoidCallback onTap,
      String? busyLabel,
      String? label}) {
    final block = _depositBlock;
    // Funding a bet that cannot be placed here would only strand the
    // money, so the door shuts with the open gate too.
    final shut = block != null || _tradeBlock != null;
    final door = PolySlipCta(
      key: const ValueKey('bet-slip-deposit-door'),
      // Deposit door: dark primary fill per the CTA grammar (directional
      // color stays reserved for the actual Predict confirm), and on the
      // tinted sheet a label that contrasts with it, never the side colour.
      color: context.ctaFill,
      neutral: true,
      isBusy: !shut && busy,
      busyLabel: busyLabel,
      enabled: !shut && enabled,
      onTap: onTap,
      label: label ?? context.l10n.depositToPredict,
    );
    // When new bets are shut, that note already sits above the action and
    // explains why nothing here can start. A deposit refusal is not said a
    // second time, even when the venue and the policy word it differently.
    if (block == null || _tradeBlock != null) return door;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [CapabilityBlockNote(block), door],
    );
  }

  /// Null when a deposit into Predictions may start; otherwise the reason,
  /// already shown to the user. Read at tap time, not watched: a refusal
  /// is asked again before it is shown ([confirmCapability]).
  Future<String?> _refuseBlockedDeposit() async {
    const capability = 'polymarket.deposit';
    final decision = await confirmCapability(
        ref.read(runtimeCapabilitiesProvider), capability);
    if (decision.allowed && !decision.comingSoon) return null;
    // Named, so "Check connection" asks this capability again (not every
    // region denial the policy holds) and the region event names it.
    if (mounted) {
      unawaited(showCapabilityDecisionSheet(context, decision,
          capability: capability));
    }
    return decision.message;
  }

  /// The price cap shown before the book is read: the quote's own rule
  /// (polymarketBuyCap, one tick of room at least) at the market's likely
  /// increment. Once prepared the quote's maxPrice is shown instead.
  double _orderPriceFor(double marketPrice) {
    final price = marketPrice.clamp(0.0001, 0.9999).toDouble();
    return polymarketBuyCap(
        ask: price,
        slippagePct: _slippagePct,
        tick: polymarketEstimatedTick(price));
  }

  /// The book cannot fill the typed market buy under the cap it is sent
  /// with, from the last build ([_typingBuy]): the button is shut and
  /// the note over it says what fills. Null: it fills, or no book is
  /// known (the placement then checks, before anything moves).
  PolymarketThinBook? _thinBook;

  /// How old the market feed's book may be to price the typed stake. The
  /// feed applies every level change, so a connected socket's book is the
  /// venue's whatever its age; this only drops one a dead socket left.
  static const _typingBookAge = Duration(seconds: 30);

  /// The typed market buy on the feed's live book for [tokenId]
  /// (PolymarketLiveBooks, no request per keystroke): the cap the order
  /// is sent with, the shares the stake buys walking the asks up to it
  /// (polymarketWalkAsks), and [PolymarketThinBook] when the asks under
  /// that cap cannot take the whole stake. The spending account's cap
  /// follows the book exactly as its placement quote does
  /// ([PolymarketMarketBuyQuote.fromBook]: the marginal ask the stake
  /// reaches plus the slippage); a Ledger signs the cap at the price it
  /// reviews (LedgerPmMarketRules.amounts). Null for a limit, before a
  /// stake, or while no current book is known.
  ({double maxPrice, double shares, PolymarketThinBook? thin})? _typingBuy(
      String? tokenId, double currentPrice) {
    if (_isLimitMode || !(_amount > 0) || !_amount.isFinite) return null;
    if (tokenId == null || tokenId.isEmpty) return null;
    final live =
        PolymarketLiveBooks.instance.snapshot(tokenId, maxAge: _typingBookAge);
    if (live == null) return null;
    final reference = live.bestAsk ?? currentPrice;
    final tick = PolymarketMarketTermsStore.currentTickSize(tokenId,
            referencePrice: reference) ??
        (polymarketEstimatedTick(reference) < 0.01 ? '0.001' : '0.01');
    if (_isLedger) {
      if (!(currentPrice > 0 && currentPrice < 1)) return null;
      final cap = polymarketBuyCap(
          ask: currentPrice,
          slippagePct: _slippagePct,
          tick: double.parse(tick));
      final walk = polymarketWalkAsks(
          [for (final l in live.asks) (l.price, l.size)],
          amountUsd: _amount,
          maxPrice: cap);
      return (
        maxPrice: cap,
        shares: walk.shares,
        thin: walk.fills
            ? null
            : PolymarketThinBook(fillableUsd: walk.depthUsd),
      );
    }
    try {
      final quote = PolymarketMarketBuyQuote.fromBook(
          live.toOrderBook(tickSize: tick, negRisk: widget.negRisk),
          tokenId: tokenId,
          amount: _amount,
          slippagePct: _slippagePct);
      return (
        maxPrice: quote.maxPrice,
        shares: quote.shares,
        // The very check the approval makes before anything moves.
        thin: quote.fills
            ? null
            : PolymarketThinBook(fillableUsd: quote.fillableUsd),
      );
    } on StateError {
      // Nothing is for sale on this side.
      return (
        maxPrice: _orderPriceFor(currentPrice),
        shares: 0.0,
        thin: const PolymarketThinBook(fillableUsd: 0),
      );
    } catch (_) {
      return null;
    }
  }

  /// Conservative share count: floors `_amount / orderPrice` to 2 decimals so
  /// the max USDC the CLOB will pull (`shares * orderPrice`) stays ≤ `_amount`.
  /// This is the key fix — the previous code divided by `bestAsk` instead of
  /// `orderPrice`, which silently overcharged by up to the slippage %.
  double _sharesFor(double orderPrice) {
    if (orderPrice <= 0 || _amount <= 0) return 0;
    // In integers: \$1.40 at 28¢ is 5.00 shares, never 4.99.
    return polymarketLimitBuyShares(_amount, orderPrice);
  }

  /// Effective floor for THIS market: the venue's own order floor,
  /// raised when the CLOB's per-market minimum order size (shares × the
  /// price being paid) demands more, otherwise the CLOB rejects with a
  /// raw "Size lower than the minimum" after the user already confirmed.
  double get _effectiveMinBetUsd {
    // A resting limit: the venue's minimum in shares at the limit price,
    // in whole cents and exact (limit_order_rules.dart), so the minimum
    // stake buys 5.00 shares, never 4.99.
    if (_isLimitMode && _limitPrice > 0 && _limitPrice < 1) {
      return max(_kMinBetUsd,
          polymarketLimitBuyMinimumUsd(_limitMinShares, _limitPrice));
    }
    // The Ledger target validates fresh public market rules before review.
    // This older warmup provider requires the software account.
    if (_isLedger) return _kMinBetUsd;
    var minBetUsd = _kMinBetUsd;
    final selCid = widget.outcomes[_selectedIndex].conditionId;
    if (selCid != null && selCid.isNotEmpty) {
      final minShares =
          ref.read(polymarketMinOrderSizeProvider(selCid)).valueOrNull;
      final px = _isLimitMode && _limitPrice > 0
          ? _limitPrice
          : widget.outcomes[_selectedIndex].price;
      if (minShares != null && minShares > 0 && px > 0) {
        final marketMin = (minShares * px * 100).ceilToDouble() / 100;
        if (marketMin > minBetUsd) minBetUsd = marketMin;
      }
    }
    return minBetUsd;
  }

  double _binaryYesPrice(LivePriceState livePrices) {
    final pos = widget.outcomes[_positiveIndex];
    final neg = widget.outcomes[_negativeIndex];
    final posLp = pos.tokenId != null ? livePrices.prices[pos.tokenId] : null;
    final negLp = neg.tokenId != null ? livePrices.prices[neg.tokenId] : null;
    bool isProb(double? v) => v != null && v > 0 && v < 1;
    double canonicalYes;
    if (isProb(posLp)) {
      canonicalYes = posLp!;
    } else if (isProb(negLp)) {
      canonicalYes = 1.0 - negLp!;
    } else if (isProb(pos.price)) {
      canonicalYes = pos.price;
    } else if (isProb(neg.price)) {
      canonicalYes = 1.0 - neg.price;
    } else {
      canonicalYes = pos.price;
    }
    canonicalYes = canonicalYes.clamp(0.0, 1.0).toDouble();
    return canonicalYes;
  }

  double _ledgerDisplayedPrice(LivePriceState prices) {
    if (_isBinary) {
      final yes = _binaryYesPrice(prices);
      return _selectedIndex == _positiveIndex ? yes : 1 - yes;
    }
    final selected = widget.outcomes[_selectedIndex];
    final yes = prices.prices[selected.tokenId] ?? selected.price;
    return _isCandidatePicker && _buyNo ? (1 - yes).clamp(0.0, 1.0) : yes;
  }

  Future<void> _handleLedgerBuy() async {
    final walletId = widget.ledgerWalletId;
    if (walletId == null || _draft.ledgerBusy || _draft.ledgerPending) return;
    final pending = ref.read(ledgerPmPendingBetProvider(walletId));
    if (pending.isLoading || pending.hasError || pending.valueOrNull != false) {
      return;
    }
    final selected = widget.outcomes[_selectedIndex];
    final tokenId =
        _isCandidatePicker && _buyNo ? selected.noTokenId : selected.tokenId;
    final conditionId = selected.conditionId;
    final amount = _amount;
    final marketEndAt = widget.marketEndAt;
    if (!amount.isFinite || amount < _effectiveMinBetUsd) return;
    if (tokenId == null ||
        tokenId.isEmpty ||
        conditionId == null ||
        conditionId.isEmpty) {
      showMessageSnackBar(
        context: context,
        message: context.l10n.outcomeNotAvailable,
        error: true,
      );
      return;
    }
    final prices = ref.read(livePriceProvider);
    final reviewedPrice =
        _isLimitMode ? _limitPrice : _ledgerDisplayedPrice(prices);
    final isLimit = _isLimitMode;
    final slippage = _slippagePct;
    final outcomeLabel = _isCandidatePicker
        ? '${selected.name} ${_buyNo ? "No" : "Yes"}'
        : selected.name;
    FocusManager.instance.primaryFocus?.unfocus();
    _updateState(() {
      _draft.ledgerBusy = true;
      _draft.ledgerRetryPrice = null;
    });
    TrackingService.track(
      'ledger_prediction_review_opened',
      params: {
        'amount_bucket': TrackingService.usdBucket(amount),
        ...TrackingService.exactUsd('amount_usd', amount),
        'order_type': isLimit ? 'limit' : 'market',
      },
    );
    _trackStep('review');
    try {
      if (await checkPolymarketGeoblock(context,
              capabilities: _betCapabilities()) ||
          !mounted) {
        _stopped('geoblocked');
        return;
      }
      // The same last check as the spending wallet's, before the device
      // is asked to sign.
      if (!_orderMatchesSelection(tokenId)) {
        showMessageSnackBar(
          context: context,
          message: context.l10n.betSideMismatchStopped,
          error: true,
        );
        return;
      }
      _trackStep('approval');
      final outcome = await showLedgerPredictionApproval(
        context,
        ref,
        walletId: walletId,
        tokenId: tokenId,
        conditionId: conditionId,
        amountUsd: amount,
        reviewedPrice: reviewedPrice,
        isLimit: isLimit,
        slippagePct: slippage,
        // The summary the Ledger confirms names the window.
        marketQuestion: _shownQuestion,
        outcomeLabel: outcomeLabel,
        marketEndAt: marketEndAt,
        onPriceMoved: (retry) => _draft.ledgerRetryPrice = retry,
      );
      switch (outcome) {
        case LedgerPmBetOutcome.submitted:
          _trackSubmitted();
          VenueAnalytics.forgetLedgerPendingBet(walletId);
          _trackLedgerBetSubmitted(
            tokenId: tokenId,
            amount: amount,
            price: reviewedPrice,
            isLimit: isLimit,
            outcomeName: outcomeLabel,
          );
        case LedgerPmBetOutcome.pending:
          // Sent to the device; the later status check reports it once.
          _trackSubmitted();
          VenueAnalytics.rememberLedgerPendingBet(walletId, {
            'token_id': tokenId,
            'amount': amount,
            'price': reviewedPrice,
            'is_limit': isLimit,
            'outcome': outcomeLabel,
            'category': widget.marketCategory,
            'market_question': widget.marketQuestion,
            'market_slug': widget.marketSlug,
            'entry_source': widget.source,
            if (_roundWindow case final window?) 'window': window,
          });
        case LedgerPmBetOutcome.cancelled:
          _stopped('signing_declined');
        case LedgerPmBetOutcome.failed:
          _stopped('ledger_failed');
        case LedgerPmBetOutcome.prepared:
        case LedgerPmBetOutcome.resolved:
          break;
      }
      if (!mounted) return;
      ref.invalidate(ledgerPmBuyingPowerProvider(walletId));
      ref.invalidate(ledgerPmPendingBetProvider(walletId));
      _handleLedgerOutcome(outcome);
    } finally {
      if (mounted) _updateState(() => _draft.ledgerBusy = false);
    }
  }

  /// Puts Ledger bets in the same polymarket_* funnels as hot-wallet bets,
  /// tagged wallet_kind 'ledger'. Mirrors the hot path's split: a market
  /// order is a placed bet; a resting limit order is
  /// polymarket_limit_order_placed until it fills.
  ///
  /// No backend provider event from here: the slip never sees the Ledger
  /// order hash, so it could only log a synthetic id, and the backend
  /// already creates the row keyed by the real hash from the builder fill
  /// (backfillPolymarketEarnings). Both would be two rows for one bet.
  void _trackLedgerBetSubmitted({
    required String tokenId,
    required double amount,
    required double price,
    required bool isLimit,
    required String outcomeName,
    Map<String, Object>? extra,
  }) {
    if (isLimit) {
      TrackingService.track('polymarket_limit_order_placed', params: {
        'wallet_kind': 'ledger',
        'amount_bucket': TrackingService.usdBucket(amount),
        ...TrackingService.exactUsd('amount_usd', amount),
        if (widget.marketCategory != null)
          'category': widget.marketCategory!.toLowerCase(),
      });
      return;
    }
    final shares = price > 0 ? (amount / price).round() : 0;
    TrackingService.polymarketBetPlaced(
      marketId: tokenId,
      outcome: 'buy',
      amount: amount,
      price: price,
      shares: shares,
      category: widget.marketCategory,
      marketTitle: widget.marketQuestion,
      betType:
          polymarketMarketType(widget.marketQuestion, outcome: outcomeName),
      side: 'buy',
      orderType: 'market',
      entrySource: widget.source,
      walletKind: 'ledger',
      marketOutcome: outcomeName,
      marketSlug: widget.marketSlug,
      logAffiliateEvent: false,
      extra: extra,
    );
  }

  /// A "check status" that confirms the bet sent to the device earlier:
  /// report the placed bet once, from what was entered at submit.
  void _reportLedgerBetConfirmed(String walletId) {
    final bet = VenueAnalytics.takeLedgerPendingBet(walletId);
    if (bet == null) return;
    final tokenId = bet['token_id'] as String? ?? '';
    final amount = (bet['amount'] as num?)?.toDouble() ?? 0;
    final price = (bet['price'] as num?)?.toDouble() ?? 0;
    final isLimit = bet['is_limit'] == true;
    final outcome = bet['outcome'] as String? ?? '';
    if (tokenId.isEmpty || amount <= 0) return;
    if (isLimit) {
      TrackingService.track('polymarket_limit_order_placed', params: {
        'wallet_kind': 'ledger',
        'amount_bucket': TrackingService.usdBucket(amount),
        ...TrackingService.exactUsd('amount_usd', amount),
        'confirmed_via': 'status_check',
        if (bet['category'] is String)
          'category': (bet['category'] as String).toLowerCase(),
      });
      return;
    }
    final shares = price > 0 ? (amount / price).round() : 0;
    TrackingService.polymarketBetPlaced(
      marketId: tokenId,
      outcome: 'buy',
      amount: amount,
      price: price,
      shares: shares,
      category: bet['category'] as String?,
      marketTitle: bet['market_question'] as String?,
      betType: polymarketMarketType(bet['market_question'] as String? ?? '',
          outcome: outcome),
      side: 'buy',
      orderType: 'market',
      entrySource: bet['entry_source'] as String?,
      walletKind: 'ledger',
      marketOutcome: outcome,
      marketSlug: bet['market_slug'] as String?,
      logAffiliateEvent: false,
      extra: {
        'confirmed_via': 'status_check',
        if (bet['window'] case final String window) 'window': window,
      },
    );
  }

  Future<void> _checkLedgerPrediction() async {
    if (_usesAdvanced) {
      await RuntimeCapabilitiesService.instance
          .ensureAllowed('trading.advanced');
    }
    final walletId = widget.ledgerWalletId;
    if (walletId == null || _draft.ledgerBusy) return;
    FocusManager.instance.primaryFocus?.unfocus();
    _updateState(() => _draft.ledgerBusy = true);
    TrackingService.track('ledger_prediction_status_checked');
    try {
      final outcome = await checkLedgerPredictionStatus(
        context,
        ref,
        walletId: walletId,
      );
      if (outcome == LedgerPmBetOutcome.submitted) {
        _reportLedgerBetConfirmed(walletId);
      } else if (outcome == LedgerPmBetOutcome.resolved) {
        VenueAnalytics.forgetLedgerPendingBet(walletId);
      }
      if (mounted) {
        ref.invalidate(ledgerPmBuyingPowerProvider(walletId));
        ref.invalidate(ledgerPmPendingBetProvider(walletId));
        _handleLedgerOutcome(outcome);
      }
    } finally {
      if (mounted) _updateState(() => _draft.ledgerBusy = false);
    }
  }

  void _handleLedgerOutcome(LedgerPmBetOutcome outcome) {
    switch (outcome) {
      case LedgerPmBetOutcome.submitted:
        _updateState(() {
          _orderPlaced = true;
          _draft.ledgerPending = false;
        });
        final message = context.l10n.ledgerBetSubmitted;
        final viewLabel = context.l10n.betViewPrediction;
        final ledgerWalletId = widget.ledgerWalletId;
        final navigator = Navigator.of(context, rootNavigator: true);
        BetSlipSheet.popAllSheetsDownToBetSlipHost(navigator);
        // Same door as the spending wallet: the confirmation opens the
        // prediction, which for a Ledger lives on that wallet's own
        // Predictions page, never the hot account's.
        pushKuteSuccessOverlay(
          navigator: navigator,
          overlay: KuteConfirmation(
            message: message,
            onDone: navigator.pop,
            secondaryButtonText: viewLabel,
            onSecondary: () {
              navigator.pop();
              if (ledgerWalletId != null) {
                LedgerPortfolioScreen.show(navigator.context,
                    walletId: ledgerWalletId,
                    product: InvestmentsProduct.predictions);
              }
            },
          ),
        );
      case LedgerPmBetOutcome.prepared:
        final navigator = Navigator.of(context, rootNavigator: true);
        pushKuteSuccessOverlay(
          navigator: navigator,
          overlay: KuteConfirmation(
            message: context.l10n.ledgerBetPrepared,
            onDone: navigator.pop,
          ),
        );
      case LedgerPmBetOutcome.pending:
        _stopped('pending_confirmation');
        _updateState(() => _draft.ledgerPending = true);
      case LedgerPmBetOutcome.resolved:
        _updateState(() => _draft.ledgerPending = false);
      case LedgerPmBetOutcome.cancelled:
      case LedgerPmBetOutcome.failed:
        // A failed status read cannot release an uncertain submission.
        break;
    }
  }

  Widget _buildLedgerPrimaryAction(AppColorsExtension c, Color selectedColor) {
    final walletId = widget.ledgerWalletId!;
    final pending = ref.watch(ledgerPmPendingBetProvider(walletId));
    if (_draft.ledgerPending || pending.valueOrNull == true) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.ledgerBetPending,
            style: TextStyle(color: c.textSecondary, fontSize: 14.sp),
          ),
          SizedBox(height: 12.h),
          PolySlipCta(
            color: context.ctaFill,
            neutral: true,
            isBusy: _draft.ledgerBusy,
            enabled: !_draft.ledgerBusy,
            onTap: _checkLedgerPrediction,
            label: context.l10n.ledgerBetCheckStatus,
          ),
        ],
      );
    }
    if (pending.hasError || pending.isLoading) {
      return PolySlipCta(
        color: context.ctaFill,
        neutral: true,
        isBusy: pending.isLoading,
        busyLabel: context.l10n.loadingAccount,
        enabled: !_draft.ledgerBusy && !pending.isLoading,
        onTap: () => ref.invalidate(ledgerPmPendingBetProvider(walletId)),
        label: pending.isLoading
            ? context.l10n.loadingAccount
            : context.l10n.retry,
      );
    }
    final buyingPower = ref.watch(ledgerPmBuyingPowerProvider(walletId));
    final verified = !buyingPower.isLoading && !buyingPower.hasError
        ? buyingPower.valueOrNull
        : null;
    if (buyingPower.hasError) {
      return PolySlipCta(
        color: context.ctaFill,
        neutral: true,
        isBusy: false,
        enabled: !_draft.ledgerBusy,
        onTap: () => ref.invalidate(ledgerPmBuyingPowerProvider(walletId)),
        label: context.l10n.retry,
      );
    }
    // Nothing to bet with, or not enough for this bet: the same door
    // Home offers, in the same words. The device is not named here,
    // because Home does not name a device either and this is meant to
    // be the same screen.
    final spendableUsd =
        verified == null ? null : verified.spendable.toDouble() / 1e6;
    final needsDeposit = spendableUsd != null &&
        (spendableUsd <= 0 ||
            (_amount.isFinite && _amount > spendableUsd + 1e-9));
    if (needsDeposit) {
      // Same door and same deposit rule as the spending account.
      return _depositDoor(
        busy: false,
        enabled: !_draft.ledgerBusy,
        onTap: _depositLedger,
      );
    }
    // Under the market's floor: the same minimum button the spending
    // account gets; a tap writes the minimum and places it when the
    // balance covers it ([_fillMinimum]).
    if (_belowMinimumStake && !buyingPower.isLoading) {
      return PolySlipCta(
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: _draft.ledgerBusy,
        enabled: !_draft.ledgerBusy &&
            _advancedBlock == null &&
            _tradeBlock == null,
        onTap: _fillMinimum,
        label: context.l10n
            .amountMinimumInline(formatDollars(_effectiveMinBetUsd)),
      );
    }
    // Nothing typed yet: the button is the bet at the market's minimum,
    // and a tap opens its review. When the balance cannot cover it the
    // tap writes it and opens the deposit, as the door it then is would.
    if (_emptyStake && !buyingPower.isLoading) {
      final minStake = _minimumStakeUsd(_effectiveMinBetUsd);
      final covered =
          spendableUsd != null && minStake <= spendableUsd + 1e-9;
      return PolySlipCta(
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: _draft.ledgerBusy,
        enabled: !_draft.ledgerBusy &&
            _advancedBlock == null &&
            _tradeBlock == null,
        onTap: () {
          _placeMinimum(place: covered);
          if (!covered) _depositLedger();
        },
        label: _betCtaLabel(widget.outcomes[_selectedIndex], minStake,
            empty: true),
      );
    }
    // One button, like Home. The second deposit link underneath was a
    // Ledger-only extra and it made the sheet read as a different
    // screen from the one the spending account gets.
    return PolySlipCta(
      color: selectedColor,
      // Dark on the white button, never the side colour (founder).
      neutral: true,
      isBusy: _draft.ledgerBusy || buyingPower.isLoading,
      busyLabel: !_draft.ledgerBusy && buyingPower.isLoading
          ? context.l10n.loadingAccount
          : null,
      enabled: !_draft.ledgerBusy &&
          !buyingPower.isLoading &&
          _amount.isFinite &&
          _amount >= _effectiveMinBetUsd &&
          // The book cannot fill the stake under the cap the device would
          // sign: the note over the button says what does ([_thinBook]).
          _thinBook == null &&
          _advancedBlock == null &&
          _tradeBlock == null,
      onTap: _handleBuy,
      // Until the balance is known the button must not promise a review
      // the account may not be able to fund.
      label: buyingPower.isLoading
          ? context.l10n.loadingAccount
          : switch (_draft.ledgerRetryPrice) {
              final retry? =>
                context.l10n.betRetryAtPrice(polymarketCentsLabel(retry)),
              null => context.l10n.ledgerBetReviewTitle,
            },
      disabledLabel: buyingPower.isLoading
          ? null
          : (!_amount.isFinite || _amount <= 0)
              ? context.l10n.barNeedAmount
              : context.l10n.barNeedRaiseAmount,
    );
  }

  Future<void> _depositLedger() async {
    if (_draft.ledgerBusy || _draft.ledgerPending) return;
    if (await _refuseBlockedDeposit() != null || !mounted) return;
    final walletId = widget.ledgerWalletId!;
    FocusManager.instance.primaryFocus?.unfocus();
    _updateState(() => _draft.ledgerBusy = true);
    TrackingService.track('ledger_prediction_deposit_opened');
    _stopped('insufficient_balance');
    _trackStep('deposit');
    try {
      await showDepositSheet(
        context,
        ledgerWalletId: walletId,
        lockedSide: MoveLockedSide.depositToPredictions,
      );
      if (mounted) ref.invalidate(ledgerPmBuyingPowerProvider(walletId));
    } finally {
      if (mounted) _updateState(() => _draft.ledgerBusy = false);
    }
  }

  /// What the outcome on the slip is called on the bet ("Lula Yes").
  String get _outcomeLabel {
    final selected = widget.outcomes[_selectedIndex];
    return _isCandidatePicker
        ? '${selected.name} ${_buyNo ? "No" : "Yes"}'
        : selected.name;
  }

  /// The bet on the slip as a pending intent, before preparation; null
  /// when the selected outcome has no token.
  PendingBetIntent? _slipIntent() {
    final selected = widget.outcomes[_selectedIndex];
    final tokenId = _selectedTokenId;
    if (tokenId == null || tokenId.isEmpty) return null;
    // Display odds are a provisional estimate. Before approval, preparation
    // replaces them with the executable book price for this dollar amount.
    final livePrices = ref.read(livePriceProvider);
    final double displayFallback = _isCandidatePicker && _buyNo
        ? (1.0 - selected.price).clamp(0.0001, 0.9999)
        : selected.price;
    // Tick bounds, not a 1c/99c band — otherwise a sub-1% or >99% outcome is
    // priced (and sized) as if it were 1%/99%, mismatching the odds shown.
    final double expectedPrice =
        (livePrices.prices[tokenId] ?? displayFallback).clamp(0.0001, 0.9999);
    return PendingBetIntent(
      tokenId: tokenId,
      amount: _amount,
      slippagePct: _slippagePct,
      marketQuestion: widget.marketQuestion,
      marketImage: widget.marketImage,
      outcomeName: _outcomeLabel,
      // Limit mode resting price, else the live market price the user saw.
      expectedPrice:
          _isLimitMode && _limitPrice > 0 ? _limitPrice : expectedPrice,
      marketEndAt: widget.marketEndAt,
      marketCategory: widget.marketCategory,
      eventSlug: widget.marketSlug,
      roundWindow: _roundWindow,
      isLimit: _isLimitMode,
      // Exactly the price on the page, checked against the market's tick
      // before approval (prepareIntent), never moved to fit a band.
      limitPrice: _isLimitMode ? _limitPrice : 0.0,
      negRisk: widget.negRisk,
      entrySource: widget.source,
      spendAllBudgetUsd: _isLimitMode ? null : _spendAllBudgetUsd,
    );
  }

  Future<void> _handleBuy() async {
    // The book cannot fill the typed stake under the order's cap: the
    // button is shut and says so ([_thinBook]); nothing starts.
    if (_thinBook != null && !_isLimitMode) return;
    if (_isLedger) {
      await _handleLedgerBuy();
      return;
    }
    // Re-entrancy guard. Blocks a second tap landing during the awaited
    // geoblock check (before `_isPlacing` flips) from starting a second
    // placement. Once `_isPlacing` is set the CTA and this guard both
    // keep further taps out.
    if (_buyInFlight || _isPlacing) return;
    // A new bet: nothing moved for it yet.
    _placedFundingFeeUsd = null;
    _resetStanding();
    _updateState(() {
      _buyInFlight = true;
      _prepareFailed = false;
    });
    try {
      await _handleBuyInner();
    } finally {
      if (mounted) _updateState(() => _buyInFlight = false);
    }
  }

  Future<void> _handleBuyInner() async {
    PolymarketPlacementTimeline.begin();
    // A new try: an earlier funded bet's stop gives way to it.
    _clearFundedStop();
    _loadLiveDelay(widget.outcomes[_selectedIndex].conditionId);
    TrackingService.track('prediction_place_cta_tapped', params: {
      'amount_bucket': TrackingService.usdBucket(_amount),
      ...TrackingService.exactUsd('amount_usd', _amount),
      'denomination': 'fiat',
      // How the stake was filled: 'min_direct' is the empty slip's
      // minimum button, which no chip event reports.
      'amount_method': _draft.amountMethod,
    });
    // Regional gate at place time. The slip is already gated on open, but
    // re-check here so a region change (or a slip left open) can't slip a
    // bet through — Polymarket isn't allowed where it's restricted. If
    // blocked, `checkPolymarketGeoblock` surfaces the "unavailable here"
    // sheet and we abort the placement.
    if (await checkPolymarketGeoblock(context,
        capabilities: _betCapabilities(),
        maxAge: const Duration(seconds: 60))) {
      _stopped('geoblocked');
      PolymarketPlacementDiagnostics.declined('region_or_policy');
      PolymarketPlacementTimeline.finish('declined',
          reason: 'region_or_policy');
      return;
    }
    PolymarketPlacementTimeline.mark('geoblock');
    if (!mounted) return;
    final tradingState = ref.read(polymarketTradingProvider);

    // If the provider is still loading, don't redirect — just wait
    if (tradingState.isLoading) {
      _stopped('account_loading');
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message: context.l10n.loadingAccount,
          error: false,
        );
      }
      return;
    }

    // A balance that was not read is unknown, not $0.00: never decide a
    // shortfall (and a funding move from Dollars) on it. The button waits
    // in that state; this covers a tap that raced a failed read.
    if (!(tradingState.valueOrNull?.balanceKnown ?? false)) {
      _stopped('balance_unknown');
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message: context.l10n.loadingAccount,
          error: false,
        );
      }
      return;
    }
    final balance = tradingState.valueOrNull?.usdcBalance ?? 0;

    if (_amount <= 0) {
      _stopped('no_amount');
      if (mounted) {
        showMessageSnackBar(
            context: context, message: context.l10n.enterAmount, error: true);
      }
      return;
    }
    final minBetUsd = _effectiveMinBetUsd;
    if (_amount < minBetUsd) {
      _stopped('below_minimum');
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message: context.l10n.betMinimumBetIs(
              '\$${minBetUsd == minBetUsd.roundToDouble() ? minBetUsd.toStringAsFixed(0) : minBetUsd.toStringAsFixed(2)}'),
          error: true,
        );
      }
      return;
    }

    final selected = widget.outcomes[_selectedIndex];
    // For candidate-picker events each outcome carries its own YES and NO
    // token ids; pick the right one based on the Yes/No pill the user tapped.
    final tokenId =
        _isCandidatePicker && _buyNo ? selected.noTokenId : selected.tokenId;
    if (tokenId == null || tokenId.isEmpty) {
      _stopped('outcome_unavailable');
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message: context.l10n.outcomeNotAvailable,
          error: true,
        );
      }
      return;
    }

    // Store the reviewed draft before funding or fresh approval.
    if (!mounted) return;
    final outcomeLabel = _outcomeLabel;
    TrackingService.track('bet_slip_open_picker', params: {
      // Exact amount and balance beside the legacy buckets. The market
      // question is truncated to keep the param bounded.
      'amount_bucket': TrackingService.usdBucket(_amount),
      ...TrackingService.exactUsd('amount_usd', _amount),
      'balance_bucket': TrackingService.usdBucket(balance),
      ...TrackingService.exactUsd('balance_usd', balance),
      'sufficient': (_amount <= balance) ? 1 : 0,
      'market': _truncMarket(widget.marketQuestion),
      'outcome': outcomeLabel,
    });
    // One bet queued behind its funding at a time (one approval slot): a
    // second tap must not overwrite the queued one, whose money is on its
    // way, in any state from its accept on (held while its legs run
    // included). And never while Predictions cash is on its way home: the
    // stake would be sized against cash that is leaving.
    final queued = ref.read(pendingPolymarketBetProvider);
    final sweeping = ref
        .read(venueSweeperProvider)
        .sweeping
        .contains(OneBalanceVenue.predictions);
    if (pendingBetBlocksNewBet(queued, ref.read(fundedOrdersProvider)) ||
        sweeping) {
      _stopped(sweeping ? 'venue_settling' : 'previous_order_pending');
      PolymarketPlacementDiagnostics.declined(
          sweeping ? 'venue_settling' : 'previous_order_pending');
      PolymarketPlacementTimeline.finish('declined',
          reason: sweeping ? 'venue_settling' : 'previous_order_pending');
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message: sweeping
              ? context.l10n.betVenueSettling
              : context.l10n.betOtherPredictionPlacingNote,
          error: true,
        );
      }
      return;
    }
    ref.read(pendingPolymarketBetProvider.notifier).setIntent(_slipIntent()!);

    TrackingService.polymarketBetConfirmationShown(
      marketId: widget.marketQuestion,
      amountUsdc: _amount,
    );
    _trackStep('review');

    final mode = _resolveMode();
    // Predictions-funded orders require sufficient cash, the venue's fees
    // included (the same figure the button reads). Preserve the draft
    // while Deposit opens; returning still requires a fresh review.
    final terms =
        ref.read(polymarketFeeTermsProvider(selected.tokenId ?? '')).valueOrNull ??
            PolymarketFeeTerms.worstCase;
    final shortfall = _predictionsShortfall(balance, terms);
    if (shortfall > 0) {
      // One balance: the bet funds its shortfall from Dollars and queues
      // behind the credit, under one approval asked here, at Confirm.
      // Nothing moved before this tap (founder decision, 11 November
      // 2026: pre-funding removed).
      await _fundAndPlace(
          balance: balance,
          terms: terms,
          shortfallUsd: shortfall,
          mode: mode,
          outcomeLabel: outcomeLabel);
      return;
    }
    // Phase 1b.4: a fresh approval bound to the whole placement (the stake
    // cap, the worst ladder price and the order type) before anything is
    // signed. Declining leaves the slip as it was.
    final grant = await _approveBet();
    PolymarketPlacementTimeline.mark('approval');
    if (grant == null) {
      PolymarketPlacementTimeline.finish('declined',
          reason: _lastDeclineReason ?? 'approval');
      if (mounted &&
          ref.read(pendingPolymarketBetProvider)?.status !=
              PendingBetStatus.failed) {
        ref.read(pendingPolymarketBetProvider.notifier).clear();
      }
      return;
    }
    if (!mounted) {
      grant.revoke();
      return;
    }
    _swapNeeded = false;
    // Placement funnel — record the funding decision so we can see Smart
    // adoption, source mix, and how often a swap leg is involved.
    TrackingService.track('bet_slip_place', params: {
      'amount_bucket': TrackingService.usdBucket(_amount),
      ...TrackingService.exactUsd('amount_usd', _amount),
      'mode': mode,
      'swap_needed': _swapNeeded ? 1 : 0,
      'balance_bucket': TrackingService.usdBucket(balance),
      ...TrackingService.exactUsd('balance_usd', balance),
      'market': _truncMarket(widget.marketQuestion),
      'outcome': outcomeLabel,
    });
    _orderPlaced = true;
    _trackSubmitted();
    _updateState(() {
      _isPlacing = true;
      _placedSuccess = false;
    });
    // Run the engine inline. Progress is rendered from
    // `pendingPolymarketBetProvider`'s status by the placing panel; the
    // sheet stays open and locked until done/failed.
    unawaited(_runPlacement(mode, grant));
    return;
  }

  /// Phase 1b.4. Prompts for the pending bet's review intent. Null when the
  /// user declined or the account isn't ready (a message is shown).
  /// Why the last approval attempt ended without a grant, for the
  /// timeline's outcome. Null once a grant was issued.
  String? _lastDeclineReason;

  AuthGrant? _decline(String reason, {Object? error}) {
    _lastDeclineReason = reason;
    _stopped(
        switch (reason) {
          'prepare_failed' => 'quote_failed',
          'approval_not_granted' => 'signing_declined',
          _ => reason,
        },
        error: error);
    PolymarketPlacementDiagnostics.declined(reason, error: error);
    return null;
  }

  /// [funding] (one balance) asks for the ONE approval a funded bet
  /// needs: the bet review extended with the funding leg's cap and venue
  /// ([PmGrants.fundedBetReview]), issued as the autofire grant the queued
  /// bet fires on. No second prompt for the move.
  ///
  /// Only ever asked from Confirm (founder decision, 11 November 2026:
  /// pre-funding removed; no approval, grant or move before the tap).
  ///
  /// [directLegs]: the Investing cash planned to go straight into
  /// Predictions for a funded bet (`VenueLimit.directLegs`), bound into
  /// the same approval and carried on the queued bet so the autofire
  /// rebuilds exactly what was approved.
  Future<AuthGrant?> _approveBet(
      {OrderFundingPlan? funding,
      Map<String, Object?>? directLegs,
      Map<String, Object?>? btcLeg}) async {
    _lastDeclineReason = null;
    if (_usesAdvanced) {
      try {
        await RuntimeCapabilitiesService.instance
            .ensureAllowed('trading.advanced');
      } on CapabilityUnavailableException catch (e) {
        if (mounted) {
          showMessageSnackBar(
              context: context, message: e.decision.message, error: true);
        }
        return _decline('advanced_unavailable', error: e);
      }
    }
    var pending = ref.read(pendingPolymarketBetProvider);
    if (pending == null) return _decline('no_intent');
    final controller = ref.read(polymarketBetControllerProvider);
    try {
      pending = await controller.prepareIntent(pending);
      PolymarketPlacementTimeline.mark('quote');
      // The book cannot fill this stake within the price cap: say what
      // does fill now instead of sending it to fill in part (or be
      // killed) after approval.
      final quote = pending.marketQuote;
      if (!pending.isLimit &&
          quote != null &&
          quote.fillableUsd + 1e-6 < pending.amount) {
        throw PolymarketThinBook(fillableUsd: quote.fillableUsd);
      }
    } catch (e) {
      final setup = e is PolymarketSetupIncomplete ? e : null;
      _decline(
          setup == null
              ? (e is PolymarketLimitRefused
                  ? 'limit_refused'
                  : e is PolymarketThinBook || '$e'.contains('No liquidity')
                  ? 'liquidity_unavailable'
                  : 'prepare_failed')
              : setup.timedOut
                  ? 'setup_timeout'
                  : 'setup_failed',
          error: setup?.cause ?? e);
      if (!mounted) return null;
      final l10n = context.l10n;
      ref.read(pendingPolymarketBetProvider.notifier).updateStatus(
            PendingBetStatus.failed,
            errorMessage: setup != null
                ? (setup.timedOut ? l10n.betSetupSlow : l10n.betSetupFailed)
                : e is PolymarketLimitRefused
                    ? polymarketLimitRefusalMessage(l10n, e)
                : e is PolymarketThinBook
                    ? polymarketThinBookMessage(l10n, e)
                : e.toString().toLowerCase().contains('liquidity')
                    ? l10n.betBuyLiquidityUnavailable
                    : l10n.betConnectionUnavailable,
          );
      // Said on the slip with a Retry, not left as a stopped spinner.
      _updateState(() => _prepareFailed = true);
      return null;
    }
    if (!mounted) return null;
    final legs = funding != null ? directLegs : null;
    if (legs != null || pending.directLegs != null) {
      pending = pending.copyWith(
          status: pending.status,
          errorMessage: pending.errorMessage,
          retryMaxPrice: pending.retryMaxPrice,
          directLegs: legs);
    }
    // The Bitcoin leg this approval also covers, or none.
    final btc = funding != null ? btcLeg : null;
    if (btc != null || pending.btcLeg != null) {
      pending = pending.copyWith(
          status: pending.status,
          errorMessage: pending.errorMessage,
          retryMaxPrice: pending.retryMaxPrice,
          btcLeg: btc);
    }
    ref.read(pendingPolymarketBetProvider.notifier).setIntent(pending);
    // Setup (if it ran) is done: the busy label moves on from it.
    _updateState(() {});
    // A Max stake was re-fitted to the executable book; show the stake
    // that is about to be approved and placed.
    if (pending.spendAllBudgetUsd != null && pending.amount != _amount) {
      _fillingAmount = true;
      _amountController.text = pending.amount.toStringAsFixed(2);
      _fillingAmount = false;
      _updateState(() => _amount = pending!.amount);
    }
    // Render the executable estimate before the biometric prompt.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return null;
    final review = controller.reviewIntent(pending);
    if (review == null) {
      unawaited(ref
          .read(polymarketTradingProvider.notifier)
          .enableTrading()
          .catchError((_) {}));
      showMessageSnackBar(
        context: context,
        message: context.l10n.receiveUsdcWalletNotReady,
        error: true,
      );
      return _decline('wallet_not_ready');
    }
    PolymarketPlacementDiagnostics.note('review', {
      'amount': pending.amount,
      'limit': pending.isLimit,
      'maxPrice': pending.marketQuote?.maxPrice,
      'bestAsk': pending.marketQuote?.bestAsk,
      'allInMax': pending.marketQuote?.allInMax,
      'feeCeiling': pending.marketQuote?.feeCeiling,
      'liveFeeTerms': pending.feeTerms?.live,
    });
    _trackStep('approval');
    // The book (kept at most a second old) and the account's pUSD are
    // read while the approval is on screen, not after it.
    controller.prefetchForSend(pending);
    if (funding != null) {
      final stake = '\$${pending.amount.toStringAsFixed(2)}';
      final fundedIntent = _fundedReviewIntent(review, pending, funding);
      final seam = debugPmBetFundingApproval;
      final grant = seam != null
          ? await seam(fundedIntent)
          : await requireFreshAuthGrant(
              context,
              ref,
              intent: fundedIntent,
              reason: context.l10n.stepUpReasonBet(stake),
              amountUsd: pending.amount,
              smallAction: SmallActionContext(
                  amountUsdCents:
                      PmGrants.usdCentsCeil(fundedIntent.amountMax)),
              autofireIntentId: kPendingBetAutofireId,
            );
      if (grant == null) return _decline('approval_not_granted');
      return grant;
    }
    final plainSeam = debugPmBetApproval;
    final grant = plainSeam != null
        ? await plainSeam(review)
        : await requireFreshAuthGrant(
      context,
      ref,
      intent: review,
      reason: context.l10n
          .stepUpReasonBet('\$${pending.amount.toStringAsFixed(2)}'),
      amountUsd: pending.amount,
      smallAction: SmallActionContext(
          amountUsdCents: PmGrants.usdCentsCeil(review.amountMax)),
      fastBet: FastBetRequest(eventSlug: widget.marketSlug, hot: !_isLedger),
    );
    if (grant == null) return _decline('approval_not_granted');
    return grant;
  }

  /// The review a funded bet approves once: the bet review's cap, raised
  /// to what the autofire may submit once the money lands (its own
  /// slippage rule on the price the ticket shows, the rounding cent), plus
  /// the funding leg's cap and venue. The autofire rebuilds exactly these
  /// bounds on the order it places, so the one grant covers both legs.
  SensitiveIntent _fundedReviewIntent(
      SensitiveIntent review, PendingBetIntent pending, OrderFundingPlan plan) {
    var intent = review;
    if (!pending.isLimit) {
      final slip = autofireSlippagePct(pending.expectedPrice, pending.slippagePct);
      final bound = review.limits[IntentLimit.limitPrice];
      // The same worst price the autofire prices the order under once the
      // money lands (from a fresh book, never above it).
      final worst = max(bound is double ? bound : 0.0,
          polymarketFundedWorstPrice(pending));
      final cap = IntentUnits.usd(pending.amount + 0.02);
      intent = review.copyWith(
        amountMax: review.amountMax > cap ? review.amountMax : cap,
        limits: {
          ...review.limits,
          IntentLimit.limitPrice: worst,
          IntentLimit.maxSlippageBps: IntentUnits.bps(slip),
        },
      );
    }
    return PmGrants.fundedBetReview(intent,
        fundUsd: plan.fundUsd,
        venue: IntentVenue.polymarket,
        directLegs: pending.directLegs,
        btcLeg: pending.btcLeg);
  }

  /// Runs the placement engine with [grant]. Drift closes the placing panel
  /// and shows "Review again" (C8). An expired approval stays on the failure
  /// panel, whose Retry asks again.
  Future<void> _runPlacement(String mode, AuthGrant grant) async {
    if (!_orderMatchesSelection(ref.read(pendingPolymarketBetProvider)?.tokenId)) {
      grant.revoke();
      ref.read(pendingPolymarketBetProvider.notifier).updateStatus(
          PendingBetStatus.failed,
          errorMessage: context.l10n.betSideMismatchStopped);
      // Retry runs the whole tap again from the side now on the slip.
      _updateState(() {
        _isPlacing = false;
        _prepareFailed = true;
      });
      return;
    }
    final failure = await ref.read(polymarketBetControllerProvider).place(
          mode,
          grant: grant,
          // Spot bets end on the shared confirmation, which fires the
          // success haptic itself; limit orders keep the controller's.
          successHaptic: !betSlipEndsOnConfirmation(isLimit: _isLimitMode),
          entrySource: widget.source,
        );
    if (failure == null || !mounted) return;
    if (failure is ReauthRequired) _dismissPlacing();
    await handleGrantFailure(context, failure, action: SensitiveAction.pmBet);
  }

  /// The last check before signing: the order's token must be the token
  /// of the outcome selected on this slip, by index from the same outcome
  /// list the cards are drawn from. On a mismatch nothing is signed: the
  /// stop is recorded (stop reason side_mismatch) and false is returned.
  bool _orderMatchesSelection(String? orderedTokenId) {
    try {
      ensureOrderBuysSelectedOutcome(
        orderedTokenId: orderedTokenId ?? '',
        outcomes: widget.outcomes,
        selectedIndex: _selectedIndex,
        buyNo: _isCandidatePicker && _buyNo,
      );
      return true;
    } on PolymarketSideMismatch catch (e) {
      _stopped('side_mismatch', error: e);
      PolymarketPlacementDiagnostics.declined('side_mismatch', error: e);
      PolymarketPlacementTimeline.finish('declined', reason: 'side_mismatch');
      return false;
    }
  }

  /// Bound the market question we attach to analytics (keeps the param
  /// length sane; the full question is public on Polymarket anyway).
  String _truncMarket(String q) => q.length > 80 ? q.substring(0, 80) : q;

  /// The "Add $X to Investments" door: the whole Investments balance
  /// cannot cover the move this bet needs. One tap at a time: a tap while
  /// it is worked out (or a sheet it opened is up) is ignored, and the
  /// door shows "Calculating…" meanwhile.
  ///
  /// The tap first asks [decideSlipFunding], the same decision the order
  /// slip makes, on the spending bitcoin read fresh when the app's figures
  /// are not in yet:
  ///  * the bitcoin covers X: the tap is the bet itself (with nothing
  ///    typed, the market's minimum the button was sized for), funded
  ///    from Bitcoin into Predictions under its one approval, with the
  ///    steps on this slip. Never a sheet, whatever Investments hold;
  ///  * the bitcoin does not cover X: the Investments Receive sheet, since
  ///    the money has to come from outside;
  ///  * nothing could be read: a message, no sheet.
  /// The slip stays open underneath with the same market, side and amount.
  Future<void> _onAddDollarsTap() async {
    if (_buyInFlight || _isPlacing || _doorCalculating) return;
    final shown = _shownAddUsd;
    if (_isLedger || shown == null || shown <= 0) {
      await _openDollarsDoor();
      return;
    }
    // A "Dollars" Max pick swaps no Bitcoin: what Investments lack comes
    // from outside, as for a wallet holding none.
    if (_fundDollarsOnly) {
      await _openInvestmentsReceive(shown);
      return;
    }
    final read = ProviderScope.containerOf(context, listen: false).read;
    _updateState(() {
      _buyInFlight = true;
      _doorCalculating = true;
    });
    SlipFundingDecision decision;
    try {
      decision = await decideSlipFunding(read, addUsd: shown);
    } finally {
      if (mounted) {
        _updateState(() {
          _buyInFlight = false;
          _doorCalculating = false;
        });
      }
    }
    if (!mounted) return;
    switch (decision.route) {
      case SlipFundingRoute.bitcoin:
        // Nothing typed: the bet the button was sized for (the market's
        // minimum), funded in place like a typed one.
        if (_emptyStake) _placeMinimum(place: false);
        if (await slipBitcoinChainStoodIn(
                OneBalanceVenue.predictions, decision) ||
            !mounted) {
          return;
        }
        _bitcoinArmed = true;
        _bitcoinFellBack = false;
        _bitcoinFallbackUsd = null;
        _bitcoinTapAddUsd = shown;
        _bitcoinTapPlan = decision.plan;
        try {
          await _handleBuy();
        } finally {
          _bitcoinArmed = false;
          _bitcoinTapPlan = null;
        }
        if (!mounted || !_bitcoinFellBack) return;
        await _openInvestmentsReceive(_bitcoinFallbackUsd ?? shown);
      case SlipFundingRoute.insufficient:
        await _openInvestmentsReceive(shown);
      case SlipFundingRoute.unavailable:
        _stopped('funding_refused');
        showMessageSnackBar(
            context: context,
            message: context.l10n.betActionNotCompleted,
            error: true);
    }
  }

  /// What this stake lacks in Predictions cash right now, for the Receive
  /// sheet's `slip_top_up_opened` (sent by [openSlipReceive]).
  double _receiveShortfallUsd() {
    try {
      final terms = ref
              .read(polymarketFeeTermsProvider(_selectedTokenId ?? ''))
              .valueOrNull ??
          PolymarketFeeTerms.worstCase;
      final cash =
          ref.read(polymarketTradingProvider).valueOrNull?.usdcBalance ?? 0;
      return _predictionsShortfall(cash, terms);
    } catch (_) {
      return 0;
    }
  }

  /// The Investments Receive sheet for an X the bitcoin cannot cover, the
  /// slip frozen while it is up ([openSlipReceive]).
  Future<void> _openInvestmentsReceive(double addUsd) async {
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    _stopped('insufficient_balance');
    _trackStep('deposit');
    _updateState(() => _buyInFlight = true);
    try {
      await openSlipReceive(context,
          venue: SlipVenue.predictions,
          depositWhenKnownEmpty: true,
          onDepositCompleted: slipTopUpReturned,
          addUsd: addUsd,
          shortfallUsd: _receiveShortfallUsd());
    } catch (_) {
      if (mounted) {
        showMessageSnackBar(
            context: context,
            message: context.l10n.errorCopyGeneric,
            error: true);
      }
    } finally {
      if (mounted) _updateState(() => _buyInFlight = false);
    }
  }

  /// The Bitcoin → Dollars Move sheet, prefilled with what is missing
  /// from Dollars for the move this bet needs. The slip is frozen for the
  /// whole tap, the open door included (the same guard a placement
  /// holds), so the bet behind the door is the one on the slip at the tap.
  Future<void> _openDollarsDoor() async {
    HapticFeedback.mediumImpact();
    _updateState(() {
      _buyInFlight = true;
      _doorCalculating = true;
    });
    try {
      // An empty slip asks for the market's minimum.
      if (_emptyStake) _placeMinimum(place: false);
      final terms = ref
              .read(polymarketFeeTermsProvider(_selectedTokenId ?? ''))
              .valueOrNull ??
          PolymarketFeeTerms.worstCase;
      final cash =
          ref.read(polymarketTradingProvider).valueOrNull?.usdcBalance ?? 0;
      final required = _predictionsRequired(terms);
      _stopped('insufficient_balance');
      _trackStep('deposit');
      await _openDollarsTopUp(
        shortfallUsd: _predictionsShortfall(cash, terms),
        requiredUsd: required,
        readyUsd: _predictionsReady(cash),
        topUpUsd: _fundingPlan?.fundUsd,
      );
    } catch (_) {
      if (!mounted) return;
      showMessageSnackBar(
          context: context,
          message: context.l10n.errorCopyGeneric,
          error: true);
    } finally {
      _depositSheetOpening();
      if (mounted) _updateState(() => _buyInFlight = false);
    }
  }
  /// The prefill is worked out (or the tap ended): the door stops
  /// calculating.
  void _depositSheetOpening() {
    if (mounted && _doorCalculating) {
      _updateState(() => _doorCalculating = false);
    }
  }

  /// Opens the Dollars deposit door prefilled with what is missing from
  /// Dollars for the move this bet needs. The ticket keeps its draft;
  /// depositing does not approve or submit this bet.
  Future<void> _openDollarsTopUp({
    required double shortfallUsd,
    required double requiredUsd,
    required double readyUsd,
    double? topUpUsd,
  }) async {
    if (!mounted) return;
    await openSlipTopUp(
      context,
      ref,
      venue: SlipVenue.predictions,
      shortfallUsd: shortfallUsd,
      orderUsd: _amount,
      requiredUsd: requiredUsd,
      readyUsd: readyUsd,
      topUpUsd: topUpUsd,
      fallbackTargetUsd: _amount,
      onReturned: slipTopUpReturned,
      onSheetOpening: _depositSheetOpening,
    );
  }

  /// The spending account's Dollars, read, never sent anywhere.
  double _dollarsUsd() {
    try {
      // Less what other accepted orders hold (committed_funds.dart): a
      // bet never sizes on dollars an Investing order already took.
      final d = ref.read(orderDollarsProvider);
      return d.isFinite && d > 0 ? d : 0;
    } catch (_) {
      return 0;
    }
  }

  /// The move this bet would make from Dollars, for [required] venue cash
  /// with [ready] there: the plan already read for this amount, else the
  /// venue's live estimate now (held as the slip's plan).
  Future<OrderFundingPlan> _fundingPlanFor(
      {required double required, required double ready}) async {
    final held = _fundingPlan;
    if (held != null && _fundingPlanAmount == _amount && held.fundUsd > 0) {
      return planBetFunding(
        requiredUsd: required,
        readyUsd: ready,
        routeFee: 1 - held.arrivingUsd / held.fundUsd,
        minUsd: held.minUsd,
      );
    }
    final plan = await readBetFunding(
      ref.read(predictionsVenueFunderProvider),
      requiredUsd: required,
      readyUsd: ready,
    );
    if (mounted) {
      _fundingPlan = plan;
      _fundingPlanAmount = _amount;
    }
    return plan;
  }

  /// Asks for [_maxRoute] when Max reaches past the venue's cash by
  /// [reachUsd] and no read stands for that reach. Called from build.
  void _wantMaxRoute(double reachUsd) {
    if (_maxRouteReading || !reachUsd.isFinite || reachUsd <= 0) return;
    final readFor = _maxRouteForUsd;
    if (readFor != null && (reachUsd - readFor).abs() < 0.005) return;
    final failed = _maxRouteFailedAt;
    if (failed != null &&
        DateTime.now().difference(failed) < _kMaxRouteRetryAfter) {
      return;
    }
    _maxRouteReading = true;
    unawaited(() async {
      try {
        final plan = await readBetFunding(
          ref.read(predictionsVenueFunderProvider),
          requiredUsd: reachUsd,
          readyUsd: 0,
        );
        if (!mounted) return;
        _maxRoute = plan;
        _maxRouteForUsd = reachUsd;
        _maxRouteFailedAt = null;
      } catch (_) {
        _maxRouteFailedAt = DateTime.now();
      } finally {
        _maxRouteReading = false;
        if (mounted) _updateState(() {});
      }
    }());
  }

  /// Reads the venue's estimate for the stake on the slip while it is
  /// short of venue cash, so the ticket can show the move's fee and the
  /// button can say what Dollars are missing before any tap. One read per
  /// amount; a failed read keeps the fallback plan. [stakeUsd] is the
  /// stake the button stands for (the minimum on an empty slip).
  void _refreshFundingPlan(
      {required double required,
      required double ready,
      required double stakeUsd}) {
    if (_fundingPlanReading ||
        _fundingPlanAmount == stakeUsd ||
        stakeUsd <= 0) {
      return;
    }
    _fundingPlanReading = true;
    final amount = stakeUsd;
    unawaited(() async {
      try {
        final plan = await readBetFunding(
          ref.read(predictionsVenueFunderProvider),
          requiredUsd: required,
          readyUsd: ready,
        );
        if (!mounted) return;
        // Dollars short of the move: a Bitcoin leg may carry part of it,
        // priced on Orchestra's own spread for the fee row.
        final dollars = _dollarsUsd();
        double? spread;
        if (dollars + 1e-9 < plan.fundUsd) {
          spread = await bitcoinLegSpreadEstimate(
              cachedSpendingBitcoin(ref.read), plan.fundUsd - dollars);
          if (!mounted) return;
        }
        _fundingPlan = plan;
        _fundingPlanAmount = amount;
        _fundingBitcoinSpread = spread;
      } catch (_) {
        // The fallback share stands until the next read.
      } finally {
        _fundingPlanReading = false;
        if (mounted) _updateState(() {});
      }
    }());
  }

  /// One balance: a bet short of venue cash funds itself from Dollars and
  /// queues behind the credit, under ONE approval that covers the move and
  /// the bet. Dollars short of the move send the person to the Dollars
  /// door with nothing queued; a refused move clears the queued bet with
  /// Dollars untouched. Once Dollars have left, the autofire places the
  /// bet when the venue credits them (the slip may be closed by then).
  Future<void> _fundAndPlace({
    required double balance,
    required PolymarketFeeTerms terms,
    required double shortfallUsd,
    required String mode,
    required String outcomeLabel,
  }) async {
    final pendingNotifier = ref.read(pendingPolymarketBetProvider.notifier);
    void dropQueued() {
      if (!mounted) return;
      if (ref.read(pendingPolymarketBetProvider)?.status !=
          PendingBetStatus.failed) {
        pendingNotifier.clear();
      }
    }

    // A withheld `polymarket.deposit` shuts every door into Predictions,
    // this one included: the bet stays unplaced and the slip says why.
    if (await _refuseBlockedDeposit() != null) {
      _stopped('insufficient_balance');
      PolymarketPlacementDiagnostics.declined('deposit_blocked');
      PolymarketPlacementTimeline.finish('declined',
          reason: 'deposit_blocked');
      dropQueued();
      return;
    }
    final required = _predictionsRequired(terms);
    // What the venue lets a new buy spend now. Nothing was moved for this
    // bet before Confirm (pre-funding removed, 11 November 2026).
    final ready = _predictionsReady(balance);
    // Nothing moves for a market that no longer takes orders (audit
    // P1-5). Read alongside the move's estimate. A round that may end
    // before the money lands is funded all the same: the autofire places
    // nothing once it has, the money stays as Predictions cash.
    final marketRead = _readMarketWindow();
    OrderFundingPlan plan;
    try {
      plan = await _fundingPlanFor(required: required, ready: ready);
      final block = _fundingBlockFor(await marketRead);
      if (block != null) {
        dropQueued();
        _showFundingBlock(block);
        return;
      }
    } catch (e) {
      _decline('quote_failed', error: e);
      PolymarketPlacementTimeline.finish('declined', reason: 'quote_failed');
      dropQueued();
      if (mounted) {
        showMessageSnackBar(
            context: context,
            message: context.l10n.errorCopyGeneric,
            error: true);
      }
      return;
    }
    if (!mounted) return;
    PolymarketPlacementTimeline.mark('funding_plan');
    // The receipt's fee carries what this move costs, every leg.
    final fundingFees = _fundingFees(plan);
    _placedFundingFeeUsd = fundingFees.isEmpty || fundingFees.dollarsOnly
        ? plan.feeUsd
        : fundingFees.totalUsd;
    // The shared funding engine: Dollars first, then Bitcoin, and the
    // Investing cash only for what those cannot cover (founder decision,
    // 15 October 2026: venue to venue is the slow way;
    // [decideOrderSources]). Only when even that falls short is it the
    // Receive sheet, nothing queued. A stake the Max choice's "Dollars"
    // row wrote takes no Bitcoin leg ([_fundDollarsOnly]; founder, 8
    // December 2026): the Investing cash covers what Dollars lack, under
    // the same one approval, its legs bound as below.
    var pullFirst = false;
    OrderSources? sources;
    if (_dollarsUsd() + 1e-9 < plan.fundUsd) {
      // Dollars plus the other venue's reachable cash: the whole
      // Investments balance this move can draw on.
      var reach = _dollarsUsd();
      try {
        reach = await ref
            .read(venueCashPullerProvider)
            .reachUsd(exclude: OneBalanceVenue.predictions)
            .timeout(const Duration(seconds: 8));
      } catch (_) {}
      if (!mounted) return;
      final fromAdd = _bitcoinArmed;
      sources = await decideOrderSources(
        ProviderScope.containerOf(context, listen: false).read,
        fundUsd: plan.fundUsd,
        dollarsUsd: _dollarsUsd(),
        otherVenueUsd: reach - _dollarsUsd(),
        shownAddUsd: fromAdd ? _bitcoinTapAddUsd : null,
        sized: fromAdd ? _bitcoinTapPlan : null,
        investmentsCover: reach + 1e-9 >= plan.fundUsd,
        useBitcoin: !_fundDollarsOnly,
      );
      if (!mounted) return;
      pullFirst = sources.route == OrderSourceRoute.otherVenue;
    }
    if (sources != null && !pullFirst) {
      // Dollars short, whichever button was tapped ("Add $X", or the
      // bet): the person's own bitcoin funds the rest under this bet's
      // one approval, the Investing cash only what Bitcoin cannot. Only
      // when nothing covers it is it the Investments Receive sheet.
      await _fundAndPlaceFromBitcoin(
        balance: balance,
        plan: plan,
        required: required,
        ready: ready,
        mode: mode,
        outcomeLabel: outcomeLabel,
        dropQueued: dropQueued,
        sources: sources,
      );
      return;
    }
    // Investing cash for what Dollars lack is planned before the one
    // approval (nothing moves): its legs straight into Predictions are
    // bound into it and run only under it, exactly as planned.
    VenueCashPlan? legPlan;
    Map<String, Object?>? directLegs;
    if (pullFirst) {
      if (_moveUsd != plan.fundUsd) _moveId = null;
      legPlan = await _planVenueCashLegs(plan.fundUsd, moveId: _moveId);
      if (!mounted) return;
      if (legPlan == null || !legPlan.covers) {
        // The legs could not be planned: nothing is approved or moved.
        _stopped('funding_refused');
        PolymarketPlacementTimeline.finish('declined',
            reason: 'venue_cash_unread');
        dropQueued();
        showMessageSnackBar(
            context: context,
            message: context.l10n.betActionNotCompleted,
            error: true);
        return;
      }
      directLegs = _venueCashPuller.directLegLimit(
          legPlan, VenueCashDestination.predictions);
    }
    // One approval, bound to the whole placement, the funding leg and the
    // legs straight into Predictions.
    final grant = await _approveBet(funding: plan, directLegs: directLegs);
    PolymarketPlacementTimeline.mark('approval');
    if (grant == null) {
      PolymarketPlacementTimeline.finish('declined',
          reason: _lastDeclineReason ?? 'approval');
      dropQueued();
      return;
    }
    if (!mounted) {
      grant.revoke();
      return;
    }
    final pending = ref.read(pendingPolymarketBetProvider);
    if (pending == null || !_orderMatchesSelection(pending.tokenId)) {
      grant.revoke();
      dropQueued();
      return;
    }
    if (legPlan != null) {
      // Dollars and the Investing cash, every source at once, on the
      // bet's step graph from this approval (venue_cash_funded_order.dart).
      _runVenueCashFunded(
        grant: grant,
        pending: pending,
        legPlan: legPlan,
        plan: plan,
        required: required,
        ready: ready,
        balance: balance,
        mode: mode,
        outcomeLabel: outcomeLabel,
      );
      return;
    }
    // Approved: the bet's steps show from now, on this slip and (named)
    // on the Investments header, whatever happens to the slip.
    final runner = ref.read(bitcoinFundedOrderRunnerProvider);
    final fundedId = runner.beginFunded(_fundedLabel(pending, outcomeLabel));
    // The Dollars this bet moves are its own from this accept: an order
    // accepted meanwhile sizes and checks against the rest, never the
    // same dollars (committed_funds.dart). Another order took them first:
    // nothing moves, the Dollars door, exactly as a balance that fell.
    final commitments = ref.read(committedFundsProvider.notifier);
    if (!commitments.commitDollars(OneBalanceVenue.predictions,
        usd: plan.fundUsd, runId: fundedId)) {
      final short = commitments.dollarsShortUsd(
          OneBalanceVenue.predictions, plan.fundUsd);
      runner.dropFunded(fundedId);
      grant.revoke();
      pendingNotifier.clear();
      _stopped('insufficient_balance');
      PolymarketPlacementTimeline.finish('declined',
          reason: 'insufficient_dollars');
      await _openDollarsTopUp(
          shortfallUsd: short,
          requiredUsd: required,
          readyUsd: ready,
          topUpUsd: plan.fundUsd);
      return;
    }
    _swapNeeded = true;
    TrackingService.track('bet_slip_place', params: {
      'amount_bucket': TrackingService.usdBucket(_amount),
      ...TrackingService.exactUsd('amount_usd', _amount),
      'mode': mode,
      'swap_needed': 1,
      'balance_bucket': TrackingService.usdBucket(balance),
      ...TrackingService.exactUsd('balance_usd', balance),
      'market': _truncMarket(widget.marketQuestion),
      'outcome': outcomeLabel,
    });
    _orderPlaced = true;
    _trackSubmitted();
    _updateState(() {
      _isPlacing = true;
      _placedSuccess = false;
    });
    // Fund first, queue once the Dollars have left. Queued before the move,
    // venue cash already covering 99% of the stake fired the bet at once
    // (a smaller bet, the approval consumed) and the funding leg was then
    // refused, or both happened. The intent carries the funding cap now
    // (nothing fires before awaitingBalance).
    pendingNotifier.setIntent(
        pending.copyWith(fundUsd: plan.fundUsd, fundedRunId: fundedId));
    final outcome = await ref.read(orderFundingControllerProvider).fundAndQueue(
          venue: OneBalanceVenue.predictions,
          orderUsd: pending.amount,
          requiredUsd: required,
          readyUsd: ready,
          auth: UserGrantAuthorization(grant),
          fundUsd: plan.fundUsd,
          entrySource: widget.source,
          marketKind: _fastMarketKind?.name,
          onStage: (_) {
            if (mounted) _updateState(() {});
          },
        );
    if (ref.read(pendingPolymarketBetProvider)?.fundedRunId != fundedId) {
      // Keep the old transfer recorded without replacing a newer attempt.
      if (outcome case OrderFundingFunded(:final move)) {
        runner.followFunded(fundedId, move: move);
      } else {
        runner.dropFunded(fundedId);
      }
      grant.revoke();
      return;
    }
    switch (outcome) {
      case OrderFundingFunded(:final move):
        // Dollars have left. The row is in Activity; the autofire takes
        // over, once the venue holds what it held plus this move. The slip
        // may close now: nothing here is needed any more.
        PolymarketPlacementTimeline.mark('funded');
        final quoteRef = TrackingService.orderRef(move.quoteId);
        PredictionFundingLedger.instance.sent(quoteRef, usd: move.sentUsd);
        // The move's rows name this bet; its steps follow the autofire.
        runner.followFunded(fundedId, move: move);
        // An earlier try's legs home to Dollars: this move is their last
        // leg.
        MultiSourceMoveStore.attachFinal(
            _moveId, move.operationId ?? move.quoteId);
        _moveId = null;
        final current = ref.read(pendingPolymarketBetProvider) ?? pending;
        pendingNotifier.setIntent(current.copyWith(
          status: PendingBetStatus.awaitingBalance,
          fundUsd: plan.fundUsd,
          fundQuoteRef: quoteRef,
          fundReadyUsd: balance,
          fundArrivingUsd: move.arrivingUsdEstimate,
          queuedAt: DateTime.now(),
        ));
        // The Dollars have left: the slip closes, the journey goes on.
        _closeForStandingOrder();
      case OrderFundingNotNeeded():
        // The venue covers it after all: the queued bet fires on the
        // next balance tick.
        _moveId = null;
        final current = ref.read(pendingPolymarketBetProvider) ?? pending;
        pendingNotifier.setIntent(current.copyWith(
          status: PendingBetStatus.awaitingBalance,
          queuedAt: DateTime.now(),
        ));
        runner.followFunded(fundedId);
        _closeForStandingOrder();
      case OrderFundingRefused(:final reason, :final error):
        // Nothing left Dollars: the queued bet goes, the slip is back.
        grant.revoke();
        pendingNotifier.clear();
        _swapNeeded = false;
        _stopped('funding_refused', error: error);
        PolymarketPlacementTimeline.finish('failed', reason: 'funding_$reason');
        if (error is AuthGrantException || reason == 'user_cancelled') {
          // Declined at the rail's own prompt: nothing to show in steps.
          runner.dropFunded(fundedId);
        } else {
          // The move step failed; the money is in Investments.
          runner.stopFunded(fundedId,
              reason: 'venue_refused',
              message: mounted
                  ? (error == null
                          ? null
                          : HotSettlement.messageFor(error, context.l10n)) ??
                      context.l10n.betActionNotCompleted
                  : null);
        }
        if (!mounted) return;
        _updateState(() => _isPlacing = false);
        if (error is AuthGrantException) {
          await handleGrantFailure(context, error,
              action: SensitiveAction.pmBet);
          return;
        }
      case OrderFundingNeedsDollars():
        // Dollars fell short since the slip looked: the Dollars door.
        runner.dropFunded(fundedId);
        grant.revoke();
        pendingNotifier.clear();
        _swapNeeded = false;
        _stopped('insufficient_balance');
        PolymarketPlacementTimeline.finish('declined',
            reason: 'insufficient_dollars');
        if (!mounted) return;
        _updateState(() => _isPlacing = false);
        await _openDollarsTopUp(
            shortfallUsd: shortfallUsd,
            requiredUsd: required,
            readyUsd: ready,
            topUpUsd: plan.fundUsd);
    }
  }

  /// The bet funded from Dollars and the Investing cash, approved: every
  /// source starts at once on the bet's step graph ("Moving $6.00 from
  /// Investing", "Moving $5.00 from Dollars", Predictions' readiness, the
  /// bet), headless, whatever happens to this slip
  /// ([VenueCashFundedOrderRunner]). The approved plan runs exactly; the
  /// bet is queued with Dollars' own share (at once when there is none)
  /// and the autofire places it once Predictions hold enough. A leg home
  /// to Dollars lands by its order's status and goes on under the same
  /// approval; every wait is bounded and a stop says where the money is.
  void _runVenueCashFunded({
    required AuthGrant grant,
    required PendingBetIntent pending,
    required VenueCashPlan legPlan,
    required OrderFundingPlan plan,
    required double required,
    required double ready,
    required double balance,
    required String mode,
    required String outcomeLabel,
  }) {
    final container = ProviderScope.containerOf(context, listen: false);
    final source = widget.source;
    final marketKind = _fastMarketKind?.name;
    _swapNeeded = true;
    TrackingService.track('bet_slip_place', params: {
      'amount_bucket': TrackingService.usdBucket(_amount),
      ...TrackingService.exactUsd('amount_usd', _amount),
      'mode': mode,
      'swap_needed': 1,
      'balance_bucket': TrackingService.usdBucket(balance),
      ...TrackingService.exactUsd('balance_usd', balance),
      'market': _truncMarket(widget.marketQuestion),
      'outcome': outcomeLabel,
      'funding_source': 'venue_cash',
    });
    _orderPlaced = true;
    _trackSubmitted();
    _updateState(() {
      _isPlacing = true;
      _placedSuccess = false;
    });
    _closeForStandingOrder();
    // Held, never fired, until the chain queues it (awaitingBalance).
    ref
        .read(pendingPolymarketBetProvider.notifier)
        .setIntent(pending.copyWith(fundUsd: plan.fundUsd));
    ref.read(pendingBetAutoFireProvider);
    PolymarketPlacementTimeline.mark('funding_venue_cash');
    _moveId ??= MultiSourceMoveStore.newId();
    _moveUsd = plan.fundUsd;
    final run = container.read(venueCashFundedOrderRunnerProvider).start(
          predictionsVenueCashRequest(
            container,
            grant: grant,
            pending: pending,
            label: _fundedLabel(pending, outcomeLabel),
            legPlan: legPlan,
            fundUsd: plan.fundUsd,
            requiredUsd: required,
            readyUsd: ready,
            balanceUsd: balance,
            moveId: _moveId,
            entrySource: source,
            marketKind: marketKind,
          ),
        );
    _bitcoinRunId = run.id;
    unawaited(run.ended.then((end) {
      if (end == BitcoinFundedEnd.placed) _moveId = null;
      if (mounted) _onBitcoinRunEnded(run.id, end, source: 'venue_cash');
    }));
  }

  /// A hot slip whose whole Investments balance is short of the bet's move
  /// (founder decision 14 October 2026), whichever button was tapped: ONE
  /// approval for the bet, the Dollars move AND a Bitcoin → Dollars leg
  /// (at most the sized sats, `spark:BTC → spark:USDB`, to the wallet's
  /// own Spark address), then the chain runs headless
  /// ([BitcoinFundedOrderRunner]): Bitcoin → Dollars, Dollars →
  /// Predictions, the bet at a fresh price. The normal tap validated the
  /// bet and the market before this point; the leg is sized and checked
  /// against the wallet's bitcoin here ([decideSlipFunding], the order
  /// slip's same decision), before the prompt. Declining moves nothing.
  ///
  /// When the bitcoin genuinely does not cover X, nothing is approved: an
  /// "Add" tap opens the Dollars door itself once this returns
  /// ([_bitcoinFellBack]); a tap on the bet opens it here. Both prefill X.
  Future<void> _fundAndPlaceFromBitcoin({
    required double balance,
    required OrderFundingPlan plan,
    required double required,
    required double ready,
    required String mode,
    required String outcomeLabel,
    required void Function() dropQueued,
    required OrderSources sources,
  }) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final source = widget.source;
    final fromAdd = _bitcoinArmed;
    if (FundedOrdersNotifier.activeOf(
            ref.read(fundedOrdersProvider), OneBalanceVenue.predictions) !=
        null) {
      _stopped('previous_order_pending');
      PolymarketPlacementTimeline.finish('declined',
          reason: 'previous_order_pending');
      dropQueued();
      showMessageSnackBar(
          context: context,
          message: context.l10n.betOtherPredictionPlacingNote,
          error: true);
      return;
    }
    // An "Add" tap whose X no longer covers what Investments lack: nothing
    // moves and the button names the new figure.
    if (sources.route == OrderSourceRoute.addChanged) {
      _stopped('add_amount_changed');
      PolymarketPlacementTimeline.finish('declined',
          reason: 'add_amount_changed');
      dropQueued();
      _fundingPlan = plan;
      _fundingPlanAmount = _amount;
      _updateState(() {});
      return;
    }
    final dollars = _dollarsUsd();

    /// The bitcoin (or the rest of Investments) genuinely does not cover
    /// it: the money has to come from outside, so the Investments Receive
    /// sheet, for what is missing.
    Future<void> toReceive(double missingUsd) async {
      _bitcoinFellBack = true;
      _bitcoinFallbackUsd = missingUsd > 0 ? missingUsd : null;
      PolymarketPlacementTimeline.finish('declined',
          reason: 'insufficient_dollars');
      dropQueued();
      if (fromAdd || !mounted) return;
      _stopped('insufficient_balance');
      _trackStep('deposit');
      PolymarketPlacementDiagnostics.declined('insufficient_dollars');
      await openSlipReceive(context,
          venue: SlipVenue.predictions,
          depositWhenKnownEmpty: true,
          onDepositCompleted: slipTopUpReturned,
          addUsd: missingUsd,
          shortfallUsd: _receiveShortfallUsd());
    }

    /// Nothing could be worked out in time (no price, the wallet's own
    /// Spark address or the other venue's plan unread): nothing moves and
    /// no door opens; the slip says the bet did not go through.
    void unavailable(String reason) {
      _stopped('funding_refused');
      PolymarketPlacementTimeline.finish('declined', reason: reason);
      dropQueued();
      if (!mounted) return;
      showMessageSnackBar(
          context: context,
          message: context.l10n.betActionNotCompleted,
          error: true);
    }

    switch (sources.route) {
      case OrderSourceRoute.insufficient:
        await toReceive(sources.missingUsd > 0
            ? sources.missingUsd
            : slipDollarsShortfallUsd(
                topUpUsd: plan.fundUsd, dollarsUsd: dollars));
        return;
      case OrderSourceRoute.unavailable:
        unavailable('bitcoin_price_unread');
        return;
      case OrderSourceRoute.bitcoin:
        break;
      case OrderSourceRoute.dollars:
      case OrderSourceRoute.otherVenue:
      case OrderSourceRoute.addChanged:
        return;
    }
    final leg = sources.plan!;
    // Held from when "Add" showed: normally ready. A cold SDK is waited
    // on (the button stays busy), never taken for a lack of bitcoin.
    final ownSpark = await ownSparkForBitcoinLeg(container.read);
    // The rest of the bet from the other venue (Dollars first, then its
    // cash), planned before the one approval, which binds the legs that
    // go straight into Predictions.
    OtherVenuePlan? other;
    try {
      other = await planOtherVenueCash(_venueCashPuller,
              venue: OneBalanceVenue.predictions,
              fundUsd: plan.fundUsd,
              addUsd: leg.targetUsd,
              dollarsUsd: dollars)
          .timeout(const Duration(seconds: 8));
    } catch (_) {
      other = null;
    }
    if (!mounted) return;
    if (ownSpark == null) {
      unavailable('own_spark_unread');
      return;
    }
    if (other == null) {
      unavailable('venue_cash_unread');
      return;
    }
    if (!other.covers) {
      // The other venue's cash cannot bring the rest: what Dollars lack
      // with nothing from it.
      await toReceive(slipDollarsShortfallUsd(
          topUpUsd: plan.fundUsd, dollarsUsd: dollars));
      return;
    }
    final rest = other;
    // The Bitcoin leg the approval binds: via Dollars to the own Spark
    // address, or straight to the own Predictions deposit.
    final btcLeg = await bitcoinLegLimitFor(container.read,
        venue: OneBalanceVenue.predictions, leg: leg, ownSpark: ownSpark);
    if (!mounted) return;
    // The ONE approval: the bet, the Dollars it may take, the other
    // venue's legs straight into Predictions, the bitcoin leg. Held as the
    // bet's autofire grant. Declined: nothing is quoted or moved.
    final runner = container.read(bitcoinFundedOrderRunnerProvider);
    var declined = false;
    final run = await runner.startApproved(
      approve: () async {
        final grant = await _approveBet(
            funding: plan, directLegs: rest.directLegs, btcLeg: btcLeg);
        PolymarketPlacementTimeline.mark('approval');
        declined = grant == null;
        return grant;
      },
      build: (grant) {
        if (!mounted) {
          AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
          return null;
        }
        final pending = ref.read(pendingPolymarketBetProvider);
        if (pending == null || !_orderMatchesSelection(pending.tokenId)) {
          dropQueued();
          return null;
        }
        _swapNeeded = true;
        TrackingService.track('bet_slip_place', params: {
          'amount_bucket': TrackingService.usdBucket(_amount),
          ...TrackingService.exactUsd('amount_usd', _amount),
          'mode': mode,
          'swap_needed': 1,
          'balance_bucket': TrackingService.usdBucket(balance),
          ...TrackingService.exactUsd('balance_usd', balance),
          'market': _truncMarket(widget.marketQuestion),
          'outcome': outcomeLabel,
          'funding_source': 'bitcoin',
        });
        _orderPlaced = true;
        _trackSubmitted();
        _updateState(() {
          _isPlacing = true;
          _placedSuccess = false;
        });
        _closeForStandingOrder();
        // Held, never fired, while the bitcoin leg runs (converting holds
        // the venue's cash from the sweeper and a second bet out).
        final heldAttempt = pending.copyWith(
            status: PendingBetStatus.converting,
            fundUsd: plan.fundUsd,
            btcLeg: btcLeg);
        ref.read(pendingPolymarketBetProvider.notifier).setIntent(heldAttempt);
        String? activeRunId;
        ref.read(pendingBetAutoFireProvider);
        PolymarketPlacementTimeline.mark('funding_bitcoin');
        return BitcoinFundedOrderRequest(
          venue: OneBalanceVenue.predictions,
          bindAttempt: (id) {
            final bound = container
                .read(pendingPolymarketBetProvider.notifier)
                .bindFundingRun(heldAttempt, id);
            if (bound) activeRunId = id;
            return bound;
          },
          isCurrentAttempt: () => identical(
              container.read(pendingPolymarketBetProvider), heldAttempt),
          grant: grant,
          plan: leg,
          otherVenueUsed: rest.otherUsd > 0,
          label: FundedOrderLabel(
            venue: OneBalanceVenue.predictions,
            orderUsd: pending.amount,
            side: outcomeLabel,
            market: FundedOrderLabel.shortName(_shownQuestion),
            marketKey: pending.tokenId,
          ),
          fundUsd: plan.fundUsd,
          readyUsd: ready,
          // Each source's share is this bet's from the accept.
          dollarsUsd: min(dollars, plan.fundUsd),
          otherVenueUsd: rest.otherUsd,
          entrySource: source,
          // Runs whatever happens to this slip: reads only the container.
          // The rest from the other venue under the same grant, then the
          // move from Dollars.
          fundVenue: (controller, legs) async {
            final current = container.read(pendingPolymarketBetProvider);
            if (current == null ||
                current.fundedRunId != activeRunId ||
                current.tokenId != pending.tokenId ||
                current.status != PendingBetStatus.converting) {
              return const OrderFundingRefused('order_gone');
            }
            final venueCash = container
                    .read(polymarketTradingProvider)
                    .valueOrNull
                    ?.usdcBalance ??
                balance;
            return fundRestThenMove(
              legs: legs,
              puller: container.read(venueCashPullerProvider),
              venue: OneBalanceVenue.predictions,
              fundUsd: plan.fundUsd,
              readyUsd: ready,
              needsOtherVenue: rest.otherUsd > 0,
              grant: grant,
              queue: ({
                required double fundUsd,
                required double readyUsd,
                required double directArrivingUsd,
                String? moveId,
              }) async {
                final outcome = await controller.fundAndQueue(
                  venue: OneBalanceVenue.predictions,
                  orderUsd: pending.amount,
                  requiredUsd: required,
                  readyUsd: readyUsd,
                  auth: UserGrantAuthorization(grant),
                  fundUsd: fundUsd,
                  entrySource: source,
                  continueJourney: true,
                );
                final queued =
                    container.read(pendingPolymarketBetProvider) ?? current;
                if (queued.fundedRunId != activeRunId) return outcome;
                final pendingNotifier =
                    container.read(pendingPolymarketBetProvider.notifier);
                switch (outcome) {
                  case OrderFundingFunded(:final move):
                    // Dollars have left: the autofire places the bet once
                    // the venue holds what it held plus this move and the
                    // legs straight here, at a fresh price.
                    final quoteRef = TrackingService.orderRef(move.quoteId);
                    PredictionFundingLedger.instance
                        .sent(quoteRef, usd: move.sentUsd);
                    MultiSourceMoveStore.attachFinal(
                        moveId, move.operationId ?? move.quoteId);
                    pendingNotifier.setIntent(queued.copyWith(
                      status: PendingBetStatus.awaitingBalance,
                      fundUsd: plan.fundUsd,
                      fundQuoteRef: quoteRef,
                      fundReadyUsd: venueCash,
                      fundArrivingUsd:
                          move.arrivingUsdEstimate + directArrivingUsd,
                      queuedAt: DateTime.now(),
                    ));
                  case OrderFundingNotNeeded():
                    pendingNotifier.setIntent(queued.copyWith(
                      status: PendingBetStatus.awaitingBalance,
                      fundReadyUsd:
                          directArrivingUsd > 0 ? venueCash : null,
                      fundArrivingUsd:
                          directArrivingUsd > 0 ? directArrivingUsd : null,
                      queuedAt: DateTime.now(),
                    ));
                  default:
                    break;
                }
                return outcome;
              },
            );
          },
          dropOrder: () {
            final current = container.read(pendingPolymarketBetProvider);
            if (current != null &&
                current.fundedRunId == activeRunId &&
                current.tokenId == pending.tokenId &&
                (current.status == PendingBetStatus.converting ||
                    current.status == PendingBetStatus.awaitingDeposit)) {
              container.read(pendingPolymarketBetProvider.notifier).clear();
            }
            if (current?.fundedRunId == activeRunId) {
              AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
            }
            grant.revoke();
          },
        );
      },
    );
    if (run == null) {
      if (declined) {
        PolymarketPlacementTimeline.finish('declined',
            reason: _lastDeclineReason ?? 'approval');
        dropQueued();
      }
      return;
    }
    _bitcoinRunId = run.id;
    unawaited(run.ended.then((end) {
      if (mounted) _onBitcoinRunEnded(run.id, end);
    }));
  }

  /// The slip's Bitcoin-funded run ended. A placed bet or a venue refusal
  /// is the placing panel's (the confirmation, or Retry); a chain that
  /// stopped before the bet says so here, with the money where it is.
  void _onBitcoinRunEnded(String id, BitcoinFundedEnd end,
      {String source = 'bitcoin'}) {
    if (_bitcoinRunId != id) return;
    _bitcoinRunId = null;
    if (end == BitcoinFundedEnd.placed ||
        end == BitcoinFundedEnd.placementFailed) {
      return;
    }
    final error = ref.read(bitcoinFundedOrderRunnerProvider).errorOf(id);
    _stopped('funding_refused', error: error);
    PolymarketPlacementTimeline.finish('failed',
        reason: 'funding_${source}_${end.name}');
    _swapNeeded = false;
    _orderPlaced = false;
    // The steps keep the stop: the failed step and one line saying what
    // happened and where the money is (the refund, the unknown transfer,
    // "Your $X is in Investments"); the button is the bet again.
    _updateState(() => _isPlacing = false);
  }

  /// The X "Add $X to Investments" names on a hot slip
  /// ([BitcoinLegRules.addUsd], on the stake typed or, with nothing typed,
  /// the market's minimum): what the tap converts from bitcoin. Whether
  /// the bitcoin covers it is decided at the tap ([decideSlipFunding]) on
  /// the wallet's own figures. Set by the build.
  double? _shownAddUsd;

  /// [_shownAddUsd] as it was at the Add tap: what the leg converts.
  double? _bitcoinTapAddUsd;

  /// Whether [_warmBitcoinLeg] already ran for this slip.
  bool _ownSparkWarmed = false;

  /// From the first time "Add" shows, holds the wallet's own Spark
  /// address (the Bitcoin leg's pinned recipient) so the tap finds it
  /// ready instead of waiting on a cold SDK. Once per slip; a failed read
  /// is let go and the tap reads again.
  void _warmBitcoinLeg() {
    if (_ownSparkWarmed || _isLedger) return;
    _ownSparkWarmed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _ownSparkWarm != null) return;
      try {
        if (pickSpendingWallet(ref.read(settingsProvider)) == null) return;
        _ownSparkWarm = ref.listenManual(sparkSelfAddressProvider, (_, next) {
          if (next.hasError) {
            _ownSparkWarm?.close();
            _ownSparkWarm = null;
          }
        });
      } catch (_) {}
    });
  }

  /// The step lines of a funded bet on this slip: the Bitcoin leg (only
  /// with one), the move into Predictions, the bet.
  List<String> _fundingSteps(FundedOrderRecord record) => [
        if (record.fromBitcoin)
          context.l10n
              .slipStepAddingToInvestments(formatDollars(record.addUsd)),
        context.l10n.slipStepPreparingPrediction,
        context.l10n.slipStepPlacingBet(
            formatDollars(record.label.orderUsd), record.label.side),
      ];

  /// The funded bet for the market on this slip (this slip's, or one
  /// started before it was reopened): on its way, just placed, or stopped
  /// and not yet tried again.
  FundedProgress? _fundedProgress(List<FundedOrderRecord> records) {
    if (_isLedger) return null;
    final progress = FundedOrdersNotifier.progressOn(records,
        OneBalanceVenue.predictions, _selectedTokenId ?? '', DateTime.now());
    // A placed bet's finished steps show only while this slip is still
    // on its placement, never on a reopen.
    if (progress != null && progress.done && !_isPlacing) return null;
    return progress;
  }

  /// A new try on this market: an earlier stop's steps give way to it.
  void _clearFundedStop() {
    if (_isLedger) return;
    final notifier = ref.read(fundedOrdersProvider.notifier);
    final progress = FundedOrdersNotifier.progressOn(ref.read(fundedOrdersProvider),
        OneBalanceVenue.predictions, _selectedTokenId ?? '', DateTime.now());
    if (progress != null && progress.failed) {
      notifier.clearStop(progress.record.id);
    }
  }

  /// The label the funded record names this bet by.
  FundedOrderLabel _fundedLabel(PendingBetIntent pending, String side) =>
      FundedOrderLabel(
        venue: OneBalanceVenue.predictions,
        orderUsd: pending.amount,
        side: side,
        market: FundedOrderLabel.shortName(_shownQuestion),
        marketKey: pending.tokenId,
      );

  /// "Add more" under "Deposit incoming": the rest of the shortfall.
  Future<void> _addMoreDeposit(double shortfallUsd, double incomingUsd) async {
    if (await _refuseBlockedDeposit() != null || !mounted) return;
    await openSlipTopUp(
      context,
      ref,
      venue: SlipVenue.predictions,
      shortfallUsd: shortfallUsd,
      orderUsd: _amount,
      incomingUsd: incomingUsd,
      onReturned: slipTopUpReturned,
    );
  }

  /// The Predictions cash this stake takes: the stake plus the venue's
  /// fee ceiling at the price the ticket shows. [stakeUsd] defaults to
  /// the typed stake; the empty slip's button passes the minimum it
  /// would place.
  double _predictionsRequired(PolymarketFeeTerms terms, {double? stakeUsd}) {
    final stake = stakeUsd ?? _amount;
    if (!stake.isFinite || stake <= 0) return 0;
    final selected = widget.outcomes[_selectedIndex];
    // The fees at the order's worst price (its tolerance), plus the
    // rounding cent: the most the order can take of the venue's cash.
    final shown = _maxFeePrice ?? selected.price;
    final price = betSlipWorstFeePrice(
        limitPrice: _isLimitMode ? _limitPrice : null,
        shown: shown,
        slippagePct: _slippagePct);
    return terms.allInCost(stake, price) +
        PolymarketMarketBuyQuote.roundingHeadroom;
  }

  /// What the venue lets a new buy spend of [cash]: less what resting buys
  /// reserve (the placement checks the same figure).
  double _predictionsReady(double cash) {
    final orders =
        ref.read(polymarketTradingProvider).valueOrNull?.openOrders ??
            const [];
    final spendable = PolymarketBetController.spendableUsdc(cash, orders);
    // Less what an Investing order accepted meanwhile is about to pull
    // from it (committed_funds.dart): never this bet's.
    final held = ref.read(committedFundsProvider.notifier).heldUsd(
        MoneyPlace.predictions,
        exceptHeldOn: OneBalanceVenue.predictions);
    return held > 0 ? max(0.0, spendable - held) : spendable;
  }

  /// What this stake is short of in Predictions cash:
  /// [_predictionsRequired] less [cash]. The button and the tap read the
  /// same figure.
  double _predictionsShortfall(double cash, PolymarketFeeTerms terms,
      {double? stakeUsd}) {
    final stake = stakeUsd ?? _amount;
    if (!stake.isFinite || stake <= 0) return 0;
    return ShortfallRules.shortfallUsd(
        requiredUsd: _predictionsRequired(terms, stakeUsd: stake),
        readyUsd: _predictionsReady(cash));
  }

  @override
  SlipVenue get slipVenue => SlipVenue.predictions;

  /// Read while a deposit is on its way (about 20 s to a few minutes), so
  /// the button turns into the bet by itself. Nothing is placed: the
  /// person taps.
  @override
  void refreshSlipVenueCash() {
    final notifier = ref.read(polymarketTradingProvider.notifier);
    notifier.invalidateBalanceCache();
    unawaited(notifier.refresh().catchError((_) {}));
  }

  // ── Spot / Limit ────────────────────────────────────────────────────────

  /// Spot or Limit as the Advanced page's type tiles (advanced_ticket
  /// .dart), the type's one-sentence explanation under them. The same
  /// switch, seed and event as before.
  Widget _buildOrderTypeToggle(
      AppColorsExtension c, double currentPrice, Color sideColor) {
    return AdvancedTypeTiles(
      key: const ValueKey('bet-slip-order-type'),
      tileHeight: MediaQuery.sizeOf(context).height < 700 ? 68 : 76,
      options: [
        AdvancedTypeOption(
            label: context.l10n.betOrderTypeSpot,
            glyph: AdvancedTypeGlyph.market),
        AdvancedTypeOption(
            label: context.l10n.betOrderTypeLimit,
            glyph: AdvancedTypeGlyph.limit),
      ],
      selected: _isLimitMode ? 1 : 0,
      sideColor: sideColor,
      onSelected: (i) {
        final isLimit = i == 1;
        if (_isLimitMode == isLimit) return;
        _updateState(() {
          _isLimitMode = isLimit;
          if (isLimit && _limitPrice <= 0) {
            _limitPrice = _limitSeed(currentPrice);
          }
        });
        TrackingService.track('bet_slip_order_type',
            params: {'type': isLimit ? 'limit' : 'spot'});
      },
      explanation: _isLimitMode
          ? context.l10n.betSlipLimitExplainer
          : context.l10n
              .betSlipMarketExplainer(_slippagePct.toStringAsFixed(0)),
    );
  }

  void _trackLimitPriceEdited() {
    VenueAnalytics.settingChanged('bet_slip_limit_price_edited',
        setting: 'limit_price', value: 'edited', scope: _settingsScope);
  }

  Widget _buildLimitPriceInput(
      AppColorsExtension c, double currentPrice, Color sideColor) {
    // One tick a step, on the market's tick and inside its range (a 0.1¢
    // market reaches under 1¢ and over 99¢).
    void bump(int direction) {
      final next = polymarketStepLimitPrice(_limitPrice, _limitTick, direction);
      HapticFeedback.selectionClick();
      _updateState(() {
        _limitPrice = next;
        _draft.limitEdited = true;
      });
      _trackLimitPriceEdited();
    }

    final issue = _limitPriceIssue;
    // The book on the feed, when known: its best bid and ask on the rail,
    // and where a buy at the price fills at once (at or over the ask).
    final token = _selectedTokenId;
    final book = token == null || token.isEmpty
        ? null
        : PolymarketLiveBooks.instance
            .snapshot(token, maxAge: _typingBookAge);
    final ask = book?.bestAsk;
    final fillsNow = ask != null && _limitPrice >= ask - 1e-9;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AdvancedOddsTrack(
          price: _limitPrice,
          market: currentPrice.clamp(0.0, 1.0).toDouble(),
          tick: _limitTick,
          sideColor: sideColor,
          marketLabel:
              context.l10n.betMarketPrice(formatPolyCents(currentPrice)),
          bestBid: book?.bestBid,
          bestAsk: ask,
          fillsFrom: ask,
          title: context.l10n.betLimitPrice,
          formatPrice: polymarketLimitCentsLabel,
          // "Market 6%" under the market's tick snaps the price to it.
          onMarketTap: () =>
              _updateState(() => _limitPrice = _limitSeed(currentPrice)),
          // One card for the pair: the stepper is its last row.
          footer: AdvancedStepper(
            label: '',
            framed: false,
            value: polymarketLimitCentsLabel(_limitPrice),
            valueKey: const ValueKey('bet-slip-limit-price'),
            onStep: bump,
          ),
          thumbLabel: ask == null
              ? null
              : fillsNow
                  ? context.l10n.advancedFillsNow
                  : context.l10n.advancedRests,
          onChanged: (p) {
            _updateState(() {
              _limitPrice = p;
              _draft.limitEdited = true;
            });
            _trackLimitPriceEdited();
          },
        ),

        // Off the tick or out of range: said here, in red, and the
        // button stays shut until it is fixed (one step does it).
        if (issue != null) ...[
          SizedBox(height: 8.h),
          Text(
            issue,
            key: const ValueKey('bet-slip-limit-issue'),
            style: TextStyle(fontSize: 14.sp, color: AppColors.error),
          ),
        ],
        SizedBox(height: 8.h),
        Text(
          context.l10n.betLimitRestsOnBook,
          style: TextStyle(
            fontSize: 12.sp,
            color: c.textTertiary,
            height: 1.3,
          ),
        ),
      ],
    );
  }

  /// Every placement is USDC-only (user decision: no betting straight
  /// from Lightning). Kept as a method for the legacy call sites.
  String _resolveMode() => 'usdc';

  Future<void> _retryPlacement() async {
    // A retry is a new placement, so it asks for a fresh approval
    // (Phase 1b.4).
    if (_buyInFlight) return;
    _resetStanding();
    // A retry of a 5-minute round stopped by its price moving: the
    // submit says why it is sent again (categorical only).
    final stopped = ref.read(pendingPolymarketBetProvider);
    final retryParams = <String, Object>{
      if (stopped != null &&
          stopped.failureCode == 'round_price_moved' &&
          polyIsCryptoUpDown5m(stopped.eventSlug)) ...{
        'reason': 'price_moved',
        'market_kind': kCryptoUpDown5mKind,
      },
    };
    _clearFundedStop();
    _updateState(() => _buyInFlight = true);
    AuthGrant? grant;
    try {
      grant = await _approveBet();
    } finally {
      if (mounted) _updateState(() => _buyInFlight = false);
    }
    if (grant == null) return;
    if (!mounted) {
      grant.revoke();
      return;
    }
    final mode = _resolveMode();
    final balance =
        ref.read(polymarketTradingProvider).valueOrNull?.usdcBalance ?? 0;
    _swapNeeded = mode == 'btc' || (mode == 'smart' && balance < _amount);
    _trackSubmitted(extra: retryParams);
    _updateState(() {
      _placedSuccess = false;
      _isPlacing = true;
    });
    unawaited(_runPlacement(mode, grant));
  }

  /// Retry for a short round that ended with its bet not placed
  /// ([betSlipRetriesNextRound]): the series' next round now, resolved
  /// from the series (every window is a new market with its own slug and
  /// tokens), opens on a fresh slip with the same side and stake. The
  /// money is already Predictions cash, so nothing moves twice; nothing
  /// is placed until the person confirms there, under a new approval.
  Future<void> _retryOnNextRound() async {
    if (_buyInFlight) return;
    final stopped = ref.read(pendingPolymarketBetProvider);
    if (stopped == null) return;
    _updateState(() => _buyInFlight = true);
    Btc5MinEvent? round;
    try {
      round = await resolveNextPolyRound(
          ref.read(polyRoundWindowReaderProvider), stopped.eventSlug);
    } finally {
      if (mounted) _updateState(() => _buyInFlight = false);
    }
    if (!mounted) return;
    if (round == null) {
      showMessageSnackBar(
          context: context,
          message: context.l10n.builderMarketGone,
          error: true);
      return;
    }
    final outcomes = [
      PolymarketOutcome(
          name: 'Up',
          price: round.upPrice,
          tokenId: round.upTokenId,
          conditionId: round.conditionId),
      PolymarketOutcome(
          name: 'Down',
          price: round.downPrice,
          tokenId: round.downTokenId,
          conditionId: round.conditionId),
    ];
    final side = stopped.outcomeName.trim().toLowerCase();
    final index = side == 'down' || side == 'no' ? 1 : 0;
    final navigator = Navigator.of(context, rootNavigator: true);
    // In place, the page's pane takes the new round's slip.
    final host = _isInPlace ? context : navigator.context;
    final onDeposit = widget.onDeposit;
    _clearFundedStop();
    _dismissPlacing();
    // Nothing is placing any more: the pane may take the new slip now,
    // before this one builds again.
    _inPlace?.canLeave = true;
    // This slip (and its Advanced page, when open) gives way to the new
    // round's; the round sheet under it stays.
    navigator.popUntil(
        (r) => r.isFirst || r.settings.name != BetSlipSheet.routeName);
    if (!host.mounted) return;
    await BetSlipSheet.show(
      host,
      marketQuestion: round.title,
      marketSlug: round.slug,
      marketImage: round.image,
      outcomes: outcomes,
      initialOutcomeIndex: index,
      marketEndAt: round.endDate,
      marketCategory: 'crypto',
      initialAmountUsd: stopped.amount,
      onDeposit: onDeposit,
      source: 'round_retry',
    );
  }

  /// True once this placement has started accounting for the earlier
  /// order, so it runs once rather than on every rebuild.
  bool _resolvingPending = false;

  /// An earlier submission is unaccounted for, so the venue would not
  /// take this one. Finding out what happened to it is work, and it
  /// happens here, behind the CTA that is still spinning. Nothing reads
  /// as "checking" in front of the person: they see the button working
  /// and then the answer.
  Future<void> _resolveAwaitingConfirmation() async {
    if (_resolvingPending || _buyInFlight) return;
    _resolvingPending = true;
    _updateState(() => _buyInFlight = true);
    final notifier = ref.read(polymarketTradingProvider.notifier);
    final container = ProviderScope.containerOf(context, listen: false);
    final intent = ref.read(pendingPolymarketBetProvider);
    final tokenId = intent?.tokenId;
    final accepted = intent?.venueAccepted == true;
    final l10n = context.l10n;
    var result = (message: l10n.betOrderAcceptedPendingFill, read: true);
    try {
      // The submission guard already retries reads. Do not multiply that into
      // nine requests, or look up a receipt the venue just acknowledged.
      if (!accepted) {
        result = await checkEarlierPrediction(notifier, tokenId, l10n);
      }
    } finally {
      _buyInFlight = false;
      _resolvingPending = false;
    }
    TrackingService.track('bet_slip_pending_check_result',
        params: {'read': result.read});
    if (!mounted) return;
    // A result, not a progress bar: reached once, after the button has
    // finished. When it could not be settled, the result offers the check
    // again instead of only telling the person to do it.
    final navigator = Navigator.of(context, rootNavigator: true);
    _dismissPlacing();
    BetSlipSheet.popAllSheetsDownToBetSlipHost(navigator);
    pushKuteSuccessOverlay(
      navigator: navigator,
      overlay: EarlierPredictionResult(
        message: result.message,
        success: result.read,
        onDone: navigator.pop,
        recheck: () async {
          // The slip is gone by now; keep the account alive while it reads.
          final hold = container.listen(polymarketTradingProvider, (_, __) {});
          try {
            await container.read(polymarketTradingProvider.future);
            return await checkEarlierPrediction(
                container.read(polymarketTradingProvider.notifier),
                tokenId,
                l10n);
          } catch (_) {
            return (message: l10n.betConnectionUnavailable, read: false);
          } finally {
            hold.close();
          }
        },
      ),
    );
  }

  /// Release the ticket after a terminal placement state (back to the
  /// editable form).
  void _dismissPlacing() {
    ref.read(pendingPolymarketBetProvider.notifier).clear();
    _updateState(() {
      _isPlacing = false;
      _placedSuccess = false;
      _prepareFailed = false;
    });
  }

  /// Retry after the tap stopped before its order existed: the whole tap
  /// again (region, balance, setup, price, approval), which joins a setup
  /// still running rather than starting another.
  void _retryFromStart() {
    _updateState(() => _prepareFailed = false);
    unawaited(_handleBuy());
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // Warm the per-market minimum-order-size lookup so the buy
    // handler's synchronous read has data by the time the user
    // confirms (the provider is autoDispose; watching here keeps it
    // alive for the sheet's lifetime). Fail-safe: while loading, the
    // static $2 floor applies.
    final warmCid = widget.outcomes[_selectedIndex].conditionId;
    if (!_isLedger && warmCid != null && warmCid.isNotEmpty) {
      ref.watch(polymarketMinOrderSizeProvider(warmCid));
    }
    // Reopened from Sal's placing toast: once its order is placed the
    // slip goes, and Sal's result toast says so (nothing is placed here,
    // so there is no receipt of the slip's own). So does every other end
    // with nothing on the slip to show, as the Investing ticket does
    // (founder, 12 November 2026, on 2.2.0 (110): a live game's bet "got
    // stuck here at placing"): resting on the book or over quietly (its
    // record gone), cancelled, not placed with no funded stop to show, or
    // the price past the approval (Sal's toast asks for it, one tap opens
    // the slip at the new price; never the locked slip and the toast at
    // once). A funded bet's stop stays on the slip as it does on the one
    // that was left: the failed step, where the money is, the bet again.
    final followed = widget.standingEndedBefore;
    final followedToken = _standingTokenId;
    if (followed != null && followedToken != null) {
      ref.listen<StandingOrderState?>(
          standingOrdersProvider.select(
              (all) => _standingOrderIn(all, followedToken, followed)?.state),
          (prev, next) {
        if (_left || !mounted) return;
        final ended = next == null
            ? prev != null
            : next == StandingOrderState.filled ||
                next == StandingOrderState.cancelled ||
                next == StandingOrderState.needsApproval ||
                (next == StandingOrderState.failed &&
                    !(_fundedProgress(ref.read(fundedOrdersProvider))
                            ?.failed ??
                        false));
        if (ended) Navigator.of(context).maybePop();
      });
    }
    // Drive the placing panel's success → auto-close. When the engine
    // (or the BTC auto-fire) flips the intent to `done`, show the brief
    // "Placed" state, then close the sheet and land where the position
    // shows.
    if (!_isLedger) {
      ref.listen<PendingBetStatus?>(
          pendingPolymarketBetProvider.select((i) => i?.status),
          (prev, status) {
        // Left: the order's end is Sal's (the toast), never this slip's.
        if (!_isPlacing || _placedSuccess || _left) return;
        // `done` = order placed: show the success state and release the sheet.
        if (status == PendingBetStatus.done) {
          // Success haptic fires in PolymarketBetController (the single
          // choke point — it also covers the BTC auto-fire path where
          // this sheet is already closed), not here.
          if (betSlipEndsOnConfirmation(isLimit: _isLimitMode)) {
            // Spot bet placed: close the slip and show the shared
            // confirmation, which fires the success haptic as its check
            // completes (the controller skips it for this path). The
            // ticket stays as it is for the frame it takes to close, so
            // nothing flickers under the confirmation.
            _updateState(() => _placedSuccess = true);
            final intent = ref.read(pendingPolymarketBetProvider);
            // Part of a market order filled (the book ran out at the
            // approved price): the receipt says how much, and that the
            // rest was not bought.
            final partial = _partialFill(intent);
            final l10n = context.l10n;
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              if (!mounted) return;
              // The band snaps on _placedSuccess; the confirmation comes
              // once the snap has been seen (at once under Reduce Motion,
              // covered or in the background).
              await RubberBand.settle(context);
              if (!mounted || _left) return;
              final nav = Navigator.of(context, rootNavigator: true);
              ref.read(pendingPolymarketBetProvider.notifier).clear();
              showBetSlipPlacedConfirmation(
                navigator: nav,
                marketQuestion: intent?.marketQuestion ?? widget.marketQuestion,
                marketSlug: intent?.eventSlug ?? widget.marketSlug,
                marketImage: intent?.marketImage,
                outcome: intent?.outcomeName ?? '',
                total: intent?.amount ?? _amount,
                price: intent?.expectedPrice ?? 0,
                filledCost: intent?.filledCost,
                filledShares: intent?.filledShares,
                feeTerms: intent?.feeTerms,
                fundingFeeUsd: _placedFundingFeeUsd,
                note: partial == null
                    ? null
                    : l10n.betBuyPartialMarket(
                        partial.bought, partial.total, partial.price),
                position: placedPositionFor(
                  intent: intent,
                  outcomes: widget.outcomes,
                  eventSlug: widget.marketSlug,
                ),
                keepMarketSheet: polyIsFastBetRound(widget.marketSlug) ||
                    _placeHost != null,
              );
              _placeHost?.reset();
            });
            return;
          }
          // A limit order that bought shares on arrival ends on a receipt
          // too: all of it, or how much and that the rest waits at the
          // person's price (in Open orders).
          final limitIntent = ref.read(pendingPolymarketBetProvider);
          final limitBought = limitIntent?.filledShares ?? 0;
          if (limitBought > 0) {
            _updateState(() => _placedSuccess = true);
            final partial = _partialFill(limitIntent);
            final l10n = context.l10n;
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              if (!mounted) return;
              // The band snaps on _placedSuccess; the confirmation comes
              // once the snap has been seen (at once under Reduce Motion,
              // covered or in the background).
              await RubberBand.settle(context);
              if (!mounted || _left) return;
              final nav = Navigator.of(context, rootNavigator: true);
              ref.read(pendingPolymarketBetProvider.notifier).clear();
              if (partial == null) {
                showBetSlipPlacedConfirmation(
                  navigator: nav,
                  marketQuestion: limitIntent!.marketQuestion,
                  marketSlug: limitIntent.eventSlug,
                  marketImage: limitIntent.marketImage,
                  outcome: limitIntent.outcomeName,
                  total: limitIntent.amount,
                  price: limitIntent.limitPrice,
                  filledCost: limitIntent.filledCost,
                  filledShares: limitIntent.filledShares,
                  feeTerms: limitIntent.feeTerms,
                  fundingFeeUsd: _placedFundingFeeUsd,
                  position: placedPositionFor(
                    intent: limitIntent,
                    outcomes: widget.outcomes,
                    eventSlug: widget.marketSlug,
                  ),
                  keepMarketSheet: _placeHost != null,
                );
                _placeHost?.reset();
                return;
              }
              // P7: the Advanced page over a slip in place (a wide market
              // page) keeps that page and resets its slip.
              final inPlace = _placeHost;
              popBetSlipRoutes(nav, keepMarketPage: inPlace != null);
              inPlace?.reset();
              final cost = limitIntent!.filledCost;
              final costLabel =
                  cost == null ? null : '\$${cost.toStringAsFixed(2)}';
              pushKuteSuccessOverlay(
                navigator: nav,
                overlay: KuteConfirmation(
                  message: l10n.betPredictionPlaced,
                  amount: costLabel == null
                      ? null
                      : l10n.betAmountOnSide(
                          costLabel, limitIntent.outcomeName),
                  contextLine: _shownFor(
                      limitIntent.marketQuestion, limitIntent.eventSlug),
                  rows: {
                    l10n.betShares: limitBought.toStringAsFixed(2),
                    l10n.betOrderTypeRow: l10n.betOrderTypeLimit,
                    l10n.betLimitPrice: formatPolyCents(limitIntent.limitPrice),
                    l10n.betOrderDuration: l10n.betUntilCanceled,
                    // What the rest still holds at the person's price.
                    l10n.betReservedRow: formatDollars(
                        ((limitIntent.orderedShares ?? limitBought) -
                                    limitBought)
                                .clamp(0.0, double.infinity) *
                            limitIntent.limitPrice),
                  },
                  // How much bought, and that the rest waits at the
                  // person's price.
                  detail: l10n.betBuyPartialLimit(
                      partial.bought, partial.total, partial.price),
                  onDone: nav.pop,
                  // The rest waits at the person's price: "View orders"
                  // opens the Portfolio's P&L charts, where it is listed.
                  secondaryButtonText: l10n.investingViewOrders,
                  onSecondary: () {
                    nav.pop();
                    openInvestmentsOrders(nav.context,
                        product: 'predictions',
                        orderKind: 'limit_buy_partial');
                  },
                ),
              );
            });
            return;
          }
          // A limit buy that bought nothing yet rests on the book: once the
          // band's snap has been seen, the slip closes onto a pending
          // result sheet saying what waits at which price. The controller
          // keeps the success haptic for limit orders, so the sheet
          // (pending, no haptic) adds none.
          _updateState(() => _placedSuccess = true);
          final restingIntent = limitIntent;
          final l10n = context.l10n;
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            if (!mounted) return;
            await RubberBand.settle(context);
            if (!mounted || _left) return;
            ref.read(pendingPolymarketBetProvider.notifier).clear();
            final nav = Navigator.of(context, rootNavigator: true);
            // P7: the Advanced page over a slip in place (a wide market
            // page) keeps that page and resets its slip.
            final inPlace = _placeHost;
            popBetSlipRoutes(nav, keepMarketPage: inPlace != null);
            inPlace?.reset();
            if (restingIntent == null) return;
            final price = restingIntent.limitPrice;
            final shares = restingIntent.orderedShares ??
                polymarketLimitBuyShares(restingIntent.amount, price);
            final cost = '\$${restingIntent.amount.toStringAsFixed(2)}';
            pushKuteSuccessOverlay(
              navigator: nav,
              overlay: KuteConfirmation(
                tone: KuteConfirmationTone.pending,
                message: l10n.investingOrderAccepted,
                amount: restingIntent.outcomeName.isEmpty
                    ? cost
                    : l10n.betAmountOnSide(cost, restingIntent.outcomeName),
                contextLine: _shownFor(
                    restingIntent.marketQuestion, restingIntent.eventSlug),
                rows: betSlipRestingRows(l10n,
                    price: price, shares: shares, money: formatDollars),
                detail: l10n.betRestingBuyNote,
                onDone: nav.pop,
                // The order rests: "View orders" opens the Portfolio's P&L
                // charts, where it is listed.
                secondaryButtonText: l10n.investingViewOrders,
                onSecondary: () {
                  nav.pop();
                  openInvestmentsOrders(nav.context,
                      product: 'predictions', orderKind: 'limit_buy');
                },
              ),
            );
          });
        }
      });
    }
    // Actively-placing = the button is working, so the ticket is inert
    // and the sheet cannot be dismissed out from under the order. Only a
    // failure is terminal here (success hands off to the confirmation,
    // and an unaccounted-for order is still work in progress).
    final betStatus = _isLedger
        ? null
        : ref.watch(pendingPolymarketBetProvider.select((i) => i?.status));
    final placementFailed = (_isPlacing || _prepareFailed) &&
        betStatus == PendingBetStatus.failed;
    final activelyPlacing = (_isPlacing && !_placedSuccess && !placementFailed) ||
        _followingStanding();
    // Where the submitted order is; the button's label follows it.
    final placeStage = _isLedger
        ? null
        : ref.watch(pendingPolymarketBetProvider.select((i) => i?.stage));
    // An earlier submission nobody can account for is settled behind the
    // busy button, never in front of the person.
    if (betStatus == PendingBetStatus.awaitingConfirmation &&
        _isPlacing &&
        !_resolvingPending) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_resolveAwaitingConfirmation());
      });
    }
    final selected = widget.outcomes[_selectedIndex];
    final selectedColor = _colorForOutcome(_selectedIndex);
    // The compact sheet wears the side's colour, so the whole ticket is
    // re-inked on it. Advanced (fullscreen) keeps the neutral palette.
    final tintColors = sideTintPalette(c, selectedColor);
    final tintOn = tintColors.textPrimary;
    // BTC display unit honors Settings → Bitcoin unit. `'sats'` keeps
    // the legacy sats display; anything else (BTC / mBTC / bits) renders
    // as fractional BTC inside the slip — the user's setting is the
    // source of truth, the slip just follows.

    // Unscoped entry points still require the active spending wallet.
    // Explicit Ledger targets use their own approval path and never read
    // the active account while deciding which signer can place this order.
    final activeWallet = _isLedger
        ? null
        : ref.watch(settingsProvider.select((s) => s.activeWallet));
    final cantSign = activeWallet != null &&
        (activeWallet.isHardware ||
            activeWallet.isWatchOnly ||
            activeWallet.isExternalAddress ||
            activeWallet.isSigner);
    if (cantSign) {
      return _buildSwitchToSpendingWall(c);
    }

    // Use live WebSocket prices when available for real-time odds.
    // Only rebuild when prices for this market's tokens change.
    final outcomeTokenIds = widget.outcomes
        .expand((o) => [o.tokenId, if (_isLedger) o.noTokenId])
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toSet();
    final livePrices = ref.watch(livePriceProvider.select((s) {
      final filtered = <String, double>{};
      for (final id in outcomeTokenIds) {
        final p = s.prices[id];
        if (p != null) filtered[id] = p;
      }
      return LivePriceState(prices: filtered, live: s.live);
    }));
    // For candidate-picker events, the `selected` outcome is the Yes sub-market;
    // we derive the effective token/price based on whether the user picked the
    // Yes or No pill on that row.
    final String? effectiveTokenId =
        _isCandidatePicker && _buyNo ? selected.noTokenId : selected.tokenId;
    final lp = effectiveTokenId != null
        ? livePrices.prices[effectiveTokenId]
        : (selected.tokenId != null
            ? livePrices.prices[selected.tokenId]
            : null);
    final double yesLive = lp ?? selected.price;
    final double currentPrice = _isLedger
        ? _ledgerDisplayedPrice(livePrices)
        : _isCandidatePicker && _buyNo
            ? (1.0 - yesLive).clamp(0.0, 1.0)
            : yesLive;
    // When the user flips Yes↔No (or picks a different candidate) the price
    // context changes entirely, so re-seed the limit price to the new side's
    // market. Done in build (no setState) so it stays in sync with whatever
    // outcome is currently selected; manual stepper edits persist because the
    // side key is unchanged between them.
    // The market's tick and minimum while a limit is set (public book).
    _limitTerms = _isLimitMode &&
            effectiveTokenId != null &&
            effectiveTokenId.isNotEmpty
        ? ref.watch(polymarketLimitTermsProvider(effectiveTokenId)).valueOrNull
        : null;
    if (_isLimitMode) {
      final sideKey = '${_selectedIndex}_$_buyNo';
      if (_limitSideKey != sideKey) {
        _limitSideKey = sideKey;
        _draft.limitEdited = false;
        // On the tick, at or under the market: a mid of 53.5¢ seeds 53¢.
        _limitPrice = _limitSeed(currentPrice);
      } else if (!_draft.limitEdited &&
          _limitPrice > 0 &&
          !polymarketPriceOnTick(_limitPrice, _limitTick)) {
        // The market's own tick arrived after the seed (a 10¢ market):
        // an untouched seed follows it; a price set by hand is said off
        // the tick instead ([_limitPriceIssue]).
        _limitPrice = _limitSeed(currentPrice);
      }
    } else {
      _limitSideKey = null;
    }
    // Limit mode sizes against the user's chosen limit price; spot uses the
    // slippage-adjusted market price (so the displayed shares/total match
    // what the CLOB will execute).
    final prepared = ref.watch(pendingPolymarketBetProvider)?.marketQuote;
    final preparedPrice = (_buyInFlight || _isPlacing) &&
            prepared?.tokenId == effectiveTokenId &&
            prepared?.amount == _amount
        ? prepared?.maxPrice
        : null;
    // While typing, a market buy is the live book walked at the cap the
    // order is sent with ([_typingBuy]); null before a book is known.
    final typing = preparedPrice == null
        ? _typingBuy(effectiveTokenId, currentPrice)
        : null;
    // A send places nothing here: its figures, never a shut button.
    _thinBook = widget.sendPick == null ? typing?.thin : null;
    final double orderPrice = (_isLimitMode && _limitPrice > 0)
        ? _limitPrice
        : preparedPrice ?? typing?.maxPrice ?? _orderPriceFor(currentPrice);
    final double shares = _sharesFor(orderPrice);
    // What it pays if it wins: the shares the stake buys, $1 each. A
    // market buy walks the ask book up to the cap it is sent with (the
    // prepared quote's, else the live book's while typing), as the venue
    // fills it (founder, 13 November 2026, on 2.2.0 (122): $500 on a
    // 0.45c side read "Payout if you win $111,111.11", the stake over
    // the mid, when the book sold about 7,800 shares for it). Never at
    // the slippage cap either (founder, 12 November 2026, on 2.2.0
    // (110): "Payout if you win $4.83" on a $4.83 bet). Before a book is
    // known: the stake at the side's price now. A limit pays at its own
    // price.
    final preparedShares = preparedPrice != null ? prepared?.shares : null;
    final double payout;
    if (_isLimitMode && _limitPrice > 0) {
      payout = _sharesFor(_limitPrice);
    } else if (preparedShares != null && preparedShares > 0) {
      payout = (preparedShares * 100).floorToDouble() / 100;
    } else if (typing != null) {
      payout = (typing.shares * 100).floorToDouble() / 100;
    } else {
      payout = _sharesFor(currentPrice > 0
          ? min(currentPrice, orderPrice)
          : orderPrice);
    }

    double? cash;
    double? spendable;
    // Dollars plus the other venue's reachable cash (hot slip only).
    var otherSpendable = 0.0;
    // A hot slip's "Available" reads the figure Max writes, put in once
    // Max is worked out below (founder, 8 December 2026: the line read
    // $20.15, everything added up before fees, while Max wrote $18.88).
    var availableIsMax = false;
    String available;
    if (widget.ledgerWalletId case final walletId?) {
      final buyingPower = ref.watch(ledgerPmBuyingPowerProvider(walletId));
      if (!buyingPower.hasError && !buyingPower.isLoading) {
        spendable = buyingPower.valueOrNull?.spendable.toDouble();
        if (spendable != null) spendable /= 1e6;
        cash = spendable;
      }
      // The same one-line available figure Home shows. The Ledger branch
      // used to put a whole sentence about connecting the device here,
      // which made the slip read as a different screen.
      available = buyingPower.hasError || spendable == null
          ? '${context.l10n.available} ${formatDollars(0)}'
          : buyingPower.isLoading
              ? context.l10n.loadingAccount
              : '${context.l10n.available} ${formatDollars(spendable)}';
    } else {
      final trading = ref.watch(polymarketTradingProvider);
      final orders = ref.watch(polymarketOpenOrdersProvider);
      // A cash read that failed is unknown, not $0.00: "Updating balance…"
      // until a read lands, never an Available built on a 0.
      final account = trading.valueOrNull;
      cash = account != null && account.balanceKnown
          ? account.usdcBalance
          : null;
      if (!trading.hasError &&
          !orders.hasError &&
          cash != null &&
          orders.valueOrNull != null) {
        var committed = 0.0;
        for (final order in orders.valueOrNull!) {
          if (order.side.toUpperCase() != 'BUY') continue;
          final remaining = ((double.tryParse(order.originalSize) ?? 0) -
                  (double.tryParse(order.sizeMatched) ?? 0))
              .clamp(0.0, double.infinity);
          committed += remaining * (double.tryParse(order.price) ?? 0);
        }
        spendable = (cash - committed).clamp(0.0, double.infinity);
      }
      // The rest of Investments a bet draws on: Dollars and the other
      // venue's reachable cash (the figure the one-balance planner draws
      // on), never the Predictions cash alone. Max works on it (below),
      // and "Available" is Max: the line's states stay as they were, its
      // figure is written once Max is known.
      otherSpendable = ref
          .watch(investmentsSpendableExcludingProvider(
              OneBalanceVenue.predictions))
          .maxUsd;
      ref.watch(venueCashRefreshProvider);
      availableIsMax = widget.sendPick == null &&
          !trading.hasError &&
          !orders.hasError &&
          spendable != null;
      available = trading.hasError || orders.hasError
          ? context.l10n.feeUiBalanceUnavailable
          : spendable == null || availableIsMax
              ? context.l10n.betSlipBalanceUpdating
              // Send mode before its gift's reach is known: as it was.
              : context.l10n.betSlipAvailableAmount(formatDollars(
                  slipAvailableUsd(
                      venueUsd: spendable,
                      otherSpendableUsd: otherSpendable,
                      bitcoinUsd:
                          ref.watch(spendingBitcoinLandingUsdProvider))));
    }

    // Send mode: an amount is judged against what the person can really
    // reach for a gift, whose destination is Dollars
    // (one_balance/gift_funding.dart): this line, Max below, and the send's
    // refusal.
    final giftReach =
        widget.sendPick != null ? ref.watch(giftSpendableProvider) : null;
    if (giftReach != null) {
      ref.watch(venueCashRefreshProvider);
      available =
          context.l10n.betSlipAvailableAmount(formatDollars(giftReach));
    }

    // A market bet Confirm will fund is placed, once the money lands, at
    // the funded rule's price (at least 10% of room under 25¢): the price
    // its one approval covers. The chip under the amount says that price
    // whenever it is wider than the slip's own.
    var fundedMaxPrice = orderPrice;
    if (!_isLedger && !_isLimitMode && cash != null && _amount > 0) {
      final token = effectiveTokenId;
      final fundTerms = token == null || token.isEmpty
          ? PolymarketFeeTerms.worstCase
          : ref.watch(polymarketFeeTermsProvider(token)).valueOrNull ??
              PolymarketFeeTerms.worstCase;
      if (_predictionsShortfall(cash, fundTerms) > 0) {
        final funded = autofireOrderPrice(
            currentPrice, autofireSlippagePct(currentPrice, _slippagePct));
        if (funded > fundedMaxPrice) fundedMaxPrice = funded;
      }
    }

    // Max is the largest stake whose stake PLUS venue fees fits what is
    // spendable, sized at the price the order would pay. Until the
    // market's fee curve has loaded the documented maxima apply, which
    // only ever leaves a little more headroom. The engine re-checks the
    // same all-in figure before placing.
    //
    // The fee is sized at the LOWER of the order price and the side's
    // live price: a buy's fee per dollar rises as the fill price falls,
    // and the checks downstream size it at the price shown (the Ledger
    // reserve, the Deposit door) or at the best ask (the placement), not
    // at the slippage-raised order price. A hot market buy also keeps the
    // placement's rounding cent free. Preparation then re-fits a hot Max
    // to the executable best ask exactly.
    double? maxStake;
    // Max reaches past this account's cash: the bet is funded at the tap,
    // so it is not a spend-all of the venue's cash.
    var maxIsFunded = false;
    // The Max choice's Dollars figure (max_choice_sheet.dart): the largest
    // stake all the money already in dollars funds with no Bitcoin
    // swapped: the venue's cash, the wallet's Dollars and the Investing
    // cash within reach (founder, 8 December 2026; it used to stop at the
    // wallet's Dollars). Null until the venue's cash is read.
    double? dollarsMaxStake;
    var dollarsMaxIsFunded = false;
    // The first read of the route Max sizes on is in flight: the figure
    // is not known yet ([_maxRoute]).
    var maxRouteUnread = false;
    final maxFeePrice = _isLimitMode
        ? orderPrice
        : min(orderPrice, currentPrice.clamp(0.0001, 0.9999).toDouble());
    _maxFeePrice = maxFeePrice;
    if (spendable case final budget?) {
      final feeToken = effectiveTokenId;
      final terms = feeToken == null || feeToken.isEmpty
          ? PolymarketFeeTerms.worstCase
          : ref.watch(polymarketFeeTermsProvider(feeToken)).valueOrNull ??
              PolymarketFeeTerms.worstCase;
      final reserve = !_isLedger && !_isLimitMode
          ? PolymarketMarketBuyQuote.roundingHeadroom
          : 0.0;
      final venueOnly =
          terms.maxNotionalFor(budget, maxFeePrice, reserve: reserve);
      maxStake = venueOnly;
      dollarsMaxStake = venueOnly;
      // A hot slip's Max works on the whole wallet: the largest stake this
      // slip's own funding check passes (the venue's cash, else a move the
      // rest of Investments and what the spending Bitcoin lands cover, the
      // move's cost counted; founder, 28 October 2026). Past what
      // Investments hold, the tap converts the Bitcoin first, as for a
      // typed stake. Bitcoin too small to swap counts for nothing
      // ([orderBitcoinLandingUsdProvider]; founder, 8 December 2026).
      final bitcoinUsd =
          _isLedger ? 0.0 : ref.watch(orderBitcoinLandingUsdProvider);
      _maxBitcoinUsd = bitcoinUsd;
      if (!_isLedger &&
          otherSpendable + bitcoinUsd > 0 &&
          cash != null &&
          _depositBlock == null) {
        final venueCash = cash;
        final double reachRead = ref
                .watch(venueCashReachExcludingProvider(
                    OneBalanceVenue.predictions))
                .valueOrNull ??
            ref.watch(orderDollarsProvider);
        // Dollars and the Investing cash within reach.
        final dollarsReach = min(otherSpendable, reachRead);
        // With no Bitcoin swapped, Dollars too small to move on count
        // for nothing ([slipDollarsReachUsd]).
        final dollarsAloneReach = slipDollarsReachUsd(
            reachUsd: dollarsReach,
            dollarsUsd: ref.watch(orderDollarsProvider));
        final ready = _predictionsReady(venueCash);
        // The route as read for the whole reach, so the figure does not
        // move with the stake typed; until it is read, the stake's plan.
        if (widget.sendPick == null) {
          _wantMaxRoute(dollarsReach + bitcoinUsd);
          // Only the first read keeps the figure back: after one that
          // failed, the fallback's figure stands while it is tried again.
          maxRouteUnread = _maxRoute == null &&
              _maxRouteReading &&
              _maxRouteFailedAt == null;
        }
        final held = _maxRoute ?? _fundingPlan;
        // What the bet's funding sends for a stake (zero: the venue's
        // cash covers it).
        double fundFor(double stake) {
          final required = _predictionsRequired(terms, stakeUsd: stake);
          if (required <= ready + 1e-9) return 0;
          final plan = held != null && held.fundUsd > 0
              ? planBetFunding(
                  requiredUsd: required,
                  readyUsd: ready,
                  routeFee: 1 - held.arrivingUsd / held.fundUsd,
                  minUsd: held.minUsd)
              : planBetFunding(requiredUsd: required, readyUsd: ready);
          return plan.fundUsd;
        }

        // One rule on two reaches ([slipMaxWithReachUsd]): the money
        // already in dollars, then that plus the Bitcoin that can be
        // swapped.
        double maxWith(double bitcoin) => slipMaxWithReachUsd(
              venueMaxUsd: venueOnly,
              upperUsd: terms.maxNotionalFor(
                  budget + otherSpendable + bitcoin, maxFeePrice,
                  reserve: reserve),
              reachUsd:
                  bitcoin > 0 ? dollarsReach + bitcoin : dollarsAloneReach,
              fundUsdFor: fundFor,
            );
        final fromDollars = maxWith(0);
        if (fromDollars > venueOnly) {
          dollarsMaxStake = fromDollars;
          dollarsMaxIsFunded = true;
        }
        final funded = bitcoinUsd > 0 ? maxWith(bitcoinUsd) : fromDollars;
        if (funded > venueOnly) {
          maxStake = funded;
          maxIsFunded = true;
        }
      }
    }

    // "Available" is the figure Max writes for the whole wallet, to the
    // cent it writes ([_filledAmountUsd]), so the two never disagree
    // (founder, 8 December 2026). A Ledger keeps its own line; send mode
    // its gift's reach (above).
    if (availableIsMax && maxStake != null && !maxRouteUnread) {
      available = context.l10n.betSlipAvailableAmount(
          formatDollars(_filledAmountUsd(maxStake, 100)));
    }

    if (widget.sendPick != null) {
      // Nothing is placed here: Max is the gift's reach, not a stake fitted
      // to this venue's cash and its fees. Null: not known yet.
      maxStake = giftReach;
      maxIsFunded = true;
    }

    // What the Max choice offers (max_choice_sheet.dart), on the figures
    // just worked out. A Ledger and send mode have no choice; the whole
    // wallet waits while the Bitcoin's value is not known yet, never a
    // figure without it. Bitcoin too small to swap is none: no sheet.
    final choiceBitcoin = _isLedger || widget.sendPick != null
        ? 0.0
        : ref.watch(orderBitcoinLandingKnownUsdProvider);
    _maxChoiceBitcoinUsd = choiceBitcoin;
    _maxChoiceDollarsBudget = dollarsMaxIsFunded ? null : spendable;
    _maxChoiceWalletBudget = maxIsFunded ? null : spendable;
    _publishMaxChoice(MaxChoiceAmounts(
        dollarsUsd: dollarsMaxStake,
        walletUsd: choiceBitcoin == null ? null : maxStake));

    final ledgerStatus = _isLedger
        ? ref.watch(ledgerPmPendingBetProvider(widget.ledgerWalletId!))
        : null;
    final ledgerLocked = _draft.ledgerBusy ||
        _draft.ledgerPending ||
        (ledgerStatus != null &&
            (ledgerStatus.isLoading ||
                ledgerStatus.hasError ||
                ledgerStatus.valueOrNull != false));

    Widget ticket({required bool fullscreen}) {
      // The compact slip wears the side colour; Advanced keeps the app
      // palette (user decision: only sheets wear the direction).
      final tc = fullscreen ? c : tintColors;
      // The side block is identical on both steps — it says what is being
      // bought — so it is built once.
      final sideBlock = <Widget>[
        if (_isBinary)
          _buildBinaryToggle(tc, livePrices)
        else if (_isThreeWay)
          _buildThreeWayToggle(livePrices)
        else ...[
          _buildSelectedOutcomeHeader(tc, livePrices,
              accentText: tc.textPrimary),
          if (_isCandidatePicker) ...[
            SizedBox(height: 10.h),
            _buildCandidateSideToggle(livePrices),
          ],
        ],
      ];
      // The fee is estimated where the stake is expected to fill, the same
      // price Max and the placement check size it at: the side's live
      // price, never the slippage-raised cap. A buy's fee per dollar rises
      // as the fill price falls, so pricing it at the cap understated it,
      // most on favourites (a 95c side capped at 99.99c showed about no
      // venue fee at all). A limit is priced at its own limit.
      // One balance: a bet short of venue cash moves Dollars first; the
      // move's own cost is folded into the one fee row (the total, plus a
      // "Move fee" detail), never a row of its own.
      final moveFee = _moveFee(cash);
      // The Advanced page's summary card: the same row, Retry inline.
      final advancedFeeSummary = PolymarketFeeSummary(
        tokenId: effectiveTokenId,
        shares: _sharesFor(maxFeePrice),
        price: maxFeePrice,
        bitcoinFirst: false,
        limit: _isLimitMode,
        hasFunds: cash == null || cash > 0 || moveFee != null,
        showNote: _showAdvanced,
        moveFeeUsd: moveFee?.usd,
        moveFeeLabel: context.l10n.slipMoveFee,
        moveFeePending: moveFee != null && moveFee.usd == null,
        moveLegs: moveFee?.legs ?? const [],
        retryInline: true,
      );
      final feeSummary = PolymarketFeeSummary(
        tokenId: effectiveTokenId,
        shares: _sharesFor(maxFeePrice),
        price: maxFeePrice,
        bitcoinFirst: false,
        limit: _isLimitMode,
        // A bet short of venue cash is funded from Dollars: the row prices
        // it (venue fees plus the move) instead of asking for funds.
        hasFunds: cash == null || cash > 0 || moveFee != null,
        showNote: _showAdvanced,
        moveFeeUsd: moveFee?.usd,
        moveFeeLabel: context.l10n.slipMoveFee,
        moveFeePending: moveFee != null && moveFee.usd == null,
        moveLegs: moveFee?.legs ?? const [],
      );
      // On a limit the venue's minimum is in shares: said with it, in red
      // on the Advanced page (the button offers the minimum stake).
      final minBetWarning = _amount > 0 && _amount < _effectiveMinBetUsd
          ? Text(
              _isLimitMode
                  ? '${context.l10n.betMinimumBetIs(formatDollars(_effectiveMinBetUsd))} '
                      '${context.l10n.betLimitMinimumShares(polymarketSharesFigure(_limitMinShares))}'
                  : context.l10n
                      .betMinimumBetIs(formatDollars(_effectiveMinBetUsd)),
              key: const ValueKey('bet-slip-minimum-warning'),
              style: TextStyle(
                  fontSize: 14.sp,
                  color: fullscreen && _isLimitMode
                      ? AppColors.error
                      : tc.textSecondary),
            )
          : null;
      // A placement that did not go through says so on the ticket the
      // person is still looking at, and the CTA underneath becomes the
      // retry the locked panel used to carry.
      // A funded bet's stop: on the Advanced page it is told in its steps
      // under the button (the failed step, what happened, where the money
      // is), never twice. The plain slip folds its journey away and comes
      // back as it was typed, the same words in this one notice.
      final stopped = _fundedProgress(ref.watch(fundedOrdersProvider));
      final stoppedRecord =
          stopped != null && stopped.failed ? stopped.record : null;
      final fundedStop = placementFailed && stoppedRecord != null;
      final failureNotice = !fullscreen && stoppedRecord != null
          ? PolySlipNotice(
              key: const ValueKey('bet-slip-funded-stop'),
              title: context.l10n.betCouldNotPlacePrediction,
              message:
                  fundedStopLine(context.l10n, stoppedRecord, formatDollars),
            )
          : placementFailed && !fundedStop
              ? PolySlipNotice(
                  title: context.l10n.betCouldNotPlacePrediction,
                  message: ref.watch(pendingPolymarketBetProvider
                          .select((i) => i?.errorMessage)) ??
                      context.l10n.betFundsSafeRetryOrClose,
                )
              : null;

      final action = Padding(
        padding: EdgeInsets.fromLTRB(
            20.w,
            8.h,
            20.w,
            fullscreen || _isInPlace
                ? 16.h
                : max(16.h, MediaQuery.of(context).padding.bottom)),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (_tradeBlock case final reason?)
            CapabilityBlockNote(reason)
          else if (_draft.openOfflineNote case final note? when !_isPlacing)
            CapabilityBlockNote(note),
          if (_advancedBlock case final reason? when reason != _tradeBlock)
            CapabilityBlockNote(reason),
          // The book cannot fill the stake under the order's cap: the
          // same words a placement stopped for it says, before the tap.
          if (_thinBook case final thin?
              when !activelyPlacing && !placementFailed)
            CapabilityBlockNote(polymarketThinBookMessage(context.l10n, thin),
                key: const ValueKey('bet-slip-thin-book-note')),
          // Another prediction is still being placed (one at a time): said
          // here, and a tap opens the one placing ([_heldByOtherBet]).
          if (_heldByOtherBet())
            GestureDetector(
              key: const ValueKey('bet-slip-other-placing'),
              behavior: HitTestBehavior.opaque,
              onTap: _openOtherBet(),
              child: CapabilityBlockNote(
                  context.l10n.betOtherPredictionPlacingNote),
            ),
          // While an order waits on a live game's in-play delay, the line
          // over the button says why it is taking a moment.
          if (_liveDelayNote(placeStage, activelyPlacing) case final note?)
            Padding(
              padding: EdgeInsets.only(bottom: 6.h),
              child: Text(
                note,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: tc.textSecondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          // The action fades out and the new one in when it changes what
          // it is (the deposit door giving way to Predict once a deposit
          // lands), never as its amount changes, and never two labels at
          // once.
          () {
            final primary = _buildPrimaryAction(tc, selectedColor, selected,
                busy: activelyPlacing,
                failed: placementFailed,
                busyLabel: _placingLabel(betStatus),
                stepsUnder: fullscreen);
            return ArrivalSwitcher(
              state: primary.key ?? primary.runtimeType,
              alignment: Alignment.bottomCenter,
              sequential: true,
              child: primary,
            );
          }(),
        ]),
      );
      // While the money moves the plain slip shows its journey where the
      // figures were (they and the keypad fold away), the amount staying
      // with one quiet line under it. Worked out after the button, which
      // decides the Dollars door's figure the line under the amount names.
      final journey =
          fullscreen ? null : _fundingJourney(activelyPlacing, running: true);
      final journeyShown = journey != null;
      // Locked on its accepted order with no money journey to show (its
      // journey done, the bet funded from what Predictions held, or the
      // slip reopened from the order's record): the same locked slip all
      // the same, as the Investing ticket (founder, 12 November 2026, on
      // 2.2.0 (110): a live game's bet showed the keypad, the amount and
      // "Payout if you win" under an "OK"): the order's figure, the
      // keypad folded, the journey's last line (the bet being placed) in
      // its place. Never the editable form while its order is on its way.
      final standingLocked = !fullscreen &&
          !journeyShown &&
          !_isLedger &&
          widget.sendPick == null &&
          !placementFailed &&
          stoppedRecord == null &&
          _standingOnItsWay();
      final lockedShown = journeyShown || standingLocked;
      // Its money already landed (or it never needed any): the journey's
      // lines done, the bet's own line running.
      final landed = standingLocked
          ? FundedOrdersNotifier.progressOn(ref.watch(fundedOrdersProvider),
              OneBalanceVenue.predictions, _selectedTokenId ?? '',
              DateTime.now())
          : null;
      final placingSteps = landed != null
          ? _fundingSteps(landed.record)
          : [
              context.l10n.slipStepPreparingPrediction,
              context.l10n.slipStepPlacingBet(
                  formatDollars(_amount), _sideDisplayName(selected)),
            ];
      final placingLine = standingLocked
          ? SlipFundingSteps(
              key: const ValueKey('bet-slip-standing-placing'),
              steps: placingSteps,
              active: placingSteps.length - 1,
              from: landed?.record.fromBitcoin == true
                  ? MoneyPlace.bitcoin
                  : MoneyPlace.dollars,
              to: MoneyPlace.predictions,
              haptics: !_left,
            )
          : null;
      // What the locked slip says it pays: the order's own figures (its
      // fill, else the shares its signed order buys at the approved
      // price), never the live slip's figure recomputed at a price read
      // after the accept.
      final lockedPayout = lockedShown ? _orderPayout(payout) : payout;
      // Advanced holds exactly the same controls as before, grouped into
      // four boxes instead of one long run: what you are buying, how much,
      // how the order rests, what it comes to — and the read-only rows
      // folded into Details. Nothing here computes or guards anything.
      final form = Padding(
        // The Advanced page's frame holds its own side room.
        padding: fullscreen
            ? EdgeInsets.zero
            : EdgeInsets.symmetric(horizontal: 20.w),
        child: fullscreen
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 4.h),
                  // What is bought: the market's picture beside its
                  // question.
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if ((widget.marketImage ?? '').isNotEmpty &&
                          PolyPictureLead.shown(widget.marketImage))
                        PolyPictureLead(
                          url: widget.marketImage!,
                          size: 40.sp,
                          radius: 12.r,
                          gap: 12.w,
                          fallback: Container(
                            width: 40.sp,
                            height: 40.sp,
                            color: tc.surfaceLight,
                          ),
                        ),
                      Expanded(
                        child: Text(polySlipTitle(_shownQuestion),
                            // A small phone keeps the hero, the tiles and
                            // the first input in view: two lines there.
                            maxLines: MediaQuery.sizeOf(context).height < 700
                                ? 2
                                : 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.25,
                                color: tc.textPrimary)),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  ...sideBlock,
                  SizedBox(height: 22.h),
                  // The amount, the page's hero; what can be spent under
                  // it, the market's minimum under that.
                  AdvancedHeroAmount(
                    controller: _amountController,
                    caption: available,
                    readOnly: _draft.ledgerBusy || _draft.ledgerPending,
                    inputFormatters: const [
                      DecimalInputFormatter(fractionDigits: 2)
                    ],
                    below: minBetWarning,
                  ),
                  SizedBox(height: 22.h),
                  ..._buildOrderControls(tc, currentPrice, selectedColor),
                  SizedBox(height: 16.h),
                  // What it comes to: the win figure first, in green.
                  AdvancedSummaryCard(
                    key: const ValueKey('bet-slip-advanced-summary'),
                    headline: AdvancedSummaryRow(
                        context.l10n.betReceiptPayout, formatDollars(payout),
                        key: const ValueKey('bet-slip-advanced-payout')),
                    headlineColor: _kPolyGreen,
                    // The return multiple: the payout over the stake.
                    headlineChip: _amount > 0 && payout > 0
                        ? '${(payout / _amount).toStringAsFixed(1)}×'
                        : null,
                    rows: [
                      AdvancedSummaryRow(context.l10n.amount,
                          formatDollars(_amount > 0 ? _amount : 0)),
                      AdvancedSummaryRow(context.l10n.betSlipEstimatedShares,
                          shares.toStringAsFixed(2)),
                      AdvancedSummaryRow(
                          _isLimitMode
                              ? context.l10n.betPricePerShare
                              : context.l10n.ledgerBetWorstPrice,
                          formatDollars(orderPrice)),
                      if (_isLimitMode) ...[
                        AdvancedSummaryRow(context.l10n.betOrderTypeRow,
                            context.l10n.betOrderTypeLimit),
                        AdvancedSummaryRow(context.l10n.betOrderDuration,
                            context.l10n.betUntilCanceled),
                      ],
                    ],
                    footer: [
                      SizedBox(height: 4.h),
                      advancedFeeSummary,
                      AdvancedSummaryCard.rowOf(context, _fundingSourceRow()),
                    ],
                  ),
                  // This market's resting orders, where the next one is
                  // set: the Orders tab's rows, each with its Cancel.
                  if (!_isLedger && widget.sendPick == null)
                    PolyMarketOrders(here: _orderIsHere, top: 14.h),
                  if (failureNotice != null) ...[
                    SizedBox(height: 14.h),
                    failureNotice,
                  ],
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (failureNotice != null) ...[
                    failureNotice,
                    SlipGap(12.h),
                  ],
                  // While the money moves the side is settled: it folds
                  // away with the rest, the order's line says it.
                  FoldAway(
                    folded: lockedShown,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [...sideBlock, SlipGap(22.h)],
                    ),
                  ),
                  // One small Max chip beside the figure, then the
                  // Advanced pill (its dot when it is not the default);
                  // the market's
                  // minimum rides on the available line under it, red while
                  // the stake is under it. A balance too small to stake has
                  // no Max and goes straight to the deposit door instead.
                  // While the money moves the top is the bet itself, one
                  // big number rolling up from what Predictions already
                  // holds to the stake as each leg lands; a stop brings the
                  // amount back as it was typed.
                  ArrivalSwitcher(
                    state: lockedShown,
                    child: lockedShown
                        ? SlipOrderFigure(
                            record: journey?.record,
                            orderUsd: _amount,
                            money: formatDollars,
                            orderLine: context.l10n.betSlipPaysIfYouWin(
                                _sideDisplayName(selected),
                                formatDollars(lockedPayout)),
                          )
                        : _buildAmountHero(
                            available,
                            belowMinimum: minBetWarning != null,
                            onMax: maxStake != null && maxStake >= _kMinBetUsd
                                ? () => _onMaxTapped(maxStake!,
                                    maxIsFunded ? null : spendable)
                                : null,
                            // Shut too while its figure is being read
                            // (the line beside it says "Updating").
                            maxLocked: _buyInFlight ||
                                ledgerLocked ||
                                activelyPlacing ||
                                maxRouteUnread,
                            advancedModified:
                                _advancedSummary(orderPrice, fundedMax: fundedMaxPrice) != null,
                          ),
                  ),
                  // Two figures, no boxes: what it pays if it wins and the
                  // fee, zero in each until a stake is typed (a tap on the
                  // fee opens its breakdown sheet). Advanced is the pill
                  // beside Max; when it is not the default, a chip under
                  // the amount says what it is set to. They give their
                  // room to the money's journey while it runs.
                  FoldAway(
                    folded: lockedShown,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_advancedSummary(orderPrice, fundedMax: fundedMaxPrice)
                            case final summary?) ...[
                          SlipGap(10.h),
                          SlipAdvancedChip(
                              text: summary, onTap: _openAdvanced),
                        ],
                        SlipGap(24.h),
                        SlipFigures(
                          left: _buildPayoutFigure(payout),
                          right: KeyedSubtree(
                            key: const ValueKey('bet-slip-fee-tile'),
                            child: MoneyFeeFigure(child: feeSummary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SlipJourney(steps: journey?.steps ?? placingLine),
                  SlipGap(12.h),
                ],
              ),
      );
      if (fullscreen) {
        // The Advanced page (advanced_ticket.dart): the form scrolls under
        // the one primary, which floats over a fade of the page's ground,
        // never in a bar of its own.
        return AdvancedTicketFrame(
          title: context.l10n.betSlipAdvancedTitle,
          canPop: _standingAccepted ||
              (!_buyInFlight && !_draft.ledgerBusy && !activelyPlacing),
          onBack: () => Navigator.of(context).pop(),
          scrollKey: const ValueKey('prediction-advanced-form-scroll'),
          // Marked when it is over a slip in place (a wide market page),
          // whose page a placement keeps ([_placeHost]).
          contentKey: _placeHost != null
              ? const ValueKey('prediction-advanced-over-in-place')
              : null,
          primaryHeight: kuteBarScrollClearance.h + 24.h,
          primary: action,
          children: [
            IgnorePointer(
                ignoring: _buyInFlight || ledgerLocked || activelyPlacing,
                child: form),
          ],
        );
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IgnorePointer(
            ignoring: _buyInFlight || _draft.ledgerBusy || activelyPlacing,
            child: _buildHeader(tc, selectedColor),
          ),
          // The form over the pinned keypad, fitted to the screen: the
          // keypad gives its room first, then the ticket goes compact,
          // and only then does the form scroll (SlipFormBody).
          Flexible(
            child: SlipFormBody(
              expandForMessage: false,
              form: IgnorePointer(
                  ignoring: _buyInFlight || ledgerLocked || activelyPlacing,
                  child: form),
              // While the money's journey shows the stake cannot change:
              // the keypad folds away and the journey takes its room, so
              // nothing is squeezed. A stop brings it back with the rest
              // of the slip.
              input: FoldAway(
                folded: lockedShown,
                child: _buildAmountKeypad(
                    _buyInFlight || ledgerLocked || activelyPlacing),
              ),
            ),
          ),
          // In the side panel (EXPANDED), what the person holds on this
          // market, over the button (kute_side_panel.dart).
          if (_inPlace != null) SlipPanelFooterSlot(horizontal: 20.w),
          action,
        ],
      );
    }

    // Both steps of the ticket — the compact slip and the fullscreen
    // Advanced page — sit inside the side colour and hand the whole
    // subtree the tinted palette, so every child that reads
    // `context.colors` follows the side without knowing about it.
    final baseTheme = Theme.of(context);
    final tintDuration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 200);
    Widget tinted(Widget child) => SheetTint(
          side: selectedColor,
          on: tintOn,
          child: Theme(
            data: baseTheme.copyWith(
              brightness:
                  tintOn == Colors.white ? Brightness.dark : Brightness.light,
              extensions: [
                ...baseTheme.extensions.values
                    .where((e) => e is! AppColorsExtension),
                tintColors,
              ],
            ),
            child: child,
          ),
        );

    // Locked while it places, as always; once the accept made a standing
    // order of it, the person may leave (the order goes on).
    final canLeave = _standingAccepted ||
        (!_buyInFlight && !_draft.ledgerBusy && !activelyPlacing);
    // No share button on the slip (founder, 7 November 2026): a pick is
    // sent only from Send, where the slip runs in send mode and its primary
    // is the send (screens/share/slip_share.dart).
    if (widget._advanced) {
      // The full-screen Advanced page keeps the app palette (user
      // decision: only sheets wear the side colour).
      return PopScope(
        canPop: canLeave,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) _onLeave();
        },
        child: KeyboardDismissOnTap(child: ticket(fullscreen: true)),
      );
    }
    // In place (bet_slip_in_place.dart): the same ticket in the side's
    // colour, a card in the page's pane rather than a sheet: no top-only
    // corners, no keyboard inset, no screen-height cap (the pane bounds
    // it), its button drawn in it ([PolySlipInPlace]). The page cannot be
    // left while the slip places (the same PopScope, on the page's route).
    final inPlace = _inPlace;
    if (inPlace != null) {
      inPlace.canLeave = canLeave;
      inPlace.leave = _onLeave;
      return PopScope(
        canPop: canLeave,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) _onLeave();
        },
        child: PolySlipInPlace(
          theme: baseTheme,
          // Send mode has no look-only link (the trade row's rule).
          share: widget.sendPick == null ? inPlace.share : null,
          child: KeyboardDismissOnTap(
            child: tinted(
              AnimatedContainer(
                key: const ValueKey('bet-slip-in-place'),
                duration: tintDuration,
                curve: Curves.easeOut,
                clipBehavior: Clip.antiAlias,
                // The slip IS the side panel: its colour the panel's
                // surface from the window's top to its bottom, rounded
                // only where it meets the page (kute_side_panel.dart).
                decoration: kuteSidePanelDecoration(selectedColor),
                // Full height: the keypad takes the panel's spare
                // height, the button at its foot.
                child: Padding(
                  padding: kuteSidePanelInsets,
                  child: SlipFit(fill: true, child: ticket(fullscreen: false)),
                ),
              ),
            ),
          ),
        ),
      );
    }
    // Flipping side inside the sheet (Yes↔No, candidate Yes↔No) slides the
    // whole sheet to the other colour rather than cutting to it.
    return PopScope(
      canPop: canLeave,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _onLeave();
      },
      // Reopened on its order on a laptop (Sal's placing toast's tap: the
      // centred panel, kute_dialog.dart): the panel wears the slip's
      // colour to its foot, so the "OK" sits on the colour as it does in
      // the side panel, never on a band of the sheet's own (founder, 7
      // December 2026). A phone's sheet has no panel around it: unchanged.
      child: KuteDialogSurfaceMark(
        color: null,
        card: widget.standingEndedBefore != null,
        cardColor: selectedColor,
        child: KeyboardDismissOnTap(
        child: tinted(
          AnimatedContainer(
            duration: tintDuration,
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: selectedColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              border: Border(top: BorderSide(color: tintColors.border)),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              // Top inset only, so the action block below is the single
              // place deciding the gap under the button. SafeArea zeroes
              // the bottom padding it consumes for its descendants, so a
              // PlatformSafeArea here left that block reading zero on
              // Android and the real inset on iOS.
              child: SafeArea(
                bottom: false,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: (MediaQuery.of(context).size.height * 0.92 -
                            MediaQuery.of(context).viewInsets.bottom)
                        .clamp(0.0, double.infinity),
                  ),
                  child: SlipFit(child: ticket(fullscreen: false)),
                ),
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }

  /// What the slip sends in send mode, read at each build and at the tap
  /// (screens/share/slip_share.dart): this market, the side picked, the
  /// amount typed, and whether the slip's open gate refuses this person
  /// (then the market's card only). A candidate's own Yes / No page sends
  /// the candidate on its Yes; No on a candidate is not something a link
  /// can carry ([SlipSharePick.outcome] null).
  SlipSharePick _slipSharePick() {
    final outcomes = widget.outcomes;
    final index =
        outcomes.isEmpty ? 0 : _selectedIndex.clamp(0, outcomes.length - 1);
    final selected = outcomes.isEmpty ? null : outcomes[index];
    final candidatePage = widget.event?.isSyntheticBinary ?? false;
    String? outcome;
    int? outcomeIndex;
    String sideLabel;
    if (selected == null) {
      sideLabel = widget.marketQuestion;
    } else if (candidatePage) {
      // The candidate, by its name on the event (the link resolves it):
      // the page's own title, not the question the slip is titled by.
      final name = widget.event!.title;
      sideLabel = name;
      outcome = index == _positiveIndex ? name : null;
    } else if (_isCandidatePicker) {
      sideLabel = selected.name;
      outcome = _buyNo ? null : selected.name;
      outcomeIndex = _buyNo ? null : index;
    } else {
      sideLabel = _sideDisplayName(selected);
      outcome = selected.name;
      outcomeIndex = index;
    }
    final event = widget.event;
    final yesChance = event != null && event.isBinary
        ? event.yesPrice * 100
        : (_isBinary ? outcomes[_positiveIndex].price * 100 : null);
    return SlipSharePick(
      investing: false,
      slug: widget.marketSlug,
      title: widget.marketQuestion,
      outcome: outcome,
      outcomeIndex: outcomeIndex,
      side: 'buy',
      sideLabel: sideLabel,
      amountUsd: _emptyStake ? 0 : _amount,
      minUsd: _effectiveMinBetUsd,
      minLabel: formatDollars(_effectiveMinBetUsd),
      blocked: _capabilityBlockMessage != null,
      marketChance: yesChance,
      imageUrl: widget.marketImage,
      reachUsd: ref.read(giftSpendableProvider),
    );
  }

  /// A tap on the send: the open gate's checks are asked again first, its
  /// answer at open landing behind the first frame, and a refused market
  /// creates no link (screens/share/slip_share.dart). Only a refusal runs
  /// the gate itself, to show it; an answer that allows leaves the slip as
  /// it is.
  Future<void> _sendTapped(SendPickSession session) async {
    if (_sendAsking) return;
    setState(() => _sendAsking = true);
    var refused = false;
    try {
      await RuntimeCapabilitiesService.instance
          .ensureAllAllowed(_betCapabilities());
    } on ProviderAvailabilityException {
      refused = true;
    } on CapabilityUnavailableException {
      refused = true;
    }
    if (refused && mounted) await _resolveCapabilityGate();
    if (!mounted) return;
    setState(() => _sendAsking = false);
    if (_capabilityBlockMessage != null) return;
    await sendFromSlip(context, _slipSharePick(), session: session);
  }

  /// SEND MODE's one primary (screens/share/slip_share.dart): "Send $10 ·
  /// Yes", disabled with the step to take, or under the gate's reason where
  /// this market is refused for any reason but a region (a region's is
  /// "Check connection", [_buildPrimaryAction]). Never an order: nothing
  /// here places, funds or deposits.
  Widget _buildSendAction(Color selectedColor, SendPickSession session) {
    final pick = _slipSharePick();
    final cta = slipSendCta(context.l10n, pick);
    return PolySlipCta(
      key: const ValueKey('bet-slip-send'),
      color: selectedColor,
      // Dark on the white button, never the side colour (founder).
      neutral: true,
      isBusy: _sendAsking,
      busyLabel: cta.label,
      band: false,
      enabled: cta.enabled && !_sendAsking,
      onTap: () => unawaited(_sendTapped(session)),
      label: cta.label,
      disabledLabel: cta.disabledLabel,
    );
  }

  /// Compact slip amount: one big typed figure with the USDC equivalent,
  /// a small Max chip beside it ([onMax]; null hides it, [maxLocked]
  /// dims it, and the Advanced pill after it, with its dot when
  /// [advancedModified]), then one row under the figure: the market's
  /// minimum at the left until a stake is typed or while it is under it
  /// ([belowMinimum] paints it red), and [available] at the right (the
  /// figure Max writes: the largest stake the whole wallet funds, Dollars,
  /// both venues' cash and the Bitcoin that can be swapped). There is no
  /// TextField on this step, so the OS keyboard never opens over the
  /// ticket; the pinned [AmountKeypad] under the form is the only way in.
  /// [note] is one quiet line under them.
  Widget _buildAmountHero(String available,
      {VoidCallback? onMax,
      bool maxLocked = false,
      bool advancedModified = false,
      bool belowMinimum = false,
      String? note}) {
    return BigAmountDisplay(
      prefix: r'$',
      amountText: _amountController.text,
      // What Max writes, at the right of the minimum's row.
      trailingCaption: available,
      minimumOnOwnLine: true,
      // The minimum until a stake is typed, then just the figure; it
      // comes back, red, while the stake is under it.
      minimumLabel: _emptyStake || belowMinimum
          ? context.l10n
              .amountMinimumInline(formatDollars(_effectiveMinBetUsd))
          : null,
      minimumIsError: belowMinimum,
      noteLabel: note,
      trailing: SlipAmountPills(
        max: onMax == null
            ? null
            : AmountMaxChip(
                label: context.l10n.max,
                semanticLabel: context.l10n.amountUseMaximum,
                onTap: maxLocked ? null : onMax,
              ),
        advanced: SlipAdvancedButton(
          onTap: _openAdvanced,
          modified: advancedModified,
          enabled: !maxLocked,
        ),
      ),
    );
  }

  /// The compact slip's only amount input, pinned under the scrolling
  /// form so the figure above it never hides behind a keyboard. It edits
  /// the shared draft controller, so the advanced page keeps working on
  /// the same draft, with the same two-decimal rule the formatter
  /// enforced. [locked] is the Ledger lock the form already carries.
  Widget _buildAmountKeypad(bool locked) {
    _keypadLocked = locked;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: AmountKeypad(
        value: _amountController.text,
        maxDecimals: 2,
        enabled: !locked,
        onChanged: (v) => _amountController.text = v,
      ),
    );
  }

  /// The Max choice's figures as the last build worked them out, and what
  /// the open sheet follows (updated after the frame, never mid-build).
  MaxChoiceAmounts _maxChoiceLatest =
      const MaxChoiceAmounts(dollarsUsd: null, walletUsd: null);
  final ValueNotifier<MaxChoiceAmounts> _maxChoiceAmounts = ValueNotifier(
      const MaxChoiceAmounts(dollarsUsd: null, walletUsd: null));

  /// The spending Bitcoin's landing value for the choice (null: not known
  /// yet; zero: none, too small to swap, or a Ledger / send mode).
  double? _maxChoiceBitcoinUsd = 0;

  /// The venue's cash a Max of that figure spends all of (null: the
  /// figure is funded, not a spend-all), per row.
  double? _maxChoiceDollarsBudget;
  double? _maxChoiceWalletBudget;

  void _publishMaxChoice(MaxChoiceAmounts amounts) {
    if (_maxChoiceLatest == amounts) return;
    _maxChoiceLatest = amounts;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _maxChoiceAmounts.value = _maxChoiceLatest;
    });
  }

  /// The Max chip: with Bitcoin the stake could really swap, the choice
  /// between what the money already in dollars funds and the whole wallet
  /// (founder, 1 December 2026); otherwise the whole of [walletStake] at
  /// once, as always. Either way the figure goes in through [_fillAmount],
  /// Max's own path, and a "Dollars" pick is remembered so its bet swaps
  /// no Bitcoin ([_fundDollarsOnly]).
  Future<void> _onMaxTapped(double walletStake, double? walletBudget) async {
    // A second tap while the sheet is up does nothing.
    if (_maxSheetOpen) return;
    final latest = _maxChoiceLatest;
    final minimum = max(_kMinBetUsd, _effectiveMinBetUsd);
    if (!maxChoiceOffered(
        bitcoinUsd: _maxChoiceBitcoinUsd,
        dollarsUsd: latest.dollarsUsd,
        walletUsd: latest.walletUsd,
        minimumUsd: minimum)) {
      _fillAmount(walletStake, 100, budget: walletBudget);
      _draft.dollarsOnlyMaxUsd = null;
      return;
    }
    _maxSheetOpen = true;
    _maxChoiceAmounts.value = latest;
    try {
      await showMaxChoiceSheet(
        context,
        venue: 'predictions',
        amounts: _maxChoiceAmounts,
        money: formatDollars,
        minimumUsd: minimum,
        onChosen: (choice, usd) {
          if (!mounted) return;
          final dollars = choice == MaxChoice.dollars;
          _fillAmount(usd, 100,
              budget:
                  dollars ? _maxChoiceDollarsBudget : _maxChoiceWalletBudget,
              countsBitcoin: !dollars);
          _draft.dollarsOnlyMaxUsd = dollars ? _amount : null;
        },
      );
    } finally {
      _maxSheetOpen = false;
    }
  }

  /// The Max choice sheet is up.
  bool _maxSheetOpen = false;

  /// Writes [pct] percent of [cash] into the figure. The quick-percent
  /// row this replaced is gone from every ticket (owner decision); the
  /// Max chip beside the number stakes all of it.
  ///
  /// [countsBitcoin] false: the Max choice's "Dollars" row wrote it, so
  /// none of it is the spending Bitcoin's (the event's `bitcoin_usd`).
  void _fillAmount(double cash, int pct,
      {double? budget, bool countsBitcoin = true}) {
    final target = _filledAmountUsd(cash, pct);
    if (target <= 0) return;
    _spendAllBudgetUsd = pct >= 100 ? budget : null;
    _writeFilledAmount(target, pct >= 100 ? 'max' : 'quick_$pct',
        countsBitcoin: countsBitcoin);
  }

  /// The figure [_fillAmount] writes for [pct] percent of [cash]: what
  /// the "Available" line shows for Max, the very cent. A figure already
  /// in cents is written as it is (601.56 times 100 is a hair under 60156
  /// in a double, and must not lose its cent: the Max choice's row, this
  /// line and the field are one figure).
  static double _filledAmountUsd(double cash, int pct) =>
      (cash * pct + 1e-6).floorToDouble() / 100;

  /// The primary button while the stake is under the market's floor: it
  /// reads the minimum and a tap stakes exactly that ([_effectiveMinBetUsd]),
  /// up to the cent so the stake never lands a fraction under it, and
  /// places it in the same tap on the path a typed minimum takes. Where the
  /// balance cannot cover the minimum it is only written and the button
  /// turns into the deposit door for it.
  void _fillMinimum() {
    final target = _minimumStakeUsd(_effectiveMinBetUsd);
    if (target <= 0) return;
    _spendAllBudgetUsd = null;
    // The placement brings its own haptics.
    _writeFilledAmount(target, 'min', haptic: false);
    if (_isLedger) {
      // The Ledger button's own rule: placed when the device's balance
      // covers it, else the deposit door the button then is.
      if (_ledgerCovers(target)) _handleBuy();
      return;
    }
    _placeMinimumOnBuild = true;
  }

  /// Whether a Ledger's read balance covers a stake of [usd].
  bool _ledgerCovers(double usd) {
    final walletId = widget.ledgerWalletId;
    if (walletId == null) return false;
    final buyingPower = ref.read(ledgerPmBuyingPowerProvider(walletId));
    final verified = !buyingPower.isLoading && !buyingPower.hasError
        ? buyingPower.valueOrNull
        : null;
    if (verified == null) return false;
    return usd <= verified.spendable.toDouble() / 1e6 + 1e-9;
  }

  /// No stake typed yet (the slip opens empty): the primary button names
  /// the market's minimum, and a tap places exactly that ([_placeMinimum]).
  bool get _emptyStake => !(_amount > 0);

  /// The empty slip's primary button: writes the market's minimum into
  /// the figure and places it on the path a typed minimum takes (the
  /// same checks, deposit, approval and quote). With [place] false it
  /// only writes it: a Ledger whose balance cannot cover it opens the
  /// deposit instead.
  void _placeMinimum({bool place = true}) {
    final target = _minimumStakeUsd(_effectiveMinBetUsd);
    if (target <= 0) return;
    _spendAllBudgetUsd = null;
    _writeFilledAmount(target, 'min_direct', fromChip: false);
    if (place) _handleBuy();
  }

  /// [minUsd] up to the cent, so a stake of it never lands a fraction
  /// under the floor.
  static double _minimumStakeUsd(double minUsd) =>
      (minUsd * 100 - 1e-6).ceilToDouble() / 100;

  /// Whether a typed stake sits above zero but under the market's floor,
  /// where the primary button offers the minimum instead of the bet.
  bool get _belowMinimumStake =>
      _amount > 0 && _amount.isFinite && _amount < _effectiveMinBetUsd;

  /// [fromChip] false is the empty slip's button placing the minimum:
  /// no chip was tapped, so no chip haptic or event. [haptic] false keeps
  /// the event but leaves the haptic to the placement that follows.
  void _writeFilledAmount(double target, String method,
      {bool fromChip = true, bool haptic = true, bool countsBitcoin = true}) {
    _fillingAmount = true;
    _amountController.text = target == target.roundToDouble()
        ? target.toStringAsFixed(0)
        : target.toStringAsFixed(2);
    _fillingAmount = false;
    _draft.amountMethod = method;
    _updateState(() => _amount = target);
    if (!fromChip) return;
    if (haptic) HapticFeedback.selectionClick();
    TrackingService.track('bet_slip_available_tapped', params: {
      'chip': method == 'min' ? 'min' : 'max',
      // What the chip wrote, exact; on Max, what the spending Bitcoin
      // lands of it (since kute-wallet d0f76b8 Max counts it too; none
      // when it is too small to swap or the "Dollars" row wrote it).
      ...TrackingService.exactUsd('amount_usd', target),
      if (method != 'min' && countsBitcoin && _maxBitcoinUsd > 0)
        ...TrackingService.exactUsd('bitcoin_usd', _maxBitcoinUsd),
    });
  }

  /// What the accepted bet pays if it wins, by its own order (founder, 12
  /// November 2026, on 2.2.0 (110): the locked slip of a $4.83 bet said
  /// "Payout if you win $4.83"): the shares it bought ($1 each), else the
  /// shares its signed order buys at the approved price (it can only get
  /// more at a better one), from the standing order's record, else the
  /// queued bet's. [fallback]: none of them known yet.
  double _orderPayout(double fallback) {
    final order = _standingOrder();
    final filled = order?.filledSize ?? 0;
    if (filled > 0) return filled;
    if (order != null && order.size > 0) return order.size;
    final bet = _isLedger ? null : ref.read(pendingPolymarketBetProvider);
    if (bet != null && bet.tokenId == _selectedTokenId) {
      final bought = bet.filledShares ?? 0;
      if (bought > 0) return bought;
      final ordered = bet.orderedShares ?? 0;
      if (ordered > 0) return ordered;
    }
    return fallback;
  }

  /// The plain slip's payout figure: what the bet pays if it wins; zero
  /// until a stake is typed.
  Widget _buildPayoutFigure(double payout) {
    final typed = _amount > 0 && payout > 0;
    return SlipFigure(
      key: const ValueKey('bet-slip-payout-tile'),
      label: context.l10n.betReceiptPayout,
      value: typed ? formatDollars(payout) : slipZeroFigure(formatDollars(0)),
    );
  }

  /// The side the bet is on, in the words its button uses ("UP", "Yes",
  /// a team's name).
  String _sideDisplayName(PolymarketOutcome selected) {
    if (_isCandidatePicker) {
      final sides = _sideLabelFor(selected.name);
      return _buyNo ? sides.no : sides.yes;
    }
    if (_isThreeWay) return widget.outcomeLabels![_selectedIndex];
    if (widget.outcomes.length <= 2) {
      return _sideLabelAt(_selectedIndex) ?? selected.name;
    }
    return selected.name;
  }

  /// What Advanced is set to when it is not the default, for the chip
  /// under the amount (null: the default, no chip and no dot). A limit
  /// names its price; a market order with its own slippage names its
  /// maximum price (the ask plus the slippage, the cap the approval
  /// binds), or the slippage before a stake is typed.
  ///
  /// [fundedMax]: the price a bet Confirm will fund may be placed at once
  /// the money lands; named whenever it is wider than [maxPrice], at any
  /// slippage, so the price the approval covers is always on the slip.
  String? _advancedSummary(double maxPrice, {double? fundedMax}) {
    if (_isLimitMode) {
      return context.l10n.betSlipLimitAt(formatPolyCents(_limitPrice));
    }
    if (fundedMax != null &&
        fundedMax > maxPrice + 1e-9 &&
        _amount > 0 &&
        fundedMax < 1) {
      return context.l10n.betSlipMaxAt(polymarketCentsLabel(fundedMax));
    }
    final slippage = _draft.slippageChoice ?? kPolymarketDefaultSlippagePct;
    if (slippage == kPolymarketDefaultSlippagePct) return null;
    return _amount > 0 && maxPrice > 0 && maxPrice < 1
        ? context.l10n.betSlipMaxAt(polymarketCentsLabel(maxPrice))
        : context.l10n.slipMaxSlippageSummary(slippage.toStringAsFixed(0));
  }

  Widget _buildCandidateSideToggle(LivePriceState livePrices) {
    final sel = widget.outcomes[_selectedIndex];
    final yesP =
        (sel.tokenId != null ? livePrices.prices[sel.tokenId] : null) ??
            sel.price;
    final pair = formatPolyChancePair(yesP, fineEnds: true);
    final sides = _sideLabelFor(sel.name);
    return _YesNoSideToggle(
      candidate: sel.name,
      yesPrice: pair.first,
      noPrice: pair.second,
      yesLabel: sides.yes,
      noLabel: sides.no,
      showPrices: _showAdvanced,
      isNo: _buyNo,
      onChanged: (no) {
        if (_buyNo == no) return;
        _updateState(() => _buyNo = no);
        HapticFeedback.selectionClick();
        TrackingService.track('bet_slip_side_flipped', params: {
          'side': no ? 'no' : 'yes',
          'candidate': sel.name,
          'market': _truncMarket(widget.marketQuestion),
        });
      },
    );
  }

  /// The two controls people actually open Advanced for: the order type
  /// and whatever that choice needs (a resting limit price, or the
  /// slippage budget for a market buy). Same widgets, same guards, same
  /// events — they just live in the Orders section now.
  List<Widget> _buildOrderControls(
      AppColorsExtension c, double currentPrice, Color sideColor) {
    return [
      // The type tiles, what the chosen type does under them.
      _buildOrderTypeToggle(c, currentPrice, sideColor),
      if (_isLimitMode) ...[
        SizedBox(height: 14.h),
        _buildLimitPriceInput(c, currentPrice, sideColor),
      ] else ...[
        // Slippage is the one expert knob on a market order: closed by
        // default, opened by the few who know what they are looking for.
        SizedBox(height: 14.h),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _expertOpen = !_expertOpen);
          },
          child: Row(
            children: [
              Expanded(
                child: Text(context.l10n.slipExpertSettings,
                    style: TextStyle(
                        color: c.textSecondary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500)),
              ),
              Icon(
                  _expertOpen
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: c.textTertiary),
            ],
          ),
        ),
      ],
      if (!_isLimitMode &&
          (_expertOpen ||
              (_draft.slippageChoice ?? kPolymarketDefaultSlippagePct) !=
                  kPolymarketDefaultSlippagePct)) ...[
        SizedBox(height: 12.h),
        Text(context.l10n.maxSlippage,
            style: TextStyle(
                color: c.textSecondary,
                fontSize: 15.sp,
                fontWeight: FontWeight.w500)),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            for (final opt in _slippageOptions)
              ChoiceChip(
                label: Text('${opt.toStringAsFixed(0)}%'),
                showCheckmark: false,
                selected: _slippagePct == opt,
                backgroundColor: c.surfaceLight,
                selectedColor: context.ctaFill,
                side: BorderSide(color: c.border, width: 0.5),
                labelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: _slippagePct == opt
                        ? context.ctaOnColor
                        : c.textSecondary),
                onSelected: (_) {
                  final previous = _slippagePct;
                  _updateState(() => _slippagePct = opt);
                  HapticFeedback.selectionClick();
                  if (previous != opt) {
                    TrackingService.polymarketSlippageAdjusted(
                        oldSlippage: previous, newSlippage: opt);
                  }
                  TrackingService.track('bet_slip_slippage_changed',
                      params: {'slippage_pct': opt});
                  TrackingService.track('prediction_slippage_adjusted',
                      params: {
                        'slippage_pct': opt,
                        'slippage_pct_bucket': opt.toStringAsFixed(0),
                      });
                },
              ),
          ],
        ),
      ],
    ];
  }

  /// The money's journey for the bet on this slip, or null when no money
  /// moves for it: a funded bet's steps (from Bitcoin, Dollars, Investing
  /// or any mix) from the moment it was approved, through the placement,
  /// to the end; a stop keeps them, the failed step marked and one line
  /// saying where the money is. A fast market's money made ready before
  /// Confirm and still moving shows its step too. [line] says what pays
  /// for the bet. The plain slip shows it at the top, where its figures
  /// were; the Advanced page under its button.
  /// With [running], a stopped bet has none: the plain slip comes back
  /// as it was, the stop said in one notice over it.
  ({Widget steps, FundedOrderRecord? record})? _fundingJourney(
      bool busy,
      {bool running = false}) {
    if (_draft.openBlockRegion && _tradeBlock != null && !busy) return null;
    if (_isLedger) return null;
    final progress = _fundedProgress(ref.watch(fundedOrdersProvider));
    if (progress != null) {
      if (running && progress.failed) return null;
      return (
        steps: SlipFundingSteps(
          steps: _fundingSteps(progress.record),
          active: progress.active,
          slow: progress.record.slow,
          failed: progress.failed,
          graph: progress.record.steps,
          money: formatDollars,
          from: progress.record.fromBitcoin
              ? MoneyPlace.bitcoin
              : MoneyPlace.dollars,
          to: MoneyPlace.predictions,
          haptics: !_left,
          note: progress.failed
              ? fundedStopLine(context.l10n, progress.record, formatDollars)
              : null,
        ),
        record: progress.record,
      );
    }
    return null;
  }

  /// [busy] is the placement actually running, [failed] its one terminal
  /// error state. The panel that used to own both is gone: the button
  /// carries the wait, and becomes the retry when it ends badly.
  /// With [stepsUnder] (the Advanced page) the money's journey shows
  /// under the button.
  Widget _buildPrimaryAction(
      AppColorsExtension c, Color selectedColor, PolymarketOutcome selected,
      {required bool busy,
      required bool failed,
      required String busyLabel,
      bool stepsUnder = false}) {
    // Taken once, by this build: the minimum the under-the-floor button
    // wrote is placed only by the bet button below, never later.
    final placeFilledMinimum = _placeMinimumOnBuild;
    _placeMinimumOnBuild = false;
    // A region refusal: the one button asks again, never a dead one.
    if (_draft.openBlockRegion && _tradeBlock != null && !busy) {
      return PolySlipCta(
        key: const ValueKey('bet-slip-check-connection'),
        color: context.ctaFill,
        neutral: true,
        isBusy: _checkingConnection,
        busyLabel: context.l10n.checkConnection,
        bandExpected: const Duration(seconds: 2),
        enabled: !_checkingConnection,
        onTap: _checkConnection,
        label: context.l10n.checkConnection,
      );
    }
    // Send mode: the send is the one primary (never an order).
    final send = widget.sendPick;
    if (send != null) return _buildSendAction(selectedColor, send);
    if (_isLedger) return _buildLedgerPrimaryAction(c, selectedColor);
    // A bet whose money is being moved: one busy button while its steps
    // run ([_fundingJourney]), the try again once they stopped.
    final journey = stepsUnder ? _fundingJourney(busy) : null;
    final records = ref.watch(fundedOrdersProvider);
    final progress = _fundedProgress(records);
    if (progress != null) {
      final steps = _fundingSteps(progress.record);
      final running = !progress.failed && !progress.done;
      final Widget button;
      final ok = running ? _standingOkCta(selectedColor) : null;
      if (ok != null) {
        button = ok;
      } else if (running || progress.done) {
        final label = steps[progress.active.clamp(0, steps.length - 1)];
        button = PolySlipCta(
          color: selectedColor,
          // Dark on the white button (founder decision).
          neutral: true,
          isBusy: true,
          busyLabel: label,
          // The steps name the step: the button only spins (a screen
          // reader still hears the step).
          busyLabelInSteps: true,
          enabled: false,
          onTap: () {},
          label: label,
          band: false,
        );
      } else {
        button = _buildPrimaryActionInner(c, selectedColor, selected,
            busy: busy,
            failed: failed,
            busyLabel: busyLabel,
            band: false,
            placeFilledMinimum: placeFilledMinimum);
      }
      return RubberBandProgress(
        key: const ValueKey('bet-slip-funded-progress'),
        // Left: the pull is felt no more.
        haptic: !_left,
        progress: progress.progress,
        outcome: progress.done
            ? RubberBandOutcome.success
            : progress.failed
                ? RubberBandOutcome.failure
                : RubberBandOutcome.none,
        child: journey == null
            ? button
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [button, journey.steps],
              ),
      );
    }
    // Another prediction is still being placed: the button stays this
    // bet, and a tap opens the one placing (its locked slip) instead.
    if (_heldByOtherBet()) {
      final open = _openOtherBet();
      return PolySlipCta(
        key: const ValueKey('bet-slip-other-placing-cta'),
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: false,
        enabled: open != null,
        onTap: open ?? () {},
        label: _emptyStake
            ? _betCtaLabel(selected, 0, empty: true)
            : _betCtaLabel(selected, _amount),
      );
    }
    final action = (failed ? null : _standingOkCta(selectedColor)) ??
        _buildPrimaryActionInner(c, selectedColor, selected,
            busy: busy,
            failed: failed,
            busyLabel: busyLabel,
            placeFilledMinimum: placeFilledMinimum);
    if (journey == null) return action;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [action, journey.steps],
    );
  }

  Widget _buildPrimaryActionInner(
      AppColorsExtension c, Color selectedColor, PolymarketOutcome selected,
      {required bool busy,
      required bool failed,
      required String busyLabel,
      bool band = true,
      bool placeFilledMinimum = false}) {
    // The placement's band: pulled while it places, snapped back once it
    // placed, let go softly when it did not.
    final bandOutcome = _placedSuccess ? RubberBandOutcome.success : null;
    // After a stop the button is the same bet again, said so: "Try again
    // · Place $12.00 on UP". It draws on the money already moved (in
    // Predictions, or back in Investments, which Available counts), adding
    // only what is still missing.
    final fundedStopped = !_isLedger &&
        (_fundedProgress(ref.watch(fundedOrdersProvider))?.failed ?? false);
    String again(String label) =>
        fundedStopped ? '${context.l10n.walletsTryAgain} · $label' : label;
    final trading = ref.watch(polymarketTradingProvider);
    // Nothing to bet with, or not enough for this bet once the venue's
    // fees are counted: the button is the deposit door, never a dead
    // Predict label (user decision). The tap runs the same placement,
    // which opens the deposit and fires the bet once the funds land.
    final cash = trading.valueOrNull?.usdcBalance;
    final terms = ref
            .watch(polymarketFeeTermsProvider(selected.tokenId ?? ''))
            .valueOrNull ??
        PolymarketFeeTerms.worstCase;
    // The stake the button stands for: what is typed, or the market's
    // minimum the empty slip's button places. Measured on that, a slip
    // whose Investments cannot cover even the minimum reads "Add $X to
    // Investments" from the start, never a bet whose tap only opens the
    // deposit.
    final stake =
        _emptyStake ? _minimumStakeUsd(_effectiveMinBetUsd) : _amount;
    final noFunds = trading.hasValue &&
        !trading.hasError &&
        cash != null &&
        (cash < 0.01 ||
            _predictionsShortfall(cash, terms, stakeUsd: stake) > 0);
    if (failed) {
      final stop = betSlipStopAction(
          context.l10n, ref.watch(pendingPolymarketBetProvider));
      // A short round that ended with its bet not placed: nothing more
      // goes in on it. The line under the steps says where the money is;
      // the button opens the series' next round, the same side and
      // stake, for the person to confirm there.
      if (stop.nextRound) {
        return PolySlipCta(
          key: const ValueKey('bet-slip-retry-next-round'),
          band: band,
          color: selectedColor,
          // Dark on the white button, never the side colour (founder).
          neutral: true,
          isBusy: _buyInFlight || busy,
          busyLabel: context.l10n.loading,
          enabled: !_buyInFlight && !busy,
          onTap: _retryOnNextRound,
          label: '${context.l10n.walletsTryAgain} · '
              '${_betCtaLabel(selected, _amount)}',
        );
      }
      return PolySlipCta(
        key: const ValueKey('bet-slip-retry'),
        band: band,
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: _buyInFlight || busy,
        busyLabel: context.l10n.loading,
        enabled: !_buyInFlight && !busy,
        onTap: _isPlacing ? _retryPlacement : _retryFromStart,
        // Stopped because the price moved past the approved maximum: the
        // retry names the new maximum it will ask to approve; else it is
        // the same bet again, named ("Try again · Place $12.00 on UP").
        label: stop.label == context.l10n.retry
            ? '${context.l10n.walletsTryAgain} · '
                '${_betCtaLabel(selected, _amount)}'
            : stop.label,
      );
    }
    // Until the Predictions account is set up and its balance was read,
    // the button waits: a 0 that only means "not read yet" must never
    // turn it into the Deposit door, nor let a tap through.
    final balanceKnown =
        trading.hasValue && (trading.valueOrNull?.balanceKnown ?? false);
    if (!balanceKnown && !_isPlacing && !busy && !_buyInFlight) {
      return PolySlipCta(
        key: const ValueKey('bet-slip-loading-account'),
        color: context.ctaFill,
        neutral: true,
        isBusy: true,
        busyLabel: context.l10n.loadingAccount,
        enabled: false,
        onTap: () {},
        label: context.l10n.loadingAccount,
      );
    }
    // The book cannot fill the stake under the cap the order is sent
    // with: the bet as it stands, shut, the note over it saying what does
    // fill now ([_thinBook]), the way a short balance's door is shut.
    // Before the deposit door too: nothing is funded for a bet that
    // cannot fill.
    // A limit price off the market's tick or out of its range: the bet
    // as it stands, shut, the line under the price saying what to change.
    // Before the deposit door too: nothing is funded for it.
    if (_limitPriceIssue != null && !_isPlacing && !busy && !_buyInFlight) {
      return PolySlipCta(
        key: const ValueKey('bet-slip-limit-shut'),
        band: band,
        color: selectedColor,
        neutral: true,
        isBusy: false,
        enabled: false,
        onTap: () {},
        label: _emptyStake
            ? _betCtaLabel(selected, 0, empty: true)
            : _betCtaLabel(selected, _amount),
      );
    }
    if (_thinBook != null &&
        !_isPlacing &&
        !busy &&
        !_buyInFlight &&
        !_emptyStake &&
        !_belowMinimumStake) {
      return PolySlipCta(
        key: const ValueKey('bet-slip-thin-book'),
        band: band,
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: false,
        enabled: false,
        onTap: () {},
        label: again(_betCtaLabel(selected, _amount)),
      );
    }
    if (noFunds && !_isPlacing) {
      // A deposit into Predictions already on its way: say so, never offer
      // a second one while it lands.
      final shortfall = _predictionsShortfall(cash, terms, stakeUsd: stake);
      final funding = slipFunding(shortfallUsd: shortfall);
      // A closed trade gate keeps its own shut door and note; a deposit
      // already on its way still reads as incoming when new deposits are
      // withheld, only "Add more" goes.
      if (funding.isIncoming && _tradeBlock == null) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PolySlipCta(
              key: const ValueKey('bet-slip-deposit-incoming'),
              color: context.ctaFill,
              neutral: true,
              // Disabled, like the order slip's: the line under it says
              // what is happening.
              isBusy: false,
              enabled: false,
              onTap: () {},
              label: context.l10n
                  .slipDepositIncoming(formatDollars(funding.incomingUsd)),
            ),
            SlipIncomingDepositNote(
              onAddMore: funding.state == SlipFundingState.incomingShort &&
                      _depositBlock == null
                  ? () => _addMoreDeposit(shortfall, funding.incomingUsd)
                  : null,
            ),
          ],
        );
      }
      // One balance: the bet funds its shortfall from Dollars at the tap.
      // Only when Dollars cannot cover that move either is the button the
      // Dollars door, naming exactly what is missing.
      final required = _predictionsRequired(terms, stakeUsd: stake);
      final ready = _predictionsReady(cash);
      _refreshFundingPlan(required: required, ready: ready, stakeUsd: stake);
      final plan = _fundingPlanAmount == stake && _fundingPlan != null
          ? _fundingPlan!
          : planBetFunding(requiredUsd: required, readyUsd: ready);
      // Dollars plus Investing cash: the bet pulls what Dollars lack.
      // Dollars under the dollar a move on takes cannot join the
      // Investing cash ([slipDollarsReachUsd]): a stake that needs them
      // is short here, before Confirm, never approved and then refused
      // with the Investing leg gone (8 December 2026). What an order on
      // its way at Investing holds is not in this reach either
      // (order_cash_holds.dart).
      final dollarsOnly = ref.watch(orderDollarsProvider);
      final dollars = dollarsOnly + 1e-9 >= plan.fundUsd
          ? dollarsOnly
          : slipDollarsReachUsd(
              reachUsd: ref
                      .watch(venueCashReachExcludingProvider(
                          OneBalanceVenue.predictions))
                      .valueOrNull ??
                  dollarsOnly,
              dollarsUsd: dollarsOnly);
      var missing = slipDollarsShortfallUsd(
          topUpUsd: plan.fundUsd, dollarsUsd: dollars);
      // The button names exactly what the Bitcoin leg would add for the
      // stake (typed, or the minimum an empty slip places; the same
      // rounding, the route minimum): the tap converts that and nothing
      // more when the bitcoin covers it, else opens the Investments
      // Receive sheet. Whether it covers is decided at the tap on the
      // wallet's own figures, so a balance or price still loading here
      // never decides where the tap goes.
      final bitcoinAdd = BitcoinLegRules.addUsd(
          fundUsd: plan.fundUsd, investmentsUsd: dollars);
      _shownAddUsd = missing <= 0 || _isLedger
          ? null
          : bitcoinAdd > 0
              ? bitcoinAdd
              : missing;
      if (_shownAddUsd != null) {
        missing = _shownAddUsd!;
        _warmBitcoinLeg();
      }
      if (missing > 0) {
        // "Try again" only while the tap is the same bet again (the
        // Bitcoin covers what is missing); else the door is the plain
        // one, as on any slip that is short.
        final retry = !_isLedger &&
            slipStoppedDoorIsRetry(
                bitcoinAddUsd: bitcoinAdd,
                bitcoinUsd: ref.watch(orderBitcoinLandingUsdProvider));
        String doorLabel(String label) => retry ? again(label) : label;
        final door = _depositDoor(
          // Busy while the tap is worked out (the bitcoin read, the prefill)
          // and while it runs the bet; shut until the tap (and the Dollars
          // door it may open) is done.
          busy: _doorCalculating || (_bitcoinArmed && _buyInFlight),
          busyLabel: context.l10n.feeUiCalculating,
          enabled: !_buyInFlight && !_doorCalculating,
          onTap: _onAddDollarsTap,
          // Only the bet ("Place $12.00 on No"), never the top-up it
          // needs (owner decision): the tap draws on the whole wallet. An
          // empty slip (the tap places the minimum) says the minimum.
          label: doorLabel(_emptyStake
              ? _betCtaLabel(selected, stake, empty: true)
              : _betCtaLabel(selected, stake)),
        );
        if (!funding.failed) return door;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [const SlipDepositFailedNote(), door],
        );
      }
      // Dollars cover the move: the bet itself, funded at the tap.
    } else if (cash != null && trading.hasValue && !trading.hasError) {
      // Only a balance that was read and covers the bet ends the wait; a
      // refresh in flight keeps what the slip is following.
      slipFundingCovered();
      if (_fundingPlan != null) {
        _fundingPlan = null;
        _fundingPlanAmount = null;
      }
    }
    // A stake under the market's floor: the one button names the minimum
    // and a tap places exactly that, so the disabled bet never sits there
    // unexplained ([_fillMinimum]).
    if (_belowMinimumStake) {
      return PolySlipCta(
        band: band,
        bandOutcome: bandOutcome,
        color: selectedColor,
        // Dark on the white button, never the side colour (founder).
        neutral: true,
        isBusy: busy || _buyInFlight,
        busyLabel: busyLabel,
        enabled: !_isPlacing &&
            !_buyInFlight &&
            _advancedBlock == null &&
            _tradeBlock == null,
        onTap: _fillMinimum,
        label: context.l10n
            .amountMinimumInline(formatDollars(_effectiveMinBetUsd)),
      );
    }
    // Nothing typed yet: the button is the bet at the market's minimum,
    // and a tap places exactly that.
    final placeMinimum = _emptyStake;
    final enabled = (placeMinimum || _amount >= _effectiveMinBetUsd) &&
        !_isPlacing &&
        !_buyInFlight &&
        _advancedBlock == null &&
        _tradeBlock == null;
    // The build after the under-the-floor button wrote the minimum, with
    // the bet button standing for it: the same tap places it.
    if (placeFilledMinimum && enabled && !placeMinimum) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _handleBuy();
      });
    }
    return PolySlipCta(
      band: band,
      bandOutcome: bandOutcome,
      color: selectedColor,
      // Dark on the white button, never the side colour (founder).
      neutral: true,
      // A placement runs a few seconds: signing, the venue, its answer.
      bandExpected: const Duration(seconds: 3),
      isBusy: busy || _buyInFlight,
      busyLabel: busyLabel,
      enabled: enabled,
      onTap: placeMinimum ? _placeMinimum : _handleBuy,
      label: again(placeMinimum
          ? _betCtaLabel(selected, 0, empty: true)
          : _betCtaLabel(selected, _amount)),
    );
  }

  /// Whether this slip's bet would wait for another prediction still being
  /// placed: the very refusal [_handleBuy] (and the Bitcoin-funded bet)
  /// gives while a queued bet holds the one slot ([pendingBetBlocksNewBet])
  /// or a Predictions funding chain is live. Never this slip's own bet (its
  /// accept, its placing, its funded steps on this market, a reopened
  /// standing slip), never a Ledger or send slip, never over a shut trade,
  /// which says its own reason. Watched, so the slip frees itself the
  /// moment it is done.
  bool _heldByOtherBet() {
    if (_isLedger ||
        widget.sendPick != null ||
        _standingAccepted ||
        _isPlacing ||
        _buyInFlight ||
        _tradeBlock != null) {
      return false;
    }
    final runs = ref.watch(fundedOrdersProvider);
    if (_fundedProgress(runs) != null) return false;
    final queued = ref.watch(pendingPolymarketBetProvider
        .select((i) => pendingBetBlocksNewBet(i, runs)));
    return queued ||
        FundedOrdersNotifier.activeOf(runs, OneBalanceVenue.predictions) !=
            null;
  }

  /// The tap that opens the prediction being placed in this slip's place
  /// (its own locked slip); null while it has no record to open.
  VoidCallback? _openOtherBet() {
    final placing = StandingOrderSlips.placingOn(
        ref.watch(standingOrdersProvider), StandingOrderVenue.predictions);
    if (placing == null) return null;
    return () => StandingOrderSlips.openInstead(context, placing);
  }

  /// The bet button's words for a stake of [amountUsd] on [selected].
  /// [empty]: nothing typed yet, the bet's short name with no amount
  /// ("Place minimum on No").
  String _betCtaLabel(PolymarketOutcome selected, double amountUsd,
      {bool empty = false}) {
    if (empty) return context.l10n.betPlaceOnSide(_sideDisplayName(selected));
    final amountStr = formatDollars(amountUsd);
    // Limit orders read as "Place limit · 39¢ · $X" so the
    // CTA is unmistakably a resting order, not a market buy.
    if (_isLimitMode) {
      return context.l10n
          .betPlaceLimitCta(formatPolyCents(_limitPrice), amountStr);
    }
    if (_isCandidatePicker) {
      final sides = _sideLabelFor(selected.name);
      final sideLabel = _buyNo ? sides.no : sides.yes;
      return context.l10n.betPredictSide(sideLabel, amountStr);
    }
    if (_isThreeWay) {
      return context.l10n
          .betPredictSide(widget.outcomeLabels![_selectedIndex], amountStr);
    }
    if (widget.outcomes.length <= 2) {
      // Binary: the selected side's own label, the one its toggle
      // button shows (team names, UP/DOWN, Over/Under …), else
      // the raw outcome name. Read by index: it used to test
      // "is the outcome called No", so DOWN read "Place … on UP".
      final name = _sideLabelAt(_selectedIndex) ?? selected.name;
      return context.l10n.betPredictSide(name, amountStr);
    }
    return context.l10n.betPredictAmount(amountStr);
  }

  // ── Funding source ─────────────────────────────────────────────────────

  /// The "Move fee": what moving the shortfall from Dollars costs, from
  /// the slip's funding plan, for the fee summary to fold into its row.
  /// Null while the venue cash covers the stake (nothing moves), on a
  /// Ledger slip, or before the stake is typed; a null `usd` while the
  /// plan for this stake is still being read.
  ///
  /// A move from more than Dollars (Bitcoin, the Investing cash, every
  /// leg at once) is every leg's fee added, each leg its own line
  /// ([estimateOrderFundingFees]), never the Dollars route's share on the
  /// whole move.
  ({double? usd, List<MoneyFeeLeg> legs})? _moveFee(double? cash) {
    // Send mode moves nothing here: "Send now" names its own fee.
    if (widget.sendPick != null) return null;
    if (_isLedger || cash == null || _amount <= 0) return null;
    final terms = ref
            .watch(polymarketFeeTermsProvider(_selectedTokenId ?? ''))
            .valueOrNull ??
        PolymarketFeeTerms.worstCase;
    if (_predictionsShortfall(cash, terms) <= 0) return null;
    final plan = _fundingPlanAmount == _amount ? _fundingPlan : null;
    if (plan == null) return (usd: null, legs: const []);
    final fees = _fundingFees(plan);
    if (fees.isEmpty || fees.dollarsOnly) {
      return (usd: plan.feeUsd, legs: const []);
    }
    return (
      usd: fees.totalUsd,
      legs: [
        for (final leg in fees.legs)
          (
            label: fundingLegFeeLabel(context.l10n, leg.source),
            usd: leg.feeUsd
          ),
      ],
    );
  }

  /// Every leg the move of [plan] would take and its fee, on the figures
  /// the app holds now (Dollars, the spending bitcoin, the Investing
  /// cash). Reads nothing new.
  OrderFundingFees _fundingFees(OrderFundingPlan plan) =>
      estimateOrderFundingFees(
        fundUsd: plan.fundUsd,
        arrivingUsd: plan.arrivingUsd,
        dollarsUsd: _dollarsUsd(),
        venue: OneBalanceVenue.predictions,
        // No Bitcoin leg to price on a "Dollars" Max pick.
        bitcoinMaxUsd: _fundDollarsOnly
            ? 0
            : bitcoinMaxLandingUsd(cachedSpendingBitcoin(ref.read)),
        bitcoinSpread: _fundingBitcoinSpread ?? BitcoinLegRules.fallbackSpread,
        otherVenues: venueCashCandidatesNow(ref.read),
      );

  /// Source account detail in the advanced order summary.
  /// The account the bet spends from and what it holds, as a summary row.
  AdvancedSummaryRow _fundingSourceRow() {
    if (widget.ledgerWalletId case final walletId?) {
      final buyingPower = ref.watch(ledgerPmBuyingPowerProvider(walletId));
      final spendable = buyingPower.isLoading || buyingPower.hasError
          ? null
          : buyingPower.valueOrNull?.spendable;
      return AdvancedSummaryRow(
        context.l10n.predictions,
        spendable == null
            ? context.l10n.ledgerBalanceUnavailable
            : formatDollars(spendable.toDouble() / 1e6),
      );
    }
    final usdc = ref.watch(polymarketTradingProvider
        .select((s) => s.valueOrNull?.usdcBalance ?? 0));
    return AdvancedSummaryRow(
        context.l10n.betSlipFromPredictions, formatDollars(usdc));
  }

  // ── Placement progress ─────────────────────────────────────────────────

  /// "While the game is live, orders wait 1s…" while a market order (or a
  /// limit order the venue is holding) waits on the game's in-play delay.
  String? _liveDelayNote(PendingBetStage? stage, bool placing) {
    if (!placing || _isLedger) return null;
    if (stage != PendingBetStage.submitting &&
        stage != PendingBetStage.delayed) {
      return null;
    }
    // Only while the order is on its way to the book: never while its
    // money is still moving, nor once the venue has answered (founder,
    // 12 November 2026, on 2.2.0 (110): the line stayed up on a bet that
    // was stuck).
    final status = ref.read(pendingPolymarketBetProvider)?.status;
    if (status != null && status != PendingBetStatus.placing) return null;
    if (_isLimitMode && stage != PendingBetStage.delayed) return null;
    final delay =
        _liveDelays[widget.outcomes[_selectedIndex].conditionId ?? ''] ?? 0;
    return delay > 0 ? context.l10n.polyGameInPlayDelay('$delay') : null;
  }

  /// The order got fewer shares than it asked for: what it got, of what,
  /// at what price per share (the venue's, else the price asked).
  ({String bought, String total, String price})? _partialFill(
      PendingBetIntent? intent) {
    final bought = intent?.filledShares;
    final ordered = intent?.orderedShares;
    if (intent == null ||
        bought == null ||
        ordered == null ||
        bought <= 0 ||
        bought >= ordered - 0.01) {
      return null;
    }
    final cost = intent.filledCost;
    final price = cost != null
        ? cost / bought
        : (intent.isLimit ? intent.limitPrice : intent.expectedPrice);
    return (
      bought: bought.toStringAsFixed(2),
      total: ordered.toStringAsFixed(2),
      price: formatPolyCents(price),
    );
  }

  /// What the busy CTA says while the placement runs. The panel this
  /// replaced carried the same words over a progress bar; the bar is gone
  /// because the button is the progress now, but the steps of a swap leg
  /// are still worth naming, so they stay on the label.
  String _placingLabel(PendingBetStatus? status) {
    if (!_swapNeeded) {
      final l10n = context.l10n;
      // Before the order is sent: the account's one-time setup, when it
      // is what the button is waiting on.
      if (!_isPlacing &&
          !ref.read(polymarketTradingProvider.notifier).tradingReady) {
        return l10n.betSettingUpWallet;
      }
      return switch (ref.read(pendingPolymarketBetProvider)?.stage) {
        PendingBetStage.settingUp => l10n.betSettingUpWallet,
        PendingBetStage.approving => l10n.betApprovingSpend,
        PendingBetStage.confirming => l10n.betMatchedConfirming,
        PendingBetStage.reconciling => l10n.betConfirmingWithVenue,
        _ => l10n.betPlacingPrediction,
      };
    }
    // One balance: the funding leg is on its way, then the order. Phrased
    // around the bet, never as money moving into Investments (it is there).
    final moving = context.l10n.slipStepPreparingPrediction;
    switch (status) {
      case PendingBetStatus.placing:
      case PendingBetStatus.done:
      case PendingBetStatus.awaitingConfirmation:
        return context.l10n.betPlacingOrder;
      default:
        return moving;
    }
  }

  // ── Switch-to-spending wall ────────────────────────────────────────────

  Widget _buildSwitchToSpendingWall(AppColorsExtension c) {
    final settings = ref.watch(settingsProvider);
    // The "spending wallet" for predictions is the first hot wallet —
    // not hardware / watch-only / tracked / signer-only. There can be
    // at most one of these (`project_one_spending_wallet`).
    final spending = settings.wallets.where((w) =>
        !w.isHardware && !w.isWatchOnly && !w.isExternalAddress && !w.isSigner);
    final hasSpending = spending.isNotEmpty;
    final spendingId = hasSpending ? spending.first.id : null;

    return Scaffold(
      backgroundColor: context.isDark
          ? context.colors.gradientBottom
          : context.colors.background,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 4.h),
                child: Row(
                  children: [
                    if (!_isInPlace)
                      KuteCloseButton(
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 72.sp,
                        height: 72.sp,
                        decoration: BoxDecoration(
                          color: c.surfaceLight,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: c.borderSubtle, width: 0.5),
                        ),
                        child: Icon(
                          Icons.swap_horiz_rounded,
                          color: c.textSecondary,
                          size: 36.sp,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        hasSpending
                            ? context.l10n.betSwitchToSpendingWallet
                            : context.l10n.betAddSpendingWallet,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        hasSpending
                            ? context.l10n.betSigningOnlyCantPlaceOrders
                            : context.l10n.betNeedSpendingWallet,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 14.sp,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // THE BAR IS THE BUTTON (kute_bar_context.dart,
              // KuteBarContext.primary): Switch wallet / Create spending
              // wallet is the floating Sal bar's primary action (the bar
              // fires the light haptic and picks the label contrast per
              // mode); the wall keeps its foot clear of it.
              KuteBarContextScope(
                barContext: KuteBarContext.primary(
                  label: hasSpending
                      ? context.l10n.betSwitchWallet
                      : context.l10n.betCreateSpendingWallet,
                  onPrimary: () async {
                    if (hasSpending && spendingId != null) {
                      await ref
                          .read(settingsProvider.notifier)
                          .setActiveWallet(spendingId);
                      if (context.mounted && !_isInPlace) {
                        Navigator.of(context).pop();
                      }
                    } else {
                      if (context.mounted) {
                        TrackingService.track('add_wallet_cta_tapped',
                            params: {'source': 'prediction_slip'});
                        if (!_isInPlace) Navigator.of(context).pop();
                        context.pushNamed('addWallet');
                      }
                    }
                  },
                  category: SearchCategory.predictions,
                  source: 'slip_wallet_wall',
                  disabledLabel: null,
                ),
                child: SizedBox(height: kuteBarScrollClearance.h),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────

  Widget _buildHeader(AppColorsExtension c, Color accentColor) {
    // The shared ticket header (market thumb + question + close X). No
    // Sal here: the slip is the moment of decision.
    final send = widget.sendPick;
    return PolySlipHeader(
      marketQuestion: _shownQuestion,
      marketImage: widget.marketImage,
      // In the side panel the X closes the panel, the page back at rest.
      onClose: _inPlace?.close,
      // Send mode says it at the top (send_pick_session.dart).
      chip: send == null ? null : SendPickChip(session: send),
    );
  }

  // ── Binary toggle ──────────────────────────────────────────────────────

  Widget _buildBinaryToggle(AppColorsExtension c, LivePriceState livePrices) {
    // Structural positive/negative — works for Yes/No, Day/Night,
    // Even/Odd, On/Off, Up/Down and any other complementary pair the
    // market has. The positive side renders green, the negative red,
    // and the label comes from the outcome's own name so we honour the
    // market's actual wording.
    final positiveIdx = _positiveIndex;
    final negativeIdx = _negativeIndex;

    // YES + NO must sum to 1 by definition (complementary CTF tokens),
    // but the live-price websocket emits each side independently and a
    // brief drift between updates can make our display sum to 99¢ or
    // 101¢ (e.g. YES 45¢ + NO 56¢ — visually broken). To guarantee
    // sum-to-1, pick a single canonical YES probability and derive NO
    // from it. Source-of-truth priority:
    //   1. positive (YES) live price if it's a real probability
    //   2. negative (NO) live price → invert to YES
    //   3. positive's static .price (initial fetch from Gamma)
    //   4. negative's static .price → invert to YES
    final canonicalYes = _binaryYesPrice(livePrices);

    // The two sides written off the one price, at one precision, so the
    // toggle buttons always add up to 100.
    final pricePair = formatPolyChancePair(canonicalYes, fineEnds: true);
    String liveOdds(int idx) =>
        idx == positiveIdx ? pricePair.first : pricePair.second;

    String upperName(int idx) => widget.outcomes[idx].name.toUpperCase();

    // Semantic side labels (team names, OVER/UNDER, UP/DOWN …), each
    // matched to the outcome it names; otherwise the real outcome names.
    String labelFor(int idx) => _sideLabelAt(idx) ?? upperName(idx);
    // The disc names the outcome, never yes/no on a market that is not:
    // a check and a cross only on a literal Yes/No, arrows on Up/Down.
    IconData iconFor(int idx) => _sideGlyphIcon(labelFor(idx));

    return Row(
      children: [
        Expanded(
          child: _BinaryToggleButton(
            label: labelFor(positiveIdx),
            price: _showAdvanced ? liveOdds(positiveIdx) : null,
            color: _colorForOutcome(positiveIdx),
            icon: iconFor(positiveIdx),
            selected: _selectedIndex == positiveIdx,
            onTap: () {
              _updateState(() => _selectedIndex = positiveIdx);
              HapticFeedback.selectionClick();
              _trackOutcomeChip(upperName(positiveIdx).toLowerCase());
              TrackingService.track('bet_slip_outcome_toggled', params: {
                'side': upperName(positiveIdx).toLowerCase(),
                'market': _truncMarket(widget.marketQuestion),
              });
            },
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _BinaryToggleButton(
            label: labelFor(negativeIdx),
            price: _showAdvanced ? liveOdds(negativeIdx) : null,
            color: _colorForOutcome(negativeIdx),
            icon: iconFor(negativeIdx),
            selected: _selectedIndex == negativeIdx,
            onTap: () {
              _updateState(() => _selectedIndex = negativeIdx);
              HapticFeedback.selectionClick();
              _trackOutcomeChip(upperName(negativeIdx).toLowerCase());
              TrackingService.track('bet_slip_outcome_toggled', params: {
                'side': upperName(negativeIdx).toLowerCase(),
                'market': _truncMarket(widget.marketQuestion),
              });
            },
          ),
        ),
      ],
    );
  }

  /// The three sides of a three-way match as the binary toggle's buttons,
  /// one per winner market ("Leeds | Draw | Man Utd"), each in its line's
  /// colour. Without the side disc: three to a row leave the name no room
  /// beside it.
  Widget _buildThreeWayToggle(LivePriceState livePrices) {
    final labels = widget.outcomeLabels!;
    Widget side(int i) {
      final o = widget.outcomes[i];
      final price =
          (o.tokenId != null ? livePrices.prices[o.tokenId] : null) ?? o.price;
      return Expanded(
        child: _BinaryToggleButton(
          label: labels[i],
          price: _showAdvanced ? formatPolyChance(price) : null,
          color: _colorForOutcome(i),
          icon: null,
          selected: _selectedIndex == i,
          onTap: () {
            _updateState(() => _selectedIndex = i);
            HapticFeedback.selectionClick();
            final key = gameIsDrawName(o.name) ? 'draw' : o.name.toLowerCase();
            _trackOutcomeChip(key);
            TrackingService.track('bet_slip_outcome_toggled', params: {
              'side': key,
              'market': _truncMarket(widget.marketQuestion),
            });
          },
        ),
      );
    }

    return Row(
      children: [
        side(0),
        SizedBox(width: 8.w),
        side(1),
        SizedBox(width: 8.w),
        side(2),
      ],
    );
  }

  // ── Multi-outcome list (scrollable, no overflow) ───────────────────────

  /// Parse an outcome name into `(group, line)`:
  ///   "Jarrett Allen: Rebounds O/U 1.5" → ("Jarrett Allen", "Rebounds O/U 1.5")
  ///   "Knicks vs. Cavaliers: Team to Score First" → ("Knicks vs. Cavaliers",
  ///       "Team to Score First")
  ///   "RBLS" → (null, "RBLS")
  /// On `: `-split prefixes we treat the prefix as the group key, which Polymarket
  /// uses consistently for player-prop and team-prop multi-outcome events.

  /// Detect "Over/Under N" markers (e.g. "Rebounds O/U 1.5"). Returns
  /// the threshold string so the row can render "Over 1.5" / "Under 1.5".
  /// Recognises common variants: "O/U", "Over/Under", "OU".

  /// Compact header for the already-chosen outcome on multi-outcome
  /// markets — replaces the full scrollable candidate list inside the
  /// slip (the candidate is picked on the market screen now). Shows the
  /// thumb + name; the Yes/No %s are only rendered for non-candidate
  /// markets, since candidate-pickers expose a dedicated Yes/No selector
  /// under the amount and we don't want to duplicate them.
  Widget _buildSelectedOutcomeHeader(
      AppColorsExtension c, LivePriceState livePrices,
      {Color? accentText}) {
    final sel = widget.outcomes[_selectedIndex];
    final tokenId = sel.tokenId;
    final yes =
        (tokenId != null ? livePrices.prices[tokenId] : null) ?? sel.price;
    final sides = formatPolyChancePair(yes, fineEnds: true);
    // Inert identity card: it states which outcome is being bought and
    // nothing taps it, so it stays on the quietest step.
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: c.borderSubtle, width: 0.5),
      ),
      child: Row(
        children: [
          // Web: only a picture the backend routes draw; else none, and
          // no gap (PolyPictureLead).
          if (PolyPictureLead.shown(sel.imageUrl ?? widget.marketImage)) ...[
            _OutcomeLeadingThumb(
              imageUrl: sel.imageUrl ?? widget.marketImage,
              fallbackColor: _outcomeFallbackColor(_selectedIndex),
            ),
            SizedBox(width: 10.w),
          ],
          Expanded(
            child: Text(
              sel.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: c.textPrimary,
                height: 1.25,
              ),
            ),
          ),
          if (_showAdvanced && !_isCandidatePicker) ...[
            SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.betYesPrice(sides.first),
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: accentText ?? _kPolyGreen,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  context.l10n.betNoPrice(sides.second),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: c.textTertiary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// One outcome row. Branches on:
  ///   - O/U line on a hasYesNo sub-market → render Over / Under pills
  ///   - hasYesNo sub-market → render Yes / No pills (original behaviour)
  ///   - standalone categorical token → full-width selectable card

  // ── Info row ───────────────────────────────────────────────────────────
}

/// Leading widget for multi-outcome candidate-picker rows: 28sp
/// rounded-square per-candidate image (Gamma `groupItemImage` — flag,
/// team logo, candidate portrait). Falls back to a coloured square
/// (price-rank tier) so the row never renders blank when no image is
/// available or the network load fails.
class _OutcomeLeadingThumb extends StatelessWidget {
  final String? imageUrl;
  final Color fallbackColor;
  const _OutcomeLeadingThumb({
    required this.imageUrl,
    required this.fallbackColor,
  });

  @override
  Widget build(BuildContext context) {
    final size = 28.sp;
    final radius = BorderRadius.circular(8.r);
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fallbackColor,
        borderRadius: radius,
      ),
    );
    if (imageUrl == null || imageUrl!.isEmpty) return fallback;
    return PolyCrestImage(
      url: imageUrl!,
      size: size,
      radius: 8.r,
      fallback: fallback,
    );
  }
}

// `_AmountUnitToggle` was extracted to
// `lib/screens/polymarket/components/amount_unit_toggle.dart` so the
// sell sheet can reuse the exact same pill widget without duplicating
// the shape / animation / color set. Imported above as
// `AmountUnitToggle`.

// Binary YES/NO selector button — mirrors the `_UpDownButton` design
// language on the predictions surface: icon disc on the left, small
// label on top of the right column, big price stacked underneath. The
// unselected side renders as a muted outline so the user still sees
// the price for the other side at a glance.
/// An outcome name on a side button: the button's own face while it fits
/// on one line, then a step smaller and onto a second line ([maxLines]),
/// and only past the smallest step is it cut with an ellipsis. Long names
/// ("Francesco Maestrelli") read whole instead of "Francesco …".
class _FittedOutcomeLabel extends StatelessWidget {
  const _FittedOutcomeLabel({
    required this.label,
    required this.color,
    required this.fontSize,
    required this.maxLines,
  });

  final String label;
  final Color color;
  final double fontSize;
  final int maxLines;

  TextStyle _style(double size) => TextStyle(
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        height: 1.15,
      );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final scaler = MediaQuery.textScalerOf(context);
      final direction = Directionality.of(context);
      bool fits(double size, int lines, [String? text]) {
        final painter = TextPainter(
          text: TextSpan(text: text ?? label, style: _style(size)),
          maxLines: lines,
          textDirection: direction,
          textScaler: scaler,
        )..layout(maxWidth: constraints.maxWidth);
        final ok = !painter.didExceedMaxLines &&
            painter.width <= constraints.maxWidth + 0.5;
        painter.dispose();
        // Two lines only between words: a name cut mid-word
        // ("Sunderlan / d") reads worse than a smaller face.
        return ok &&
            (lines == 1 || label.split(' ').every((w) => fits(size, 1, w)));
      }

      // One line at the full face, then shrinking steps down to 75% of
      // it, each tried on one line before two.
      final minSize = fontSize * 0.75;
      var size = fontSize;
      var lines = 1;
      var found = false;
      for (var s = fontSize; s >= minSize - 0.01; s -= 1) {
        for (var l = 1; l <= maxLines; l++) {
          if (fits(s, l)) {
            size = s;
            lines = l;
            found = true;
            break;
          }
        }
        if (found) break;
      }
      if (!found) {
        size = minSize;
        lines = maxLines;
      }
      return Text(
        label,
        maxLines: lines,
        overflow: TextOverflow.ellipsis,
        style: _style(size),
      );
    });
  }
}

class _BinaryToggleButton extends StatelessWidget {
  const _BinaryToggleButton({
    required this.label,
    required this.price,
    required this.color,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String? price;
  final Color color;

  /// The side's disc glyph; null draws no disc (three sides to a row).
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    // Reduce-motion: the selection-state colour/shape tween is decorative,
    // so collapse it to an instant swap when the user has asked for it.
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    // Selected side: SOLID directional fill (tinted fills rejected —
    // user decision). Unselected side: neutral grey surface, hairline
    // border, no color tint anywhere. On a side-tinted sheet the fill IS
    // the background, so the selected side reads as a brighter pane of
    // the sheet's own ink instead.
    // On the tinted sheet the two sides have to separate without either
    // outranking the primary CTA (which owns full-strength ink). The
    // selected side takes a clear pane of that ink, the unselected side a
    // quiet one; borrowing the neutral surface tones flattened the pair
    // into one slab once the sheet itself went saturated.
    // Off the tint (Advanced) the selected side is a slab of its own
    // colour, lettered in the ink that reads on it: white on green and
    // red, dark on an outcome's soft line colour.
    final tint = SheetTint.maybeOf(context);
    final tintOn = tint?.on;
    final onSide = contrastingOnColor(color);
    final bg = selected
        ? (tint?.pane(0.32) ?? color)
        : (tint?.pane(0.10) ?? c.surfaceLight);
    final fg = selected
        ? (tintOn ?? onSide)
        : (tintOn?.withValues(alpha: 0.82) ?? c.textPrimary);
    final discBg = selected
        ? (tint?.pane(0.40) ?? onSide.withValues(alpha: 0.18))
        : (tint?.pane(0.18) ?? c.surface);
    final discIcon = selected
        ? (tintOn ?? onSide)
        : (tintOn?.withValues(alpha: 0.82) ?? c.textSecondary);
    // The outline is a step of the sheet's ink over its pane: in dark ink
    // as quiet against a light sheet as white's is on green.
    final borderColor = selected
        ? tint?.edge(0.62, over: 0.32)
        : (tint?.edge(0.24, over: 0.10) ?? c.border);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: AnimatedContainer(
          duration:
              reduceMotion ? Duration.zero : const Duration(milliseconds: 200),
          height: 60.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16.r),
            border: borderColor == null ? null : Border.all(color: borderColor),
            boxShadow: (selected && isLight && tintOn == null)
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.16),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 32.sp,
                  height: 32.sp,
                  decoration: BoxDecoration(
                    color: discBg,
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, color: discIcon, size: 18.sp),
                ),
                SizedBox(width: 10.w),
              ],
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FittedOutcomeLabel(
                      label: label,
                      color: fg,
                      fontSize: price == null ? 17.sp : 15.sp,
                      // With the odds under it the name keeps one line;
                      // alone it may take two before anything is cut.
                      maxLines: price == null ? 2 : 1,
                    ),
                    if (price != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        price!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: fg,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          height: 1.0,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Yes / No side-flip pill for candidate-picker events. Two
// segmented chips with the selected candidate's name baked in so the
// user knows what they're voting on ("Ghana YES" / "Ghana NO" rather
// than a bare YES/NO with no anchor).
class _YesNoSideToggle extends StatelessWidget {
  const _YesNoSideToggle({
    required this.candidate,
    required this.yesPrice,
    required this.noPrice,
    required this.isNo,
    required this.onChanged,
    this.yesLabel = 'YES',
    this.noLabel = 'NO',
    this.showPrices = false,
  });

  final String candidate;
  final String yesPrice;
  final String noPrice;
  final bool isNo;
  final ValueChanged<bool> onChanged;

  /// Side labels for the two buttons. Defaults to YES/NO but the
  /// bet-slip overrides these for semantic market shapes — OVER/UNDER,
  /// ODD/EVEN, and team-handicap rows ("FAL +1.5" / "LGC -1.5").
  final String yesLabel;
  final String noLabel;
  final bool showPrices;

  @override
  Widget build(BuildContext context) {
    // Candidate context above + two large icon-disc buttons in the
    // Up/Down style (matches the 5-min crypto banner CTAs and the
    // detail-screen Buy YES/NO). Was previously a single segmented
    // strip with `<question> · YES` baked into the pill — long
    // questions truncated both pills to the same prefix and lost the
    // YES/NO distinction.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: _IconDiscButton(
                label: yesLabel,
                subLabel: showPrices ? yesPrice : null,
                icon: _sideGlyphIcon(yesLabel),
                color: _kPolyGreen,
                selected: !isNo,
                onTap: () => onChanged(false),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: _IconDiscButton(
                label: noLabel,
                subLabel: showPrices ? noPrice : null,
                icon: _sideGlyphIcon(noLabel),
                color: _kPolyRed,
                selected: isNo,
                onTap: () => onChanged(true),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Up/Down-style button used by the bet-slip YES/NO side-flip toggle.
/// Saturated fill + white icon-disc on the selected side, muted
/// surface + tinted icon-disc on the unselected side. Icon disc on
/// the left, label centered on the right. Matches the design language
/// of `_UpDownButton` on the predictions screen and the detail-screen
/// Buy YES / Buy NO sticky CTAs.
class _IconDiscButton extends StatelessWidget {
  const _IconDiscButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
    this.subLabel,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  /// Optional small caption rendered below [label] (e.g. live cents
  /// price "50.00¢"). When non-null the layout stacks label + caption;
  /// when null the label centers vertically on its own.
  final String? subLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    // Reduce-motion: this is the same decorative selection tween as the
    // binary toggle — instant swap when reduce-motion is on.
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    // Same selection grammar as `_BinaryToggleButton`: solid fill when
    // selected, neutral grey (no color tint) when not — and the same
    // inversion when the sheet underneath is already the side colour.
    // On the tinted sheet the two sides have to separate without either
    // outranking the primary CTA (which owns full-strength ink). The
    // selected side takes a clear pane of that ink, the unselected side a
    // quiet one; borrowing the neutral surface tones flattened the pair
    // into one slab once the sheet itself went saturated.
    // Off the tint (Advanced) the selected side is a slab of its own
    // colour, lettered in the ink that reads on it: white on green and
    // red, dark on an outcome's soft line colour.
    final tint = SheetTint.maybeOf(context);
    final tintOn = tint?.on;
    final onSide = contrastingOnColor(color);
    final bg = selected
        ? (tint?.pane(0.32) ?? color)
        : (tint?.pane(0.10) ?? c.surfaceLight);
    final fg = selected
        ? (tintOn ?? onSide)
        : (tintOn?.withValues(alpha: 0.82) ?? c.textPrimary);
    final discBg = selected
        ? (tint?.pane(0.40) ?? onSide.withValues(alpha: 0.18))
        : (tint?.pane(0.18) ?? c.surface);
    final discIcon = selected
        ? (tintOn ?? onSide)
        : (tintOn?.withValues(alpha: 0.82) ?? c.textSecondary);
    // The outline is a step of the sheet's ink over its pane: in dark ink
    // as quiet against a light sheet as white's is on green.
    final borderColor = selected
        ? tint?.edge(0.62, over: 0.32)
        : (tint?.edge(0.24, over: 0.10) ?? c.border);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: AnimatedContainer(
          duration:
              reduceMotion ? Duration.zero : const Duration(milliseconds: 200),
          height: 60.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16.r),
            border: borderColor == null ? null : Border.all(color: borderColor),
            boxShadow: (selected && isLight && tintOn == null)
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.16),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 32.sp,
                height: 32.sp,
                decoration: BoxDecoration(
                  color: discBg,
                  borderRadius: BorderRadius.circular(9.r),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: discIcon, size: 18.sp),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                            subLabel != null ? fg.withValues(alpha: 0.85) : fg,
                        fontSize: subLabel != null ? 15.sp : 17.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                      ),
                    ),
                    if (subLabel != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        subLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: fg,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          height: 1.0,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Predict CTA. Polymarket's reference: a flat saturated fill with
// white text — no shadow chrome, no contrast helper picking black.
// We add a subtle colored glow on light mode so the CTA still pops
// against the white sheet.
/// Whether a successful placement from the slip ends on the shared
/// confirmation. Spot bets do (and the confirmation fires the success
/// haptic, so the controller skips its own); limit orders keep the short
/// in-sheet beat and the controller haptic.
bool betSlipEndsOnConfirmation({required bool isLimit}) => !isLimit;

/// The price the slip sizes a stake's fees at: a limit's own price (inside
/// the widest tick's range: a 0.1c market rests under 1c), else the shown
/// price plus the slippage, inside 1c-99c exactly as before limits.
double betSlipWorstFeePrice(
    {required double? limitPrice,
    required double shown,
    required double slippagePct}) {
  if (limitPrice != null && limitPrice > 0) {
    return limitPrice.clamp(0.0001, 0.9999).toDouble();
  }
  return (shown * (1 + slippagePct / 100)).clamp(0.01, 0.99).toDouble();
}

/// The receipt of a limit buy resting whole: what it is (a limit), its
/// price, its shares, how long it stands, and what it holds of the cash
/// while it rests (shares × price, what the venue reserves).
Map<String, String> betSlipRestingRows(AppLocalizations l10n,
        {required double price,
        required double shares,
        required String Function(double) money}) =>
    {
      l10n.betOrderTypeRow: l10n.betOrderTypeLimit,
      l10n.betLimitPrice: formatPolyCents(price),
      if (shares > 0) l10n.betShares: shares.toStringAsFixed(2),
      l10n.betOrderDuration: l10n.betUntilCanceled,
      if (shares > 0) l10n.betReservedRow: money(shares * price),
    };

/// Where a placed bet leaves the navigator: the slip's routes closed (the
/// Advanced page with them), and the market page too unless
/// [keepMarketPage] (a slip in place on a wide market page, whose page
/// stays and gets a fresh slip; a fast round). Never anything under the
/// market page.
void popBetSlipRoutes(NavigatorState nav, {required bool keepMarketPage}) {
  nav.popUntil((route) {
    final name = route.settings.name;
    return name != BetSlipSheet.routeName &&
        (keepMarketPage || name != MarketDetailSheet.routeName);
  });
}

/// Closes the bet slip (and the market detail sheet under it) and shows
/// the shared "Prediction placed" confirmation on [navigator].
///
/// [keepMarketSheet] closes only the slip, leaving the market sheet under
/// the confirmation, as the five-minute round sheet always stays: a 5 or
/// 15 minute round keeps its sheet so the next bet rides the fast-bet
/// window (`FastBetWindow`).
void showBetSlipPlacedConfirmation({
  required NavigatorState navigator,
  required String marketQuestion,
  String? marketSlug,
  String? marketImage,
  required String outcome,
  required double total,
  required double price,
  double? filledCost,
  double? filledShares,
  PolymarketFeeTerms? feeTerms,
  double? fundingFeeUsd,
  String? note,
  PolymarketPosition? position,
  bool keepMarketSheet = false,
}) {
  navigator.popUntil((route) {
    final name = route.settings.name;
    return name != 'polymarket-bet-slip' &&
        (keepMarketSheet || name != 'polymarket-market-detail-sheet');
  });
  final shares = price > 0 ? total / price : 0.0;
  final boughtShares = filledShares ?? shares;
  final cost = filledCost ?? total;
  pushBetPlacedOverlay(
    navigator: navigator,
    marketQuestion: marketQuestion,
    marketSlug: marketSlug,
    marketImage: marketImage,
    outcome: outcome,
    shares: filledShares ?? shares,
    total: filledCost ?? total,
    avgPrice: price,
    potentialPayout: filledShares ?? shares,
    estimated: filledShares == null || filledCost == null,
    feeUsd: betReceiptFeeUsd(
        terms: feeTerms,
        shares: boughtShares,
        costUsd: cost,
        fundingFeeUsd: fundingFeeUsd),
    note: note,
    position: position,
  );
}

/// The receipt's fee: the venue's fee curve and Kute's at what the order
/// got ([shares] for [costUsd]: the fill's average price), plus what
/// funding it cost ([fundingFeeUsd], every leg). An estimate (the venue
/// reports no fee with the fill), shown as "Estimated fee"; null without
/// the market's fee terms.
double? betReceiptFeeUsd({
  required PolymarketFeeTerms? terms,
  required double shares,
  required double costUsd,
  double? fundingFeeUsd,
}) {
  if (terms == null || shares <= 0 || costUsd <= 0) return null;
  final price = costUsd / shares;
  final venue = terms.totalFee(shares, price);
  final funding =
      fundingFeeUsd != null && fundingFeeUsd.isFinite && fundingFeeUsd > 0
          ? fundingFeeUsd
          : 0.0;
  final total = venue + funding;
  return total.isFinite && total > 0 ? total : null;
}

/// The prediction just filled, as the position its own page shows, from
/// what the slip and the fill know. The Data API catches up within a
/// minute; until then the page shows this snapshot and the live price.
PolymarketPosition? placedPositionFor({
  required PendingBetIntent? intent,
  required List<PolymarketOutcome> outcomes,
  required String? eventSlug,
}) {
  if (intent == null) return null;
  final tokenId = intent.tokenId;
  final outcome = outcomes
      .where((o) => o.tokenId == tokenId || o.noTokenId == tokenId)
      .firstOrNull;
  final conditionId = outcome?.conditionId;
  if (conditionId == null || conditionId.isEmpty) return null;
  final price = intent.expectedPrice;
  final shares =
      intent.filledShares ?? (price > 0 ? intent.amount / price : 0.0);
  final cost = intent.filledCost ?? intent.amount;
  final avgPrice = shares > 0 ? cost / shares : price;
  if (shares <= 0) return null;
  return PolymarketPosition(
    marketId: conditionId,
    marketQuestion: intent.marketQuestion,
    marketImage: intent.marketImage,
    outcome: intent.outcomeName,
    size: shares,
    avgPrice: avgPrice,
    currentPrice: avgPrice,
    pnl: 0,
    pnlPercent: 0,
    isResolved: false,
    createdAt: DateTime.now(),
    tokenId: tokenId,
    eventSlug: eventSlug,
    endDateStr: intent.marketEndAt?.toIso8601String(),
  );
}
