// On demand: the open position cards with a LONG market name (founder, 8
// December 2026, the "Open positions" column on a laptop, a 398 px desk
// card of "Tesla and SpaceX merger officially announced by December 31,
// 2027" whose name stood six lines tall beside the line and the figures:
// "when the text is big please make the card look better this is awful").
// The desk card and the lone card (position_rows.dart) at 340, 400, 520
// and 800 logical pixels, and the lone card on a 375 pt phone, each with:
// the long name, a short one, a short name over a long line, an Investing
// position, a waiting Predictions order and a bet on its way with the
// long name. Light and dark.
//
//   CARD_LONG_NAME_RENDER=<dir> flutter test \
//     test/render/position_card_long_name_render_test.dart
//
// Without the variable every render is skipped.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:kute/providers/placing_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolymarketPosition;
import 'package:kute/providers/polymarket_card_spark_provider.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/portfolio/components/position_rows.dart';
import 'package:kute/services/hyperliquid/hl_sparkline_cache.dart'
    show HlSparkline;

import '../helpers/portfolio_overrides.dart';
import 'desk_full_support.dart' show deskFullAssets, deskFullTheme;

final String? _dir = Platform.environment['CARD_LONG_NAME_RENDER'];
final _shot = GlobalKey();

const _long =
    'Tesla and SpaceX merger officially announced by December 31, 2027';

class _Prices extends LivePriceNotifier {
  @override
  LivePriceState build() => const LivePriceState();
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
  HlSparkline? build(String wire) => const HlSparkline(
      closes: [90, 92, 91, 95, 94, 97, 96, 99, 98, 101, 99, 103], day: 0);
}

class _Week extends PolyCardSparkNotifier {
  @override
  List<PolymarketPricePoint>? build(({String tokenId, String interval}) arg) {
    final now = DateTime.now();
    const walk = [0.52, 0.5, 0.53, 0.51, 0.49, 0.5, 0.47, 0.48];
    return [
      for (var i = 0; i < walk.length; i++)
        PolymarketPricePoint(
            timestamp: now.subtract(Duration(days: walk.length - i)),
            price: walk[i]),
    ];
  }
}

PolymarketPosition _position(String question, String token,
        {double size = 20, double avg = 0.5, double price = 0.478}) =>
    PolymarketPosition(
        marketId: 'm-$token',
        marketQuestion: question,
        outcome: 'Yes',
        size: size,
        avgPrice: avg,
        currentPrice: price,
        pnl: 0,
        pnlPercent: 0,
        isResolved: false,
        tokenId: token);

const _btc = HlPerpPosition(
    coin: 'BTC',
    szi: 0.00012,
    entryPx: 90120,
    positionValue: 11.22,
    unrealizedPnl: 0.4,
    returnOnEquity: 0.04,
    liquidationPx: null,
    marginUsed: 10.82,
    leverageType: 'cross',
    leverageValue: 3,
    maxLeverage: 40);

const _nvda = HlPerpPosition(
    coin: 'xyz:NVDA',
    szi: -3,
    entryPx: 182.4,
    positionValue: 558.3,
    unrealizedPnl: -11.1,
    returnOnEquity: -0.02,
    liquidationPx: 360,
    marginUsed: 547.2,
    leverageType: 'isolated',
    leverageValue: 1,
    maxLeverage: 10);

final _nvdaMarket = HlMarket(
    coin: 'NVDA',
    wireCoin: 'xyz:NVDA',
    assetId: 1,
    kind: HlMarketKind.perp,
    szDecimals: 3,
    maxLeverage: 10,
    onlyIsolated: true,
    markPx: 186.1,
    midPx: 186.1,
    prevDayPx: 180,
    dayNtlVlm: 1e6,
    category: 'stocks',
    dex: 'xyz',
    isHip3: true);

/// A waiting Predictions order as waiting_order_cards.dart draws it: the
/// position row with the order's amount over "Waiting" and its bar and
/// "Now …" line as the facts.
Widget _waiting(BuildContext context) => PortfolioPositionRow(
      leading: portfolioPolyImage(_long, null),
      title: _long,
      subtitle: 'Buy Yes · at 42¢ or less',
      value: r'$4.20',
      detail: 'Waiting',
      facts: (width) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          PortfolioChanceBar(chance: 0.47, entry: 0.42, width: width),
          const SizedBox(height: 6),
          Text('Now 47¢ · fills at 42¢', style: portfolioRowSubStyle(context)),
        ],
      ),
      onTap: () {},
    );

List<Widget> _cards(BuildContext context) => [
      PolyPositionRow(position: _position(_long, 'tesla')),
      PolyPositionRow(position: _position('Fed rate cut in December', 'fed')),
      PolyPositionRow(
          position: _position(
              'Will Bitcoin reach \$150,000 before the end of December 2026?',
              'btc150',
              size: 1200,
              avg: 0.2,
              price: 0.31)),
      const HlPositionRow(position: _nvda),
      const HlPositionRow(position: _btc),
      _waiting(context),
      PlacingBetRow(
          bet: PlacingBet(
              placementId: 'p1',
              tokenId: 'tesla-placing',
              marketQuestion: _long,
              outcomeName: 'Yes',
              amount: 10,
              shares: 20,
              avgPrice: 0.5,
              startedAt: DateTime(2026, 12, 8),
              stepLabel: 'Placing'),
          onTap: () {}),
    ];

Future<void> _pump(WidgetTester tester,
    {required PortfolioRowLayout layout,
    required double width,
    required double scale,
    required bool dark}) async {
  final view = Size(width + 48, 2600);
  tester.view.physicalSize = view;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...portfolioOverrides(),
      livePriceProvider.overrideWith(_Prices.new),
      hyperliquidLiveMidProvider('BTC').overrideWith((_) => null),
      hyperliquidLiveMidProvider('xyz:NVDA').overrideWith((_) => null),
      hyperliquidPerpMarketsProvider.overrideWith((_) async => [_nvdaMarket]),
      hyperliquidSpotMarketsProvider.overrideWith((_) async => <HlMarket>[]),
      hyperliquidSparklineProvider.overrideWith(_Spark.new),
      polyCardSparkProvider.overrideWith(_Week.new),
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: false,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          balancePrivacy: 0))),
    ],
    child: ScreenUtilInit(
      // One design pixel is [scale] logical pixels: 1 from MEDIUM up
      // (kute_layout.dart), the screen over 430 on a phone.
      designSize: Size(view.width / scale, view.height / scale),
      builder: (_, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: deskFullTheme(dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: RepaintBoundary(
              key: _shot,
              child: Builder(
                builder: (context) => ColoredBox(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: SizedBox(
                      width: width,
                      child: PortfolioRowLayoutScope(
                        layout: layout,
                        holdings: true,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final (i, card) in _cards(context).indexed) ...[
                              if (i > 0)
                                const SizedBox(height: kPortfolioDeskCardGap),
                              card,
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ));
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shoot(WidgetTester tester, String name) async {
  debugDisableShadows = false;
  for (final o in tester.allRenderObjects) {
    o.markNeedsPaint();
  }
  await tester.pump();
  await tester.runAsync(() async {
    final boundary =
        _shot.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory(_dir!).createSync(recursive: true);
    File('$_dir/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
  debugDisableShadows = true;
  await tester.pump();
}

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  // The layout, the card's width, and what one design pixel is.
  const shots = <(String, PortfolioRowLayout, double, double)>[
    ('desk_340', PortfolioRowLayout.desk, 340, 1),
    ('desk_400', PortfolioRowLayout.desk, 398, 1),
    ('desk_520', PortfolioRowLayout.desk, 520, 1),
    ('desk_800', PortfolioRowLayout.desk, 800, 1),
    ('lone_phone375', PortfolioRowLayout.lone, 343, 375 / 430),
    ('lone_340', PortfolioRowLayout.lone, 340, 1),
    ('lone_400', PortfolioRowLayout.lone, 398, 1),
    ('lone_520', PortfolioRowLayout.lone, 520, 1),
    ('lone_800', PortfolioRowLayout.lone, 800, 1),
  ];
  for (final (name, layout, width, scale) in shots) {
    for (final dark in [false, true]) {
      final shot = '${name}_${dark ? 'dark' : 'light'}';
      testWidgets('render: $shot', skip: _dir == null, (tester) async {
        await deskFullAssets(tester, clips: const []);
        await _pump(tester,
            layout: layout, width: width, scale: scale, dark: dark);
        expect(tester.takeException(), isNull);
        await _shoot(tester, shot);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 3));
      });
    }
  }
}
