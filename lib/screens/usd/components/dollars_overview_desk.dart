// lib/screens/usd/components/dollars_overview_desk.dart
//
// Dollars money: every figure here reads in dollars, whatever the Settings
// currency (polymarket_amount_formatter.dart).
//
// THE DOLLARS OVERVIEW ON A LAPTOP: A DASHBOARD (founder, 8 December 2026,
// of the Overview on a wide window, one enormous "Open profits $0.00"
// chart beside one position card: "on desktop we can for sure make the
// overview more interesting right?", then "do it now"). Only where the
// Overview splits into its pane and the positions column
// ([dollarsOverviewDesk]); a phone, MEDIUM and the stacked Overview of a
// narrow EXPANDED window are dollars_activity_tab.dart's, untouched. FOR
// THIS LAYOUT ONLY it reverses two decisions recorded there (8 November
// 2026: only the open positions and the P&L graph; then no market list
// and no "Latest" on the Overview).
//
// Nothing here is new chrome: every block is a widget, a surface and a
// string the app already has.
//
// LEFT, the pane ([DollarsOverviewDesk]), top down:
//
//   * FIGURES ([DollarsDeskFigures]), the market pages' stat tiles
//     (PositionStatTile): only what the top bar does NOT already say. The
//     bar over this page carries the total, the open profits and
//     Available (desktop_top_bar_money.dart), so none of the three is
//     repeated here (founder: nothing twice on one screen). The tiles:
//     "Invested" (the hero's own split, oneBalanceSplitFigures) with how
//     many positions are open under it; then, with both venues, what each
//     holds ("Investing", "Predictions": OneBalanceState.investedByVenue)
//     with that venue's open profits under it in its result colour; with
//     one venue only, "Amount at stake" (the Portfolio statistics' tile)
//     in their place, since the venue's figure would be Invested again.
//     Nothing invested: no tiles (all of them would read $0.00).
//   * ONE CHART CARD ([DollarsDeskChartCard]), its plot as tall as the
//     window leaves and with the laptop's scale (THE CHART'S HEIGHT AND
//     SCALE, below): the app's switch (KutePillTabs) between "Balance" (the
//     Dollars balance chart, BalanceHistoryChart on usdBalanceStepsProvider,
//     with its own figure, change and 1D to ALL row) and "Open profits"
//     (the open P&L engine's line the phone's card draws, DollarsPnlStrip,
//     with the ranges that line offers, openPnlRangesProvider, on the same
//     row). It opens on Balance; the pick is kept for the session, one
//     pick with the phone's card (which wears the same switch since the
//     same day, DollarsPnlStrip, and opens on Open profits). Only
//     what can be drawn is offered: no balance history, no Balance; nothing
//     open or nothing chartable, no Open profits; one alone, its name in
//     place of the switch; neither, no card. A tap on the card opens the
//     Portfolio on Balances, as the phone's Open profits card does.
//   * TWO SHORT LISTS side by side ([DollarsDeskMarkets]; one over the
//     other where the pane is too narrow for two columns): "Moving now",
//     the markets the Investing browser's Trending strip names, in its
//     order (hlTrendingStripLending through hlStripWithLogos: one rule for
//     both), as the browser's own rows (HlMarketCard) on one card; and
//     "Trending predictions", the Predictions browser's Trending in its
//     order (polyTopMarkets then the list, polyTrendingSplit), never a
//     timed crypto round, as the search home's prediction rows
//     (SearchPredictionRow: the browser's own card carries Yes / No slip
//     buttons and is three rows tall). [kDollarsDeskMarketRows] each. A
//     tap opens the market exactly as from its browser. Each heading
//     carries the board's "See all ›" (HlBoardSeeAll), which is a tap on
//     that venue's pill (pickInvestmentsPill; Investing on Trending, as
//     search's "See all" lands).
//
// THE CHART'S HEIGHT AND SCALE (founder, 10 December 2026, of a 2000 x
// 1260 window with half the page empty: "maybe these graphs should have
// scales, and the second one be bigger"). The plot is what the window
// leaves once the rest of the page is laid ([dollarsDeskPlotHeight]: the
// window's height less 844, never under 152 nor over 520), so at 1440 x
// 900 the two lists under the card are still on screen and a tall window
// is filled. Both charts wear the chart's scale (kute_trend_chart.dart,
// [KuteTrendAxes]): round dollar levels in a column at the right, zero
// one of them on Open profits, and the dates under the plot; with
// balances hidden the dates alone.
//
// RIGHT, the positions column (usd_account_screen.dart), always drawn
// under Overview here: the open positions as they were (the same desk
// cards, placing and waiting orders, order and limits), then LATEST
// ([DollarsDeskLatest]): the newest [kDollarsDeskLatestRows] entries of
// the Investments activity, the Portfolio's Activity rows on one card
// (same widgets, same tap, "Paid from ..." where a funding chain folded
// in), under the home's "Latest" heading with "See all ›" (the Activity
// screen on the Investments scope). Nothing held: "No open positions" and
// its "Start investing", as the Overview's empty state always was.
//
// GATING. A venue whose tab the account does not have, or whose browse
// the runtime policy closes (`hyperliquid.browse`, `polymarket.browse`,
// the region rules behind them), shows no list and no tile; the other
// list takes the row. Earn is nowhere. Nothing suggests leverage.
//
// BALANCES HIDDEN: every personal figure is dots (the tiles, the chart's
// figure and change, the positions mask their own, and Latest's amounts
// go with the balances, at the first privacy level: [ActivityRowMask]);
// market prices and chances stay.
//
// COST. The lists read what the browsers behind the other two pills
// already read (hyperliquidBrowseUniverseProvider, the Trending feed's
// polyBrowseFeedProvider), and only while the Overview is on screen
// (TickerMode): no loop and no request of their own. Latest reads the
// activity the open P&L engine already keeps.
//
// Analytics: nothing new. A market's tap sends its page's own view event
// with entry_source `overview`; "See all" on a list is the pill's own
// `analytics_tab_selected`; the chart switch is `analytics_tab_selected`
// {tab, from_tab: balance | open_profits, surface: overview}; Latest's
// "See all" is `activity_history_opened` {entry_source: overview}; a
// position's and an activity row's taps are their own, unchanged.

import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show NumberFormat;

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/balance_history.dart'
    show BalanceRange, balanceSeries;
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart'
    show
        kuteBrowseColumnMin,
        kuteDeskNavFrom,
        kutePositionsColumnFrom,
        kuteWindowIsExpanded,
        kuteWindowWidth;
import 'package:kute/providers/hyperliquid_markets_provider.dart'
    show
        HlBrowseSub,
        HlBrowseTab,
        hlBrowseListForTab,
        hlBrowseSelectionProvider,
        hyperliquidBrowseUniverseProvider,
        hyperliquidPerpMarketsProvider;
import 'package:kute/providers/one_balance_provider.dart'
    show oneBalanceProvider;
import 'package:kute/providers/open_pnl_history_provider.dart'
    show
        OpenPnlChartStatus,
        openPnlChartStatusProvider,
        openPnlHistoryProvider,
        openPnlRangeProvider,
        openPnlRangesProvider,
        openPnlShownRangeProvider,
        openPnlWindowProvider;
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolyFeedQuery, PolyPill, polyBrowseFeedProvider;
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceStepsProvider;
import 'package:kute/screens/activity/activity_history_screen.dart'
    show showActivityHistory;
import 'package:kute/screens/analytics/components/balance_history_chart.dart';
import 'package:kute/screens/home/components/kute_dock_host.dart'
    show kuteDockScrollClearance;
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart'
    show HlIconAvailability;
import 'package:kute/screens/hyperliquid/components/hl_market_card.dart';
import 'package:kute/screens/hyperliquid/components/hl_moving_now_strip.dart'
    show hlListUnderStrip, hlStripWithLogos, hlTrendingStripLending;
import 'package:kute/screens/hyperliquid/hyperliquid_screen.dart'
    show HlBoardSeeAll;
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/polymarket/components/poly_feed_utils.dart'
    show collapseByGameId;
import 'package:kute/screens/polymarket/components/top_markets_strip.dart'
    show polyTopMarkets, polyTrendingSplit;
import 'package:kute/screens/polymarket/market_detail_sheet.dart';
import 'package:kute/screens/polymarket/polymarket_screen.dart'
    show openPredictionsDeposit;
import 'package:kute/screens/portfolio/components/balances_overview.dart'
    show kBalancesCentUsd;
import 'package:kute/screens/portfolio/components/portfolio_pnl_chart.dart'
    show pnlResultColor;
import 'package:kute/screens/portfolio/investments_portfolio.dart'
    show PortfolioSection;
import 'package:kute/screens/portfolio/open_investments_screen.dart'
    show dollarsOpenPnl, openPnlPercent, portfolioOpenPnl;
import 'package:kute/screens/portfolio/portfolio_filters.dart'
    show PortfolioVenues, portfolioVenuesProvider;
import 'package:kute/screens/search/components/search_rows.dart'
    show SearchPredictionRow;
import 'package:kute/screens/shared/all_activity.dart'
    show
        ActivityScope,
        AllActivityEntry,
        activityPaidFromNote,
        watchAllActivity;
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/screens/shared/charts/kute_chart_format.dart'
    show kuteChangeSign, kuteSignedPercent;
import 'package:kute/screens/shared/charts/kute_trend_chart.dart';
import 'package:kute/screens/shared/charts/kute_trend_window.dart'
    show kuteTrendArrow, kuteTrendWindow;
import 'package:kute/screens/shared/hyperliquid_fill_activity.dart'
    show HyperliquidFillActivityRow;
import 'package:kute/screens/shared/investment_balance_header.dart'
    show InvestmentBalanceHeader;
import 'package:kute/screens/shared/kute_pill_tabs.dart';
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/screens/shared/position_rows_card.dart'
    show PositionStatTile, positionTileCaptionStyle, positionTileValueStyle;
import 'package:kute/screens/shared/rolling_number_text.dart';
import 'package:kute/screens/shared/transactions_builder.dart'
    show ActivityRowMask, ActivityRowNote, buildUnifiedTransactionItem;
import 'package:kute/screens/usd/components/dollars_activity_tab.dart'
    show DollarsOverviewHeading, dollarsOverviewSplits;
import 'package:kute/screens/usd/usd_account_screen.dart'
    show InvestmentsTab, openInvestmentsPortfolio, pickInvestmentsPill;
import 'package:kute/services/hyperliquid/hl_markets_disk_cache.dart'
    show HlMarketsDiskCache;
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/polymarket/crypto_round.dart'
    show polyCryptoRoundOf;
import 'package:kute/services/runtime_capabilities_service.dart'
    show runtimeCapabilitiesProvider;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// The rows of each market list ("Moving now", "Trending predictions"):
/// four, five where the window is at least
/// [kDollarsDeskTallWindow] tall and has the room.
const int kDollarsDeskMarketRows = 4;
const int kDollarsDeskMarketRowsTall = 5;
const double kDollarsDeskTallWindow = 1000;

/// How many rows each market list shows in [context]'s window.
int dollarsDeskMarketRows(BuildContext context) =>
    MediaQuery.sizeOf(context).height >= kDollarsDeskTallWindow
        ? kDollarsDeskMarketRowsTall
        : kDollarsDeskMarketRows;

/// The rows of "Latest".
const int kDollarsDeskLatestRows = 4;

/// The chart card's plot at its shortest: with the card's switch, figure,
/// dates, range row and padding the card then stands about 355 tall.
const double kDollarsDeskPlotHeight = 152;

/// The chart card's plot at its tallest.
const double kDollarsDeskPlotHeightMax = 520;

/// What the dashboard holds around the plot on a tall window: the top
/// bar, the tiles, the card's own rows, the two lists at five rows and
/// the floating bar's room under them.
const double kDollarsDeskPlotChrome = 844;

/// The chart card's plot in a window [windowHeight] tall (see the file
/// header): what the window leaves after [kDollarsDeskPlotChrome],
/// between [kDollarsDeskPlotHeight] and [kDollarsDeskPlotHeightMax].
double dollarsDeskPlotHeight(double windowHeight) =>
    (windowHeight - kDollarsDeskPlotChrome)
        .clamp(kDollarsDeskPlotHeight, kDollarsDeskPlotHeightMax)
        .toDouble();

/// What a market's page and the Activity screen are told they were opened
/// from, here.
const String kDollarsDeskSource = 'overview';

/// Whether the Overview on a window [window] wide is the dashboard (see
/// the file header): where it splits into its pane and the positions
/// column ([dollarsOverviewSplits]) and the window draws that column.
/// Pure for the tests.
bool dollarsOverviewDesk(double window) =>
    dollarsOverviewSplits(window) && window >= kutePositionsColumnFrom;

/// The chart the card shows ([DollarsDeskChartCard]).
enum DollarsDeskChart {
  balance('balance'),
  openProfits('open_profits');

  const DollarsDeskChart(this.eventName);

  /// Its name in `analytics_tab_selected`.
  final String eventName;
}

/// The chart picked on the Overview's chart card, one pick for the
/// laptop's ([DollarsDeskChartCard]) and the phone's (DollarsPnlStrip),
/// for the rest of the session as the Portfolio's section is kept
/// (portfolioSectionProvider): never stored. Null until the person picks:
/// each card then opens on its own side (the laptop's on Balance, the
/// phone's on Open profits, the card it always was).
final dollarsDeskChartProvider =
    StateProvider<DollarsDeskChart?>((ref) => null);

/// What a chart card shows: the pick while it is [offered], else the
/// card's [opening] side, else what there is.
DollarsDeskChart dollarsChartShown(
        DollarsDeskChart? picked, List<DollarsDeskChart> offered,
        {required DollarsDeskChart opening}) =>
    picked != null && offered.contains(picked)
        ? picked
        : offered.contains(opening)
            ? opening
            : offered.first;

/// The Dollars balance line for the phone's compact card (DollarsPnlStrip
/// on Balance): the balance now over the Dollars balance chart's own
/// series on the range that chart is on (balanceChartRangeProvider
/// 'dollars': the past month to start). Null with no history to draw.
({double now, List<double> values, List<DateTime> times})? dollarsBalanceLine(
    WidgetRef ref) {
  final history = ref.watch(usdBalanceStepsProvider);
  if (history.changes.isEmpty && history.opening <= 0) return null;
  final range = ref.watch(balanceChartRangeProvider('dollars'));
  final series = balanceSeries(history, DateTime.now(), range: range);
  final shown = kuteTrendWindow(series, series.spanFor(range));
  return (
    now: shown.values.isEmpty ? history.current : shown.values.last,
    values: shown.values,
    times: shown.times,
  );
}

/// The chart card's switch, the app's own (KutePillTabs, compact) at a
/// phone's width: "Balance" | "Open profits". A pick is the strip's
/// `analytics_tab_selected` with the Overview as its surface, on the
/// laptop's card and the phone's alike.
class DollarsChartSwitch extends ConsumerWidget {
  const DollarsChartSwitch(
      {super.key, required this.offered, required this.shown});

  final List<DollarsDeskChart> offered;
  final DollarsDeskChart shown;

  static String nameOf(AppLocalizations l10n, DollarsDeskChart chart) =>
      switch (chart) {
        DollarsDeskChart.balance => l10n.balance,
        DollarsDeskChart.openProfits => l10n.portfolioStatOpenPnl,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    // Never two pills stretched across the card.
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 260),
      child: KutePillTabs(
        horizontalPadding: 0,
        size: KutePillSize.compact,
        items: [
          for (final chart in offered) KutePillItem(label: nameOf(l10n, chart)),
        ],
        selectedIndex: offered.indexOf(shown),
        onTap: (i) {
          final next = offered[i];
          if (next == shown) return;
          HapticFeedback.selectionClick();
          TrackingService.track('analytics_tab_selected', params: {
            'tab': next.eventName,
            'from_tab': shown.eventName,
            'surface': kDollarsDeskSource,
          });
          ref.read(dollarsDeskChartProvider.notifier).state = next;
        },
      ),
    );
  }
}

/// A block's surface with no margin of its own: [PremiumGroupContainer]'s
/// (the same decoration and clip), on the pane's own 16 gutter.
class _DeskCard extends StatelessWidget {
  const _DeskCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: PremiumGroupContainer.decorationOf(context),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(PremiumGroupContainer.radius),
          child: child,
        ),
      );
}

/// The Overview's left pane on a laptop (see the file header): the
/// figures, the chart card and the venues' lists, one scroll.
class DollarsOverviewDesk extends StatelessWidget {
  const DollarsOverviewDesk({super.key});

  @override
  Widget build(BuildContext context) {
    // The first block on the positions column's first line (its 8 and the
    // heading's 14) beside the left navigation; under the pills their row
    // is above it already. As the hero stood.
    final top =
        kuteWindowWidth(context) >= kuteDeskNavFrom ? 8.h + 14.h : 0.0;
    return CustomScrollView(
      key: const ValueKey('dollars-activity-list'),
      physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics()),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, top, 16.w, 0),
          sliver: const SliverToBoxAdapter(
            child: Column(
              key: ValueKey('dollars-overview-desk'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DollarsDeskFigures(),
                DollarsDeskChartCard(),
                DollarsDeskMarkets(),
              ],
            ),
          ),
        ),
        // The last block clear of the floating bar.
        SliverToBoxAdapter(
          child: SizedBox(height: 24.h + kuteDockScrollClearance(context)),
        ),
      ],
    );
  }
}

/// The figures the top bar does not carry (see the file header), as the
/// market pages' stat tiles, as tall as the tallest. Nothing invested:
/// nothing.
class DollarsDeskFigures extends ConsumerWidget {
  const DollarsDeskFigures({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venues = ref.watch(portfolioVenuesProvider);
    if (!venues.any) return const SizedBox.shrink();
    final open = dollarsOpenPnl(ref);
    final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
    if (open == null && split.investedUsd < kBalancesCentUsd) {
      return const SizedBox.shrink();
    }
    final c = context.colors;
    final l10n = context.l10n;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    String money(double usd) => visible ? formatDollars(usd) : '••••••';
    Widget value(String text) =>
        Text(text, maxLines: 1, style: positionTileValueStyle(c));

    // A venue's open profits under what it holds, in its result colour;
    // hidden with the balances, and nothing where the venue holds nothing.
    Widget? pnlOf(PortfolioVenues venue) {
      if (!visible) return null;
      final part = portfolioOpenPnl(ref, venue);
      if (part == null) return null;
      // Under a cent is no move.
      final usd = part.usd.abs() < kBalancesCentUsd ? 0.0 : part.usd;
      return Text(
        '${kuteTrendArrow(usd)}${formatDollars(usd.abs())}',
        maxLines: 1,
        style: positionTileCaptionStyle(c,
            color: usd == 0 ? null : pnlResultColor(c, usd)),
      );
    }

    final byVenue = ref.watch(oneBalanceProvider.select((s) => s.investedByVenue));
    final both = venues.trading && venues.predictions && byVenue.isNotEmpty;
    final tiles = <Widget>[
      PositionStatTile(
        key: const ValueKey('dollars-desk-figure-invested'),
        label: l10n.portfolioInvestedLabel,
        value: value(money(split.investedUsd)),
        caption: open == null
            ? null
            : Text(l10n.portfolioPositionsCount(open.count),
                maxLines: 1, style: positionTileCaptionStyle(c)),
      ),
      if (both) ...[
        PositionStatTile(
          key: const ValueKey('dollars-desk-figure-investing'),
          label: l10n.trading,
          value: value(money(byVenue[OneBalanceVenue.investing] ?? 0)),
          caption: pnlOf(
              const PortfolioVenues(trading: true, predictions: false)),
        ),
        PositionStatTile(
          key: const ValueKey('dollars-desk-figure-predictions'),
          label: l10n.predictions,
          value: value(money(byVenue[OneBalanceVenue.predictions] ?? 0)),
          caption: pnlOf(
              const PortfolioVenues(trading: false, predictions: true)),
        ),
      ] else if (open != null && open.costed)
        // One venue: its figure would be Invested again.
        PositionStatTile(
          key: const ValueKey('dollars-desk-figure-at-stake'),
          label: l10n.portfolioStatAtStake,
          value: value(money(open.costUsd)),
        ),
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: IntrinsicHeight(
        key: const ValueKey('dollars-desk-figures'),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, tile) in tiles.indexed) ...[
              if (i > 0) SizedBox(width: 10.w),
              Expanded(child: tile),
            ],
          ],
        ),
      ),
    );
  }
}

/// The one chart card (see the file header): Balance or Open profits on
/// the app's switch, each with its own figure and range row, the plot
/// [dollarsDeskPlotHeight] tall with the laptop's scale. A tap opens the
/// Portfolio on Balances.
class DollarsDeskChartCard extends ConsumerWidget {
  const DollarsDeskChartCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l10n = context.l10n;
    final history = ref.watch(usdBalanceStepsProvider);
    final hasHistory = history.changes.isNotEmpty || history.opening > 0;
    final open = dollarsOpenPnl(ref);
    final status = open == null
        ? OpenPnlChartStatus.none
        : ref.watch(openPnlChartStatusProvider);
    // Only what can be drawn is offered.
    final offered = [
      if (hasHistory) DollarsDeskChart.balance,
      if (status != OpenPnlChartStatus.none) DollarsDeskChart.openProfits,
    ];
    if (offered.isEmpty) return const SizedBox.shrink();
    // On Balance until the person picks.
    final shown = dollarsChartShown(
        ref.watch(dollarsDeskChartProvider), offered,
        opening: DollarsDeskChart.balance);

    final head = Row(
      children: [
        if (offered.length > 1)
          DollarsChartSwitch(
              key: const ValueKey('dollars-desk-chart-switch'),
              offered: offered,
              shown: shown)
        else
          // One alone: its name, as the phone's card writes it.
          Text(
            DollarsChartSwitch.nameOf(l10n, shown),
            key: const ValueKey('dollars-desk-chart-label'),
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        const Spacer(),
        Icon(Icons.chevron_right_rounded, size: 18.sp, color: c.textTertiary),
      ],
    );

    final Widget body = switch (shown) {
      DollarsDeskChart.balance => BalanceChartPlotHeight(
          height: dollarsDeskPlotHeight(MediaQuery.sizeOf(context).height),
          scale: true,
          child: BalanceHistoryChart(
            key: const ValueKey('dollars-desk-balance-chart'),
            history: history,
            // The account holds dollars: dollars whatever the Settings
            // currency.
            format: NumberFormat.simpleCurrency(name: 'USD').format,
            rangeKey: 'dollars',
            trackingChart: 'valuation',
            rangeMaxWidth: KuteLayout.paneWidth,
            scaleFormat: formatDollarsLevel,
            scaleMinStep: 0.01,
          ),
        ),
      DollarsDeskChart.openProfits =>
        _OpenProfitsChart(loading: status == OpenPnlChartStatus.loading),
    };

    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          key: const ValueKey('dollars-desk-chart'),
          behavior: HitTestBehavior.opaque,
          // The card is one tap to the Portfolio, as the phone's Open
          // profits card; its switch, its ranges and a scrub are their own.
          onTap: () {
            HapticFeedback.selectionClick();
            openInvestmentsPortfolio(context, PortfolioSection.balances);
          },
          child: DecoratedBox(
            decoration: PremiumGroupContainer.decorationOf(context),
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  head,
                  SizedBox(height: 14.h),
                  body,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The card's Open profits: the open positions' P&L now, signed in its
/// result colour, the percent of what they cost on the quiet line under
/// it, over the open P&L engine's line (the phone's card's own series,
/// its last point the figure) with the ranges that line offers. Laid as
/// the Balance chart lays its own (the same figure, line and plot), so
/// the card keeps its height across the switch. Still: no scrub.
class _OpenProfitsChart extends ConsumerWidget {
  const _OpenProfitsChart({required this.loading});

  /// The history is being read: the plot's shape.
  final bool loading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final open = dollarsOpenPnl(ref);
    if (open == null) return const SizedBox.shrink();
    final venues = ref.watch(portfolioVenuesProvider);
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    // Under a cent is no move.
    final usd = open.usd.abs() < kBalancesCentUsd ? 0.0 : open.usd;
    final color = !visible ? c.textPrimary : pnlResultColor(c, usd);
    final figure = !visible
        ? '••••••'
        : '${kuteChangeSign(usd)}${formatDollars(usd.abs())}';
    final percent = visible && usd != 0 ? openPnlPercent(open) : null;

    List<double>? values;
    List<DateTime>? times;
    final ranges = ref.watch(openPnlRangesProvider);
    final range = ref.watch(openPnlShownRangeProvider);
    if (!loading) {
      final window = ref.watch(openPnlWindowProvider(range));
      if (window != null && window.values.isNotEmpty) {
        final leftOut = ref.watch(openPnlHistoryProvider
                .select((read) => read.valueOrNull?.leftOut)) ??
            const <String>{};
        values = [...window.values];
        // The line ends on the open P&L of what it charts, now.
        values[values.length - 1] =
            portfolioOpenPnl(ref, venues, leaveOut: leftOut)?.usd ??
                values.last;
        times = window.times;
      }
    }
    final quiet = TextStyle(
      color: c.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w500,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final plot = dollarsDeskPlotHeight(MediaQuery.sizeOf(context).height);
    // The laptop's scale: dollar levels (none over hidden figures) and the
    // dates under the plot.
    final scaled = kuteWindowIsExpanded(context);
    final datesRoom = scaled ? kKuteTrendTimeAxisHeight : 0.0;
    // The range row where a period applies: two ranges or more.
    final rows = ranges.length > 1;
    // What the range row takes under the plot (kute_trend_chart.dart).
    final rowRoom = kKuteTrendRangeGap.h + 28.h;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: RollingNumberText(
            key: const ValueKey('dollars-pnl-figure'),
            text: figure,
            dimColor: c.textTertiary,
            style: TextStyle(
              color: color,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.6,
              height: 1.0,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          percent == null ? ' ' : kuteSignedPercent(percent),
          key: const ValueKey('dollars-pnl-percent'),
          maxLines: 1,
          style: percent == null
              ? quiet
              : quiet.copyWith(color: color, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12.h),
        if (values != null)
          KuteTrendChart(
            key: const ValueKey('dollars-pnl-chart'),
            values: values,
            times: times,
            // The figure's own colour, as on the phone's card.
            lineColor:
                !visible ? c.textPrimary : pnlResultColor(c, values.last),
            axes: scaled
                ? KuteTrendAxes(
                    valueLabel: visible ? formatDollarsLevel : null,
                    minStep: 0.01)
                : null,
            zeroSplit: true,
            // Over the past day the scale is the day's own (the Portfolio
            // hero's rule, portfolio_hero.dart), so its hours read.
            baseline: range == BalanceRange.day ? null : 0,
            live: false,
            height: plot,
            rangeLabels: rows ? [for (final r in ranges) r.label] : null,
            selectedRange: rows ? ranges.indexOf(range) : 0,
            onRangeSelected: (i) =>
                ref.read(openPnlRangeProvider.notifier).state = ranges[i],
            rangeMaxWidth: KuteLayout.paneWidth,
          )
        else
          KuteSkeleton(
            key: const ValueKey('dollars-pnl-loading'),
            // The dates' room with the plot's, so the card keeps its
            // height when the line lands.
            child: SkeletonBar(double.infinity, plot + datesRoom, radius: 12),
          ),
        // No range row: its room, so the card keeps its height.
        if (values == null || !rows) SizedBox(height: rowRoom),
      ],
    );
  }
}

/// The two venues' short lists (see the file header): side by side where
/// each column keeps [kuteBrowseColumnMin], else one over the other; a
/// venue gated away has none, and the other takes the row. Built only
/// while the Overview is on screen.
class DollarsDeskMarkets extends ConsumerWidget {
  const DollarsDeskMarkets({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Behind another pill, or the page parked: nothing read, nothing
    // drawn.
    if (!TickerMode.of(context)) return const SizedBox.shrink();
    final venues = ref.watch(portfolioVenuesProvider);
    final policy = ref.watch(runtimeCapabilitiesProvider);
    final investing = venues.trading && policy.allows('hyperliquid.browse');
    final predictions =
        venues.predictions && policy.allows('polymarket.browse');
    if (!investing && !predictions) return const SizedBox.shrink();
    if (!investing) return const _TrendingPredictions();
    if (!predictions) return const _MovingNow();
    final gap = 16.w;
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= kuteBrowseColumnMin * 2 + gap
          ? Row(
              key: const ValueKey('dollars-desk-markets-row'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(child: _MovingNow()),
                SizedBox(width: gap),
                const Expanded(child: _TrendingPredictions()),
              ],
            )
          : const Column(
              key: ValueKey('dollars-desk-markets-column'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [_MovingNow(), _TrendingPredictions()],
            ),
    );
  }
}

/// A list's rows while they are on their way: the app's skeleton rows on
/// the list's card.
class _MarketRowsSkeleton extends StatelessWidget {
  const _MarketRowsSkeleton({super.key});

  @override
  Widget build(BuildContext context) => _DeskCard(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: SkeletonRowList(
              count: dollarsDeskMarketRows(context), padding: EdgeInsets.zero),
        ),
      );
}

/// "Moving now": the Investing browser's Trending strip (see the file
/// header), its markets in its order as the browser's own rows.
class _MovingNow extends ConsumerStatefulWidget {
  const _MovingNow();

  @override
  ConsumerState<_MovingNow> createState() => _MovingNowState();
}

class _MovingNowState extends ConsumerState<_MovingNow> {
  /// The pick's memo: once per universe, per perp list landing, per logo
  /// settled and per row count, never per rebuild.
  List<HlMarket>? _universe;
  bool _perpsLanded = false;
  int _logos = -1;
  int _rows = 0;
  List<HlMarket> _markets = const [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    HlIconAvailability.revision.addListener(_onLogosSettled);
  }

  @override
  void dispose() {
    HlIconAvailability.revision.removeListener(_onLogosSettled);
    super.dispose();
  }

  /// Logos were settled: the strip chooses again.
  void _onLogosSettled() {
    if (mounted) setState(() {});
  }

  void _choose(List<HlMarket> universe, bool perpsLanded, int rows) {
    final logos = HlIconAvailability.revision.value;
    if (identical(universe, _universe) &&
        perpsLanded == _perpsLanded &&
        logos == _logos &&
        rows == _rows) {
      return;
    }
    _universe = universe;
    _perpsLanded = perpsLanded;
    _logos = logos;
    _rows = rows;
    final trending = hlBrowseListForTab(HlBrowseTab.trending, universe);
    final pick = hlStripWithLogos((keep) => hlTrendingStripLending(
        universe, trending,
        perpsLanded: perpsLanded,
        lastSeen: HlMarketsDiskCache.instance.perps,
        keep: keep));
    if (pick.pending.isNotEmpty) {
      unawaited(HlIconAvailability.ensure(pick.pending));
    }
    _loading = pick.loading;
    // The browser's default view, top down: the strip's markets, then the
    // list under them (never one of the strip's again). No strip (too few
    // hyped names, or a list it would empty): Trending's own first rows,
    // which is what the browser lists then.
    final strip = pick.shown;
    final rest = hlListUnderStrip(trending, strip);
    _markets = (rest == null ? trending : [...strip, ...rest])
        .take(rows)
        .toList(growable: false);
  }

  void _seeAll() {
    HapticFeedback.selectionClick();
    // Named with its subcategory, so the way in keeps it (Investing
    // otherwise opens on its Watchlist: enterInvestingOnDefault).
    ref.read(hlBrowseSelectionProvider.notifier).update(
        (s) => s.copyWith(tab: HlBrowseTab.trending, sub: HlBrowseSub.all));
    pickInvestmentsPill(ref, InvestmentsTab.investing);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final read = ref.watch(hyperliquidBrowseUniverseProvider);
    final universe = read.valueOrNull ?? const <HlMarket>[];
    // The strip waits for the full perp list (hlTrendingStripLending).
    final perpsLanded = ref.watch(hyperliquidPerpMarketsProvider
        .select((perps) => perps.valueOrNull != null));
    _choose(universe, perpsLanded, dollarsDeskMarketRows(context));
    final loading = _loading || (universe.isEmpty && read.isLoading);
    if (_markets.isEmpty && !loading) return const SizedBox.shrink();
    return Column(
      key: const ValueKey('dollars-desk-moving'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DollarsOverviewHeading(
          l10n.searchHomeMovingNow,
          trailing: HlBoardSeeAll(
            key: const ValueKey('dollars-desk-moving-see-all'),
            label: l10n.seeAll,
            onTap: _seeAll,
          ),
        ),
        if (loading)
          const _MarketRowsSkeleton(
              key: ValueKey('dollars-desk-moving-loading'))
        else
          _DeskCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final m in _markets)
                  HlMarketCard(
                    key: ValueKey('dollars-desk-moving-${m.kind.name}:'
                        '${m.wireCoin}'),
                    market: m,
                    inGroup: true,
                    onTap: () => HlMarketDetailSheet.show(context,
                        market: m, source: kDollarsDeskSource),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The Predictions browser's Trending, in its order (see the file
/// header): the strip's markets, then the list's, never an ended market
/// or a timed crypto round. Pure for the tests.
List<PolymarketEvent> dollarsDeskTrendingPredictions(
    List<PolymarketEvent> feed,
    {int max = kDollarsDeskMarketRows}) {
  final open = [
    for (final e in feed)
      if (!e.ended && polyCryptoRoundOf(e.slug, endDate: e.endDate) == null) e,
  ];
  final split = polyTrendingSplit(polyTopMarkets(open), collapseByGameId(open));
  return [...split.top, ...split.listed].take(max).toList(growable: false);
}

/// "Trending predictions": [dollarsDeskTrendingPredictions] as the search
/// home's prediction rows on one card.
class _TrendingPredictions extends ConsumerWidget {
  const _TrendingPredictions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final feed = ref.watch(
        polyBrowseFeedProvider(const PolyFeedQuery(pill: PolyPill.trending)));
    final events = dollarsDeskTrendingPredictions(feed.events,
        max: dollarsDeskMarketRows(context));
    final loading = events.isEmpty && feed.loading;
    if (events.isEmpty && !loading) return const SizedBox.shrink();
    return Column(
      key: const ValueKey('dollars-desk-trending'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DollarsOverviewHeading(
          l10n.searchHomeTrendingPredictions,
          trailing: HlBoardSeeAll(
            key: const ValueKey('dollars-desk-trending-see-all'),
            label: l10n.seeAll,
            onTap: () {
              HapticFeedback.selectionClick();
              pickInvestmentsPill(ref, InvestmentsTab.predictions);
            },
          ),
        ),
        if (loading)
          const _MarketRowsSkeleton(
              key: ValueKey('dollars-desk-trending-loading'))
        else
          _DeskCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final e in events)
                  SearchPredictionRow(
                    key: ValueKey('dollars-desk-trending-${e.id}'),
                    event: e,
                    // Two lines where the column is narrow: a question is
                    // never cut to its first words.
                    titleLines: 2,
                    // The Investing rows' own inset, so the two cards read
                    // as one family.
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    onTap: () => MarketDetailSheet.show(
                      context,
                      event: e,
                      onDeposit: () {
                        if (context.mounted) {
                          unawaited(openPredictionsDeposit(context, ref));
                        }
                      },
                      source: kDollarsDeskSource,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// LATEST, under the positions in the Overview's column on a laptop (see
/// the file header): the newest [kDollarsDeskLatestRows] entries of the
/// Investments activity as the Portfolio's Activity rows, on one card,
/// with "See all ›". No activity yet: nothing.
class DollarsDeskLatest extends ConsumerWidget {
  const DollarsDeskLatest({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l10n = context.l10n;
    final activity = watchAllActivity(ref, scope: ActivityScope.investments);
    final shown = activity.curated.entries
        .take(kDollarsDeskLatestRows)
        .toList(growable: false);
    if (shown.isEmpty) return const SizedBox.shrink();
    // Each row the widget its own surface draws, "Paid from ..." where a
    // funding chain folded in: allActivityDaySections' own.
    Widget rowOf(AllActivityEntry e) {
      final Widget row = e.fill != null
          ? HyperliquidFillActivityRow(
              fill: e.fill!, compareWithSpendingWallet: true)
          : buildUnifiedTransactionItem(e.tx!, context, ref);
      final note = activityPaidFromNote(l10n, activity.curated.paidFromOf(e));
      return note == null ? row : ActivityRowNote(note: note, child: row);
    }

    return Column(
      key: const ValueKey('dollars-desk-latest'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DollarsOverviewHeading(
          l10n.activityLatest,
          trailing: HlBoardSeeAll(
            key: const ValueKey('dollars-desk-latest-see-all'),
            label: l10n.seeAll,
            onTap: () {
              HapticFeedback.selectionClick();
              unawaited(showActivityHistory(context,
                  source: kDollarsDeskSource,
                  scope: ActivityScope.investments));
            },
          ),
        ),
        // The day card (ActivityDaySection): the rows and its hairlines.
        // Their amounts are dots as soon as the balances are.
        _DeskCard(
          child: ActivityRowMask(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, e) in shown.indexed) ...[
                  if (i > 0)
                    Divider(
                      color: c.borderSubtle,
                      height: 1,
                      thickness: 0.5,
                      indent: 16.w + 40.sp + 12.w,
                    ),
                  rowOf(e),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
