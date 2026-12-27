import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/home/wallet_composer.dart';
import 'package:kute/screens/home/wallet_task.dart';

import '../usd/investments_harness.dart';

void main() {
  for (final (width, scale, locale) in [
    (304.0, 1.8, const Locale('fr')),
    (365.0, 1.0, const Locale('pt')),
    (710.0, 1.0, const Locale('en')),
  ]) {
    testWidgets('Composer keeps one private local input at width $width',
        (tester) async {
      final editor = TextEditingController();
      final focus = FocusNode();
      addTearDown(editor.dispose);
      addTearDown(focus.dispose);
      final actions = <String>[];
      await pumpInvestments(tester,
          locale: locale,
          size: Size(width, 980),
          textScale: scale,
          child: Scaffold(
            body: Column(children: [
              WalletComposer(
                controller: editor,
                focusNode: focus,
                hasResult: false,
                onChanged: actions.add,
                onSubmit: () => actions.add('preview'),
                onClear: editor.clear,
                onMore: () => actions.add('more'),
                onScan: () => actions.add('scan'),
                onActivity: () => actions.add('history'),
              ),
              WalletSuggestions(tasks: const [
                WalletTask.pay,
                WalletTask.receive,
                WalletTask.convert
              ], onChoose: (task) => actions.add(task.name)),
            ]),
          ));
      Finder tool(String id) => find.byKey(ValueKey('wallet-task-$id'));
      expect(tester.getRect(tool('scanner')).right,
          closeTo(tester.getRect(find.byType(WalletComposer)).right - 7, 1));
      for (final name in ['more', 'scanner', 'history', 'receive']) {
        await tester.tap(tool(name));
        await tester.pump();
      }
      expect(actions, ['more', 'scan', 'history', 'receive']);
      final input = tester.widget<TextField>(tool('input'));
      expect(input.autocorrect, isFalse);
      expect(input.enableIMEPersonalizedLearning, isFalse);
      expect(input.enableSuggestions, isFalse);
      await tester.enterText(tool('input'), 'check my balance');
      await tester.pump();
      expect(focus.hasFocus, isTrue);
      expect(tester.widget<TextField>(tool('input')).focusNode, same(focus));
      expect(tool('scanner'), findsNothing);
      expect(actions.last, 'check my balance');
      await tester.tap(tool('submit'));
      await tester.pump();
      expect(actions.last, 'preview');
      await tester.tap(tool('clear'));
      await tester.pump();
      expect(editor.text, isEmpty);
      expect(tool('scanner'), findsOneWidget);
      await unmountInvestments(tester);
    });
  }
}
