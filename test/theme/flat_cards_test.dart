import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/screens/shared/app_card.dart';
import 'package:kute/screens/shared/position_rows_card.dart';
import 'package:kute/screens/shared/side_tint_palette.dart';
import 'package:kute/theme/app_theme.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets('inline cards stay flat in ${dark ? 'dark' : 'light'} mode',
        (tester) async {
      final theme = dark ? buildDarkTheme() : buildLightTheme();
      await tester.pumpWidget(ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp(
          theme: theme,
          home: const Scaffold(
            body: Column(children: [
              AppCard(child: Text('Wallet')),
              PremiumGroupContainer(child: Text('Activity')),
              PositionStatTile(label: 'Value', value: Text('100')),
              SideTintedSubtree(
                side: AppColors.marketUp,
                child: PositionStatTile(label: 'Margin', value: Text('20')),
              ),
            ]),
          ),
        ),
      ));

      final context = tester.element(find.byType(AppCard));
      expect(Theme.of(context).cardTheme.elevation, 0);
      final cards = tester
          .widgetList<Container>(find.byType(Container))
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .toList();
      expect(cards, hasLength(4));
      for (final card in [...cards, AppDecorations.innerCard(context)]) {
        expect(card.boxShadow, isNull);
        expect(card.border, isNull);
        expect(card.color, isNotNull);
      }
      expect(cards.first.color, context.colors.surface);
      expect(cards.last.color,
          sideTintPalette(context.colors, AppColors.marketUp).surface);
      final selected = AppDecorations.card(context,
          borderColor: context.colors.borderFocused);
      expect(selected.border!.top.color, context.colors.borderFocused);
      expect(selected.boxShadow, isNull);
      expect(kuteAttachedPanelDecoration(context).boxShadow, isNotEmpty);
      expect(tester.takeException(), isNull);
    });
  }
}
