import 'dart:async';

import 'package:kute/services/runtime_capabilities_service.dart'
    show runtimeCapabilitiesProvider;
import 'package:kute/screens/shared/capability_unavailable_sheet.dart'
    show showCapabilityDecisionSheet;
import 'package:kute/providers/unified_search_provider.dart'
    show SearchCategory;
import 'package:kute/platform/kute_layout.dart' show KuteFormFactor;
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/screens/shared/kute_desk_market.dart'
    show KuteDeskMeasure, KuteDeskUnderPanel, kuteMarketFormFactor;
import 'package:kute/screens/shared/kute_detail_panes.dart';
import 'package:kute/screens/shared/kute_page_route.dart';
import 'package:kute/screens/shared/kute_share_actions.dart';
import 'package:kute/screens/share/brag/brag_data.dart'
    show bragPolyPosition, bragWonPosition, canBragWin;
import 'package:kute/screens/share/brag/brag_preview_sheet.dart'
    show showBragPreviewSheet;
import 'package:kute/screens/share/brag/position_share_card.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/fitted_title.dart';
import 'package:kute/screens/shared/kute_motion.dart' show KuteStillWhenCovered;
import 'package:kute/screens/polymarket/components/round_window_label.dart';
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/line_ladder.dart'
    show polyLadderBoard;
import 'package:kute/screens/polymarket/components/market_chart.dart'
    show MarketChart, MarketChartBought, MarketChartLine,
        formatPolyBoughtCents;
import 'package:kute/screens/polymarket/components/poly_chart_history.dart'
    show polyChartOpenedAt;
import 'package:kute/services/polymarket/thin_history.dart'
    show polyTokenIsThin;
import 'package:kute/services/polymarket/confirmed_sales.dart'
    show PolymarketConfirmedSale;
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/screens/polymarket/components/outcome_leading.dart'
    show kPolyOutcomeColors, polyChartedOutcomes;
import 'package:kute/screens/polymarket/components/position_chance_bar.dart';
import 'package:kute/screens/polymarket/components/position_journey.dart';
import 'package:kute/screens/polymarket/components/position_speedometer.dart';
import 'package:kute/screens/polymarket/components/game_chart_section.dart';
import 'package:kute/screens/polymarket/components/game_header.dart';
import 'package:kute/screens/polymarket/components/live_game.dart'
    show PolyLiveGame;
import 'package:kute/screens/polymarket/components/game_time.dart'
    show polyMinuteTickProvider;
import 'package:kute/providers/polymarket_game_lines_provider.dart';
import 'package:kute/providers/polymarket_sports_provider.dart'
    show sportsLiveProvider;
import 'package:kute/screens/shared/position_rows_card.dart';

import 'package:kute/screens/shared/kute_back_button.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/models/polymarket_model.dart';

import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/polymarket_cost_basis_provider.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/settings_provider.dart';

import 'package:kute/screens/shared/rolling_number_text.dart';
import 'package:kute/screens/polymarket/components/poly_crest_image.dart';
import 'package:kute/screens/polymarket/components/position_awaiting.dart';
import 'package:kute/screens/polymarket/components/position_claim.dart';
import 'package:kute/screens/polymarket/components/poly_livestream_host.dart';
import 'package:kute/screens/polymarket/components/price_format.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/polymarket/components/sell_sheet.dart';
import 'package:kute/screens/polymarket/components/open_orders_sheet.dart'
    show PolyMarketOrders;
import 'package:kute/services/polymarket/limit_order_rules.dart';
import 'package:kute/screens/polymarket/market_detail_sheet.dart'
    show
        MarketDetailSheet,
        polyChartIsShortRound,
        polyEventChart,
        polyIsGameSheet;
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/polymarket/components/poly_market_stats.dart'
    show polyRulesCard;
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/services/venue_analytics.dart';
import 'package:kute/screens/polymarket/components/fast_bet_scope.dart';
import 'package:kute/services/polymarket/fast_bet_window.dart';

const Color _kPolyGreen = AppColors.marketUp;
const Color _kPolyRed = AppColors.marketDown;

/// Whether a Predictions position's page in this window is the market
/// page's shape (see the file header): where that page is its desk, the
/// chart on the left and the column on the right. EXPANDED, and in a
/// browser a window wide enough for the desk ([kuteMarketFormFactor]),
/// so the two pages are the same shape in the same window.
bool polyPositionDeskIsInPlace(BuildContext context) =>
    kuteIsExpanded(context) &&
    kuteMarketFormFactor(context) == KuteFormFactor.expanded;

/// The dial's widest in the desk's right column: the what-if tool under
/// the position's figures, never the column's hero (on a phone it takes
/// the page's width, to its own 380 cap).
const double kPolyDeskDialWidth = 300;

// The open-position screen of a Predictions bet. It reads like the market
// sheet of the same market: a game shows its two teams with the score
// between them (PolyGameTeamsHeader); any other market shows the sheet's
// icon-and-title header. Under it, what is the user's: a line naming the
// held side ("You hold No": Yes / Up in the up colour, No / Down in the
// down colour, any other outcome in the primary text colour; at the top
// right while open, centred once settled); while the bet is open, the
// speedometer as the screen's hero (the held side's chance on a calm 180°
// dial, the price paid a dot on its track, a long needle with a grab knob riding the track, the track filled to the
// needle in the result's colour, the chance under the hub, drag to
// explore: position_speedometer.dart); over it what the position is worth
// at the left with its change since the buy under it ("$13.20", "+247%
// since 19¢"; while dragging, the what-if ones; founder, 11 November
// 2026), and the held side at the right (founder, 1 November 2026: no Share pill beside them
// any more, it crowded "You hold No"); right under its chance, when the
// market ends as one centred line ("Ends Dec 9, 00:00", "Ends today at
// 21:00", "Ends tomorrow at 09:00", a countdown under an hour, what an
// ended market waits for; founder, 6 November 2026: no pill; 10 November
// 2026: clearer, polyPositionEndsText), then, until the dial's first
// drag on this device, a quiet "Drag the needle to see what it'd be
// worth" (the needle leans once to show it moves); while the needle is dragged, "Set a sell at 72%" takes
// their place. Once settled, the chance bar (position_chance_bar.dart)
// with "Settled" under its chance. Then, actions first (founder, 6
// November 2026), what can be done to it while open as an option card
// (kute_action_cards.dart, as on the Investing screens; alone it takes the
// full width): "Protect it", a sell at your price. Then two
// tiles: the profit or loss, large, with what it is worth now under it
// ("Profits", "+$9.40", "Worth now $13.20"), and the payout if
// the held side wins with what was paid (once settled: what it paid out);
// while the needle is dragged, what it would be worth then beside what it
// is worth now. Then the cards to read more, two side by side (founder, 4
// November 2026: "like squares"): "View market" (the event's sheet),
// "Details" (outcome / shares / price paid / invested, on the shared
// bottom sheet, as on the Investing position) and the closing
// conditions; and the Sell (or, on a
// resolved losing side, Clear) action, as the floating bar's primary button
// (founder, 2 November 2026: "a floating pill like the others";
// kute_bar_context.dart): Sell in the red its pinned button had
// (KuteBarPrimaryStyle.destructive), Clear in the app's primary look,
// thinking while the redeem runs (PolyClaimBarAction), with the round Sal
// button at its right (founder, 4 November 2026: the share floats, no
// share card in the page; position_share_card.dart): "Brag about it" on
// an open position in profit, else Send to a friend. The body scrolls
// clear of the bar.
// A won position has no Sell: it is claimed automatically
// (claim_auto_fire.dart) and reads "Settled". In profit its bar is "Brag
// about it", opening the won card (founder, 4 November 2026: past wins
// brag too), the round Sal button beside it; otherwise the page's Sal
// pill, "Send to a friend".
//
// ON THE DESK THE PAGE IS THE MARKET PAGE'S SHAPE (founder, 7 December
// 2026, of a held "Warriors vs. Pelicans" on a 2000 px browser window,
// the dial in a narrow column in the middle of an empty page: "this
// screen is very mobile oriented. make it work well on desktop"; his
// standing rule: "Market and position pages share one shape", the chart
// on the left, a column of cards on the right). Where the market page is
// its desk ([polyPositionDeskIsInPlace]: EXPANDED, and in a browser a
// window wide enough for the desk), the left side is the market's own
// chart across the rest of the window, under the game's header when it
// is a game: the chart its market page draws ([polyEventChart], the one
// composition, the held outcome marked on its line by the dashed "Bought"
// line as that page marks it), or, when that chart has no line for what
// is held (the No side, a prop of a game, an outcome outside the ones
// charted), the held outcome's own line alone in the same chart. The
// right column is the position, top to bottom: what it is worth with its
// change and the held side, the two tiles, the dial as the what-if tool
// at a size that does not outweigh them ([kPolyDeskDialWidth]), "Protect
// it", the resting orders, the cards. Watching the stream, the player is
// where the chart was and the column stays whole. Sell is the bar's
// button under the column, its ticket and every sheet the side panel.
// A phone, MEDIUM and an EXPANDED browser window under the desk's width
// are as they were.
//
// SOLD, THE PAGE LEAVES (founder, 7 December 2026: "once sell is done,
// exit the screen also, nothing else to do there right"). A phone and
// MEDIUM close this page before the sell ticket opens ([_leaveForSell]),
// so they are back where the position was opened from once it is sold.
// On EXPANDED the page stays under the ticket's side panel, and used to
// stay on a position that no longer existed: now, when the ticket
// records a sale that closes the position (the trading state's confirmed
// sale for this token, [PolymarketConfirmedSale.closesPosition]), this
// page's route goes as the ticket closes, so the sold confirmation closes
// onto where the position was opened from. A sale that leaves shares held
// keeps the page.

class PositionDetailSheet extends ConsumerStatefulWidget {
  final PolymarketPosition position;
  final VoidCallback? onDeposit;

  const PositionDetailSheet({
    super.key,
    required this.position,
    this.onDeposit,
  });

  static const routeName = 'polymarket-position-detail-sheet';

  /// polymarket_viewed's source for a market opened from this screen's
  /// "View market" card.
  static const seeMarketSource = 'position_see_market';

  /// The "View market" card's key.
  static const seeMarketRowKey = ValueKey('poly-position-see-market');

  /// The "Details" card's key.
  static const detailsRowKey = ValueKey('poly-position-details');

  /// The "Closing conditions" card's key.
  static const closingConditionsKey =
      ValueKey('poly-position-closing-conditions');

  /// "Drag the needle to see what it'd be worth", under the result until
  /// the dial's first drag.
  static const dialHintKey = ValueKey('poly-position-dial-hint');

  /// The value tile's large figure, the profit or loss ("-$0.06"), and
  /// the line under it ("Worth now $4.26").
  static const pnlFigureKey = ValueKey('poly-position-value-pnl');
  static const worthCaptionKey = ValueKey('poly-position-value-worth');

  /// While the needle is dragged, the what-if tile's large figure (the
  /// profit or loss at the explored chance) and its "Worth then $17.00".
  static const thenPnlFigureKey = ValueKey('poly-position-worth-then-pnl');
  static const thenWorthCaptionKey = ValueKey('poly-position-worth-then-value');

  /// The payout tile's figure ("$4.98") and its "Paid $4.32".
  static const payoutFigureKey = ValueKey('poly-position-payout-figure');
  static const paidCaptionKey = ValueKey('poly-position-paid');

  static void show(
    BuildContext context, {
    required PolymarketPosition position,
    VoidCallback? onDeposit,
  }) {
    // One screen per position: a second tap while it is open does nothing.
    final key = '$routeName:${position.tokenId}';
    if (OpenOnce.isOpen(key)) return;
    TrackingService.screenView('prediction_position_detail');
    // Whether the dial's one-time drag hint shows on this open.
    TrackingService.predictionsPositionDetailViewed(
        dialHintShown: !PolyDialDragMemory.dragged);
    final navigator = Navigator.of(context, rootNavigator: true);
    OpenOnce.run(
        key,
        () => navigator.push(
              // The detail sheet's rise (kute_page_route.dart): the settle easing
              // with the 0.97 → 1 scale, down on the close easing.
              KuteSheetPageRoute(
                settings: const RouteSettings(name: routeName),
                barrierColor: Colors.black.withValues(alpha: 0.4),
                // EXPANDED: across the window, two panes (kute_detail_panes.dart).
                wide: KuteWideMode.full,
                // Still while the sell slip (or any sheet) covers it, so its tick
                // animations never share the frames of the slip being scrolled.
                builder: (_) => FastBetScope(
                  active: polyIsFastBetRound(position.eventSlug),
                  child: KuteStillWhenCovered(
                    child: PositionDetailSheet(
                      position: position,
                      onDeposit: onDeposit,
                    ),
                  ),
                ),
              ),
            ));
  }

  @override
  ConsumerState<PositionDetailSheet> createState() =>
      _PositionDetailSheetState();
}

class _PositionDetailSheetState extends ConsumerState<PositionDetailSheet>
    with PolyLivestreamHost<PositionDetailSheet> {
  /// The position's event once read by slug: its broadcast, when it has
  /// one, is watched here as on the market sheet ([PolyLivestreamHost]).
  PolymarketEvent? _event;
  @override
  PolymarketEvent? get streamEvent => _event;
  @override
  String get streamEntrySource => 'unknown';
  @override
  String get streamSurface => 'position';

  /// The match of the position's event, worked out once per event (the
  /// detection compiles a handful of regexes).
  PolymarketEvent? _teamsMemoEvent;
  List<PolymarketTeam>? _teamsMemoFetched;
  PolySportsTeams? _teamsMemo;

  /// The live score feed was joined for this position's game.
  bool _joinedScores = false;

  /// The hypothetical chance under the finger while the speedometer is
  /// dragged; null otherwise.
  final ValueNotifier<double?> _whatIf = ValueNotifier(null);

  /// Where the last drag ended, for "Set a sell at 72%", for
  /// [_sellOfferFor] after the release; null otherwise.
  final ValueNotifier<double?> _sellAt = ValueNotifier(null);
  Timer? _sellAtTimer;

  /// How long "Set a sell at 72%" stays after the release.
  static const Duration _sellOfferFor = Duration(seconds: 3);

  /// The what-if not logged yet: logged once it is over (the offer ran
  /// out, the sell was tapped, another drag began, the screen closed).
  Map<String, Object>? _pendingWhatIf;

  /// The dial has never been dragged on this device: the drag hint (the
  /// needle's lean, the line under the result) shows. [_dialHintRoom]: it
  /// showed when the screen opened, so its line keeps its room until the
  /// screen closes (it fades on the first drag; nothing moves under it).
  late bool _dialHint = !PolyDialDragMemory.dragged;
  late final bool _dialHintRoom = _dialHint;

  /// This page's route, for [_onSales] (read where reading it is allowed).
  ModalRoute<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
  }

  /// The position was sold whole while this page was up: it left once.
  bool _soldAway = false;

  /// SOLD, THE PAGE LEAVES (see the file header): the sell ticket has
  /// recorded a sale of this page's token that closes the position (one
  /// that was not on record [before]), so the page goes and the person is
  /// back where the position was opened from. A sale that leaves shares
  /// held changes nothing here. Only a page that was pushed
  /// ([PositionDetailSheet.show]) is taken away.
  void _onSales(List<PolymarketConfirmedSale> before,
      List<PolymarketConfirmedSale> now) {
    final token = widget.position.tokenId;
    if (_soldAway || !mounted || token == null || token.isEmpty) return;
    final closed = now.any(
        (s) => s.tokenId == token && s.closesPosition && !before.contains(s));
    if (!closed) return;
    final route = _route;
    if (route == null || !route.isActive || route.settings is Page) return;
    _soldAway = true;
    _leaveOnceTicketCloses(route);
  }

  /// How many frames [_leaveOnceTicketCloses] waits for the ticket at
  /// most (its snap is under half a second).
  static const int _kSoldLeaveFrames = 240;

  /// The page goes when the sell ticket over it has closed, not under it:
  /// the ticket finishes first (its band snaps, sell_sheet.dart) and
  /// nothing changes beside it meanwhile. Then the page closes as it
  /// always closes, or is taken from under the sold confirmation when
  /// that is already up.
  void _leaveOnceTicketCloses(ModalRoute<dynamic> route, [int frame = 0]) {
    final navigator = route.navigator;
    if (navigator == null || !route.isActive) return;
    // The route on top, read without popping anything.
    String? top;
    navigator.popUntil((r) {
      top = r.settings.name;
      return true;
    });
    if (top == SellSheet.routeName && frame < _kSoldLeaveFrames) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => _leaveOnceTicketCloses(route, frame + 1));
      WidgetsBinding.instance.scheduleFrame();
      return;
    }
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  @override
  void dispose() {
    _logWhatIf(sellTapped: false);
    _sellAtTimer?.cancel();
    _whatIf.dispose();
    _sellAt.dispose();
    super.dispose();
  }

  static double _pct(double v) => (v * 1000).round() / 10;

  /// The drag under way is the first on this device (the hint led it).
  bool _firstDrag = false;

  void _onExploreStart() {
    _firstDrag = _dialHint;
    if (_dialHint) {
      PolyDialDragMemory.noteDragged();
      setState(() => _dialHint = false);
    }
    _logWhatIf(sellTapped: false);
    _sellAtTimer?.cancel();
    _sellAt.value = null;
  }

  void _onExploreEnd(double whatIf,
      {required double live,
      double? entry,
      required Map<String, Object> kind}) {
    _whatIf.value = null;
    _sellAt.value = whatIf;
    _pendingWhatIf = {
      'venue': 'polymarket',
      ...kind,
      'wallet_kind': 'hot',
      'whatif_pct': _pct(whatIf),
      'live_pct': _pct(live),
      if (entry != null) 'entry_pct': _pct(entry),
      'direction': whatIf >= live ? 'up' : 'down',
      // The first drag on this device: the one the hint asked for.
      'first_drag': _firstDrag,
    };
    _sellAtTimer?.cancel();
    _sellAtTimer = Timer(_sellOfferFor, () {
      _logWhatIf(sellTapped: false);
      if (mounted) _sellAt.value = null;
    });
  }

  /// One prediction_position_whatif_used per drag, once it is over.
  void _logWhatIf({required bool sellTapped}) {
    final params = _pendingWhatIf;
    if (params == null) return;
    _pendingWhatIf = null;
    TrackingService.track('prediction_position_whatif_used',
        params: {...params, 'sell_tapped': sellTapped});
  }

  PolySportsTeams? _sportsTeams(
      PolymarketEvent event, List<PolymarketTeam> fetched) {
    if (!identical(_teamsMemoEvent, event) ||
        !identical(_teamsMemoFetched, fetched)) {
      _teamsMemoEvent = event;
      _teamsMemoFetched = fetched;
      _teamsMemo = polySportsTeams(event, fetched);
    }
    return _teamsMemo;
  }

  /// The held outcome's own line colour, as the market sheet draws it: a
  /// game's team (or a three-way market's draw), else one outcome of a
  /// many-outcome market. Null for a Yes / No or Up / Down market's side
  /// (the bar's green and red split) and for a line the market sheet's
  /// chart does not draw.
  Color? _heldLineColor(WidgetRef ref, PolymarketEvent event,
      PolySportsTeams? sportsTeams, String tokenId) {
    final isGame = !event.isSyntheticBinary &&
        (event.gameId != null || event.metadataGameId != null);
    final moneyline = isGame && polyWdlOutcomes(event, sportsTeams) == null
        ? polyGameLinesFor(ref, event).winner
        : null;
    final team = gameLineColor(event, sportsTeams, moneyline, tokenId);
    if (team != null) return team;
    if (event.isBinary) return null;
    final charted = polyChartedOutcomes(event.outcomes, kPolyOutcomeColors)
        .where((o) => o.outcome.tokenId == tokenId)
        .map((o) => o.color)
        .firstOrNull;
    // An Up or Down side is already the split's green or red.
    return charted == AppColors.marketUp || charted == AppColors.marketDown
        ? null
        : charted;
  }

  /// A limit sell the policy withholds says so here and goes no further
  /// (founder, 8 November 2026: "just show unavailable, don't open the
  /// sheet"): only the Unavailable sheet, over this page. A market sell
  /// answers to `polymarket.close` and stays open from the bar.
  bool _limitSellBlocked() {
    final decision =
        ref.read(runtimeCapabilitiesProvider).decision('trading.advanced');
    // "Coming soon" is withheld too, as the slips' Advanced pill reads it
    // (advancedTradingOffered).
    if (decision.allowed && !decision.comingSoon) return false;
    unawaited(showCapabilityDecisionSheet(context, decision,
        capability: 'trading.advanced', surface: 'position_limit_sell'));
    return true;
  }

  /// "Set a sell at 72%": the limit sell of "Protect it", started at the
  /// explored chance.
  void _sellAtWhatIf(PolymarketPosition pos, double at) {
    _sellAtTimer?.cancel();
    if (_limitSellBlocked()) return;
    _logWhatIf(sellTapped: true);
    _leaveForSell();
    SellSheet.show(context,
        position: pos,
        source: 'position_whatif',
        startWithLimit: true,
        limitPrice: polyWhatIfSellPrice(at));
  }

  /// Before the sell ticket opens: on a phone and MEDIUM this screen
  /// closes and the ticket opens over what was under it, as always. On a
  /// laptop (EXPANDED) the page stays and the ticket opens as the side
  /// panel at the window's right edge over its right pane, the dial
  /// keeping the rest (founder, 25 November 2026: "these ones also be
  /// side bars"; kute_wide_frames.dart, KuteSideFlow).
  void _leaveForSell() {
    if (kuteIsExpanded(context)) {
      KuteSideFlow.arm();
      return;
    }
    context.pop();
  }

  /// A sheet this page opens (Details, Closing conditions): on a laptop
  /// the side panel too, as the sell ticket ([_leaveForSell]).
  void _sidePanelOnLaptop() {
    if (kuteIsExpanded(context)) KuteSideFlow.arm();
  }

  /// "View market": the event's sheet. When that sheet is already under
  /// this one (the position was opened from it), back to it rather than a
  /// second copy on top; otherwise this screen closes and the sheet opens,
  /// as Sell and Protect it hand over to theirs.
  void _seeMarket(PolymarketEvent event) {
    final navigator = Navigator.of(context, rootNavigator: true);
    final under = MarketDetailSheet.openRouteFor(event.slug);
    if (under != null) {
      MarketDetailSheet.trackViewed(event,
          source: PositionDetailSheet.seeMarketSource);
      navigator.popUntil((route) => route == under);
      return;
    }
    navigator.pop();
    MarketDetailSheet.show(navigator.context,
        event: event,
        onDeposit: widget.onDeposit,
        source: PositionDetailSheet.seeMarketSource);
  }

  /// "Details": the shared bottom sheet with what the position is made of
  /// ([rows]), the screen keeping only what is at risk. Once: a second tap
  /// while it opens or is open does nothing.
  void _showDetails(PolymarketPosition pos, List<PositionRow> rows) {
    _sidePanelOnLaptop();
    unawaited(OpenOnce.run(
        'poly-position-details:${pos.tokenId ?? pos.marketId}',
        () => showAppBottomSheet<void>(
              context: context,
              builder: (_) => _PositionDetailsSheet(rows: rows),
            )));
  }

  /// "Closing conditions": the market's [description] on the shared
  /// bottom sheet, laid out as the "Rules and resolution" sheet. Once, as
  /// Details.
  void _showClosingConditions(String description) {
    final pos = widget.position;
    _sidePanelOnLaptop();
    unawaited(OpenOnce.run(
        'poly-position-closing:${pos.tokenId ?? pos.marketId}',
        () => showAppBottomSheet<void>(
              context: context,
              builder: (_) => _ClosingConditionsSheet(description: description),
            )));
  }

  @override
  Widget build(BuildContext context) {
    final position = widget.position;
    final c = context.colors;
    // Follow authoritative holdings while this page remains open. A quote
    // near $1 or an elapsed end time does not establish claimability.
    final holdings = [
      ...ref.watch(polymarketClaimablePositionsProvider),
      ...ref.watch(polymarketActivePositionsProvider),
    ];
    final pos = holdings
            .where((p) =>
                p.marketId == position.marketId &&
                p.tokenId == position.tokenId &&
                p.outcome == position.outcome)
            .firstOrNull ??
        position;
    // SOLD, THE PAGE LEAVES ([_onSales]). The account exists once the
    // holdings above have been read; a test that overrides them without
    // it has no sale to hear of.
    if (ref.exists(polymarketTradingProvider)) {
      // Null until the account has been read: a sale already on record
      // when it first is read is not one made from this page.
      ref.listen<List<PolymarketConfirmedSale>?>(
          polymarketTradingProvider
              .select((s) => s.valueOrNull?.confirmedSales), (before, now) {
        if (before != null && now != null) _onSales(before, now);
      });
    }
    // The page's own token is kept on the live feed while it is open, so
    // the value and the chart tick with the book rather than waiting on
    // the positions list to have subscribed it. addTokens is idempotent.
    final liveToken = pos.tokenId;
    if (liveToken != null && liveToken.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        ref.read(livePriceProvider.notifier).addTokens([liveToken]);
      });
    }
    // Only rebuild when this position's token price changes.
    final livePrice = ref.watch(livePriceProvider
        .select((s) => pos.tokenId != null ? s.prices[pos.tokenId] : null));
    final currentPrice =
        pos.isResolved ? pos.currentPrice : livePrice ?? pos.currentPrice;
    final currentValue = currentPrice * pos.size;
    // What the user actually paid: the trade-history basis first, then
    // the locally recorded USDC, then the API's avgPrice × size, never
    // above the share count. Shared with the market sheet's chart so the
    // "Bought" line sits at the same price on both screens.
    final costBasis = polymarketPositionCostBasis(ref, pos);
    // PnL is `currentValue - costBasis` so it lines up with what the
    // user actually paid, not the rounded basis from the API.
    final pnl = currentValue - costBasis;
    final pnlPercent = costBasis > 0 ? (pnl / costBasis) * 100 : 0.0;

    final pnlPositive = pnl >= 0;
    final pnlColor = pnlPositive ? _kPolyGreen : _kPolyRed;
    // Balances hidden (the home headline's privacy cycle): the value and
    // the profit or loss are masked here as on the Portfolio rows.
    final balanceVisible =
        ref.watch(settingsProvider.select((s) => s.balanceVisible));
    String shown(String figure) =>
        balanceVisible ? figure : PolyPositionResultLine.hiddenFigure;
    // Settled: whether the held side won (the bar's own reading).
    final won = pos.won ?? currentPrice >= 0.5;
    // A resolved win in profit brags about it (founder, 4 November 2026);
    // a loss never does.
    final wonBrag = canBragWin(
        resolved: pos.isResolved,
        won: pos.won,
        costUsd: costBasis,
        payoutUsd: pos.size);
    final investedText = formatDollars(costBasis);

    final eventDetails = pos.eventSlug != null && pos.eventSlug!.isNotEmpty
        ? ref.watch(polymarketEventDetailsProvider(pos.eventSlug!))
        : null;

    // Header icon, crest-first. Sports positions carry the generic league
    // ball as `marketImage` (Gamma ships it as every sub-market's icon); the
    // real crests live in the event's `teams`, already fetched above for the
    // description. Match the held outcome first ("Portugal" — moneyline),
    // then the question text ("Will Portugal win…?" — Yes/No sub-market
    // bets where outcome is just "Yes"). Pops in when details load.
    final event = eventDetails?.valueOrNull;
    _event = event;
    // Market / Livestream, as on the market sheet: the player is built only
    // once Livestream is picked, and while another route covers this one
    // the stream plays on in the mini player.
    final watching = watchingStream;
    syncStreamHandoff(context);
    final hasToken = pos.tokenId != null && pos.tokenId!.isNotEmpty;
    // EXPANDED: the page across the window, two panes
    // (kute_detail_panes.dart). Elsewhere as it was.
    final wide = kuteIsExpanded(context);
    // THE DESK: the market page's shape, its chart on the left and the
    // position a column on the right (see the file header).
    final chartInPlace =
        wide && hasToken && polyPositionDeskIsInPlace(context);
    // What the position is worth and where its chance stands (the dial,
    // or the bar once settled) is on the page: always on the desk, where
    // it is the right column's; elsewhere not while the stream plays in
    // its place.
    final showFigure = hasToken && (chartInPlace || !watching);
    // Open (a live price, not settled: not won, lost, claimable or
    // claimed): the gauge, with the chance in its middle. A market past
    // its end and waiting for the result still trades, so it counts. A
    // settled position keeps the bar.
    final showGauge = showFigure && !pos.isResolved;
    // The event's teams (read by slug when the event came without them)
    // and, when it is a match, its two sides as the market sheet names
    // them.
    final fetchedTeams =
        event == null ? const <PolymarketTeam>[] : polyFetchedTeams(ref, event);
    final headerTeams = event == null
        ? const <PolymarketTeam>[]
        : (event.teams.isNotEmpty ? event.teams : fetchedTeams);
    final sportsTeams =
        event == null ? null : _sportsTeams(event, fetchedTeams);
    // When the market ends ("Ends Dec 9, 00:00", "Ends today at 21:00", a
    // countdown under an hour, what an ended market waits for, "Settled"
    // (polyPositionEndsText)): a line right under
    // the chance, dial or bar (founder, 6 November 2026); with neither on
    // screen (the stream playing), over the options.
    final hasExpiry = pos.isResolved || pos.endDateStr?.isNotEmpty == true;
    final expiryUnderChance = showFigure;
    Widget buildExpiry() => Consumer(builder: (context, expiryRef, _) {
          // While a game is being played its header says where it is; the
          // market's scheduled end (already past) would only mislead.
          final isGame = event != null && sportsTeams != null;
          final ws = isGame ? polyLiveMatchUpdate(expiryRef, event) : null;
          if (!pos.isResolved && isGame && polyGameIsLive(event, ws)) {
            return const SizedBox.shrink();
          }
          // Over and not claimable yet: when Polymarket expects the result,
          // counted down by the minute. A passed end date alone is not over
          // (the Brazil "who wins" market kept its first-round date while
          // still trading), but for a 5 or 15 minute round:
          // polyMarketHasEnded, as on the card.
          final end = polyPositionEnd(pos);
          final over = !pos.isResolved &&
              polyMarketHasEnded(
                  eventSlug: pos.eventSlug,
                  end: end,
                  event: event,
                  live: isGame ? PolyLiveGame.of(event, ws) : null,
                  isGame: isGame);
          final settleAt = over && pos.marketId.isNotEmpty
              ? expiryRef
                  .watch(polyExpectedSettlementProvider(pos.marketId))
                  .valueOrNull
              : null;
          if (settleAt != null) {
            expiryRef.watch(polyMinuteTickProvider);
          }
          final roundEnd = polyShortRoundEnd(pos.eventSlug);
          if (over && polyShortRoundEstimating(roundEnd, DateTime.now())) {
            expiryRef.watch(polyAwaitingTickProvider);
          }
          return _PositionExpiry(
            end: end,
            resolved: pos.isResolved,
            // The game's header already says when it kicks off; a match's
            // end is its kickoff.
            quietBeforeEnd:
                event != null && sportsTeams != null && event.kickoff != null,
            // Over but not claimable yet: say what is being waited for
            // (position_awaiting.dart).
            ended: over,
            // Still trading past the market's own end: the event's, when it
            // is later.
            eventEnd: event?.endDate,
            endedLabel: polyAwaitingText(
                context.l10n, polyAwaitingResultFor(currentPrice),
                shortRound: polyIsShortRound(pos.eventSlug),
                settleAt: settleAt,
                roundEnd: roundEnd),
          );
        });
    // A game keeps the live score feed open while its position is on
    // screen (nothing else joined it when the screen opens from the
    // Portfolio). connect() is idempotent.
    if (event != null &&
        !_joinedScores &&
        !event.isSyntheticBinary &&
        (event.gameId != null || event.metadataGameId != null)) {
      _joinedScores = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(sportsLiveProvider.notifier).connect();
      });
    }
    // Skip the outcome pass for bare "Yes"/"No" — logoFromTeams' substring
    // fuzz matches "no" inside team names (Norway, Nottingham…), which
    // would hijack the crest from the question-text pass below.
    final outcomeLower = pos.outcome.toLowerCase();
    final outcomeIsSide = outcomeLower == 'yes' || outcomeLower == 'no';
    final headerImage = (outcomeIsSide
            ? null
            : PolymarketEvent.logoFromTeams(headerTeams, pos.outcome)) ??
        PolymarketEvent.logoForText(headerTeams, pos.marketQuestion) ??
        pos.marketImage;

    // The page's Sal context, held by the scope around the close button:
    // the round Sal button beside Sell or Clear opens it (or, in profit,
    // the brag card; positionBarShare); a won position, with no action,
    // shows it as the floating Sal pill.
    final bar = marketBarContext(
      context,
      title: widget.position.marketQuestion,
      venue: kMarketLinkPredictions,
      slug: widget.position.eventSlug,
      // The pick: this position's outcome.
      outcome: pos.outcome,
      outcomeChance: pos.currentPrice * 100,
      imageUrl: headerImage,
      position: true,
      category: SearchCategory.predictions,
      searchHint: context.l10n.searchPredictionsHint,
      source: 'predictions',
      // An open position brags (kute_share_actions.dart); a resolved one
      // only when it won, with its won card (brag_data.dart).
      brag: pos.isResolved
          ? (wonBrag
              ? () => bragWonPosition(ref.read,
                  position: pos, costBasis: costBasis, imageUrl: headerImage)!
              : null)
          : () => bragPolyPosition(ref.read,
              position: pos,
              costBasis: costBasis,
              currentPrice: currentPrice,
              imageUrl: headerImage),
    );
    // The profit or loss since the buy, large, with what
    // it is worth now under it (founder, 11 November
    // 2026: the value is the top left over the dial, so
    // the tile leads with the result; the Sell sheet's
    // own word for it, "Profits"), and what it pays if
    // the held side wins (once settled: what it paid),
    // each on its own tile. No cost known (just filled,
    // listed before its entry is priced): no P&L, never
    // the whole value as a profit, as on its card; the
    // value alone, as the tile's figure. While the
    // needle is dragged only the first tile changes, to
    // the what-if profit with "Worth then" under it, so
    // the header's what-if value is never a tile's large
    // figure; the payout tile stays as it is (founder,
    // 11 November 2026: two profit tiles side by side
    // read the same). Balances hidden: every sum masked,
    // no colour.
    final Widget tiles = ValueListenableBuilder<double?>(
      valueListenable: _whatIf,
      builder: (context, whatIf, _) {
        final worthLabel = pos.isResolved
            ? context.l10n.betCurrentValue
            : context.l10n.polyPosWorthNow;
        // A profit tile: [change] large, signed, in the
        // up / down colour (flat, "$0.00" plain), and
        // "[worthLabel] [worth]" under it. Rolling
        // digits, so it visibly ticks with the live
        // price (quicker while scrubbing).
        PositionStatTile profitTile({
          required Key key,
          required String label,
          required double change,
          required String worthLabel,
          required double worth,
          required Key figureKey,
          required Key captionKey,
          Duration duration = const Duration(milliseconds: 250),
        }) {
          final flat = polyResultIsFlat(change);
          return PositionStatTile(
            key: key,
            label: label,
            value: RollingNumberText(
              key: figureKey,
              text: shown(flat
                  ? formatDollars(0)
                  : '${change > 0 ? '+' : '-'}'
                      '${formatDollars(change.abs())}'),
              style: positionTileValueStyle(c,
                  color: !balanceVisible || flat
                      ? null
                      : (change > 0 ? _kPolyGreen : _kPolyRed)),
              duration: duration,
            ),
            caption: RollingNumberText(
              key: captionKey,
              text: '$worthLabel '
                  '${shown(formatDollars(worth))}',
              style: positionTileCaptionStyle(c),
              duration: duration,
            ),
          );
        }

        // The value alone (no cost known).
        PositionStatTile worthTile(Key key, String label, double worth) =>
            PositionStatTile(
              key: key,
              label: label,
              value: RollingNumberText(
                text: shown(formatDollars(worth)),
                style: positionTileValueStyle(c),
              ),
            );

        const nowKey = ValueKey('poly-position-value');
        const thenKey = ValueKey('poly-position-worth-then');
        final dragging = whatIf != null && showGauge;
        final then = dragging ? pos.size * whatIf : 0.0;
        final PositionStatTile left;
        if (dragging) {
          left = costBasis > 0
              ? profitTile(
                  key: thenKey,
                  label: context.l10n.portfolioProfitLoss,
                  change: then - costBasis,
                  worthLabel: context.l10n.polyPosWorthThen,
                  worth: then,
                  figureKey: PositionDetailSheet.thenPnlFigureKey,
                  captionKey: PositionDetailSheet.thenWorthCaptionKey,
                  duration: const Duration(milliseconds: 120),
                )
              : worthTile(thenKey, context.l10n.polyPosWorthThen, then);
        } else {
          left = costBasis > 0
              ? profitTile(
                  key: nowKey,
                  label: context.l10n.portfolioProfitLoss,
                  change: pnl,
                  worthLabel: worthLabel,
                  worth: currentValue,
                  figureKey: PositionDetailSheet.pnlFigureKey,
                  captionKey: PositionDetailSheet.worthCaptionKey,
                )
              : worthTile(nowKey, worthLabel, currentValue);
        }
        return PositionStatTiles(
          left: left,
          right: PositionStatTile(
            key: const ValueKey('poly-position-payout'),
            label: pos.isResolved
                ? context.l10n.payout
                : context.l10n.polyPosIfWins(pos.outcome),
            // A dollar a share if the held side wins.
            value: Text(
              pos.isResolved && !won
                  ? context.l10n.betNoPayout
                  : shown(formatDollars(pos.size)),
              key: PositionDetailSheet.payoutFigureKey,
              maxLines: 1,
              style: positionTileValueStyle(c),
            ),
            caption: costBasis > 0
                ? Text(
                    '${context.l10n.paid} '
                    '${shown(investedText)}',
                    key: PositionDetailSheet.paidCaptionKey,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: positionTileCaptionStyle(c),
                  )
                : null,
          ),
        );
      },
    );

    return Scaffold(
      backgroundColor: context.isDark
          ? context.colors.gradientBottom
          : context.colors.background,
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: PlatformSafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                // EXPANDED: the close on the page's left gutter, over the
                // panes' edge (kute_detail_panes.dart).
                padding: wide
                    ? kuteWidePadding(context).copyWith(top: 8.h, bottom: 4.h)
                    : EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
                child: Row(
                  children: [
                    KuteBarContextScope(
                      barContext: bar,
                      child: const KuteCloseButton(),
                    ),
                    SizedBox(width: 8.w),
                    // The market's icon (crest-first, see above) and its
                    // title, as on the market sheet's header; the Share
                    // pill is beside the result, under it.
                    if (headerImage != null && headerImage.isNotEmpty) ...[
                      // PolyCrestImage (not raw CachedNetworkImage) so SVG
                      // flags / team crests render: Polymarket serves many
                      // national-team icons as `.svg`. Web: only a picture
                      // the backend routes draw, else none and no gap.
                      PolyPictureLead(
                        url: headerImage,
                        size: 32.w,
                        radius: 8.w,
                        gap: 8.w,
                        label: pos.marketQuestion,
                      ),
                    ],
                    Expanded(
                      // The whole title: smaller rather than cut.
                      child: FittedTitle(
                        polyShownQuestion(
                            context, pos.marketQuestion, pos.eventSlug),
                        key: const ValueKey('poly-position-title'),
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  // The foot scrolls clear of the floating Sell (and of
                  // the home indicator: the page runs to the screen's foot
                  // on iOS).
                  // THE DESK: the chart runs to the window's foot; only
                  // the right column, which the bar floats over, keeps
                  // the bar's clearance ([_panes]).
                  padding: (wide
                          ? kuteWidePadding(context)
                          : EdgeInsets.symmetric(horizontal: 20.w))
                      .copyWith(
                          top: 0,
                          bottom: (chartInPlace
                                  ? kuteDeskGutter
                                  : kuteBarScrollClearance.h) +
                              MediaQuery.paddingOf(context).bottom),
                  child: _panes(
                    wide,
                    chartInPlace: chartInPlace,
                    // THE DESK: the market's chart, in the stream's place
                    // while that is not watched (as on the market page).
                    chart: chartInPlace && !watching
                        ? _deskChart(
                            pos,
                            eventDetails,
                            costBasis: costBasis,
                            teams: headerTeams,
                            sportsTeams: sportsTeams,
                            // To the window's foot: the window less the
                            // page's header, what stands over the chart
                            // in its pane (measured: the game's header,
                            // the stream's toggle) and the foot's gutter.
                            height: kuteDeskChartHeight(
                                MediaQuery.sizeOf(context).height,
                                around: MediaQuery.paddingOf(context)
                                        .vertical +
                                    _kDeskPageHeader +
                                    12.h +
                                    (_deskLeadHeight ??
                                        10.h +
                                            (event != null &&
                                                    sportsTeams != null
                                                ? _kDeskGameHeader
                                                : 0) +
                                            (hasStream
                                                ? _kDeskStreamToggle
                                                : 0)) +
                                    kuteDeskGutter),
                          )
                        : null,
                    lead: [
                      SizedBox(height: 10.h),
                      // Watching: the stream at the top, as on the market
                      // sheet.
                      if (watching) ...[
                        buildMediaToggle(c),
                        SizedBox(height: 14.h),
                        buildWatchPlayer(c),
                        SizedBox(height: 18.h),
                      ],

                      // A game: the market sheet's own header, the score
                      // between the teams. Its own Consumer, so a score
                      // repaints the header alone.
                      if (event != null && sportsTeams != null) ...[
                        Consumer(
                          builder: (context, headerRef, _) =>
                              PolyGameTeamsHeader.of(
                            polyGameHeaderData(headerRef, context, event,
                                sportsTeams: sportsTeams, teams: headerTeams),
                            teams: sportsTeams,
                            eventTeams: headerTeams,
                          ),
                        ),
                        SizedBox(height: 22.h),
                      ],

                      if (hasStream && !watching) ...[
                        SizedBox(height: 8.h),
                        buildMediaToggle(c),
                        // THE DESK: then the chart, as on the market page.
                        if (chartInPlace) SizedBox(height: 14.h),
                      ],
                    ],
                    // What the position is worth and where its chance
                    // stands: under the lead on a phone, the right
                    // column's top on the desk.
                    figure: [
                      if (showFigure) ...[
                        SizedBox(height: hasStream ? 14.h : 8.h),
                        LiveTokenScope(
                          tokens: [if (!pos.isResolved) pos.tokenId!],
                          keepAlive: true,
                          // Where the held outcome's chance is now against
                          // what was paid for it, under a line naming the
                          // held side. Open: the speedometer, the result
                          // since the buy under it
                          // (position_speedometer.dart); settled: the bar
                          // (position_chance_bar.dart), a Yes / No or Up /
                          // Down market's green and red split or a fill in
                          // the outcome's own line colour, ticked "Bought ·
                          // 32¢". Its own Consumer: the game's lines are
                          // read for the bar's colour alone.
                          child: RepaintBoundary(
                            child: Consumer(builder: (context, barRef, _) {
                              final tokenId = pos.tokenId!;
                              final bought = pos.size > 0 && costBasis > 0
                                  ? costBasis / pos.size
                                  : null;
                              // Which side is held, in the app's own
                              // colours for it.
                              final heldLine = _HeldSideLine(
                                  outcome: pos.outcome,
                                  color: polyHeldSideColor(pos.outcome, c));
                              if (showGauge) {
                                final kind = VenueAnalytics.pmKindParams(
                                    [pos.tokenId, pos.marketId, pos.eventSlug]);
                                // The result at a chance: up, down or
                                // neutral, as the result line reads it.
                                Color colorAt(double x) => polyJourneyColor(
                                    x * pos.size - costBasis, c.textSecondary);
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Over the dial: what it is worth at
                                    // the left with the change since the
                                    // buy under it (while dragging, the
                                    // what-if ones), and the held side
                                    // at the right, its right edge on
                                    // the content's (founder, 11 November
                                    // 2026: it had floated from the
                                    // middle, a Flexible after an
                                    // Expanded starting at half the
                                    // row). Each may take up to half the
                                    // row, smaller rather than cut.
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child:
                                              ValueListenableBuilder<double?>(
                                            valueListenable: _whatIf,
                                            builder: (context, whatIf, _) {
                                              final worth = whatIf == null
                                                  ? currentValue
                                                  : pos.size * whatIf;
                                              final change = whatIf == null
                                                  ? pnl
                                                  : worth - costBasis;
                                              final percent = whatIf == null
                                                  ? pnlPercent
                                                  : (costBasis > 0
                                                      ? change / costBasis * 100
                                                      : 0.0);
                                              return PolyPositionResultLine(
                                                valueText: formatDollars(worth),
                                                // No cost known: no change
                                                // claimed, never the whole
                                                // value as a profit.
                                                pnl: costBasis > 0 ? change : 0,
                                                pnlPercent: percent,
                                                masked: !balanceVisible,
                                                boughtText: bought == null
                                                    ? null
                                                    : formatPolyBoughtCents(
                                                        bought),
                                              );
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 12.w),
                                        Flexible(
                                          child: Padding(
                                            padding: EdgeInsets.only(top: 3.h),
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              alignment: Alignment.topRight,
                                              child: _HeldSideLine(
                                                outcome: pos.outcome,
                                                color: polyHeldSideColor(
                                                    pos.outcome, c),
                                                textAlign: TextAlign.end,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    // THE DESK: the two tiles right under
                                    // what it is worth, then the dial as
                                    // the what-if tool, no wider than
                                    // [kPolyDeskDialWidth] (the tile it
                                    // moves is the one over it).
                                    if (chartInPlace) ...[
                                      SizedBox(height: 6.h),
                                      tiles,
                                      SizedBox(height: 14.h),
                                    ],
                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                          maxWidth: chartInPlace
                                              ? kPolyDeskDialWidth
                                              : double.infinity),
                                      child: PolyPositionSpeedometer(
                                        chance: currentPrice,
                                        entry: bought,
                                        side: pos.outcome,
                                        hintDrag: _dialHint,
                                        colorAt: colorAt,
                                        onExploreStart: _onExploreStart,
                                        onExplore: (h) => _whatIf.value = h,
                                        onExploreEnd: (h) => _onExploreEnd(h,
                                            live: currentPrice,
                                            entry: bought,
                                            kind: kind),
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    // Under the chance: when it ends, over
                                    // the drag hint until the first drag;
                                    // while and just after a drag, the
                                    // offer to sell at the explored chance
                                    // in their place.
                                    _ResultOrSellSlot(
                                      whatIf: _whatIf,
                                      sellAt: _sellAt,
                                      tall: hasExpiry && _dialHintRoom,
                                      result: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (hasExpiry) buildExpiry(),
                                          if (hasExpiry && _dialHintRoom)
                                            SizedBox(height: 4.h),
                                          if (_dialHintRoom)
                                            _DialHintLine(visible: _dialHint),
                                        ],
                                      ),
                                      onSell: (at) => _sellAtWhatIf(pos, at),
                                    ),
                                  ],
                                );
                              }
                              final lineColor = event == null
                                  ? null
                                  : _heldLineColor(
                                      barRef, event, sportsTeams, tokenId);
                              final spec = polyPositionChanceBarSpec(
                                outcome: pos.outcome,
                                chance:
                                    polyPositionBarChance(pos, currentPrice),
                                bought: bought,
                                lineColor: lineColor,
                                // The chart's own colour for a line with
                                // none of its own.
                                fallbackColor: pnlColor,
                              );
                              final tickLabel = bought == null
                                  ? null
                                  : '${context.l10n.polyChartBought} · '
                                      '${formatPolyBoughtCents(bought)}';
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Settled: the held side's line, centred
                                  // (the share is the card under the
                                  // tiles, position_share_card.dart).
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(child: heldLine),
                                    ],
                                  ),
                                  SizedBox(height: 14.h),
                                  PolyPositionChanceBar(
                                    spec: spec,
                                    tickLabel: tickLabel,
                                  ),
                                  SizedBox(height: 8.h),
                                  // Settled: the chance the dial would
                                  // show.
                                  RollingNumberText(
                                    text: context.l10n.betPercentChance(
                                        formatPolyChanceFigure(currentPrice)),
                                    style: positionTileCaptionStyle(c),
                                  ),
                                  // Under it, as under the dial's chance.
                                  if (hasExpiry) ...[
                                    SizedBox(height: 6.h),
                                    buildExpiry(),
                                  ],
                                ],
                              );
                            }),
                          ),
                        ),
                      ],
                    ],
                    // Then, under the hero (on EXPANDED, the right pane).
                    actions: [
                      // Actions first (founder, 6 November 2026): what can
                      // be done to the position, right under the dial, as
                      // the option cards (kute_action_cards.dart; a lone
                      // one full width, never half a row). Only while it
                      // is open.
                      if (!pos.isResolved && pos.size > 0) ...[
                        KuteActionCardGrid(
                          key: const ValueKey('poly-position-actions'),
                          // Alone: one compact full-width row, never
                          // outweighing the tiles under it.
                          cards: [
                            // How to protect it: the closest protective
                            // order Predictions has, a limit sell, set on
                            // the sell ticket's Advanced page.
                            KuteActionCard.option(
                              key: const ValueKey('poly-position-protect'),
                              icon: Icons.shield_outlined,
                              title: context.l10n.positionProtectIt,
                              subtitle: context.l10n.optionProtectSellSub,
                              onTap: () {
                                TrackingService.track('position_protect_tapped',
                                    params: {
                                      'venue': 'polymarket',
                                      ...VenueAnalytics.pmKindParams([
                                        pos.tokenId,
                                        pos.marketId,
                                        pos.eventSlug
                                      ]),
                                      'wallet_kind': 'hot',
                                      'target': 'limit_sell',
                                    });
                                if (_limitSellBlocked()) return;
                                _leaveForSell();
                                SellSheet.show(context,
                                    position: pos,
                                    source: 'position_protect',
                                    startWithLimit: true);
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                      ],
                      // The position's resting orders (a protective sell,
                      // a limit buy for more), each with its Cancel.
                      if (pos.tokenId case final token? when token.isNotEmpty)
                        PolyMarketOrders(
                          key: const ValueKey('poly-position-orders'),
                          here: (o) => o.assetId == token,
                          bottom: 12.h,
                        ),
                    ],
                    // The profit and payout tiles (on EXPANDED under the
                    // dial, on the left; on the desk in the right column,
                    // inside the figure over the dial while it is open).
                    tiles: tiles,
                    tilesInFigure: chartInPlace && showGauge,
                    rest: [
                      // The journey since the buy stays read while the
                      // page is up, for the brag card's line (the round
                      // Sal button beside Sell opens the card in profit).
                      // The share itself floats in the bar (founder, 4
                      // November 2026).
                      Consumer(builder: (context, journeyRef, _) {
                        if (showGauge) {
                          journeyRef.watch(polyPositionJourneyProvider((
                            tokenId: pos.tokenId!,
                            fallbackSince: pos.createdAt,
                          )));
                        }
                        return const SizedBox.shrink();
                      }),

                      if (hasExpiry && !expiryUnderChance) ...[
                        SizedBox(height: 16.h),
                        buildExpiry(),
                      ],

                      SizedBox(height: 12.h),
                      // The cards to read more, two side by side (founder,
                      // 4 November 2026: "like squares";
                      // kute_action_cards.dart), an odd last one full
                      // width, as on the market sheet and the Investing
                      // screens.
                      KuteActionCardGrid(
                        key: const ValueKey('poly-position-options'),
                        cards: [
                          // First: the market the position belongs to, its
                          // event's sheet, with the chart (a candidate's
                          // position opens the whole race). Once the event
                          // is read; never a dead card.
                          if (event != null)
                            KuteActionCard.option(
                              key: PositionDetailSheet.seeMarketRowKey,
                              icon: Icons.show_chart_rounded,
                              title: context.l10n.salViewMarket,
                              subtitle: context.l10n.optionViewMarketSub,
                              onTap: () => _seeMarket(event),
                            ),
                          // What the position is made of, as plain rows on
                          // the shared bottom sheet, one card away.
                          KuteActionCard.option(
                            key: PositionDetailSheet.detailsRowKey,
                            icon: Icons.receipt_long_rounded,
                            title: context.l10n.details,
                            subtitle: context.l10n.optionPredictionDetailsSub,
                            onTap: () => _showDetails(pos, [
                              PositionRow(
                                  context.l10n.activityOutcome, pos.outcome),
                              // Balances hidden: the size and the sums
                              // masked, as on the Portfolio rows; the
                              // price paid is a chance, not a sum.
                              PositionRow(context.l10n.betShares,
                                  shown(pos.size.toStringAsFixed(2))),
                              // What was paid per share: the chart's
                              // dashed "Bought" line, as a number.
                              if (pos.size > 0 && costBasis > 0)
                                PositionRow(
                                    context.l10n.chartBoughtAt,
                                    formatPolyBoughtCents(
                                        costBasis / pos.size)),
                              // The entry basis (what the user actually
                              // paid).
                              PositionRow(context.l10n.betInvested,
                                  shown(investedText)),
                            ]),
                          ),
                          // The market's closing conditions (its
                          // description), once the event is read: the odd
                          // last card, one compact full-width row under
                          // the two squares, the text itself on its sheet.
                          if (event?.description?.isNotEmpty == true)
                            polyRulesCard(
                              context,
                              key: PositionDetailSheet.closingConditionsKey,
                              title: context.l10n.betClosingConditions,
                              subtitle: context.l10n.optionHowItResolves,
                              onTap: () =>
                                  _showClosingConditions(event!.description!),
                            ),
                        ],
                      ),

                      // (Balance row removed — BTC-native model: users think in BTC,
                      // not USDC, on Polymarket screens. The balance lives on home.)
                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              ),
              // ── Sell (or Clear): the floating bar's button ────────
              // THE BAR IS THE BUTTON (kute_bar_context.dart). Every
              // position but a won one: a win is claimed automatically
              // (claim_auto_fire.dart), so there is nothing to tap.
              if (pos.isResolved && pos.won != true)
                // Resolved (a lost side): Clear runs right here, one tap,
                // and ends on the confirmation (position_claim.dart).
                PolyClaimBarAction(
                  position: pos,
                  surface: 'position_detail',
                  popRoute: true,
                  share: positionBarShare(bar, brag: false),
                )
              // A won position in profit: "Brag about it" opens its won
              // card (founder, 4 November 2026: past wins brag too); the
              // round Sal button beside it is the page's Sal sheet.
              else if (wonBrag)
                KuteBarContextScope(
                  barContext: KuteBarContext.primary(
                    label: context.l10n.bragAboutIt,
                    onPrimary: () {
                      final win = bragWonPosition(ref.read,
                          position: pos,
                          costBasis: costBasis,
                          imageUrl: headerImage);
                      if (win != null) {
                        unawaited(showBragPreviewSheet(context, win));
                      }
                    },
                    disabledLabel: null,
                    clip: 'share',
                    category: SearchCategory.predictions,
                    searchHint: context.l10n.searchPredictionsHint,
                    source: 'predictions',
                    share: positionBarShare(bar, brag: false),
                  ),
                  child: const SizedBox.shrink(),
                )
              else if (!pos.isResolved)
                KuteBarContextScope(
                  barContext: KuteBarContext.primary(
                    label: context.l10n.sell,
                    // The sell slip, as the pinned button opened it.
                    onPrimary: () {
                      _leaveForSell();
                      SellSheet.show(context, position: pos);
                    },
                    // Never off: an open position can always be sold.
                    disabledLabel: null,
                    style: KuteBarPrimaryStyle.destructive,
                    category: SearchCategory.predictions,
                    searchHint: context.l10n.searchPredictionsHint,
                    source: 'predictions',
                    share: positionBarShare(bar,
                        brag: !pos.isResolved && pnl >= 0.005),
                  ),
                  child: const SizedBox.shrink(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// The scrolling body: [lead] (the stream, the game) and [figure]
  /// (the dial or the bar), then [actions] (Protect it), [tiles] (the
  /// profit and the payout) and [rest] (the cards to read more) as on a
  /// phone; on EXPANDED two panes (kute_detail_panes.dart): the dial with
  /// the tiles under it centred at the dial's size on the left, the
  /// actions and the cards a phone column on the right with Sell under it.
  ///
  /// THE DESK ([chartInPlace], see the file header): the left pane is the
  /// [lead] over [chart] across the pane, to the window's foot; the right
  /// pane is the position, [figure] (which holds the tiles over the dial
  /// while it is open, [tilesInFigure]), the actions, the tiles of a
  /// settled one and the cards, clear of the bar that floats under it.
  Widget _panes(bool wide,
      {required bool chartInPlace,
      required Widget? chart,
      required List<Widget> lead,
      required List<Widget> figure,
      required List<Widget> actions,
      required Widget tiles,
      required bool tilesInFigure,
      required List<Widget> rest}) {
    if (!wide) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...lead,
          ...figure,
          SizedBox(height: 20.h),
          ...actions,
          tiles,
          ...rest,
        ],
      );
    }
    if (chartInPlace) {
      return KuteDetailPanes(
        hero: Column(
          key: const ValueKey('poly-position-desk-left'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Measured: the chart takes the rest of the window's height.
            KuteDeskMeasure(
              onHeight: _onDeskLeadHeight,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: lead,
              ),
            ),
            if (chart != null) chart,
          ],
        ),
        // Under a side panel (Sell, Details) the pane fades away.
        details: KuteDeskUnderPanel(
          child: Column(
            key: const ValueKey('poly-position-desk-column'),
            mainAxisSize: MainAxisSize.min,
            children: [
              ...figure,
              SizedBox(height: tilesInFigure ? 8.h : 20.h),
              ...actions,
              if (!tilesInFigure) tiles,
              ...rest,
              // The last card scrolls clear of the floating Sell.
              SizedBox(height: kuteBarScrollClearance.h - kuteDeskGutter),
            ],
          ),
        ),
      );
    }
    return KuteDetailPanes(
      // About the dial's own widest (position_speedometer.dart).
      heroMaxWidth: 520,
      hero: Column(
        mainAxisSize: MainAxisSize.min,
        children: [...lead, ...figure, SizedBox(height: 20.h), tiles],
      ),
      // Under a side panel (Sell, Details) the pane fades away.
      details: KuteDeskUnderPanel(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [SizedBox(height: 10.h), ...actions, ...rest],
        ),
      ),
    );
  }

  /// The page header's row on the desk (the close button; its 8 and 4 of
  /// padding are added where it is used), and, until the left pane's lead
  /// is measured ([_onDeskLeadHeight]), what a game's header and the
  /// stream's toggle take over the chart.
  static const double _kDeskPageHeader = 44;
  static const double _kDeskGameHeader = 114;
  static const double _kDeskStreamToggle = 62;

  /// What stands over the desk's chart in its pane (the game's header,
  /// the stream's toggle), measured: the chart runs from under it to the
  /// window's foot.
  double? _deskLeadHeight;

  void _onDeskLeadHeight(double h) {
    if (!mounted || h == _deskLeadHeight) return;
    setState(() => _deskLeadHeight = h);
  }

  /// The event's ladders, worked out once per event (line_ladder.dart).
  PolymarketEvent? _ladderMemoEvent;
  bool _ladderMemo = false;

  bool _isLadderEvent(PolymarketEvent event) {
    if (!identical(event, _ladderMemoEvent)) {
      _ladderMemoEvent = event;
      _ladderMemo = polyLadderBoard(event) != null;
    }
    return _ladderMemo;
  }

  /// THE DESK'S CHART (see the file header): the chart the position's
  /// market page draws ([polyEventChart], the one composition), the held
  /// outcome marked on its line by the dashed "Bought" line as that page
  /// marks it; when that chart has no line for what is held (the No side
  /// of a Yes / No market, a prop of a game, a ladder's line, an outcome
  /// outside the ones charted) or there is no event to read, the held
  /// outcome's own line alone, in its side's colour. A game's chart
  /// carries the game's markers and momentum as on its market page
  /// ([polyGameChart]). While the event is being read the chart's room is
  /// kept, so nothing moves when it lands. Its own Consumer: a price tick
  /// repaints the chart alone.
  Widget _deskChart(
    PolymarketPosition pos,
    AsyncValue<PolymarketEvent?>? eventDetails, {
    required double costBasis,
    required List<PolymarketTeam> teams,
    required PolySportsTeams? sportsTeams,
    required double height,
  }) {
    final token = pos.tokenId!;
    final event = eventDetails?.valueOrNull;
    if (event == null && (eventDetails?.isLoading ?? false)) {
      return SizedBox(
          key: const ValueKey('poly-position-desk-chart'), height: height);
    }
    return KeyedSubtree(
      key: const ValueKey('poly-position-desk-chart'),
      child: Consumer(builder: (context, chartRef, _) {
        // The dashed "Bought" marks, as the market page's chart draws
        // them: this position's, and any other held on a charted line.
        List<MarketChartBought> bought(List<String> tokens) => [
              if (pos.size > 0 && costBasis > 0 && tokens.contains(token))
                MarketChartBought(tokenId: token, price: costBasis / pos.size),
              for (final p in chartRef.watch(polymarketActivePositionsProvider))
                if (p.tokenId != null &&
                    p.tokenId != token &&
                    p.size > 0 &&
                    tokens.contains(p.tokenId))
                  MarketChartBought(
                    tokenId: p.tokenId!,
                    price: polymarketPositionCostBasis(chartRef, p) / p.size,
                  ),
            ];
        // Over, as the market page's chart reads it: a game still being
        // played never is.
        final over = pos.isResolved ||
            (event != null &&
                polyEventIsOver(event,
                    inPlay: polyGameIsLive(
                        event, polyLiveMatchUpdate(chartRef, event))));
        MarketChart? chart;
        // A page of ladders charts the line picked on it, not a chart of
        // the event: the held line alone then.
        if (event != null &&
            (!_isLadderEvent(event) || polyIsGameSheet(event, sportsTeams))) {
          chart = polyEventChart(
            chartRef,
            context,
            event: event,
            teams: teams,
            sportsTeams: sportsTeams,
            height: height,
            resolved: over,
            bought: bought,
            surface: 'position',
          );
          final drawsHeld =
              chart?.lines?.any((l) => l.tokenId == token) ??
                  chart?.tokenId == token;
          if (!drawsHeld) chart = null;
        }
        if (chart == null) {
          final color = switch (polyOutcomeDirection(pos.outcome)) {
            true => _kPolyGreen,
            false => _kPolyRed,
            null => (event == null
                    ? null
                    : _heldLineColor(chartRef, event, sportsTeams, token)) ??
                kPolyOutcomeColors.first,
          };
          final live = chartRef
              .watch(livePriceProvider.select((s) => s.prices[token]));
          chart = MarketChart(
            lines: [
              MarketChartLine(
                tokenId: token,
                color: color,
                label: switch (pos.outcome.trim().toLowerCase()) {
                  'yes' => context.l10n.yes,
                  'no' => context.l10n.betNo,
                  _ => pos.outcome,
                },
                livePrice:
                    pos.isResolved ? pos.currentPrice : live ?? pos.currentPrice,
                thin: event != null && polyTokenIsThin(event, token),
              ),
            ],
            height: height,
            accentColor: color,
            bought: bought([token]),
            shortMarket: polyChartIsShortRound(pos.eventSlug ?? ''),
            resolved: over,
            openedAt: event == null ? null : polyChartOpenedAt(event),
            inPlay: event?.isInPlay ?? false,
            surface: 'position',
            kindIds: [event?.id ?? pos.marketId],
          );
        }
        return event == null
            ? chart
            : polyGameChart(
                event: event,
                chart: chart,
                teams: teams,
                sportsTeams: sportsTeams,
              );
      }),
    );
  }

  /// Per-share price formatter that mirrors Polymarket. Sub-dollar
  /// share prices read in cents with one decimal (e.g. `0.3¢`,
  /// `26.5¢`) so deep-out-of-the-money positions don't collapse to
  /// `$0.00` when rounded to two decimals — the bug you saw on a
  /// position bought around 0.3¢. Once a share crosses $1 the value
  /// switches to dollar formatting.
}

/// The held side's colour, the same on every market: Yes / Up in the up
/// colour, No / Down in the down colour, any other outcome (a candidate,
/// a team, a draw) in the primary text colour.
Color polyHeldSideColor(String outcome, AppColorsExtension c) =>
    switch (polyOutcomeDirection(outcome)) {
      true => AppColors.marketUp,
      false => AppColors.marketDown,
      null => c.textPrimary,
    };

/// The limit price "Set a sell at 72%" starts on: the explored chance,
/// inside the book's 1¢ to 99¢.
double polyWhatIfSellPrice(double chance) =>
    // On a whole cent, the tick every market under 10¢ steps quotes; the
    // sell ticket snaps it to the market's own tick when it is finer
    // (limit_order_rules.dart).
    polymarketSnapToTick(chance, kPolymarketFallbackTick);

/// Under the dial: when the market ends (over the drag hint, until the
/// first drag); while the needle is dragged and for a moment after, a
/// quiet "Set a sell at 72%" in its place.
class _ResultOrSellSlot extends StatelessWidget {
  const _ResultOrSellSlot({
    required this.whatIf,
    required this.sellAt,
    required this.result,
    required this.onSell,
    this.tall = false,
  });

  final ValueListenable<double?> whatIf;
  final ValueListenable<double?> sellAt;
  final Widget result;
  final ValueChanged<double> onSell;

  /// Room for two lines: when it ends, over the drag hint.
  final bool tall;

  static const sellKey = ValueKey('poly-position-whatif-sell');

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return ValueListenableBuilder<double?>(
      valueListenable: whatIf,
      builder: (context, dragging, _) => ValueListenableBuilder<double?>(
        valueListenable: sellAt,
        builder: (context, released, _) {
          final at = dragging ?? released;
          final Widget child;
          if (at == null) {
            child = KeyedSubtree(key: const ValueKey('result'), child: result);
          } else {
            final price = polyWhatIfSellPrice(at);
            child = Center(
              key: const ValueKey('sell'),
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  key: sellKey,
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => onSell(at),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: c.borderSubtle, width: 0.5),
                    ),
                    child: Text(
                      context.l10n
                          .polyPosSetSellAt(formatPolyChanceFigure(price)),
                      maxLines: 1,
                      style: TextStyle(
                        color: c.textSecondary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
          // One height for both, so nothing under it moves: the "Ends …"
          // line (over the hint when [tall]) at the viewer's text size,
          // never less than the slot's own.
          final scaler = MediaQuery.textScalerOf(context);
          final lines = _expiryLineHeight(context) +
              (tall ? 4.h + scaler.scale(12.sp) * 1.3 : 0) +
              8.h;
          final least = tall ? 52.h : 36.h;
          return SizedBox(
            height: lines > least ? lines : least,
            child: Center(
              child: AnimatedSwitcher(
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 150),
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// "Drag the needle to see what it'd be worth": under the chance, in the
/// quiet type of the result's "+31% since 36¢" line; until the dial's
/// first drag, then faded out for good.
class _DialHintLine extends StatelessWidget {
  const _DialHintLine({required this.visible});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return Padding(
      padding: EdgeInsets.zero,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 200),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            context.l10n.polyPosDragHint,
            key: PositionDetailSheet.dialHintKey,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.textTertiary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.1,
              height: 1.3,
            ),
          ),
        ),
      ),
    );
  }
}

/// "You hold No": which side is held, over the dial, as a quiet label in
/// the Investing position's own type (its "If you close now" label), the
/// side named in its colour ([polyHeldSideColor]). No pill, no tint, no
/// marker.
class _HeldSideLine extends StatelessWidget {
  final String outcome;
  final Color color;

  /// Centred once settled (alone on its row); at the end over the dial.
  final TextAlign textAlign;
  const _HeldSideLine(
      {required this.outcome,
      required this.color,
      this.textAlign = TextAlign.center});

  static const lineKey = ValueKey('poly-position-held');

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = TextStyle(
      color: c.textTertiary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
    );
    return Text.rich(
      key: lineKey,
      TextSpan(children: [
        TextSpan(text: '${context.l10n.chartYouHold} '),
        TextSpan(text: outcome, style: style.copyWith(color: color)),
      ]),
      style: style,
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _PositionDetailsSheet extends StatelessWidget {
  final List<PositionRow> rows;
  const _PositionDetailsSheet({required this.rows});

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      maxHeight: 0.85,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBottomSheetHeader(
            title: context.l10n.details,
            trailing: const AppBottomSheetCloseButton(),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PositionRowsCard(rows: rows),
                  // The last rows scroll clear of the floating bar.
                  const KuteSheetBarSpace(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The market's closing conditions (its description) on the shared
/// bottom sheet, laid out as the "Rules and resolution" sheet.
class _ClosingConditionsSheet extends StatelessWidget {
  final String description;
  const _ClosingConditionsSheet({required this.description});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppBottomSheetContainer(
      maxHeight: 0.85,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBottomSheetHeader(
            title: context.l10n.betClosingConditions,
            trailing: const AppBottomSheetCloseButton(),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    description,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                      letterSpacing: -0.1,
                    ),
                  ),
                  // The last lines scroll clear of the floating bar.
                  const KuteSheetBarSpace(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// When [position]'s market ends: a 5 / 15 minute round's own end (its
/// slug carries the start), else the market's end date.
DateTime? polyPositionEnd(PolymarketPosition position) {
  final round =
      RegExp(r'-(5|15)m-(\d{10})$').firstMatch(position.eventSlug ?? '');
  if (round != null) {
    return DateTime.fromMillisecondsSinceEpoch(int.parse(round[2]!) * 1000,
            isUtc: true)
        .add(Duration(minutes: int.parse(round[1]!)));
  }
  return DateTime.tryParse(position.endDateStr ?? '');
}

class _PositionExpiry extends StatefulWidget {
  const _PositionExpiry(
      {required this.end,
      required this.resolved,
      this.quietBeforeEnd = false,
      this.ended = false,
      this.eventEnd,
      required this.endedLabel});
  final DateTime? end;
  final bool resolved;

  /// The market is over and waiting for its result (polyMarketHasEnded):
  /// the only way to the ended caption. A passed [end] alone never is.
  final bool ended;

  /// The event's own end. A market still trading past its own [end] (a
  /// first-round date, the runoff weeks away) says this one when it is
  /// later, and nothing otherwise.
  final DateTime? eventEnd;

  /// What an ended, not yet claimable position waits for.
  final String endedLabel;

  /// Say nothing until the end has passed (a game whose header shows its
  /// kickoff).
  final bool quietBeforeEnd;
  @override
  State<_PositionExpiry> createState() => _PositionExpiryState();
}

class _PositionExpiryState extends State<_PositionExpiry> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !widget.resolved && widget.end != null) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    var end = widget.end;
    // Past the market's own end but not over: the event's later end, or
    // nothing. Never "Ended" on a date alone.
    if (!widget.resolved && !widget.ended && end != null && !end.isAfter(now)) {
      final eventEnd = widget.eventEnd;
      end = eventEnd != null && eventEnd.isAfter(now) ? eventEnd : null;
    }
    final left = end?.difference(now);
    final String label;
    if (widget.resolved) {
      label = context.l10n.activitySettled;
    } else if (widget.ended) {
      label = widget.endedLabel;
    } else if (left == null) {
      return const SizedBox.shrink();
    } else if (widget.quietBeforeEnd) {
      return const SizedBox.shrink();
    } else {
      label = polyPositionEndsText(context.l10n, end!, now: now);
    }
    final c = context.colors;
    // A line, centred under the chance: no pill, no border, at the rows'
    // 15 in textSecondary so it reads at a glance; never cut, a long one at
    // a large text size shrinks instead.
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(label,
            key: const ValueKey('poly-position-expiry'),
            textAlign: TextAlign.center,
            maxLines: 1,
            style: polyPositionExpiryStyle(c)),
      ),
    );
  }
}

/// The open-position screen's "Ends …" line: 15 w600 in textSecondary
/// (founder, 10 November 2026, on 2.2.0 (101): "the end date should be
/// more clear"; it was 13 w500).
TextStyle polyPositionExpiryStyle(AppColorsExtension c) => TextStyle(
    color: c.textSecondary,
    fontSize: _kExpirySize.sp,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: _kExpiryHeight,
    fontFeatures: const [FontFeature.tabularFigures()]);

const double _kExpirySize = 15;
const double _kExpiryHeight = 1.3;

/// When an open position's market ends, as the line under its chance says
/// it, in the app's language and the phone's time zone (founder, 10
/// November 2026: "the end date should be more clear"): under an hour the
/// countdown ("Ends in 12:34"); later today or tomorrow the day in words
/// with the hour ("Ends today at 21:00", "Ends tomorrow at 09:00"); after
/// that the date with the hour ("Ends Dec 31, 21:00"), the year too when it
/// is not this one ("Ends Jan 5, 2027, 21:00"). It used to be a fixed
/// English "MMM d, HH:mm" or an "h:mm:ss" countdown under a day ("Ends in
/// 3:22:11"). Pure for the tests.
String polyPositionEndsText(AppLocalizations l10n, DateTime end,
    {required DateTime now}) {
  final left = end.difference(now);
  if (left < const Duration(hours: 1)) {
    final s = left.isNegative ? 0 : left.inSeconds;
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return l10n.predictEndsIn('$m:$sec');
  }
  final locale = l10n.localeName;
  final at = end.toLocal();
  final today = now.toLocal();
  final days = DateTime.utc(at.year, at.month, at.day)
      .difference(DateTime.utc(today.year, today.month, today.day))
      .inDays;
  final time = DateFormat.Hm(locale).format(at);
  if (days <= 0) return l10n.polyPosEndsTodayAt(time);
  if (days == 1) return l10n.polyPosEndsTomorrowAt(time);
  final date = at.year == today.year
      ? DateFormat.MMMd(locale).format(at)
      : DateFormat.yMMMd(locale).format(at);
  return l10n.betEndsDate('$date, $time');
}

/// The height of the "Ends …" line at the viewer's text size.
double _expiryLineHeight(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(_kExpirySize.sp) * _kExpiryHeight;
