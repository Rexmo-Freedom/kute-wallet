import 'package:kute/screens/shared/kute_refresh_indicator.dart';
import 'dart:async';
import 'package:kute/screens/shared/capability_unavailable_sheet.dart';
import 'package:kute/services/hyperliquid/hyperliquid_funding_service.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/kute_blur.dart';
import 'package:kute/screens/shared/kute_motion.dart';
import 'package:kute/screens/hyperliquid/components/hl_browse_labels.dart';
// Investing discovery. Positions, orders and fills live in Portfolio.

import 'package:kute/services/runtime_capabilities_service.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart'
    show kuteBrowseColumnsMax, kuteWindowIsExpanded;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/providers/refresh_everything_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart'
    show hyperliquidHeldPositionsProvider;
import 'package:kute/providers/hyperliquid_watchlist_provider.dart';
import 'package:kute/providers/hyperliquid_config_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_user_events_provider.dart';
import 'package:kute/providers/nav_bar_visibility_provider.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/screens/shared/investment_action_bar.dart';
import 'package:kute/screens/shared/investment_balance_header.dart';
import 'package:kute/screens/home/components/kute_dock_host.dart'
    show kuteDockScrollClearance;
import 'package:kute/screens/home/components/deposit_sheet.dart';
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart'
    show HlIconAvailability, HlIconPrefetch;
import 'package:kute/screens/hyperliquid/components/hl_market_card.dart';
import 'package:kute/screens/hyperliquid/components/hl_moving_now_strip.dart';
import 'package:kute/screens/hyperliquid/components/hl_wide_featured.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart'
    show HlMarketDetailSheet;
import 'package:kute/screens/hyperliquid/components/hl_watchlist_sheet.dart'
    show showHlWatchlistSheet;
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/screens/shared/market_groups.dart';
import 'package:kute/screens/polymarket/components/poly_browse_bar.dart'
    show PolyAutoScrollRow, PolyDrillRow, kuteBackPill;
import 'package:kute/screens/shared/kute_pill_tabs.dart';
import 'package:kute/screens/portfolio/open_investments_screen.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/services/hyperliquid/hl_markets_disk_cache.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

class HyperliquidScreen extends ConsumerStatefulWidget {
  final bool autoShowDeposit;
  final bool autoShowWithdraw;

  /// Mounted inside the Investments tab (one balance): the market
  /// browser alone, with no room for the top bar, no hero of its own (the
  /// Investments hero sits above the pills), no dock and no blur band
  /// (the Investments dock is the host's), and no funding doors at all
  /// ([autoShowDeposit] / [autoShowWithdraw] are ignored: money reaches
  /// the venue only through an order).
  final bool embedded;

  const HyperliquidScreen({
    super.key,
    this.autoShowDeposit = false,
    this.autoShowWithdraw = false,
    this.embedded = false,
  });

  /// Tests and renders: the wide web's featured card (HlWideFeatured) off
  /// the web.
  @visibleForTesting
  static bool debugWideWeb = false;

  /// A pull-to-refresh's part of its own: the market lists read again.
  /// The account and everything else are the shared refresh
  /// (`refresh_everything_provider.dart`), run beside it by the screen's
  /// own indicator and the Investments page's (which hosts the embedded
  /// browser).
  static void refreshMarkets(
      void Function(ProviderOrFamily provider) invalidate) {
    invalidate(hyperliquidPerpMarketsProvider);
    invalidate(hyperliquidPerpCoreMarketsProvider);
    invalidate(hyperliquidSpotMarketsProvider);
  }

  @override
  ConsumerState<HyperliquidScreen> createState() => _HyperliquidScreenState();
}

class _HyperliquidScreenState extends ConsumerState<HyperliquidScreen> {
  double _bottomDockHeight = 0;
  void _onDockHeightChanged(double height) {
    if (mounted && (_bottomDockHeight - height).abs() > 0.5) {
      setState(() => _bottomDockHeight = height);
    }
  }

  final _scrollController = ScrollController();

  /// Per-universe memo of [hlBrowseListForTab] and [hlSubsForTab]:
  /// filtering and sorting the whole universe on every scroll-driven
  /// rebuild was wasted work. Cleared when a new 30 s universe (a new list
  /// instance) lands.
  List<HlMarket>? _listedUniverse;
  final Map<(HlBrowseTab, HlBrowseSub), List<HlMarket>> _listCache = {};
  final Map<HlBrowseTab, List<HlBrowseSub>> _subsCache = {};

  /// The watchlist the cached lists were built from.
  List<String> _watchlist = const [];

  /// The list whose logos were last fetched ahead.
  List<HlMarket>? _prefetchedFor;

  /// Fetches the logos of the open positions, the starred markets and the
  /// first screenfuls of [markets] in the background (disk first), so
  /// their rows draw the logo on the first frame instead of the fallback.
  /// Once per list instance ([_listFor] memoizes them per universe).
  void _prefetchIcons(List<HlMarket> markets, List<HlMarket> universe) {
    if (identical(markets, _prefetchedFor) || universe.isEmpty) return;
    _prefetchedFor = markets;
    final held = {
      for (final p in ref.read(hyperliquidHeldPositionsProvider)) p.coin
    };
    unawaited(HlIconPrefetch.prefetch([
      if (held.isNotEmpty) ...universe.where((m) => held.contains(m.wireCoin)),
      ...hlWatchlistMarkets(ref.read(hlWatchlistProvider), universe),
      ...markets.take(HlIconPrefetch.screenful),
    ]));
  }

  void _syncCaches(List<HlMarket> universe) {
    final watchlist = ref.read(hlWatchlistProvider);
    if (identical(_listedUniverse, universe) &&
        identical(_watchlist, watchlist)) {
      return;
    }
    _listedUniverse = universe;
    _watchlist = watchlist;
    _listCache.clear();
    _subsCache.clear();
  }

  List<HlMarket> _listFor(
      HlBrowseTab tab, HlBrowseSub sub, List<HlMarket> universe) {
    _syncCaches(universe);
    return _listCache.putIfAbsent(
        (tab, sub),
        () => hlBrowseListForTab(tab, universe,
            sub: sub, watchlist: _watchlist));
  }

  List<HlBrowseSub> _subsFor(HlBrowseTab tab, List<HlMarket> universe) {
    _syncCaches(universe);
    return _subsCache.putIfAbsent(tab, () => hlSubsForTab(tab, universe));
  }

  /// The big-card strip's markets, memoized per list instance (the lists
  /// are themselves memoized per universe, so this is once per category
  /// per 30 s universe, not once per scroll-driven rebuild). Only the
  /// default view (Trending, no subcategory) has a strip: the hyped
  /// stocks and commodities of the whole [universe] ([hlTrendingStrip]).
  /// A category or subcategory the person picks is the full plain list,
  /// nothing excluded (founder, 1 November 2026). Only markets with a
  /// logo of their own ([hlStripWithLogos]); chosen again when logos are
  /// settled ([HlIconAvailability.revision]), and while ones that could
  /// fill it are unknown the squares' skeleton stands ([_moversLoading]).
  ///
  /// The Watchlist has its squares too (founder, 13 November 2026): its
  /// first markets, in its order, as many as fill full rows of two
  /// ([hlWatchlistSquareCount]), the rest of it the rows under them.
  List<HlMarket>? _moversListed;
  HlBrowseTab? _moversTab;
  bool _moversPerpsLanded = false;
  bool _moversDefault = false;
  int _moversLogos = -1;
  bool _moversWide = false;
  bool _moversLoading = false;
  List<HlMarket> _movers = const [];
  List<HlMarket> _rest = const [];
  List<HlMarket> _moversFor(HlBrowseTab tab, HlBrowseSub sub,
      List<HlMarket> markets, List<HlMarket> universe) {
    // The full perp list landing recomputes the strip too: Trending's
    // waits for it ([_trendingStrip]).
    final perpsLanded =
        ref.read(hyperliquidPerpMarketsProvider).valueOrNull != null;
    final defaultView = hlBrowseIsDefaultView(tab, sub);
    final logos = HlIconAvailability.revision.value;
    final wide = _wideWebFeatured;
    if (!identical(markets, _moversListed) ||
        wide != _moversWide ||
        tab != _moversTab ||
        perpsLanded != _moversPerpsLanded ||
        defaultView != _moversDefault ||
        logos != _moversLogos) {
      _moversListed = markets;
      _moversTab = tab;
      _moversPerpsLanded = perpsLanded;
      _moversDefault = defaultView;
      _moversLogos = logos;
      _moversWide = wide;
      if (tab == HlBrowseTab.watchlist && wide) {
        // The wide web: the whole watchlist, in its order, through the
        // featured card ([_wideFeaturedSet]), and as the rows under it
        // from two markets (one is the card alone).
        _moversLoading = false;
        _movers = markets;
        _rest = markets.length > 1 ? markets : const [];
        return _movers;
      }
      if (tab == HlBrowseTab.watchlist) {
        // Exactly what was picked: no ranking, no logo rule, nothing
        // left out (see [hlWatchlistSquareCount]).
        final n = hlWatchlistSquareCount(markets.length);
        _moversLoading = false;
        _movers = markets.sublist(0, n);
        _rest = markets.sublist(n);
        return _movers;
      }
      final pick = defaultView
          ? hlStripWithLogos(
              (keep) => _trendingStrip(markets, universe, keep: keep))
          : null;
      if (pick != null && pick.pending.isNotEmpty) {
        unawaited(HlIconAvailability.ensure(pick.pending));
      }
      final loading = pick?.loading ?? false;
      // While loading, the list already leaves out the markets the
      // squares would most likely hold, so it does not shift when they
      // land.
      final strip = pick == null
          ? const <HlMarket>[]
          : loading
              ? pick.best
              : pick.shown;
      // A market on the strip is not repeated in the list under it
      // (founder, 1 November 2026); and the strip never empties the
      // list: with fewer than [kHlMoverListKeeps] rows left, no strip.
      final rest = hlListUnderStrip(markets, strip);
      _moversLoading = loading && rest != null;
      _movers = rest == null || loading ? const [] : strip;
      _rest = rest ?? markets;
    }
    return _movers;
  }

  /// Trending's strip ([hlTrendingStrip]). Until the full perp list has
  /// landed the universe is the main dex alone (plus spot), with no
  /// builder-dex stock or commodity in it, and the strip would open on the
  /// crypto movers and swap to the hyped names seconds later. Meanwhile
  /// the builder markets this device last saw stand in (as the universe
  /// itself paints the last lists before the live ones), unfiltered like
  /// the universe (founder, 12 November 2026); with none, no strip until
  /// they arrive, never the movers. The movers are for a full list that
  /// still has too few.
  List<HlMarket> _trendingStrip(
          List<HlMarket> markets, List<HlMarket> universe,
          {bool Function(HlMarket market)? keep}) =>
      hlTrendingStripLending(universe, markets,
          perpsLanded: _moversPerpsLanded,
          lastSeen: HlMarketsDiskCache.instance.perps,
          keep: keep);

  /// The list under the strip: [markets] less the strip's; on the
  /// default view (Trending at its default list) only its first
  /// [kHlTrendingListRows], nothing after them: the floating bar
  /// searches everything (founder, 1 November 2026). Any other category
  /// is listed in full.
  List<HlMarket> _listedFor(HlBrowseTab tab, HlBrowseSub sub,
      List<HlMarket> markets, List<HlMarket> universe) {
    _moversFor(tab, sub, markets, universe);
    final defaultView = hlBrowseIsDefaultView(tab, sub);
    // The Dollars page on EXPANDED: two full rows of its four columns
    // (round two), the same count as each category of the board under it.
    if (defaultView && _wideBoard) {
      return _rest.take(_kBoardRows).toList(growable: false);
    }
    return hlBrowseRowsShown(defaultView, _rest);
  }

  /// Embedded in the Dollars page on EXPANDED: the wide board
  /// ([_boardSlivers]) and the page's one grid.
  bool get _wideBoard => widget.embedded && KuteLayout.isExpanded(context);

  /// The web at MEDIUM and EXPANDED, embedded: Trending's featured set as
  /// one large card (HlWideFeatured) in place of the four squares. The
  /// phones and the phone layout keep the squares.
  bool get _wideWebFeatured =>
      (kIsWeb || HyperliquidScreen.debugWideWeb) &&
      widget.embedded &&
      KuteLayout.isWide(context);

  /// THE ONE PLACE that decides a wide web Investing page's featured card
  /// (founder, 27 November 2026: one big card on Trending, then "watch
  /// list should have the same effect" and of Perps "the big options
  /// should also show here"): the ordered set [HlWideFeatured] steps
  /// through, or null for no card (the phones and the phone layout,
  /// which keep their squares). Trending: its strip's set; the Watchlist:
  /// all of it, in its order; every other page (any category or
  /// subcategory, a new one included): its first [kHlWideFeaturedMax]
  /// markets in its own list's order, the list under it unchanged. Empty:
  /// no card, the page's own empty state.
  List<HlMarket>? _wideFeaturedSet(HlBrowseTab tab, HlBrowseSub sub,
      List<HlMarket> markets, List<HlMarket> universe) {
    if (!_wideWebFeatured) return null;
    if (tab == HlBrowseTab.watchlist || hlBrowseIsDefaultView(tab, sub)) {
      return _moversFor(tab, sub, markets, universe);
    }
    if (!identical(markets, _featuredOf)) {
      _featuredOf = markets;
      _featured = markets.take(kHlWideFeaturedMax).toList(growable: false);
    }
    return _featured;
  }

  /// [_wideFeaturedSet]'s memo for a category page: one list per list
  /// instance, so the card is not handed a new set on every rebuild.
  List<HlMarket>? _featuredOf;
  List<HlMarket> _featured = const [];

  /// A category page on the Dollars page on EXPANDED (any category or
  /// subcategory but Trending's default view and the Watchlist, which
  /// lead with their own squares): its name as a heading over it, and a
  /// short list drawn as featured squares ([_featuredOrRows]).
  bool _featuredPage(HlBrowseTab tab, HlBrowseSub sub) =>
      _wideBoard &&
      !hlBrowseIsDefaultView(tab, sub) &&
      tab != HlBrowseTab.watchlist;

  /// A category page's markets (founder, 24 November 2026, of five
  /// indices as thin rows on an empty window: "See these screens are
  /// missing something"): up to two rows of squares' worth
  /// ([hlFeaturedFits]) as the featured squares Trending leads with, each
  /// opening the market as its row does; a longer list as the page's
  /// grid of rows, evenly filled ([marketGridDealEven]).
  Widget _featuredOrRows(List<HlMarket> items) =>
      SliverLayoutBuilder(builder: (context, constraints) {
        final width = constraints.crossAxisExtent - 2 * 16.w;
        if (hlFeaturedFits(items.length, width)) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: HlFeaturedSquares(
                key: const ValueKey('hl-featured-squares'),
                markets: items,
                // What the row's tap opens (HlMarketCard), with its
                // source.
                onTap: (m) => HlMarketDetailSheet.show(context, market: m),
              ),
            ),
          );
        }
        return SliverMainAxisGroup(
          slivers: marketGroupSlivers<HlMarket>(
            context,
            items: items,
            groups: (_) => true,
            dividerIndent: hlGroupRowIndent(),
            divider: hlGroupRowDivider,
            alignedGrid: true,
            build: (market, inGroup) => RepaintBoundary(
              child: HlMarketCard(
                key: ValueKey('hl-${market.kind.name}-${market.wireCoin}'),
                market: market,
                inGroup: inGroup,
              ),
            ),
          ),
        );
      });

  /// The category whose subcategories the one browse row shows, in place
  /// of the categories ([PolyDrillRow]); null shows the categories.
  HlBrowseTab? _drilledInto;

  /// A selection that names a subcategory (a pick that outlived this
  /// screen) shows that category's row, so the pill on screen is seen.
  static HlBrowseTab? _drillFor(HlBrowseSelection s) {
    final sub = s.subs[s.tab];
    return sub != null && sub != HlBrowseSub.all ? s.tab : null;
  }

  /// A category pill shows its list here, in place: nothing is pushed.
  /// One with subcategories also swaps the row for them; one with none
  /// leaves the row as it is.
  void _onTab(HlBrowseTab tab) {
    HapticFeedback.selectionClick();
    setState(() => _drilledInto = tab);
    final current = ref.read(hlBrowseSelectionProvider);
    if (tab == current.tab) return;
    TrackingService.track('hl_category_pill_tapped',
        params: {'section': tab.key});
    ref.read(hlBrowseSelectionProvider.notifier).state =
        current.copyWith(tab: tab);
  }

  /// A subcategory of the category on screen.
  void _onSub(HlBrowseSub sub) {
    HapticFeedback.selectionClick();
    final current = ref.read(hlBrowseSelectionProvider);
    if (sub == current.sub) return;
    TrackingService.track('hl_category_pill_tapped', params: {
      'section': current.tab.key,
      'subcategory': sub.key,
    });
    ref.read(hlBrowseSelectionProvider.notifier).state =
        current.copyWith(sub: sub);
  }

  /// The back pill: the categories again, the category still on screen
  /// at its default list (as when it is picked).
  void _onBack(HlBrowseTab parent) {
    HapticFeedback.selectionClick();
    TrackingService.track('category_row_back_tapped', params: {
      'surface': 'investing',
      'parent': parent.key,
    });
    setState(() => _drilledInto = null);
    final current = ref.read(hlBrowseSelectionProvider);
    if (current.sub != HlBrowseSub.all) {
      ref.read(hlBrowseSelectionProvider.notifier).state =
          current.copyWith(sub: HlBrowseSub.all);
    }
  }

  /// Live-price notifier captured while `ref` is valid — dispose() must
  /// NOT call ref.read (unmounted ConsumerStatefulElement throws
  /// _assertNotDisposed; same crash-fix as PolymarketScreen).
  HlLivePricesNotifier? _livePrices;

  @override
  void initState() {
    super.initState();
    _drilledInto = _drillFor(ref.read(hlBrowseSelectionProvider));
    // Drive the persistent shell nav bar's hide/reveal from this tab's
    // scroll. Embedded, the list scrolls inside the Investments page,
    // which drives the bar from its own scroll notifications.
    if (!widget.embedded) _scrollController.addListener(_onScrollNavBar);
    HlIconAvailability.revision.addListener(_onLogosSettled);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Warm the builder settings now so a slow connection has already
      // answered by the time the person funds or places an order.
      unawaited(HyperliquidFundingService.prefetchBuilder());
      _livePrices = ref.read(hyperliquidLivePricesProvider.notifier);
      // Session-long side-cars, bootstrapped from this screen (NOT
      // Home): the deposit→order auto-fire watcher and the user-events
      // WS. listenManual keeps them alive for the screen's lifetime
      // WITHOUT rebuilding this whole build() on every event they emit
      // (they used to be bare ref.watch calls at the top of build).
      ref.listenManual(pendingHlOrderAutoFireProvider, (_, __) {});
      ref.listenManual(hyperliquidUserEventsProvider, (_, __) {});
      if (widget.embedded) {
        // Inside Investments the live-price notifier is born while the
        // shell tab is Investments, not Trading, so it would start
        // pause-requested on every recreation and nothing would resume
        // it until the next tab switch. Held alive from this mount
        // instead (the screen lives as long as the shell), so the shell
        // policy's resume on the Investing pill always finds it.
        ref.listenManual(hyperliquidLivePricesProvider, (_, __) {});
      }
      if (!widget.embedded &&
          (widget.autoShowDeposit || widget.autoShowWithdraw)) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          if (widget.autoShowDeposit) {
            _showDeposit();
          } else {
            _showWithdraw();
          }
        });
      }
      _consumeAdvisorSlipIntent();
    });
  }

  /// Logos were settled: the strip chooses again ([_moversFor]).
  void _onLogosSettled() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    HlIconAvailability.revision.removeListener(_onLogosSettled);
    _scrollController.removeListener(_onScrollNavBar);
    _scrollController.dispose();
    // Release the allMids socket + watch-set — uses the notifier
    // reference captured in initState, never `ref`.
    _livePrices?.unwatchAll();
    super.dispose();
  }

  /// Last scroll offset + accumulated same-direction travel, feeding the
  /// nav-bar hide/reveal hysteresis below.
  double _navLastPixels = 0;
  double _navAccum = 0;

  /// Drive the persistent shell nav bar's hide/reveal from this tab's scroll.
  /// Reveal near the very top; otherwise only toggle after ~12px of travel
  /// in one direction (hysteresis) — the old per-tick direction flip made
  /// the bar flicker in and out on tiny finger reversals mid-scroll.
  void _onScrollNavBar() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    void setHidden(bool v) {
      if (ref.read(navBarHiddenProvider) != v) {
        ref.read(navBarHiddenProvider.notifier).state = v;
      }
    }

    final delta = pos.pixels - _navLastPixels;
    _navLastPixels = pos.pixels;
    if (pos.pixels <= 24) {
      _navAccum = 0;
      setHidden(false);
      return;
    }
    // Ignore the bounce region — overscroll rebound reads as a direction
    // flip and used to blink the bar.
    if (pos.outOfRange) return;
    if ((delta > 0 && _navAccum < 0) || (delta < 0 && _navAccum > 0)) {
      _navAccum = 0;
    }
    _navAccum += delta;
    if (_navAccum > 12) {
      setHidden(true);
    } else if (_navAccum < -12) {
      setHidden(false);
    }
  }

  /// If Sal dropped a trade-ticket prefill on the way in, open the order
  /// slip for it once (post-frame) and clear the intent so a later rebuild
  /// or back-navigation doesn't reopen it. The slip runs its own gate/geo
  /// checks; we just resolve which market to show.
  void _consumeAdvisorSlipIntent() {
    final intent = ref.read(hlAdvisorSlipIntentProvider);
    if (intent == null) return;
    ref.read(hlAdvisorSlipIntentProvider.notifier).state = null;
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      // THE DESK (EXPANDED): the market's page with the ticket open in
      // its side panel on that side, counted as the same ticket.
      if (kuteWindowIsExpanded(context)) {
        HlMarketDetailSheet.show(context,
            market: intent.market,
            source: 'advisor',
            initialSide: intent.isLong,
            slipSource: 'advisor');
        return;
      }
      HlOrderSlipSheet.show(
        context,
        ref,
        market: intent.market,
        isLong: intent.isLong,
        source: 'advisor',
      );
    });
  }

  /// Deposit into the Hyperliquid trading account. Routes through the
  /// shared Move sheet locked to native HyperCore funding. Gated by remote config.
  /// A refusal is asked again before it is shown ([confirmCapability]).
  Future<void> _showDeposit() async {
    final decision = await confirmCapability(
        ref.read(runtimeCapabilitiesProvider), 'hyperliquid.deposit');
    if (!mounted) return;
    if (!decision.allowed || decision.comingSoon) {
      TrackingService.track('hyperliquid_funding_blocked',
          params: {'direction': 'deposit', 'reason': 'flag_off'});
      // A region refusal's "Check connection" that finds the door open
      // goes on into the deposit.
      if (!await showCapabilityDecisionSheet(context, decision,
              capability: 'hyperliquid.deposit') ||
          !mounted) {
        return;
      }
    }
    showDepositSheet(context, lockedSide: MoveLockedSide.depositToHyperliquid);
  }

  /// Withdraw spendable USDC out of the trading account back to Bitcoin via
  /// the Move sheet locked to the Trading-withdraw side. Gated by remote
  /// config.
  Future<void> _showWithdraw() async {
    // An exit: only `hyperliquid.withdraw` itself can shut it, and a
    // refusal is asked again before it is shown ([confirmCapability]).
    if (!ref.read(hyperliquidWithdrawalsEnabledProvider)) {
      final decision = await confirmCapability(
          ref.read(runtimeCapabilitiesProvider), 'hyperliquid.withdraw');
      if (!mounted) return;
      if (!decision.allowed || decision.comingSoon) {
        TrackingService.track('hyperliquid_funding_blocked',
            params: {'direction': 'withdraw', 'reason': 'flag_off'});
        if (!await showCapabilityDecisionSheet(context, decision,
                capability: 'hyperliquid.withdraw') ||
            !mounted) {
          return;
        }
      }
    }
    showDepositSheet(context,
        lockedSide: MoveLockedSide.withdrawFromHyperliquid);
  }

  Future<void> _onRefresh() {
    HyperliquidScreen.refreshMarkets(ref.invalidate);
    return ref.read(refreshEverythingProvider)(
        const RefreshTrigger('hyperliquid'));
  }

  /// The category pills on offer, hiding any whose list is empty. While
  /// the builder-dex markets are still to be read ([awaitingBuilder]) the
  /// categories made of them stay on offer, so their loading state can be
  /// seen.
  List<HlBrowseTab> _availableTabs(
      List<HlMarket> universe, bool awaitingBuilder) {
    if (universe.isEmpty) return const [];
    return [
      // Trending, Tradfi, then Crypto.
      for (final t in const [
        HlBrowseTab.watchlist,
        HlBrowseTab.trending,
        HlBrowseTab.tradfi,
        HlBrowseTab.crypto,
        HlBrowseTab.perps,
        HlBrowseTab.spot,
        HlBrowseTab.prelaunch,
      ])
        if ((awaitingBuilder && hlTabNeedsBuilderMarkets(t)) ||
            _listFor(t, HlBrowseSub.all, universe).isNotEmpty)
          t,
    ];
  }

  /// How many categories follow Trending on the wide board, and how many
  /// of each one's rows it reads: two full rows of the page's columns
  /// ([_kBoardGridRows]; market_groups.dart, marketGridAlignedColumns),
  /// up to six columns, the grid showing the full rows its width takes.
  /// Four categories, so a tall window is filled where the data exists
  /// (founder, 24 November 2026: "occupy full screen?").
  static const int _kBoardSections = 4;
  static const int _kBoardGridRows = 2;
  static const int _kBoardRows = _kBoardGridRows * kuteBrowseColumnsMax;

  /// THE WIDE BOARD (24 November 2026). Embedded in the Dollars page on
  /// EXPANDED, the default view (Trending: its squares and its curated
  /// [kHlTrendingListRows] rows) leaves most of the pane empty. It is
  /// followed by the next categories the row offers ([_availableTabs] in
  /// its order, after the Watchlist and Trending: Tradfi, then Crypto),
  /// each under its own name with its first rows (none already shown
  /// above) and "See all ›", which picks that category as its pill
  /// would. A phone and MEDIUM are untouched; any other category is its
  /// full list already.
  List<Widget> _boardSlivers(List<HlBrowseTab> availableTabs,
      List<HlMarket> universe, List<HlMarket> shown) {
    final seen = {for (final m in shown) '${m.kind.name}-${m.wireCoin}'};
    final out = <Widget>[];
    var sections = 0;
    for (final next in availableTabs) {
      if (sections == _kBoardSections) break;
      if (next == HlBrowseTab.watchlist || next == HlBrowseTab.trending) {
        continue;
      }
      final rows = <HlMarket>[
        for (final m in _listFor(next, HlBrowseSub.all, universe))
          if (!seen.contains('${m.kind.name}-${m.wireCoin}')) m,
      ].take(_kBoardRows).toList();
      if (rows.isEmpty) continue;
      sections++;
      for (final m in rows) {
        seen.add('${m.kind.name}-${m.wireCoin}');
      }
      final label = next.localizedLabel(context.l10n);
      out.addAll([
        // The name and its "See all ›" on one row, on the grid's two
        // outer edges (round two).
        SliverToBoxAdapter(
          child: Builder(
            builder: (rowContext) => _HlBoardHeading(
              label,
              key: ValueKey('hl-board-heading-${next.key}'),
              seeAll: _HlFoldRow(
                key: ValueKey('hl-board-see-all-${next.key}'),
                label: context.l10n.seeAll,
                inline: true,
                onTap: () {
                  // The category's own list from its top.
                  final position = Scrollable.maybeOf(rowContext)?.position;
                  if (position != null && position.hasPixels) {
                    position.jumpTo(position.minScrollExtent);
                  }
                  _onTab(next);
                },
              ),
            ),
          ),
        ),
        ...marketGroupSlivers<HlMarket>(
          context,
          items: rows,
          groups: (_) => true,
          dividerIndent: hlGroupRowIndent(),
          divider: hlGroupRowDivider,
          alignedGrid: true,
          fullRows: _kBoardGridRows,
          build: (market, inGroup) => RepaintBoundary(
            child: HlMarketCard(
              key: ValueKey(
                  'hl-board-${next.key}-${market.kind.name}-${market.wireCoin}'),
              market: market,
              inGroup: inGroup,
            ),
          ),
        ),
      ]);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final canBrowse =
        ref.watch(runtimeCapabilitiesProvider).allows('hyperliquid.browse');

    // The session-long side-cars (deposit→order auto-fire watcher +
    // user-events WS) are kept alive via listenManual in initState so
    // their events don't rebuild this whole screen.

    // The Watchlist pill leads the row once something is starred (its
    // list is empty before that, and an empty pill is hidden).
    ref.watch(hlWatchlistProvider);

    final universeAsync = ref.watch(hyperliquidBrowseUniverseProvider);
    // Trending's strip waits for the full perp list ([_trendingStrip]).
    ref.watch(hyperliquidPerpMarketsProvider
        .select((perps) => perps.valueOrNull != null));
    final universe = universeAsync.valueOrNull ?? const <HlMarket>[];

    // The builder-dex markets could not be read and were never seen: a
    // category made of them shows its loading state, not a few spot rows.
    final buildersMissing = ref.watch(hyperliquidBuilderMarketsMissingProvider);

    final availableTabs = _availableTabs(universe, buildersMissing);
    final marketsLoading = universeAsync.isLoading;

    // The category on screen; one that has emptied falls back to Trending.
    var selection = ref.watch(hlBrowseSelectionProvider);
    ref.listen<HlBrowseSelection>(hlBrowseSelectionProvider, (prev, next) {
      final drill = _drillFor(next);
      // A pick drills in; the reset when the pill is left drills out (to
      // Trending, or to the Watchlist once one holds a market).
      final reset = next.subs.isEmpty &&
          (next.tab == HlBrowseTab.trending ||
              next.tab == HlBrowseTab.watchlist);
      if (drill != _drilledInto && (drill != null || reset)) {
        setState(() => _drilledInto = drill);
      }
    });
    if (availableTabs.isNotEmpty && !availableTabs.contains(selection.tab)) {
      selection = selection.copyWith(tab: HlBrowseTab.trending);
    }
    final tab = selection.tab;
    final awaitingBuilderMarkets =
        buildersMissing && hlTabNeedsBuilderMarkets(tab);
    // Its subcategories: none while its markets are still to be read.
    final subs = awaitingBuilderMarkets
        ? const <HlBrowseSub>[]
        : _subsFor(tab, universe);
    final sub = hlEffectiveSub(selection.sub, subs);
    // The one browse row shows the subcategories of the category drilled
    // into, while it has a row of them.
    final drilled = _drilledInto == tab && subs.length > 1;
    final markets = _listFor(tab, sub, universe);
    _prefetchIcons(markets, universe);
    final featured = _wideFeaturedSet(tab, sub, markets, universe);

    // The browser's own scroll view. Embedded in Investments it is the
    // body of that page's nested scroll: it takes the page's primary
    // (inner) controller so the hero and pills above it scroll away
    // first, the page's own indicator refreshes it, and its list runs
    // under the host's dock.
    final embedded = widget.embedded;
    final list = CustomScrollView(
                  controller: embedded ? null : _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()),
                  slivers: [
                    // Clears the integrated top nav bar.
                    if (!embedded)
                      SliverToBoxAdapter(child: SizedBox(height: 64.h)),

                    // Hero balance, like the main screen (user decision:
                    // the balance lives at the top of each pool screen,
                    // above the open positions, not on the bottom bar).
                    // Its own ConsumerWidget so account/vault/pending
                    // ticks rebuild ONLY the header, not the whole
                    // scroll view (the old inline closures used this
                    // screen's ref). Inside Investments the one-balance
                    // hero above the pills is the hero.
                    if (!embedded)
                      const SliverToBoxAdapter(
                          child: InvestmentBalanceHeader(
                              product: InvestmentsProduct.trading)),

                    // Categories: ONE side-scrolling row of pills under
                    // the balance. A category with subcategories drills
                    // in: the row becomes "‹ Category" and its
                    // subcategories. Both filter the list below in place,
                    // like Predictions.
                    // Inside Investments the page's own pill carries the
                    // category (investments_category_sheet.dart): no row.
                    if (canBrowse && availableTabs.isNotEmpty && !embedded)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: PolyDrillRow(
                            drilledInto: drilled ? tab : null,
                            builder: (context, revealOnMount) => drilled
                                ? PolyAutoScrollRow(
                                    height: kutePillRowHeight(),
                                    revealOnMount: revealOnMount,
                                    itemCount: subs.length + 1,
                                    selectedIndex: subs.indexOf(sub) + 1,
                                    itemBuilder: (context, i) => i == 0
                                        ? kuteBackPill(context,
                                            label: tab
                                                .localizedLabel(context.l10n),
                                            onTap: () => _onBack(tab))
                                        : KutePill(
                                            label: subs[i - 1]
                                                .localizedLabel(context.l10n),
                                            selected: subs[i - 1] == sub,
                                            onTap: () => _onSub(subs[i - 1]),
                                          ),
                                  )
                                : PolyAutoScrollRow(
                                    height: kutePillRowHeight(),
                                    revealOnMount: revealOnMount,
                                    itemCount: availableTabs.length,
                                    selectedIndex: availableTabs.indexOf(tab),
                                    itemBuilder: (context, i) => KutePill(
                                      label: availableTabs[i]
                                          .localizedLabel(context.l10n),
                                      selected: availableTabs[i] == tab,
                                      onTap: () => _onTab(availableTabs[i]),
                                    ),
                                  ),
                          ),
                        ),
                      ),

                    // The category's list. While the universe first loads
                    // (nothing cached yet) show the grouped card with
                    // skeleton rows where the list will land.
                    if (!canBrowse)
                      const SliverToBoxAdapter(
                        child: InvestmentDiscoveryNotice(
                            capability: 'hyperliquid.browse'),
                      )
                    else if (marketsLoading && availableTabs.isEmpty)
                      const SliverToBoxAdapter(child: _HlGroupSkeleton())
                    else if (availableTabs.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: _EmptyState(),
                      )
                    else ...[
                      // The list under the pills fades in when the pill
                      // or the subcategory changes (never on a refresh);
                      // only an opacity runs, so the scroll position is
                      // untouched.
                      SliverSelectionFade(
                        selection: (tab, sub),
                        slivers: [
                          // No heading: the selected pill already names
                          // the list (October 2026).
                          if (awaitingBuilderMarkets)
                            const SliverToBoxAdapter(child: _HlGroupSkeleton())
                          else ...[
                            // The big squares, on the default view only
                            // (Trending, no subcategory): the four hyped
                            // stocks and commodities two by two, the
                            // Bitcoin home's Latest squares, above the
                            // list (which keeps its own order, less the
                            // squares' names). Only with four to show;
                            // search is its own screen, so the list here
                            // is never a search result.
                            if (_moversFor(tab, sub, markets, universe)
                                    .isEmpty &&
                                _moversLoading)
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: _wideWebFeatured &&
                                          tab != HlBrowseTab.watchlist
                                      ? const Padding(
                                          padding: EdgeInsets.fromLTRB(
                                              16, 0, 16, 4),
                                          child: HlWideFeaturedSkeleton())
                                      : const HlMovingNowStripSkeleton(),
                                ),
                              )
                            else if (featured?.isNotEmpty ??
                                _moversFor(tab, sub, markets, universe)
                                    .isNotEmpty)
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: featured != null
                                      // The wide web: every page's
                                      // featured card ([_wideFeaturedSet]).
                                      ? Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                              16, 0, 16, 4),
                                          child: HlWideFeatured(
                                              key: ValueKey(
                                                  'hl-wide-featured-${tab.name}-${sub.name}'),
                                              markets: featured,
                                              source: tab ==
                                                      HlBrowseTab.watchlist
                                                  ? 'watchlist'
                                                  : hlBrowseIsDefaultView(
                                                          tab, sub)
                                                      ? kHlMovingNowSource
                                                      : 'market_list'))
                                      : tab == HlBrowseTab.watchlist
                                      // The Watchlist's own squares: every
                                      // market shown whatever its logo.
                                      ? HlMovingNowStrip(
                                          key: const ValueKey(
                                              'hl-watchlist-squares'),
                                          markets: _moversFor(
                                              tab, sub, markets, universe),
                                          source: 'watchlist',
                                          blankUntilLogo: false,
                                        )
                                      : HlMovingNowStrip(
                                          markets: _moversFor(
                                              tab, sub, markets, universe)),
                                ),
                              ),
                            // The page grid's gutter under the squares on
                            // the wide board (4 under the strip, then 12).
                            // A category page's heading in its place.
                            if (_featuredPage(tab, sub))
                              SliverToBoxAdapter(
                                child: _HlBoardHeading(
                                  // What the navigation names: the
                                  // category for its "All …".
                                  selection.sub == HlBrowseSub.all
                                      ? tab.localizedLabel(context.l10n)
                                      : sub.localizedLabel(context.l10n),
                                  key: const ValueKey('hl-page-heading'),
                                  page: true,
                                  seeAll: const SizedBox.shrink(),
                                ),
                              )
                            else
                            SliverToBoxAdapter(
                                child: SizedBox(height: _wideBoard ? 12 : 8.h)),
                            // The whole list is in memory, in ONE grouped
                            // card like Home's Activity (founder, October
                            // 2026); the same self-subscribing
                            // [HlMarketCard] rows build lazily as they
                            // scroll in, so every price on screen is live.
                            // A short category page: its markets as the
                            // featured squares ([HlFeaturedSquares]).
                            if (_featuredPage(tab, sub))
                              _featuredOrRows(
                                  _listedFor(tab, sub, markets, universe))
                            else
                            ...marketGroupSlivers<HlMarket>(
                              context,
                              items: _listedFor(tab, sub, markets, universe),
                              groups: (_) => true,
                              dividerIndent: hlGroupRowIndent(),
                              divider: hlGroupRowDivider,
                              // The Dollars page's one grid (round two).
                              alignedGrid: _wideBoard,
                              fullRows: _wideBoard &&
                                      hlBrowseIsDefaultView(tab, sub)
                                  ? _kBoardGridRows
                                  : null,
                              build: (market, inGroup) => RepaintBoundary(
                                child: HlMarketCard(
                                  key: ValueKey(
                                      'hl-${market.kind.name}-${market.wireCoin}'),
                                  market: market,
                                  inGroup: inGroup,
                                ),
                              ),
                            ),
                            // The Watchlist's Edit, under its list: the
                            // watchlist sheet (hl_watchlist_sheet.dart).
                            if (tab == HlBrowseTab.watchlist)
                              SliverToBoxAdapter(
                                child: _WatchlistEditRow(
                                  onTap: () => showHlWatchlistSheet(context,
                                      source: 'watchlist_view'),
                                ),
                              ),
                            // Wide, the board under Trending (see
                            // [_boardSlivers]).
                            if (_wideBoard && hlBrowseIsDefaultView(tab, sub))
                              ..._boardSlivers(availableTabs, universe, [
                                ..._moversFor(tab, sub, markets, universe),
                                ..._listedFor(tab, sub, markets, universe),
                              ]),
                          ],
                        ],
                      ),
                      // Clears the bottom action bar (the host's dock
                      // when embedded).
                      SliverToBoxAdapter(
                          child: SizedBox(
                              height: embedded
                                  ? kuteDockScrollClearance(context)
                                  : _bottomDockHeight + 24.h)),
                    ],
                  ],
                );
    if (embedded) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: list,
      );
    }
    final scroll = KuteRefreshIndicator(
      onRefresh: _onRefresh,
      color: c.textPrimary,
      backgroundColor: c.surface,
      child: list,
    );

    return Scaffold(
      backgroundColor: context.isDark ? c.gradientBottom : c.background,
      // Tap anywhere outside the search field to dismiss the keyboard.
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Container(decoration: AppDecorations.screenGradient(context)),
            Positioned(
              top: -100.h,
              left: 0,
              right: 0,
              height: 400.h,
              child: Container(
                decoration: AppDecorations.ambientGlow(context),
              ),
            ),
            PlatformSafeArea(child: scroll),

            // The integrated top nav bar now lives ONCE in the persistent
            // nav shell (lib/screens/app_shell.dart), mounted above all four
            // tab pages — no longer painted per-screen. The 64.h top sliver
            // above still clears its space; this screen's scroll listener
            // drives its hide/reveal via navBarHiddenProvider.

            // Hide the bottom nav when the keyboard is open — Scaffold's
            // resizeToAvoidBottomInset would otherwise float the pill
            // directly above the keyboard with a visible gap.
            if (MediaQuery.of(context).viewInsets.bottom == 0) ...[
              // Frosted blur behind the bottom nav (same as Home).
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: _bottomDockHeight + 12.h,
                child: IgnorePointer(
                  child: ClipRect(
                    child: KuteBlur(
                      sigmaX: 4.0,
                      sigmaY: 4.0,
                      child: Container(color: Colors.transparent),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: InvestmentActionBar(
                  onHeightChanged: _onDockHeightChanged,
                  product: InvestmentsProduct.trading,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

}

// ───────────────────────── watchlist edit ─────────────────────────

/// "Edit ›" under the Watchlist's list: the quiet fold row of the
/// Portfolio's cards (BalancesFoldRow: 13 sp, w600, the secondary ink, the
/// chevron in the tertiary), at the list's 16 gutter and the rows' inset.
class _WatchlistEditRow extends StatelessWidget {
  const _WatchlistEditRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => _HlFoldRow(
        key: const ValueKey('hl-watchlist-edit'),
        label: context.l10n.edit,
        onTap: onTap,
      );
}

/// The quiet fold row ("Edit ›", "See all ›"): 13 sp, w600, the secondary
/// ink, the chevron in the tertiary, at the list's 16 gutter.
class _HlFoldRow extends StatelessWidget {
  const _HlFoldRow(
      {super.key,
      required this.label,
      required this.onTap,
      this.inline = false});

  final String label;
  final VoidCallback onTap;

  /// On a heading's row ([_HlBoardHeading]): no gutter of its own, the
  /// chevron on the row's right edge.
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding:
          inline ? EdgeInsets.zero : EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 0),
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: inline
                ? const EdgeInsets.fromLTRB(8, 4, 0, 4)
                : EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              mainAxisSize: inline ? MainAxisSize.min : MainAxisSize.max,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                  ),
                ),
                SizedBox(width: 2.w),
                Icon(Icons.chevron_right_rounded,
                    size: 16.w, color: c.textTertiary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A category's name over its first rows on the wide board (see
/// [_HyperliquidScreenState._boardSlivers]), its "See all ›" ([seeAll]) on
/// the same row: the Dollars Overview's heading style (14 sp, w600, the
/// secondary ink), the name on the grid's left edge and "See all" on its
/// right (the list's 16 gutter), the space over it the space between two
/// blocks of the page.
class _HlBoardHeading extends StatelessWidget {
  const _HlBoardHeading(this.label,
      {super.key, required this.seeAll, this.page = false});

  final String label;
  final Widget seeAll;

  /// A category page's own heading (see [_HyperliquidScreenState
  /// ._featuredPage]): at the page's top, its words on the left
  /// navigation's first line (a 40 row, as its first item).
  final bool page;

  @override
  Widget build(BuildContext context) => Padding(
        padding: page
            // The browse's first line: the page's 12 under the top bar.
            ? EdgeInsets.fromLTRB(16.w, 12, 16.w, 4)
            : EdgeInsets.fromLTRB(16.w, kHlBoardBlockGap, 16.w, 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (page) const SizedBox(height: 40),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: context.colors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.1,
                ),
              ),
            ),
            seeAll,
          ],
        ),
      );
}

/// The space between two blocks of the wide board (the squares and the
/// list under them, then each category under its heading).
const double kHlBoardBlockGap = 28;

/// A category page's heading on the Dollars page on EXPANDED, as
/// Investing's own ([_HlBoardHeading] with `page`): Predictions' category
/// pages wear the same (polymarket_screen.dart).
class HlBrowsePageHeading extends StatelessWidget {
  const HlBrowsePageHeading(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) =>
      _HlBoardHeading(label, page: true, seeAll: const SizedBox.shrink());
}

/// The wide board's quiet "See all ›" on a heading's row ([_HlFoldRow],
/// inline) for the other blocks of the Dollars page on EXPANDED: the
/// Overview's dashboard (dollars_overview_desk.dart), whose headings wear
/// the same link. On its own sheet of ink: the Overview's pane has no
/// Material of its own between it and the page's.
class HlBoardSeeAll extends StatelessWidget {
  const HlBoardSeeAll({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        type: MaterialType.transparency,
        child: _HlFoldRow(label: label, onTap: onTap, inline: true),
      );
}

// ───────────────────────── empty state ─────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.candlestick_chart_rounded,
              color: c.textTertiary,
              size: 48.sp,
            ),
            SizedBox(height: 16.h),
            Text(
              context.l10n.hlNoMarketsNow,
              style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// The grouped list card with skeleton rows in [HlMarketCard]'s shape,
/// while the markets load.
class _HlGroupSkeleton extends StatelessWidget {
  const _HlGroupSkeleton();

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(top: 8.h),
        child: PremiumGroupContainer(
          child: SkeletonRowList(
            count: 5,
            padding: EdgeInsets.zero,
            rowPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          ),
        ),
      );
}
