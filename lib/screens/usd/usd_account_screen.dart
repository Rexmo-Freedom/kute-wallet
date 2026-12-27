// The Dollars workspace. Entering from the wallet always opens the user's
// holdings. Only an explicit market pick or deep link opens a market.
// The same tab state drives mobile tabs and desktop navigation. Financial
// figures and in-flight lines come from the shared balance header.

import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/shared/kute_refresh_indicator.dart';
import 'package:kute/screens/home/components/get_app_notice.dart';
import 'dart:async' show unawaited;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart'
    show HlBrowseTab, hlBrowseSelectionProvider, hlDefaultBrowseSelection;
import 'package:kute/providers/hyperliquid_watchlist_provider.dart'
    show hlWatchlistProvider;
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolyBrowseSelection, polyBrowseSelectionProvider;
import 'package:kute/providers/refresh_everything_provider.dart';
import 'package:kute/providers/nav_bar_visibility_provider.dart';
import 'package:kute/providers/unified_search_provider.dart'
    show SearchCategory;
import 'package:kute/screens/home/components/kute_bottom_action_bar.dart';
import 'package:kute/screens/home/components/kute_shell_bar.dart'
    show KuteTopSearchField;
import 'package:kute/platform/kute_wide_frames.dart'
    show
        KuteBarPane,
        kuteBrowseListInset,
        kuteBrowsePagePadding,
        kuteDeskNavFrom,
        kuteDeskNavGap,
        kuteDeskNavWidthFor,
        kutePositionsColumnFrom,
        kuteTopBarHeight,
        kuteWindowWidth;
import 'package:kute/screens/home/components/kute_dock_host.dart';
import 'package:kute/screens/home/shell_wallet_screen.dart'
    show kShellTopBarSpacing;
import 'package:kute/screens/hyperliquid/hyperliquid_screen.dart';
import 'package:kute/screens/polymarket/polymarket_screen.dart';
import 'package:kute/screens/portfolio/investments_portfolio.dart';
import 'package:kute/screens/portfolio/open_investments_screen.dart'
    show InvestmentsProduct;
import 'package:kute/screens/portfolio/portfolio_screen.dart';
import 'package:kute/screens/receive/receive_sheet.dart'
    show showUsdReceiveSheet;
import 'package:kute/screens/search/unified_search_screen.dart';
import 'package:kute/screens/shared/investment_balance_header.dart';
import 'package:kute/screens/shared/kute_motion.dart'
    show SelectionFade, kuteMotion, kuteReduceMotion;
import 'package:kute/screens/shared/kute_pill_tabs.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/shared/stale_shimmer.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/screens/usd/components/market_toolbar.dart';
import 'package:kute/screens/usd/components/dollars_activity_tab.dart'
    show DollarsActivityTab, dollarsOverviewSplits;
import 'package:kute/screens/usd/components/dollars_overview_desk.dart'
    show dollarsOverviewDesk;
import 'package:kute/screens/usd/dollars_desk_nav.dart' show DollarsDeskNav;
import 'package:kute/screens/usd/investments_category_sheet.dart'
    show
        InvestmentsCategoryChips,
        investmentsCategoryLabel,
        investmentsCategoryShortLabel,
        showInvestmentsCategorySheet;
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart'
    show formatDollars;
import 'package:kute/providers/one_balance_provider.dart'
    show oneBalanceProvider;
import 'package:kute/providers/settings_provider.dart' show settingsProvider;
import 'package:kute/screens/shared/pending_deposit_line.dart'
    show PendingDepositLine;
import 'package:kute/screens/shared/money_movement_sheet.dart'
    show MoneyMovementAccount, showOwnMoneyMove;
import 'package:kute/screens/shared/receive_arrow_glyph.dart'
    show receiveArrowGlyph;
import 'package:kute/screens/usd/usd_withdraw_screen.dart'
    show showUsdWithdrawSheet;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/theme/kute_motion.dart';

/// Source key for every event this surface emits.
const String kUsdSurfaceSource = 'usd';

/// The dock's Receive as the Dollars receive flow's `entry_source`.
const String kUsdDockSource = 'usd_dock';

/// The action row's Swap as the Swap sheet's `entry_source`
/// (`move_sheet_opened`).
const String kUsdHomeSwapSource = 'usd_home_swap';

/// The compact pinned bar's height, in design units: the small total line
/// over the compact pills ([KutePillSize.compact], 32 high), with the
/// bar's own air.
const double kInvestmentsCompactBarHeight = 6 + 20 + 6 + 32 + 8;

/// The expanded header's height until its first layout reports the real
/// one (design units): the hero with its split line and the large pills.
const double _kExpandedHeaderEstimate = 158;

/// Keep the existing analytics and deep-link keys. The first tab is
/// Overview ([activity]), and [positions] opens the full Portfolio.
enum InvestmentsTab {
  activity('activity', Icons.receipt_long_rounded),
  investing('investing', Icons.trending_up_rounded),
  predictions('predictions', Icons.donut_large_rounded),
  positions('positions', Icons.pie_chart_rounded);

  const InvestmentsTab(this.key, this.icon);

  final String key;
  final IconData icon;

  /// The pill a link names, or null for an unknown or missing key (the
  /// old `earn` pill among them: Earn is shown nowhere). A link naming a
  /// Portfolio section ([PortfolioSection.forLink]: the old Portfolio
  /// pill, its Open, Orders, Activity and Statistics tabs among them)
  /// opens the Portfolio. `overview`, what [activity] reads, opens it too.
  static InvestmentsTab? fromKey(String? key) {
    if (key == 'overview') return InvestmentsTab.activity;
    for (final tab in values) {
      if (tab.key == key) return tab;
    }
    return PortfolioSection.forLink(key) != null
        ? InvestmentsTab.positions
        : null;
  }
}

/// Opens the Portfolio screen on [section] from anywhere (the section is
/// written first; the screen is pushed over whatever is on screen, once).
void openInvestmentsPortfolio(BuildContext context, PortfolioSection section) {
  final container = ProviderScope.containerOf(context, listen: false);
  container.read(portfolioSectionProvider.notifier).state = section;
  openPortfolioScreen(context);
}

/// Pushes the Portfolio screen (portfolio_screen.dart) where the section
/// was last left; a second push while it is already up does nothing.
void openPortfolioScreen(BuildContext context) {
  // ignore: discarded_futures
  OpenOnce.run('portfolio_screen', () => context.push(PortfolioScreen.route));
}

/// Opens what is held (a placed order's "View positions", a trade
/// notification): the Portfolio on Balances, where the positions are
/// listed under their venue (the Positions section is gone).
void openInvestmentsPositions(BuildContext context) =>
    openInvestmentsPortfolio(context, PortfolioSection.balances);

/// A resting order's confirmation "View orders" (founder request, October
/// 2026: Investing's "Order placed", a Predictions limit sell, a partly
/// filled limit buy): the Portfolio on P&L charts, where the resting
/// orders are listed. [product] (`investing` | `predictions`) and
/// [orderKind] (`open` | `close` | `limit_sell` | `limit_buy_partial`)
/// say which confirmation it was, categorical only.
void openInvestmentsOrders(BuildContext context,
    {required String product, required String orderKind}) {
  TrackingService.track('order_confirmation_view_orders_tapped',
      params: {'product': product, 'order_kind': orderKind});
  openInvestmentsPortfolio(context, PortfolioSection.charts);
}

/// Always show holdings first. Async balance and venue reads must never
/// navigate away from what the person selected.
const InvestmentsTab kInvestmentsDefaultTab = InvestmentsTab.activity;

/// The pill on screen. Shared so a deep link, a placed bet or Sal can
/// open a pill from outside the screen; the screen writes it on a tap.
final investmentsTabProvider =
    StateProvider<InvestmentsTab>((ref) => kInvestmentsDefaultTab);

/// The Bitcoin | Dollars switch landed on Dollars (a tap on the strip or a
/// swipe, app_shell.dart): the page opens on its default pill again
/// ([kInvestmentsDefaultTab]), wherever it was left. A link that names a
/// pill never comes through here: it lands on that pill
/// ([UsdAccountScreen.initialTab]). The pill is put back in place, with no
/// switch motion: the shell's slide brings the page in
/// ([_investmentsQuietPillProvider]). Writes no pill when it is already
/// the default, so the shell's pill listener stays quiet. Called from an
/// event handler, never while building.
void openInvestmentsOnDefaultTab(WidgetRef ref) {
  const opening = kInvestmentsDefaultTab;
  if (ref.read(investmentsTabProvider) == opening) return;
  ref.read(_investmentsQuietPillProvider.notifier).state = opening;
  ref.read(investmentsTabProvider.notifier).state = opening;
}

/// A pick of the pill [next], another than the one on screen: the page's
/// own pills and its left navigation ([_InvestmentsBodyState._pick]),
/// and the "See all" of the Overview's dashboard on a laptop
/// (dollars_overview_desk.dart), which is a tap on that pill. The same
/// events whichever asked.
void pickInvestmentsPill(WidgetRef ref, InvestmentsTab next) {
  final current = ref.read(investmentsTabProvider);
  if (next == current) return;
  // A pick switches in, as every switch does.
  ref.read(_investmentsQuietPillProvider.notifier).state = null;
  // The strip's own event, as the Home pills and the old Balance | Earn
  // pair reported, so the existing tiles keep counting. The Portfolio
  // carries the section it opens on as `sub`.
  TrackingService.track('analytics_tab_selected', params: {
    'tab': next.key,
    'from_tab': current.key,
    'surface': 'investments',
    if (next == InvestmentsTab.positions)
      'sub': ref.read(portfolioSectionProvider).eventName,
  });
  // The venue tabs' own open events, from the pills that open them now.
  switch (next) {
    case InvestmentsTab.investing:
      TrackingService.hyperliquidTabOpened();
    case InvestmentsTab.predictions:
      TrackingService.polymarketTabOpened();
    case InvestmentsTab.activity:
    case InvestmentsTab.positions:
      break;
  }
  ref.read(investmentsTabProvider.notifier).state = next;
}

/// The category picked on [left] goes back to its first one, Trending
/// (founder, 8 November 2026: "do not remember the last one we picked, also
/// open on the trending or on the equivalent in investing"). Called when the
/// page leaves that pill, by a pick or by coming back to Dollars
/// ([openInvestmentsOnDefaultTab]). A pill left is hidden at once, so nothing
/// moves on screen, and opening a market from a list changes no pill, so the
/// way back still lands on the same list. Investing's first one is its
/// Watchlist once that holds a market (founder, 13 November 2026;
/// hlDefaultBrowseSelection); Predictions keeps Trending.
void resetInvestmentsPicks(WidgetRef ref, InvestmentsTab left) {
  switch (left) {
    case InvestmentsTab.investing:
      ref.read(hlBrowseSelectionProvider.notifier).state =
          hlDefaultBrowseSelection(ref.read(hlWatchlistProvider));
    case InvestmentsTab.predictions:
      ref.read(polyBrowseSelectionProvider.notifier).state =
          const PolyBrowseSelection();
    case InvestmentsTab.activity:
    case InvestmentsTab.positions:
      break;
  }
}

/// Investing entered: a selection still at its untouched default (Trending,
/// nothing picked: what [resetInvestmentsPicks] left before the first
/// market was starred, by a market page's star or the watchlist sheet
/// anywhere) becomes the default now, the Watchlist once it holds a
/// market. A pick made on the way in (a link, search's "See all", which
/// names its subcategory) is kept.
void enterInvestingOnDefault(WidgetRef ref) {
  final sel = ref.read(hlBrowseSelectionProvider);
  if (sel.tab != HlBrowseTab.trending || sel.subs.isNotEmpty) return;
  final next = hlDefaultBrowseSelection(ref.read(hlWatchlistProvider));
  if (next.tab == sel.tab) return;
  ref.read(hlBrowseSelectionProvider.notifier).state = next;
}

/// The pill [openInvestmentsOnDefaultTab] last put on the page, until a
/// pick or a link moves it: that change is shown at once, not switched in
/// (the page is coming on screen; its slide is the motion). Read, never
/// watched.
final _investmentsQuietPillProvider =
    StateProvider<InvestmentsTab?>((_) => null);

/// The sections of the Dollars page in display order (founder, 26 November
/// 2026, phones and web): Overview first, the pill the page opens on
/// ([kInvestmentsDefaultTab]), then Investing, then Predictions. The one
/// ordered list the pills, the swipe between sections and the web sidebar
/// read; the enum's order and keys (`activity` is Overview) stay as they
/// were. The Portfolio is its own screen.
const List<InvestmentsTab> kInvestmentsPills = [
  InvestmentsTab.activity,
  InvestmentsTab.investing,
  InvestmentsTab.predictions,
];

/// The `/usd` location that opens on [tab]: what the venue routes
/// redirect to for the spending account.
String investmentsTabLocation(InvestmentsTab tab) => '/usd?tab=${tab.key}';

/// Shell branch: the spending account's Investments. Same chrome as the
/// other tab pages — screen gradient, the floating nav bar's room at the
/// top, the shared money dock at the bottom.
///
/// [initialTab] is the pill a link asked for (`/usd?tab=…`); null leaves
/// the pill where it was. [initialSection] is the Portfolio section it
/// names ([PortfolioSection.forLink]); null leaves the section where it
/// was. Both are applied on mount and again whenever a new link lands on
/// the branch (the page is updated in place, never remounted).
///
/// The backup banner [ShellWalletScreen] carries above its body is
/// deliberately not repeated here: this IS the spending account, and Home
/// already shows that account its card.
class UsdAccountScreen extends ConsumerStatefulWidget {
  const UsdAccountScreen(
      {super.key, this.initialTab, this.initialSection, this.overview});

  /// The app shell supplies the shared spending account page. A standalone
  /// market browser can still show its own portfolio overview.
  final Widget? overview;

  final InvestmentsTab? initialTab;
  final PortfolioSection? initialSection;

  @override
  ConsumerState<UsdAccountScreen> createState() => _UsdAccountScreenState();
}

class _UsdAccountScreenState extends ConsumerState<UsdAccountScreen> {
  @override
  void initState() {
    super.initState();
    _applyLinkedTab();
  }

  @override
  void didUpdateWidget(covariant UsdAccountScreen old) {
    super.didUpdateWidget(old);
    if (old.initialTab != widget.initialTab ||
        old.initialSection != widget.initialSection) {
      _applyLinkedTab();
    }
  }

  /// Post-frame: provider writes are illegal while the tree is building.
  /// A link naming the Portfolio (or one of its sections) opens the
  /// Portfolio screen over this page; a venue pill is picked in place.
  void _applyLinkedTab() {
    final tab = widget.initialTab;
    final section = widget.initialSection;
    if (tab == null && section == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (section != null) {
        ref.read(portfolioSectionProvider.notifier).state = section;
      }
      if (tab == InvestmentsTab.positions) {
        openPortfolioScreen(context);
      } else if (tab != null) {
        ref.read(_investmentsQuietPillProvider.notifier).state = null;
        ref.read(investmentsTabProvider.notifier).state = tab;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.overview != null && ref.watch(walletDollarsEnabled)) {
      // Keep entry behaviour when the market browsers are off stage.
      ref.listen<InvestmentsTab>(investmentsTabProvider, (_, next) {
        if (next == InvestmentsTab.investing) enterInvestingOnDefault(ref);
      });
      return widget.overview!;
    }
    return Container(
      decoration: widget.overview == null
          ? AppDecorations.screenGradient(context)
          : BoxDecoration(color: context.colors.background),
      // Only a venue shows a search pill. Money actions stay by the balance.
      child: KuteDockHost(
        frostBand: false,
        dockBuilder: (onHeightChanged) =>
            UsdAccountActionBar(onHeightChanged: onHeightChanged),
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: InvestmentsBody(
                onSelect: widget.overview == null ? null : (tab) =>
                    context.go(investmentsTabLocation(tab)),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

/// The hero and the pill row as the page's header slivers; the pill's
/// screen as its body (see the file header).
class InvestmentsBody extends ConsumerStatefulWidget {
  const InvestmentsBody({super.key, this.onSelect});

  /// Keep browser history in step when returning from markets to Dollars.
  final ValueChanged<InvestmentsTab>? onSelect;

  @override
  ConsumerState<InvestmentsBody> createState() => _InvestmentsBodyState();
}

class _InvestmentsBodyState extends ConsumerState<InvestmentsBody> {
  /// The pills on the page, in [kInvestmentsPills] order: Investing,
  /// Predictions, Overview (the Portfolio is its own screen, see the file
  /// header).
  static const List<InvestmentsTab> _tabs = kInvestmentsPills;

  /// The outer (header) scroll: the collapse, the chevron's way back up
  /// and the nav bar's "near the top" reveal all read it.
  final ScrollController _outer = ScrollController();

  /// Accumulated same-direction travel, feeding the nav-bar hide/reveal
  /// hysteresis below (the venue screens' own rule, run once here for
  /// every pill).
  double _navAccum = 0;

  /// The expanded header's height as its last layout measured it (the
  /// hero with whatever lines it carries and the large pills); zero
  /// until the first layout. The collapse runs over this minus the
  /// compact bar.
  double _expandedExtent = 0;

  /// The collapse's travel, as the last build sized it: the outer scroll
  /// offset at which the header is the compact bar.
  double _collapseRange = 0;

  /// The outer scroll back within its maximum once this frame's layout
  /// has shrunk the header (see the header sliver's builder).
  void _clampOuterAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_outer.hasClients) return;
      final position = _outer.position;
      if (!position.hasContentDimensions || !position.hasPixels) return;
      if (position.pixels > position.maxScrollExtent) {
        // The one call that moves the outer scroll without ending the
        // inner list's activity (jumpTo would stop a fling in hand).
        // ignore: invalid_use_of_protected_member
        position.forcePixels(position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _outer.dispose();
    super.dispose();
  }

  /// The expanded header's layout reported its height (post-frame, see
  /// [_MeasureHeight]): a different one resizes the sliver.
  ///
  /// COLLAPSED, IT STAYS COLLAPSED (founder, 2 November 2026: the
  /// Predictions list "jitters sometimes when the balance changes"). The
  /// hero grows a line per money movement on its way (an order being
  /// placed, a deposit arriving) and loses it when the money lands, so its
  /// height changes with the balance. With the page scrolled, the outer
  /// scroll rested at the old collapse range while the range moved with
  /// the hero: the header re-expanded by the new lines' height (the
  /// compact bar half faded, a slice of the hero showed) and the list
  /// under it slid down, then back up as the lines left. The outer scroll
  /// now moves with the range in the same frame as the resize, so a
  /// collapsed header keeps its compact bar and the list does not move.
  void _onExpandedHeight(double height) {
    if (!mounted || (height - _expandedExtent).abs() < 0.5) return;
    final oldRange = _collapseRange;
    final compact = kInvestmentsCompactBarHeight.h;
    final newRange = math.max(height, compact) - compact;
    if (_outer.hasClients && oldRange > 0) {
      final position = _outer.position;
      if (position.hasPixels && position.pixels >= oldRange - 0.5) {
        position.correctPixels(
            math.max(0.0, position.pixels + newRange - oldRange));
      }
    }
    setState(() => _expandedExtent = height);
  }

  /// Scrolls the page to the very top: the one state in which the whole
  /// header is on screen. Under Reduce Motion it jumps.
  void _expand() {
    if (!_outer.hasClients) return;
    HapticFeedback.selectionClick();
    if (kuteReduceMotion(context)) {
      _outer.jumpTo(0);
    } else {
      _outer.animateTo(0,
          duration: KuteMotion.settleDuration, curve: KuteMotion.settle);
    }
  }

  /// A scroll that stops with the header between its two states finishes
  /// the collapse, or undoes it, towards the nearer one: the header is the
  /// hero or the compact bar, never a blend left on screen. Run after the
  /// scroll's own end notification, never from inside it.
  void _snap() {
    if (!mounted || !_outer.hasClients) return;
    final range = _collapseRange;
    final pixels = _outer.position.pixels;
    if (range <= 0 || pixels <= 0 || pixels >= range) return;
    final target = pixels < range / 2 ? 0.0 : range;
    // The snap settles on the app's settle easing (KuteMotion).
    if (kuteReduceMotion(context)) {
      _outer.jumpTo(target);
    } else {
      _outer.animateTo(target,
          duration: KuteMotion.settleDuration, curve: KuteMotion.settle);
    }
  }

  void _pick(InvestmentsTab next) {
    final current = ref.read(investmentsTabProvider);
    // The pill on screen carries its category; tapping it again opens
    // the categories of that section (one pill row, nothing under it).
    // Overview has no categories: its bar opens the rest.
    if (next == current) {
      // On EXPANDED the categories are the chips under the pills.
      if (next != InvestmentsTab.activity &&
          KuteLayout.of(context) != KuteFormFactor.expanded) {
        unawaited(showInvestmentsCategorySheet(context, ref, next));
      }
      return;
    }
    HapticFeedback.selectionClick();
    pickInvestmentsPill(ref, next);
    widget.onSelect?.call(next);
  }

  /// Whether [notification] comes from the pill on screen (or the page
  /// itself) rather than from a pill kept mounted behind the stack,
  /// whose list the nested scroll drags along: every pill is wrapped in
  /// a [TickerMode] that is on for the selected one only.
  static bool _fromVisiblePill(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    final context = notification.context;
    return context == null || TickerMode.valuesOf(context).enabled;
  }

  /// Drive the persistent shell nav bar's hide/reveal from the page's
  /// scroll, whichever pill is scrolling. Reveal near the very top of the
  /// page; otherwise only toggle after ~12px of travel in one direction
  /// (hysteresis), the rule the venue screens used on their own lists.
  /// The outer scroll's end is also where the header snaps.
  bool _onScroll(ScrollNotification notification) {
    if (notification is ScrollEndNotification && notification.depth == 0) {
      Future<void>.microtask(_snap);
      return false;
    }
    if (notification is! ScrollUpdateNotification ||
        !_fromVisiblePill(notification)) {
      return false;
    }
    void setHidden(bool v) {
      if (ref.read(navBarHiddenProvider) != v) {
        ref.read(navBarHiddenProvider.notifier).state = v;
      }
    }

    final outerPixels = _outer.hasClients ? _outer.position.pixels : 0.0;
    if (outerPixels <= 24 && notification.metrics.pixels <= 24) {
      _navAccum = 0;
      setHidden(false);
      return false;
    }
    // Ignore the bounce region — overscroll rebound reads as a direction
    // flip and used to blink the bar.
    if (notification.metrics.outOfRange) return false;
    final delta = notification.scrollDelta ?? 0;
    if ((delta > 0 && _navAccum < 0) || (delta < 0 && _navAccum > 0)) {
      _navAccum = 0;
    }
    _navAccum += delta;
    if (_navAccum > 12) {
      setHidden(true);
    } else if (_navAccum < -12) {
      setHidden(false);
    }
    return false;
  }

  /// Pull-to-refresh is "update everything", on every pill: the shared
  /// refresh Home runs too (`refresh_everything_provider.dart`), with the
  /// pill's own market lists read beside it. Reported as
  /// `pull_to_refresh_executed` with screen `usd` (the Dollars screen's
  /// name before one balance) and the pill as `tab`.
  Future<void> _refresh() {
    final tab = ref.read(investmentsTabProvider);
    switch (tab) {
      // Overview holds the market map, drawn from Investing's lists.
      case InvestmentsTab.investing:
      case InvestmentsTab.activity:
        HyperliquidScreen.refreshMarkets(ref.invalidate);
      case InvestmentsTab.predictions:
        PolymarketScreen.refreshBrowse(ref);
      case InvestmentsTab.positions:
        break;
    }
    return ref.read(refreshEverythingProvider)(
        RefreshTrigger(kUsdSurfaceSource, tab: tab.key));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final form = KuteLayout.of(context);
    const tabs = _tabs;
    // The Portfolio is no pill any more: a stale pick of it (an old
    // session's) shows Overview.
    var selected = ref.watch(investmentsTabProvider);
    if (!tabs.contains(selected)) selected = InvestmentsTab.activity;
    ref.listen<InvestmentsTab>(investmentsTabProvider, (prev, next) {
      if (prev != null && prev != next) resetInvestmentsPicks(ref, prev);
      if (next == InvestmentsTab.investing) enterInvestingOnDefault(ref);
    });
    // The picked pill always carries its context ("Investing · Trending",
    // the category in the quieter weight) and the chevron in its circle;
    // a tap on it opens the pick (see _pick). The others are their name.
    KutePillItem item(InvestmentsTab tab) {
      final base = switch (tab) {
        InvestmentsTab.activity => l10n.overview,
        InvestmentsTab.investing => l10n.trading,
        InvestmentsTab.predictions => l10n.predictions,
        InvestmentsTab.positions => l10n.walletPortfolioAction,
      };
      // Overview holds no category: its name alone, picked or not. On
      // EXPANDED every pill is its name alone: the categories are the
      // chips under the pills (InvestmentsCategoryChips).
      if (tab != selected ||
          tab == InvestmentsTab.activity ||
          form == KuteFormFactor.expanded) {
        return KutePillItem(label: base);
      }
      return KutePillItem(
        label: base,
        detail: investmentsCategoryLabel(ref, l10n, tab),
        // Too long for the row even with the other pill hugging its name:
        // the subcategory alone (kute_pill_tabs.dart, nothing cut).
        shortDetail: investmentsCategoryShortLabel(ref, l10n, tab),
        menu: true,
      );
    }

    final workspace = widget.onSelect != null && ref.watch(walletOverviewEnabled);
    final compactExtent = workspace ? 54.0 : kInvestmentsCompactBarHeight.h;
    final expandedExtent = math.max(
        _expandedExtent > 0 ? _expandedExtent : _kExpandedHeaderEstimate.h,
        compactExtent);
    _collapseRange = expandedExtent - compactExtent;

    // The pill on screen, switched in as every switch is (see the
    // NestedScrollView's body below). On EXPANDED the Overview is the
    // left pane, its cards given the room ([DollarsActivityTab.wide]).
    final expanded = form == KuteFormFactor.expanded;
    // The left navigation in place of the pills and the chips
    // (dollars_desk_nav.dart), from [kuteDeskNavMinWidth].
    final deskNav = expanded &&
        MediaQuery.sizeOf(context).width >= kuteDeskNavFrom;
    final pillBody = SelectionFade(
      selection: selected,
      order: tabs.indexOf(selected),
      animate: ref.read(_investmentsQuietPillProvider) != selected,
      child: IndexedStack(
        index: tabs.indexOf(selected),
        // Every pill keeps its state; only the one on screen ticks.
        children: [
          for (final tab in tabs)
            TickerMode(
              enabled: tab == selected,
              child: switch (tab) {
                InvestmentsTab.activity => expanded
                    ? const DollarsActivityTab(wide: true)
                    : const DollarsActivityTab(),
                InvestmentsTab.investing =>
                  const HyperliquidScreen(embedded: true),
                InvestmentsTab.predictions =>
                  const PolymarketScreen(embedded: true),
                // Its own screen now (portfolio_screen.dart).
                InvestmentsTab.positions => const SizedBox.shrink(),
              },
            ),
        ],
      ),
    );

    final c = context.colors;
    // Market search stays scoped to the selected venue. Portfolio links
    // are part of the Overview and need no second floating action.
    return KuteBarContextScope(
      active: TickerMode.valuesOf(context).enabled,
      barContext: UsdAccountActionBar.barContext(context, selected),
      child: expanded
          ? _InvestmentsPanes(
              nav: deskNav
                  ? DollarsDeskNav(
                      // The first item on the browse's first line.
                      top: 12,
                      sections: [
                        for (final tab in tabs)
                          (
                            key: ValueKey('dollars-desk-nav-${tab.key}'),
                            label: item(tab).label,
                            selected: tab == selected,
                            onTap: () => _pick(tab),
                          ),
                      ],
                      categories: selected == InvestmentsTab.investing ||
                              selected == InvestmentsTab.predictions
                          ? InvestmentsCategoryChips(
                              key: ValueKey(
                                  'dollars-desk-nav-categories-${selected.key}'),
                              tab: selected,
                              tree: true)
                          : null,
                    )
                  : null,
              pills: workspace
                  ? MarketTabs(
                      labels: [for (final tab in tabs) item(tab).label],
                      selectedIndex: tabs.indexOf(selected),
                      onTap: (i) => _pick(tabs[i]),
                    )
                  : KutePillTabs(
                      items: [for (final tab in tabs) item(tab)],
                      selectedIndex: tabs.indexOf(selected),
                      onTap: (i) => _pick(tabs[i]),
                      size: kutePillSwitchSize,
                    ),
              chips: selected == InvestmentsTab.investing ||
                      selected == InvestmentsTab.predictions
                  ? InvestmentsCategoryChips(tab: selected)
                  : null,
              onRefresh: _refresh,
              // The Overview's too where its hero stands beside them
              // (dollarsOverviewSplits): the one column in one place
              // under all three sections.
              positionsAtRight: selected != InvestmentsTab.activity ||
                  dollarsOverviewSplits(MediaQuery.sizeOf(context).width),
              // The Overview's dashboard: the column is part of the page,
              // drawn with nothing held too (its empty state), Latest
              // under the positions (dollars_overview_desk.dart).
              positionsAlways: selected == InvestmentsTab.activity &&
                  dollarsOverviewDesk(MediaQuery.sizeOf(context).width),
              // Beside the Overview's hero, which is the Open profits card,
              // the column is the positions alone.
              positionsPnl: selected != InvestmentsTab.activity,
              notificationPredicate: (n) =>
                  n.depth == 0 && _fromVisiblePill(n),
              body: pillBody,
            )
          : _mediumColumn(form, NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: KuteRefreshIndicator(
          onRefresh: _refresh,
          color: c.textPrimary,
          backgroundColor: c.surface,
          // The pull lands on the pill's own list (the nested scroll hands
          // the overscroll to the inner lists, every mounted one of them),
          // so the page listens to the visible pill's list, not to the
          // header, and not to the pills kept mounted behind the stack.
          notificationPredicate: (n) => n.depth > 0 && _fromVisiblePill(n),
          child: NestedScrollView(
            controller: _outer,
            physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics()),
            headerSliverBuilder: (context, _) => [
              // The hero and the pills as one collapsing header (see the
              // file header), pinned as the compact bar, under the nav
              // bar's room while the bar is on screen.
              Consumer(
                builder: (context, ref, _) => TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                      end: ref.watch(navBarHiddenProvider) ? 0 : 1),
                  duration: kuteMotion(context, kNavBarSlideDuration),
                  curve: Curves.easeOut,
                  builder: (context, room, _) {
                    // The header's extents follow the nav bar's room and the
                    // hero's measured height: when they SHRINK while the
                    // outer scroll rests at its end, its pixels are past the
                    // new maximum, and the nested scroll's next fling
                    // asserts (`extra >= 0.0`, the red overlay the founder
                    // saw). Clamped after the frame, with the drag and the
                    // activity kept (forcePixels, never jumpTo).
                    _clampOuterAfterFrame();
                    return SliverPersistentHeader(
                      pinned: true,
                      delegate: _InvestmentsHeaderDelegate(
                        workspace: workspace,
                        items: [for (final tab in tabs) item(tab)],
                        selectedIndex: tabs.indexOf(selected),
                        onTap: (i) => _pick(tabs[i]),
                        onExpand: _expand,
                        onExpandedHeight: _onExpandedHeight,
                        figure: InvestmentBalanceHeader.oneBalanceFigure(ref),
                        expandedExtent: expandedExtent,
                        compactExtent: compactExtent,
                        topRoom: kShellTopBarSpacing.h * room,
                        background: workspace
                            ? c.background
                            : Theme.of(context).scaffoldBackgroundColor,
                      ),
                    );
                  },
                ),
              ),
            ],
            // A pill switch moves as every switch does (KuteMotion.switchIn,
            // founder 6 November 2026): the pill's page fades in and slides
            // 24 px from its side, a pill to the right from the right; a
            // category picked for the pill moves its list the same way
            // (the venue list's SliverSelectionFade). At once under Reduce
            // Motion.
            // The page put back on its default pill as the shell brings it
            // on screen ([openInvestmentsOnDefaultTab]) shows it at once.
            body: pillBody,
          ),
        ),
      )),
    );
  }

  /// MEDIUM: the phone page as it is, one column at
  /// [KuteLayout.columnMaxWidth], centred (kute_layout.dart). A phone: the
  /// page itself.
  static Widget _mediumColumn(KuteFormFactor form, Widget page) =>
      form == KuteFormFactor.medium
          ? Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                    maxWidth: KuteLayout.columnMaxWidth),
                child: page,
              ),
            )
          : page;
}

/// THE DOLLARS PAGE ON EXPANDED (kute_layout.dart; founder, 24 November
/// 2026: "on larger screens show the graphs on the left with the
/// interfaces on the right ... with what we already have, we just have to
/// move stuff around"; 26 November 2026: "the balance always on the top
/// ... check main fintech apps, and do what they do, like Polymarket").
/// The balance and Send · Receive · Convert are the desktop top
/// bar's (desktop_top_bar_money.dart), so the page is what you look at,
/// across the whole window (founder, 24 November 2026: "occupy full
/// screen?"), its lists' edges on the top bar's gutter
/// ([kuteBrowsePagePadding]):
///
///   * LEFT, the one scroll: the pill row at its top (Overview · Investing
///     · Predictions, their names alone), under Investing and Predictions
///     the pill's categories as a row of chips ([InvestmentsCategoryChips],
///     as Polymarket and Kalshi list theirs; no sheet), the in-flight lines
///     the hero wrote under the total ("Incoming $20.00", "unavailable
///     until balancing completes"), then the pill on screen. Overview is
///     the open positions and their P&L, its cards given the room
///     ([DollarsActivityTab.wide]); Investing and Predictions are their
///     browse, the lists in columns of the same cards (market_groups.dart,
///     four when four hold). Pull-to-refresh is the phone's.
///   * RIGHT, under Investing and Predictions and only while something is
///     open: a [KuteLayout.paneWidth] column with the open positions as
///     the Overview draws them (its cards, up to four, and Open profits),
///     still. Under Overview, or with nothing open, no column: the left
///     takes the page and its grids reflow.
class _InvestmentsPanes extends ConsumerStatefulWidget {
  const _InvestmentsPanes({
    this.nav,
    required this.pills,
    required this.chips,
    required this.onRefresh,
    required this.positionsAtRight,
    this.positionsAlways = false,
    this.positionsPnl = true,
    required this.notificationPredicate,
    required this.body,
  });

  /// The left navigation (dollars_desk_nav.dart) in place of [pills] and
  /// [chips], or null for the pills and the chips over the browse.
  final Widget? nav;

  final Widget pills;

  /// The picked venue pill's categories, or null (Overview).
  final Widget? chips;

  /// The open positions in a right column: under Investing and
  /// Predictions; never under Overview, which is them, on the left.
  final bool positionsAtRight;

  /// The Overview's dashboard on a laptop (dollars_overview_desk.dart):
  /// the column is drawn whatever it holds (nothing held: "No open
  /// positions" and its "Start investing"), with Latest under the
  /// positions.
  final bool positionsAlways;

  /// Whether that column carries the Open profits card under them.
  final bool positionsPnl;
  final RefreshCallback onRefresh;
  final ScrollNotificationPredicate notificationPredicate;
  final Widget body;

  @override
  ConsumerState<_InvestmentsPanes> createState() => _InvestmentsPanesState();
}

class _InvestmentsPanesState extends ConsumerState<_InvestmentsPanes> {
  /// Whether the positions column holds anything (it says so,
  /// [DollarsActivityTab.onHeld]).
  bool _held = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // In a browser under [kutePositionsColumnFrom] the positions are in
    // Overview only (the navigation and the browse take the window).
    final column = widget.positionsAtRight &&
        (_held || widget.positionsAlways) &&
        kuteWindowWidth(context) >= kutePositionsColumnFrom;
    final nav = widget.nav;
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Web only: the "get the app" notice at the top of the column,
        // at a phone's width on the lists' edge (get_app_notice.dart).
        Align(
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: KuteLayout.paneWidth),
            child: const GetAppNotice(
              surface: 'dollars',
              padding: EdgeInsets.fromLTRB(
                  kuteBrowseListInset, 8, kuteBrowseListInset, 4),
            ),
          ),
        ),
        // The phone's pill row, at a phone's width: never three pills
        // stretched across the pane.
        if (nav == null)
        Padding(
          // On the lists' edge (kuteBrowseListInset): the logo's, the
          // chips' and the grid's left edge are one line.
          padding: const EdgeInsets.fromLTRB(
              kuteBrowseListInset, 8, kuteBrowseListInset, 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: KuteLayout.paneWidth - 24),
              child: widget.pills,
            ),
          ),
        ),
        if (nav == null && widget.chips != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
                kuteBrowseListInset, 0, kuteBrowseListInset, 8),
            child: widget.chips,
          ),
        const _InFlightLines(),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n is ScrollUpdateNotification &&
                  ref.read(navBarHiddenProvider)) {
                ref.read(navBarHiddenProvider.notifier).state = false;
              }
              return false;
            },
            child: KuteRefreshIndicator(
              onRefresh: widget.onRefresh,
              color: c.textPrimary,
              backgroundColor: c.surface,
              notificationPredicate: widget.notificationPredicate,
              // Every list makes its own controller: the pills' lists
              // stand side by side in the stack, none of them the page's.
              // Their last rows clear the floating bar under this pane
              // (the lists pad their end by the bottom padding,
              // kuteDockScrollClearance).
              child: PrimaryScrollController.none(
                child: Builder(builder: (context) {
                  final mq = MediaQuery.of(context);
                  return MediaQuery(
                    data: mq.copyWith(
                        padding: mq.padding.copyWith(
                            bottom: math.max(
                                mq.padding.bottom, kuteBarScrollClearance))),
                    child: widget.body,
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
    return Padding(
      // The desktop top bar's room, which the shell keeps; the whole
      // window's width (founder, 24 November 2026: "occupy full screen?"),
      // the lists' edges on the top bar's gutter ([kuteBrowsePagePadding]).
      padding: const EdgeInsets.fromLTRB(kuteBrowsePagePadding,
          kuteTopBarHeight, kuteBrowsePagePadding, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The left navigation, its items' edge on the logo's
          // (kuteBrowseListInset in from the page's padding), closed by a
          // hairline; the browse's lists keep their own inset after it.
          if (nav != null) ...[
            Padding(
              padding: const EdgeInsets.only(
                  left: kuteBrowseListInset, right: kuteDeskNavGap),
              child: SizedBox(
                width: kuteDeskNavWidthFor(MediaQuery.sizeOf(context).width),
                child: nav,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 24),
              child: VerticalDivider(
                  width: 1, thickness: 1, color: c.borderSubtle),
            ),
            // With the lists' own inset, the browse's cards stand 24 after it.
            const SizedBox(width: kuteDeskNavGap - 4),
          ],
          // The floating Sal bar sits under the browse
          // (kute_wide_frames.dart, KuteBarPane).
          // Wide web: the search field pinned above the column, in
          // place of the floating pill (KuteTopSearchField).
          Expanded(
              child: KuteBarPane(
                  top: const KuteTopSearchField(), child: left)),
          if (column) const SizedBox(width: KuteLayout.paneGap),
          // Always mounted (its order timers run on, and it says
          // whether it holds anything); drawn only as the column.
          Offstage(
            key: const ValueKey('dollars-positions-column'),
            offstage: !column,
            child: SizedBox(
              width: KuteLayout.paneWidth,
              child: _InvestmentsPositionsColumn(
                pnl: widget.positionsPnl,
                overview: widget.positionsAlways,
                onHeld: (held) {
                  if (mounted && held != _held) {
                    setState(() => _held = held);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The in-flight lines the hero wrote under the total
/// ([InvestmentBalanceHeader.inFlightLines]: "Incoming $20.00", "$X
/// unavailable until balancing completes"), at the top of the left pane
/// on EXPANDED, where the balance is the top bar's. Nothing in flight:
/// nothing.
class _InFlightLines extends ConsumerWidget {
  const _InFlightLines();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(oneBalanceProvider);
    if (!InvestmentBalanceHeader.showsInFlight(state)) {
      return const SizedBox.shrink();
    }
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final lines = InvestmentBalanceHeader.inFlightLines(
        context, state, (v) => visible ? formatDollars(v) : '••••••');
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final line in lines)
              PendingDepositLine(investedText: '', noteText: line),
          ],
        ),
      ),
    );
  }
}

/// The right column on EXPANDED (see [_InvestmentsPanes]): the Overview's
/// open positions and Open profits, still; its own scroll only in a
/// window too short for it.
class _InvestmentsPositionsColumn extends StatelessWidget {
  const _InvestmentsPositionsColumn(
      {required this.onHeld, this.pnl = true, this.overview = false});

  final ValueChanged<bool> onHeld;
  final bool pnl;

  /// The Overview's own column on a laptop: Latest under the positions
  /// ([DollarsActivityTab.latest]).
  final bool overview;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        key: const ValueKey('investments-action-pane'),
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
            top: 8.h,
            bottom: MediaQuery.viewPaddingOf(context).bottom + 16.h),
        child: DollarsActivityTab(
            inPane: true, onHeld: onHeld, pnl: pnl, latest: overview),
      );
}

/// The collapsing header (see the file header): the hero and the large
/// pills at [expandedExtent], the compact bar at
/// [compactExtent], and the blend between them driven by the shrink
/// offset. The strip's own background, so the list frosts under nothing.
///
/// The expanded chrome is bottom-aligned in the shrinking box and
/// clipped, so it scrolls away the way it always did (the hero first,
/// the pills last) while it fades and the hero scales down; the compact
/// bar sits at the top and fades in. Whichever is under half way is the
/// one that takes taps and reads to assistive tech; the other is
/// offstage, with its state kept. The expanded chrome is laid out at its
/// own height whatever the box's, and reports that height
/// ([onExpandedHeight]) so the sliver's extent follows the hero's lines.
class _InvestmentsHeaderDelegate extends SliverPersistentHeaderDelegate {
  _InvestmentsHeaderDelegate({
    required this.workspace,
    required this.items,
    required this.selectedIndex,
    required this.onTap,
    required this.onExpand,
    required this.onExpandedHeight,
    required this.figure,
    required this.expandedExtent,
    required this.compactExtent,
    required this.topRoom,
    required this.background,
  });

  final bool workspace;
  final List<KutePillItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onExpand;
  final ValueChanged<double> onExpandedHeight;

  /// The total as the hero prints it, for the compact bar.
  final ({String text, bool stale}) figure;
  final double expandedExtent;
  final double compactExtent;

  /// The floating nav bar's room above the chrome: its full height while
  /// the bar is on screen, none while it is away, eased in between (see
  /// the file header). Both extents carry it, so the collapse's travel
  /// stays the same whatever it is.
  final double topRoom;
  final Color background;

  @override
  double get minExtent => topRoom + compactExtent;
  @override
  double get maxExtent => topRoom + math.max(expandedExtent, compactExtent);

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final range = maxExtent - minExtent;
    var t = range <= 0 ? 1.0 : (shrinkOffset / range).clamp(0.0, 1.0);
    // Reduce Motion: the two states, nothing in between.
    if (kuteReduceMotion(context)) t = t < 0.5 ? 0.0 : 1.0;
    final expandedOn = t < 0.5;

    final expanded = Positioned.fill(
      child: Offstage(
        offstage: t >= 1,
        child: IgnorePointer(
          ignoring: !expandedOn,
          child: ExcludeSemantics(
            excluding: !expandedOn,
            child: OverflowBox(
              alignment: Alignment.bottomCenter,
              minHeight: 0,
              maxHeight: double.infinity,
              child: Opacity(
                opacity: 1 - t,
                child: _MeasureHeight(
                  onHeight: onExpandedHeight,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Web only: the "get the app" notice at the top of
                      // the page (get_app_notice.dart); measured with the
                      // hero, so the header makes its room.
                      GetAppNotice(
                        surface: 'dollars',
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                      ),
                      if (workspace) ...[
                        MarketHeading(
                          figure: figure,
                          category: items[selectedIndex].detail,
                          onPortfolio: () =>
                              UsdAccountActionBar.openPortfolioFromBalance(context),
                          onCategory: () => onTap(selectedIndex),
                        ),
                        const _InFlightLines(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                          child: MarketTabs(
                            labels: [for (final item in items) item.label],
                            selectedIndex: selectedIndex,
                            onTap: onTap,
                          ),
                        ),
                      ] else ...[
                        // The total scales down towards the compact line's
                        // corner as it leaves.
                        Transform.scale(
                          scale: 1 - 0.6 * t,
                          alignment: Alignment.topLeft,
                          // The balance and the lines under it open the
                          // Portfolio, as the Overview's bar does (see the
                          // file header, 13 November 2026).
                          child: InvestmentBalanceHeader(
                            product: InvestmentsProduct.trading,
                            oneBalance: true,
                            showOpenPnl: true,
                            onTap: () =>
                                UsdAccountActionBar.openPortfolioFromBalance(
                                    context),
                          ),
                        ),
                        // Match the horizontal inset used on Bitcoin.
                        Padding(
                          padding: EdgeInsets.fromLTRB(16, 8.h, 16, 0),
                          child: const UsdAccountActionRow(),
                        ),
                        // ONE strip, exactly the home strip (founder, 31
                        // October 2026): two equal halves across the width,
                        // the picked half the white pill carrying its
                        // category ("Investing · Trending ⌄", a plain
                        // chevron); its tap opens the pick, the other's
                        // switches.
                        // More air around it (founder, 1 November 2026):
                        // 18 under the action row, 14 over the big cards.
                        Padding(
                          padding: EdgeInsets.fromLTRB(12.w, 18.h, 12.w, 14.h),
                          child: KutePillTabs(
                            items: items,
                            selectedIndex: selectedIndex,
                            onTap: onTap,
                            size: kutePillSwitchSize,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final compact = Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: compactExtent,
      child: Offstage(
        offstage: t <= 0,
        child: IgnorePointer(
          ignoring: expandedOn,
          child: ExcludeSemantics(
            excluding: expandedOn,
            child: Opacity(
              opacity: t,
              child: workspace
                  ? MarketTabs(
                      labels: [for (final item in items) item.label],
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                      onExpand: onExpand,
                    )
                  : _InvestmentsCompactBar(
                      items: items,
                      selectedIndex: selectedIndex,
                      onTap: onTap,
                      onExpand: onExpand,
                      figure: figure,
                    ),
            ),
          ),
        ),
      ),
    );

    // The room stays clear: the screen's gradient shows under the nav
    // bar, as it did above the page.
    return Padding(
      padding: EdgeInsets.only(top: topRoom),
      child: ColoredBox(
        color: background,
        child: ClipRect(
          child: Stack(children: [expanded, compact]),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_InvestmentsHeaderDelegate old) =>
      old.workspace != workspace ||
      old.selectedIndex != selectedIndex ||
      old.expandedExtent != expandedExtent ||
      old.compactExtent != compactExtent ||
      old.topRoom != topRoom ||
      old.background != background ||
      old.figure != figure ||
      old.items.length != items.length ||
      !_sameLabels(old.items, items);

  static bool _sameLabels(List<KutePillItem> a, List<KutePillItem> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i].label != b[i].label ||
          a[i].detail != b[i].detail ||
          a[i].menu != b[i].menu) {
        return false;
      }
    }
    return true;
  }
}

/// The collapsed header: the total in small text (the hero's figure, no
/// second line, opening nothing, as the hero opens nothing) over the same
/// pills a step smaller, and a chevron at the right end that expands
/// everything again.
class _InvestmentsCompactBar extends StatelessWidget {
  const _InvestmentsCompactBar({
    required this.items,
    required this.selectedIndex,
    required this.onTap,
    required this.onExpand,
    required this.figure,
  });

  final List<KutePillItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onExpand;
  final ({String text, bool stale}) figure;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 6.h, 12.w, 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 20.h,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 4.w),
                      // Still updating: dimmed and sweeping, as the hero
                      // is.
                      child: StaleShimmer(
                        stale: figure.stale,
                        child: Text(
                          figure.text,
                          key: const ValueKey('investments-compact-total'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color:
                                figure.stale ? c.textSecondary : c.textPrimary,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            height: 1.0,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                KutePillTabs(
                  items: items,
                  selectedIndex: selectedIndex,
                  onTap: onTap,
                  size: KutePillSize.compact,
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          GestureDetector(
            onTap: onExpand,
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 36.w,
              height: 58.h,
              child: Icon(
                Icons.expand_more_rounded,
                key: const ValueKey('investments-expand'),
                size: 22.sp,
                color: c.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reports its child's laid-out height, after the frame, whenever it
/// changes: how the collapsing header learns the expanded chrome's size.
class _MeasureHeight extends SingleChildRenderObjectWidget {
  const _MeasureHeight({required this.onHeight, required super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderMeasureHeight(onHeight);

  @override
  void updateRenderObject(
          BuildContext context, _RenderMeasureHeight renderObject) =>
      renderObject.onHeight = onHeight;
}

class _RenderMeasureHeight extends RenderProxyBox {
  _RenderMeasureHeight(this.onHeight);

  ValueChanged<double> onHeight;
  double? _reported;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (_reported == height) return;
    _reported = height;
    // Layout is no time to rebuild: report once the frame is drawn.
    SchedulerBinding.instance.addPostFrameCallback((_) => onHeight(height));
  }
}

/// Shared handlers for the Dollars actions and venue search. Send and
/// Receive use the wallet's Dollars account, independently of venue funds.
class UsdAccountActionBar extends ConsumerWidget {
  const UsdAccountActionBar({super.key, this.onHeightChanged});

  final ValueChanged<double>? onHeightChanged;

  /// Test seam: what Receive opens. Null opens the Dollars receive sheet
  /// ([showUsdReceiveSheet]); a test swaps in a recorder so the dock can
  /// be driven on its own.
  @visibleForTesting
  static void Function(BuildContext context)? debugReceiveOpener;

  /// The dock's Receive: the Dollars receive sheet on its first step,
  /// "From your Bitcoin" over the coins it also accepts.
  static void receive(BuildContext context) {
    TrackingService.markEntrySource('usd_receive', kUsdDockSource);
    final open = debugReceiveOpener;
    if (open != null) return open(context);
    // ignore: discarded_futures
    showUsdReceiveSheet(context);
  }

  /// Test seam: what Withdraw opens. Null opens the Withdraw sheet
  /// ([showUsdWithdrawSheet]).
  @visibleForTesting
  static void Function(BuildContext context)? debugWithdrawOpener;

  /// The dock's Withdraw: the Withdraw sheet on its first step, "To your
  /// wallet" over the coins the dollars can be sent out as.
  static void withdraw(BuildContext context) {
    final open = debugWithdrawOpener;
    if (open != null) return open(context);
    // ignore: discarded_futures
    showUsdWithdrawSheet(context);
  }

  /// Convert starts on Bitcoin → Dollars. The sheet checks which
  /// directions are available. Keep the existing swap analytics source.
  static void swap(BuildContext context) => unawaited(showOwnMoneyMove(
      context,
      from: MoneyMovementAccount.bitcoin,
      entrySource: kUsdHomeSwapSource));

  /// What the square searches for [tab]: a venue's own markets, results
  /// first and under the venue's own source, or, from Positions, everything
  /// (All: Predictions, Investing, then Transactions) under the Investments
  /// source. Positions used to open this account's activity alone, which
  /// read as past transactions rather than search (founder, 2026-10-27).
  static ({SearchCategory category, String source}) searchTarget(
          InvestmentsTab tab) =>
      switch (tab) {
        InvestmentsTab.activity => (
            category: SearchCategory.all,
            source: kUsdSurfaceSource
          ),
        InvestmentsTab.investing => (
            category: SearchCategory.perpetuals,
            source: 'trading'
          ),
        InvestmentsTab.predictions => (
            category: SearchCategory.predictions,
            source: 'predictions'
          ),
        InvestmentsTab.positions => (
            category: SearchCategory.all,
            source: kUsdSurfaceSource
          ),
      };

  static void search(BuildContext context, WidgetRef ref) {
    final tab = ref.read(investmentsTabProvider);
    final target = searchTarget(tab);
    showKuteSearch(
      context,
      initialCategory: target.category,
      searchFirst: true,
      searchHint: switch (tab) {
        InvestmentsTab.predictions => context.l10n.searchPredictionsHint,
        InvestmentsTab.investing => context.l10n.searchInvestmentsHint,
        InvestmentsTab.activity || InvestmentsTab.positions => null,
      },
      source: target.source,
    );
  }

  /// Reuse the Portfolio button's event key for the inline links.
  static const String portfolioActionId = 'portfolio';

  /// The `quick_action_tapped` source of the Portfolio opened from the
  /// Dollars balance (the hero's total and the lines under it), beside
  /// the bar's [kUsdSurfaceSource]: the same `portfolio` action, so the
  /// dashboards count both opens and can tell them apart.
  static const String balanceSource = 'usd_balance';

  /// The Dollars balance's tap (founder, 13 November 2026: "on the main
  /// balance, if we click on it, on Dollars we should also take the user
  /// to the Portfolio"): exactly the bar's "See full portfolio and
  /// activity", the Portfolio screen where its section was last left,
  /// reported as `quick_action_tapped` `portfolio` from [balanceSource].
  static void openPortfolioFromBalance(BuildContext context) {
    TrackingService.quickAction(portfolioActionId, source: balanceSource);
    openPortfolioScreen(context);
  }

  /// Searching a venue always searches its own market list.
  static KuteBarContext barContext(BuildContext context, InvestmentsTab tab) {
    final l10n = context.l10n;
    final hint = switch (tab) {
      InvestmentsTab.predictions => l10n.searchPredictionsHint,
      InvestmentsTab.investing => l10n.searchInvestmentsHint,
      InvestmentsTab.activity || InvestmentsTab.positions => null,
    };
    if (hint == null) return const KuteBarContext.hidden();
    final target = searchTarget(tab);
    return KuteBarContext(
      label: hint,
      category: target.category,
      searchHint: hint,
      source: target.source,
    );
  }

  static KuteDockAction portfolioAction(BuildContext context) => KuteDockAction(
        icon: Icons.pie_chart_outline_rounded,
        label: context.l10n.walletPortfolioAction,
        trackingId: portfolioActionId,
        onTap: () => openPortfolioScreen(context),
      );

  static List<KuteDockAction> moneyActions(BuildContext context) => [
        KuteDockAction(
          icon: Icons.north_east_rounded,
          label: context.l10n.send,
          trackingId: 'send',
          onTap: () => withdraw(context),
        ),
        KuteDockAction(
          icon: Icons.south_west_rounded,
          glyph: receiveArrowGlyph,
          label: context.l10n.receive,
          trackingId: 'receive',
          onTap: () => receive(context),
        ),
        KuteDockAction(
          icon: Icons.swap_horiz_rounded,
          label: context.l10n.walletConvert,
          trackingId: 'swap',
          onTap: () => swap(context),
        ),
      ];

  @override
  Widget build(BuildContext context, WidgetRef ref) => KuteBottomActionBar(
        source: kUsdSurfaceSource,
        onHeightChanged: onHeightChanged,
        actions: const [],
        onSearch: () => search(context, ref),
      );
}

/// Send, Receive and Convert under the Dollars balance.
class UsdAccountActionRow extends StatelessWidget {
  const UsdAccountActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = UsdAccountActionBar.moneyActions(context);
    void run(String id) {
      final action = actions.firstWhere((a) => a.trackingId == id);
      HapticFeedback.lightImpact();
      TrackingService.quickAction(id, source: kUsdSurfaceSource);
      action.onTap?.call();
    }

    return WalletActions(
      send: () => run('send'),
      receive: () => run('receive'),
      convert: () => run('swap'),
    );
  }
}

/// Reports the Investments tab opening for a deep link or a shortcut.
/// Kept next to the screen so callers don't re-derive the route name.
void trackUsdTabOpened(String source) {
  TrackingService.track('usd_tab_opened', params: {'source': source});
}
