import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/app_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/screens/analytics/exposure_preview.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/services/exposure_example.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/theme/app_theme.dart';

import '../../helpers/hl_chart_edit_harness.dart';
import '../../helpers/shell_bar_harness.dart';
import '../hyperliquid/hl_trending_strip_fixture.dart';

const _link =
    'http://localhost:5173/?kute=exposure-v2#/learn/exposure?asset=NATGAS&marginCents=2000&leverage=5';
final _example = ExposureExample.parse(Uri.parse(Uri.parse(_link).fragment))!;
final _gas = hlFixtureMarket('NATGAS', dex: 'xyz', category: 'commodities');

class _Policy extends Fake
    with ChangeNotifier
    implements RuntimeCapabilitiesService {
  @override
  CapabilityDecision decision(String id) => CapabilityDecision(
      allowed: id != 'trading.advanced',
      reason: id == 'trading.advanced' ? 'disabled' : 'allowed');
  @override
  bool allows(String id) => decision(id).allowed;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {}
  @override
  int offeredLeverage(int venueMax) => 1;
  @override
  int? get maxLeverage => 1;
}

Future<void> _pump(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() {
    Hive.init(Directory.systemTemp.createTempSync('hl-example-').path);
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  setUp(() {
    RuntimeCapabilitiesService.debugInstance = _Policy();
    addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
  });

  testWidgets(
      'MCP URL opens from splash, never guesses another market or a spot pair',
      (tester) async {
    tester.binding.platformDispatcher.defaultRouteNameTestValue =
        Uri.parse(_link).fragment;
    addTearDown(
        tester.binding.platformDispatcher.clearDefaultRouteNameTestValue);
    final router =
        AppRouter.createRouter('/splash', sessionLocked: () => false);
    addTearDown(router.dispose);
    final ready = Completer<List<HlMarket>>();
    var retries = 0;
    await tester.pumpWidget(ProviderScope(
        overrides: [
          sessionUnlockedProvider.overrideWithValue(true),
          hyperliquidPerpMarketsProvider.overrideWith((ref) async {
            if (retries++ == 0) return ready.future;
            return [_gas, _gas];
          }),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          theme: ThemeData(extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) {
            ScreenUtil.init(context, designSize: MediaQuery.sizeOf(context));
            return child!;
          },
        )));
    await _pump(tester);
    expect(find.byType(ExposurePreview), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    ready.complete([
      hlFixtureMarket('NATGAS', dex: 'other'),
      hlFixtureMarket('NATGAS', wire: 'xyz:NATGAS', spot: true),
    ]);
    await _pump(tester);
    expect(find.text('This market is unavailable.'), findsOneWidget);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    await tester.tap(find.byType(TextButton));
    await _pump(tester);
    expect(retries, 2);
    expect(find.text('This market is unavailable.'), findsOneWidget);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final width in [390.0, 768.0, 1440.0]) {
    testWidgets(
        'one blocked example slip over the chart, unlock and close, width $width',
        (tester) async {
      KuteLayout.debugWeb = KuteBarPane.debugWeb = true;
      addTearDown(() => KuteLayout.debugWeb = KuteBarPane.debugWeb = false);
      var closes = 0;
      var requests = 0;
      final unlocked = StateProvider((ref) => false);
      await pumpHlEditSheet(tester,
          width: width,
          appBuilder: shellBarBuilder,
          market: _gas,
          wrap: (_) => ProviderScope(
                overrides: [
                  sessionUnlockedProvider
                      .overrideWith((ref) => ref.watch(unlocked)),
                  hyperliquidPerpMarketsProvider.overrideWith((_) async {
                    requests++;
                    return [_gas];
                  }),
                ],
                child: KuteFormColumn(
                    child: ExposurePreview(
                        example: _example, onClose: () => closes++)),
              ));
      final container = ProviderScope.containerOf(
          tester.element(find.byType(ExposurePreview)),
          listen: false);
      expect(requests, 0);
      expect(find.byType(HlOrderSlipSheet), findsNothing);
      container.read(unlocked.notifier).state = true;
      await _pump(tester);
      final market = tester.widget<HlMarketDetailSheet>(
          find.byType(HlMarketDetailSheet, skipOffstage: false));
      expect(market.market.wireCoin, 'xyz:NATGAS');
      expect(market.initialUsd, isNull);
      expect(market.initialSide, isNull);
      expect(
          find.byType(HlOrderSlipSheet, skipOffstage: false), findsOneWidget);
      final slip =
          tester.widget<HlOrderSlipSheet>(find.byType(HlOrderSlipSheet));
      expect(slip.example?.marginCents, 2000);
      expect(slip.example?.leverage, 5);
      expect(slip.initialUsd, isNull);
      expect(
          tester
              .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
              .amountText,
          '20');
      final multiplier = tester.widget<AmountActionChip>(
          find.byKey(const ValueKey('hl-example-leverage')));
      expect(multiplier.onTap, isNull);
      expect(multiplier.icon, Icons.lock_outline_rounded);
      expect(multiplier.label, '5×');
      expect(find.textContaining("Leverage isn't available right now."),
          findsOneWidget);
      expect(slip.market.wireCoin, 'xyz:NATGAS');
      expect(tester.takeException(), isNull);
      expect(find.text('Done'), findsOneWidget);
      if (width == 768) {
        container.read(unlocked.notifier).state = false;
        await tester.pump();
        Navigator.of(tester.element(find.byType(HlOrderSlipSheet))).pop();
        await _pump(tester);
        expect(closes, 0);
        container.read(unlocked.notifier).state = true;
      } else {
        await tester.tap(find.text('Done'));
      }
      await _pump(tester);
      expect(closes, 1);
      expect(find.byType(HlOrderSlipSheet), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 6));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('generic examples do not load a market', (tester) async {
    var closed = false;
    await pumpHlEditSheet(tester,
        wrap: (_) => ProviderScope(
              overrides: [
                sessionUnlockedProvider.overrideWithValue(true),
                hyperliquidPerpMarketsProvider
                    .overrideWith((_) async => fail('no market')),
              ],
              child: ExposurePreview(
                example: const ExposureExample(
                    asset: 'GENERIC', marginCents: 500, leverage: 1),
                onClose: () => closed = true,
              ),
            ));
    expect(find.byType(HlMarketDetailSheet), findsNothing);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(find.byType(TextButton), findsNothing);
    await tester.tap(find.byType(KuteCloseButton));
    expect(closed, isTrue);
    expect(tester.takeException(), isNull);
  });
}
