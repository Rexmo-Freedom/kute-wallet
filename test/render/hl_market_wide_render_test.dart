// A look by eye at the Investing market page in the wide layouts
// (kute_layout.dart): EXPANDED's two panes (the market on the left, the
// order ticket open in place on the right), MEDIUM's centred column and
// the phone as before; a perp and a spot token, with and without what is
// held, light and dark. Written only when asked: HL_WIDE_RENDER=<dir>.
//   HL_WIDE_RENDER=<dir> flutter test test/render/hl_market_wide_render_test.dart
//
// Without the variable it still runs one EXPANDED pump and checks the
// ticket is in place, the bar is away, and nothing overflows.

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/advisor_provider.dart' show aiEnabledProvider;
import 'package:kute/models/chart_drawing.dart';
import 'package:kute/providers/chart_drawings_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_candles_provider.dart';
import 'package:kute/providers/hyperliquid_insights_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/hyperliquid_sats_pnl_provider.dart'
    show hyperliquidActivityFillsProvider;
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/hyperliquid/components/hl_position_detail_sheet.dart';
import 'package:kute/screens/hyperliquid/components/hl_charts.dart'
    show HlCandlestickChart;
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/portfolio/components/position_rows.dart'
    show HlPositionRow;
import 'package:kute/screens/hyperliquid/components/hl_chart_intervals.dart'
    show hlChartLayoutProvider;
import 'package:kute/services/hive_boot.dart' show openStartupHiveBoxes;
import 'package:kute/screens/hyperliquid/components/hl_market_stats.dart'
    show HlStat;
import 'package:kute/screens/shared/charts/kute_chart_crosshair.dart'
    show KuteScrubCard;
import 'package:kute/screens/shared/charts/kute_chart_drawings.dart'
    show KuteChartDrawingsPainter;
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/kute_bar_context.dart'
    show kuteBarScrollClearance;
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/services/hyperliquid/hyperliquid_websocket.dart'
    show HlTrade;
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/hyperliquid_move_rail.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:money2/money2.dart';

import '../helpers/fake_hyperliquid_move_rail.dart';
import '../helpers/fake_swap_orders.dart';
import '../helpers/hl_chart_edit_harness.dart' show hlEditCandles;
import '../helpers/shell_bar_harness.dart';

final _dir = Platform.environment['HL_WIDE_RENDER'];

const _btc = HlMarket(
  coin: 'BTC',
  wireCoin: 'BTC',
  assetId: 0,
  kind: HlMarketKind.perp,
  szDecimals: 5,
  maxLeverage: 40,
  onlyIsolated: false,
  markPx: 66000,
  midPx: 66000,
  prevDayPx: 65000,
  dayNtlVlm: 1e9,
  openInterest: 25000,
  funding: 0.0000125,
);

const _hype = HlMarket(
  coin: 'HYPE',
  wireCoin: '@107',
  assetId: 10107,
  kind: HlMarketKind.spot,
  szDecimals: 2,
  maxLeverage: 1,
  onlyIsolated: false,
  markPx: 66000,
  midPx: 66000,
  prevDayPx: 65000,
  dayNtlVlm: 4.2e7,
);

/// A builder-dex stock perp (Intel), for the web desk's renders.
const _intc = HlMarket(
  coin: 'xyz:INTC',
  wireCoin: 'xyz:INTC',
  assetId: 110005,
  kind: HlMarketKind.perp,
  szDecimals: 3,
  maxLeverage: 10,
  onlyIsolated: true,
  markPx: 57,
  midPx: 57,
  prevDayPx: 54,
  dayNtlVlm: 3.1e7,
  openInterest: 90000,
  funding: 0.0000125,
  category: 'stocks',
);

/// A builder dex's stock perp as the venue lists it (founder, 7 December
/// 2026: the ANT market): shown as "ANT", held by the account under the
/// dex-qualified coin, "xyz:ANT".
const _ant = HlMarket(
  coin: 'ANT',
  wireCoin: 'xyz:ANT',
  assetId: 110007,
  kind: HlMarketKind.perp,
  szDecimals: 2,
  maxLeverage: 5,
  onlyIsolated: true,
  markPx: 116,
  midPx: 116,
  prevDayPx: 115.5,
  dayNtlVlm: 6.6e6,
  openInterest: 100000,
  funding: 0.0000125,
  category: 'stocks',
);

/// The short of 0.15 ANT he held.
const _antShort = HlPerpPosition(
  coin: 'xyz:ANT',
  szi: -0.15,
  entryPx: 116.10,
  positionValue: 17.40,
  unrealizedPnl: 0.02,
  returnOnEquity: 0.001,
  liquidationPx: 221.16,
  marginUsed: 17.42,
  leverageType: 'isolated',
  leverageValue: 1,
  maxLeverage: 5,
);

const _held = HlPerpPosition(
  coin: 'BTC',
  szi: 0.002,
  entryPx: 64000,
  positionValue: 132,
  unrealizedPnl: 4,
  returnOnEquity: 0.03,
  liquidationPx: null,
  marginUsed: 128,
  leverageType: 'isolated',
  leverageValue: 1,
  maxLeverage: 40,
);

class _LivePrices extends HlLivePricesNotifier {
  @override
  HlLivePriceState build() =>
      const HlLivePriceState(mids: {'BTC': 66000, 'HYPE': 66000});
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

class _Trading extends HyperliquidTradingNotifier {
  _Trading(this.state0);
  final HyperliquidTradingState state0;
  @override
  Future<HyperliquidTradingState> build() async => state0;
}

/// The ticket's place-time capability check, counted and stopped there:
/// what a confirmed order runs first (nothing reaches the venue).
class _StopAtConfirmGate extends _Allowed {
  int checks = 0;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {
    checks++;
    throw CapabilityUnavailableException(
        ids.first, const CapabilityDecision(allowed: false));
  }
}

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(1)}));
  @override
  Future<void> updateRates() async {}
}

class _Allowed extends Fake implements RuntimeCapabilitiesService {
  @override
  CapabilityDecision decision(String id) =>
      const CapabilityDecision(allowed: true);
  @override
  String? blockReason(String id) => null;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {}
  @override
  int? get maxLeverage => null;
  @override
  int offeredLeverage(int venueMax) => venueMax;
}

class _Account extends HlAccountNotifier {
  @override
  Future<HlAccountSnapshot> build() async => const HlAccountSnapshot(
        accountValue: 500,
        withdrawable: 500,
        totalMarginUsed: 0,
        positions: [],
        spotBalances: [],
      );
}

class _Funded extends FundedOrdersNotifier {
  @override
  List<FundedOrderRecord> build() => const [];
}

HlOrderBookState _book(double mid) {
  final r = math.Random(7);
  return HlOrderBookState(
    isConnected: true,
    bids: [
      for (var i = 0; i < 12; i++)
        HlL2Level(px: mid - 1 - i * 2, sz: 0.2 + r.nextDouble() * 2, n: 3)
    ],
    asks: [
      for (var i = 0; i < 12; i++)
        HlL2Level(px: mid + 1 + i * 2, sz: 0.2 + r.nextDouble() * 2, n: 3)
    ],
    recentTrades: [
      for (var i = 0; i < 10; i++)
        HlTrade(
            coin: 'BTC',
            side: i.isEven ? 'B' : 'A',
            px: mid + (i - 5),
            sz: 0.01 + i * 0.003,
            time: DateTime(2026, 11, 24, 12, 0, 50 - i * 4)
                .millisecondsSinceEpoch,
            hash: 'h$i'),
    ],
  );
}

late FakeHyperliquidMoveRail _rail;

Future<void> _fonts() async {
  for (final family in [GoogleFonts.inter().fontFamily!, 'Inter']) {
    final inter = FontLoader(family);
    for (final f in ['Regular', 'SemiBold', 'Bold']) {
      inter.addFont(rootBundle.load('lib/assets/fonts/Inter-$f.ttf'));
    }
    await inter.load();
  }
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json'))
      as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

Future<void> _pump(WidgetTester tester,
    {required Size size,
    required bool dark,
    required HlMarket market,
    bool held = false,
    bool noBook = false,
    List<HlPerpPosition>? perps,
    Widget? home}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  // [perps]: the account's open perps, in place of [held]'s one.
  final positions = perps ??
      (held && !market.isSpot ? const [_held] : <HlPerpPosition>[]);
  final spot = held && market.isSpot
      ? const [HlSpotBalance(coin: 'HYPE', total: 3.5, hold: 0, entryNtl: 120)]
      : const <HlSpotBalance>[];
  final theme = dark ? buildDarkTheme() : buildLightTheme();
  final tape = hlEditCandles(count: 160);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: false,
          ))),
      hyperliquidLivePricesProvider.overrideWith(_LivePrices.new),
      hyperliquidAccountProvider.overrideWith(_Account.new),
      hyperliquidAccountMarketProvider(market.coin)
          .overrideWith((_) => market),
      // The account's rows name a market by its wire coin; the other
      // positions' markets too (no network in a test).
      for (final other in const [_btc, _ant])
        if (other.wireCoin != market.coin &&
            (other.wireCoin == market.wireCoin ||
                positions.any((p) => p.coin == other.wireCoin)))
          hyperliquidAccountMarketProvider(other.wireCoin)
              .overrideWith((_) => other.wireCoin == market.wireCoin
                  ? market
                  : other),
      hyperliquidExactMarketProvider.overrideWith((ref, key) => market),
      hyperliquidSpotMarketsProvider.overrideWith((ref) async => [_hype]),
      hyperliquidActiveAssetCtxProvider
          .overrideWith((ref, wire) => const Stream.empty()),
      hyperliquidOrderbookProvider
          .overrideWith((ref, wire) => Stream.value(noBook
              ? const HlOrderBookState(isConnected: true)
              : _book(66000))),
      hyperliquidPerpPositionsProvider.overrideWith((_) => positions),
      hyperliquidSpotBalancesProvider.overrideWith((_) => spot),
      hyperliquidActivityFillsProvider.overrideWith((_) => const []),
      hyperliquidTradingProvider.overrideWith(() => _Trading(
          HyperliquidTradingState(
              isInitialized: true,
              positions: positions,
              spotBalances: spot))),
      hyperliquidLiveCandlesProvider.overrideWith(
          (ref, key) => Stream.value(HlLiveCandlesState(candles: tape))),
      hyperliquidDailyCandlesProvider
          .overrideWith((ref, wire) async => const []),
      hyperliquidTradeFlowProvider.overrideWith(
          (ref, coin) => Stream.value(const HlTradeFlowState())),
      aiEnabledProvider.overrideWith((ref) async => false),
      swapOrdersProvider.overrideWith((_) => FakeSwapOrders()),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      currencyProvider.overrideWith((_) => _Currency()),
      runtimeCapabilitiesProvider.overrideWithValue(_Allowed()),
      usdBalanceProvider.overrideWith((_) => 0),
      hyperliquidMoveRailProvider.overrideWithValue(_rail),
      fundedOrdersProvider.overrideWith(_Funded.new),
    ],
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme.copyWith(
            textTheme: theme.textTheme.apply(fontFamily: 'Inter')),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorObservers: shellBarObservers(),
        builder: shellBarBuilder,
        home: home ?? HlMarketDetailSheet(market: market),
      ),
    ),
  ));
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shoot(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final view = tester.binding.renderViews.first;
    final layer = view.debugLayer! as OffsetLayer;
    final image = await layer.toImage(Offset.zero & view.size,
        pixelRatio: view.size.width > 1000 ? 1.25 : 2);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory(_dir!).createSync(recursive: true);
    File('$_dir/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 6));
}

void main() {
  // THE WEB'S DESK (founder, 27 November 2026): the header strip with the
  // price, the figures and Advanced chart left of the star; no order book,
  // no recent trades; the account's positions under the chart; the trade
  // buttons and this market's position in the right column.
  group('web desk', () {
    // The account's positions (the Overview's own list) read the
    // app's startup boxes.
    setUpAll(openStartupHiveBoxes);
    setUp(() => KuteBarPane.debugWeb = true);
    tearDown(() => KuteBarPane.debugWeb = false);

    testWidgets(
        'a perp: header figures, the advanced chart in place, the order form '
        'and the positions in the column',
        (tester) async {
      await _pump(tester,
          size: const Size(1440, 900), dark: false, market: _btc, held: true);
      final l10n = AppLocalizations.of(
          tester.element(find.byType(HlMarketDetailSheet)));
      expect(find.byKey(const ValueKey('hl-desk-header-price')), findsOneWidget);
      final stats = find.byKey(const ValueKey('hl-desk-header-stats'));
      expect(stats, findsOneWidget);
      expect(find.descendant(of: stats, matching: find.text(l10n.hl24hVolume)),
          findsOneWidget);
      expect(find.descendant(of: stats, matching: find.text(l10n.hlFunding)),
          findsOneWidget);
      // Nothing about leverage, no order-book figure.
      expect(
          find.descendant(of: stats, matching: find.text(l10n.chartMaxLeverage)),
          findsNothing);
      expect(find.descendant(of: stats, matching: find.text(l10n.hlSpread)),
          findsNothing);
      expect(find.byKey(const ValueKey('hl-desk-book')), findsNothing);
      expect(find.byType(HlOrderBookSection), findsNothing);
      expect(find.byType(HlRecentTradesSection), findsNothing);
      // No Advanced chart button: the chart is the advanced chart, in
      // place, its toolbar's chart type named.
      expect(find.byKey(const ValueKey('hl-advanced-chart')), findsNothing);
      expect(find.byKey(const ValueKey('hl-desk-advanced-chart')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-inline-toolbar')),
          findsOneWidget);
      final type = find.byKey(const ValueKey('hl-chart-inline-type'));
      expect(type, findsOneWidget);
      expect(find.descendant(of: type, matching: find.byType(Text)),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-inline-indicators')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-edit-top-bar-wide')),
          findsNothing);
      // The order form in the right column with its own number pad (back
      // since 30 November 2026; no typed field), no Long / Short doors;
      // this market's position and the account's positions under it, not
      // under the chart.
      final column = find.byKey(const ValueKey('hl-desk-web-column'));
      expect(column, findsOneWidget);
      expect(
          find.descendant(of: column, matching: find.byType(AmountKeypad)),
          findsOneWidget);
      expect(find.byKey(const ValueKey('order-slip-typed-amount')),
          findsNothing);
      expect(find.byKey(const ValueKey('hl-desk-trades')), findsNothing);
      expect(
          find.descendant(
              of: column,
              matching: find.byKey(const ValueKey('hl-desk-positions'))),
          findsOneWidget);
      expect(
          find.descendant(
              of: column,
              matching: find.byKey(const ValueKey('hl-desk-position-BTC'))),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-about-info')), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _unmount(tester);
    });

    testWidgets('a phone keeps the simple chart and its Advanced chart card',
        (tester) async {
      await _pump(tester,
          size: const Size(390, 844), dark: false, market: _btc);
      expect(find.byKey(const ValueKey('hl-advanced-chart')), findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-inline-toolbar')),
          findsNothing);
      expect(find.byKey(const ValueKey('hl-desk-web-column')), findsNothing);
      expect(find.byKey(const ValueKey('order-slip-typed-amount')),
          findsNothing);
      await _unmount(tester);
    });

    testWidgets(
        'the inline chart: a type picked by name and an indicator added are '
        'stored as the advanced chart stores them', (tester) async {
      await _pump(tester,
          size: const Size(1440, 900), dark: false, market: _btc);
      final container = ProviderScope.containerOf(
          tester.element(find.byType(HlMarketDetailSheet)));
      await tester.tap(find.byKey(const ValueKey('hl-chart-inline-type')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      // Every type by its name, the current one checked.
      expect(find.byKey(const ValueKey('hl-chart-inline-type-heikinAshi')),
          findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      await tester
          .tap(find.byKey(const ValueKey('hl-chart-inline-type-candles')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(container.read(hlChartLayoutProvider).style, 'candles');
      expect(
          find.descendant(
              of: find.byKey(const ValueKey('hl-chart-inline-type')),
              matching: find.text('Candles')),
          findsOneWidget);

      await tester
          .tap(find.byKey(const ValueKey('hl-chart-inline-indicators')));
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      // The indicators alone: the type is the toolbar's own choice.
      expect(find.byKey(const ValueKey('hl-chart-group-type')), findsNothing);
      final rsi = find.byKey(const ValueKey('hl-chart-indicator-rsi'));
      await tester.ensureVisible(rsi);
      await tester.pump();
      await tester.tap(rsi);
      await tester.pump();
      expect(
          container
              .read(hlChartPreferencesProvider(hlChartDrawingMarketKey(_btc)))
              .indicators,
          contains('rsi'));
      await _unmount(tester);
    });

    testWidgets(
        'the column\'s order form places through the ticket\'s own confirm '
        '(its place-time check), nothing without it', (tester) async {
      final gate = _StopAtConfirmGate();
      RuntimeCapabilitiesService.debugInstance = gate;
      addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
      await _pump(tester,
          size: const Size(1440, 900), dark: false, market: _btc);
      final pad = find.byType(AmountKeypad);
      await tester.tap(find.descendant(of: pad, matching: find.text('2')));
      await tester.pump();
      await tester.tap(find.descendant(of: pad, matching: find.text('5')));
      await tester.pump();
      expect(gate.checks, 0, reason: 'typing places nothing');
      final primary = find.descendant(
          of: find.byKey(const ValueKey('order-slip-in-place-primary')),
          matching: find.byKey(const ValueKey('kute-bar-primary-button')));
      expect(primary, findsOneWidget);
      await tester.tap(primary);
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(gate.checks, 1);
      await _unmount(tester);
    });

    testWidgets('a spot token: no funding or open interest in the header',
        (tester) async {
      await _pump(tester,
          size: const Size(1440, 900), dark: false, market: _hype);
      final l10n = AppLocalizations.of(
          tester.element(find.byType(HlMarketDetailSheet)));
      final stats = find.byKey(const ValueKey('hl-desk-header-stats'));
      expect(find.descendant(of: stats, matching: find.text(l10n.hlFunding)),
          findsNothing);
      expect(
          find.descendant(of: stats, matching: find.text(l10n.hlOpenInterest)),
          findsNothing);
      expect(tester.takeException(), isNull);
      await _unmount(tester);
    });

    test('the header figures drop leverage and the spread', () async {
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      final kept = deskWebStats([
        HlStat(l10n.hl24hVolume, '1'),
        HlStat(l10n.chartMaxLeverage, '10×'),
        HlStat(l10n.hlSpread, '0.01%'),
        HlStat(l10n.hlMark, '2'),
      ], l10n);
      expect(kept.map((s) => s.label), [l10n.hl24hVolume, l10n.hlMark]);
    });

    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      for (final (label, market) in const [('perp', _btc), ('stock', _intc)]) {
        for (final held in [false, true]) {
          for (final size in const [Size(1440, 900), Size(1100, 760)]) {
            final tag = '${size.width.toInt()}x${size.height.toInt()}';
            testWidgets(
                'render: web desk $tag $label ${held ? 'held' : 'none'} $mode',
                skip: _dir == null, (tester) async {
              await _pump(tester,
                  size: size, dark: dark, market: market, held: held);
              await _shoot(tester,
                  'webdesk_${tag}_${label}_${held ? 'held' : 'none'}_$mode');
              await _unmount(tester);
            });
          }
        }
      }
    }
  });

  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    Hive.init(Directory.systemTemp.createTempSync('hl-wide').path);
    // Open before any test's fake clock: the chart editor's drawings and
    // preferences read them.
    await Hive.openBox<String>('hl_chart_drawings');
    await Hive.openBox<String>('hl_chart_preferences');
    await _fonts();
  });
  setUp(() {
    OpenOnce.reset();
    _rail = FakeHyperliquidMoveRail();
    _rail.quote = const VenueMoveQuote(
        arrivingUsd: 0,
        feeUsd: 0.02,
        fixedCostUsd: 1,
        minUsd: 0.8,
        maxUsd: 107600);
  });
  tearDown(() => _rail.creditedController.close());

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  // THE DESK (founder, 25 November 2026): at rest the page is the
  // position page's shape, no ticket; Long or Short opens it as the side
  // panel at the window's right edge; its X, Escape and the back close it.
  testWidgets('EXPANDED: at rest no ticket; Long and Short open the panel',
      (tester) async {
    await _pump(tester,
        size: const Size(1440, 900), dark: false, market: _btc, held: true);
    expect(tester.takeException(), isNull);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(find.byKey(const ValueKey('kute-bar-trade-invest')), findsNothing);
    expect(find.byKey(const ValueKey('hl-desk-position-BTC')), findsOneWidget);
    // The book in the column (founder, 25 November 2026: "the order book
    // on the right would look better ... and then those numbers at the
    // bottom"): the Stats under the chart, once; no squares, no option
    // cards in the column.
    final deskColumn = find.byKey(const ValueKey('hl-desk-column'));
    expect(
        find.descendant(
            of: deskColumn,
            matching: find.byKey(const ValueKey('hl-desk-book'))),
        findsOneWidget);
    expect(find.byType(HlOrderBookSection), findsOneWidget);
    expect(find.byType(HlRecentTradesSection), findsOneWidget);
    expect(
        find.descendant(
            of: deskColumn,
            matching: find.byType(HlRecentTradesSection)),
        findsNothing);
    expect(
        find.descendant(
            of: deskColumn,
            matching: find.byKey(const ValueKey('hl-desk-stats'))),
        findsNothing);
    expect(find.byKey(const ValueKey('hl-desk-stats')), findsOneWidget);
    expect(find.byKey(const ValueKey('hl-stats-tiles')), findsNothing);
    expect(find.byKey(const ValueKey('hl-about')), findsNothing);
    expect(find.byKey(const ValueKey('hl-market-options')), findsNothing);
    // The book runs to the bar's clearance at the window's foot, with
    // more than five levels a side at 900 tall.
    final book = tester.getRect(find.byKey(const ValueKey('hl-desk-book')));
    expect(book.bottom, closeTo(900 - kuteBarScrollClearance.h, 1));
    expect(book.width, closeTo(tester.getRect(deskColumn).width, 0.5));
    // The Stats sit under the chart, on the left.
    final stats = tester.getRect(find.byKey(const ValueKey('hl-desk-stats')));
    expect(stats.top,
        greaterThan(tester.getRect(find.byType(HlCandleChart)).bottom));
    expect(stats.right, lessThan(tester.getRect(deskColumn).left));
    // Advanced chart is the pill on the price row, at the left side's
    // right end.
    final pill = tester.getRect(find.byKey(const ValueKey('hl-advanced-chart')));
    final priceRow =
        tester.getRect(find.byKey(const ValueKey('hl-detail-price')));
    expect(pill.top, lessThan(priceRow.bottom + 40));
    expect(pill.right, lessThan(tester.getRect(deskColumn).left));
    final long = find.byKey(const ValueKey('kute-desk-trade-long'));
    final short = find.byKey(const ValueKey('kute-desk-trade-short'));
    expect(long, findsOneWidget);
    expect(short, findsOneWidget);
    // The column starts at the window's top, level with the header (not
    // down on the price's line), at the right gutter.
    final column = tester.getRect(find.byKey(const ValueKey('hl-desk-column')));
    expect(column.right, 1440 - kuteDeskGutter);
    final price = tester.getRect(find.byKey(const ValueKey('hl-detail-price')));
    expect(tester.getRect(long).top, kuteDeskColumnTop);
    expect(tester.getRect(long).top, lessThan(price.top));
    final chart = tester.getRect(find.byType(HlCandleChart));
    expect(chart.right, lessThanOrEqualTo(column.left - kuteWideGap + 0.5));

    await tester.tap(long);
    await settle(tester);
    final slip = find.byType(HlOrderSlipSheet);
    expect(slip, findsOneWidget);
    expect(tester.widget<HlOrderSlipSheet>(slip).embedded, isTrue);
    expect(tester.widget<HlOrderSlipSheet>(slip).initialIsLong, isTrue);
    final pane = tester.getRect(find.byKey(const ValueKey('hl-ticket-pane')));
    expect(pane.width, kuteSidePanelWidth);
    expect(pane.right, 1440);
    expect(pane.top, 0);
    expect(pane.bottom, 900);
    // The column is away; the chart reflowed to the rest.
    expect(find.byKey(const ValueKey('hl-desk-column')), findsNothing);
    expect(tester.getRect(find.byType(HlCandleChart)).right,
        lessThanOrEqualTo(1440 - kuteSidePanelWidth));
    expect(tester.getRect(find.byType(HlCandleChart)).width,
        greaterThan(chart.width));
    // A hardware key types the amount, as the keypad would.
    await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit2);
    await tester.pump();
    expect(tester.widget<AmountKeypad>(find.byType(AmountKeypad)).value, '12');
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(tester.widget<AmountKeypad>(find.byType(AmountKeypad)).value, '1');
    // Escape closes it.
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(tester);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(find.byKey(const ValueKey('hl-desk-column')), findsOneWidget);

    // Short opens it on Short; its X closes it.
    await tester.tap(short);
    await settle(tester);
    expect(
        tester
            .widget<HlOrderSlipSheet>(find.byType(HlOrderSlipSheet))
            .initialIsLong,
        isFalse);
    await tester.tap(find.byKey(const ValueKey('order-slip-panel-close')));
    await settle(tester);
    expect(find.byType(HlOrderSlipSheet), findsNothing);

    // The back closes the panel first, the page stays.
    await tester.tap(long);
    await settle(tester);
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await nav.maybePop();
    await settle(tester);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(find.byType(HlMarketDetailSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  testWidgets('EXPANDED: the Advanced chart pill opens the editor',
      (tester) async {
    await _pump(tester,
        size: const Size(1440, 900), dark: false, market: _btc);
    await tester.tap(find.byKey(const ValueKey('hl-advanced-chart')));
    await settle(tester);
    expect(find.byKey(const ValueKey('hl-chart-edit-top-bar-wide')),
        findsOneWidget);
    expect(find.byKey(const ValueKey('hl-editor-trades')), findsOneWidget);
    expect(find.byKey(const ValueKey('hl-desk-column')), findsNothing);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  // As many levels a side as the column's height holds: five at least,
  // more on a taller window, never more than the feed sends (12 here).
  for (final (size, atLeast) in const [
    (Size(1000, 700), 5),
    (Size(1280, 800), 6),
    (Size(1440, 900), 8),
    (Size(1920, 1080), 11),
    (Size(2400, 1200), 12),
  ]) {
    testWidgets('the book fills the column at ${size.height.toInt()} tall',
        (tester) async {
      await _pump(tester, size: size, dark: false, market: _btc, held: true);
      expect(tester.takeException(), isNull);
      final rows = find.descendant(
          of: find.byKey(const ValueKey('hl-desk-book')),
          matching: find.text('Size'));
      expect(rows, findsOneWidget);
      // Asks above, bids below: the price texts in the side colours.
      final prices = find.descendant(
          of: find.byKey(const ValueKey('hl-desk-book')),
          matching: find.textContaining(r'$'));
      final perSide = (prices.evaluate().length - 1) ~/ 2;
      expect(perSide, greaterThanOrEqualTo(atLeast));
      expect(perSide, lessThanOrEqualTo(12));
      await _unmount(tester);
    });
  }

  testWidgets('a market with no book: the column keeps the stat squares',
      (tester) async {
    await _pump(tester,
        size: const Size(1440, 900),
        dark: false,
        market: _btc,
        noBook: true);
    expect(tester.takeException(), isNull);
    final deskColumn = find.byKey(const ValueKey('hl-desk-column'));
    expect(
        find.descendant(
            of: deskColumn,
            matching: find.byKey(const ValueKey('hl-desk-stats'))),
        findsOneWidget);
    expect(find.byKey(const ValueKey('hl-desk-stats')), findsOneWidget);
    expect(find.byKey(const ValueKey('hl-desk-book')), findsNothing);
    await _unmount(tester);
  });

  testWidgets('EXPANDED: opened with a side chosen, the panel is up',
      (tester) async {
    await _pump(tester,
        size: const Size(1440, 900),
        dark: false,
        market: _btc,
        home: const HlMarketDetailSheet(
            market: _btc,
            initialSide: false,
            initialUsd: 25,
            slipSource: 'advisor'));
    final slip = find.byType(HlOrderSlipSheet);
    expect(slip, findsOneWidget);
    expect(tester.widget<HlOrderSlipSheet>(slip).initialIsLong, isFalse);
    expect(tester.widget<HlOrderSlipSheet>(slip).initialUsd, 25);
    expect(tester.widget<HlOrderSlipSheet>(slip).source, 'advisor');
    await _unmount(tester);
  });

  testWidgets('a spot token: Buy, and Sell where one is held',
      (tester) async {
    await _pump(tester,
        size: const Size(1440, 900), dark: false, market: _hype);
    expect(find.byKey(const ValueKey('kute-desk-trade-buy')), findsOneWidget);
    expect(find.byKey(const ValueKey('kute-desk-trade-sell')), findsNothing);
    await _unmount(tester);
    await _pump(tester,
        size: const Size(1440, 900), dark: false, market: _hype, held: true);
    expect(find.byKey(const ValueKey('kute-desk-trade-sell')), findsOneWidget);
    await _unmount(tester);
  });

  testWidgets('MEDIUM and the phone keep the floating trade row',
      (tester) async {
    for (final size in const [Size(820, 1180), Size(430, 932)]) {
      await _pump(tester, size: size, dark: false, market: _btc);
      expect(find.byKey(const ValueKey('hl-desk-trades')), findsNothing);
      expect(find.byType(HlOrderSlipSheet), findsNothing);
      expect(find.byKey(const ValueKey('kute-bar-trade-invest')), findsOneWidget);
      await _unmount(tester);
    }
  });

  // THE POSITION PAGE on the desk: the window's two gutters, the chart
  // the hero, and every panel it opens at the window's right edge, the
  // right column under it and the chart keeping the rest.
  Future<void> pumpPosition(WidgetTester tester, Size size, bool dark) =>
      _pump(tester,
          size: size,
          dark: dark,
          market: _btc,
          held: true,
          home: const HlPositionDetailSheet(position: _held, market: _btc));

  Future<void> waitPanel(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('position page: Add margin and Close open at the side',
      (tester) async {
    await pumpPosition(tester, const Size(1440, 900), false);
    expect(tester.takeException(), isNull);
    final chartAtRest = tester.getRect(find.byType(HlCandleChart));
    expect(chartAtRest.left, kuteDeskGutter);
    await tester.tap(find.byKey(const ValueKey('hl-add-margin')));
    await waitPanel(tester);
    final card = tester.getRect(find.byKey(const ValueKey('kute-dialog-card')));
    expect(card.right, 1440);
    expect(card.top, 0);
    expect(card.bottom, 900);
    expect(card.width, kuteSidePanelWidth);
    expect(tester.getRect(find.byType(HlCandleChart)).right,
        lessThanOrEqualTo(1440 - kuteSidePanelWidth));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await waitPanel(tester);
    expect(find.byKey(const ValueKey('kute-dialog-card')), findsNothing);
    expect(tester.getRect(find.byType(HlCandleChart)), chartAtRest);
    await tester.tap(find.text('Close position').last);
    await waitPanel(tester);
    expect(tester.getRect(find.byKey(const ValueKey('kute-dialog-card'))).right,
        1440);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  for (final (label, size) in [
    ('1000x700', const Size(1000, 700)),
    ('1280x800', const Size(1280, 800)),
    ('1440x900', const Size(1440, 900)),
    ('1920x1080', const Size(1920, 1080)),
    ('2400x1200', const Size(2400, 1200)),
    ('820x1180', const Size(820, 1180)),
    ('430x932', const Size(430, 932)),
  ]) {
    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      testWidgets('render: position $label $mode', skip: _dir == null,
          (tester) async {
        await pumpPosition(tester, size, dark);
        expect(tester.takeException(), isNull);
        await _shoot(tester, 'hl_position_${label}_$mode');
        if (size.width < 900 ||
            !(size.width == 1440 || size.width == 1000)) {
          await _unmount(tester);
          return;
        }
        for (final (name, open) in [
          ('margin', find.byKey(const ValueKey('hl-add-margin'))),
          ('protect', find.byKey(const ValueKey('hl-position-protect'))),
          ('close', find.text('Close position').last),
          ('details', find.byKey(const ValueKey('hl-position-details'))),
        ]) {
          await tester.tap(open);
          await waitPanel(tester);
          expect(tester.takeException(), isNull);
          await _shoot(tester, 'hl_position_${label}_${mode}_$name');
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await waitPanel(tester);
        }
        // The editor: the whole window, no panel; its Short opens one.
        await tester.tap(find.byKey(const ValueKey('hl-advanced-chart')));
        await waitPanel(tester);
        await _shoot(tester, 'hl_position_${label}_${mode}_editor');
        await tester.tap(find.descendant(
            of: find.byKey(const ValueKey('hl-position-editor-trades')),
            matching: find.byKey(const ValueKey('kute-desk-trade-short'))));
        await waitPanel(tester);
        expect(tester.takeException(), isNull);
        await _shoot(tester, 'hl_position_${label}_${mode}_editor_short');
        await _unmount(tester);
      });
    }
  }

  // THE WEB'S DESK, AN OPEN POSITION (founder, 7 December 2026: "On an
  // open position this is strange, why is it not the graph just like
  // opening a stock"; and, of the market page, "when we click on postion
  // we already have open do not show it twice. Just show the ammoutn we
  // have please").
  group('web desk, a position held', () {
    setUpAll(openStartupHiveBoxes);
    setUp(() => KuteBarPane.debugWeb = true);
    tearDown(() {
      KuteBarPane.debugWeb = false;
      KuteLayout.debugWeb = false;
    });

    Finder inList(String id) => find.descendant(
        of: find.byKey(const ValueKey('hl-desk-positions')),
        matching: find.byKey(ValueKey(id)));
    final heading =
        find.byKey(const ValueKey('dollars-activity-positions-heading'));
    final empty = find.byKey(const ValueKey('dollars-activity-empty'));

    test('a market\'s position id is the one its row lists under', () {
      expect(hlMarketPositionId(_btc), 'hl-BTC');
      // A builder dex: the coin the account holds it by, never the name
      // shown.
      expect(hlMarketPositionId(_ant), 'hl-xyz:ANT');
      expect(hlMarketPositionId(_hype), 'hl-spot-HYPE');
    });

    testWidgets(
        'market page: what is held here is the row under the ticket only; '
        'alone, no "Open positions" heading, no list, no empty state',
        (tester) async {
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _ant,
          perps: const [_antShort]);
      expect(tester.takeException(), isNull);
      // The amount held, once, under the ticket.
      expect(find.byKey(const ValueKey('hl-desk-position-xyz:ANT')),
          findsOneWidget);
      expect(find.byType(HlPositionRow), findsOneWidget);
      expect(inList('hl-xyz:ANT'), findsNothing);
      expect(heading, findsNothing);
      expect(empty, findsNothing);
      final l10n = AppLocalizations.of(
          tester.element(find.byType(HlMarketDetailSheet)));
      expect(find.text(l10n.accountOpenPositions), findsNothing);
      expect(find.text(l10n.portfolioNoOpenPositions), findsNothing);
      await _unmount(tester);
    });

    testWidgets(
        'market page: the other open positions still list, this market\'s '
        'left out of them', (tester) async {
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _ant,
          perps: const [_antShort, _held]);
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('hl-desk-position-xyz:ANT')),
          findsOneWidget);
      expect(heading, findsOneWidget);
      expect(inList('hl-BTC'), findsOneWidget);
      expect(inList('hl-xyz:ANT'), findsNothing);
      expect(find.byType(HlPositionRow), findsNWidgets(2));
      await _unmount(tester);

      // The same account on Bitcoin's page: the other way round.
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _btc,
          perps: const [_antShort, _held]);
      expect(find.byKey(const ValueKey('hl-desk-position-BTC')),
          findsOneWidget);
      expect(heading, findsOneWidget);
      expect(inList('hl-xyz:ANT'), findsOneWidget);
      expect(inList('hl-BTC'), findsNothing);
      await _unmount(tester);
    });

    testWidgets(
        'market page: nothing held here, the list is the account\'s as '
        'before (its rows; nothing open at all, its empty state)',
        (tester) async {
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _ant,
          perps: const [_held]);
      expect(find.byKey(const ValueKey('hl-desk-position-xyz:ANT')),
          findsNothing);
      expect(heading, findsOneWidget);
      expect(inList('hl-BTC'), findsOneWidget);
      await _unmount(tester);

      await _pump(tester,
          size: const Size(1440, 900), dark: false, market: _ant);
      expect(heading, findsNothing);
      expect(empty, findsOneWidget);
      await _unmount(tester);
    });

    /// The chart a page draws, as its widget.
    HlCandleChart chartOf(WidgetTester tester) =>
        tester.widget<HlCandleChart>(find.byType(HlCandleChart));

    Future<void> pumpAntPosition(WidgetTester tester, Size size,
            {bool dark = false}) =>
        _pump(tester,
            size: size,
            dark: dark,
            market: _ant,
            perps: const [_antShort],
            home:
                const HlPositionDetailSheet(position: _antShort, market: _ant));

    testWidgets(
        'position page: the chart is the market page\'s own advanced chart '
        'in place, and the Advanced chart card is away', (tester) async {
      // What the market page draws in this window.
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _ant,
          perps: const [_antShort]);
      final inPlace = find.byKey(const ValueKey('hl-desk-advanced-chart'));
      expect(inPlace, findsOneWidget);
      final onMarket = chartOf(tester);
      expect(onMarket.inlineEditor, isTrue);
      await _unmount(tester);

      await pumpAntPosition(tester, const Size(1440, 900));
      expect(tester.takeException(), isNull);
      expect(inPlace, findsOneWidget);
      final onPosition = chartOf(tester);
      expect(
          find.descendant(of: inPlace, matching: find.byType(HlCandleChart)),
          findsOneWidget);
      // The same widget, built the same.
      expect(onPosition.runtimeType, onMarket.runtimeType);
      expect(onPosition.inlineEditor, onMarket.inlineEditor);
      expect(onPosition.fillHeight, onMarket.fillHeight);
      expect(onPosition.showSignals, onMarket.showSignals);
      expect(onPosition.showSummary, onMarket.showSummary);
      expect(onPosition.positionView, onMarket.positionView);
      expect(onPosition.showOwnActivity, onMarket.showOwnActivity);
      expect(onPosition.ledgerWalletId, onMarket.ledgerWalletId);
      expect(onPosition.market.wireCoin, onMarket.market.wireCoin);
      // Its own tags never open a second copy of this page.
      expect(onPosition.positionTagOpensPosition, isFalse);
      // The market page's chrome: the intervals, the type by name and
      // Indicators over the plot; no interval row under it.
      expect(find.byKey(const ValueKey('hl-chart-inline-toolbar')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-inline-type')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-inline-indicators')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-chart-edit-interval-row')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('hl-interval-row')), findsNothing);
      // The position's entry and liquidation ride the plot as the market
      // page draws them.
      final plot = tester
          .widget<HlCandlestickChart>(find.byType(HlCandlestickChart));
      expect(plot.drawingMode, isTrue);
      expect(plot.positionView, isFalse);
      expect([for (final line in plot.tradeLines) line.id],
          containsAll(<String>['position', 'liq']));
      // In the left pane, from the window's gutter, clear of the right
      // pane.
      final chart = tester.getRect(inPlace);
      expect(chart.left, kuteDeskGutter);
      final details =
          tester.getRect(find.byKey(const ValueKey('hl-position-options')));
      expect(chart.right, lessThanOrEqualTo(details.left - kuteWideGap + 0.5));
      expect(chart.bottom, lessThanOrEqualTo(900));
      // The right pane as it was, less the card that would repeat the
      // chart.
      expect(find.byKey(const ValueKey('hl-advanced-chart')), findsNothing);
      expect(find.byKey(const ValueKey('hl-position-details')), findsOneWidget);
      expect(find.byKey(const ValueKey('hl-position-protect')), findsOneWidget);
      expect(find.byKey(const ValueKey('hl-position-margin')), findsOneWidget);
      expect(find.byKey(const ValueKey('hl-position-price')), findsOneWidget);
      expect(find.text('Close position'), findsWidgets);
      await _unmount(tester);
    });

    testWidgets(
        'position page: the chart in place at every desk width, nothing '
        'overflowing', (tester) async {
      for (final size in const [
        Size(1100, 760),
        Size(1280, 800),
        Size(1920, 1080),
        Size(2400, 1200),
      ]) {
        await pumpAntPosition(tester, size);
        expect(tester.takeException(), isNull, reason: '$size');
        final inPlace = find.byKey(const ValueKey('hl-desk-advanced-chart'));
        expect(inPlace, findsOneWidget, reason: '$size');
        expect(find.byKey(const ValueKey('hl-advanced-chart')), findsNothing,
            reason: '$size');
        final chart = tester.getRect(inPlace);
        expect(chart.left, kuteDeskGutter, reason: '$size');
        expect(
            chart.right,
            lessThan(tester
                .getRect(find.byKey(const ValueKey('hl-position-options')))
                .left),
            reason: '$size');
        await _unmount(tester);
      }
    });

    testWidgets(
        'position page: a panel at the side keeps the same chart, reflowed',
        (tester) async {
      await pumpAntPosition(tester, const Size(1440, 900));
      final inPlace = find.byKey(const ValueKey('hl-desk-advanced-chart'));
      final atRest = tester.getRect(inPlace);
      await tester.tap(find.byKey(const ValueKey('hl-position-details')));
      await waitPanel(tester);
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('kute-dialog-card')), findsOneWidget);
      expect(inPlace, findsOneWidget);
      expect(chartOf(tester).inlineEditor, isTrue);
      expect(tester.getRect(inPlace).right,
          lessThanOrEqualTo(1440 - kuteSidePanelWidth));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await waitPanel(tester);
      expect(tester.getRect(inPlace), atRest);
      await _unmount(tester);
    });

    testWidgets(
        'position page: a phone, MEDIUM and a browser too narrow for the '
        'desk keep the reading chart and the Advanced chart card',
        (tester) async {
      for (final (size, web) in const [
        (Size(430, 932), false),
        (Size(820, 1180), false),
        // A browser's EXPANDED under the desk's width: the market page is
        // MEDIUM there, its reading chart.
        (Size(1000, 760), true),
      ]) {
        KuteLayout.debugWeb = web;
        await pumpAntPosition(tester, size);
        expect(tester.takeException(), isNull, reason: '$size');
        expect(find.byKey(const ValueKey('hl-desk-advanced-chart')),
            findsNothing,
            reason: '$size');
        expect(chartOf(tester).inlineEditor, isFalse, reason: '$size');
        expect(chartOf(tester).positionView, isTrue, reason: '$size');
        expect(find.byKey(const ValueKey('hl-interval-row')), findsOneWidget,
            reason: '$size');
        expect(find.byKey(const ValueKey('hl-advanced-chart')), findsOneWidget,
            reason: '$size');
        await _unmount(tester);
        KuteLayout.debugWeb = false;
      }
    });

    testWidgets(
        'position page: off the web (a native wide window) the reading '
        'chart and the card stay, as its market page keeps its reading chart',
        (tester) async {
      KuteBarPane.debugWeb = false;
      await _pump(tester,
          size: const Size(1440, 900),
          dark: false,
          market: _ant,
          perps: const [_antShort]);
      expect(chartOf(tester).inlineEditor, isFalse);
      await _unmount(tester);
      await pumpAntPosition(tester, const Size(1440, 900));
      expect(find.byKey(const ValueKey('hl-desk-advanced-chart')), findsNothing);
      expect(chartOf(tester).inlineEditor, isFalse);
      expect(find.byKey(const ValueKey('hl-interval-row')), findsOneWidget);
      expect(find.byKey(const ValueKey('hl-advanced-chart')), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets(
        'one decision for both pages: a browser\'s desk on the spending '
        'wallet, never a Ledger or send mode', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1440, 900);
      addTearDown(tester.view.reset);
      late BuildContext at;
      await tester.pumpWidget(MaterialApp(
          home: Builder(builder: (context) {
        at = context;
        return const SizedBox.shrink();
      })));
      expect(hlDeskChartIsInPlace(at), isTrue);
      expect(hlDeskChartIsInPlace(at, ledgerWalletId: 'ledger-1'), isFalse);
      expect(hlDeskChartIsInPlace(at, sendMode: true), isFalse);
      KuteBarPane.debugWeb = false;
      expect(hlDeskChartIsInPlace(at), isFalse);
    });

    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      testWidgets('render: web desk 1440x900 ANT short, market page $mode',
          skip: _dir == null, (tester) async {
        await _pump(tester,
            size: const Size(1440, 900),
            dark: dark,
            market: _ant,
            perps: const [_antShort]);
        await _shoot(tester, 'webdesk_1440x900_ant_market_held_alone_$mode');
        await _unmount(tester);
        await _pump(tester,
            size: const Size(1440, 900),
            dark: dark,
            market: _ant,
            perps: const [_antShort, _held]);
        await _shoot(tester, 'webdesk_1440x900_ant_market_held_others_$mode');
        await _unmount(tester);
      });
      testWidgets('render: web desk 1440x900 ANT short, position page $mode',
          skip: _dir == null, (tester) async {
        await pumpAntPosition(tester, const Size(1440, 900), dark: dark);
        await _shoot(tester, 'webdesk_1440x900_ant_position_$mode');
        await _unmount(tester);
      });
    }
  });

  // THE POINTER KIND DECIDES (founder, 25 November 2026: a plain mouse
  // drag drew a grey measuring box): a plain drag pans with any pointer,
  // the measuring box comes only from a Shift-drag with a mouse, hovering
  // a mouse shows the crosshair, and the wheel zooms the chart instead of
  // scrolling the page.
  Finder measureBox() => find.byWidgetPredicate((w) =>
      w is CustomPaint && w.painter is KuteChartDrawingsPainter);

  Future<Offset> chartCentre(WidgetTester tester) async {
    await _pump(tester,
        size: const Size(1440, 900), dark: false, market: _btc);
    return tester.getCenter(find.byType(HlCandlestickChart).first) -
        const Offset(60, 40);
  }

  for (final kind in [PointerDeviceKind.mouse, PointerDeviceKind.touch]) {
    testWidgets('a plain ${kind.name} drag pans, never measures',
        (tester) async {
      final at = await chartCentre(tester);
      final g = await tester.startGesture(at, kind: kind);
      for (var i = 0; i < 8; i++) {
        await g.moveBy(const Offset(-20, 6));
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(measureBox(), findsNothing);
      await g.up();
      await tester.pump();
      expect(measureBox(), findsNothing);
      expect(tester.takeException(), isNull);
      await _unmount(tester);
    });
  }

  testWidgets('a Shift-drag with a mouse measures, gone on release',
      (tester) async {
    final at = await chartCentre(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    final g = await tester.startGesture(at, kind: PointerDeviceKind.mouse);
    for (var i = 0; i < 8; i++) {
      await g.moveBy(const Offset(-20, 6));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(measureBox(), findsOneWidget);
    await g.up();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(measureBox(), findsNothing);
    await _unmount(tester);
  });

  testWidgets('a Shift-drag with a finger is a plain drag', (tester) async {
    final at = await chartCentre(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    final g = await tester.startGesture(at, kind: PointerDeviceKind.touch);
    for (var i = 0; i < 8; i++) {
      await g.moveBy(const Offset(-20, 6));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(measureBox(), findsNothing);
    await g.up();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    await _unmount(tester);
  });

  testWidgets('hovering a mouse shows the crosshair; leaving hides it',
      (tester) async {
    final at = await chartCentre(tester);
    expect(find.byType(KuteScrubCard), findsNothing);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: at);
    await mouse.moveTo(at + const Offset(10, 0));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(KuteScrubCard), findsOneWidget);
    await mouse.moveTo(const Offset(1430, 890));
    // The crosshair fades out (120ms) and leaves the tree.
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(KuteScrubCard), findsNothing);
    await mouse.removePointer();
    await _unmount(tester);
  });

  testWidgets('the wheel over the chart zooms; the page does not scroll',
      (tester) async {
    final at = await chartCentre(tester);
    final scrollable = tester.state<ScrollableState>(find
        .ancestor(
            of: find.byType(HlCandlestickChart).first,
            matching: find.byType(Scrollable))
        .first);
    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    await tester.sendEventToBinding(mouse.hover(at));
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 120)));
    await tester.pump(const Duration(milliseconds: 200));
    expect(scrollable.position.pixels, 0);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  // "Data here seems too compressed" (founder, 25 November 2026): no stat
  // label is ever cut on the wide page.
  for (final size in const [Size(1440, 900), Size(1180, 820), Size(1000, 700)]) {
    testWidgets('no stat label cut at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
      await _pump(tester, size: size, dark: false, market: _btc, held: true);
      final tiles = find.byKey(const ValueKey('hl-desk-stats'));
      expect(tiles, findsOneWidget);
      final texts = find.descendant(of: tiles, matching: find.byType(RichText));
      expect(texts, findsWidgets);
      for (final e in texts.evaluate()) {
        final p = e.renderObject! as RenderParagraph;
        expect(p.didExceedMaxLines, isFalse,
            reason: (p.text as TextSpan).toPlainText());
      }
      await _unmount(tester);
    });
  }

  // THE ADVANCED CHART EDITOR on a laptop (founder, 25 November 2026:
  // "even now it looks bad"): the whole window, the interval pills in the
  // header, a roomy rail with tooltips, no tap hint for a mouse, a real
  // price scale; keys: Escape, Delete, Cmd/Ctrl+Z.
  Future<void> openEditor(WidgetTester tester, Size size, bool dark) async {
    await _pump(tester, size: size, dark: dark, market: _btc, held: true);
    await tester.tap(find.byKey(const ValueKey('hl-advanced-chart')));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final tape = hlEditCandles(count: 160);
    final container = ProviderScope.containerOf(
        tester.element(find.byType(HlMarketDetailSheet)));
    // The drawings load from Hive first (real IO): let it finish.
    container.read(hlChartDrawingsProvider(hlChartDrawingMarketKey(_btc)));
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump();
    }
    {
      container
        .read(hlChartDrawingsProvider(hlChartDrawingMarketKey(_btc)).notifier)
        .add(ChartDrawing(
          id: 'trend-1',
          tool: ChartDrawingTool.trendline,
          points: [
            ChartDrawingPoint(
                timeMs: tape[95].openTime.millisecondsSinceEpoch,
                price: tape[95].low),
            ChartDrawingPoint(
                timeMs: tape[150].openTime.millisecondsSinceEpoch,
                price: tape[150].high),
          ],
        ));
    }
    // Until the drawing is in (the add waits on that load too).
    for (var i = 0;
        i < 60 &&
            container
                .read(hlChartDrawingsProvider(hlChartDrawingMarketKey(_btc)))
                .isEmpty;
        i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the editor on EXPANDED: whole window, pills, keys',
      (tester) async {
    await openEditor(tester, const Size(1440, 900), false);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('hl-chart-edit-top-bar-wide')),
        findsOneWidget);
    expect(find.byKey(const ValueKey('hl-chart-edit-interval-row')),
        findsOneWidget);
    final rail = tester.getRect(find.byKey(const ValueKey('hl-chart-tool-rail')));
    expect(rail.width, 52);
    expect(rail.left, lessThan(40));
    // The editor opens with no panel; its Long opens one beside the
    // chart, Escape closes it; the volume in a pane of its own.
    expect(find.byKey(const ValueKey('hl-ticket-pane')), findsNothing);
    expect(find.byKey(const ValueKey('hl-chart-volume-pane')), findsOneWidget);
    final editorTrades = find.byKey(const ValueKey('hl-editor-trades'));
    expect(editorTrades, findsOneWidget);
    await tester.tap(find.descendant(
        of: editorTrades,
        matching: find.byKey(const ValueKey('kute-desk-trade-long'))));
    await settle(tester);
    expect(find.byKey(const ValueKey('hl-ticket-pane')), findsOneWidget);
    expect(tester.getRect(find.byKey(const ValueKey('hl-ticket-pane'))).right,
        1440);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(tester);
    expect(find.byKey(const ValueKey('hl-ticket-pane')), findsNothing);
    expect(find.byKey(const ValueKey('hl-chart-edit-top-bar-wide')),
        findsOneWidget);
    // The hint never shows below the window's bottom edge.
    final hint = find.byKey(const ValueKey('hl-chart-edit-hint'));
    if (hint.evaluate().isNotEmpty) {
      expect(tester.getRect(hint).bottom, lessThanOrEqualTo(900));
    }
    // Arm a tool, Escape puts it down.
    await tester.tap(find.byKey(const ValueKey('hl-chart-rail-trendline')));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    // Cmd+Z undoes the drawing added, Shift+Cmd+Z brings it back.
    final container = ProviderScope.containerOf(
        tester.element(find.byType(HlMarketDetailSheet)));
    List<ChartDrawing> drawings() => container
        .read(hlChartDrawingsProvider(hlChartDrawingMarketKey(_btc)));
    expect(drawings(), hasLength(1));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pump();
    expect(drawings(), isEmpty);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pump();
    expect(drawings(), hasLength(1));
    // Delete removes the selected drawing (the toolbar's Delete).
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  for (final (label, size) in [
    ('1000x700', const Size(1000, 700)),
    ('1280x800', const Size(1280, 800)),
    ('1440x900', const Size(1440, 900)),
    ('1920x1080', const Size(1920, 1080)),
    ('2400x1200', const Size(2400, 1200)),
  ]) {
    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      testWidgets('render: editor $label $mode', skip: _dir == null,
          (tester) async {
        await openEditor(tester, size, dark);
        expect(tester.takeException(), isNull);
        expect(find.byKey(const ValueKey('hl-ticket-pane')), findsNothing);
        await _shoot(tester, 'hl_editor_${label}_${mode}_closed');
        // Short, from the header.
        await tester.tap(find.descendant(
            of: find.byKey(const ValueKey('hl-editor-trades')),
            matching: find.byKey(const ValueKey('kute-desk-trade-short'))));
        await settle(tester);
        expect(tester.takeException(), isNull);
        await _shoot(tester, 'hl_editor_${label}_${mode}_panel');
        await _unmount(tester);
      });
    }
  }

  for (final (label, size) in [
    ('1000x700', const Size(1000, 700)),
    ('1280x800', const Size(1280, 800)),
    ('1440x900', const Size(1440, 900)),
    ('1920x1080', const Size(1920, 1080)),
    ('2400x1200', const Size(2400, 1200)),
    ('820x1180', const Size(820, 1180)),
    ('430x932', const Size(430, 932)),
  ]) {
    for (final dark in [false, true]) {
      for (final (kind, market, held) in [
        ('perp', _btc, false),
        ('perp_held', _btc, true),
        ('spot', _hype, false),
        ('spot_held', _hype, true),
        ('nobook', _btc, false),
      ]) {
        final mode = dark ? 'dark' : 'light';
        testWidgets('render: $label $mode $kind', skip: _dir == null,
            (tester) async {
          await _pump(tester,
              size: size,
              dark: dark,
              market: market,
              held: held,
              noBook: kind == 'nobook');
          expect(tester.takeException(), isNull);
          await _shoot(tester, 'hl_market_${label}_${mode}_$kind');
          // EXPANDED: the panel open on each side.
          final trades = find.byKey(const ValueKey('hl-desk-trades'));
          if (trades.evaluate().isNotEmpty) {
            for (final side in ['long', 'short', 'buy', 'sell']) {
              final b = find.descendant(
                  of: trades,
                  matching: find.byKey(ValueKey('kute-desk-trade-$side')));
              if (b.evaluate().isEmpty) continue;
              await tester.tap(b);
              await settle(tester);
              expect(tester.takeException(), isNull);
              await _shoot(tester, 'hl_market_${label}_${mode}_${kind}_$side');
              await tester.sendKeyEvent(LogicalKeyboardKey.escape);
              await settle(tester);
            }
          }
          // EXPANDED: the area under the chart (stats, book, trades),
          // scrolled down.
          final about = find.byKey(const ValueKey('hl-about-in-place'));
          if (about.evaluate().isNotEmpty) {
            final scrollable = tester.state<ScrollableState>(find
                .ancestor(of: about, matching: find.byType(Scrollable))
                .first);
            scrollable.position
                .jumpTo(scrollable.position.maxScrollExtent);
            await tester.pump(const Duration(milliseconds: 300));
            expect(tester.takeException(), isNull);
            await _shoot(tester, 'hl_market_${label}_${mode}_${kind}_below');
          }
          await _unmount(tester);
        });
      }
    }
  }
}
