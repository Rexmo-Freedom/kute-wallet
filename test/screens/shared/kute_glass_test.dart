import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/kute_glass.dart';
import 'package:kute/screens/shared/custom_keypad.dart';
import 'package:kute/services/device_performance.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

Future<void> _show(WidgetTester tester, Widget child,
    {TargetPlatform platform = TargetPlatform.android,
    bool dark = false,
    bool highContrast = false}) async {
  final colors = dark ? AppColorsExtension.dark() : AppColorsExtension.light();
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, __) => MaterialApp(
      theme: ThemeData(
          platform: platform,
          brightness: dark ? Brightness.dark : Brightness.light,
          extensions: [colors]),
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(highContrast: highContrast),
          child: Scaffold(
            backgroundColor: colors.background,
            body: Center(child: SizedBox(width: 350, child: child)),
          ),
        ),
      ),
    ),
  ));
  await tester.pump(const Duration(milliseconds: 200));
}

void main() {
  for (final chromed in [true, false]) {
    testWidgets('Keypad keeps taps and skips per-digit blur (glass $chromed)',
        (tester) async {
      final keys = <String>[];
      await _show(
          tester,
          CustomKeypad(
            chromed: chromed,
            onDigitPressed: keys.add,
            onBackspacePressed: () => keys.add('delete'),
          ));
      expect(find.byType(KuteGlass), findsNWidgets(chromed ? 10 : 0));
      expect(find.byType(AdaptiveGlass), findsNothing);
      expect(find.byType(BackdropFilter), findsNothing);
      await tester.tap(find.text('7'));
      await tester.tap(find.text('0'));
      await tester.tap(find.byIcon(Icons.backspace_rounded));
      await tester.pumpAndSettle();
      expect(keys, ['7', '0', 'delete']);
    });
  }

  for (final (platform, lite, quality) in [
    (TargetPlatform.iOS, false, GlassQuality.premium),
    (TargetPlatform.android, false, GlassQuality.standard),
    (TargetPlatform.macOS, false, GlassQuality.standard),
    (TargetPlatform.android, true, GlassQuality.minimal),
  ]) {
    testWidgets('No shadow or glow at $quality on $platform', (tester) async {
      final previous = DevicePerformance.debugOverride;
      DevicePerformance.debugOverride = lite;
      addTearDown(() => DevicePerformance.debugOverride = previous);
      var tapped = 0;
      await _show(
        tester,
        AppButton(text: 'Continue', height: 54, onPressed: () => tapped++),
        platform: platform,
        dark: lite,
      );
      final glass = tester.widget<AdaptiveGlass>(find.byType(AdaptiveGlass));
      expect(glass.quality, quality);
      expect(glass.settings.effectiveShadow, isEmpty);
      expect(glass.settings.glowIntensity, 0);
      expect(tester.getSize(find.byType(KuteGlass)), const Size(350, 54));
      await tester.tap(find.text('Continue'));
      expect(tapped, 1);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
      'High contrast keeps the color and footprint without translucency',
      (tester) async {
    const tint = Color(0xFF173349);
    await _show(
        tester, const AppButton(text: 'Confirm', color: tint, height: 52),
        highContrast: true);
    expect(find.byType(AdaptiveGlass), findsNothing);
    final decoration = tester
        .widget<DecoratedBox>(find
            .descendant(
                of: find.byType(KuteGlass), matching: find.byType(DecoratedBox))
            .first)
        .decoration as BoxDecoration;
    expect(decoration.color, tint);
    expect(tester.getSize(find.byType(KuteGlass)), const Size(350, 52));
    expect(
        tester.widget<Text>(find.text('Confirm')).style?.color, Colors.white);
  });

  testWidgets('Busy and unavailable actions remain inert', (tester) async {
    var taps = 0;
    await _show(
        tester,
        Column(mainAxisSize: MainAxisSize.min, children: [
          AppButton(
              text: 'Save',
              isLoading: true,
              loadingLabel: 'Saving',
              onPressed: () => taps++),
          const AppButton(
              text: 'Unavailable', variant: AppButtonVariant.secondary),
        ]));
    expect(find.byType(KuteGlass), findsNWidgets(2));
    await tester.tap(find.text('Saving'));
    await tester.tap(find.text('Unavailable'));
    expect(taps, 0);
    expect(tester.takeException(), isNull);
  });
}
