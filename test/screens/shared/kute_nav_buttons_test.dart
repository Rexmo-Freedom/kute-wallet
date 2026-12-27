// Plain back and close glyphs share the same target, press animation,
// accessibility labels and header alignment. Test their appearance on
// neutral pages, tinted sheets and alongside filled video controls.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/side_tint_palette.dart';
import 'package:kute/theme/app_theme.dart';

Future<void> _pump(WidgetTester tester, Widget child,
    {bool dark = false, bool reduceMotion = false}) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, __) => MaterialApp(
      theme: dark ? buildDarkTheme() : buildLightTheme(),
      home: MediaQuery(
        data: MediaQueryData(
            size: const Size(430, 932), disableAnimations: reduceMotion),
        child: Scaffold(body: Center(child: child)),
      ),
    ),
  ));
}

Finder _face(Finder button) => find.descendant(
    of: button,
    matching: find.byWidgetPredicate(
        (w) => w is AnimatedContainer && w.decoration is ShapeDecoration));

ShapeDecoration _decoration(WidgetTester tester, Finder button) =>
    tester.widget<AnimatedContainer>(_face(button)).decoration
        as ShapeDecoration;

Color _fill(WidgetTester tester, Finder button) =>
    _decoration(tester, button).color!;

KuteNavGlyphPainter _glyph(WidgetTester tester, Finder button) => tester
    .widget<CustomPaint>(find.descendant(
        of: button,
        matching: find.byWidgetPredicate(
            (w) => w is CustomPaint && w.painter is KuteNavGlyphPainter)))
    .painter as KuteNavGlyphPainter;

double _scale(WidgetTester tester, Finder button) => tester
    .widget<AnimatedScale>(
        find.descendant(of: button, matching: find.byType(AnimatedScale)))
    .scale;

void main() {
  testWidgets(
      'close and back: a 40 face, a 44 target, the thin drawn X and '
      'chevron in the ink, read out as Close and Back', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(
        tester,
        Row(mainAxisSize: MainAxisSize.min, children: [
          KuteCloseButton(onPressed: () {}),
          KuteCircleBackButton(onPressed: () {}),
        ]));
    final close = find.byType(KuteCloseButton);
    final back = find.byType(KuteCircleBackButton);
    expect(tester.getSize(close), const Size(44, 44));
    expect(tester.getSize(back), const Size(44, 44));
    expect(tester.getSize(_face(close)), const Size(40, 40));
    expect(tester.getSize(_face(back)), const Size(40, 40));
    final c = AppColorsExtension.light();
    expect(_glyph(tester, close).glyph, KuteNavGlyph.close);
    expect(_glyph(tester, back).glyph, KuteNavGlyph.back);
    expect(_glyph(tester, close).color, c.textPrimary);
    // No Material font icon, no ripple: the glyph is drawn.
    expect(find.byType(Icon), findsNothing);
    expect(find.byType(InkWell), findsNothing);
    expect(find.bySemanticsLabel('Close'), findsOneWidget);
    expect(find.bySemanticsLabel('Back'), findsOneWidget);
    semantics.dispose();
  });

  for (final dark in [false, true]) {
    testWidgets('Back and Close are clear at rest (dark = $dark)',
        (tester) async {
      await _pump(
          tester,
          const Row(children: [
            Expanded(child: KuteBackButton()),
            KuteCircleBackButton(),
            KuteBareCloseButton(),
          ]),
          dark: dark);
      final colors =
          dark ? AppColorsExtension.dark() : AppColorsExtension.light();
      for (final type in [
        KuteBackButton,
        KuteCircleBackButton,
        KuteCloseButton
      ]) {
        final button = find.byType(type);
        expect(_fill(tester, button), Colors.transparent);
        expect(_glyph(tester, button).color, colors.textPrimary);
        final shape =
            _decoration(tester, button).shape as RoundedRectangleBorder;
        expect(shape.borderRadius, BorderRadius.circular(10));
      }
    });
  }

  testWidgets('A tinted sheet keeps its own contrasting glyph and surface',
      (tester) async {
    await _pump(
        tester,
        const SideTintedSubtree(
            side: AppColors.marketUp, child: KuteCloseButton()));
    final close = find.byType(KuteCloseButton);
    final tint = SheetTint.maybeOf(tester.element(close))!;
    expect(_glyph(tester, close).color, tint.on);
    expect(_fill(tester, close), tint.pane(.10));
    final gesture = await tester.startGesture(tester.getCenter(close));
    await tester.pump(const Duration(milliseconds: 150));
    expect(_fill(tester, close), tint.pane(.18));
    await gesture.cancel();
    await tester.pumpAndSettle();
  });

  testWidgets('Scanner controls keep the custom fill and outline over video',
      (tester) async {
    const fill = Color(0x73000000);
    const edge = Color(0x3DFFFFFF);
    await _pump(
        tester,
        KuteCircleButton(
          fill: fill,
          borderColor: edge,
          semanticsLabel: 'Torch',
          onPressed: () {},
          child: const Icon(Icons.flash_on, color: Colors.white),
        ));
    final control = find.byType(KuteCircleButton);
    expect(_fill(tester, control), fill);
    expect(
        (_decoration(tester, control).shape as CircleBorder).side.color, edge);
    final gesture = await tester.startGesture(tester.getCenter(control));
    await tester.pump(const Duration(milliseconds: 150));
    expect(_fill(tester, control),
        Color.alphaBlend(Colors.white.withValues(alpha: .12), fill));
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(_fill(tester, control), fill);
  });

  testWidgets(
      'Press adds a subtle highlight at 92% scale, then the control '
      'comes back and the tap runs once', (tester) async {
    var taps = 0;
    await _pump(tester, KuteCloseButton(onPressed: () => taps++));
    final close = find.byType(KuteCloseButton);
    final gesture = await tester.startGesture(tester.getCenter(close));
    await tester.pump(const Duration(milliseconds: 150));
    expect(_scale(tester, close), kKuteNavPressScale);
    final c = AppColorsExtension.light();
    expect(_fill(tester, close), c.textPrimary.withValues(alpha: 0.06));
    final shape = _decoration(tester, close).shape as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(10));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_scale(tester, close), 1.0);
    expect(_fill(tester, close), Colors.transparent);
    expect(taps, 1);
  });

  testWidgets('under Reduce Motion nothing moves on a press', (tester) async {
    await _pump(tester, KuteCloseButton(onPressed: () {}), reduceMotion: true);
    final close = find.byType(KuteCloseButton);
    final gesture = await tester.startGesture(tester.getCenter(close));
    await tester.pump(const Duration(milliseconds: 150));
    expect(_scale(tester, close), 1.0);
    await gesture.up();
    await tester.pump();
  });

  testWidgets(
      'on a narrow phone the box keeps its scaled layout, and the touch '
      'target still reaches 44', (tester) async {
    var taps = 0;
    tester.view.physicalSize = const Size(375, 667);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, __) => MaterialApp(
        theme: buildLightTheme(),
        home: Scaffold(
            body: Center(child: KuteCloseButton(onPressed: () => taps++))),
      ),
    ));
    final close = find.byType(KuteCloseButton);
    final rect = tester.getRect(close);
    // 44 design units at 375 / 430.
    expect(rect.width, closeTo(44 * 375 / 430, 0.01));
    // Just outside the laid-out box, inside the 44 logical target.
    await tester.tapAt(rect.centerLeft - const Offset(2, 0));
    await tester.pump();
    expect(taps, 1);
    // Past the 44 target: nothing.
    await tester.tapAt(rect.center - const Offset(24, 0));
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('the edge of the 44 target still takes the tap', (tester) async {
    var taps = 0;
    await _pump(tester, KuteCircleBackButton(onPressed: () => taps++));
    final rect = tester.getRect(find.byType(KuteCircleBackButton));
    // 1 px inside the target, outside the 40 face.
    await tester.tapAt(rect.topLeft + const Offset(1, 1));
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('held while busy: no tap, faded', (tester) async {
    var taps = 0;
    await _pump(
        tester, KuteCloseButton(enabled: false, onPressed: () => taps++));
    await tester.tap(find.byType(KuteCloseButton));
    await tester.pump();
    expect(taps, 0);
    expect(
        tester
            .widget<Opacity>(find.descendant(
                of: find.byType(KuteCloseButton),
                matching: find.byType(Opacity)))
            .opacity,
        lessThan(1));
  });

  testWidgets(
      'the pill hugs its icon and word in a wide row, 40 tall in a 44 '
      'target', (tester) async {
    await _pump(
        tester,
        SizedBox(
          width: 400,
          child: Wrap(alignment: WrapAlignment.end, children: [
            KuteCirclePillButton(
                icon: Icons.settings_rounded,
                label: 'Settings',
                onPressed: () {}),
          ]),
        ));
    final pill = find.byType(KuteCirclePillButton);
    expect(tester.getSize(pill).width, lessThan(200));
    expect(tester.getSize(pill).height, 44);
    final face = find.descendant(
        of: pill,
        matching: find.byWidgetPredicate((w) =>
            w is AnimatedContainer &&
            (w.decoration as ShapeDecoration?)?.shape is StadiumBorder));
    expect(tester.getSize(face).height, 40);
  });

  testWidgets('with no handler the close pops its route', (tester) async {
    await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) =>
                    const Scaffold(body: Center(child: KuteCloseButton())))),
            child: const Text('open'),
          ),
        ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(KuteCloseButton), findsOneWidget);
    await tester.tap(find.byType(KuteCloseButton));
    await tester.pumpAndSettle();
    expect(find.byType(KuteCloseButton), findsNothing);
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets(
      'a sheet header: the close is the shared one, centred on the '
      "title's first line", (tester) async {
    await _pump(
        tester,
        const SizedBox(
          width: 430,
          child: AppBottomSheetHeader(
            title: 'Rules and resolution',
            subtitle: 'How this market settles',
            trailing: AppBottomSheetCloseButton(),
          ),
        ));
    final close = find.byType(KuteCloseButton);
    expect(close, findsOneWidget);
    final title = tester.getRect(find.text('Rules and resolution'));
    final lineCentre = title.top + 28 * 1.05 / 2;
    expect(tester.getCenter(close).dy, closeTo(lineCentre, 1.5));
    expect(tester.takeException(), isNull);
  });
}
