// lib/screens/portfolio/components/waiting_order_cards.dart
//
// Dollars money: every figure here reads in dollars, whatever the Settings
// currency; Predictions prices in cents as the app writes them.
//
// WAITING ORDERS AS CARDS (founder, 1 December 2026: "we have to design the
// open predictions and hyperliquid"; of the order screen: "we should do it
// right?"). An order resting at a venue, not filled yet, is drawn as a card
// of the lone card's family (position_rows.dart: the same surface, radius,
// press spring, header, line and bar), through the position row itself
// ([PortfolioPositionRow] under the lone or desk layout), so it reads, masks
// and taps as the position cards do:
//
//   * a Predictions limit order ([PolyWaitingOrder]): the market's picture,
//     its name as the position cards name a market ([polyPositionRowNames]),
//     "Buy Yes · at 42¢ or less" ("Sell Yes · at 60¢ or more"); at the end
//     the order's amount (its shares at its price) over "Waiting" (or "40%
//     filled"); under it the chance bar's own bar ([PortfolioChanceBar]) at
//     the market's price with its tick at the order's price, and one quiet
//     line, "Now 47¢ · fills at 42¢";
//   * an Investing limit or trigger order ([HlWaitingOrder]): the coin's
//     logo, its name, "Long · buy at $128.00" ("Short · sell at $x"; a
//     trigger: the side, the orders sheet's own kind word and its price,
//     "Long · Stop market · $128.00"), the amount over "Waiting"; the
//     market's own line with a dashed level at the order's price within the
//     range rule (position_levels.dart), and "Now $131.40 · 2.6% above your
//     price" (or below);
//   * a running Investing TWAP ([HlWaitingTwap]): the TWAP row's own facts
//     (its side, "TWAP · 0.5 over 30m"), its amount at the price now over
//     how much of its time has passed, the bar of that.
//
// NEVER LISTED AS WAITING: a position's protection (its stop, take profit
// or trailing stop: hlIsProtectiveOrder), which the position's own card
// says; an order only the WebSocket has seen (its kind is not known yet);
// a trailing stop (no fixed price to draw).
//
// Where ([WaitingOrdersSection]): on the Dollars Overview under the open
// positions, at most two, biggest first, then the existing way into the
// full orders list ("View orders": the Portfolio on P&L charts); on the
// Portfolio screen under each venue's positions, all of them; under one
// small "Waiting" heading in the place's own heading style; nothing, not
// even the heading, without one. On a wide window the desk card's shape.
// The orders sheets and the Portfolio's orders list stay as they were.
//
// A tap opens the order screen (waiting_order_sheet.dart), sending
// `open_order_card_tapped` {venue, kind, surface}. Balances hidden: the
// amount is masked as a position's value is; prices stay (market data).
// Each card asks for its market's line and live price only while it is
// built (on screen), as the lone card does.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart' show Order;

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/helpers/hyperliquid_activity.dart' show hlOrderSideLabel;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart'
    show HlRunningTwap, hyperliquidTradingProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_order_metadata_provider.dart'
    show polymarketMarketMetadataProvider;
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/screens/hyperliquid/components/hl_format.dart';
import 'package:kute/screens/hyperliquid/components/hl_protect_rules.dart'
    show hlIsProtectiveOrder;
import 'package:kute/screens/hyperliquid/components/open_orders_sheet.dart'
    show hlOrderKindLabel;
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/market_chart.dart'
    show formatPolyBoughtCents;
import 'package:kute/screens/portfolio/components/position_rows.dart';
import 'package:kute/screens/portfolio/poly_position_events.dart'
    show polyPositionEventProvider;
import 'package:kute/screens/portfolio/waiting_order_sheet.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// What a waiting order is, for the events (`kind`).
enum WaitingOrderKind { limit, trigger, twap }

/// One order waiting at a venue (see the file header).
sealed class WaitingOrder {
  const WaitingOrder();

  /// Stable across reads: the card's key.
  String get id;

  /// The events' `venue`: `polymarket` or `hyperliquid`.
  String get venue;
  WaitingOrderKind get kind;
}

/// A resting Predictions limit order.
class PolyWaitingOrder extends WaitingOrder {
  const PolyWaitingOrder(this.order);
  final Order order;

  @override
  String get id => 'pm-${order.id}';
  @override
  String get venue => 'polymarket';
  @override
  WaitingOrderKind get kind => WaitingOrderKind.limit;

  bool get isBuy => order.side.toUpperCase() == 'BUY';
  double get price => double.tryParse(order.price) ?? 0;
  double get original => double.tryParse(order.originalSize) ?? 0;
  double get matched => double.tryParse(order.sizeMatched) ?? 0;

  /// What the order is for: its shares at its price.
  double get usd => original * price;

  /// How much of it has filled, 0 to 1.
  double get filled => original > 0 ? (matched / original).clamp(0, 1) : 0;
}

/// A resting Investing limit or trigger order (not a protection).
class HlWaitingOrder extends WaitingOrder {
  const HlWaitingOrder(this.order);
  final HlOpenOrder order;

  @override
  String get id => 'hl-${order.oid}';
  @override
  String get venue => 'hyperliquid';
  @override
  WaitingOrderKind get kind =>
      order.isTrigger ? WaitingOrderKind.trigger : WaitingOrderKind.limit;

  /// The price the person set: a trigger's trigger, else the limit.
  double get price =>
      order.isTrigger && order.triggerPx != null ? order.triggerPx! : order.limitPx;

  /// What the order is for: its whole size at its price.
  double get usd => order.origSz * price;

  /// How much of it has filled, 0 to 1.
  double get filled => order.origSz > 0
      ? ((order.origSz - order.sz) / order.origSz).clamp(0, 1)
      : 0;
}

/// A running Investing TWAP.
class HlWaitingTwap extends WaitingOrder {
  const HlWaitingTwap(this.twap);
  final HlRunningTwap twap;

  @override
  String get id => 'twap-${twap.twapId}';
  @override
  String get venue => 'hyperliquid';
  @override
  WaitingOrderKind get kind => WaitingOrderKind.twap;

  /// How much of its time has passed at [now], 0 to 1.
  double elapsed(DateTime now) {
    if (twap.durationMinutes <= 0) return 0;
    return (now.difference(twap.startedAt).inSeconds /
            (twap.durationMinutes * 60))
        .clamp(0.0, 1.0);
  }
}

/// The Investing orders listed as waiting among [orders]: never a
/// position's protection, an order whose kind is not known yet, or a
/// trailing stop (see the file header). Pure for the tests.
List<HlOpenOrder> hlWaitingOrders(List<HlOpenOrder> orders) => [
      for (final o in orders)
        if (o.detailsKnown && !hlIsProtectiveOrder(o) && !o.isTrailingStop) o,
    ];

/// [orders] biggest first by [usdOf], at most [limit] (null: all). Pure
/// for the tests.
List<WaitingOrder> waitingOrdersRanked(
    List<WaitingOrder> orders, double Function(WaitingOrder) usdOf,
    {int? limit}) {
  final ranked = [...orders]
    ..sort((a, b) => usdOf(b).compareTo(usdOf(a)));
  return limit == null || ranked.length <= limit
      ? ranked
      : ranked.sublist(0, limit);
}

/// The account's waiting orders at the venues asked for, as last read:
/// Investing's from the trading state (resting orders and running TWAPs),
/// Predictions' from the account's own list (no poll of its own).
List<WaitingOrder> watchWaitingOrders(WidgetRef ref,
    {required bool investing, required bool predictions}) {
  final out = <WaitingOrder>[];
  if (investing) {
    final hl = ref.watch(hyperliquidTradingProvider).valueOrNull;
    for (final t in hl?.runningTwaps ?? const <HlRunningTwap>[]) {
      if (!t.expired) out.add(HlWaitingTwap(t));
    }
    for (final o in hlWaitingOrders(hl?.openOrders ?? const [])) {
      out.add(HlWaitingOrder(o));
    }
  }
  if (predictions) {
    final pm = ref.watch(polymarketTradingProvider
            .select((s) => s.valueOrNull?.openOrders)) ??
        const <Order>[];
    for (final o in pm) {
      out.add(PolyWaitingOrder(o));
    }
  }
  return out;
}

/// What a waiting order is for in dollars, to rank them: a TWAP at its
/// market's price now ([mid]).
double waitingOrderUsd(WaitingOrder o, {double? mid}) => switch (o) {
      PolyWaitingOrder() => o.usd,
      HlWaitingOrder() => o.usd,
      HlWaitingTwap() => o.twap.size * (mid ?? 0),
    };

/// "2.6%": how far [now] is from [price], one decimal.
String waitingDistancePercent(double now, double price) =>
    '${((now - price).abs() / price * 100).toStringAsFixed(1)}%';

/// "Now $131.40 · 2.6% above your price" (below, at): an Investing waiting
/// order's quiet line. Pure for the tests.
String hlWaitingNowLine(AppLocalizations l10n,
    {required double now, required double price, int? decimalCap}) {
  final nowText = formatHlPrice(now, decimalCap: decimalCap);
  if (!(price > 0) || (now - price).abs() <= price * 1e-6) {
    return l10n.waitingNowAtPrice(nowText);
  }
  final pct = waitingDistancePercent(now, price);
  return now > price
      ? l10n.waitingNowAbove(nowText, pct)
      : l10n.waitingNowBelow(nowText, pct);
}

/// The section of waiting orders (see the file header): [heading] over the
/// cards, the lone card's shape (the desk card's on [desk]), [limit] of
/// them biggest first, and [onSeeAll] ("View orders") under them when more
/// remain. Nothing without a waiting order.
class WaitingOrdersSection extends ConsumerWidget {
  const WaitingOrdersSection({
    super.key,
    required this.investing,
    required this.predictions,
    required this.surface,
    required this.heading,
    this.limit,
    this.desk = false,
    this.onSeeAll,
    this.top = 0,
  });

  final bool investing;
  final bool predictions;

  /// The events' `surface`: `overview`, `portfolio`.
  final String surface;
  final Widget Function(String label) heading;
  final int? limit;
  final bool desk;
  final VoidCallback? onSeeAll;

  /// Room above the heading, only when there is something to show.
  final double top;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = watchWaitingOrders(ref,
        investing: investing, predictions: predictions);
    if (all.isEmpty) return const SizedBox.shrink();
    double usdOf(WaitingOrder o) => waitingOrderUsd(o,
        mid: o is HlWaitingTwap
            ? ref.watch(hyperliquidAccountMarketProvider(o.twap.coin))?.midPx
            : null);
    final shown = waitingOrdersRanked(all, usdOf, limit: limit);
    final more = all.length > shown.length;
    final c = context.colors;
    return Padding(
      key: ValueKey('waiting-orders-$surface'),
      padding: EdgeInsets.only(top: top),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          heading(context.l10n.orderWaiting),
          PortfolioRowLayoutScope(
            layout: desk ? PortfolioRowLayout.desk : PortfolioRowLayout.lone,
            holdings: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, o) in shown.indexed) ...[
                  if (i > 0)
                    SizedBox(
                        height: desk
                            ? kPortfolioDeskCardGap
                            : kPortfolioSquareGap.w),
                  WaitingOrderRow(
                      key: ValueKey('waiting-order-${o.id}'),
                      order: o,
                      surface: surface),
                ],
              ],
            ),
          ),
          if (more && onSeeAll != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Semantics(
                button: true,
                child: GestureDetector(
                  key: const ValueKey('waiting-orders-see-all'),
                  behavior: HitTestBehavior.opaque,
                  onTap: onSeeAll,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: 10.h, horizontal: 12.w),
                    child: Text(
                      context.l10n.investingViewOrders,
                      style: TextStyle(
                        color: c.textSecondary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.1,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One waiting order's card (see the file header), drawn by the position
/// row under the layout above it (lone or desk).
class WaitingOrderRow extends ConsumerWidget {
  const WaitingOrderRow(
      {super.key, required this.order, required this.surface});

  final WaitingOrder order;
  final String surface;

  void _open(BuildContext context) {
    HapticFeedback.selectionClick();
    TrackingService.track('open_order_card_tapped', params: {
      'venue': order.venue,
      'kind': order.kind.name,
      'surface': surface,
    });
    WaitingOrderSheet.show(context, order: order);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (order) {
        final PolyWaitingOrder o => _poly(context, ref, o),
        final HlWaitingOrder o => _hl(context, ref, o),
        final HlWaitingTwap o => _twap(context, ref, o),
      };

  Widget _poly(BuildContext context, WidgetRef ref, PolyWaitingOrder w) {
    final l10n = context.l10n;
    final o = w.order;
    final info = polyWaitingInfo(ref, o);
    final live = ref.watch(livePriceProvider
        .select((s) => o.assetId.isNotEmpty ? s.prices[o.assetId] : null));
    final price = w.price;
    final cents = formatPolyBoughtCents(price);
    final line = w.isBuy
        ? l10n.waitingPolyBuyLine(o.outcome, cents)
        : l10n.waitingPolySellLine(o.outcome, cents);
    return LiveTokenScope(
      tokens: [if (o.assetId.isNotEmpty) o.assetId],
      keepAlive: true,
      child: PortfolioPositionRow(
        leading: portfolioPolyImage(info.title, info.imageUrl),
        title: info.title.isEmpty ? l10n.betOrder : info.title,
        subtitle: line,
        value: formatDollars(w.usd),
        detail: waitingStatusText(l10n, w.filled),
        facts: (width) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            PortfolioChanceBar(
              key: const ValueKey('waiting-order-bar'),
              chance: live ?? price,
              entry: price,
              width: width,
            ),
            SizedBox(height: 6.h),
            Text(
              live != null
                  ? l10n.waitingNowFillsAt(formatPolyBoughtCents(live), cents)
                  : l10n.waitingFillsAt(cents),
              key: const ValueKey('waiting-order-now'),
              style: portfolioRowSubStyle(context),
            ),
          ],
        ),
        onTap: () => _open(context),
      ),
    );
  }

  Widget _hl(BuildContext context, WidgetRef ref, HlWaitingOrder w) {
    final l10n = context.l10n;
    final o = w.order;
    final market = ref.watch(hyperliquidWireMarketProvider(o.coin));
    final coin = hlDisplayCoin(market, o.coin);
    final cap = market?.pxDecimalCap;
    final mid = ref.watch(hyperliquidLiveMidProvider(o.coin)) ??
        (market != null && market.midPx > 0 ? market.midPx : null);
    final price = w.price;
    final line = hlWaitingLine(l10n, o, price, decimalCap: cap);
    final wire = market?.wireCoin ?? o.coin;
    return PortfolioPositionRow(
      leading: portfolioHlImage(
          coin: coin,
          wireCoin: wire,
          iconUrl: market?.iconUrl,
          category: market?.category),
      title: hlFriendlyName(coin) ?? market?.unitAssetName ?? coin,
      subtitle: line,
      value: formatDollars(w.usd),
      detail: waitingStatusText(l10n, w.filled),
      loneLine: (width) =>
          portfolioHlLoneLine(wire, mid, width, levels: [price]),
      spark: (width, height) =>
          portfolioHlDeskSpark(wire, mid, width, height, levels: [price]),
      facts: mid == null
          ? null
          : (width) => Text(
                hlWaitingNowLine(l10n,
                    now: mid, price: price, decimalCap: cap),
                key: const ValueKey('waiting-order-now'),
                style: portfolioRowSubStyle(context),
              ),
      onTap: () => _open(context),
    );
  }

  Widget _twap(BuildContext context, WidgetRef ref, HlWaitingTwap w) {
    final l10n = context.l10n;
    final t = w.twap;
    final market = ref.watch(hyperliquidAccountMarketProvider(t.coin));
    final coin = hlDisplayCoin(market, t.coin);
    final mid = market != null && market.midPx > 0 ? market.midPx : null;
    final side = hlOrderSideLabel(l10n,
        coin: t.coin, isBuy: t.isBuy, reduceOnly: t.reduceOnly);
    final elapsed = w.elapsed(DateTime.now());
    final wire = market?.wireCoin ?? t.coin;
    return PortfolioPositionRow(
      leading: portfolioHlImage(
          coin: coin,
          wireCoin: wire,
          iconUrl: market?.iconUrl,
          category: market?.category),
      title: hlFriendlyName(coin) ?? market?.unitAssetName ?? coin,
      subtitle:
          '$side · ${l10n.hlTwapOver(formatHlSize(t.size), t.durationMinutes)}',
      // Balances hidden: the side alone, no size.
      hiddenSquareLine: side,
      value: mid == null ? '—' : formatDollars(t.size * mid),
      detail: l10n.waitingTwapElapsed((elapsed * 100).toStringAsFixed(0)),
      loneLine: (width) => portfolioHlLoneLine(wire, mid, width),
      spark: (width, height) => portfolioHlDeskSpark(wire, mid, width, height),
      facts: (width) => PortfolioChanceBar(
        key: const ValueKey('waiting-order-bar'),
        chance: elapsed,
        width: width,
      ),
      onTap: () => _open(context),
    );
  }
}

/// "Waiting", or "40% filled" once part of the order has filled.
String waitingStatusText(AppLocalizations l10n, double filled) => filled > 0
    ? l10n.hlProtectPercentFilled((filled * 100).toStringAsFixed(0))
    : l10n.orderWaiting;

/// "Long · buy at $128.00" ("Short · sell at $x"; spot "Spot · buy at
/// $x"; reduce-only "Close long · sell at $x"); a trigger: the side, the
/// orders sheet's kind word and its price ("Long · Stop market ·
/// $128.00"). Pure for the tests.
String hlWaitingLine(AppLocalizations l10n, HlOpenOrder o, double price,
    {int? decimalCap}) {
  final spot = o.coin.startsWith('@') || o.coin.contains('/');
  final side = spot
      ? l10n.investingSpot
      : hlOrderSideLabel(l10n,
          coin: o.coin,
          isBuy: o.isBuy,
          reduceOnly: o.reduceOnly || o.isPositionTpsl);
  final px = formatHlPrice(price, decimalCap: decimalCap);
  if (o.isTrigger) {
    return [side, hlOrderKindLabel(l10n, o) ?? l10n.hlChartStop, px]
        .join(' · ');
  }
  return '$side · ${o.isBuy ? l10n.waitingBuyAt(px) : l10n.waitingSellAt(px)}';
}

/// A Predictions order's market as the position cards name it: its name
/// ([polyPositionRowNames], from the market's question and, once read,
/// its event), picture and event slug, from the market's public record.
({String title, String? imageUrl, String? eventSlug}) polyWaitingInfo(
    WidgetRef ref, Order o) {
  final meta =
      ref.watch(polymarketMarketMetadataProvider(o.market)).valueOrNull;
  final question = meta?.title ?? '';
  final slug = meta?.eventSlug;
  final event = slug == null ? null : ref.watch(polyPositionEventProvider(slug));
  final names = polyPositionRowNames(
    question: question,
    side: o.outcome,
    marketId: o.market,
    tokenId: o.assetId,
    event: event,
  );
  // No question read yet: '' (the card says "Order").
  final title = question.isEmpty ? '' : names.title.trim();
  return (
    title: title,
    imageUrl: (meta?.imageUrl.isNotEmpty ?? false)
        ? meta!.imageUrl
        : event?.imageUrl,
    eventSlug: slug,
  );
}
