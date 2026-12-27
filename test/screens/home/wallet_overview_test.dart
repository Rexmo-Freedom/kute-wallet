import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/screens/home/wallet_composer.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/home/wallet_task.dart' show WalletTask;
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';

import '../usd/investments_harness.dart';

const _btc = '0.01234567 BTC';
const _usd = r'$100.00';
final _input = find.byKey(const ValueKey('wallet-task-input'));
final _sidebar = find.byType(WalletSidebar);
final _sidebarToggle = find.byKey(const ValueKey('wallet-open-sidebar'));
final _composer = find.byType(WalletComposer);
final _suggestions = find.byType(WalletSuggestions);
final _response = find.byType(WalletTaskPanel);

Future<void> _show(WidgetTester tester, Size size,
    {double scale = 1, bool dark = false, String language = 'en'}) async {
  await pumpInvestments(tester,
      size: size,
      designSize: KuteLayout.designSizeFor(size),
      textScale: scale,
      dark: dark,
      locale: Locale(language),
      balance: const OneBalanceState(
          dollarsUsd: 82,
          investedUsd: 18,
          investingKnown: true,
          predictionsKnown: true),
      child: Scaffold(
        body: WalletOverview(
          wallet: WalletConfig(id: 'spending', name: 'Personal'),
          bitcoin: const WalletFigure(value: _btc, detail: '£456.23'),
          needsBackup: true,
          onRefresh: () async {},
        ),
      ));
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  for (final size in const [
    Size(320, 568),
    Size(390, 844),
    Size(430, 932),
    Size(820, 1180),
    Size(1024, 768),
    Size(1440, 900),
  ]) {
    testWidgets('One composer and one live balance line on $size',
        (tester) async {
      await _show(tester, size);
      expect(find.byType(WalletBalances), findsOneWidget);
      expect(_composer, findsOneWidget);
      expect(_suggestions, findsOneWidget);
      expect(_response, findsNothing);
      expect(find.text(_btc), findsOneWidget);
      expect(find.text(_usd), findsOneWidget);
      expect(find.text('£456.23'), findsNothing);
      expect(find.textContaining('Invested'), findsNothing);
      expect(find.byKey(const ValueKey('wallet-backup')), findsOneWidget);
      expect(
          find.byWidgetPredicate(
              (w) => w is SalSprite && w.clip == 'idle' && w.size > 60),
          findsOneWidget);
      final compose = tester.getRect(_composer);
      expect(compose.width, lessThanOrEqualTo(720));
      if (size.width < 600) {
        expect(compose.bottom, greaterThan(size.height - 30));
        await tester.ensureVisible(_suggestions);
        await tester.pump();
        expect(tester.getRect(_suggestions).top, lessThan(compose.top));
      } else {
        expect(tester.getRect(_suggestions).top, greaterThan(compose.bottom));
        expect(compose.bottom, lessThan(size.height - 80));
      }
      expect(_sidebar, size.width >= 1000 ? findsOneWidget : findsNothing);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  }

  testWidgets(
      'A narrow phone at high zoom wraps figures and can reach every task',
      (tester) async {
    await _show(tester, const Size(320, 568), scale: 1.9, language: 'pt');
    expect(tester.getTopLeft(find.text(_usd)).dy,
        greaterThan(tester.getBottomLeft(find.text(_btc)).dy));
    final dock = tester.getRect(_composer);
    for (final task in tester.widget<WalletSuggestions>(_suggestions).tasks) {
      final choice = find.byKey(ValueKey('wallet-task-${task.name}'));
      await tester.ensureVisible(choice);
      await tester.pump();
      expect(choice.hitTestable(), findsOneWidget);
      expect(tester.getRect(_composer), dock);
    }
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('Tablet rotation preserves an active response and input',
      (tester) async {
    await _show(tester, const Size(820, 1180));
    await tapAndPump(tester, find.byKey(const ValueKey('account-tab-bitcoin')));
    await tester.enterText(_input, 'activity');
    await tester.pump();
    expect(_sidebar, findsNothing);
    final field = tester.widget<TextField>(_input);
    tester.view.physicalSize = const Size(1180, 820);
    await tester.pump();
    await tester.pump();
    expect(_sidebar, findsOneWidget);
    expect(tester.widget<TextField>(_input).controller, same(field.controller));
    expect(field.controller!.text, 'activity');
    final request = tester.widget<WalletTaskPanel>(_response).request;
    expect(request.asset, WalletAsset.bitcoin);
    expect(request.task, WalletTask.activity);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('Desktop sidebar collapses without stretching the idle canvas',
      (tester) async {
    await _show(tester, const Size(1440, 900), dark: true);
    final width = tester.getSize(_composer).width;
    expect(tester.getSize(_sidebar).width, 262);
    await tapAndPump(
        tester, find.byKey(const ValueKey('wallet-sidebar-close')));
    expect(_sidebar, findsNothing);
    expect(tester.getSize(_composer).width, width);
    expect(tester.getCenter(_composer).dx, 720);
    await tapAndPump(tester, _sidebarToggle);
    await tapAndPump(
        tester, find.byKey(const ValueKey('wallet-sidebar-bitcoin')));
    expect(tester.widget<WalletTaskPanel>(_response).request.asset,
        WalletAsset.bitcoin);
    expect(find.byKey(const ValueKey('wallet-question')), findsNothing);
    expect(_sidebar, findsOneWidget);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-sidebar-home')));
    expect(_response, findsNothing);
    expect(find.byType(WalletBalances), findsOneWidget);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Submitting a question keeps its answer, then Escape discards only the new draft',
      (tester) async {
    await _show(tester, const Size(1440, 900));
    await tester.enterText(_input, 'receive bitcoin');
    await tester.pump();
    final field = tester.widget<TextField>(_input);
    expect(field.focusNode!.hasFocus, isTrue);
    expect(find.byKey(const ValueKey('wallet-question')), findsNothing);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump();
    expect(field.controller!.text, isEmpty);
    expect(field.focusNode!.hasFocus, isFalse);
    expect(find.text('receive bitcoin'), findsOneWidget);
    expect(tester.getRect(_composer).bottom, greaterThan(850));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pump();
    expect(field.focusNode!.hasFocus, isTrue);
    await tester.enterText(_input, 'unknown');
    await tester.pump();
    expect(_response, findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(tester.widget<WalletTaskPanel>(_response).request.task,
        WalletTask.receive);
    expect(find.text('receive bitcoin'), findsOneWidget);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-new-task')));
    expect(find.byType(WalletBalances), findsOneWidget);
    await unmountInvestments(tester);
  });
}
