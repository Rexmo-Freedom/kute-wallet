// lib/screens/portfolio/waiting_order_sheet.dart
//
// Dollars money: every figure here reads in dollars, whatever the Settings
// currency; Predictions prices in cents as the app writes them.
//
// THE ORDER SCREEN (founder, 1 December 2026, of the waiting-order cards
// and a description of this screen: "we should do it right?"). A tap on a
// waiting-order card (components/waiting_order_cards.dart) opens it. Same
// family and construction as the Investing position screen
// (hl_position_detail_sheet.dart), opened the same way on every layout (the
// detail sheet's rise on a phone, across the window in two panes on
// EXPANDED):
//
//   * the header: close, the picture and the market's name;
//   * the hero: the order's amount (38, as the position's worth), under it
//     "Waiting" or "40% filled" (the card's word), then the card's one line
//     ("Long · buy at $128.00", "Buy Yes · at 42¢ or less");
//   * the market's chart: Investing, the position screen's own chart
//     (HlCandleChart, positionView), which draws every working order as its
//     dashed line and lets that line be dragged; Predictions, whose position
//     screen has no line chart (its hero is the dial), the cards' week line
//     of the token at a chart's height with a dashed level at the order's
//     price (position_levels.dart);
//   * action cards (kute_action_cards.dart): "View market" (Investing: the
//     market sheet; Predictions: the event's sheet, once the market's event
//     is known); "Change price" ONLY on Investing limit and trigger orders
//     of the spending wallet while the policy offers Advanced
//     (trading.advanced): it opens the chart's editor, where the order's own
//     line is dragged and the chart's existing move path runs (its confirm
//     sheet with the old and new price, the fresh approval, the venue's
//     atomic modify; market_detail_sheet.dart _moveOrder). Predictions has
//     no path to move a resting order, so it has no Change price (nothing
//     is cancelled and placed again in its place), nor does a TWAP;
//   * tiles: "Your price" and "Now" with how far apart they are; "Filled so
//     far" when part has filled. A TWAP: what it is (its size and time) and
//     how much of its time has passed;
//   * the floating bar's primary button: "Cancel order" in the destructive
//     style Close position uses, calling the SAME routine the orders sheet's
//     row calls, with the same (absent: one tap per order needs no ask)
//     confirmation, receipt, events and error words: hlCancelOneOrder,
//     hlStopTwap, polyCancelOneOrder (open_orders_sheet.dart of each venue).
//
// When the order leaves the venue's list while the screen is open (filled,
// cancelled here or elsewhere) the screen says so once, in the bar's
// disabled label and under the amount ("Order filled", "Order cancelled",
// "No longer waiting" when the venue does not say which), and the bar takes
// no tap. It never navigates away on its own.
//
// Balances hidden: the amount and what has filled are masked as the
// position screen masks; prices stay. Analytics: `order_screen_opened`
// {venue, kind}, `order_screen_action` {venue, action: cancel |
// change_price | view_market}; the venue routines' own cancel events keep
// firing from the routines.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart'
    show HlRunningTwap, hyperliquidTradingProvider;
import 'package:kute/providers/hyperliquid_user_events_provider.dart';
import 'package:kute/providers/polymarket_card_spark_provider.dart'
    show polyCardSparkProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_open_orders_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/unified_search_provider.dart'
    show SearchCategory;
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart';
import 'package:kute/screens/hyperliquid/components/hl_format.dart';
import 'package:kute/screens/hyperliquid/components/open_orders_sheet.dart'
    show hlCancelOneOrder, hlStopTwap;
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart'
    show HlCandleChart, HlChartEditBody, HlMarketDetailSheet;
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/market_card.dart'
    show PolyCardThumbnail, polyThumbShown;
import 'package:kute/screens/polymarket/components/open_orders_sheet.dart'
    show polyCancelOneOrder;
import 'package:kute/screens/polymarket/components/market_chart.dart'
    show formatPolyBoughtCents;
import 'package:kute/screens/polymarket/market_detail_sheet.dart'
    show MarketDetailSheet;
import 'package:kute/screens/portfolio/components/position_levels.dart';
import 'package:kute/screens/portfolio/components/waiting_order_cards.dart';
import 'package:kute/screens/portfolio/poly_position_events.dart'
    show polyPositionEventProvider;
import 'package:kute/screens/shared/fitted_title.dart';
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_detail_panes.dart';
import 'package:kute/screens/shared/kute_motion.dart' show KuteStillWhenCovered;
import 'package:kute/screens/shared/kute_page_route.dart';
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/shared/position_rows_card.dart';
import 'package:kute/services/polymarket/poly_card_spark_store.dart'
    show polyCardSparkValues;
import 'package:kute/screens/shared/capability_unavailable_sheet.dart'
    show kTradingAdvancedCapability;
import 'package:kute/services/runtime_capabilities_service.dart'
    show runtimeCapabilitiesProvider;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// How a waiting order ended while its screen was open.
enum WaitingOrderEnd { filled, cancelled, ended }

/// The words for [end] (the existing ones where there are).
String waitingOrderEndText(AppLocalizations l10n, WaitingOrderEnd end) =>
    switch (end) {
      WaitingOrderEnd.filled => l10n.confirmationOrderFilled,
      WaitingOrderEnd.cancelled => l10n.investingCancelled,
      WaitingOrderEnd.ended => l10n.orderScreenEnded,
    };

/// How an Investing order that left the list ended, from the venue's own
/// order update ([status], null when none was seen): filled, cancelled
/// (by the person or the venue), or not said. Pure for the tests.
WaitingOrderEnd hlWaitingOrderEnd(String? status) {
  if (status == null) return WaitingOrderEnd.ended;
  if (status == 'filled') return WaitingOrderEnd.filled;
  final s = status.toLowerCase();
  if (s.contains('cancel') || s.contains('rejected')) {
    return WaitingOrderEnd.cancelled;
  }
  return WaitingOrderEnd.ended;
}

/// The order screen (see the file header).
class WaitingOrderSheet extends ConsumerStatefulWidget {
  const WaitingOrderSheet({super.key, required this.order});

  final WaitingOrder order;

  static const routeName = 'waiting-order-sheet';

  /// Opens [order]'s screen, one per order (a second tap while it is open
  /// does nothing), as the position screen opens.
  static void show(BuildContext context, {required WaitingOrder order}) {
    final key = '$routeName:${order.id}';
    if (OpenOnce.isOpen(key)) return;
    TrackingService.screenView('waiting_order_detail');
    TrackingService.track('order_screen_opened',
        params: {'venue': order.venue, 'kind': order.kind.name});
    FocusManager.instance.primaryFocus?.unfocus();
    final navigator = Navigator.of(context, rootNavigator: true);
    unawaited(OpenOnce.run(
        key,
        () => navigator.push(
              KuteSheetPageRoute(
                settings: const RouteSettings(name: routeName),
                barrierColor: Colors.black.withValues(alpha: 0.4),
                wide: KuteWideMode.full,
                builder: (_) => KuteStillWhenCovered(
                  child: WaitingOrderSheet(order: order),
                ),
              ),
            )));
  }

  @override
  ConsumerState<WaitingOrderSheet> createState() => _WaitingOrderSheetState();
}

class _WaitingOrderSheetState extends ConsumerState<WaitingOrderSheet> {
  HlLivePricesNotifier? _livePrices;
  final GlobalKey _chartKey = GlobalKey();
  bool _editing = false;
  bool _seen = false;
  bool _cancelling = false;
  bool _cancelledHere = false;

  /// The order as last listed (drawn after it leaves the list).
  late WaitingOrder _last = widget.order;

  String? get _hlCoin => switch (widget.order) {
        HlWaitingOrder(:final order) => order.coin,
        HlWaitingTwap(:final twap) => twap.coin,
        PolyWaitingOrder() => null,
      };

  @override
  void initState() {
    super.initState();
    final coin = _hlCoin;
    if (coin != null) {
      _livePrices = ref.read(hyperliquidLivePricesProvider.notifier);
      _livePrices!.acquire();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _livePrices?.watchCoins([coin]);
      });
    }
  }

  @override
  void dispose() {
    _livePrices?.release();
    _livePrices = null;
    super.dispose();
  }

  void _track(String action) => TrackingService.track('order_screen_action',
      params: {'venue': widget.order.venue, 'action': action});

  /// The order as the venue lists it now; null once it has left.
  WaitingOrder? _current() {
    switch (widget.order) {
      case HlWaitingOrder(:final order):
        final orders =
            ref.watch(hyperliquidTradingProvider).valueOrNull?.openOrders ??
                const <HlOpenOrder>[];
        final now = orders.where((o) => o.oid == order.oid).firstOrNull;
        return now == null ? null : HlWaitingOrder(now);
      case HlWaitingTwap(:final twap):
        final twaps =
            ref.watch(hyperliquidTradingProvider).valueOrNull?.runningTwaps ??
                const <HlRunningTwap>[];
        final now = twaps
            .where((t) => t.twapId == twap.twapId && !t.expired)
            .firstOrNull;
        return now == null ? null : HlWaitingTwap(now);
      case PolyWaitingOrder(:final order):
        // The polled list while the screen is open (it shows fills as
        // they come).
        final read = ref.watch(polymarketOpenOrdersProvider);
        final orders = read.valueOrNull;
        if (orders == null) return _last;
        final now = orders.where((o) => o.id == order.id).firstOrNull;
        return now == null ? null : PolyWaitingOrder(now);
    }
  }

  /// The venue's own word on an Investing order, watched from the first
  /// frame so an end is never missed (null for other kinds or none yet).
  String? _hlStatus() {
    if (widget.order case HlWaitingOrder(:final order)) {
      final updates = ref.watch(hyperliquidUserEventsProvider
          .select((s) => s.recentOrderUpdates));
      return updates.where((u) => u.oid == order.oid).lastOrNull?.status;
    }
    return null;
  }

  WaitingOrderEnd _end(String? hlStatus) {
    if (_cancelledHere) return WaitingOrderEnd.cancelled;
    if (widget.order is HlWaitingOrder) return hlWaitingOrderEnd(hlStatus);
    return WaitingOrderEnd.ended;
  }

  Future<void> _cancel() async {
    if (_cancelling) return;
    _track('cancel');
    setState(() => _cancelling = true);
    try {
      final Future<bool> run = switch (_last) {
        HlWaitingOrder(:final order) => hlCancelOneOrder(context, ref, order),
        HlWaitingTwap(:final twap) => hlStopTwap(context, ref, twap),
        PolyWaitingOrder(:final order) =>
          polyCancelOneOrder(context, ref, order),
      };
      final ok = await run;
      if (ok && mounted) setState(() => _cancelledHere = true);
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final current = _current();
    final hlStatus = _hlStatus();
    if (current != null) {
      _seen = true;
      _last = current;
    }
    final gone = _cancelledHere || (_seen && current == null);
    final end = gone ? _end(hlStatus) : null;
    final o = _last;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final wide = kuteIsExpanded(context);
    final view = switch (o) {
      HlWaitingOrder() || HlWaitingTwap() => _hlView(context, o),
      PolyWaitingOrder() => _polyView(context, o),
    };
    final editing = _editing && view.market != null;
    final status = end != null
        ? waitingOrderEndText(l10n, end)
        : switch (o) {
            PolyWaitingOrder() => waitingStatusText(l10n, o.filled),
            HlWaitingOrder() => waitingStatusText(l10n, o.filled),
            HlWaitingTwap() => l10n.waitingTwapElapsed(
                (o.elapsed(DateTime.now()) * 100).toStringAsFixed(0)),
          };
    final hero = <Widget>[
      SizedBox(height: 10.h),
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(
          visible ? view.amount : '••••••',
          key: const ValueKey('order-screen-amount'),
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 38.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
            height: 1.1,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
      SizedBox(height: 2.h),
      Text(
        status,
        key: const ValueKey('order-screen-status'),
        style: TextStyle(
          color: c.textSecondary,
          fontSize: 17.sp,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          height: 1.25,
        ),
      ),
      SizedBox(height: 6.h),
      Text(
        visible ? view.line : view.hiddenLine,
        key: const ValueKey('order-screen-line'),
        style: TextStyle(
          color: c.textSecondary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          height: 1.3,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      SizedBox(height: 20.h),
      view.chart(wide
          ? kuteDeskChartHeight(MediaQuery.sizeOf(context).height, around: 262)
          : 300),
    ];
    final actions = <KuteActionCard>[
      if (view.viewMarket case final open?)
        KuteActionCard.option(
          key: const ValueKey('order-screen-view-market'),
          icon: Icons.storefront_rounded,
          title: l10n.salViewMarket,
          subtitle: l10n.optionViewMarketSub,
          onTap: () {
            _track('view_market');
            open();
          },
        ),
      if (!gone && view.canChangePrice)
        KuteActionCard.option(
          key: const ValueKey('order-screen-change-price'),
          icon: Icons.swap_vert_rounded,
          title: l10n.orderScreenChangePrice,
          subtitle: l10n.orderScreenChangePriceSub,
          onTap: () {
            _track('change_price');
            HlCandleChart.openAdvanced(_chartKey, source: 'order');
          },
        ),
    ];
    final details = <Widget>[
      if (actions.isNotEmpty) ...[
        KuteActionCardGrid(
            key: const ValueKey('order-screen-actions'), cards: actions),
        SizedBox(height: 12.h),
      ],
      ...view.tiles(visible),
    ];
    return Scaffold(
      backgroundColor: context.isDark ? c.gradientBottom : c.background,
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: PlatformSafeArea(
          child: Column(
            children: [
              if (!editing)
                Padding(
                  padding: wide
                      ? EdgeInsets.fromLTRB(
                          kuteDeskGutter, 8.h, kuteDeskGutter, 4.h)
                      : EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
                  child: Row(
                    children: [
                      const KuteCloseButton(),
                      SizedBox(width: 8.w),
                      if (view.picture case final picture?) ...[
                        picture,
                        SizedBox(width: 8.w),
                      ],
                      Expanded(
                        child: FittedTitle(
                          view.name,
                          key: const ValueKey('order-screen-title'),
                          maxLines: 2,
                          style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: editing
                    ? HlChartEditBody(chart: view.chart(0, fill: true))
                    : SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: (wide
                                ? const EdgeInsets.symmetric(
                                    horizontal: kuteDeskGutter)
                                : EdgeInsets.symmetric(horizontal: 20.w))
                            .copyWith(
                                top: 0,
                                bottom: kuteBarScrollClearance.h +
                                    MediaQuery.paddingOf(context).bottom),
                        child: wide
                            ? KuteDetailPanes(
                                hero: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: hero),
                                details: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10.h),
                                      ...details
                                    ]),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ...hero,
                                  SizedBox(height: 16.h),
                                  ...details,
                                ],
                              ),
                      ),
              ),
              // THE BAR IS THE BUTTON: Cancel order in Close position's
              // red, the venue row's own routine; once the order has left
              // the list, its end in words and no tap.
              KuteBarContextScope(
                active: !editing,
                barContext: KuteBarContext.primary(
                  label: l10n.orderScreenCancel,
                  onPrimary: _cancel,
                  enabled: !gone,
                  busy: _cancelling,
                  disabledLabel: end == null
                      ? l10n.orderScreenCancel
                      : waitingOrderEndText(l10n, end),
                  style: KuteBarPrimaryStyle.destructive,
                  category: o is PolyWaitingOrder
                      ? SearchCategory.predictions
                      : SearchCategory.perpetuals,
                  searchHint: l10n.searchInvestmentsHint,
                  source: 'order_screen',
                ),
                child: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// An Investing order's or TWAP's screen parts.
  _OrderView _hlView(BuildContext context, WaitingOrder o) {
    final l10n = context.l10n;
    final c = context.colors;
    final coinWire = switch (o) {
      HlWaitingOrder(:final order) => order.coin,
      HlWaitingTwap(:final twap) => twap.coin,
      PolyWaitingOrder() => '',
    };
    final m = o is HlWaitingTwap
        ? ref.watch(hyperliquidAccountMarketProvider(coinWire))
        : ref.watch(hyperliquidWireMarketProvider(coinWire));
    final coin = hlDisplayCoin(m, coinWire);
    final cap = m?.pxDecimalCap;
    final mid = ref.watch(hyperliquidLiveMidProvider(coinWire)) ??
        (m != null && m.midPx > 0 ? m.midPx : null);
    final hot = ref.watch(runtimeCapabilitiesProvider);
    final decision = hot.decision(kTradingAdvancedCapability);
    Widget chart(double height, {bool fill = false}) => m == null
        ? SkeletonLineChart(height: height, padding: EdgeInsets.zero)
        : HlCandleChart(
            key: _chartKey,
            market: m,
            height: fill ? 380 : height,
            fillHeight: fill,
            showSummary: false,
            positionView: true,
            onAdvancedChanged: (on) => setState(() => _editing = on),
          );
    // Web: no logo to draw, no box and no gap.
    final picture = hlLogoShown(coin, m?.wireCoin ?? coinWire, m?.iconUrl,
            m?.category)
        ? HlCoinIcon(
            coin: coin,
            wireCoin: m?.wireCoin ?? coinWire,
            category: m?.category,
            iconUrl: m?.iconUrl,
            size: 32)
        : null;
    final name = hlFriendlyName(coin) ?? m?.unitAssetName ?? coin;
    final open = m == null
        ? null
        : () => HlMarketDetailSheet.show(context,
            market: m, source: 'order_screen');
    switch (o) {
      case HlWaitingOrder(:final order):
        final price = o.price;
        final filled = (order.origSz - order.sz).clamp(0.0, order.origSz);
        // The card's own figure: what is still waiting, over the leverage
        // it opens under (waiting_order_cards.dart).
        final leverage = hlWaitingLeverage(ref, order.coin);
        final line = hlWaitingLine(l10n, order, price,
            decimalCap: cap, leverage: leverage);
        return _OrderView(
          name: name,
          picture: picture,
          amount: formatDollars(hlWaitingOrderUsd(o.usd, leverage)),
          // No size in it: the same line with balances hidden.
          line: line,
          hiddenLine: line,
          chart: chart,
          market: m,
          viewMarket: open,
          canChangePrice: m != null &&
              !order.isTrailingStop &&
              decision.allowed &&
              !decision.comingSoon,
          tiles: (visible) => _priceTiles(
            c,
            l10n,
            yourPrice: formatHlPrice(price, decimalCap: cap),
            now: mid == null ? null : formatHlPrice(mid, decimalCap: cap),
            distance: mid == null || !(price > 0)
                ? null
                : _distance(l10n, mid, price,
                    waitingDistancePercent(mid, price)),
            filledValue: filled > 0
                ? (visible
                    ? formatDollars(hlWaitingOrderUsd(filled * price, leverage))
                    : '••••••')
                : null,
            // Balances hidden: the share filled only, no size.
            filledCaption: filled > 0
                ? visible
                    ? '${formatHlSize(filled)} / ${formatHlSize(order.origSz)} $coin'
                    : waitingStatusText(l10n, o.filled)
                : null,
          ),
        );
      case HlWaitingTwap(:final twap):
        final now = DateTime.now();
        final elapsed = o.elapsed(now);
        final leverage = hlWaitingLeverage(ref, twap.coin);
        return _OrderView(
          name: name,
          picture: picture,
          amount: mid == null
              ? '—'
              : formatDollars(
                  hlWaitingOrderUsd(o.remainingUsd(mid, now), leverage)),
          line: hlWaitingTwapLine(l10n, twap, leverage: leverage),
          // Balances hidden: the side alone, no size.
          hiddenLine:
              hlWaitingTwapLine(l10n, twap, leverage: leverage, hidden: true),
          chart: chart,
          market: m,
          viewMarket: open,
          canChangePrice: false,
          tiles: (visible) => [
            PositionStatTiles(
              left: PositionStatTile(
                key: const ValueKey('order-screen-now'),
                label: l10n.orderScreenNow,
                value: Text(
                    mid == null ? '—' : formatHlPrice(mid, decimalCap: cap),
                    maxLines: 1,
                    style: positionTileValueStyle(c)),
              ),
              right: PositionStatTile(
                key: const ValueKey('order-screen-elapsed'),
                label: l10n.orderWaiting,
                value: Text(
                    l10n.waitingTwapElapsed(
                        (elapsed * 100).toStringAsFixed(0)),
                    maxLines: 1,
                    style: positionTileValueStyle(c)),
              ),
            ),
          ],
        );
      case PolyWaitingOrder():
        throw StateError('not an Investing order');
    }
  }

  /// A Predictions order's screen parts.
  _OrderView _polyView(BuildContext context, PolyWaitingOrder w) {
    final l10n = context.l10n;
    final c = context.colors;
    final o = w.order;
    final info = polyWaitingInfo(ref, o);
    final live = ref.watch(livePriceProvider
        .select((s) => o.assetId.isNotEmpty ? s.prices[o.assetId] : null));
    final price = w.price;
    final cents = formatPolyBoughtCents(price);
    final event = info.eventSlug == null
        ? null
        : ref.watch(polyPositionEventProvider(info.eventSlug!));
    Widget chart(double height, {bool fill = false}) => LiveTokenScope(
          tokens: [if (o.assetId.isNotEmpty) o.assetId],
          keepAlive: true,
          child: o.assetId.isEmpty
              ? const SizedBox.shrink()
              : _PolyOrderLine(
                  token: o.assetId, live: live, price: price, height: height),
        );
    return _OrderView(
      name: info.title.isEmpty ? l10n.betOrder : info.title,
      picture: polyThumbShown(info.imageUrl)
          ? ClipOval(
              child: PolyCardThumbnail(
                  title: info.title,
                  category: '',
                  imageUrl: info.imageUrl,
                  size: 32,
                  radius: 16))
          : null,
      amount: formatDollars(w.usd),
      line: w.isBuy
          ? l10n.waitingPolyBuyLine(o.outcome, cents)
          : l10n.waitingPolySellLine(o.outcome, cents),
      hiddenLine: w.isBuy
          ? l10n.waitingPolyBuyLine(o.outcome, cents)
          : l10n.waitingPolySellLine(o.outcome, cents),
      chart: chart,
      market: null,
      viewMarket: event == null
          ? null
          : () {
              final navigator = Navigator.of(context, rootNavigator: true);
              MarketDetailSheet.show(navigator.context,
                  event: event, source: 'order_screen');
            },
      canChangePrice: false,
      tiles: (visible) => _priceTiles(
        c,
        l10n,
        yourPrice: cents,
        now: live == null ? null : formatPolyBoughtCents(live),
        distance: live == null
            ? null
            : _distance(l10n, live, price,
                formatPolyBoughtCents((live - price).abs())),
        filledValue: w.matched > 0
            ? (visible ? formatDollars(w.matched * price) : '••••••')
            : null,
        filledCaption: w.matched > 0
            ? waitingStatusText(l10n, w.filled)
            : null,
      ),
    );
  }

  /// "2.6% above" / "5¢ below" under the Now tile; null at the price.
  String? _distance(
      AppLocalizations l10n, double now, double price, String amount) {
    if ((now - price).abs() <= price * 1e-6) return null;
    return now > price
        ? l10n.orderScreenAbove(amount)
        : l10n.orderScreenBelow(amount);
  }

  /// "Your price" and "Now" side by side, the distance under Now; "Filled
  /// so far" under them when part has filled.
  List<Widget> _priceTiles(
    AppColorsExtension c,
    AppLocalizations l10n, {
    required String yourPrice,
    required String? now,
    required String? distance,
    required String? filledValue,
    required String? filledCaption,
  }) =>
      [
        PositionStatTiles(
          left: PositionStatTile(
            key: const ValueKey('order-screen-your-price'),
            label: l10n.orderScreenYourPrice,
            value: Text(yourPrice,
                maxLines: 1, style: positionTileValueStyle(c)),
          ),
          right: PositionStatTile(
            key: const ValueKey('order-screen-now'),
            label: l10n.orderScreenNow,
            value: Text(now ?? '—',
                maxLines: 1, style: positionTileValueStyle(c)),
            caption: distance == null
                ? null
                : Text(distance,
                    key: const ValueKey('order-screen-distance'),
                    maxLines: 1,
                    style: positionTileCaptionStyle(c)),
          ),
        ),
        if (filledValue != null) ...[
          SizedBox(height: 10.h),
          PositionStatTile(
            key: const ValueKey('order-screen-filled'),
            label: l10n.orderScreenFilledSoFar,
            value: Text(filledValue,
                maxLines: 1, style: positionTileValueStyle(c)),
            caption: filledCaption == null
                ? null
                : Text(filledCaption,
                    maxLines: 1, style: positionTileCaptionStyle(c)),
          ),
        ],
      ];
}

/// What the screen draws for one venue's order.
class _OrderView {
  const _OrderView({
    required this.name,
    required this.picture,
    required this.amount,
    required this.line,
    required this.hiddenLine,
    required this.chart,
    required this.market,
    required this.viewMarket,
    required this.canChangePrice,
    required this.tiles,
  });

  final String name;
  final Widget? picture;
  final String amount;
  final String line;
  final String hiddenLine;
  final Widget Function(double height, {bool fill}) chart;
  final HlMarket? market;
  final VoidCallback? viewMarket;
  final bool canChangePrice;
  final List<Widget> Function(bool visible) tiles;
}

/// A Predictions order's market line: the token's week line (the cards')
/// across the width, [height] logical pixels tall, a dashed level at the
/// order's [price] within the range rule; nothing without a series.
class _PolyOrderLine extends ConsumerWidget {
  const _PolyOrderLine(
      {required this.token,
      required this.live,
      required this.price,
      required this.height});

  final String token;
  final double? live;
  final double price;
  final double height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points =
        ref.watch(polyCardSparkProvider((tokenId: token, interval: '1w')));
    final values = polyCardSparkValues(points, live: live);
    if (values.length < 2) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, box) => PortfolioLevelsLine(
        key: const ValueKey('order-screen-line-chart'),
        closes: values,
        levels: [price],
        width: box.maxWidth,
        height: height / 1.h,
        color: context.colors.textPrimary,
      ),
    );
  }
}
