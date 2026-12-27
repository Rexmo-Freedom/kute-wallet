import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/usd/components/market_toolbar.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';

import 'investments_harness.dart';

void main() {
  for (final privacy in [0, 1]) {
    testWidgets(
        'A single market heading follows the venue and privacy $privacy',
        (tester) async {
      final visits = <InvestmentsTab>[];
      await pumpInvestments(tester,
          size: privacy == 0 ? const Size(340, 790) : const Size(800, 1000),
          balancePrivacy: privacy,
          overrides: [
            investmentsTabProvider.overrideWith((_) => InvestmentsTab.investing)
          ],
          child: Scaffold(body: InvestmentsBody(onSelect: visits.add)));
      expect(find.byType(MarketHeading), findsOneWidget);
      expect(find.byType(UsdAccountActionRow), findsNothing);
      final total = find.descendant(
          of: find.byKey(const ValueKey('market-portfolio')),
          matching: find.text(privacy == 0 ? r'$25.00' : '••••••'));
      expect(total, findsOneWidget);
      expect(find.byKey(const ValueKey('market-category')), findsOneWidget);
      await tester.tap(find.text('Predictions'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(visits, [InvestmentsTab.predictions]);
      expect(total, findsOneWidget);
      await tester.tap(find.text('Overview'));
      await tester.pump();
      expect(visits.last, InvestmentsTab.activity);
      await unmountInvestments(tester);
    });
  }
}
