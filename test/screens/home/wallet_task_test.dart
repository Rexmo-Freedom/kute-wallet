import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/screens/home/wallet_composer.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/home/wallet_task.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/kute_glass.dart';
import 'package:kute/screens/shared/money_movement_sheet.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';

import '../usd/investments_harness.dart';

final field = find.byKey(const ValueKey('wallet-task-input'));
Future<void> showHome(WidgetTester tester,
    {int privacy = 0,
    Size size = const Size(402, 874),
    bool empty = false}) async {
  await pumpInvestments(tester,
      size: size,
      balancePrivacy: privacy,
      balance: OneBalanceState(
          dollarsUsd: empty ? 0 : 82,
          investedUsd: empty ? 0 : 18,
          investingKnown: true,
          predictionsKnown: true),
      child: Scaffold(
          body: WalletOverview(
        wallet: WalletConfig(id: 'spending', name: 'Spending'),
        bitcoin: const WalletFigure(value: '0 Sats', detail: '£0'),
        needsBackup: true,
        onRefresh: () async {},
      )));
}

void main() {
  test('Local task labels work in every wallet language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final t = l10nForLanguage(locale.languageCode);
      final words = WalletVocabulary(t);
      for (final task in WalletTask.values) {
        expect(words.match(task.label(t)).request?.task, task,
            reason: '${locale.languageCode} ${task.name}');
      }
    }
  });
  test('Whole read-only questions keep their scope and reject trailing orders',
      () {
    const examples = <String, (WalletTask, WalletAsset?)>{
      'How much do I have available?': (WalletTask.available, null),
      'Quanto tenho disponível?': (WalletTask.available, null),
      'Where is my money?': (WalletTask.balance, null),
      'Onde está o meu dinheiro?': (WalletTask.balance, null),
      'How much bitcoin do I have?': (WalletTask.balance, WalletAsset.bitcoin),
      'Quanto tenho em bitcoin?': (WalletTask.balance, WalletAsset.bitcoin),
      'Show me my dollar balance': (WalletTask.balance, WalletAsset.dollars),
      'Mostra-me o meu saldo em dólares': (
        WalletTask.balance,
        WalletAsset.dollars
      ),
      'Show me my Bitcoin chart': (WalletTask.chart, WalletAsset.bitcoin),
      'Mostra-me o gráfico de Bitcoin': (WalletTask.chart, WalletAsset.bitcoin),
      'Show my recent activity': (WalletTask.activity, null),
      'Mostra a minha atividade recente': (WalletTask.activity, null),
    };
    for (final language in ['pt', 'en']) {
      final words = WalletVocabulary(l10nForLanguage(language));
      examples.forEach((question, answer) {
        final request = words.match(question).request;
        expect((request?.task, request?.asset), answer, reason: question);
        expect(request?.dollars, isNull);
        expect(words.match('$question and send it all').request, isNull);
      });
    }
  });
  test('Exact requests retain asset and direction and reject ambiguous amounts',
      () {
    final words = WalletVocabulary(l10nForLanguage('en'));
    expect(words.match('check a balance').request?.task, WalletTask.balance);
    expect(words.match('I want to receive bitcoin').request?.asset,
        WalletAsset.bitcoin);
    expect(words.match('Quero enviar dólares').request?.asset,
        WalletAsset.dollars);
    expect(words.match('Show Bitcoin activity').request?.task,
        WalletTask.activity);
    expect(
        words.match("What’s invested?").request?.task, WalletTask.investments);
    expect(words.match('swap bitcoin to dollars').request?.asset,
        WalletAsset.bitcoin);
    expect(words.match('USD to BTC').request?.asset, WalletAsset.dollars);
    expect(words.match('Converter 25,50 USD para bitcoin').request?.dollars,
        25.50);
    expect(words.match(r'move $25 to bitcoin').request?.dollars, 25);
    for (final text in [
      r'send $25 to João',
      'convert 30 to bitcoin',
      'usd to usd',
      r'convert $1,000 to bitcoin',
      r'convert $0 to btc',
      r'convert $12.349 to bitcoin',
      r'move $25 to bitcoin then send',
      r'send btc to someone',
      'sell all positions'
    ]) {
      expect(words.match(text).request, isNull, reason: text);
    }
  });
  testWidgets(
      'One tap starts input. Only an explicit tap opens the existing conversion flow',
      (tester) async {
    final opened = <MoneyMovementRequest>[];
    debugMoneyMovementSheetOpener = (_, request) => opened.add(request);
    addTearDown(() => debugMoneyMovementSheetOpener = null);
    await showHome(tester);
    expect(find.ancestor(of: field, matching: find.byType(KuteGlass)),
        findsOneWidget);
    await tapAndPump(tester, field);
    expect(tester.testTextInput.hasAnyClients, isTrue);
    tester.testTextInput.enterText(r'move $25 to bitcoin');
    await tester.pump();
    expect(find.text('Dollars → Bitcoin'), findsOneWidget);
    expect(find.text(r'$25.00'), findsOneWidget);
    expect(opened, isEmpty);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(opened, isEmpty);
    expect(find.byKey(const ValueKey('wallet-question')), findsOneWidget);
    await tester.enterText(field, r'move $25 to bitcoin');
    await tester.pump();
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-task-submit')));
    expect(opened, isEmpty);
    await tapAndPump(tester, find.text('Dollars → Bitcoin'));
    expect(opened.single.route.from, MoneyMovementAccount.dollars);
    expect(opened.single.route.to, MoneyMovementAccount.bitcoin);
    expect(opened.single.initialTargetUsd, 25);
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    await unmountInvestments(tester);
  });
  testWidgets('A task can start from either the whole wallet or one balance',
      (tester) async {
    await showHome(tester);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-task-receive')));
    expect(find.byKey(const ValueKey('wallet-task-panel')), findsOneWidget);
    expect(find.byKey(const ValueKey('wallet-open-dollars')), findsOneWidget);
    expect(find.byKey(const ValueKey('wallet-open-bitcoin')), findsOneWidget);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-task-clear')));
    await tapAndPump(tester, find.byKey(const ValueKey('account-tab-bitcoin')));
    await tester.enterText(field, 'activity');
    await tester.pump();
    expect(
        tester
            .widget<AllActivityPreview>(find.byType(AllActivityPreview))
            .scope,
        ActivityScope.bitcoin);
    await tester.enterText(field, 'dollars activity');
    await tester.pump();
    expect(
        tester
            .widget<AllActivityPreview>(find.byType(AllActivityPreview))
            .scope,
        ActivityScope.investments);
    await tester.enterText(field, 'send');
    await tester.pump();
    expect(find.byKey(const ValueKey('wallet-open-dollars')), findsNothing);
    expect(find.byKey(const ValueKey('wallet-open-bitcoin')), findsOneWidget);
    await unmountInvestments(tester);
  });
  for (final privacy in [0, 1, 2]) {
    testWidgets(
        'The inline investment breakdown respects privacy mode $privacy',
        (tester) async {
      await showHome(tester, privacy: privacy);
      expect(find.text('See my investments'),
          privacy == 0 ? findsOneWidget : findsNothing);
      await tester.enterText(field, "What's invested?");
      await tester.pump();
      for (final amount in [r'$18.00', r'$82.00']) {
        expect(find.text(amount), privacy == 0 ? findsOneWidget : findsNothing);
      }
      expect(find.text('Portfolio'), findsOneWidget);
      await unmountInvestments(tester);
    });
  }
  testWidgets(
      'Empty wallets lead with receiving. No action is guessed on bad input',
      (tester) async {
    await showHome(tester, empty: true);
    final tasks =
        tester.widget<WalletSuggestions>(find.byType(WalletSuggestions)).tasks;
    expect(tasks.first, WalletTask.receive);
    expect(tasks, contains(WalletTask.pay));
    expect(find.text('No activity yet'), findsNothing);
    await tester.enterText(field, r'send $25 to Alex');
    await tester.pump();
    expect(find.text('Try a different action'), findsOneWidget);
    expect(find.byKey(const ValueKey('wallet-open-dollars')), findsNothing);
    await unmountInvestments(tester);
  });
  testWidgets('Keyboard shortcut and escape work from a wide wallet',
      (tester) async {
    await showHome(tester, size: const Size(1300, 810));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    await tester.pump();
    expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    await tester.enterText(field, 'receive bitcoin');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    await tester.pump();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    expect(find.byType(WalletBalances), findsOneWidget);
    await unmountInvestments(tester);
  });
}
