// Open positions and waiting orders (founder, 1 December 2026: "how does
// when leverage is enabled the open bet [look]? how is when it is a stop
// limit set in the predictions? we have to design the open predictions and
// hyperliquid"; of the order screen: "we should do it right?"):
//
//   * above 1x the line under an Investing position's name says the
//     leverage after the side, in every layout; nothing at 1x;
//   * the lone and desk cards: a leveraged position's liquidation (dashed
//     level within the range rule, the bar, "Liquidation $x · 12% away"),
//     the shared-balance words where the venue gives no price, the stop and
//     take profit as levels and chips;
//   * waiting orders as cards (never a position's protection), the
//     Overview's cap of two with View orders, masked amounts, nothing cut;
//   * the order screen: waiting, partly filled, filled while open,
//     cancelled while open, and Cancel order through the venue row's own
//     routine.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/polymarket_model.dart' show PolymarketPricePoint;
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_sparkline_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/providers/hyperliquid_user_events_provider.dart';
import 'package:kute/providers/polymarket_card_spark_provider.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_open_orders_provider.dart';
import 'package:kute/providers/polymarket_order_metadata_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/portfolio/components/position_levels.dart';
import 'package:kute/screens/portfolio/components/position_rows.dart';
import 'package:kute/screens/portfolio/components/waiting_order_cards.dart';
import 'package:kute/screens/portfolio/waiting_order_sheet.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_motion.dart' show RollingFigure;
import 'package:kute/services/hyperliquid/hl_sparkline_cache.dart'
    show HlSparkline;
import 'package:kute/services/hyperliquid/hyperliquid_websocket.dart'
    show HlOrderUpdate;
import 'package:kute/theme/app_theme.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart' show Order;

// ───────────────────────────── fixtures ─────────────────────────────

/// 5x isolated long, the venue's liquidation at 81,000, entry 92,000.
const _lev = HlPerpPosition(
    coin: 'BTC',
    szi: 0.0125,
    entryPx: 92000,
    positionValue: 1150,
    unrealizedPnl: 0,
    returnOnEquity: 0,
    liquidationPx: 81000,
    marginUsed: 230,
    leverageType: 'isolated',
    leverageValue: 5,
    maxLeverage: 40);

/// 3x cross, no liquidation price from the venue.
const _cross = HlPerpPosition(
    coin: 'BTC',
    szi: 0.0125,
    entryPx: 92000,
    positionValue: 1150,
    unrealizedPnl: 0,
    returnOnEquity: 0,
    liquidationPx: null,
    marginUsed: 383,
    leverageType: 'cross',
    leverageValue: 3,
    maxLeverage: 40);

/// 1x: nothing of leverage.
const _one = HlPerpPosition(
    coin: 'BTC',
    szi: 0.0125,
    entryPx: 92000,
    positionValue: 1150,
    unrealizedPnl: 0,
    returnOnEquity: 0,
    liquidationPx: null,
    marginUsed: 1150,
    leverageType: 'cross',
    leverageValue: 1,
    maxLeverage: 40);

HlOpenOrder _order(
  int oid, {
  String coin = 'SOL',
  bool isBuy = true,
  double limitPx = 128,
  double sz = 2,
  double origSz = 2,
  bool reduceOnly = false,
  String orderType = 'Limit',
  bool isTrigger = false,
  double? triggerPx,
  bool known = true,
}) =>
    HlOpenOrder(
      coin: coin,
      oid: oid,
      isBuy: isBuy,
      limitPx: limitPx,
      sz: sz,
      origSz: origSz,
      timestamp: oid,
      cloid: null,
      reduceOnly: reduceOnly,
      orderType: orderType,
      isTrigger: isTrigger,
      triggerPx: triggerPx,
      detailsKnown: known,
    );

/// The position's stop at 85,000 and take profit at 100,000.
final _stop = _order(31,
    coin: 'BTC',
    isBuy: false,
    limitPx: 84000,
    sz: 0.0125,
    origSz: 0.0125,
    reduceOnly: true,
    orderType: 'Stop Market',
    isTrigger: true,
    triggerPx: 85000);
final _take = _order(32,
    coin: 'BTC',
    isBuy: false,
    limitPx: 99000,
    sz: 0.0125,
    origSz: 0.0125,
    reduceOnly: true,
    orderType: 'Take Profit Market',
    isTrigger: true,
    triggerPx: 100000);

Order _pm(String id,
        {String side = 'BUY',
        String price = '0.42',
        String size = '50',
        String matched = '0'}) =>
    Order(
      id: id,
      market: 'cond-$id',
      assetId: 'tok-$id',
      owner: 'o',
      side: side,
      price: price,
      originalSize: size,
      sizeMatched: matched,
      outcome: 'Yes',
    );

// ───────────────────────────── fakes ─────────────────────────────

class _Trading extends HyperliquidTradingNotifier {
  _Trading(this.initial);
  final HyperliquidTradingState initial;
  final stopped = <int>[];

  @override
  Future<HyperliquidTradingState> build() async => initial;

  void set(HyperliquidTradingState next) => state = AsyncData(next);

  @override
  Future<void> cancelTwap(HlRunningTwap twap) async => stopped.add(twap.twapId);
}

class _Poly extends PolymarketTradingNotifier {
  _Poly(this.orders);
  final List<Order> orders;
  final cancelled = <String>[];

  @override
  Future<PolymarketTradingState> build() async =>
      PolymarketTradingState(openOrders: orders);

  @override
  Future<void> cancelOrder(String orderId) async => cancelled.add(orderId);
}

class _Events extends HlUserEventsNotifier {
  @override
  HlUserEventsState build() => const HlUserEventsState();

  void add(HlOrderUpdate u) =>
      state = HlUserEventsState(recentOrderUpdates: [u]);
}

class _HlLive extends HlLivePricesNotifier {
  @override
  HlLivePriceState build() => const HlLivePriceState();
  @override
  void watchCoins(List<String> coins, {Map<String, String>? wire}) {}
  @override
  void focus(String coin, {String? wire}) {}
  @override
  void unfocus(String coin) {}
  @override
  void acquire() {}
  @override
  void release() {}
}

class _PmLive extends LivePriceNotifier {
  @override
  LivePriceState build() =>
      const LivePriceState(live: true, prices: {'tok-a': 0.47, 'tok-b': 0.4});
  @override
  void acquire() {}
  @override
  void release() {}
  @override
  void registerCardTokens(List<String> tokens) {}
  @override
  void unregisterCardTokens(List<String> tokens) {}
}

class _Spark extends HlSparklineNotifier {
  @override
  HlSparkline? build(String wire) => wire == 'SOL'
      ? const HlSparkline(closes: [124, 127, 126, 130, 129, 131.4], day: 0)
      : const HlSparkline(closes: [84000, 90000, 89000, 94000, 93000, 92000], day: 0);
}

class _Week extends PolyCardSparkNotifier {
  @override
  List<PolymarketPricePoint>? build(({String tokenId, String interval}) arg) {
    final now = DateTime.now();
    return [
      for (var i = 0; i < 6; i++)
        PolymarketPricePoint(
            timestamp: now.subtract(Duration(days: 6 - i)),
            price: 0.40 + i * 0.015),
    ];
  }
}

List<Override> _base({
  HyperliquidTradingState trading = const HyperliquidTradingState(),
  List<Order> pm = const [],
  int privacy = 0,
  _Trading? tradingNotifier,
  _Poly? polyNotifier,
}) =>
    [
      hyperliquidTradingProvider
          .overrideWith(() => tradingNotifier ?? _Trading(trading)),
      polymarketTradingProvider.overrideWith(() => polyNotifier ?? _Poly(pm)),
      hyperliquidLivePricesProvider.overrideWith(_HlLive.new),
      livePriceProvider.overrideWith(_PmLive.new),
      hyperliquidSparklineProvider.overrideWith(_Spark.new),
      polyCardSparkProvider.overrideWith(_Week.new),
      hyperliquidUserEventsProvider.overrideWith(_Events.new),
      for (final c in ['BTC', 'SOL', 'ETH']) ...[
        hyperliquidLiveMidProvider(c)
            .overrideWith((_) => c == 'SOL' ? 131.4 : c == 'BTC' ? 92000 : null),
        hyperliquidAccountMarketProvider(c).overrideWith((_) => null),
        hyperliquidWireMarketProvider(c).overrideWith((_) => null),
      ],
      for (final id in ['a', 'b', 'c'])
        polymarketMarketMetadataProvider('cond-$id').overrideWith((_) async =>
            const PolymarketOrderMetadata(
                title: 'Will Bitcoin reach \$150,000 in 2026?', imageUrl: '')),
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: false,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          balancePrivacy: privacy))),
    ];

Future<void> _pump(WidgetTester tester, Widget child,
    {double width = 390,
    double height = 900,
    double textScale = 1,
    List<Override> overrides = const []}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(ProviderScope(
    overrides: overrides,
    child: ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, __) => MaterialApp(
        theme: ThemeData(
            splashFactory: NoSplash.splashFactory,
            extensions: [AppColorsExtension.light()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: SingleChildScrollView(
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    // The trading state is alive wherever a position is
                    // listed in the app.
                    child: Consumer(builder: (context, ref, _) {
                      ref.watch(hyperliquidTradingProvider);
                      return Column(children: [child]);
                    })))),
      ),
    ),
  ));
  await tester.pump();
  await tester.pump();
}

String _sub(WidgetTester tester) => tester
    .widget<Text>(find.byKey(const ValueKey('portfolio-row-subtitle')).first)
    .data!;

String _detail(WidgetTester tester) => tester
    .widget<RollingFigure>(find.byKey(const ValueKey('portfolio-row-detail')))
    .text;

Widget _scoped(PortfolioRowLayout layout, Widget row) => PortfolioRowLayoutScope(
    layout: layout, holdings: layout != PortfolioRowLayout.list, child: row);

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('leverage in the line (above 1x only)', () {
    for (final layout in [
      PortfolioRowLayout.lone,
      PortfolioRowLayout.desk,
      PortfolioRowLayout.square,
      PortfolioRowLayout.list,
    ]) {
      testWidgets('${layout.name}: "Long · 5x · 0.0125 BTC"; at 1x none',
          (tester) async {
        Widget row(HlPerpPosition p) => layout == PortfolioRowLayout.square
            ? SizedBox(width: 180, child: _scoped(layout, HlPositionRow(position: p)))
            : _scoped(layout, HlPositionRow(position: p));
        await _pump(tester, row(_lev), overrides: _base());
        expect(_sub(tester), 'Long · 5x · 0.0125 BTC');
        await _pump(tester, row(_one), overrides: _base());
        expect(_sub(tester), 'Long · 0.0125 BTC');
        expect(find.textContaining('1x'), findsNothing);
      });
    }

    test('the figure: whole, else one decimal; nothing at 1x', () {
      expect(hlPositionLine('Long', '5x', '1 BTC'), 'Long · 5x · 1 BTC');
      expect(hlPositionLine('Short', null, null), 'Short');
    });
  });

  group('the liquidation on the lone and desk cards', () {
    testWidgets('lone: dashed level on the line, the bar, "Liquidation '
        '\$81,000 · 12% away" in the line style', (tester) async {
      await _pump(tester,
          _scoped(PortfolioRowLayout.lone, const HlPositionRow(position: _lev)),
          overrides: _base());
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('portfolio-levels')), findsOneWidget);
      expect(find.byKey(const ValueKey('portfolio-row-liquidation-bar')),
          findsOneWidget);
      final text = tester.widget<RichText>(find.descendant(
          of: find.byKey(const ValueKey('portfolio-row-liquidation')),
          matching: find.byType(RichText)));
      expect(text.text.toPlainText(), r'Liquidation $81,000 · 12% away');
    });

    testWidgets('a cross position with no price from the venue: the shared '
        'balance words, no bar, no level', (tester) async {
      await _pump(tester,
          _scoped(PortfolioRowLayout.lone, const HlPositionRow(position: _cross)),
          overrides: _base());
      expect(find.byKey(const ValueKey('portfolio-row-liquidation-shared')),
          findsOneWidget);
      expect(find.text('Depends on the other positions sharing this balance'),
          findsOneWidget);
      expect(find.byKey(const ValueKey('portfolio-row-liquidation-bar')),
          findsNothing);
      expect(find.byKey(const ValueKey('portfolio-levels')), findsNothing);
    });

    testWidgets('at 1x nothing of liquidation anywhere', (tester) async {
      await _pump(tester,
          _scoped(PortfolioRowLayout.lone, const HlPositionRow(position: _one)),
          overrides: _base());
      expect(find.byKey(const ValueKey('portfolio-row-facts')), findsNothing);
      expect(find.textContaining('Liquidation'), findsNothing);
    });

    testWidgets('a square above 1x: the liquidation bar in the chance bar\'s '
        'place, no line of words', (tester) async {
      await _pump(
          tester,
          const PortfolioPositionSquares(holdings: true, rows: [
            HlPositionRow(key: ValueKey('a'), position: _lev),
            HlPositionRow(key: ValueKey('b'), position: _one),
          ]),
          overrides: _base());
      expect(find.byKey(const ValueKey('portfolio-row-liquidation-bar')),
          findsOneWidget);
      expect(find.textContaining('Liquidation'), findsNothing);
    });

    test('the room left: 1 at the entry, 0 at the liquidation', () {
      expect(hlLiquidationRoom(mark: 92000, entry: 92000, liq: 81000), 1);
      expect(hlLiquidationRoom(mark: 81000, entry: 92000, liq: 81000), 0);
      expect(hlLiquidationRoom(mark: 86500, entry: 92000, liq: 81000),
          closeTo(0.5, 1e-9));
    });
  });

  group('the stop and take profit', () {
    testWidgets('chips and levels on the lone card; squares unchanged',
        (tester) async {
      final trading = HyperliquidTradingState(
          isInitialized: true, openOrders: [_stop, _take]);
      await _pump(tester,
          _scoped(PortfolioRowLayout.lone, const HlPositionRow(position: _one)),
          overrides: _base(trading: trading));
      expect(find.text(r'Stop $85,000'), findsOneWidget);
      expect(find.text(r'Take profit $100,000'), findsOneWidget);
      final painter = tester.widget<CustomPaint>(
          find.byKey(const ValueKey('portfolio-levels')));
      // The stop within the line's range extended by a third; the take
      // profit (100,000 over a 84,000 to 94,000 line) past it: no level.
      expect((painter.painter! as PortfolioLevelsPainter).ys, hasLength(1));
    });

    test('the range rule: within a third of the range or not at all', () {
      final data = [90.0, 100.0];
      final ys = portfolioLevelYs(data, [95, 103, 104, 87, 86, 200], 100);
      expect(ys[0], isNotNull);
      expect(ys[1], isNotNull);
      expect(ys[2], isNull);
      expect(ys[3], isNotNull);
      expect(ys[4], isNull);
      expect(ys[5], isNull);
      expect(portfolioLevelYs([5, 5], [5], 100).single, isNull);
    });
  });

  group('waiting orders', () {
    test('a position\'s protection is never waiting; an unknown kind or a '
        'trailing stop neither', () {
      final orders = [
        _stop,
        _take,
        _order(1),
        _order(2, known: false),
        _order(3, orderType: 'Trailing Stop Market', isTrigger: true),
        _order(4, orderType: 'Stop Market', isTrigger: true, triggerPx: 120),
      ];
      expect(hlWaitingOrders(orders).map((o) => o.oid), [1, 4]);
    });

    testWidgets('an Investing limit: "Long · buy at \$128.00", the amount '
        'over Waiting, the line with its level, "Now \$131.40 · 2.7% above '
        'your price"', (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: false,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true, openOrders: [_order(1), _stop])));
      expect(tester.takeException(), isNull);
      expect(find.text('Waiting'), findsOneWidget);
      expect(_detail(tester), 'Waiting');
      expect(_sub(tester), r'Long · buy at $128.00');
      expect(find.text(r'Now $131.40 · 2.7% above your price'), findsOneWidget);
      expect(find.byKey(const ValueKey('portfolio-levels')), findsOneWidget);
      expect(tester.widget<RollingFigure>(
              find.byKey(const ValueKey('portfolio-row-value'))).text,
          r'$256.00');
      // One card: the stop is the position's own.
      expect(find.byKey(const ValueKey('portfolio-lone')), findsOneWidget);
    });

    testWidgets('a trigger: the side, the sheet\'s kind word, its price',
        (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: false,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(
              trading: HyperliquidTradingState(isInitialized: true, openOrders: [
            _order(4, orderType: 'Stop Market', isTrigger: true, triggerPx: 120)
          ])));
      expect(_sub(tester), r'Long · Stop market · $120.00');
    });

    testWidgets('a Predictions limit: "Buy Yes · at 42¢ or less", the bar '
        'with its tick, "Now 47¢ · fills at 42¢"; part filled says so',
        (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: false,
              predictions: true,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(pm: [_pm('a', matched: '20')]));
      expect(tester.takeException(), isNull);
      expect(_sub(tester), 'Buy Yes · at 42¢ or less');
      expect(find.text('Now 47¢ · fills at 42¢'), findsOneWidget);
      expect(find.byKey(const ValueKey('waiting-order-bar')), findsOneWidget);
      expect(find.byKey(const ValueKey('portfolio-row-entry-tick')),
          findsOneWidget);
      expect(_detail(tester), '40% filled');
    });

    testWidgets('a sell: "Sell Yes · at 60¢ or more"', (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: false,
              predictions: true,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(pm: [_pm('b', side: 'SELL', price: '0.6')]));
      expect(_sub(tester), 'Sell Yes · at 60¢ or more');
    });

    testWidgets('a running TWAP: its facts and how much time has passed',
        (tester) async {
      final twap = HlRunningTwap(
          twapId: 9,
          assetId: 5,
          coin: 'ETH',
          address: '0x',
          isBuy: true,
          reduceOnly: false,
          size: 1.5,
          durationMinutes: 30,
          startedAt: DateTime.now().subtract(const Duration(minutes: 15)));
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: false,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true, runningTwaps: [twap])));
      expect(_sub(tester), 'Long · TWAP · 1.5 over 30m');
      expect(_detail(tester), '50% elapsed');
    });

    testWidgets('no waiting order: no heading at all', (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: true,
              surface: 'overview',
              heading: (l) => Text(l, key: const ValueKey('h'))),
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true, openOrders: [_stop, _take])));
      expect(find.byKey(const ValueKey('h')), findsNothing);
    });

    testWidgets('the Overview: at most two, biggest first, then View orders',
        (tester) async {
      var seeAll = 0;
      await _pump(
          tester,
          height: 1400,
          WaitingOrdersSection(
              investing: true,
              predictions: true,
              surface: 'overview',
              limit: 2,
              onSeeAll: () => seeAll++,
              heading: (l) => Text(l)),
          overrides: _base(
              trading: HyperliquidTradingState(isInitialized: true, openOrders: [
                _order(1, sz: 1, origSz: 1), // $128
                _order(2, sz: 10, origSz: 10), // $1,280
              ]),
              pm: [_pm('a', size: '1000')])); // $420
      expect(find.byKey(const ValueKey('portfolio-lone')), findsNWidgets(2));
      expect(find.byKey(const ValueKey('waiting-order-hl-2')), findsOneWidget);
      expect(find.byKey(const ValueKey('waiting-order-pm-a')), findsOneWidget);
      expect(find.byKey(const ValueKey('waiting-order-hl-1')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('waiting-orders-see-all')));
      expect(seeAll, 1);
    });

    testWidgets('balances hidden: the amounts masked as the positions\'',
        (tester) async {
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: true,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(
              privacy: 1,
              trading: HyperliquidTradingState(
                  isInitialized: true, openOrders: [_order(1)]),
              pm: [_pm('a')]));
      final values = tester
          .widgetList<RollingFigure>(
              find.byKey(const ValueKey('portfolio-row-value')))
          .map((f) => f.text)
          .toList();
      expect(values, ['••••••', '••••••']);
    });

    for (final (width, scale) in [(375.0, 1.0), (375.0, 1.5), (375.0, 2.0)]) {
      testWidgets('nothing cut at $width pt, ${(scale * 100).round()}% text: '
          'the waiting cards and a leveraged lone card', (tester) async {
        await _pump(
            tester,
            width: width,
            height: 2400,
            textScale: scale,
            Column(children: [
              _scoped(PortfolioRowLayout.lone,
                  const HlPositionRow(position: _lev)),
              WaitingOrdersSection(
                  investing: true,
                  predictions: true,
                  surface: 'portfolio',
                  heading: (l) => Text(l)),
            ]),
            overrides: _base(
                trading: HyperliquidTradingState(
                    isInitialized: true, openOrders: [_order(1), _stop, _take]),
                pm: [_pm('a', matched: '10')]));
        expect(tester.takeException(), isNull);
        for (final card
            in find.byKey(const ValueKey('portfolio-lone')).evaluate()) {
          final box = tester.getRect(find.byWidget(card.widget));
          expect(box.right, lessThanOrEqualTo(width - 16 + 0.5));
        }
      });
    }
  });

  group('review fixes: what is still waiting, at its leverage, masked', () {
    Widget section() => WaitingOrdersSection(
        investing: true,
        predictions: true,
        surface: 'portfolio',
        heading: (l) => Text(l));
    List<String> values(WidgetTester tester) => tester
        .widgetList<RollingFigure>(
            find.byKey(const ValueKey('portfolio-row-value')))
        .map((f) => f.text)
        .toList();

    testWidgets('A: a part-filled order counts only what still waits '
        '(the filled part is the position\'s)', (tester) async {
      await _pump(tester, section(),
          height: 1400,
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true,
                  openOrders: [_order(1, sz: 1, origSz: 2)]),
              pm: [_pm('a', matched: '20')]));
      // 1 SOL left at $128; 30 shares left at 42¢.
      expect(values(tester), unorderedEquals([r'$128.00', r'$12.60']));
    });

    test('A: a TWAP counts the part still to be placed', () {
      final now = DateTime.now();
      final twap = HlWaitingTwap(HlRunningTwap(
          twapId: 1,
          assetId: 1,
          coin: 'ETH',
          address: '0x',
          isBuy: true,
          reduceOnly: false,
          size: 2,
          durationMinutes: 10,
          startedAt: now.subtract(const Duration(minutes: 5))));
      expect(twap.remainingUsd(100, now), closeTo(100, 1));
    });

    testWidgets('B: an order on a 5x market shows its margin and "5x" in '
        'its line, as the position line does', (tester) async {
      const held = HlPerpPosition(
          coin: 'SOL',
          szi: 1,
          entryPx: 120,
          positionValue: 131.4,
          unrealizedPnl: 11.4,
          returnOnEquity: 0.4,
          liquidationPx: 100,
          marginUsed: 26.28,
          leverageType: 'isolated',
          leverageValue: 5,
          maxLeverage: 20);
      await _pump(
          tester,
          WaitingOrdersSection(
              investing: true,
              predictions: false,
              surface: 'portfolio',
              heading: (l) => Text(l)),
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true,
                  positions: const [held],
                  openOrders: [_order(1)])));
      expect(_sub(tester), r'Long · 5x · buy at $128.00');
      // $256 of notional over 5x.
      expect(values(tester), [r'$51.20']);
    });

    test('B: the notional where the leverage is not known or 1x', () {
      expect(hlWaitingOrderUsd(256, null), 256);
      expect(hlWaitingOrderUsd(256, 1), 256);
      expect(hlWaitingOrderUsd(256, 4), 64);
    });

    testWidgets('B: the order screen\'s top amount is the card\'s figure',
        (tester) async {
      const held = HlPerpPosition(
          coin: 'SOL',
          szi: 1,
          entryPx: 120,
          positionValue: 131.4,
          unrealizedPnl: 11.4,
          returnOnEquity: 0.4,
          liquidationPx: 100,
          marginUsed: 26.28,
          leverageType: 'isolated',
          leverageValue: 5,
          maxLeverage: 20);
      final o = _order(1);
      await _pump(tester,
          SizedBox(height: 1200, child: WaitingOrderSheet(order: HlWaitingOrder(o))),
          height: 1400,
          overrides: _base(
              trading: HyperliquidTradingState(
                  isInitialized: true, positions: const [held], openOrders: [o])));
      expect(find.text(r'$51.20'), findsOneWidget);
      expect(find.text(r'Long · 5x · buy at $128.00'), findsOneWidget);
    });

    testWidgets('E: balances hidden, the order screen writes no size: the '
        'amounts masked, Filled so far says the share only', (tester) async {
      final o = _order(1, sz: 1, origSz: 2);
      await _pump(tester,
          SizedBox(height: 1200, child: WaitingOrderSheet(order: HlWaitingOrder(o))),
          height: 1400,
          overrides: _base(
              privacy: 1,
              trading: HyperliquidTradingState(
                  isInitialized: true, openOrders: [o])));
      expect(find.text('Filled so far'), findsOneWidget);
      expect(find.text('••••••'), findsNWidgets(2));
      // No size anywhere: neither "1 / 2 SOL" nor any "SOL" figure.
      expect(find.textContaining(' / '), findsNothing);
      expect(find.textContaining(RegExp(r'\d SOL')), findsNothing);
      expect(find.text('50% filled'), findsNWidgets(2));
    });

    testWidgets('E: balances hidden, a TWAP\'s card and screen say the side '
        'alone', (tester) async {
      final twap = HlRunningTwap(
          twapId: 9,
          assetId: 5,
          coin: 'ETH',
          address: '0x',
          isBuy: true,
          reduceOnly: false,
          size: 1.5,
          durationMinutes: 30,
          startedAt: DateTime.now().subtract(const Duration(minutes: 3)));
      final trading =
          HyperliquidTradingState(isInitialized: true, runningTwaps: [twap]);
      await _pump(tester, section(),
          overrides: _base(privacy: 1, trading: trading));
      expect(_sub(tester), 'Long');
      expect(find.textContaining('1.5'), findsNothing);
      await _pump(tester,
          SizedBox(
              height: 1200, child: WaitingOrderSheet(order: HlWaitingTwap(twap))),
          height: 1400,
          overrides: _base(privacy: 1, trading: trading));
      expect(find.byKey(const ValueKey('order-screen-line')), findsOneWidget);
      expect(
          tester
              .widget<Text>(find.byKey(const ValueKey('order-screen-line')))
              .data,
          'Long');
      expect(find.textContaining('1.5'), findsNothing);
    });

    test('D: an unchanged order list compares equal (no rebuild)', () {
      expect(HlOrdersSnapshot([_order(1)]), HlOrdersSnapshot([_order(1)]));
      expect(HlOrdersSnapshot([_order(1)]) == HlOrdersSnapshot([_order(1, sz: 1)]),
          isFalse);
    });
  });

  group('the order screen', () {
    Future<void> pumpSheet(WidgetTester tester, WaitingOrder order,
            List<Override> overrides) =>
        _pump(tester, SizedBox(height: 1200, child: WaitingOrderSheet(order: order)),
            height: 1400, overrides: overrides);

    KuteBarContext bar(WidgetTester tester) => tester
        .widget<KuteBarContextScope>(find.byWidgetPredicate((w) =>
            w is KuteBarContextScope &&
            w.barContext.label == 'Cancel order'))
        .barContext;

    testWidgets('waiting: the amount, Waiting, the line, Your price and Now; '
        'Cancel order in Close position\'s red', (tester) async {
      final o = _order(1);
      await pumpSheet(tester, HlWaitingOrder(o), _base(
          trading: HyperliquidTradingState(isInitialized: true, openOrders: [o])));
      expect(tester.takeException(), isNull);
      expect(find.text(r'$256.00'), findsOneWidget);
      expect(find.byKey(const ValueKey('order-screen-status')), findsOneWidget);
      expect(find.text('Waiting'), findsOneWidget);
      expect(find.text(r'Long · buy at $128.00'), findsOneWidget);
      expect(find.text('Your price'), findsOneWidget);
      expect(find.text(r'$131.40'), findsOneWidget);
      expect(find.text('2.7% above'), findsOneWidget);
      expect(find.text('Filled so far'), findsNothing);
      final b = bar(tester);
      expect(b.style, KuteBarPrimaryStyle.destructive);
      expect(b.actionable, isTrue);
    });

    testWidgets('partly filled: "50% filled" and Filled so far',
        (tester) async {
      final o = _order(1, sz: 1, origSz: 2);
      await pumpSheet(tester, HlWaitingOrder(o), _base(
          trading: HyperliquidTradingState(isInitialized: true, openOrders: [o])));
      expect(find.text('50% filled'), findsOneWidget);
      expect(find.text('Filled so far'), findsOneWidget);
      expect(find.text(r'$128.00'), findsWidgets);
    });

    testWidgets('filled while open: says so once, the bar takes no tap, the '
        'screen stays', (tester) async {
      final o = _order(1);
      final trading = _Trading(
          HyperliquidTradingState(isInitialized: true, openOrders: [o]));
      final container = <ProviderContainer>[];
      await pumpSheet(tester, HlWaitingOrder(o), [
        ..._base(tradingNotifier: trading),
      ]);
      container.add(ProviderScope.containerOf(
          tester.element(find.byType(WaitingOrderSheet))));
      // Held, as the app's socket holds it.
      final sub = container.single
          .listen(hyperliquidUserEventsProvider, (_, __) {});
      addTearDown(sub.close);
      final events = container.single.read(hyperliquidUserEventsProvider.notifier)
          as _Events;
      events.add(const HlOrderUpdate(
          status: 'filled',
          statusTimestamp: 2,
          coin: 'SOL',
          oid: 1,
          isBuy: true,
          limitPx: 128,
          sz: 0,
          origSz: 2,
          timestamp: 1,
          cloid: null));
      trading.set(const HyperliquidTradingState(isInitialized: true));
      await tester.pump();
      expect(find.text('Order filled'), findsOneWidget);
      expect(bar(tester).actionable, isFalse);
      expect(bar(tester).disabledLabel, 'Order filled');
      expect(find.byType(WaitingOrderSheet), findsOneWidget);
    });

    testWidgets('a Predictions order: Cancel order runs the row\'s routine '
        '(the venue\'s cancel), then says Order cancelled and takes no tap',
        (tester) async {
      final o = _pm('a');
      final poly = _Poly([o]);
      final stream = StreamController<List<Order>>();
      addTearDown(stream.close);
      await pumpSheet(tester, PolyWaitingOrder(o), [
        ..._base(polyNotifier: poly),
        polymarketOpenOrdersProvider.overrideWith((_) => stream.stream),
      ]);
      stream.add([o]);
      await tester.pump();
      expect(find.text('Buy Yes · at 42¢ or less'), findsOneWidget);
      expect(find.text('Change price'), findsNothing);
      expect(find.byKey(const ValueKey('order-screen-line-chart')),
          findsOneWidget);
      bar(tester).onPrimary!();
      await tester.pump();
      await tester.pump();
      expect(poly.cancelled, ['a']);
      expect(find.text('Order cancelled'), findsOneWidget);
      expect(bar(tester).actionable, isFalse);
    });

    testWidgets('cancelled elsewhere while open: No longer waiting',
        (tester) async {
      final o = _pm('a');
      final stream = StreamController<List<Order>>();
      addTearDown(stream.close);
      await pumpSheet(tester, PolyWaitingOrder(o), [
        ..._base(pm: [o]),
        polymarketOpenOrdersProvider.overrideWith((_) => stream.stream),
      ]);
      stream.add([o]);
      await tester.pump();
      stream.add(const []);
      await tester.pump();
      await tester.pump();
      expect(find.text('No longer waiting'), findsOneWidget);
      expect(bar(tester).actionable, isFalse);
    });

    testWidgets('a TWAP: Cancel order stops it through the TWAP row\'s '
        'routine', (tester) async {
      final twap = HlRunningTwap(
          twapId: 9,
          assetId: 5,
          coin: 'ETH',
          address: '0x',
          isBuy: true,
          reduceOnly: false,
          size: 1.5,
          durationMinutes: 30,
          startedAt: DateTime.now().subtract(const Duration(minutes: 3)));
      final trading = _Trading(
          HyperliquidTradingState(isInitialized: true, runningTwaps: [twap]));
      await pumpSheet(tester, HlWaitingTwap(twap),
          _base(tradingNotifier: trading));
      bar(tester).onPrimary!();
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(trading.stopped, [9]);
    });

    test('an Investing end from the venue\'s own words', () {
      expect(hlWaitingOrderEnd('filled'), WaitingOrderEnd.filled);
      expect(hlWaitingOrderEnd('canceled'), WaitingOrderEnd.cancelled);
      expect(hlWaitingOrderEnd('marginCanceled'), WaitingOrderEnd.cancelled);
      expect(hlWaitingOrderEnd(null), WaitingOrderEnd.ended);
    });
  });
}
