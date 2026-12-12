import 'dart:async';

import 'package:kute/platform/web_image.dart' show WebImagesOn;
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/screens/shared/kute_side_panel.dart';
import 'package:kute/screens/shared/kute_desk_market.dart';
import 'package:kute/screens/shared/position_rows_card.dart'
    show PositionStatTile, positionTileValueStyle;
import 'package:kute/screens/home/components/kute_bar_trade_row.dart'
    show KuteBarTradePill;
import 'package:kute/screens/shared/kute_page_route.dart';
import 'package:kute/screens/shared/fitted_title.dart';
import 'package:kute/providers/unified_search_provider.dart' show SearchCategory;
import 'package:kute/screens/shared/kute_share_actions.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/helpers/formatters/polymarket_side_labels.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show
        polymarketActivePositionsProvider,
        PolymarketPosition,
        PolyPriceHistoryCache;
import 'package:kute/providers/polymarket_cost_basis_provider.dart'
    show polymarketPositionCostBasis;
import 'package:kute/providers/polymarket_sports_provider.dart'
    show sportsLiveProvider, SportsMatchUpdate;
import 'package:kute/providers/polymarket_provider.dart'
    show kCryptoPredictAssets, CryptoAssetConfig;
import 'package:kute/screens/polymarket/components/open_orders_sheet.dart'
    show PolyMarketOrders;
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart' show Order;
import 'package:kute/screens/polymarket/components/bet_slip_sheet.dart';
import 'package:kute/screens/polymarket/components/bet_slip_in_place.dart';
import 'package:kute/screens/polymarket/components/crypto_round_card.dart'
    show CryptoRoundHeroCard, CryptoRoundDeskSlot, CryptoRoundDeskColumn;
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/screens/portfolio/components/position_rows.dart'
    show PolyPositionHeldLine, PolyPositionRow, PortfolioCardList;
import 'package:kute/screens/share/send_pick_session.dart';
import 'package:kute/screens/polymarket/components/market_chart.dart';
import 'package:kute/screens/polymarket/components/poly_chart_history.dart';
import 'package:kute/screens/polymarket/components/poly_market_stats.dart';
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/screens/polymarket/components/price_format.dart';
import 'package:kute/screens/polymarket/components/outcome_leading.dart';
import 'package:kute/screens/polymarket/components/poly_crest_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:kute/platform/web_image_proxy.dart' show WebImageProxy;
import 'package:kute/helpers/polymarket_artwork.dart' show polymarketArtworkUrl;
import 'package:kute/screens/polymarket/components/poly_livestream_host.dart';
import 'package:kute/providers/polymarket_game_lines_provider.dart';
import 'package:kute/services/polymarket/crypto_round.dart';
import 'package:kute/services/polymarket/current_round.dart'
    show polyRoundWindowReaderProvider;
import 'package:kute/screens/polymarket/components/round_window_label.dart'
    show polyRoundClock;
import 'package:kute/screens/shared/message_display.dart'
    show showMessageSnackBar;
import 'package:kute/services/polymarket/event_trading_over.dart';
import 'package:kute/services/polymarket/market_display_title.dart';
import 'package:kute/screens/polymarket/components/fast_bet_scope.dart';
import 'package:kute/services/polymarket/fast_bet_window.dart';
import 'package:kute/services/polymarket/live_game/game_sides.dart'
    show gameShortSideNames;
import 'package:kute/providers/polymarket_tweet_count_provider.dart';
import 'package:kute/screens/polymarket/components/game_chart_section.dart';
import 'package:kute/screens/polymarket/components/game_header.dart';
import 'package:kute/screens/polymarket/components/exact_score_list.dart';
import 'package:kute/screens/polymarket/components/special_event_section.dart';
import 'package:kute/services/polymarket/thin_history.dart';
import 'package:kute/services/polymarket/shown_price.dart';
import 'package:kute/screens/polymarket/components/game_winner_lines.dart';
import 'package:kute/screens/polymarket/components/game_more_markets.dart';
import 'package:kute/screens/polymarket/components/game_side_button.dart';
import 'package:kute/screens/polymarket/components/line_ladder.dart';
import 'package:kute/screens/polymarket/components/poly_browse_bar.dart'
    show PolyAutoScrollRow;
import 'package:kute/screens/shared/kute_pill_tabs.dart' show KutePill;
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/poly_watch_star.dart';
import 'package:kute/screens/shared/kute_motion.dart';
import 'package:kute/theme/kute_motion.dart' show KuteMotion;
import 'package:kute/screens/polymarket/polymarket_screen.dart'
    show CryptoPredictBanner;

import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/rolling_number_text.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/screens/polymarket/components/round_heartbeat.dart';
import 'package:kute/services/haptic_gates.dart';
import 'package:kute/services/kute_haptics.dart';
import 'package:kute/services/venue_analytics.dart';
import 'package:kute/services/tracking_service.dart';

/// `"<Team> vs <Team>"` / `"<Team> vs. <Team>"` inside a sub-market name.
/// Hoisted out of [_MarketDetailSheetState._sideLabelsFor], which runs once
/// per legend row: a 50-market sports event was recompiling this (and the
/// one below) 100 times per rebuild of the list.
final _kNameVersusRegex = RegExp(r'\svs\.?\s', caseSensitive: false);

/// Structured sub-market names (Over/Under, spread, parenthesised line)
/// that must NOT take the two team names as their side labels.
final _kNameStructuredRegex =
    RegExp(r'o\s*/\s*u|over|under|spread|\(', caseSensitive: false);

/// Sub-market grouping regexes for the outcome legend, hoisted for the same
/// reason as the two above.
final _kGroupTotalsRegex = RegExp(r'o\s*/\s*u|over\s*/\s*under|\bover\b');
final _kGroupDigitRegex = RegExp(r'\d');
final _kGroupSpreadRegex = RegExp(r'\([+-]\s*\d');

/// Regex matching 5-min Up/Down crypto market slugs, e.g.
/// `btc-updown-5m-1715250300`. Capture group 1 is the lowercase asset.
final _kFiveMinSlugRegex = RegExp(r'^(\w+)-updown-5m(?:-|$)');

/// Resolves the matching `CryptoAssetConfig` (BTC/ETH/SOL/XRP) for a
/// 5-min event. Inspects the slug first (`btc-updown-5m-...`), then
/// falls back to the title (`BTC Up or Down`) and finally to BTC if
/// nothing matches so the banner always renders something live.
CryptoAssetConfig _resolveCryptoConfig(PolymarketEvent event) {
  String? sym;
  final match = _kFiveMinSlugRegex.firstMatch(event.slug);
  if (match != null) sym = match.group(1)?.toUpperCase();
  // A round of any length names its coin in its slug (the hourly rounds by
  // name: `ethereum-up-or-down-…`).
  if (sym == null) {
    final round = polyCryptoRoundOf(event.slug, endDate: event.endDate);
    if (round != null) sym = polyRoundTicker(round.asset);
  }
  sym ??= () {
    final upper = event.title.toUpperCase();
    for (final cfg in kCryptoPredictAssets) {
      if (upper.contains(cfg.asset)) return cfg.asset;
    }
    return null;
  }();
  if (sym != null) {
    for (final cfg in kCryptoPredictAssets) {
      if (cfg.asset == sym) return cfg;
    }
  }
  return kCryptoPredictAssets.first;
}

// Unified Polymarket palette: saturated green/red used across charts,
// legend dots, CTAs and badges so the Predictions surface reads as one
// design system. Was previously a pastel `#47C97A` / `#FF6565` pair
// that looked weak against polymarket.com's saturated reference.
const Color _kPolyGreen = AppColors.marketUp;
const Color _kPolyRed = AppColors.marketDown;
const Color _kPolyPurple = Color(0xFF3B82F6);

// A chance as the whole sheet writes it: the shared rule of
// price_format.dart (one decimal at most, "<1%" / ">99%" at the ends).
String _formatPctShort(double price) => formatPolyChance(price);

String _formatVolume(WidgetRef ref, double value) {
  if (value >= 1e9) {
    return '${formatDollars(value / 1e9, decimalDigits: 1)}B';
  }
  if (value >= 1e6) {
    return '${formatDollars(value / 1e6, decimalDigits: 1)}M';
  }
  if (value >= 1e3) {
    return '${formatDollars(value / 1e3, decimalDigits: 1)}K';
  }
  return formatDollars(value, decimalDigits: 0);
}

String _formatEndsIn(BuildContext context, DateTime? end) {
  if (end == null) return context.l10n.betTbd;
  final diff = end.difference(DateTime.now());
  if (diff.isNegative) return context.l10n.betClosed;
  if (diff.inDays >= 365) {
    final y = (diff.inDays / 365).floor();
    return '${y}y';
  }
  if (diff.inDays >= 30) {
    final m = (diff.inDays / 30).floor();
    return '${m}mo';
  }
  if (diff.inDays >= 1) return '${diff.inDays}d';
  if (diff.inHours >= 1) return '${diff.inHours}h';
  if (diff.inMinutes >= 1) return '${diff.inMinutes}m';
  return context.l10n.betNow;
}

class MarketDetailSheet extends ConsumerStatefulWidget {
  final PolymarketEvent event;
  final VoidCallback? onDeposit;
  final String? ledgerWalletId;

  /// Surface the market was opened from (feed_card | search | hot_events |
  /// group_landing | ledger | ...). Analytics only; carried into the bet
  /// slip so polymarket_bet_placed.entry_source keeps the original entry.
  final String source;

  /// SEND MODE (screens/share/send_pick_session.dart): the page opened
  /// from Send's market search. Its slips run in send mode (their primary
  /// sends the pick, nothing is placed) and the page says so at the top;
  /// its round Sal button still shares the market. Null: the ordinary
  /// page.
  final SendPickSession? sendPick;

  /// EXPANDED: the slip a browse card's button opened (Yes / No, a team),
  /// shown in the page's side panel from the first frame
  /// ([BetSlipSheet.presentOnPage]); null: the panel's own quiet open.
  final BetSlipSheet? initialSlip;

  const MarketDetailSheet({
    super.key,
    required this.event,
    this.onDeposit,
    this.ledgerWalletId,
    this.source = 'unknown',
    this.sendPick,
    this.initialSlip,
  });

  static const routeName = 'polymarket-market-detail-sheet';

  static void show(
    BuildContext context, {
    required PolymarketEvent event,
    VoidCallback? onDeposit,
    String? ledgerWalletId,
    String source = 'unknown',
    SendPickSession? sendPick,
    BetSlipSheet? initialSlip,
  }) {
    // A card's button opening the page with its slip ([initialSlip]) counts
    // the slip it opened, as it always has, and no view besides.
    if (initialSlip == null) {
      trackViewed(event, source: source, ledgerWalletId: ledgerWalletId);
    }
    // Drop the active focus before we push the detail route. The
    // predictions search field stays focused when the route pushes,
    // so when the user closes the detail sheet the keyboard
    // immediately re-opens for the still-focused TextField — reads
    // as "the search is strange after tapping an event". Explicitly
    // unfocusing here means the field is dormant when the user
    // returns; they re-tap if they want to keep searching.
    FocusManager.instance.primaryFocus?.unfocus();
    // 5-min Up/Down crypto markets get a dedicated detail sheet that
    // reuses the same `CryptoPredictBanner` rendered on the list, so
    // the user lands on the same live price + countdown + Up/Down
    // CTAs they tapped — not the generic binary detail UI. That sheet
    // draws the five-minute round in play of the app's own assets and
    // nothing else, so every other Up/Down market (15 minutes, an hour,
    // four hours, a day, another asset) opens below as the market it is.
    // In send mode every market opens as its page, whose slip sends.
    if (sendPick == null &&
        polyOpensRoundSheet(
            event.slug, [for (final c in kCryptoPredictAssets) c.asset])) {
      FiveMinMarketDetailSheet.show(
        context,
        event: event,
        onDeposit: onDeposit,
        ledgerWalletId: ledgerWalletId,
        initialSlip: initialSlip,
      );
      return;
    }
    _prefetchChart(event);
    // Skip the slide-up transition entirely when the OS asks to reduce
    // motion (the route still appears, just without the animated slide).
    Navigator.of(context, rootNavigator: true).push(
      // The detail sheet's rise (kute_page_route.dart): the settle easing
      // with the 0.97 → 1 scale, down on the close easing.
      KuteSheetPageRoute(
        settings: const RouteSettings(name: routeName),
        barrierColor: Colors.black.withValues(alpha: 0.4),
        // Two panes of its own on a wide window.
        form: false,
        builder: (_) => FastBetScope(
          active: ledgerWalletId == null && polyIsFastBetRound(event.slug),
          child: MarketDetailSheet(
            event: event,
            onDeposit: onDeposit,
            ledgerWalletId: ledgerWalletId,
            source: source,
            sendPick: ledgerWalletId == null ? sendPick : null,
            initialSlip: initialSlip,
          ),
        ),
      ),
    );
  }

  /// The one market-view event, polymarket_viewed: fired by [show], and
  /// by a surface that brings an [event]'s sheet already open back into
  /// view (a position's "View market" popping back to it).
  static void trackViewed(PolymarketEvent event,
      {required String source, String? ledgerWalletId}) {
    // Single market-view event (consolidated). Enriched with category +
    // liquidity bucket + outcome-count bucket so the predictions funnel
    // and cohort dashboards can split market traffic by vertical and
    // depth — previously this was a second raw `prediction_market_viewed`
    // event firing alongside the bare one, splitting the metric.
    VenueAnalytics.rememberPolymarketEvent(event);
    TrackingService.polymarketViewed(
      marketId: event.id,
      category: event.category,
      liquidityUsd: event.liquidity,
      outcomeCount: event.outcomes.length,
      source: source,
      eventSlug: event.slug,
      // One outcome opened as its own screen is titled by the outcome:
      // the parent event's title is the one on record for it.
      eventTitle: event.isSyntheticBinary ? null : event.title,
      extra: {
        'entry_source': source,
        'wallet_kind': ledgerWalletId == null ? 'hot' : 'ledger',
      },
    );
  }

  /// The event sheets on screen, the newest last: each one's event slug
  /// and route. A single outcome drilled into as its own Yes / No screen
  /// is left out: it is not the event's sheet.
  static final List<({String slug, Route<dynamic> route})> _onScreen = [];

  /// The newest sheet of the event [slug] still on screen, or null: a
  /// position of that event opening "View market" pops back to it rather
  /// than stacking a second copy.
  static Route<dynamic>? openRouteFor(String slug) {
    if (slug.isEmpty) return null;
    for (final open in _onScreen.reversed) {
      if (open.slug == slug && open.route.isActive) return open.route;
    }
    return null;
  }

  /// Starts the history read of the chart [event]'s sheet opens on, for a
  /// card a finger has just come down on (before the tap is known): the
  /// read the sheet makes anyway, started up to a press-timeout earlier.
  /// Nothing for a five-minute round, whose sheet has its own chart.
  static void prefetch(PolymarketEvent event) {
    if (polyOpensRoundSheet(
        event.slug, [for (final c in kCryptoPredictAssets) c.asset])) {
      return;
    }
    _prefetchChart(event);
  }

  /// Starts the chart's history read for the lines the sheet will draw
  /// (the Yes line of a binary market, else the leading outcomes), so it
  /// overlaps the slide-in. See [MarketChart.prefetch].
  static void _prefetchChart(PolymarketEvent event) {
    final List<String?> tokens;
    DateTime? gameStart;
    if (event.isBinary) {
      tokens = [event.yesTokenId];
    } else if (event.outcomes.length > 3 &&
        (event.gameId != null || event.metadataGameId != null)) {
      // A game with many markets charts its winner market (never its most
      // likely markets), laid out from the event the card already has.
      tokens = [
        for (final line in polyGameWinnerLines(
          event: event,
          sportsTeams: polySportsTeams(event, const []),
          lines: PolyGameLines.fromEvent(event),
          drawLabel: '',
        ))
          line.tokenId
      ];
      // A game in play opens on the range that holds it.
      if (event.isInPlay) gameStart = event.gameStart ?? event.kickoff;
    } else {
      final sorted = [...event.outcomes]
        ..sort((a, b) => b.price.compareTo(a.price));
      tokens = [
        for (final o in sorted)
          if (o.tokenId != null && o.tokenId!.isNotEmpty) o.tokenId
      ];
    }
    if (tokens.isEmpty) return;
    // A young market is read straight at a grain that can draw it.
    final opened = polyChartOpenedAt(event);
    for (final t in tokens) {
      if (t != null) PolyPriceHistoryCache.noteOpened(t, opened);
    }
    MarketChart.prefetch(
      tokens,
      gameStart: gameStart,
      inPlay: event.isInPlay,
      openedAt: opened,
      shortMarket: RegExp(r'-(5|15)m-').hasMatch(event.slug),
      resolved: polyTradingOver(event, inPlay: event.isInPlay),
    );
  }

  @override
  ConsumerState<MarketDetailSheet> createState() => _MarketDetailSheetState();
}

class _MarketDetailSheetState extends ConsumerState<MarketDetailSheet>
    with PolyLivestreamHost<MarketDetailSheet> {
  // Market (chart) vs Livestream: [PolyLivestreamHost], only relevant when
  // the event has a watchable Twitch/YouTube broadcast
  // (`event.hasLivestream`).
  @override
  PolymarketEvent get streamEvent => event;
  @override
  String get streamEntrySource => widget.source;
  @override
  String get streamSurface => 'market_detail';

  /// Team crests lazily fetched by slug when the event arrived without them
  /// (search-opened events lose `teams`). Populated in [build].
  List<PolymarketTeam> _fetchedTeams = const [];

  /// The chart's height: the Investing market chart's plot over the time
  /// axis ([polyMarketChartHeight]), the same for every market, event and
  /// game, and never grown to fill the screen (founder, 4 November 2026).
  ///
  /// WIDE (EXPANDED): the chart has the left pane and about half the
  /// window's height, at least 380 (founder, 24 November 2026: "showing
  /// the graphs on the left with the interfaces on the right").
  ///
  /// The market desk at rest (kute_desk_market.dart): the hero, as tall as
  /// the window allows over the fold: the window less the header, the
  /// figure over the chart, its interval row and the bottom gutter, at
  /// least 420.
  double get _chartHeight =>
      kuteMarketFormFactor(context) == KuteFormFactor.expanded
      ? kuteDeskChartHeight(MediaQuery.sizeOf(context).height,
          around: _deskHeaderHeight + (_isGameSheet ? 300 : 236))
      : polyMarketChartHeight();

  /// The page header's height on EXPANDED, measured: the right column's
  /// first button stands on the line the figure under it starts on.
  double _deskHeaderHeight = 56;

  void _onDeskHeaderHeight(double h) {
    if (!mounted || h == _deskHeaderHeight) return;
    setState(() => _deskHeaderHeight = h);
  }

  /// The event as this sheet lists it: [MarketDetailSheet.event], with any
  /// placeholder outcome the user holds listed again
  /// ([PolymarketEvent.withHeldOutcomes]); an outcome held is never hidden.
  PolymarketEvent get event {
    final base = widget.event;
    if (base.hiddenOutcomes.isEmpty) return base;
    // The positions are kept in a field by a listener (initState), never
    // read here: this getter also runs inside live-price selectors, where
    // Riverpod forbids touching another provider.
    final held = _heldPositions;
    if (!identical(base, _heldMemoBase) || !identical(held, _heldMemoHeld)) {
      _heldMemoBase = base;
      _heldMemoHeld = held;
      _heldMemo = base.withHeldOutcomes({
        for (final p in held)
          if (p.tokenId != null && p.tokenId!.isNotEmpty) p.tokenId!,
      });
    }
    return _heldMemo!;
  }

  PolymarketEvent? _heldMemoBase;
  List<PolymarketPosition>? _heldMemoHeld;
  PolymarketEvent? _heldMemo;
  List<PolymarketPosition> _heldPositions = const [];

  List<String> _subscribedTokenIds = [];

  /// Live-feed hold — the sheet can open OUTSIDE the Predictions tab
  /// (global search, deep links) where the shell has the CLOB stream
  /// paused; acquire()/release() keeps it live while up.
  LivePriceNotifier? _livePrices;

  @override
  void initState() {
    super.initState();
    // The held positions for [event], followed here so the getter never
    // reads a provider (it runs inside selectors too).
    var listening = false;
    ref.listenManual<List<PolymarketPosition>>(
        polymarketActivePositionsProvider, (_, next) {
      if (!listening || !mounted) {
        _heldPositions = next;
        return;
      }
      setState(() => _heldPositions = next);
    }, fireImmediately: true);
    listening = true;
    // acquire() BEFORE addTokens so the tokens subscribe on the revived
    // socket; paired release() in dispose.
    _livePrices = ref.read(livePriceProvider.notifier);
    _livePrices!.acquire();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _subscribedTokenIds = event.outcomes
          .where((o) => o.tokenId != null && o.tokenId!.isNotEmpty)
          .map((o) => o.tokenId!)
          .toList();
      if (_subscribedTokenIds.isNotEmpty) {
        _livePrices?.addTokens(_subscribedTokenIds);
      }
      _listenForOddsTicks();
      // A match's sheet keeps the live score feed open (it may be opened
      // from search or a deep link, where nothing else joined it).
      if (!event.isSyntheticBinary &&
          (event.gameId != null || event.metadataGameId != null)) {
        ref.read(sportsLiveProvider.notifier).connect();
      }
    });
    // A card's button opened this page with its slip (EXPANDED): the
    // slip, already counted, into the side panel ahead of the panel's own
    // quiet open (which then finds it full).
    final slip = widget.initialSlip;
    if (slip != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) BetSlipSheet.presentOnPage(_slipContext, slip);
      });
    }
  }

  /// Odds ticks: the lightest haptic when the live price of the market on
  /// this sheet moves a point, at most one a second ([OddsTickGate]).
  /// Only here, on the open sheet; lists never tick. The market it
  /// follows is Yes on a binary market, else the favourite as the sheet
  /// opened.
  final OddsTickGate _oddsTicks = OddsTickGate();

  void _listenForOddsTicks() {
    final PolymarketOutcome? watched;
    if (event.isBinary) {
      watched = event.outcomes
          .where((o) => o.name.toLowerCase() == 'yes')
          .firstOrNull;
    } else {
      PolymarketOutcome? top;
      for (final o in event.outcomes) {
        if (o.tokenId == null || o.tokenId!.isEmpty) continue;
        if (top == null || o.price > top.price) top = o;
      }
      watched = top;
    }
    final token = watched?.tokenId;
    if (token == null || token.isEmpty) return;
    ref.listenManual<double?>(
      livePriceProvider.select((s) => s.prices[token]),
      (_, price) {
        if (price == null || !mounted) return;
        if (_oddsTicks.onPrice(price, DateTime.now().millisecondsSinceEpoch)) {
          KuteHaptics.play(KuteHaptic.oddsTick);
        }
      },
      fireImmediately: true,
    );
  }

  /// This sheet's place in [MarketDetailSheet._onScreen], once its route
  /// is known.
  ({String slug, Route<dynamic> route})? _onScreenEntry;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (_onScreenEntry == null &&
        route != null &&
        !widget.event.isSyntheticBinary &&
        widget.event.slug.isNotEmpty) {
      _onScreenEntry = (slug: widget.event.slug, route: route);
      MarketDetailSheet._onScreen.add(_onScreenEntry!);
    }
  }

  /// Repaints the bar when a round on screen reaches its cutoff, so it
  /// turns read-only then ([_buildTradeBar]).
  Timer? _roundCutoffTimer;

  @override
  void dispose() {
    _roundCutoffTimer?.cancel();
    final entry = _onScreenEntry;
    if (entry != null) MarketDetailSheet._onScreen.remove(entry);
    // Release the live-feed hold exactly once (nulled to guard a double
    // dispose from decrementing another surface's hold).
    _livePrices?.release();
    _livePrices = null;
    _subscribedTokenIds = [];
    super.dispose();
  }

  /// Resolves the freshest known price for [tokenId]: live WebSocket
  /// price if we've received any tick, otherwise the static price
  /// from the event payload. Lets the hero number, the split bar, and
  /// the sticky CTA cents all tick up/down with the order book in
  /// real time without waiting for a swipe-refresh.
  /// [ref] is the ref of the SMALLEST widget that shows this number — a
  /// leaf Consumer, not the sheet — so a tick repaints that number alone.
  /// `select` narrows further: only a real change to THIS token's price
  /// counts, not every LivePriceState emission (the notifier also republishes
  /// `updatedAtMs` for every other subscribed token on the feed).
  /// Use this only where the number of tokens is BOUNDED (the Yes/No pair,
  /// the chart's handful of lines). Each call opens its own selector
  /// subscription, so the per-outcome paths read [_livePriceMap] once and
  /// index it with [_priceOf] instead.
  /// A list row's name without the event's fixture in front of it
  /// ([polyStripEventPrefix]): the header already names the teams.
  String _rowName(PolymarketOutcome o) =>
      polyStripEventPrefix(o.name, event.title);

  /// The chance a list row shows for [o] ([polyShownChanceOf]): null when
  /// its book is wider than 10¢ and has never traded ("—").
  double? _shownChanceFor(WidgetRef ref, PolymarketOutcome o) {
    final token = o.tokenId ?? '';
    final live = ref.watch(livePriceProvider.select(
        (s) => (s.prices[token], s.unpriced.contains(token))));
    return polyShownChanceOf({if (live.$1 != null) token: live.$1!},
        {if (live.$2) token}, o);
  }

  double _livePriceFor(WidgetRef ref, String? tokenId, double fallback) {
    if (tokenId == null || tokenId.isEmpty) return fallback;
    final live = ref.watch(livePriceProvider.select((s) => s.prices[tokenId]));
    return live ?? fallback;
  }

  /// The whole live-price map, watched ONCE per consumer build — for the
  /// paths that need every outcome's price (the bettable filter, the leader
  /// and winner sorts). Those call sites are O(n), and the sorts O(n log n),
  /// so reaching for [_livePriceFor] there would open a subscription per
  /// comparison.
  Map<String, double> _livePriceMap(WidgetRef ref) =>
      ref.watch(livePriceProvider.select((s) => s.prices));

  double _priceOf(
      Map<String, double> prices, String? tokenId, double fallback) {
    if (tokenId == null || tokenId.isEmpty) return fallback;
    return prices[tokenId] ?? fallback;
  }

  double _liveYesPrice(WidgetRef ref) {
    if (event.isBinary) {
      final yes = event.outcomes
          .where((o) => o.name.toLowerCase() == 'yes')
          .firstOrNull;
      return _livePriceFor(ref, yes?.tokenId, event.yesPrice);
    }
    return event.yesPrice;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // Honour the OS "Reduce Motion" setting: gate decorative/transition
    // animations (chart resize, expander cross-fades, chevron rotations,
    // toggle slide) on it. Essential motion (chart price updates, loading
    // spinners, live LIVE chip) stays untouched.
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    // A holding in a placeholder outcome lists it again ([event]).
    if (widget.event.hiddenOutcomes.isNotEmpty) {
      ref.watch(polymarketActivePositionsProvider);
    }
    // Backfill team crests for events that arrived without them (the search
    // path drops `teams`) so the vs-header logos work everywhere, not just on
    // browse-opened events. Gate on `gameId != null` (an actual match) so
    // opening a crypto/politics/binary market doesn't fire a `fetchEventTeams`
    // HTTP call that can never produce teams — mirrors the card path.
    _fetchedTeams = polyFetchedTeams(ref, event);
    final watching = watchingStream;
    // While another route (the bet slip, an outcome's own sheet) covers
    // this one, the stream plays on in the mini player; it comes back here
    // when this sheet is on top again.
    // A sheet being closed is no longer active: its stream stops with it.
    syncStreamHandoff(context);
    final bar = _barContext();
    // WIDE LAYOUTS (platform/kute_layout.dart): a phone as it was; MEDIUM
    // the same column centred; EXPANDED the page on the left with its
    // right column, the bet slip's side panel in the column's place once
    // an outcome is clicked (kute_desk_market.dart).
    // A browser too narrow for the desk keeps the MEDIUM page.
    final form = kuteMarketFormFactor(context);
    final expanded = form == KuteFormFactor.expanded;
    // EXPANDED: the chart takes the whole left side; the outcomes, the
    // board and Rules under it keep a readable width at its left.
    Widget capped(Widget sliver) => expanded
        ? SliverConstrainedCrossAxis(
            maxExtent: kuteDeskListMaxWidth, sliver: sliver)
        : sliver;
    final page = Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (expanded)
                KuteDeskMeasure(
                    onHeight: _onDeskHeaderHeight,
                    child: _buildHeader(c, bar))
              else
                _buildHeader(c, bar),
              // Send mode says it at the top (send_pick_session.dart).
              if (widget.sendPick case final send?)
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 6.h),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SendPickChip(session: send),
                  ),
                ),
              Expanded(
                // Slivers, so a long outcome list ("More markets" of a game
                // with 300 markets) builds only the rows in view.
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 0),
                      sliver: SliverMainAxisGroup(slivers: [
                        SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Watch and bet: the stream at the top, then the
                              // market; the Buy buttons stay at the bottom.
                              if (watching) ...[
                                buildMediaToggle(c),
                                SizedBox(height: 14.h),
                                buildWatchPlayer(c),
                                SizedBox(height: 18.h),
                              ],
                              _buildHeroCard(c),
                              SizedBox(height: 20.h),
                              if (event.hasLivestream && !watching) ...[
                                buildMediaToggle(c),
                                SizedBox(height: 14.h),
                              ],
                              if (!watching)
                                // The chart gets its OWN Consumer. It reads
                                // the CLOB trade stream and the live-price
                                // pin, both of which tick several times a
                                // second; watching them from the sheet's
                                // build() rebuilt the whole 2.8k-line
                                // subtree on every tick, which is what made
                                // scrolling stutter. Now a tick rebuilds the
                                // chart and nothing else.
                                Consumer(builder: (context, chartRef, _) {
                                  final chartWidget = _buildChartBody(chartRef);
                                  if (chartWidget == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    child: AnimatedSize(
                                      duration: reduceMotion
                                          ? Duration.zero
                                          : const Duration(milliseconds: 240),
                                      curve: Curves.easeOutCubic,
                                      alignment: Alignment.topCenter,
                                      // A match adds its event markers to the
                                      // chart and its momentum strip under it.
                                      child: _gameChartSection(chartWidget),
                                    ),
                                  );
                                }),
                              // Sal's one quiet door on this screen, under
                              // the chart and its window: "Why is it
                              // moving?", only for a game in play or a big
                              // move in the odds (calm, nothing). Rules and
                              // resolution keep their own row below. Own
                              // Consumer: the live score feed is read for
                              // this alone.
                              // (The "Why is it moving?" row is gone:
                              // that question is the first Ask Sal chip
                              // in the bar's Sal sheet; founder, 31
                              // October 2026.)
                              // Count markets: the running tally, refreshed
                              // while open.
                              if (event.tweetCount != null)
                                Consumer(
                                  builder: (context, countRef, _) =>
                                      _buildTweetCounter(countRef, c),
                                ),
                              // EXPANDED: the market's figures under the
                              // chart, one row of stat squares (founder,
                              // 25 November 2026: what is acted on in the
                              // right column, the numbers under the chart).
                              if (expanded) _buildDeskFigures(c),
                            ],
                          ),
                        ),
                        // A US election event drawn: its state map ("Build
                        // your map", one market per state) or its races
                        // split by party, above its outcomes; nothing for
                        // any other event (special_event_section.dart).
                        // Send mode's bar brings the outcomes up to here.
                        if (!event.isBinary && !expanded)
                          SliverToBoxAdapter(
                              child: SizedBox(key: _outcomesAnchor)),
                        if (!event.isBinary)
                          capped(PolySpecialEventSection.sliver(event,
                              onPickOutcome: _openCandidateDetail)),
                        // Own Consumer, returning slivers: it rebuilds when
                        // the order of the outcomes changes; a price tick
                        // repaints the one row (or board button) it moved.
                        // A game shows its main lines as a board and the
                        // rest of its markets under "More markets"; any
                        // other event with many outcomes keeps the one
                        // outcome list. A Yes/No market has neither: its two
                        // buttons below carry both chances.
                        // EXPANDED: they are the right column's
                        // ([_buildDeskColumn]).
                        if (!event.isBinary && !expanded) _outcomeSlivers(c),
                        // EXPANDED: Rules is a card of the right column
                        // ([_buildDeskColumn]).
                        if (!expanded)
                          capped(SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // This market's resting orders (a limit
                                // set on Advanced), each with its Cancel.
                                PolyMarketOrders(
                                    here: _orderHere,
                                    top: event.isBinary ? 12.h : 24.h),
                                SizedBox(height: event.isBinary ? 12.h : 24.h),
                                _buildRulesRow(),
                                SizedBox(height: 24.h),
                              ],
                            ),
                          )),
                      ]),
                    ),
                    // The last rows (the outcomes, Rules) scroll clear of
                    // the floating bar (kute_bar_context.dart) and of the
                    // home indicator: nothing is pinned under the list.
                    SliverToBoxAdapter(
                      child: SizedBox(
                          height: kuteBarScrollClearance.h +
                              MediaQuery.viewPaddingOf(context).bottom),
                    ),
                  ],
                ),
              ),
              _buildTradeBar(bar, inPlace: expanded),
            ],
          );
    return Scaffold(
      backgroundColor: context.isDark
          ? context.colors.gradientBottom
          : context.colors.background,
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: PlatformSafeArea(
          child: BetSlipInPlaceHost(
            active: expanded,
            defaultOpener: _openDefaultSlip,
            // The trade row's round Sal button (an event's "Send to a
            // friend"): the market sent at once, as on a phone.
            share: widget.sendPick == null
                ? KuteBarShare(barContext: bar)
                : null,
            child: KeyedSubtree(
              key: _slipContextKey,
              child: switch (form) {
                KuteFormFactor.compact => page,
                KuteFormFactor.medium => kuteWideColumn(page),
                // The market desk (kute_desk_market.dart): the page and its
                // right column at rest, the slip's side panel in the
                // column's place once an outcome is clicked.
                KuteFormFactor.expanded => Builder(
                    builder: (hostContext) => KuteDeskMarket(
                      open: BetSlipInPlaceHost.isOpenOf(hostContext),
                      gap: kuteDeskGutter - 20,
                      left: Padding(
                        padding:
                            const EdgeInsets.only(left: kuteDeskGutter - 20),
                        child: page,
                      ),
                      column: _buildDeskColumn(c),
                      panel: KuteWideSlipPane(
                          holds: _holdsHere, ordersHere: _orderHere),
                    ),
                  ),
              },
            ),
          ),
        ),
      ),
    );
  }

  /// The slip's host (bet_slip_in_place.dart) and a context under it, the
  /// one every slip door on this page opens from: on EXPANDED the slip
  /// goes to the right pane.
  final GlobalKey _slipContextKey = GlobalKey();
  BuildContext get _slipContext => _slipContextKey.currentContext ?? context;

  /// The slip in the right pane takes the page's taps (EXPANDED).
  bool get _slipInPlace =>
      _slipContextKey.currentContext != null &&
      BetSlipInPlaceHost.maybeOf(_slipContextKey.currentContext!) != null;

  /// A resting order of this account on one of this market's outcomes
  /// (hot wallet only: a Ledger sheet shares the market, not the account).
  bool _orderHere(Order order) {
    if (widget.ledgerWalletId != null || order.assetId.isEmpty) return false;
    for (final o in event.outcomes) {
      if (o.tokenId == order.assetId || o.noTokenId == order.assetId) {
        return true;
      }
    }
    return false;
  }

  /// A position held in this market: one of its outcomes' tokens, or of
  /// its event (never a candidate's page's siblings).
  bool _holdsHere(PolymarketPosition p) {
    final token = p.tokenId;
    if (token != null && token.isNotEmpty) {
      for (final o in event.outcomes) {
        if (o.tokenId == token || o.noTokenId == token) return true;
      }
    }
    return !event.isSyntheticBinary &&
        event.slug.isNotEmpty &&
        p.eventSlug == event.slug;
  }

  /// The pane's slip as the page opens (bet_slip_in_place.dart): the
  /// market on screen as its first button opens it, quietly. [side] 1 is
  /// the second side (No, the other team). A Yes / No market on Yes; a
  /// three-way match on its first team; any other event on its leading
  /// outcome's Yes.
  void _openDefaultSlip(int side) {
    if (!mounted) return;
    if (event.isBinary) {
      _openBetSlip(side == 1 ? 'no' : 'yes', quiet: true);
      return;
    }
    final wdl = _detectWDLOutcomes();
    if (wdl != null) {
      final colors = _wdlLineColors(wdl);
      _openThreeWaySlip(wdl, side == 1 ? 2 : 0, quiet: true, lineColors: {
        if (wdl.teamA.tokenId case final t?) t: colors.teamA,
        if (wdl.draw.tokenId case final t?) t: colors.draw,
        if (wdl.teamB.tokenId case final t?) t: colors.teamB,
      });
      return;
    }
    final prices = ref.read(livePriceProvider).prices;
    // A game opens on its winner market (never a prop that happens to be
    // priced higher); any other event on its leading outcome.
    final winner = [
      for (final o in event.outcomes)
        if (_kNameVersusRegex.hasMatch(o.name) &&
            !_kNameStructuredRegex.hasMatch(o.name))
          o,
    ];
    PolymarketOutcome? lead;
    var leadPrice = -1.0;
    for (final o in winner.isNotEmpty ? winner : event.outcomes) {
      final token = o.tokenId;
      if (token == null || token.isEmpty) continue;
      final price = prices[token] ?? o.price;
      if (price > leadPrice) {
        lead = o;
        leadPrice = price;
      }
    }
    if (lead == null) return;
    if (!lead.hasYesNo) {
      _openBetSlip(lead.name.toLowerCase(), quiet: true);
      return;
    }
    final labels = _sideLabelsFor(lead.name);
    _openLineBetSlip(lead,
        second: side == 1,
        pos: labels.pos,
        neg: labels.neg,
        colors: [_listLineColors[lead.tokenId], null]);
  }

  /// The outcome list's chart colours by token, as it last built: the
  /// pane's first slip wears its outcome's line as a tap on its row does.
  Map<String, Color> _listLineColors = const {};

  /// The page's Sal context (Send to a friend), held by the scope around
  /// the close button while the page is up (founder, 4 November 2026: no
  /// Send to a friend in the header or beside the figure; "it must be a
  /// floating button"). One prediction's Yes / No row covers it with the
  /// trade row, whose round Sal button carries it ([_buildTradeBar]); an
  /// event or a game, with no pair, shows it as the floating Sal pill,
  /// "Send to a friend", folding into that same round button while the
  /// page scrolls down (kute_shell_bar.dart). Either sends the market at
  /// once (kute_share_actions.dart); a prediction is sent from its slip.
  ///
  /// A candidate opened as its own Yes / No page (the ↑76,000 row of an
  /// event, [_openCandidateDetail]) shares that market alone, its card and
  /// its link, by the candidate's name on the event (founder, 7 November
  /// 2026: "sharing here should be just the yes or no. only here is the
  /// full market"); the event's page shares the whole event.
  ///
  /// SEND MODE never offers the look-only link (send_pick_session.dart):
  /// an event's bar says "Pick an outcome · You're buying it for Ana", a
  /// tap bringing the outcomes into view; a Yes / No page's trade row
  /// sends ([_buildTradeBar]).
  KuteBarContext _barContext() {
    if (widget.sendPick case final send?) {
      return sendPickInfoBar(
        context,
        send,
        onTap: _showOutcomes,
        category: SearchCategory.predictions,
        searchHint: context.l10n.searchPredictionsHint,
        source: 'predictions',
      );
    }
    return marketBarContext(
      context,
      title: event.displayTitle,
      venue: kMarketLinkPredictions,
      slug: event.slug,
      chance: event.isBinary ? event.yesPrice * 100 : null,
      imageUrl: event.displayIconUrl,
      position: false,
      category: SearchCategory.predictions,
      searchHint: context.l10n.searchPredictionsHint,
      source: 'predictions',
      candidate: event.isSyntheticBinary ? event.title : null,
    );
  }

  /// Where the outcomes start on an event's page: send mode's bar brings
  /// them into view ([_showOutcomes]).
  final GlobalKey _outcomesAnchor = GlobalKey();

  /// Send mode's bar on an event: the outcomes to the top of the page
  /// (eased; at once under Reduce Motion), where one is picked.
  void _showOutcomes() {
    final target = _outcomesAnchor.currentContext;
    if (target == null) return;
    unawaited(Scrollable.ensureVisible(
      target,
      duration: kuteMotion(context, KuteMotion.sheetInDuration),
      curve: KuteMotion.settle,
    ));
  }

  /// Close, the event's image and title (up to two lines) and the
  /// watchlist star; the title has the row's whole width (founder, 4
  /// November 2026: Send to a friend floats at the foot, never here). The
  /// page's Sal context is held by the scope around the close button.
  Widget _buildHeader(AppColorsExtension c, KuteBarContext bar) {
    final titleStyle = TextStyle(
      color: c.textPrimary,
      fontSize: 18.sp,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.3,
      height: 1.2,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
      child: Row(
        children: [
          KuteBarContextScope(
            barContext: bar,
            child: const KuteCloseButton(),
          ),
          SizedBox(width: 8.w),
          // The SAME resolver the cards use (team crest for a gaming /
          // esports "vs" market the sports detector didn't catch, the
          // leading candidate's portrait for a multi-outcome event, else
          // the event image), SVG-aware so `.svg` crests load; the size of
          // the Investing header's logo.
          Builder(builder: (_) {
            final iconUrl = event.displayIconUrl;
            final gap = SizedBox(width: 8.w);
            if (iconUrl == null || iconUrl.isEmpty) {
              // Web: no picture, no box (the title takes its place).
              if (kIsWeb) return const SizedBox.shrink();
              return Row(mainAxisSize: MainAxisSize.min, children: [
                _buildFallbackIcon(c, 32.w),
                gap,
              ]);
            }
            // Web: a picture the backend routes serve is drawn in the
            // canvas, none and no gap when it is missing
            // (PolyPictureLead); any other host is the one remote logo
            // drawn as an `<img>`, the opened market's own
            // (web_image.dart, WebImagesOn).
            if (kIsWeb &&
                WebImageProxy.proxied(polymarketArtworkUrl(iconUrl) ?? '') !=
                    null) {
              return PolyPictureLead(
                  url: iconUrl, size: 32.w, radius: 8.w, gap: 8.w);
            }
            return Row(mainAxisSize: MainAxisSize.min, children: [
              WebImagesOn(
                child: PolyCrestImage(
                  url: iconUrl,
                  size: 32.w,
                  radius: 8.w,
                  fallback: _buildFallbackIcon(c, 32.w),
                ),
              ),
              gap,
            ]);
          }),
          Expanded(
            // The whole title: smaller rather than cut.
            child: FittedTitle(
              event.displayTitle,
              key: const ValueKey('poly-detail-title'),
              style: titleStyle,
              // Never cut: a third line only for a title too long for two
              // at the smallest size (320 pt, a large text size).
              longMaxLines: 3,
            ),
          ),
          SizedBox(width: 8.w),
          PolyWatchStar(event: event, size: 22, source: 'detail'),
        ],
      ),
    );
  }

  /// Resolves the live (or fallback) price for every outcome in the
  /// event. Used by the hero-card heuristics below so "Leading X%" /
  /// "Resolved" / "Awaiting liquidity" decisions all see the freshest
  /// prices, not just the static payload.
  List<double> _liveOutcomePrices(WidgetRef ref) {
    final prices = _livePriceMap(ref);
    return event.outcomes
        .map((o) => _priceOf(prices, o.tokenId, o.price))
        .toList();
  }

  /// STATUS-based "resolved" determination — the lists' rule
  /// ([polyTradingOver]: closed / not-active / ended / every market closed
  /// or not accepting orders). A past end date never counts: a market
  /// stays open past it until it resolves. A live market must NEVER read
  /// as resolved, even when one outcome sits at ~99% and the rest near ~0
  /// — a lopsided price is a heavy favourite, not a settled market. This
  /// killed the img64 bug where "Fed Decision in June?" ("Ends in 1d", not
  /// closed) wrongly showed a green "Resolved · No change". No price
  /// threshold is consulted here — the old `p >= 0.97 || p <= 0.03`
  /// heuristic is gone.
  bool get _isResolvedByStatus => polyTradingOver(event, inPlay: false);

  /// [_isResolvedByStatus] for the chart and the Stats, which a game still
  /// being played must not read as over ([polyEventIsOver], [polyGameIsLive]).
  bool _isOverFor(WidgetRef ref) {
    return polyEventIsOver(event, inPlay: _isGameLive(_liveMatchUpdate(ref)));
  }

  /// Multi-outcome event that has settled — used to swap the "Leading X%" hero
  /// for a neutral "Resolved · {winner}" pill. Now STATUS-based (see
  /// [_isResolvedByStatus]) rather than inferred from an extreme price. The
  /// live-in-play guard stays: a sports match that's live / hasn't actually
  /// ended is never "resolved" even if its endDate slipped past (injury time,
  /// OT, delayed kickoff).
  bool _allOutcomesResolvedFor(WidgetRef ref) {
    if (event.isBinary || event.outcomes.isEmpty) return false;
    if (_isSportsMatchEvent && !_sportsGameEndedFor(ref)) return false;
    return _isResolvedByStatus;
  }

  /// True when this detail is a sports matchup (has a parsed "Team vs Team"
  /// header). Used to suppress the price-based "resolved" inference for games
  /// that are still in play.
  bool get _isSportsMatchEvent => _detectSportsTeams() != null;

  /// Whether a sports game has actually finished — the explicit Gamma `ended`
  /// flag, or the live WS update reporting `ended`. A past endDate or an
  /// extreme price is NOT treated as ended.
  bool _sportsGameEndedFor(WidgetRef ref) {
    if (event.ended) return true;
    final ws = _liveMatchUpdate(ref);
    return ws?.ended ?? false;
  }

  /// Every outcome sits at exactly 0.5 — Polymarket's stub value when
  /// a sub-market has no liquidity. Surfacing "Leading 50%" pretends
  /// there's a leader when there's none.
  bool _allOutcomesStubFor(WidgetRef ref) {
    if (event.isBinary || event.outcomes.isEmpty) return false;
    final prices = _liveOutcomePrices(ref);
    return prices.every((p) => (p - 0.5).abs() < 0.001);
  }

  /// Large multi-outcome events (LoL with Game-2-Winner +
  /// Game-3-Winner + O/U 3.5 Games + Total Kills Over/Under + …)
  /// regularly hit 50-100 sub-markets. Picking any single one as
  /// "leading" is meaningless — surface the market count instead.
  bool get _isLargeMultiOutcome {
    if (event.isBinary) return false;
    return event.outcomes.length > 20;
  }

  /// The live WS update for this match, looked up by event slug first, then
  /// by the stable numeric gameId join (`game:<id>`), then cricket's
  /// `eventMetadata.gameId` (`meta:<id>`). Null when nothing is live.
  SportsMatchUpdate? _liveMatchUpdate(WidgetRef ref) =>
      polyLiveMatchUpdate(ref, event);

  /// A game that is currently in play. True when the live WS update says
  /// `live` (and not `ended`), OR — before any WS tick — when Gamma seeded a
  /// score/period on the event and it hasn't ended. Never true once ended.
  bool _isGameLive(SportsMatchUpdate? ws) => polyGameIsLive(event, ws);

  /// Returns the two team names + their per-team images when the
  /// event looks like a sports matchup, else null. Detection: the
  /// event is in the sports category AND the title contains a "vs"
  /// or "vs." separator. The team images are pulled from the first
  /// two outcomes' `imageUrl` (which Gamma serves as the per-team
  /// logo via `groupItemImage`). If outcome images are missing we
  /// still render the layout — the team initial circle takes over.
  ///
  /// Title parsing handles the common Polymarket shapes:
  ///   "NBA: Lakers vs Warriors" -> ("Lakers", "Warriors")
  ///   "Counter-Strike: Team Falcons vs Legacy (BO5) - CS Asia Championships Playoffs"
  ///       -> ("Team Falcons", "Legacy")
  ///   "MLB: Dodgers vs. Padres" -> ("Dodgers", "Padres")
  ///   "Real Madrid vs Barcelona" -> ("Real Madrid", "Barcelona")
  ///
  /// Memoised. The detection compiles half a dozen regexes and scans the
  /// team lists, and it is reached once per legend ROW through
  /// [_sideLabelsFor] — on a 50-market sports event that ran 50+ times per
  /// rebuild of the list. Everything it reads is immutable for the life of
  /// the sheet except [_fetchedTeams], which is therefore the whole key.
  ({String teamA, String teamB, String? imageA, String? imageB})?
      _detectSportsTeams() {
    if (!identical(_teamsMemoKey, _fetchedTeams)) {
      _teamsMemoKey = _fetchedTeams;
      _teamsMemo = _computeSportsTeams();
      _sideLabelMemo.clear();
    }
    return _teamsMemo;
  }

  ({String teamA, String teamB, String? imageA, String? imageB})? _teamsMemo;
  List<PolymarketTeam>? _teamsMemoKey;

  /// Memo for [_sideLabelsFor], keyed by sub-market name. Cleared alongside
  /// [_teamsMemo] because the labels can come from the detected teams.
  final Map<String, ({String pos, String neg})> _sideLabelMemo = {};

  ({String teamA, String teamB, String? imageA, String? imageB})?
      _computeSportsTeams() => polySportsTeams(event, _fetchedTeams);

  /// The current tally of a count market, from the event and then Gamma's
  /// tally read every 30 s while the sheet is open.
  int? _currentTweetCount(WidgetRef ref) {
    if (event.tweetCount == null) return null;
    final live = ref.watch(polyTweetCountProvider(event.id)).valueOrNull;
    return live ?? event.tweetCount;
  }

  /// A count market's running tally ("168 so far"), refreshed in the app
  /// while the sheet is open. There is no push; a failed refresh keeps the
  /// last count.
  Widget _buildTweetCounter(WidgetRef ref, AppColorsExtension c) {
    final count = _currentTweetCount(ref);
    if (count == null) return const SizedBox.shrink();
    final end = event.endDate;
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: c.borderSubtle, width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.polyCountSoFar,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                RollingNumberText(
                  text: '$count',
                  duration: MediaQuery.of(context).disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 250),
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    height: 1.0,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
          if (end != null && end.isAfter(DateTime.now()))
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  context.l10n.betEndsIn,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  _formatEndsIn(context, end),
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  // ── Line ladders (line_ladder.dart) ─────────────────────────────────

  /// This event read as ladders ([polyLadderBoard]), worked out once per
  /// event; null for any other event, and for a game whose own board
  /// shows its lines (a "More Markets" event with a game behind it: its
  /// Spread and Total rows and "More markets" under them, as before).
  PolyLadderBoard? get _ladder {
    final e = event;
    if (!identical(e, _ladderMemoEvent)) {
      _ladderMemoEvent = e;
      _ladderMemo = polyLadderBoard(e);
      _ladderOnGameBoard = e.outcomes.any((o) {
        final kind = (o.marketLine?.kind ?? '').toLowerCase();
        return kind == 'spreads' || kind == 'totals';
      });
    }
    if (_ladderMemo == null) return null;
    if (_ladderOnGameBoard && _showsGameLines) return null;
    return _ladderMemo;
  }

  PolymarketEvent? _ladderMemoEvent;
  PolyLadderBoard? _ladderMemo;
  bool _ladderOnGameBoard = false;

  /// The group picked on the picker, by its key; null until one is picked
  /// (the group with the most volume then).
  String? _ladderGroupPick;

  /// The line picked on each group's stepper, by the group's key and the
  /// market's first token; a group with none opens on the line nearest
  /// 50%.
  final Map<String, String> _ladderLinePick = {};

  /// Where the page of ladders stands at the live prices: the group
  /// shown (null when no group has a line that trades: the page then says
  /// once that it awaits liquidity), the lines its stepper offers (empty
  /// for a group that awaits liquidity) and the one selected.
  ({PolyLineLadder? group, List<PolyLadderLine> lines, int index})
      _ladderState(WidgetRef ref) {
    final board = _ladder!;
    final live = ref.watch(
        livePriceProvider.select((s) => (s.prices, s.unpriced)));
    final opening =
        polyLadderDefaultGroup(board.groups, live.$1, live.$2);
    if (opening == null) return (group: null, lines: const [], index: 0);
    final picked = _ladderGroupPick == null
        ? -1
        : board.groups.indexWhere((g) => g.key == _ladderGroupPick);
    final group = board.groups[picked < 0 ? opening : picked];
    final lines = polyLadderShownLines(group, live.$1, live.$2);
    final pick = _ladderLinePick[group.key];
    var index = pick == null
        ? -1
        : lines.indexWhere((l) => l.outcome.tokenId == pick);
    if (index < 0) index = polyLadderDefaultIndex(lines, live.$1, live.$2);
    return (group: group, lines: lines, index: index);
  }

  /// The chance of [line]'s first side as a list would show it
  /// ([polyShownChanceOf]); null when its book has none.
  double? _ladderChance(WidgetRef ref, PolyLadderLine line) =>
      _shownChanceFor(ref, line.outcome);

  /// The two sides of [line] of [ladder] by name, in the app's language:
  /// "Over 8.5" / "Under 8.5"; a handicap's two teams by their short
  /// names, each with its own line ("Dynamo Kyiv -1.5" / "Livyi Bereh
  /// +1.5"); else the market's own sides ("Yes" / "No").
  ({String a, String b}) _ladderSideNames(
      PolyLineLadder ladder, PolyLadderLine line) {
    final l10n = context.l10n;
    String word(String side) => switch (side.trim().toLowerCase()) {
          'over' => l10n.polySideOver,
          'under' => l10n.polySideUnder,
          'yes' => l10n.yes,
          'no' => l10n.betNo,
          _ => side,
        };
    if (ladder.overUnder) {
      return (
        a: '${word(ladder.sideA)} ${line.lineText}',
        b: '${word(ladder.sideB)} ${line.lineText}',
      );
    }
    const plain = {'yes', 'no'};
    if (plain.contains(ladder.sideA.trim().toLowerCase()) ||
        plain.contains(ladder.sideB.trim().toLowerCase())) {
      return (a: word(ladder.sideA), b: word(ladder.sideB));
    }
    final short = gameShortSideNames(ladder.sideA, ladder.sideB,
        teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams);
    if (!ladder.spread) return (a: short.$1, b: short.$2);
    // The market's line belongs to its first side.
    return (
      a: '${short.$1} ${polyLadderLineText(line.line, signed: true)}',
      b: '${short.$2} ${polyLadderLineText(-line.line, signed: true)}',
    );
  }

  /// The colours of a ladder's two sides: their chart lines' and their
  /// buttons' alike (the game palette's first two, never up and down).
  (Color, Color) get _ladderColors => (kGameSideColors[0], kGameSideColors[1]);

  /// The picker over a page's ladders, in the app's pill row ("Total ·
  /// 1st half · Shakhtar · Fenerbahçe"; it scrolls, so no name is cut).
  /// Nothing for a page of one ladder, and nothing while no group trades:
  /// the page then says once that it awaits liquidity.
  Widget _buildLadderPicker(WidgetRef ref) {
    final board = _ladder!;
    if (board.groups.length < 2) return const SizedBox.shrink();
    final state = _ladderState(ref);
    final shown = state.group;
    if (shown == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final teams = _detectSportsTeams();
    final short = teams == null
        ? null
        : gameShortSideNames(teams.teamA, teams.teamB,
            teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams);
    final labels = polyLadderGroupLabels(
      board.groups,
      teamA: teams?.teamA,
      teamB: teams?.teamB,
      shortA: short?.$1,
      shortB: short?.$2,
      total: l10n.polyGameTotal,
      firstHalf: l10n.polyPeriodFirstHalf,
      secondHalf: l10n.polyPeriodSecondHalf,
      spread: l10n.polyGameSpread,
    );
    return Padding(
      padding: EdgeInsets.only(top: teams != null ? 18.h : 0, bottom: 2.h),
      child: PolyAutoScrollRow(
        key: const ValueKey('ladder-group-chips'),
        height: 34.h,
        padding: 0,
        itemCount: board.groups.length,
        selectedIndex: board.groups.indexOf(shown),
        itemBuilder: (context, i) {
          final group = board.groups[i];
          return KutePill(
            key: ValueKey('ladder-group-$i'),
            label: labels[i],
            selected: identical(group, shown),
            onTap: () {
              if (identical(group, shown)) return;
              HapticFeedback.selectionClick();
              TrackingService.track('category_pill_tapped', params: {
                'section': 'ladder_groups',
                'subcategory': group.kind.isEmpty ? 'line' : group.kind,
              });
              setState(() => _ladderGroupPick = group.key);
            },
          );
        },
      ),
    );
  }

  /// A page of ladders' headline: the selected line's question ("O/U 8.5
  /// Total Corners") and its first side's chance, as the leading-outcome
  /// headline writes them. A group with no line that trades, and a page
  /// with no such group, says it awaits liquidity rather than write a
  /// figure nobody traded.
  Widget _buildLadderHero(WidgetRef ref, AppColorsExtension c) {
    final state = _ladderState(ref);
    if (state.lines.isEmpty) return _buildAwaitingLiquidityHeroPill(c);
    final line = state.lines[state.index];
    final chance = _ladderChance(ref, line);
    if (chance == null) return _buildAwaitingLiquidityHeroPill(c);
    return Column(
      key: const ValueKey('ladder-hero'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          line.question,
          maxLines: 2,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          _formatPctShort(chance),
          style: TextStyle(
            color: _kPolyPurple,
            fontSize: 56.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.6,
            height: 1.0,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }

  /// A page of ladders' chart: the selected line's two sides, each in its
  /// button's colour and tagged by its side and line. No chart for a
  /// group (or a page) that awaits liquidity: never the event's most
  /// likely markets drawn over each other.
  MarketChart? _buildLadderChart(WidgetRef ref) {
    final state = _ladderState(ref);
    if (state.lines.isEmpty) return null;
    final line = state.lines[state.index];
    final o = line.outcome;
    final names = _ladderSideNames(state.group!, line);
    final colors = _ladderColors;
    final over = _livePriceFor(ref, o.tokenId, o.price).clamp(0.0, 1.0);
    final lines = <MarketChartLine>[
      MarketChartLine(
        tokenId: o.tokenId!,
        color: colors.$1,
        label: names.a,
        livePrice: over,
        thin: polyTokenIsThin(event, o.tokenId),
      ),
      if (o.noTokenId != null && o.noTokenId!.isNotEmpty)
        MarketChartLine(
          tokenId: o.noTokenId!,
          color: colors.$2,
          label: names.b,
          livePrice: 1 - over,
          thin: polyTokenIsThin(event, o.noTokenId),
        ),
    ];
    return MarketChart(
      // A new line is a new chart: its history, its tags.
      key: ValueKey('ladder-chart-${o.tokenId}'),
      lines: lines,
      height: _chartHeight,
      accentColor: colors.$1,
      bought: _chartBought(ref, [for (final l in lines) l.tokenId]),
      shortMarket: _isShortRound,
      resolved: _isOverFor(ref),
      openedAt: polyChartOpenedAt(event),
      inPlay: event.isInPlay,
      kindIds: [event.id],
    );
  }

  /// Under the chart of a page of ladders: the group's stepper (none for
  /// a group of one line) and the selected line's two sides as the game
  /// page's side buttons ("Over 8.5 · 53.5%", "Under 8.5 · 46.5%"), each
  /// in its chart line's colour, a side opening the slip on it; nothing
  /// for a group that awaits liquidity. Then the event's markets that are
  /// no line of any ladder ("Odd or Even?", "Both Teams to Score") as the
  /// plain rows they were, only those with a price to show.
  Widget _buildLadder(WidgetRef ref, AppColorsExtension c) {
    final board = _ladder!;
    final state = _ladderState(ref);
    final live = ref.watch(
        livePriceProvider.select((s) => (s.prices, s.unpriced)));
    final others = [
      for (final o in board.others)
        if (polyLadderLineTrades(live.$1, live.$2, o)) o
    ];
    Widget? head;
    if (state.lines.isNotEmpty) {
      final ladder = state.group!;
      final line = state.lines[state.index];
      final names = _ladderSideNames(ladder, line);
      final colors = _ladderColors;
      final pair = formatPolyChancePair(
          _ladderChance(ref, line) ?? line.outcome.price);
      Widget side(bool a) => Expanded(
            child: PolyGameSideButton(
              key: ValueKey('ladder-side-${a ? 'a' : 'b'}'),
              label: a ? names.a : names.b,
              pctText: a ? pair.first : pair.second,
              lineColor: a ? colors.$1 : colors.$2,
              onTap: () => _openLadderSide(ladder, line, second: !a),
            ),
          );
      head = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 8.h),
          if (state.lines.length > 1)
            PolyLineStepper(
              key: const ValueKey('ladder-stepper'),
              lines: [for (final l in state.lines) l.lineText],
              selected: state.index,
              semanticPrefix: line.question,
              onSelect: (i) => setState(() => _ladderLinePick[ladder.key] =
                  state.lines[i].outcome.tokenId!),
            ),
          SizedBox(height: 8.h),
          Row(children: [side(true), SizedBox(width: 8.w), side(false)]),
          _buildInPlayDelayNote(c),
        ],
      );
    }
    return SliverMainAxisGroup(
      slivers: [
        if (head != null) SliverToBoxAdapter(child: head),
        if (others.isNotEmpty) ...[
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
          _ExpandableOutcomeLegend(
            outcomes: others,
            livePriceFor: _shownChanceFor,
            nameFor: _rowName,
            sideLabelsFor: _sideLabelsFor,
            onPickOutcome: _openCandidateDetail,
          ),
        ],
      ],
    );
  }

  /// One side of a ladder's line, tapped: the slip on that side at the
  /// live price, its sides named as the buttons name them and wearing
  /// their colours, titled by the market's question.
  void _openLadderSide(PolyLineLadder ladder, PolyLadderLine line,
      {required bool second}) {
    TrackingService.track('prediction_outcome_tapped', params: {
      'outcome_type': second ? 'no' : 'yes',
      if (event.category.isNotEmpty) 'category': event.category.toLowerCase(),
    });
    final o = line.outcome;
    final live =
        o.tokenId == null ? null : ref.read(livePriceProvider).prices[o.tokenId];
    final names = _ladderSideNames(ladder, line);
    final colors = _ladderColors;
    _openLineBetSlip(
      live == null
          ? o
          : PolymarketOutcome(
              name: o.name,
              price: live,
              tokenId: o.tokenId,
              noTokenId: o.noTokenId,
              imageUrl: o.imageUrl,
              conditionId: o.conditionId,
              gammaMarketId: o.gammaMarketId,
              marketLine: o.marketLine,
              question: o.question,
            ),
      second: second,
      pos: names.a,
      neg: names.b,
      // The slip has no teams header: the market's whole question.
      question: o.question ?? o.name,
      colors: [colors.$1, colors.$2],
    );
  }

  /// Matches (a team-vs-team event with a game id) get the main-lines
  /// board.
  bool get _showsGameLines =>
      !event.isSyntheticBinary &&
      event.gameId != null &&
      _detectSportsTeams() != null;

  /// A game's markets the way a sportsbook lays them out: the main lines
  /// on top as a board (Winner, Spread, Total; each side a button that
  /// opens the bet slip on it), then every OTHER market under "More
  /// markets", by period and kind, each a line with its two sides
  /// ([PolyGameMoreMarkets]). A market on the board is never listed
  /// again. Falls back to the plain outcome list when the game has no
  /// main line.
  Widget _buildGameMarkets(WidgetRef ref, AppColorsExtension c,
      {bool desk = false}) {
    final l10n = context.l10n;
    final lines = polyGameLinesFor(ref, event);
    final teams = event.teams.isNotEmpty ? event.teams : _fetchedTeams;
    final onBoard = <String>{};
    void take(String? id) {
      if (id != null && id.isNotEmpty) onBoard.add(id);
    }

    bool yesNo(String a, String b) =>
        a.toLowerCase() == 'yes' && b.toLowerCase() == 'no';
    void tapped(String kind) =>
        TrackingService.track('live_game_line_tapped', params: {
          'line_kind': kind,
          if (event.category.isNotEmpty)
            'category': event.category.toLowerCase(),
        });

    // Each button follows its own token(s) on the live feed: a tick
    // repaints that button alone, never the board or the list under it.
    Widget button({
      required String label,
      required double Function(WidgetRef ref) price,
      required Color accent,
      Color? lineColor,
      String? crest,
      required VoidCallback onTap,
    }) =>
        Expanded(
          child: Consumer(
            builder: (context, priceRef, _) => PolyGameSideButton(
              label: label,
              crestUrl: crest,
              pctText: _formatPctShort(price(priceRef)),
              accent: accent,
              lineColor: lineColor,
              onTap: onTap,
            ),
          ),
        );

    // The colour of each line the chart above draws, by token: a button
    // on one of those outcomes is a slab of its line's colour, and the
    // slip opened from it wears that colour too.
    final lineColors = {
      for (final line in _gameWinnerLines(ref)) line.tokenId: line.color,
    };

    final rows = <({String label, List<Widget> buttons})>[];
    // Winner: the three-way row of a football match, else the moneyline,
    // else a two-sided event's own pair.
    final wdl = _detectWDLOutcomes();
    final moneyline = lines.moneyline != null &&
            !yesNo(lines.moneyline!.sideA, lines.moneyline!.sideB)
        ? lines.moneyline
        : null;
    final own = event.outcomes.length == 2 &&
            !yesNo(event.outcomes[0].name, event.outcomes[1].name) &&
            !event.outcomes.any((o) => o.hasYesNo)
        ? event.outcomes
        : null;
    // One colour per team on the whole sheet: the chart's line for the
    // side, as the momentum graph uses it. Never green and red for a
    // team's figure (those read as up and down).
    final winnerNames = wdl != null
        ? (wdl.teamAName, wdl.teamBName)
        : moneyline != null
            ? (moneyline.sideA, moneyline.sideB)
            : own != null
                ? (own[0].name, own[1].name)
                : null;
    final sideColors =
        gameSideColors(event.title, winnerNames?.$1, winnerNames?.$2);
    // A team's line colour, null for a side that is not a team.
    Color? teamLine(String name) {
      final n = name.trim().toLowerCase();
      if (winnerNames != null) {
        if (n == winnerNames.$1.trim().toLowerCase()) return sideColors.$1;
        if (n == winnerNames.$2.trim().toLowerCase()) return sideColors.$2;
      }
      return null;
    }

    Color teamColor(String name) => teamLine(name) ?? c.textPrimary;

    /// One two-sided line as a row of two buttons.
    List<Widget> pair(PolyGameLine r, {required bool teamSides}) {
      take(r.gammaMarketId);
      take(r.tokenA);
      take(r.tokenB);
      // [short] is the board's own label: a spread names its team by the
      // abbreviation ("SD -1.5"), so the name and its line stay on one
      // line beside the crest. The bet slip keeps the whole name.
      String sideLabel(bool a, {bool short = false}) {
        final name = a ? r.sideA : r.sideB;
        if (r.kind == 'moneyline' || r.line == null) return name;
        if (r.kind == 'totals') {
          // Over / Under in the app's language, as the lines under it.
          final side = switch (name.trim().toLowerCase()) {
            'over' => l10n.polySideOver,
            'under' => l10n.polySideUnder,
            _ => name,
          };
          return '$side ${r.lineText}';
        }
        // The market's line belongs to its first side.
        final l = a ? r.line! : -r.line!;
        final t = l == l.roundToDouble() ? l.toStringAsFixed(0) : '$l';
        final abbr = short ? _teamAbbreviation(name)?.trim() : null;
        final team =
            abbr == null || abbr.isEmpty ? name : abbr.toUpperCase();
        return '$team ${l > 0 ? '+$t' : t}';
      }

      double sidePrice(WidgetRef priceRef, bool a) {
        final live = priceRef.watch(livePriceProvider.select((s) => (
              r.tokenA != null ? s.prices[r.tokenA] : null,
              r.tokenB != null ? s.prices[r.tokenB] : null,
            )));
        final priceA = live.$1 ?? r.priceA;
        if (a) return priceA;
        return live.$2 ??
            (live.$1 != null ? (1 - priceA).clamp(0.0, 1.0) : r.priceB);
      }

      // The side's line on the chart (a charted spread or total), else
      // its team's line; an Over or Under the chart does not draw has
      // none and stays a neutral card.
      Color? sideLine(bool a) =>
          lineColors[a ? r.tokenA : r.tokenB] ??
          (teamSides ? teamLine(a ? r.sideA : r.sideB) : null);
      Widget side(bool a) => button(
            label: sideLabel(a, short: teamSides),
            price: (priceRef) => sidePrice(priceRef, a),
            accent: teamSides
                ? teamColor(a ? r.sideA : r.sideB)
                : c.textPrimary,
            lineColor: sideLine(a),
            crest: teamSides
                ? PolymarketEvent.logoFromTeams(teams, a ? r.sideA : r.sideB)
                : null,
            onTap: () {
              tapped(r.kind);
              _openLineBetSlip(r.toOutcome(),
                  second: !a,
                  pos: sideLabel(true),
                  neg: sideLabel(false),
                  colors: [sideLine(true), sideLine(false)]);
            },
          );
      return [side(true), SizedBox(width: 8.w), side(false)];
    }

    if (wdl != null) {
      // Each team by its short name, never the same as the other's
      // ("Leeds" / "Man Utd"): the chart's tags and the slip's sides
      // read the same.
      final names = gameShortSideNames(wdl.teamAName, wdl.teamBName,
          teams: teams);
      Widget way(PolymarketOutcome o, String label, Color accent, int index,
          {String? crestOf}) {
        take(o.gammaMarketId);
        take(o.tokenId);
        final line = lineColors[o.tokenId];
        return button(
          label: label,
          price: (priceRef) => _livePriceFor(priceRef, o.tokenId, o.price),
          accent: accent,
          lineColor: line,
          crest: crestOf != null
              ? PolymarketEvent.logoFromTeams(teams, crestOf)
              : null,
          onTap: () {
            tapped('moneyline');
            // The slip of the whole match: its three sides, opened on
            // this one, each in its line's colour.
            _openThreeWaySlip(wdl, index, lineColors: lineColors);
          },
        );
      }

      rows.add((
        label: l10n.polyGameMoneyline,
        buttons: [
          way(wdl.teamA, names.$1, sideColors.$1, 0, crestOf: wdl.teamAName),
          SizedBox(width: 8.w),
          way(wdl.draw, l10n.betDraw, c.textPrimary, 1),
          SizedBox(width: 8.w),
          way(wdl.teamB, names.$2, sideColors.$2, 2, crestOf: wdl.teamBName),
        ],
      ));
    } else if (moneyline != null) {
      rows.add((
        label: l10n.polyGameMoneyline,
        buttons: pair(moneyline, teamSides: true),
      ));
    } else if (own != null) {
      Widget way(PolymarketOutcome o, Color accent) {
        take(o.tokenId);
        return button(
          label: o.name,
          price: (priceRef) => _livePriceFor(priceRef, o.tokenId, o.price),
          accent: accent,
          lineColor: lineColors[o.tokenId] ?? accent,
          crest: PolymarketEvent.logoFromTeams(teams, o.name) ?? o.imageUrl,
          onTap: () {
            tapped('moneyline');
            _openBetSlip(o.name.toLowerCase(), lineColors: {
              for (final (i, side) in own.indexed)
                if (side.tokenId != null)
                  side.tokenId!: lineColors[side.tokenId] ??
                      (i == 0 ? sideColors.$1 : sideColors.$2),
            });
          },
        );
      }

      rows.add((
        label: l10n.polyGameMoneyline,
        buttons: [
          way(own[0], sideColors.$1),
          SizedBox(width: 8.w),
          way(own[1], sideColors.$2),
        ],
      ));
    }
    final spread = lines.spread;
    if (spread != null && !yesNo(spread.sideA, spread.sideB)) {
      rows.add((
        label: l10n.polyGameSpread,
        buttons: pair(spread, teamSides: true),
      ));
    }
    final total = lines.total;
    if (total != null && !yesNo(total.sideA, total.sideB)) {
      rows.add((
        label: l10n.polyGameTotal,
        buttons: pair(total, teamSides: false),
      ));
    }
    if (rows.isEmpty) return _buildMultiOutcomeList(ref, c);
    // EXPANDED: the Winner row is the right column's side buttons, over
    // this board ([_deskGameSides]); the board shows the other lines.
    final shown = desk && (wdl != null || moneyline != null || own != null)
        ? rows.sublist(1)
        : rows;

    // Everything the board does not show, in the event's order: "More
    // markets" sorts it into periods and kinds, and folds away the lines
    // not trading yet and the settled ones (each line follows its own
    // price).
    final rest = [
      for (final o in event.outcomes)
        if (!onBoard.contains(o.gammaMarketId) && !onBoard.contains(o.tokenId))
          o
    ];

    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The sheet's own gap between sections (as before "Details");
        // none on the desk's column when its board has no row left.
        if (shown.isNotEmpty) SizedBox(height: 24.h),
        LiveTokenScope(
          tokens: [
            for (final r in lines.rows) ...[
              if (r.tokenA != null) r.tokenA!,
              if (r.tokenB != null) r.tokenB!,
            ],
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < shown.length; i++) ...[
                Padding(
                  // The list's group headings, to the letter.
                  padding: EdgeInsets.only(
                      top: i == 0 ? 0 : 16.h, bottom: 6.h, left: 4.w),
                  child: Text(
                    shown[i].label.toUpperCase(),
                    style: TextStyle(
                      color: c.textTertiary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Row(children: shown[i].buttons),
              ],
            ],
          ),
        ),
        // While the game is on, orders wait before they reach the book:
        // said once, under the board.
        _buildInPlayDelayNote(c),
      ],
    );
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(child: head),
        if (rest.isNotEmpty)
          PolyGameMoreMarkets(
            event: event,
            teams: teams,
            outcomes: rest,
            onSide: _openGameLineSide,
            // The line's own page (its chart, its rules), as before.
            onOpen: _openCandidateDetail,
          ),
      ],
    );
  }

  /// One side of a "More markets" line, tapped: the slip opens straight on
  /// that side ([side] 0 the market's first token, 1 its second), its sides
  /// named as the line names them ([pos], [neg]), at the live price. Its
  /// question is the market's own, as on the line's own page before (the
  /// slip's analytics read the kind of market from it).
  void _openGameLineSide(PolymarketOutcome market, int side,
      {required String pos, required String neg}) {
    // The same intent signal the line's own page sent from its Yes / No.
    TrackingService.track('prediction_outcome_tapped', params: {
      'outcome_type': side == 0 ? 'yes' : 'no',
      if (event.category.isNotEmpty) 'category': event.category.toLowerCase(),
    });
    final live = market.tokenId == null
        ? null
        : ref.read(livePriceProvider).prices[market.tokenId];
    _openLineBetSlip(
      live == null
          ? market
          : PolymarketOutcome(
              name: market.name,
              price: live,
              tokenId: market.tokenId,
              noTokenId: market.noTokenId,
              imageUrl: market.imageUrl,
              conditionId: market.conditionId,
              gammaMarketId: market.gammaMarketId,
              marketLine: market.marketLine,
            ),
      second: side == 1,
      pos: pos,
      neg: neg,
      question: market.name,
    );
  }

  /// The bet slip on one side of [market], a two-sided market of this
  /// event: its first side, or with [second] its other one. [pos] and
  /// [neg] name the sides on the slip ("49ers -3.5" / "Broncos +3.5").
  /// The same call the feed card makes for one candidate of an event.
  /// [colors] are the two sides' line colours (either may be null): the
  /// slip wears the picked side's. [question] is the slip's question, the
  /// event's title and the market's name when null.
  void _openLineBetSlip(PolymarketOutcome market,
      {required bool second,
      String? pos,
      String? neg,
      String? question,
      List<Color?> colors = const []}) {
    if (!market.hasYesNo) {
      _openCandidateDetail(market);
      return;
    }
    openingBetSlip = true;
    final yes = market.price.clamp(0.0, 1.0);
    BetSlipSheet.show(
      _slipContext,
      negRisk: event.negRisk,
      marketSlug: event.slug,
      event: event,
      marketQuestion: question ??
          polyMarketDisplayTitle(event.title,
              question: market.question, itemTitle: market.name),
      marketImage: PolymarketEvent.logoFromTeams(
              event.teams.isNotEmpty ? event.teams : _fetchedTeams,
              market.name) ??
          market.imageUrl ??
          event.imageUrl,
      outcomes: [
        PolymarketOutcome(
          name: 'Yes',
          price: yes,
          tokenId: market.tokenId,
          conditionId: market.conditionId,
          gammaMarketId: market.gammaMarketId,
        ),
        PolymarketOutcome(
          name: 'No',
          price: (1.0 - yes).clamp(0.0, 1.0),
          tokenId: market.noTokenId,
          conditionId: market.conditionId,
          gammaMarketId: market.gammaMarketId,
        ),
      ],
      initialOutcomeIndex: second ? 1 : 0,
      onDeposit: widget.onDeposit,
      ledgerWalletId: widget.ledgerWalletId,
      marketCategory: event.category,
      marketEndAt: event.endDate,
      sideLabelPos: pos,
      sideLabelNeg: neg,
      outcomeColors: colors.any((c) => c != null) ? colors : null,
      source: widget.source,
      sendPick: widget.sendPick,
    );
  }

  /// The slip of a three-way match ([wdl]): its three winner markets as
  /// three sides (team, draw, team, by their short names), opened on
  /// [index] (0 the title's first team, 1 the draw, 2 the second). Each
  /// side buys its own market's Yes and wears its chart line's colour
  /// ([lineColors], by token). Titled by the match, as a two-way game's
  /// slip is: the sides say which outcome.
  void _openThreeWaySlip(PolyWdlOutcomes wdl, int index,
      {Map<String, Color> lineColors = const {}, bool quiet = false}) {
    if (!quiet) HapticFeedback.mediumImpact();
    openingBetSlip = true;
    final teams = event.teams.isNotEmpty ? event.teams : _fetchedTeams;
    final names =
        gameShortSideNames(wdl.teamAName, wdl.teamBName, teams: teams);
    final sides = [wdl.teamA, wdl.draw, wdl.teamB];
    if (!quiet) {
      TrackingService.track('prediction_outcome_tapped', params: {
        'outcome_type': 'multi',
        if (event.category.isNotEmpty)
          'category': event.category.toLowerCase(),
      });
    }
    final colors = [for (final o in sides) lineColors[o.tokenId]];
    BetSlipSheet.show(
      _slipContext,
      event: event,
      negRisk: event.negRisk,
      marketQuestion: event.displayTitle,
      marketSlug: event.slug,
      marketImage: event.imageUrl,
      outcomes: [
        // Each market's Yes alone: the three sides price against each
        // other, and a side is bought on its own market.
        for (final o in sides)
          PolymarketOutcome(
            name: o.name,
            price: o.price,
            tokenId: o.tokenId,
            conditionId: o.conditionId,
            gammaMarketId: o.gammaMarketId,
            imageUrl: o.imageUrl,
          ),
      ],
      outcomeLabels: [names.$1, context.l10n.betDraw, names.$2],
      initialOutcomeIndex: index.clamp(0, 2),
      onDeposit: widget.onDeposit,
      ledgerWalletId: widget.ledgerWalletId,
      marketCategory: event.category,
      marketEndAt: event.endDate,
      outcomeColors: colors.any((c) => c != null) ? colors : null,
      source: widget.source,
      sendPick: widget.sendPick,
    );
  }

  /// "While the game is live, orders wait Ns…": one caption line, only
  /// while the game is on (Gamma sets the delay before kickoff too).
  Widget _buildInPlayDelayNote(AppColorsExtension c) {
    return Consumer(builder: (context, linesRef, _) {
      final delay = polyGameLinesFor(linesRef, event).secondsDelay;
      if (delay <= 0 || !_isGameLive(_liveMatchUpdate(linesRef))) {
        return const SizedBox.shrink();
      }
      return Padding(
        padding: EdgeInsets.only(top: 10.h, left: 4.w),
        child: Text(
          context.l10n.polyGameInPlayDelay('$delay'),
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
          ),
        ),
      );
    });
  }

  /// The abbreviation Gamma's teams give [name] ("Colts" -> "IND"), for the
  /// NFL possession join; null when no team matches.
  String? _teamAbbreviation(String name) => polyTeamAbbreviation(
      event.teams.isNotEmpty ? event.teams : _fetchedTeams, name);

  bool _gameCentreTracked = false;

  /// Once per sheet: the person opened a game in play (its live game
  /// centre). League and kind of market only.
  void _trackGameCentreOpened(SportsMatchUpdate? ws) {
    if (_gameCentreTracked) return;
    _gameCentreTracked = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TrackingService.track('live_game_center_opened', params: {
        if (ws?.leagueAbbreviation != null) 'league': ws!.leagueAbbreviation!,
        if (event.category.isNotEmpty) 'category': event.category.toLowerCase(),
        'entry_source': widget.source,
        'live_feed': ws != null,
        'has_stream': event.hasLivestream,
      });
    });
  }

  Widget _buildHeroCard(AppColorsExtension c) {
    final sportsTeams = _detectSportsTeams();
    // Where the game stands (live or over, score, clock): the same read
    // the open-position screen makes for its header.
    final eventTeams = event.teams.isNotEmpty ? event.teams : _fetchedTeams;
    final header = polyGameHeaderData(ref, context, event,
        sportsTeams: sportsTeams, teams: eventTeams);
    final ws = header.ws;
    final gameLive = header.live;
    if (gameLive) _trackGameCentreOpened(ws);
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sport events with a "Team A vs Team B" title get a
          // dedicated two-team header — team logo + name on each
          // side with a centered "vs" pill. Falls back to the
          // standard image + title row when team detection fails or
          // the event isn't sports.
          // Sport events with a "Team A vs Team B" title get a
          // dedicated two-team header (team logo + name on each side, a
          // centred "vs" pill, the score and clock). Any other event's
          // title and image are in the screen's header.
          if (sportsTeams != null)
            PolyGameTeamsHeader.of(header,
                teams: sportsTeams, eventTeams: eventTeams),
          // A game has no headline: its header carries the score and the
          // clock and its board the chances. (The most likely of its many
          // markets, an over/under at 99%, said nothing about the game.)
          // A page of ladders: its picker ("Total · 1st half · Shakhtar").
          // Own Consumer: which group it opens on follows the prices.
          if (_ladder != null)
            Consumer(
              builder: (context, pickRef, _) => _buildLadderPicker(pickRef),
            ),
          // A ladder is one question: it has its headline, game or not.
          if (!_isGameSheet || _ladder != null) ...[
            if (sportsTeams != null) SizedBox(height: 22.h),
            // Own Consumer: the hero percentage is the only thing in the
            // hero card that has to follow a price tick.
            Consumer(
              builder: (context, heroRef, _) =>
                  _buildHeroHeadline(heroRef, c),
            ),
          ],
        ],
      ),
    );
  }

  /// Headline branch of the hero card. Five paths in priority order:
  ///   1. Binary market — unchanged "Yes chance" + huge YES % (the
  ///      market_chart / Buy Yes/No flow expects this shape).
  ///   2. All sub-markets resolved (>0.97 or <0.03) — "Resolved" pill
  ///      with the winning outcome's name in green. Kills the
  ///      "Leading 100%" framing that triggered issue #201.
  ///   3. All sub-markets at the 0.5 stub — "Awaiting liquidity" pill.
  ///   4. Large multi-outcome event (>20 sub-markets like LoL with
  ///      Game N Winner / O/U / Total Kills) — "{N} markets" badge
  ///      with "Tap a market to predict" subtitle, since no single % is
  ///      representative.
  ///   5. Otherwise — leading outcome's name + its % (drops the
  ///      misleading "Leading" framing in favour of the actual
  ///      candidate, e.g. "Senegal 50%" / "France 18%").
  Widget _buildHeroHeadline(
      WidgetRef ref, AppColorsExtension c) {
    if (event.isBinary) {
      return _buildBinaryHeroHeadline(ref, c);
    }
    if (_allOutcomesResolvedFor(ref)) {
      return _buildResolvedHeroPill(ref, c);
    }
    if (_allOutcomesStubFor(ref)) {
      return _buildAwaitingLiquidityHeroPill(c);
    }
    if (_ladder != null) return _buildLadderHero(ref, c);
    if (_isLargeMultiOutcome) {
      return _buildMarketCountHero(ref, c);
    }
    return _buildLeadingOutcomeHero(ref, c);
  }

  Widget _buildBinaryHeroHeadline(
      WidgetRef ref, AppColorsExtension c) {
    final heroProb = _liveYesPrice(ref);
    final figureStyle = TextStyle(
      color: _kPolyGreen,
      fontSize: 56.sp,
      fontWeight: FontWeight.w800,
      letterSpacing: -1.6,
      height: 1.0,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.l10n.betYesChance,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
          ),
        ),
        SizedBox(height: 4.h),
        Text(_formatPctShort(heroProb), style: figureStyle),
      ],
    );
  }

  /// Leading-outcome hero — shows the actual top candidate's name and
  /// its probability instead of the generic "Leading" label. Mirrors
  /// polymarket.com's event hero treatment ("Senegal 50%").
  Widget _buildLeadingOutcomeHero(
      WidgetRef ref, AppColorsExtension c) {
    // Rank only the BETTABLE field — a decided sports sub-market pinned
    // at 100% (e.g. a finished "Set 1 Winner") must not hijack the
    // headline from the still-live markets. Falls back to the raw list
    // when everything is decided (the resolved pill usually renders
    // before this anyway).
    final bettable = _bettableOutcomesFor(ref);
    final pool = bettable.isNotEmpty ? bettable : event.outcomes;
    final prices = _livePriceMap(ref);
    final indexed = List.generate(pool.length, (i) => i);
    indexed.sort((a, b) {
      final pa = _priceOf(prices, pool[a].tokenId, pool[a].price);
      final pb = _priceOf(prices, pool[b].tokenId, pool[b].price);
      return pb.compareTo(pa);
    });
    final leader = pool[indexed.first];
    final leaderPrice = _priceOf(prices, leader.tokenId, leader.price);
    final figureStyle = TextStyle(
      // An Up or Down market's leader in its own colour.
      color: polyUpDownColor(leader.name, event.outcomes) ?? _kPolyPurple,
      fontSize: 56.sp,
      fontWeight: FontWeight.w800,
      letterSpacing: -1.6,
      height: 1.0,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          // The fixture is the header's: "O/U 8.5 Total Corners", never
          // "Sabah FK vs. FC Barcelona: O/U 8.5 Total Corners".
          _rowName(leader),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
          ),
        ),
        SizedBox(height: 4.h),
        Text(_formatPctShort(leaderPrice), style: figureStyle),
      ],
    );
  }

  /// "Resolved · {winner}" pill — replaces the misleading
  /// "Leading 100%" hero when every sub-market has settled. Picks the
  /// outcome with price >0.97 as the winner; falls back to the
  /// highest-priced outcome if none crosses the threshold (defensive).
  Widget _buildResolvedHeroPill(
      WidgetRef ref, AppColorsExtension c) {
    final prices = _livePriceMap(ref);
    final indexed = List.generate(event.outcomes.length, (i) => i);
    indexed.sort((a, b) {
      final pa =
          _priceOf(prices, event.outcomes[a].tokenId, event.outcomes[a].price);
      final pb =
          _priceOf(prices, event.outcomes[b].tokenId, event.outcomes[b].price);
      return pb.compareTo(pa);
    });
    final winnerIdx = indexed.firstWhere(
      (i) =>
          _priceOf(prices, event.outcomes[i].tokenId, event.outcomes[i].price) >
          0.97,
      orElse: () => indexed.first,
    );
    final winner = event.outcomes[winnerIdx];
    final figureStyle = TextStyle(
      color: _kPolyGreen,
      fontSize: 28.sp,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.6,
      height: 1.1,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: c.surfaceLight,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            context.l10n.resolved,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text(winner.name,
            maxLines: 2, overflow: TextOverflow.ellipsis, style: figureStyle),
      ],
    );
  }

  /// "Awaiting liquidity" pill — every outcome sits at the 0.5 stub
  /// because no one has placed an order yet. Don't pretend there's a
  /// leader.
  Widget _buildAwaitingLiquidityHeroPill(
      AppColorsExtension c) {
    final figureStyle = TextStyle(
      color: c.textSecondary,
      fontSize: 22.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      height: 1.1,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: c.surfaceLight,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            context.l10n.betAwaitingLiquidity,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text(context.l10n.betNoPricesYet, style: figureStyle),
      ],
    );
  }

  /// Large multi-outcome (LoL Game N Winner, O/U 3.5 Games, Total
  /// Kills O/U, …): a single "leading %" reads as noise once you've
  /// got 50+ sub-markets. Show the count + nudge to tap a market.
  /// Outcomes still bettable / in contention — drops eliminated sub-markets
  /// sitting at ~0 (≤ 0.5¢), matching the legend's filter. Keeps the "N
  /// markets" count and the chart honest so a decided race doesn't read as
  /// "49 markets" of mostly-dead candidates.
  List<PolymarketOutcome> _bettableOutcomesFor(WidgetRef ref) {
    final prices = _livePriceMap(ref);
    return [for (final i in _bettableIndices(prices)) event.outcomes[i]];
  }

  /// Indices (into the event's outcomes) of the outcomes still bettable
  /// at [prices], in the event's order.
  List<int> _bettableIndices(Map<String, double> prices,
      {Set<String> unpriced = const {}}) {
    // The one rule ([polyBettableIndices]), shared with the chart's own
    // composition ([polyEventChart]).
    return polyBettableIndices(event, prices,
        unpriced: unpriced,
        sportsMatch: _detectSportsTeams() != null || event.gameId != null);
  }

  /// [_bettableOutcomesFor], watched as a set: rebuilds the caller only
  /// when an outcome joins or leaves the bettable field, not on every
  /// tick of every outcome.
  List<PolymarketOutcome> _bettableWatched(WidgetRef ref) {
    final key = ref.watch(livePriceProvider
        .select((s) =>
            _IndexKey(_bettableIndices(s.prices, unpriced: s.unpriced))));
    return [for (final i in key.indices) event.outcomes[i]];
  }

  /// The bettable outcomes (less those [skip] names) in the order the
  /// list shows them, most likely first at the live prices. Watched as an
  /// order: a tick rebuilds the caller only when it moves one outcome past
  /// another or out of the field; each row follows its own price.
  List<PolymarketOutcome> _listOrderWatched(WidgetRef ref,
      {bool Function(PolymarketOutcome o)? skip}) {
    final outcomes = event.outcomes;
    final key = ref.watch(livePriceProvider.select((s) {
      final prices = s.prices;
      // Most likely first; a market with no chance to show goes last.
      final order = [
        for (final i in _bettableIndices(prices, unpriced: s.unpriced))
          if (skip == null || !skip(outcomes[i])) i
      ]..sort((a, b) => polyCompareShown(
          polyShownChanceOf(prices, s.unpriced, outcomes[a]),
          polyShownChanceOf(prices, s.unpriced, outcomes[b])));
      return _IndexKey(order);
    }));
    return [for (final i in key.indices) outcomes[i]];
  }

  Widget _buildMarketCountHero(
      WidgetRef ref, AppColorsExtension c) {
    final bettable = _bettableOutcomesFor(ref);
    final n = bettable.length;
    // The headline is the leader: the open outcome with the highest
    // chance, live with the list's own prices, its name where "markets"
    // used to be. The count moves to the caption. With no price at all
    // the count stays the headline.
    final prices = _livePriceMap(ref);
    PolymarketOutcome? leader;
    var leaderPrice = 0.0;
    for (final o in bettable) {
      final p = _priceOf(prices, o.tokenId, o.price);
      if (p > leaderPrice) {
        leader = o;
        leaderPrice = p;
      }
    }
    final figureStyle = TextStyle(
      color: _kPolyPurple,
      fontSize: 56.sp,
      fontWeight: FontWeight.w800,
      letterSpacing: -1.6,
      height: 1.0,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    if (leader != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // The headline decides from its width where the name goes
          // (beside the figure or under it).
          _LeaderHeadline(
            figure: _formatPctShort(leaderPrice),
            name: leader.name,
            figureStyle: figureStyle,
            nameStyle: TextStyle(
              color: c.textSecondary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('$n', style: figureStyle),
            SizedBox(width: 8.w),
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Text(
                context.l10n.betMarketsSuffix,
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFallbackIcon(AppColorsExtension c, double size) {
    final initial = event.title.trim().isNotEmpty
        ? event.title.trim()[0].toUpperCase()
        : '?';
    final hue = (initial.codeUnitAt(0) * 37) % 360;
    final bgColor =
        HSLColor.fromAHSL(1.0, hue.toDouble(), 0.55, 0.45).toColor();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(size / 4),
      ),
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.4,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  /// Under the chart and the outcomes: the market's option card, as the
  /// Investing screens' (founder, 4 November 2026: "like squares";
  /// kute_action_cards.dart), alone, so one compact full-width row
  /// (founder, 7 November 2026, the big card with the rules' first lines:
  /// "way too much"), saying when the market ends and opening its rules,
  /// how it resolves, its stats and what people wrote under it.
  /// The stats (24h volume, volume, liquidity) go in with the sheet
  /// rather than sitting on this screen (owner decision); when the market
  /// closes is already one of the sheet's own rows, so the end date is not
  /// among them.
  /// [desk]: the right column's card (EXPANDED), whose sheet leaves out
  /// the figures the column already shows as squares.
  Widget _buildRulesRow({bool desk = false}) => Consumer(
        builder: (context, statsRef, _) {
          final over = _isOverFor(statsRef);
          return KuteActionCardGrid(
            key: const ValueKey('poly-market-options'),
            cards: [
              polyRulesCard(
                context,
                subtitle: polyRulesCardLine(
                  context.l10n,
                  endDate: event.endDate,
                  ended: over,
                  locale: Localizations.localeOf(context).toString(),
                ),
                onTap: () => showPolyRulesSheet(
                  context,
                  event,
                  stats: desk
                      ? const []
                      : polyMarketStats(
                    context.l10n,
                    volume24hr: event.volume24hr,
                    volume: event.volume,
                    liquidity: event.liquidity,
                    endDate: null,
                    ended: over,
                    money: (v) => _formatVolume(statsRef, v),
                  ),
                ),
              ),
            ],
          );
        },
      );

  // ── The market desk's right column (EXPANDED; kute_desk_market.dart) ──

  /// An event's outcomes as slivers: its ladder, a game's board and "More
  /// markets", or the outcome list. On a phone and MEDIUM under the chart;
  /// on EXPANDED ([desk]) the right column's, at the column's width (a
  /// game's Winner row is then the column's own side buttons, not twice).
  Widget _outcomeSlivers(AppColorsExtension c, {bool desk = false}) =>
      Consumer(
        // Own Consumer, returning slivers: it rebuilds when the order of
        // the outcomes changes; a price tick repaints the one row (or
        // board button) it moved. A game shows its main lines as a board
        // and the rest of its markets under "More markets"; any other
        // event with many outcomes keeps the one outcome list. A Yes/No
        // market has neither: its two buttons carry both chances.
        builder: (context, priceRef, _) => _ladder != null
            ? _buildLadder(priceRef, c)
            : _showsGameLines
                ? _buildGameMarkets(priceRef, c, desk: desk)
                : _buildMultiOutcomeList(priceRef, c),
      );

  /// EXPANDED: the market's figures (24h volume, total volume, liquidity,
  /// when it ends) under the chart as one row of the position page's stat
  /// squares across the left side (founder, 25 November 2026: "the actual
  /// predictions should be on the right side"; the numbers under the
  /// chart, as on the Investing page). Each figure once: the Rules sheet
  /// opened from the column leaves them out.
  Widget _buildDeskFigures(AppColorsExtension c) => Consumer(
        builder: (context, ref, _) {
          final stats = polyMarketStats(
            context.l10n,
            volume24hr: event.volume24hr,
            volume: event.volume,
            liquidity: event.liquidity,
            endDate: event.endDate,
            ended: _isOverFor(ref),
            money: (v) => _formatVolume(ref, v),
            locale: Localizations.localeOf(context).toString(),
          );
          if (stats.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
            child: IntrinsicHeight(
              key: const ValueKey('poly-desk-figures'),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < stats.length; i++) ...[
                    if (i > 0) SizedBox(width: 10.w),
                    Expanded(
                      child: PositionStatTile(
                        label: stats[i].label,
                        value: Text(stats[i].value,
                            maxLines: 1, style: positionTileValueStyle(c)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      );

  /// The right column at rest: the page's outcome buttons (the trade
  /// row's pills, taller; a game's sides), what the person holds here
  /// (the Portfolio's row, opening the position), then what is bet on:
  /// an event's outcomes or a game's board and markets, each with its
  /// own Yes / No ([_outcomeSlivers]), and last the Rules card. Its top on
  /// the line the figure under the header starts on; it scrolls on its
  /// own. The figures are under the chart ([_buildDeskFigures]).
  Widget _buildDeskColumn(AppColorsExtension c) => Consumer(
        builder: (context, ref, _) {
          final trades = _deskTrades(ref);
          final sides = trades.isEmpty ? _deskGameSides(ref) : const [];
          final held = [
            for (final p in ref.watch(polymarketActivePositionsProvider))
              if (_holdsHere(p)) p,
          ];
          final gap = SizedBox(height: kKuteActionCardGap.h);
          return CustomScrollView(
            key: const ValueKey('poly-desk-column'),
            primary: false,
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                // From the window's top, on the header's own line
                // (founder, 25 November 2026: "right bar must be more
                // towards the top").
                padding: const EdgeInsets.only(
                    top: kuteDeskColumnTop, bottom: kuteDeskGutter),
                sliver: SliverMainAxisGroup(slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (trades.isNotEmpty) ...[
                          Row(
                            key: const ValueKey('poly-desk-buttons'),
                            children: [
                              for (var i = 0; i < trades.length; i++) ...[
                                if (i > 0)
                                  SizedBox(width: kKuteActionCardGap.w),
                                Expanded(
                                  flex: trades[i].flex,
                                  child: KuteBarTradePill(
                                      trade: trades[i],
                                      height: kuteDeskButtonHeight),
                                ),
                              ],
                            ],
                          ),
                          gap,
                        ],
                        if (sides.isNotEmpty) ...[
                          Row(
                            key: const ValueKey('poly-desk-buttons'),
                            children: [
                              for (var i = 0; i < sides.length; i++) ...[
                                if (i > 0)
                                  SizedBox(width: kKuteActionCardGap.w),
                                Expanded(child: sides[i]),
                              ],
                            ],
                          ),
                          gap,
                        ],
                        if (held.isNotEmpty) ...[
                          PortfolioCardList(rows: [
                            for (final p in held)
                              PolyPositionRow(
                                  key: ValueKey('desk-position-${p.tokenId}'),
                                  position: p),
                          ]),
                          gap,
                        ],
                        // Then its resting orders, each with its Cancel.
                        PolyMarketOrders(here: _orderHere),
                      ],
                    ),
                  ),
                  if (!event.isBinary) ...[
                    // Send mode's bar brings the outcomes up to here.
                    SliverToBoxAdapter(
                        child: SizedBox(
                            key: _outcomesAnchor, width: double.infinity)),
                    _outcomeSlivers(c, desk: true),
                    SliverToBoxAdapter(child: gap),
                  ],
                  SliverToBoxAdapter(child: _buildRulesRow(desk: true)),
                ]),
              ),
            ],
          );
        },
      );

  /// The right column's pills: a round past its cutoff its one pill to
  /// the next round; a Yes / No market its pair; anything else none (a
  /// game's sides are [_deskGameSides]).
  List<KuteBarTrade> _deskTrades(WidgetRef ref) {
    if (_nextRoundTrade() case final next?) return [next];
    if (event.isBinary) return _binaryTrades(ref);
    return const [];
  }

  /// A game's winner sides for the right column (two teams, three with a
  /// draw), as the board's Winner row draws them: the side's name and
  /// crest over its chance, a slab of its chart line's colour, the same
  /// slip and the same tap signal. Empty for anything else.
  List<Widget> _deskGameSides(WidgetRef ref) {
    if (event.isBinary || !_showsGameLines) return const [];
    final l10n = context.l10n;
    final teams = event.teams.isNotEmpty ? event.teams : _fetchedTeams;
    final lineColors = {
      for (final line in _gameWinnerLines(ref)) line.tokenId: line.color,
    };
    void tapped() => TrackingService.track('live_game_line_tapped', params: {
          'line_kind': 'moneyline',
          if (event.category.isNotEmpty)
            'category': event.category.toLowerCase(),
        });
    double live(String? token, double fallback) =>
        _livePriceFor(ref, token, fallback);
    Widget button(String id, String label, double price, Color? line,
            String? crest, VoidCallback onTap) =>
        PolyGameSideButton(
          key: ValueKey('poly-desk-side-$id'),
          label: label,
          crestUrl: crest,
          pctText: _formatPctShort(price),
          lineColor: line,
          height: kuteDeskButtonHeight,
          onTap: () {
            tapped();
            onTap();
          },
        );
    final wdl = _detectWDLOutcomes();
    if (wdl != null) {
      final names =
          gameShortSideNames(wdl.teamAName, wdl.teamBName, teams: teams);
      final colors = gameSideColors(event.title, wdl.teamAName, wdl.teamBName);
      return [
        button(
            'a',
            names.$1,
            live(wdl.teamA.tokenId, wdl.teamA.price),
            lineColors[wdl.teamA.tokenId] ?? colors.$1,
            PolymarketEvent.logoFromTeams(teams, wdl.teamAName),
            () => _openThreeWaySlip(wdl, 0, lineColors: lineColors)),
        button(
            'draw',
            l10n.betDraw,
            live(wdl.draw.tokenId, wdl.draw.price),
            lineColors[wdl.draw.tokenId],
            null,
            () => _openThreeWaySlip(wdl, 1, lineColors: lineColors)),
        button(
            'b',
            names.$2,
            live(wdl.teamB.tokenId, wdl.teamB.price),
            lineColors[wdl.teamB.tokenId] ?? colors.$2,
            PolymarketEvent.logoFromTeams(teams, wdl.teamBName),
            () => _openThreeWaySlip(wdl, 2, lineColors: lineColors)),
      ];
    }
    bool yesNo(String a, String b) =>
        a.toLowerCase() == 'yes' && b.toLowerCase() == 'no';
    final ml = polyGameLinesFor(ref, event).moneyline;
    if (ml != null && !yesNo(ml.sideA, ml.sideB)) {
      final colors = gameSideColors(event.title, ml.sideA, ml.sideB);
      final lineA = lineColors[ml.tokenA] ?? colors.$1;
      final lineB = lineColors[ml.tokenB] ?? colors.$2;
      final priceA = live(ml.tokenA, ml.priceA);
      final priceB = live(ml.tokenB, (1 - priceA).clamp(0.0, 1.0).toDouble());
      void open(bool a) => _openLineBetSlip(ml.toOutcome(),
          second: !a, pos: ml.sideA, neg: ml.sideB, colors: [lineA, lineB]);
      return [
        button('a', ml.sideA, priceA, lineA,
            PolymarketEvent.logoFromTeams(teams, ml.sideA), () => open(true)),
        button('b', ml.sideB, priceB, lineB,
            PolymarketEvent.logoFromTeams(teams, ml.sideB), () => open(false)),
      ];
    }
    final own = event.outcomes;
    if (own.length == 2 &&
        !yesNo(own[0].name, own[1].name) &&
        !own.any((o) => o.hasYesNo)) {
      final colors = gameSideColors(event.title, own[0].name, own[1].name);
      final fills = [
        lineColors[own[0].tokenId] ?? colors.$1,
        lineColors[own[1].tokenId] ?? colors.$2,
      ];
      return [
        for (final (i, o) in own.indexed)
          button(
              i == 0 ? 'a' : 'b',
              o.name,
              live(o.tokenId, o.price),
              fills[i],
              PolymarketEvent.logoFromTeams(teams, o.name) ?? o.imageUrl,
              () => _openBetSlip(o.name.toLowerCase(), lineColors: {
                    for (final (j, side) in own.indexed)
                      if (side.tokenId != null) side.tokenId!: fills[j],
                  })),
      ];
    }
    return const [];
  }

  /// The outcome list of an event with many outcomes, as slivers (its
  /// rows are built as they scroll into view).
  Widget _buildMultiOutcomeList(WidgetRef ref, AppColorsExtension c) {
    // Soccer-style W/D/L match? If the event is a sports vs-event
    // (we already detect team names) and there are exactly 3
    // outcomes — Team A win / Draw / Team B win — render a compact
    // 3-pill row with the actual odds instead of the verbose
    // "Will Portugal win on 2026-06-10?" question-list. Sums up
    // to ~100% across the three buttons so the user can read the
    // implied probabilities at a glance. Each pill follows its own price.
    final soccerLayout = _buildSoccerWDLRow(c);
    if (soccerLayout != null) return SliverToBoxAdapter(child: soccerLayout);

    // Drop resolved (eliminated) outcomes from the market-detail
    // legend — they sit at ≤ 0.5¢ and just clutter the list with
    // teams that physically can't win anymore. Bet slip still
    // exposes them via its `Show resolved (N)` collapsible so a
    // user who wants to verify a specific elimination can scroll
    // through. Matches polymarket.com's "Hide resolved" default
    // behaviour on the market page. Most likely first, watched as an
    // order: a tick that moves no outcome past another rebuilds nothing
    // here.
    final sorted = _listOrderWatched(ref);
    // The colour of each outcome's line on the chart above, by token: a
    // row takes it for its dot and its figure; an outcome the chart does
    // not draw has neither.
    final lineColors = _isGameSheet
        ? {
            for (final line in _gameWinnerLines(ref)) line.tokenId: line.color,
          }
        : {
            for (final line in _chartedOutcomes(ref, _bettableWatched(ref)))
              line.outcome.tokenId!: line.color,
          };
    _listLineColors = lineColors;
    // A football match's Exact Score: a score list, by result.
    final exact = _buildExactScoreList(sorted, lineColors);
    if (exact != null) return exact;
    // A count market marks the range its tally is in now.
    final count = _currentTweetCount(ref);
    final nowLabel = context.l10n.polyCountNow;
    return _ExpandableOutcomeLegend(
      outcomes: sorted,
      livePriceFor: _shownChanceFor,
      nameFor: _rowName,
      lineColorFor: (o) => lineColors[o.tokenId],
      sideLabelsFor: _sideLabelsFor,
      noteFor: count == null
          ? null
          : (o) {
              final b = polyCountBracket(o.name);
              final inRange = b != null &&
                  count >= b.min &&
                  (b.max == null || count <= b.max!);
              return inRange ? nowLabel : null;
            },
      // Tap a candidate → open its own full-screen binary detail, or the
      // slip in its line's colour for an outcome with no Yes / No.
      onPickOutcome: (o) => _openCandidateDetail(o, lineColors: lineColors),
    );
  }

  /// An Exact Score event's rows as a score list ([PolyExactScoreList]);
  /// null for any other event.
  Widget? _buildExactScoreList(
      List<PolymarketOutcome> sorted, Map<String, Color> lineColors) {
    if (!polyIsExactScoreList(event.outcomes, title: event.title)) return null;
    final teams = _detectSportsTeams();
    final unpriced = ref.read(livePriceProvider).unpriced;
    final prices = ref.read(livePriceProvider).prices;
    return PolyExactScoreList(
      outcomes: sorted,
      chanceFor: _shownChanceFor,
      sortChance: (o) => polyShownChanceOf(prices, unpriced, o),
      // As the plain list: the outcome's own Yes / No sheet.
      onPick: (o) => _openCandidateDetail(o, lineColors: lineColors),
      homeName: teams?.teamA ?? '',
      awayName: teams?.teamB ?? '',
      homeCrest: teams?.imageA,
      awayCrest: teams?.imageB,
      homeAbbr: teams == null ? null : _teamAbbreviation(teams.teamA),
      awayAbbr: teams == null ? null : _teamAbbreviation(teams.teamB),
    );
  }

  /// Detects the soccer Win/Draw/Lose shape and returns the three mapped
  /// outcomes with their display names, or null. Shared by the WDL pill
  /// row and the chart so both colour Team A / Draw / Team B identically.
  ({
    PolymarketOutcome teamA,
    PolymarketOutcome draw,
    PolymarketOutcome teamB,
    String teamAName,
    String teamBName,
  })? _detectWDLOutcomes() => polyWdlOutcomes(event, _detectSportsTeams());

  /// Returns a 3-pill Win/Draw/Lose row when the event matches the
  /// soccer-match shape, otherwise null.
  Widget? _buildSoccerWDLRow(AppColorsExtension c) {
    final wdl = _detectWDLOutcomes();
    if (wdl == null) return null;
    final teamAOutcome = wdl.teamA;
    final drawOutcome = wdl.draw;
    final teamBOutcome = wdl.teamB;
    final short = gameShortSideNames(wdl.teamAName, wdl.teamBName,
        teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams);
    final teams = (teamA: short.$1, teamB: short.$2);
    // Solid slabs, each in exactly its outcome's chart-line colour (the
    // draw's too) in the ink that reads on it, so the buttons read as the
    // chart's traces
    // (never green and red, which read as up and down). Each card shows
    // the team/outcome name on top and its live percentage big
    // underneath. Tapping opens the match's three-way slip on it.
    final colors = _wdlLineColors(wdl);
    final lineColors = {
      for (final (o, line) in [
        (teamAOutcome, colors.teamA),
        (drawOutcome, colors.draw),
        (teamBOutcome, colors.teamB),
      ])
        if (o.tokenId != null) o.tokenId!: line,
    };
    Widget pill(PolymarketOutcome o, String label, Color line, int index) {
      // Match every other probability surface (hero/leader/legend): up to 3
      // decimals with trailing zeros trimmed, so a 49.75% outcome reads
      // "49.75%" and a longshot 1.25% reads "1.25%" instead of rounding to a
      // flat integer.
      return Expanded(
        child: Consumer(
          builder: (context, priceRef, _) => PolyGameSideButton(
            label: label,
            pctText: _formatPctShort(
                _livePriceFor(priceRef, o.tokenId, o.price)),
            accent: line,
            lineColor: line,
            onTap: () =>
                _openThreeWaySlip(wdl, index, lineColors: lineColors),
          ),
        ),
      );
    }

    return Row(
      children: [
        pill(teamAOutcome, teams.teamA, colors.teamA, 0),
        SizedBox(width: 8.w),
        pill(drawOutcome, context.l10n.betDraw, colors.draw, 1),
        SizedBox(width: 8.w),
        pill(teamBOutcome, teams.teamB, colors.teamB, 2),
      ],
    );
  }

  /// The colours of a soccer Win/Draw/Lose chart's three lines: each team
  /// its own ([gameSideColors]), the draw a third. The chart and the
  /// buttons under it both read this.
  ({Color teamA, Color draw, Color teamB}) _wdlLineColors(
      ({
        PolymarketOutcome teamA,
        PolymarketOutcome draw,
        PolymarketOutcome teamB,
        String teamAName,
        String teamBName,
      }) wdl) {
    return polyWdlLineColors(event, wdl);
  }

  /// Builds the chart against [ref] — the chart Consumer's ref, NOT the
  /// sheet's — so everything watched in here repaints the chart alone.
  /// A page of ladders charts its selected line; every other event is
  /// drawn by [polyEventChart], the one composition this page shares with
  /// the open-position page's chart on the desk.
  MarketChart? _buildChartBody(WidgetRef ref) {
    // A ladder charts its selected line alone, Over and Under, each tag
    // naming its side and line ("Over 8.5"): never six lines whose tags
    // all read "Total Corners".
    if (_ladder != null) return _buildLadderChart(ref);
    return polyEventChart(
      ref,
      context,
      event: event,
      teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams,
      sportsTeams: _detectSportsTeams(),
      height: _chartHeight,
      resolved: _isOverFor(ref),
      bought: (tokens) => _chartBought(ref, tokens),
    );
  }

  /// A match with a game behind it (two sides in the title, a game id):
  /// its header carries the score and its board the chances, so it has no
  /// headline of its own, and its chart draws the winner market only.
  bool get _isGameSheet => polyIsGameSheet(event, _detectSportsTeams());

  /// The lines of a game's chart ([polyGameWinnerLines]).
  List<PolyGameChartLine> _gameWinnerLines(WidgetRef ref) =>
      polyEventWinnerLines(ref, context,
          event: event,
          sportsTeams: _detectSportsTeams(),
          teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams);

  /// The outcomes the chart draws, each with its line's colour. On a game
  /// a team's own line takes its team colour by the one rule the whole
  /// sheet and the open-position screen share ([gameLineColor]: the
  /// title's first team the first colour), whatever its rank; every other
  /// line keeps the palette's.
  List<({PolymarketOutcome outcome, Color color})> _chartedOutcomes(
          WidgetRef ref, List<PolymarketOutcome> outcomes) =>
      polyEventChartedOutcomes(ref,
          event: event, sportsTeams: _detectSportsTeams(), outcomes: outcomes);

  /// The chart with the game's event markers (and what sits under it) when
  /// this is a match; the chart alone otherwise.
  Widget _gameChartSection(MarketChart chart) => polyGameChart(
        event: event,
        chart: chart,
        teams: event.teams.isNotEmpty ? event.teams : _fetchedTeams,
        sportsTeams: _detectSportsTeams(),
        source: widget.source,
      );

  /// A 5 or 15 minute round (`btc-updown-15m-1715250300`): the chart gets
  /// the short range row and opens on LIVE.
  bool get _isShortRound => polyChartIsShortRound(event.slug);

  /// The user's average price on each of [tokens] they hold, for the
  /// chart's dashed "Bought" line — the same basis the position sheet
  /// draws. Hot wallet only: a Ledger sheet shares the market, not the
  /// account, so it shows none.
  List<MarketChartBought> _chartBought(WidgetRef ref, List<String> tokens) {
    if (widget.ledgerWalletId != null || tokens.isEmpty) return const [];
    final held = ref.watch(polymarketActivePositionsProvider);
    return [
      for (final p in held)
        if (p.tokenId != null && p.size > 0 && tokens.contains(p.tokenId))
          MarketChartBought(
            tokenId: p.tokenId!,
            price: polymarketPositionCostBasis(ref, p) / p.size,
          ),
    ];
  }

  /// True when the event's two outcomes are a literal YES / NO pair — i.e. a
  /// prop / sub-question about the match ("Both Teams to Score", "Over/Under
  /// X", "Total Corners", a Halftime question) rather than a MONEYLINE ("Team A
  /// vs Team B" winner, whose outcomes carry the team names). Team-name side
  /// labels must apply ONLY to moneylines; a Yes/No prop whose TITLE merely
  /// contains "vs." ("Spain vs. Cabo Verde: Both Teams to Score") must read
  /// Yes/No, not "Spain"/"Verde" (img62).
  bool get _isYesNoProp {
    if (event.outcomes.length != 2) return false;
    final names =
        event.outcomes.map((o) => o.name.toLowerCase().trim()).toSet();
    return names.contains('yes') && names.contains('no');
  }

  /// Resolve the two side labels for a sub-market [name].
  ///   - A literal Yes/No PROP (Both Teams to Score, O/U, Total Corners,
  ///     Halftime …) → "Yes" / "No". The title may still contain "vs." (it
  ///     names the match) but the question is a yes/no ABOUT the match, not
  ///     "who wins", so team names are wrong here.
  ///   - A plain "A vs B" moneyline → the reliably-detected team names
  ///     (`_detectSportsTeams`, same source as the vs-header) instead of
  ///     fragile free-text parsing.
  ///   - Over/Under, spread, handicap, NRFI, etc. → the name-based helper
  ///     (OVER/UNDER, team + line, Yes/No …).
  ({String pos, String neg}) _sideLabelsFor(String name) {
    // Memoised: the legend calls this once per row on every rebuild, and the
    // answer only depends on the (immutable) name and the detected teams.
    final cached = _sideLabelMemo[name];
    if (cached != null) return cached;
    final resolved = _computeSideLabelsFor(name);
    _sideLabelMemo[name] = resolved;
    return resolved;
  }

  ({String pos, String neg}) _computeSideLabelsFor(String name) {
    // Yes/No props short-circuit BEFORE any vs-detection — the outcomes are
    // the source of truth, not the title text. This also stops
    // `polymarketSideLabels`' own vs-regex from grabbing team names off a
    // "Team A vs. Team B: <yes/no question>" prop title.
    if (_isYesNoProp) return (pos: 'Yes', neg: 'No');
    final isVersus = _kNameVersusRegex.hasMatch(name);
    final structured = _kNameStructuredRegex.hasMatch(name);
    if (isVersus && !structured) {
      final teams = _detectSportsTeams();
      if (teams != null) return (pos: teams.teamA, neg: teams.teamB);
    }
    return polymarketSideLabels(name);
  }

  /// THE BAR IS THE YES / NO PAIR (founder, 4 November 2026: "On the
  /// Invest and Short and Yes and No, we have the new floating buttons but
  /// it should be the same"; kute_bar_context.dart, THE TRADE ROW): one
  /// prediction's two sides float at the foot as the bar's trade pills, in
  /// the green and red the pinned pair had, each naming the outcome it
  /// opens the slip on with its live price ("Yes 62%"), and at the row's
  /// end the round Sal button that sends the market to a friend ([bar]).
  /// Own Consumer: the two prices follow the live feed without rebuilding
  /// the sheet. An event (a multi-outcome list, a game's board) has no
  /// pair: a candidate opens its own Yes / No page, and the bar is the
  /// page's Sal pill.
  Widget _buildTradeBar(KuteBarContext bar, {bool inPlace = false}) {
    // A crypto Up-or-Down round in play past its cutoff (crypto_round.dart's
    // polyRoundBetCutoff: two minutes into a 5m round, the last 3, 5 and
    // 10 minutes of a 15m, 1h and 4h one) is read-only: from then on only
    // the next round is bet (founder, 12 November 2026; a tap on its Up or
    // Down opens no slip, BetSlipSheet.show). The bar's one pill opens the
    // next round. Before the cutoff the round is bet here as any market.
    final round = polyCryptoRoundOf(event.slug, endDate: event.endDate);
    final roundNow = DateTime.now();
    final cutoff =
        round == null ? null : polyRoundBetCutoff(round.window.inMinutes);
    if (round != null && cutoff != null && _roundCutoffTimer == null) {
      final closesAt = round.end.subtract(cutoff);
      if (closesAt.isAfter(roundNow)) {
        _roundCutoffTimer = Timer(closesAt.difference(roundNow), () {
          if (mounted) setState(() {});
        });
      }
    }
    // EXPANDED: the pill is the right column's ([_deskTrades]).
    if (_nextRoundTrade() case final next? when !inPlace) {
      return KuteBarContextScope(
        barContext: KuteBarContext.trade(
          trades: [next],
          share: KuteBarShare(barContext: bar),
          category: SearchCategory.predictions,
          searchHint: context.l10n.searchPredictionsHint,
          source: 'predictions',
        ),
        child: const SizedBox.shrink(),
      );
    }
    // EXPANDED: the slip is open in the right pane and its button is
    // there; the floating bar stays away (founder, 24 November 2026).
    if (inPlace) {
      return KuteBarContextScope(
        barContext: const KuteBarContext.hidden(),
        child: const SizedBox.shrink(),
      );
    }
    if (!event.isBinary) {
      return const SizedBox.shrink();
    }
    return Consumer(builder: (context, priceRef, _) {
      final sending = widget.sendPick != null;
      return KuteBarContextScope(
        barContext: KuteBarContext.trade(
          trades: _binaryTrades(priceRef),
          share: sending ? null : KuteBarShare(barContext: bar),
          category: SearchCategory.predictions,
          searchHint: context.l10n.searchPredictionsHint,
          source: 'predictions',
        ),
        child: const SizedBox.shrink(),
      );
    });
  }

  /// A round in play past its cutoff, read-only here: the one pill that
  /// opens the next round ([_buildTradeBar]); null for any other market,
  /// and in send mode.
  KuteBarTrade? _nextRoundTrade() {
    final round = polyCryptoRoundOf(event.slug, endDate: event.endDate);
    if (round == null ||
        widget.sendPick != null ||
        !polyRoundBuyClosed(event.slug,
            endDate: event.endDate, now: DateTime.now())) {
      return null;
    }
    final use24h = MediaQuery.maybeAlwaysUse24HourFormatOf(context) ?? false;
    return KuteBarTrade(
      id: 'next-round',
      label: context.l10n.predictNextWindow(polyRoundClock(round.end,
          locale: context.l10n.localeName, use24h: use24h)),
      onTap: () => _openNextRound(round),
    );
  }

  /// A Yes / No market's two trade pills, as the trade row shows them
  /// ([_buildTradeBar]; on EXPANDED the right column's buttons).
  List<KuteBarTrade> _binaryTrades(WidgetRef priceRef) {
    {
      // The two written off the one price, so they add up to 100.
      final sides = formatPolyChancePair(_liveYesPrice(priceRef));
      // Semantic side labels: Over/Under → OVER/UNDER, moneyline → the two
      // teams (from the reliable vs-header detector), spread → team +
      // line, etc. — Yes/No is meaningless here.
      final title = _sideLabelsFor(event.title);
      // Each pill names the outcome it opens the slip on: the title's pair
      // matched to the outcomes by name (the slip reads it the same way),
      // else the outcomes' own names.
      final names = [for (final o in event.outcomes) o.name];
      final labels = () {
        if (names.length != 2) return title;
        final positive = polymarketPositiveIndex(names);
        final matched = polymarketBinarySideLabels(names, title);
        if (matched != null) {
          return (pos: matched[positive], neg: matched[1 - positive]);
        }
        final lower = names.map((n) => n.trim().toLowerCase()).toSet();
        if (lower.containsAll(const {'yes', 'no'})) return title;
        return (pos: names[positive], neg: names[1 - positive]);
      }();
      // YES / NO outcome tokens keep their localized display labels; any
      // other side label (teams, Over/Under, Up/Down) passes through.
      String side(String l) => l.toUpperCase() == 'YES'
          ? context.l10n.yes
          : l.toUpperCase() == 'NO'
              ? context.l10n.betNo
              : l;
      // SEND MODE (send_pick_session.dart): each pill says it sends
      // ("Send Yes 18.5%"), the green and red kept, and the round Sal
      // button is away: no look-only link while sending.
      final sending = widget.sendPick != null;
      String displayFor(String l) => sending
          ? sendPickTradeLabel(context.l10n, side(l))
          : side(l);
      return [
        KuteBarTrade(
          id: 'yes',
          label: displayFor(labels.pos),
          value: sides.first,
          fill: _kPolyGreen,
          onTap: () => _openBetSlip('yes'),
        ),
        KuteBarTrade(
          id: 'no',
          label: displayFor(labels.neg),
          value: sides.second,
          fill: _kPolyRed,
          onTap: () => _openBetSlip('no'),
        ),
      ];
    }
  }

  /// The round after [round] (the one in play this sheet shows read-only):
  /// read from its series and opened as its own market, where it can be
  /// bet. "No prices yet" while Polymarket does not list it.
  Future<void> _openNextRound(PolyCryptoRound round) async {
    HapticFeedback.selectionClick();
    final next = await ref.read(polyRoundWindowReaderProvider)(
        round.asset,
        round.end.millisecondsSinceEpoch ~/ 1000,
        round.window.inMinutes);
    if (!mounted) return;
    if (next == null || next.closed || !next.active) {
      showMessageSnackBar(
          context: context,
          message: context.l10n.predictRoundNoPricesYet,
          error: false);
      return;
    }
    MarketDetailSheet.show(context,
        event: polyRoundAsEvent(next, fallbackTitle: event.title),
        onDeposit: widget.onDeposit,
        ledgerWalletId: widget.ledgerWalletId,
        source: widget.source);
  }

  /// Tap a multi-outcome row. Only TRUE candidate-pickers — where the
  /// outcome carries its own Yes/No tokens (`noTokenId`) — open a
  /// full-screen Yes/No binary detail. Pure pick-one multis, Over/Under
  /// legs, and any single-token outcome bet directly (no Yes/No step);
  /// sports Win/Draw/Lose already routes through `_buildSoccerWDLRow`.
  ///
  /// [lineColors] are the chart's line colours by token: a slip opened
  /// straight on an outcome wears its line's colour.
  void _openCandidateDetail(PolymarketOutcome cand,
      {Map<String, Color> lineColors = const {}}) {
    final hasYesNo = cand.noTokenId != null && cand.noTokenId!.isNotEmpty;
    if (!hasYesNo) {
      _openBetSlip(cand.name.toLowerCase(), lineColors: lineColors);
      return;
    }
    HapticFeedback.lightImpact();
    // EXPANDED: the outcome's own chart is a line on this one; a tap
    // picks it in the slip on the right, on its Yes in its line's colour.
    if (_slipInPlace) {
      final named = _sideLabelsFor(cand.name);
      _openLineBetSlip(cand,
          second: false,
          pos: named.pos,
          neg: named.neg,
          colors: [lineColors[cand.tokenId], null]);
      return;
    }
    final yes = cand.price.clamp(0.0, 1.0);
    // Resolve the candidate's real crest ("Portugal" → flag) — Gamma ships
    // the generic league ball as every sub-market's icon, so cand.imageUrl
    // is useless for sports. Baking the crest into the synthetic event's
    // imageUrl fixes the drilled header, the bet slip AND the optimistic
    // position icon in one spot. Teams are deliberately NOT copied onto the
    // synthetic event: displayIconUrl would match nothing against "Yes"/"No"
    // and fall back to the HOME crest even on away/Draw drill-ins.
    final crest = PolymarketEvent.logoFromTeams(
      event.teams.isNotEmpty ? event.teams : _fetchedTeams,
      cand.name,
    );
    final binaryEvent = PolymarketEvent(
      id: '${event.id}-${cand.name}',
      slug: event.slug,
      // The candidate by its name on the event (a share link names it so);
      // the page, its slip and its cards are titled by the market's own
      // question, never the bare name ("December 31, 2026").
      title: cand.name,
      marketQuestion: polyMarketDisplayTitle(event.title,
          question: cand.question, itemTitle: cand.name),
      imageUrl: crest ?? cand.imageUrl ?? event.imageUrl,
      volume: cand.volume ?? 0,
      liquidity: event.liquidity,
      category: event.category,
      tags: event.tags,
      endDate: event.endDate,
      conditionId: cand.conditionId ?? event.conditionId,
      outcomes: [
        PolymarketOutcome(
          name: 'Yes',
          price: yes,
          tokenId: cand.tokenId,
          conditionId: cand.conditionId,
          gammaMarketId: cand.gammaMarketId,
        ),
        PolymarketOutcome(
          name: 'No',
          price: (1.0 - yes).clamp(0.0, 1.0),
          tokenId: cand.noTokenId,
          conditionId: cand.conditionId,
          gammaMarketId: cand.gammaMarketId,
        ),
      ],
      // Deliberately NOT carrying streamUrl/isLive here: the livestream
      // toggle stays on the parent event sheet only, not the drilled-in
      // Yes/No screen.
      // Force plain Yes/No — the title is a single question ("Will the match
      // end in a draw?"), which the vs-team parser would otherwise mangle
      // into a bogus two-team header.
      isSyntheticBinary: true,
    );
    MarketDetailSheet.show(
      context,
      event: binaryEvent,
      onDeposit: widget.onDeposit,
      ledgerWalletId: widget.ledgerWalletId,
      source: widget.source,
      sendPick: widget.sendPick,
    );
  }

  /// [lineColors] (by token) tint the slip in the picked outcome's chart
  /// line colour; Yes / No and Up / Down keep the slip's green and red.
  void _openBetSlip(String? outcome,
      {Map<String, Color> lineColors = const {}, bool quiet = false}) {
    if (!quiet) HapticFeedback.mediumImpact();
    openingBetSlip = true;
    int idx = 0;
    if (outcome != null) {
      idx = event.outcomes.indexWhere((o) => o.name.toLowerCase() == outcome);
      if (idx < 0 &&
          (outcome == 'yes' || outcome == 'no') &&
          event.outcomes.length == 2) {
        // The sticky pair's green / red sides on a market whose outcomes
        // are not called Yes/No (Up/Down, two teams): the side tapped,
        // by position. Defaulting to the first outcome opened a DOWN tap
        // on UP.
        final positive =
            polymarketPositiveIndex([for (final o in event.outcomes) o.name]);
        idx = outcome == 'yes' ? positive : 1 - positive;
      }
      if (idx < 0) idx = 0;
    }
    // Intent signal — user picked an outcome and is opening the slip.
    // Carries category + the outcome enum (yes/no/multi) so the
    // funnel can split predictions placement by market type.
    final String outcomeType;
    if (outcome == null) {
      outcomeType = 'multi';
    } else if (outcome == 'yes' || outcome == 'no') {
      outcomeType = outcome;
    } else {
      outcomeType = 'multi';
    }
    if (!quiet) {
      TrackingService.track('prediction_outcome_tapped', params: {
        'outcome_type': outcomeType,
        if (event.category.isNotEmpty)
          'category': event.category.toLowerCase(),
      });
    }
    // Carry the resolved side labels (moneyline team names, OVER/UNDER …)
    // so the slip's toggle + CTA match the detail buttons exactly.
    final labels = _sideLabelsFor(event.title);
    // Each outcome's line colour, for the slip to wear. An Up / Down
    // market's lines are already the slip's own green and red.
    final colors = [
      for (final o in event.outcomes)
        event.isBinary
            ? null
            : switch (lineColors[o.tokenId]) {
                AppColors.marketUp || AppColors.marketDown => null,
                final c => c,
              },
    ];
    final outcomeColors = colors.any((c) => c != null) ? colors : null;
    BetSlipSheet.show(
      _slipContext,
      event: event,
      negRisk: event.negRisk,
      marketQuestion: event.displayTitle,
      marketSlug: event.slug,
      marketImage: event.imageUrl,
      outcomes: event.outcomes,
      initialOutcomeIndex: idx,
      onDeposit: widget.onDeposit,
      ledgerWalletId: widget.ledgerWalletId,
      marketCategory: event.category,
      marketEndAt: event.endDate,
      sideLabelPos: labels.pos,
      sideLabelNeg: labels.neg,
      outcomeColors: outcomeColors,
      source: widget.source,
      sendPick: widget.sendPick,
    );
  }
}

/// Indices into an event's outcomes, compared by value: what a price
/// selector hands back so a widget rebuilds only when the list it shows
/// changes, not on every tick.
class _IndexKey {
  final List<int> indices;
  const _IndexKey(this.indices);

  @override
  bool operator ==(Object other) {
    if (other is! _IndexKey || other.indices.length != indices.length) {
      return false;
    }
    for (var i = 0; i < indices.length; i++) {
      if (other.indices[i] != indices[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(indices);
}

/// The outcome rows of a market sheet, as a sliver: only the rows on (or
/// near) the screen are built, so a game with 300 markets builds the
/// dozen in view. Each row's figures follow that row's own price
/// ([livePriceFor], read against the row's own ref).
class _ExpandableOutcomeLegend extends StatefulWidget {
  final List<PolymarketOutcome> outcomes;

  /// The chance a row shows; null for none ("—").
  final double? Function(WidgetRef ref, PolymarketOutcome o) livePriceFor;

  /// The colour of an outcome's line on the chart, null when the chart
  /// draws none for it. A row with a line shows its figure in that colour
  /// and, when it has no image, a small dot of it before the name.
  final Color? Function(PolymarketOutcome)? lineColorFor;

  /// Tapping a row routes here. Multi-outcome events surface each
  /// sub-market as a tappable row — the Polymarket web pattern —
  /// instead of collapsing everything into a single "Predict" CTA.
  final void Function(PolymarketOutcome)? onPickOutcome;

  /// Name of the currently-picked candidate (highlights its row).
  /// Resolves the per-row side labels (moneyline → team names, O/U →
  /// OVER/UNDER …). Falls back to the name-based helper when null.
  final ({String pos, String neg}) Function(String)? sideLabelsFor;

  /// A short caption under a row's name (a count market's "Now" on the
  /// range its tally is in); null for none.
  final String? Function(PolymarketOutcome)? noteFor;

  /// The name a row shows; the outcome's own when null.
  final String Function(PolymarketOutcome)? nameFor;
  const _ExpandableOutcomeLegend({
    required this.outcomes,
    required this.livePriceFor,
    this.lineColorFor,
    this.onPickOutcome,
    // TODO(dead-code): optional parameter never passed — candidate for removal.
    this.sideLabelsFor,
    this.noteFor,
    this.nameFor,
  });

  @override
  State<_ExpandableOutcomeLegend> createState() =>
      _ExpandableOutcomeLegendState();
}

class _ExpandableOutcomeLegendState extends State<_ExpandableOutcomeLegend> {
  /// Bucket a sub-market name into a section. Sports events mix Moneyline /
  /// Spread / Totals (O/U) / Props (NRFI etc.) in one list — grouping makes
  /// that scannable. Pure candidate-pickers (e.g. World Cup teams) all land
  /// in 'Other', so they render as a single headerless list.
  ///
  /// Memoised per name: `build` groups EVERY outcome on every rebuild, and a
  /// price tick rebuilds this legend.
  final Map<String, String> _groupMemo = {};

  String _groupFor(String name) => _groupMemo[name] ??= _computeGroupFor(name);

  String _computeGroupFor(String name) {
    final n = name.toLowerCase();
    if (_kGroupTotalsRegex.hasMatch(n) && _kGroupDigitRegex.hasMatch(n)) {
      return 'Totals';
    }
    if (n.contains('spread') || _kGroupSpreadRegex.hasMatch(name)) {
      return 'Spread';
    }
    if (n.contains('nrfi') ||
        n.contains('yrfi') ||
        n.contains('first inning')) {
      return 'Props';
    }
    if (n.contains(' vs')) return 'Moneyline';
    return 'Other';
  }

  /// Localized display label for a `_groupFor` bucket. The bucket ids stay
  /// English (they double as sort keys); only the rendered header changes.
  String _groupLabel(BuildContext context, String g) {
    switch (g) {
      case 'Moneyline':
        return context.l10n.betGroupMoneyline;
      case 'Spread':
        return context.l10n.betGroupSpread;
      case 'Totals':
        return context.l10n.betGroupTotals;
      case 'Props':
        return context.l10n.betGroupProps;
      default:
        return context.l10n.betGroupOther;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final display = widget.outcomes;

    // Group by section, preserving the (price-sorted) order within each.
    const order = ['Moneyline', 'Spread', 'Totals', 'Props', 'Other'];
    final byGroup = <String, List<int>>{};
    for (int i = 0; i < display.length; i++) {
      (byGroup[_groupFor(display[i].name)] ??= []).add(i);
    }
    final groups = [
      ...order.where(byGroup.containsKey),
      ...byGroup.keys.where((g) => !order.contains(g)),
    ];
    final showHeaders = groups.length > 1;

    // One leading width for the whole list: the image's when any outcome
    // has one, the dot's when none has but the chart draws lines, and
    // none at all otherwise. Worked out once, not once per row.
    final anyImage =
        display.any((o) => PolyOutcomeLeading.hasImage(o.imageUrl));
    // Rows lead with the outcome's image, or with the dot of its chart
    // line when it has none ([PolyOutcomeLeading]); a list with neither
    // is text only.
    final leads = PolyOutcomeLeading.listLeads(
      anyImage: anyImage,
      anyLine: widget.lineColorFor != null &&
          display.any((o) => widget.lineColorFor!(o) != null),
    );

    // What the list shows, top to bottom; each entry is built only when
    // it scrolls into view.
    final entries = <Widget Function(BuildContext)>[];
    for (final g in groups) {
      if (showHeaders) {
        final first = entries.isEmpty;
        entries.add((context) => Padding(
              padding: EdgeInsets.only(
                  top: first ? 0 : 16.h, bottom: 4.h, left: 4.w),
              child: Text(
                _groupLabel(context, g).toUpperCase(),
                style: TextStyle(
                  color: c.textTertiary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ));
      }
      for (final i in byGroup[g]!) {
        entries.add((context) =>
            _buildRow(context, c, i, anyImage: anyImage, leads: leads));
      }
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, i) => Align(
          alignment: AlignmentDirectional.centerStart,
          child: entries[i](context),
        ),
        childCount: entries.length,
      ),
    );
  }

  /// A row's figure: its side's word (none for a side of one two-sided
  /// market) and the chance, which rolls the digits that changed. Keyed
  /// by the outcome, so a filter or a re-sort never rolls one row's
  /// chance from another's.
  Widget _rowFigure(
      PolymarketOutcome o, String? word, String figure, TextStyle style) {
    final rolling = RollingFigure(
      identity: o.tokenId ?? o.gammaMarketId ?? o.name,
      text: figure,
      style: style,
    );
    if (word == null) return rolling;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$word ',
          maxLines: 1,
          style: style,
          textHeightBehavior: const TextHeightBehavior(
            applyHeightToFirstAscent: false,
            applyHeightToLastDescent: false,
          ),
        ),
        rolling,
      ],
    );
  }

  Widget _buildRow(BuildContext context, AppColorsExtension c, int i,
      {required bool anyImage, required bool leads}) {
    final display = widget.outcomes;
    final lineColor = widget.lineColorFor?.call(display[i]);
    // No Yes/No market of its own: one side of a market whose other side
    // is another row ("No 7%" under Up would be Down's chance).
    final oneSide = !display[i].hasYesNo;
    // Semantic side labels for the chance pills (Over/Under, team names,
    // spread lines …) instead of a meaningless "Yes/No" on sports legs.
    // Plain markets keep the softer title-case Yes/No.
    final sl = widget.sideLabelsFor?.call(display[i].name) ??
        polymarketSideLabels(display[i].name);
    final posLabel = sl.pos == 'YES' ? context.l10n.yes : sl.pos;
    final negLabel = sl.neg == 'NO' ? context.l10n.betNo : sl.neg;
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: widget.onPickOutcome != null
          ? () {
              HapticFeedback.lightImpact();
              widget.onPickOutcome!(display[i]);
            }
          : null,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top-pad the leading so it lines up with the first line of
            // the name instead of vertically centering across the
            // wrapped lines of a long sub-market name.
            if (leads) ...[
              Padding(
                padding: EdgeInsets.only(top: anyImage ? 2.h : 6.h),
                child: PolyOutcomeLeading(
                  imageUrl: display[i].imageUrl,
                  lineColor: lineColor,
                  listHasImages: anyImage,
                ),
              ),
              SizedBox(width: 10.w),
            ],
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: () {
                  final name = Text(
                    widget.nameFor?.call(display[i]) ?? display[i].name,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.1,
                      height: 1.3,
                    ),
                  );
                  final note = widget.noteFor?.call(display[i]);
                  if (note == null) return name;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      name,
                      SizedBox(height: 2.h),
                      Text(
                        note,
                        style: TextStyle(
                          color: c.textTertiary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ],
                  );
                }(),
              ),
            ),
            // Yes / No chances stacked. Yes uses the per-outcome
            // accent color so the row's identity (May 31 = blue,
            // etc.) still reads at a glance; No sits beneath in
            // muted text. Asked for explicitly by the user — the
            // single-Yes render was hiding the implied opposite
            // side which matters on candidate-pickers.
            // Its own Consumer: a tick on this row's token repaints these
            // two figures, nothing else in the list.
            Consumer(builder: (context, priceRef, _) {
              final yes = widget.livePriceFor(priceRef, display[i]);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  () {
                    final style = TextStyle(
                      color: lineColor ?? c.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    );
                    // A side of one two-sided market (Up, Down, a player)
                    // is its own name: its chance alone. The figure rolls
                    // the digits that changed; the side's word stays put.
                    return _rowFigure(display[i], oneSide ? null : posLabel,
                        yes == null ? '—' : _formatPctShort(yes), style);
                  }(),
                  if (!oneSide && yes != null) SizedBox(height: 2.h),
                  if (!oneSide && yes != null) () {
                    // What the chance written above leaves of 100.
                    return _rowFigure(
                      display[i],
                      negLabel,
                      formatPolyChancePair(yes).second,
                      TextStyle(
                        color: c.textTertiary,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.1,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    );
                  }(),
                ],
              );
            }),
            if (widget.onPickOutcome != null) ...[
              SizedBox(width: 8.w),
              Icon(Icons.chevron_right_rounded,
                  color: c.textTertiary, size: 18.sp),
            ],
          ],
        ),
      ),
    );
  }
}

// The Yes / No pair is the floating bar's trade row ([_buildTradeBar] above,
// kute_bar_trade_row.dart).

/// A crypto round Gamma read by its window ([Btc5MinEvent]) as the thin
/// market the sheets open: its slug, title, end, image and the Up and
/// Down outcomes with their tokens. The round sheet resolves the asset
/// from the slug; the market sheet reads the rest by itself.
PolymarketEvent polyRoundAsEvent(Btc5MinEvent ev, {String? fallbackTitle}) =>
    PolymarketEvent(
      id: ev.slug,
      slug: ev.slug,
      title: ev.title.isNotEmpty ? ev.title : fallbackTitle ?? ev.slug,
      imageUrl: ev.image,
      volume: 0,
      volume24hr: 0,
      liquidity: 100000,
      category: 'crypto',
      endDate: ev.endDate,
      conditionId: ev.conditionId ?? '',
      outcomes: [
        PolymarketOutcome(
            name: 'Up',
            price: ev.upPrice,
            tokenId: ev.upTokenId,
            conditionId: ev.conditionId),
        PolymarketOutcome(
            name: 'Down',
            price: ev.downPrice,
            tokenId: ev.downTokenId,
            conditionId: ev.conditionId),
      ],
    );

/// Detail sheet for the 5-min Up/Down crypto markets. Mirrors the
/// standard `MarketDetailSheet` chrome (close button, the Instant chip,
/// gradient background) but the body is just a full-bleed
/// `CryptoPredictBanner` so the rich UI (live price hero, countdown
/// pill, Up/Down split, dedicated Up/Down CTAs, live chart with
/// target dashed line, trade ticker) all stays in one place — the
/// same widget rendered on the Predictions list.
class FiveMinMarketDetailSheet extends StatefulWidget {
  final PolymarketEvent event;
  final VoidCallback? onDeposit;
  final String? ledgerWalletId;

  /// The round length the sheet shows (a coin's row on Predictions ›
  /// Crypto › 5 Min, 15 Min, 1 Hour or 4 Hours opens its round at the
  /// page's length); null follows the shared choice.
  final int? minutes;

  /// EXPANDED: the side the panel's slip opens on, as a tap on the round
  /// card's Up (0) or Down (1) opens it (the Crypto pages' card's buttons
  /// open the page with it); null: the panel's own quiet Up.
  final int? initialSide;

  /// EXPANDED: the slip a card's Up / Down opened, shown in the panel
  /// from the first frame ([BetSlipSheet.presentOnPage]), as
  /// [MarketDetailSheet.initialSlip].
  final BetSlipSheet? initialSlip;

  const FiveMinMarketDetailSheet({
    super.key,
    required this.event,
    this.onDeposit,
    this.ledgerWalletId,
    this.minutes,
    this.initialSide,
    this.initialSlip,
  });

  static const routeName = 'polymarket-5min-market-detail-sheet';

  @override
  State<FiveMinMarketDetailSheet> createState() =>
      _FiveMinMarketDetailSheetState();

  static void show(
    BuildContext context, {
    required PolymarketEvent event,
    VoidCallback? onDeposit,
    String? ledgerWalletId,
    int? minutes,
    int? initialSide,
    BetSlipSheet? initialSlip,
  }) {
    // Skip the slide-up transition entirely when the OS asks to reduce
    // motion (the route still appears, just without the animated slide).
    Navigator.of(context, rootNavigator: true).push(
      // The detail sheet's rise (kute_page_route.dart): the settle easing
      // with the 0.97 → 1 scale, down on the close easing.
      KuteSheetPageRoute(
        settings: const RouteSettings(name: routeName),
        barrierColor: Colors.black.withValues(alpha: 0.4),
        // Two panes of its own on a wide window.
        form: false,
        builder: (_) => FastBetScope(
          active: ledgerWalletId == null && polyIsFastBetRound(event.slug),
          child: FiveMinMarketDetailSheet(
            event: event,
            onDeposit: onDeposit,
            ledgerWalletId: ledgerWalletId,
            minutes: minutes,
            initialSide: initialSide,
            initialSlip: initialSlip,
          ),
        ),
      ),
    );
  }

}

class _FiveMinMarketDetailSheetState extends State<FiveMinMarketDetailSheet> {
  PolymarketEvent get event => widget.event;
  VoidCallback? get onDeposit => widget.onDeposit;
  String? get ledgerWalletId => widget.ledgerWalletId;
  int? get minutes => widget.minutes;

  final GlobalKey _cardArea = GlobalKey();

  /// EXPANDED: the round card as it last built, for the right column
  /// (crypto_round_card.dart, CryptoRoundDeskSlot).
  final ValueNotifier<CryptoRoundHeroCard?> _deskCard =
      ValueNotifier<CryptoRoundHeroCard?>(null);

  /// The page header's height on EXPANDED, measured: the column's top.
  double _deskHeaderHeight = 52;

  @override
  void dispose() {
    _deskCard.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // The side the person clicked opens in the panel, counted as their
    // tap, ahead of the panel's own quiet open (which then finds it full).
    final side = widget.initialSide;
    if (side != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            kuteMarketFormFactor(context) == KuteFormFactor.expanded) {
          _openDefaultSlip(side);
        }
      });
    }
    // A card's Up / Down slip, already counted, into the panel.
    final slip = widget.initialSlip;
    if (slip != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        BetSlipSheet.presentOnPage(_cardArea.currentContext ?? context, slip);
      });
    }
  }

  /// The pane's slip (EXPANDED): the round card's own Up or Down, exactly
  /// as a tap on it opens it (the round it bets on now, rolling to the
  /// next at its cutoff; bet_slip_in_place.dart).
  void _openDefaultSlip(int side) {
    CryptoRoundHeroCard? card;
    void find(Element e) {
      if (card != null) return;
      if (e.widget case final CryptoRoundHeroCard found) {
        card = found;
        return;
      }
      e.visitChildElements(find);
    }

    final area = _cardArea.currentContext;
    if (area is Element) area.visitChildElements(find);
    final found = card;
    if (found == null) return;
    side == 1 ? found.onDown() : found.onUp();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final config = _resolveCryptoConfig(event);
    // A browser too narrow for the desk keeps the MEDIUM page.
    final form = kuteMarketFormFactor(context);
    final expanded = form == KuteFormFactor.expanded;
    // The rounds of this coin the person holds.
    bool holds(PolymarketPosition p) {
      final slug = p.eventSlug;
      final round = slug == null ? null : polyCryptoRoundOf(slug);
      return ledgerWalletId == null &&
          round != null &&
          polyRoundTicker(round.asset) == config.asset;
    }

    // EXPANDED: the chart as tall as the window allows over the fold
    // (the buttons and the prices are the right column's).
    final chartHeight = expanded
        ? kuteDeskChartHeight(MediaQuery.sizeOf(context).height,
            around: _deskHeaderHeight + 196)
        : 200.0;
    final header = Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
                child: Row(
                  children: [
                    const KuteCloseButton(),
                    const Spacer(),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: c.borderSubtle, width: 0.5),
                      ),
                      child: Text(
                        context.l10n.instant,
                        style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.1,
                        ),
                      ),
                    ),
                  ],
                ),
              );
    final page = Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (expanded)
                KuteDeskMeasure(
                  onHeight: (h) {
                    if (mounted && h != _deskHeaderHeight) {
                      setState(() => _deskHeaderHeight = h);
                    }
                  },
                  child: header,
                )
              else
                header,
              Expanded(
                child: SingleChildScrollView(
                  key: _cardArea,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // The heartbeat reads the spending wallet's
                      // positions, so a Ledger's round has none.
                      if (ledgerWalletId == null)
                        RoundHeartbeat(
                          asset: config.asset,
                          child: CryptoPredictBanner(
                            config: config,
                            onDeposit: onDeposit,
                            roundMinutes: minutes,
                            // EXPANDED: the live chart has the left pane.
                            chartHeight: chartHeight,
                          ),
                        )
                      else
                        CryptoPredictBanner(
                          config: config,
                          onDeposit: onDeposit,
                          ledgerWalletId: ledgerWalletId,
                          roundMinutes: minutes,
                          chartHeight: chartHeight,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );

    return Scaffold(
      backgroundColor: context.isDark
          ? context.colors.gradientBottom
          : context.colors.background,
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: PlatformSafeArea(
          child: BetSlipInPlaceHost(
            active: expanded,
            defaultOpener: _openDefaultSlip,
            child: switch (form) {
              KuteFormFactor.compact => page,
              KuteFormFactor.medium => kuteWideColumn(page),
              // EXPANDED: the slip is open in the right pane with its
              // button, and the round's own Up / Down sit at the left
              // pane's foot: the floating bar stays away, as on the
              // other market pages (_buildTradeBar, inPlace).
              // The market desk at rest (kute_desk_market.dart): the
              // round card's chart on the left, its Up / Down, the round
              // they bet on and its two prices in the right column; the
              // slip's side panel in the column's place once a side is
              // clicked.
              KuteFormFactor.expanded => KuteBarContextScope(
                  barContext: const KuteBarContext.hidden(),
                  child: CryptoRoundDeskSlot(
                    card: _deskCard,
                    child: Builder(
                      builder: (hostContext) => KuteDeskMarket(
                        open: BetSlipInPlaceHost.isOpenOf(hostContext),
                        gap: kuteDeskGutter - 16,
                        left: Padding(
                          padding:
                              const EdgeInsets.only(left: kuteDeskGutter - 16),
                          child: page,
                        ),
                        column: _deskColumn(holds),
                        panel: KuteWideSlipPane(holds: holds),
                      ),
                    ),
                  ),
                ),
            },
          ),
        ),
      ),
    );
  }

  /// The right column at rest (EXPANDED): the round card's own buttons,
  /// round line, quick amounts and prices (CryptoRoundDeskColumn), then
  /// the rounds of this coin the person holds, as the Portfolio lists them.
  Widget _deskColumn(bool Function(PolymarketPosition p) holds) =>
      ValueListenableBuilder<CryptoRoundHeroCard?>(
        valueListenable: _deskCard,
        builder: (context, card, _) => SingleChildScrollView(
          key: const ValueKey('poly-desk-column'),
          primary: false,
          padding: const EdgeInsets.only(
              top: kuteDeskColumnTop, bottom: kuteDeskGutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (card != null) CryptoRoundDeskColumn(card: card),
              Consumer(builder: (context, ref, _) {
                final held = [
                  for (final p in ref.watch(polymarketActivePositionsProvider))
                    if (holds(p)) p,
                ];
                if (held.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: EdgeInsets.only(top: kKuteActionCardGap.h),
                  child: PortfolioCardList(rows: [
                    for (final p in held)
                      PolyPositionRow(
                          key: ValueKey('desk-position-${p.tokenId}'),
                          position: p),
                  ]),
                );
              }),
            ],
          ),
        ),
      );
}

// ── Wide layouts (platform/kute_layout.dart) ─────────────────────────────

/// MEDIUM: the phone's column, centred at [KuteLayout.columnMaxWidth].
Widget kuteWideColumn(Widget page) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: KuteLayout.columnMaxWidth),
        child: page,
      ),
    );

/// The side panel on EXPANDED: the bet slip open in place
/// ([BetSlipInPlacePane]), its side colour the panel's surface, and in it,
/// over its button, the person's positions in this market ([holds]) as
/// the Portfolio lists them (a tap opens the position, with Sell). With
/// no slip (a market over, a round with no prices yet) the panel is the
/// sheet's plain surface.
class KuteWideSlipPane extends ConsumerWidget {
  const KuteWideSlipPane({super.key, required this.holds, this.ordersHere});

  final bool Function(PolymarketPosition p) holds;

  /// This market's resting orders, listed under the positions.
  final bool Function(Order order)? ordersHere;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final held = [
      for (final p in ref.watch(polymarketActivePositionsProvider))
        if (holds(p)) p,
    ];
    final here = ordersHere;
    // Followed always (the positions above already build the account in
    // the app): the orders appear the moment the account reads them.
    final resting = here != null &&
        ref.watch(polymarketTradingProvider.select((s) =>
            (s.valueOrNull?.openOrders ?? const <Order>[]).any(here)));
    return SlipPanelFooter(
      // What is held: one plain line each in the slip's own tint, never
      // the Portfolio's card (founder, 7 December 2026: "looking strange
      // with the card there"). Its resting orders under it (a limit set
      // on Advanced), each with its Cancel, in the app's palette.
      footer: held.isEmpty && !resting
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final p in held)
                  PolyPositionHeldLine(
                      key: ValueKey('wide-position-${p.tokenId}'),
                      position: p),
                if (resting)
                  Theme(
                    data: Theme.of(context),
                    child: PolyMarketOrders(
                        here: here,
                        heading: false,
                        top: held.isEmpty ? 0 : 10),
                  ),
              ],
            ),
      child: BetSlipInPlacePane(
        empty: DecoratedBox(
          decoration: kuteSidePanelDecoration(context.colors.surface),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

/// The leader's chance with its name: beside the figure when the whole
/// name fits there on one line, else under it on up to two lines, and
/// only then cut ("Flávio Bolsonaro" is never "Flávio Bolson…" while
/// there is room below).
class _LeaderHeadline extends StatelessWidget {
  const _LeaderHeadline({
    required this.figure,
    required this.name,
    required this.figureStyle,
    required this.nameStyle,
  });

  final String figure;
  final String name;
  final TextStyle figureStyle;
  final TextStyle nameStyle;

  @override
  Widget build(BuildContext context) {
    final figureText = Text(figure, style: figureStyle);
    return LayoutBuilder(builder: (context, constraints) {
      final scaler = MediaQuery.textScalerOf(context);
      final direction = Directionality.of(context);
      // Measured in the face the Text widgets will draw in.
      final base = DefaultTextStyle.of(context).style;
      double widthOf(String text, TextStyle style) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: base.merge(style)),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1,
        )..layout();
        final width = painter.width;
        painter.dispose();
        return width;
      }

      final room =
          constraints.maxWidth - widthOf(figure, figureStyle) - 8.w;
      if (constraints.hasBoundedWidth && widthOf(name, nameStyle) > room) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            figureText,
            SizedBox(height: 6.h),
            Text(name,
                maxLines: 2, overflow: TextOverflow.ellipsis, style: nameStyle),
          ],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          figureText,
          SizedBox(width: 8.w),
          Flexible(
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Text(name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: nameStyle),
            ),
          ),
        ],
      );
    });
  }
}

// ── The chart of an event, one composition ────────────────────────────
//
// What a market page's chart draws for its event, as top-level rules, so
// the open-position page on the desk draws the very same chart
// (position_detail_sheet.dart; founder, 7 December 2026, of a held
// "Warriors vs. Pelicans" on a wide window: "this screen is very mobile
// oriented. make it work well on desktop"; the standing rule: "Market and
// position pages share one shape", the chart on the left). The market
// page's own helpers above read these, never a copy.

/// A match with a game behind it (two sides in the title, a game id): its
/// chart draws the winner market only.
bool polyIsGameSheet(PolymarketEvent event, PolySportsTeams? sportsTeams) =>
    !event.isSyntheticBinary &&
    !event.isBinary &&
    (event.gameId != null || event.metadataGameId != null) &&
    sportsTeams != null;

/// A 5 or 15 minute round (`btc-updown-15m-1715250300`): the chart gets
/// the short range row and opens on LIVE.
bool polyChartIsShortRound(String slug) =>
    RegExp(r'-(5|15)m-').hasMatch(slug);

/// The lines of a game's chart ([polyGameWinnerLines]), read against
/// [ref] for the game's lines.
List<PolyGameChartLine> polyEventWinnerLines(
  WidgetRef ref,
  BuildContext context, {
  required PolymarketEvent event,
  required PolySportsTeams? sportsTeams,
  required List<PolymarketTeam> teams,
}) =>
    polyGameWinnerLines(
      event: event,
      sportsTeams: sportsTeams,
      lines: polyGameLinesFor(ref, event),
      drawLabel: context.l10n.betDraw,
      teams: teams,
    );

/// The colours of a soccer Win/Draw/Lose chart's three lines: each team
/// its own ([gameSideColors]), the draw a third.
({Color teamA, Color draw, Color teamB}) polyWdlLineColors(
    PolymarketEvent event, PolyWdlOutcomes wdl) {
  final sides = gameSideColors(event.title, wdl.teamAName, wdl.teamBName);
  return (teamA: sides.$1, draw: kPolyOutcomeColors[2], teamB: sides.$2);
}

/// The outcomes an event's chart draws out of [outcomes], each with its
/// line's colour. On a game a team's own line takes its team colour by
/// the one rule the whole sheet and the open-position screen share
/// ([gameLineColor]: the title's first team the first colour), whatever
/// its rank; every other line keeps the palette's.
List<({PolymarketOutcome outcome, Color color})> polyEventChartedOutcomes(
  WidgetRef ref, {
  required PolymarketEvent event,
  required PolySportsTeams? sportsTeams,
  required List<PolymarketOutcome> outcomes,
}) {
  final charted = polyChartedOutcomes(outcomes, kPolyOutcomeColors);
  if (event.isSyntheticBinary ||
      (event.gameId == null && event.metadataGameId == null)) {
    return charted;
  }
  final moneyline = polyGameLinesFor(ref, event).winner;
  return [
    for (final line in charted)
      (
        outcome: line.outcome,
        color: gameLineColor(
                event, sportsTeams, moneyline, line.outcome.tokenId!) ??
            line.color,
      ),
  ];
}

/// Indices (into [event]'s outcomes) of the outcomes still bettable at
/// [prices], in the event's order.
List<int> polyBettableIndices(
  PolymarketEvent event,
  Map<String, double> prices, {
  Set<String> unpriced = const {},
  required bool sportsMatch,
}) {
  // On a SPORTS MATCH grouping, a sibling sub-market pinned at ~100%
  // is DECIDED (e.g. "Set 1 Winner" after the set ends) — Gamma keeps
  // it in the event until official resolution, but there is nothing
  // left to bet and it clutters the list / hijacks the leading-% hero
  // (user report: live tennis showed "Set 1 Winner … 100%" as the
  // headline mid-match). Candidate events are NOT gated: a 99.9%
  // election favourite is still a real, tradeable market.
  final outcomes = event.outcomes;
  // A book with no price to show ([polyShownChanceOf]) is still a market
  // to bet on: listed, last, with "—".
  return [
    for (var i = 0; i < outcomes.length; i++)
      if (polyShownChanceOf(prices, unpriced, outcomes[i]) == null ||
          _polyIsBettable(
              _polyPriceOf(prices, outcomes[i].tokenId, outcomes[i].price),
              sportsMatch))
        i,
  ];
}

double _polyPriceOf(
    Map<String, double> prices, String? tokenId, double fallback) {
  if (tokenId == null || tokenId.isEmpty) return fallback;
  return prices[tokenId] ?? fallback;
}

bool _polyIsBettable(double p, bool isSportsMatch) {
  if (isSportsMatch && p >= 0.995) return false;
  // Keep the FULL field — even deep longshots (a 0.01% World Cup team is
  // a real, tradable contender, not eliminated). Only drop a candidate
  // priced at exactly 0 (a truly-removed sub-market) and the rare 50/50
  // placeholder stub Polymarket returns for a candidate with no real
  // market yet.
  return p > 0 && (p - 0.5).abs() >= 0.0005;
}

/// The freshest price of [tokenId] against [ref]: the live feed's when it
/// has ticked, else [fallback]. A change to this token's price alone
/// rebuilds the caller.
double _polyLivePriceFor(WidgetRef ref, String? tokenId, double fallback) {
  if (tokenId == null || tokenId.isEmpty) return fallback;
  final live = ref.watch(livePriceProvider.select((s) => s.prices[tokenId]));
  return live ?? fallback;
}

/// THE CHART OF [event] AS ITS MARKET PAGE DRAWS IT (every event but a
/// page of ladders, which charts its selected line), built against [ref],
/// the chart's own Consumer's, so what is watched here repaints the chart
/// alone:
///
///   * a Yes / No market: its Yes line (the No line is its mirror);
///   * a game: one line per team in its team colour, and the draw of a
///     three-way match, from the winner market alone;
///   * a soccer Win / Draw / Lose event: the same three series;
///   * any other event: its most likely outcomes, a line each.
///
/// [teams] are the event's teams (its own or the ones read by slug),
/// [sportsTeams] the match as its header names it. [bought] gives the
/// dashed "Bought" marks for the tokens the chart draws. [resolved]: the
/// market is over. [surface]: where the chart sits, for its analytics
/// (`market`, `position`). Null when there is nothing to draw (a game
/// whose winner market is not read yet).
MarketChart? polyEventChart(
  WidgetRef ref,
  BuildContext context, {
  required PolymarketEvent event,
  required List<PolymarketTeam> teams,
  required PolySportsTeams? sportsTeams,
  required double height,
  required bool resolved,
  required List<MarketChartBought> Function(List<String> tokens) bought,
  String surface = 'market',
}) {
  final shortRound = polyChartIsShortRound(event.slug);
  if (event.isBinary) {
    final yesIdx =
        event.outcomes.indexWhere((o) => o.name.toLowerCase() == 'yes');
    final noIdx =
        event.outcomes.indexWhere((o) => o.name.toLowerCase() == 'no');
    final lines = <MarketChartLine>[];
    if (yesIdx >= 0) {
      final y = event.outcomes[yesIdx];
      if (y.tokenId != null && y.tokenId!.isNotEmpty) {
        lines.add(MarketChartLine(
          tokenId: y.tokenId!,
          color: _kPolyGreen,
          // Merge: main's l10n label + nav's LIVE WS price pin (the
          // chart's right edge tracks incoming ticks and stays in sync
          // with the Yes/No buttons; the live price is watched, so a new
          // tick rebuilds this and re-pins).
          label: context.l10n.yes,
          livePrice: _polyLivePriceFor(ref, y.tokenId, y.price),
          thin: polyTokenIsThin(event, y.tokenId),
        ));
      }
    }
    // Binary markets chart only the Yes probability. The No line is
    // its exact mirror (No = 1 - Yes), so drawing both just doubles
    // the ink without adding information; the No side is still
    // tradeable via the outcome buttons. Fall back to the No token
    // only when the market has no Yes outcome at all.
    if (lines.isEmpty && noIdx >= 0) {
      final n = event.outcomes[noIdx];
      if (n.tokenId != null && n.tokenId!.isNotEmpty) {
        lines.add(MarketChartLine(
          tokenId: n.tokenId!,
          color: _kPolyRed,
          label: context.l10n.betNo,
          livePrice: _polyLivePriceFor(ref, n.tokenId, n.price),
          thin: polyTokenIsThin(event, n.tokenId),
        ));
      }
    }
    if (lines.isEmpty) {
      final tokenId = event.yesTokenId ??
          (event.outcomes.isNotEmpty ? event.outcomes.first.tokenId : null);
      if (tokenId == null || tokenId.isEmpty) return null;
      return MarketChart(
        tokenId: tokenId,
        height: height,
        accentColor: _kPolyGreen,
        bought: bought([tokenId]),
        shortMarket: shortRound,
        resolved: resolved,
        openedAt: polyChartOpenedAt(event),
        inPlay: event.isInPlay,
        surface: surface,
        kindIds: [event.id],
        thin: polyTokenIsThin(event, tokenId),
      );
    }
    return MarketChart(
      lines: lines,
      height: height,
      // Match the charted line: green for Yes, red for the No-only
      // fallback.
      accentColor: lines.first.color,
      bought: bought([for (final l in lines) l.tokenId]),
      shortMarket: shortRound,
      resolved: resolved,
      openedAt: polyChartOpenedAt(event),
      inPlay: event.isInPlay,
      surface: surface,
      kindIds: [event.id],
    );
  }

  // A game: the chart tells one story, who is winning. One line per team
  // in its team colour (and the draw of a three-way match), from the
  // winner market alone; never the game's most likely markets, which
  // are totals, spreads and props. Left out until that market is known.
  if (polyIsGameSheet(event, sportsTeams)) {
    final winner = polyEventWinnerLines(ref, context,
        event: event, sportsTeams: sportsTeams, teams: teams);
    if (winner.isEmpty) return null;
    return MarketChart(
      lines: [
        for (final line in winner)
          MarketChartLine(
            tokenId: line.tokenId,
            color: line.color,
            label: line.label,
            livePrice: _polyLivePriceFor(ref, line.tokenId, line.price),
          ),
      ],
      height: height,
      accentColor: winner.first.color,
      bought: bought([for (final l in winner) l.tokenId]),
      shortMarket: shortRound,
      resolved: resolved,
      openedAt: polyChartOpenedAt(event),
      inPlay: event.isInPlay,
      surface: surface,
      kindIds: [event.id],
    );
  }

  // Soccer Win/Draw/Lose: chart the same three series the board shows,
  // each team in its own colour (the one its figure on the board and its
  // side of the momentum graph take) and the draw in a third. Never
  // green and red: on a team those read as up and down.
  final wdl = polyWdlOutcomes(event, sportsTeams);
  if (wdl != null) {
    final wdlLines = <MarketChartLine>[];
    void addWdl(PolymarketOutcome o, String label, Color color) {
      if (o.tokenId != null && o.tokenId!.isNotEmpty) {
        wdlLines.add(MarketChartLine(
          tokenId: o.tokenId!,
          color: color,
          label: label,
          livePrice: _polyLivePriceFor(ref, o.tokenId, o.price),
        ));
      }
    }

    final colors = polyWdlLineColors(event, wdl);
    final names =
        gameShortSideNames(wdl.teamAName, wdl.teamBName, teams: teams);
    addWdl(wdl.teamA, names.$1, colors.teamA);
    addWdl(wdl.draw, context.l10n.betDraw, colors.draw);
    addWdl(wdl.teamB, names.$2, colors.teamB);
    if (wdlLines.length >= 2) {
      return MarketChart(
        lines: wdlLines,
        height: height,
        accentColor: colors.teamA,
        bought: bought([for (final l in wdlLines) l.tokenId]),
        shortMarket: shortRound,
        resolved: resolved,
        openedAt: polyChartOpenedAt(event),
        inPlay: event.isInPlay,
        surface: surface,
        kindIds: [event.id],
      );
    }
  }

  // The most likely outcomes, a line each. The list under the chart
  // reads the same assignment for its rows' dots. Watched as a set: the
  // chart rebuilds only when an outcome joins or leaves the bettable
  // field.
  final sportsMatch = sportsTeams != null || event.gameId != null;
  final bettable = ref.watch(livePriceProvider.select((s) => _IndexKey(
      polyBettableIndices(event, s.prices,
          unpriced: s.unpriced, sportsMatch: sportsMatch))));
  final lines = <MarketChartLine>[
    for (final line in polyEventChartedOutcomes(ref,
        event: event,
        sportsTeams: sportsTeams,
        outcomes: [for (final i in bettable.indices) event.outcomes[i]]))
      MarketChartLine(
        tokenId: line.outcome.tokenId!,
        color: line.color,
        label: line.outcome.name,
        livePrice: _polyLivePriceFor(
            ref, line.outcome.tokenId, line.outcome.price),
        thin: polyTokenIsThin(event, line.outcome.tokenId),
      ),
  ];

  if (lines.isEmpty) return null;

  return MarketChart(
    lines: lines,
    height: height,
    accentColor: lines.first.color,
    bought: bought([for (final l in lines) l.tokenId]),
    shortMarket: shortRound,
    resolved: resolved,
    openedAt: polyChartOpenedAt(event),
    inPlay: event.isInPlay,
    surface: surface,
    kindIds: [event.id],
  );
}
