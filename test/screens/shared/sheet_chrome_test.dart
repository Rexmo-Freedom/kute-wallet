import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_alert_dialog.dart';
import 'package:kute/theme/app_theme.dart';

Future<void> _pump(WidgetTester tester, Widget content,
    {bool dark = false}) async {
  tester.view.physicalSize = const Size(320, 568);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, __) => MaterialApp(
      theme: dark ? buildDarkTheme() : buildLightTheme(),
      home: MediaQuery(
        data: const MediaQueryData(
            size: Size(320, 568), textScaler: TextScaler.linear(1.6)),
        child: Scaffold(body: content),
      ),
    ),
  ));
}

void main() {
  for (final dark in [false, true]) {
    testWidgets(
        'Picker rows share a flat surface and stay readable at large type (dark = $dark)',
        (tester) async {
      var taps = 0;
      await _pump(
          tester,
          Column(children: [
            const AppBottomSheetHeader(
              title: 'Choose a wallet',
              subtitle: 'Where should the payment go?',
              trailing: AppBottomSheetCloseButton(),
            ),
            AppBottomSheetListTile(
              title: 'Bitcoin',
              icon: Icons.currency_bitcoin,
              subtitle: 'Personal wallet',
              isSelected: true,
              onTap: () => taps++,
            ),
            AppBottomSheetListTile(
              title: 'Dollars',
              trailing: const Text('USD'),
              onTap: () => taps++,
            ),
          ]),
          dark: dark);
      final colors =
          dark ? AppColorsExtension.dark() : AppColorsExtension.light();
      expect(tester.widget<Text>(find.text('Bitcoin')).style!.color,
          colors.textPrimary);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsNothing);
      expect(find.text('USD'), findsOneWidget);
      final rows = find.byType(AppBottomSheetListTile);
      expect(tester.getSize(rows.last).height, greaterThanOrEqualTo(44));
      expect(find.descendant(of: rows, matching: find.byType(DecoratedBox)),
          findsNothing);
      await tester.tap(find.text('Bitcoin'));
      await tester.tap(find.text('USD'));
      await tester.pumpAndSettle();
      expect(taps, 2);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Long confirmations scroll to reachable actions on a small phone',
      (tester) async {
    bool acknowledged = false;
    await _pump(
        tester,
        CustomAlertDialog(
          title: 'Confirm changes',
          content: 'Review these changes before continuing. ' * 9,
          actions: [
            TextButton(
                onPressed: () => acknowledged = true, child: const Text('Done'))
          ],
        ));
    final done = find.text('Done');
    await tester.ensureVisible(done);
    await tester.pumpAndSettle();
    await tester.tap(done);
    expect(acknowledged, isTrue);
    expect(tester.takeException(), isNull);
  });
}
