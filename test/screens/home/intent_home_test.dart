import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/helpers/wallet_intent.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/screens/home/components/kute_top_nav_bar.dart';
import 'package:kute/providers/send_tx_provider.dart';
import 'package:kute/screens/home/bitcoin_home_panes.dart';
import 'package:kute/screens/home/intent_home.dart';
import 'package:kute/screens/shared/sal_sprite.dart';

import '../../render/desk_full_support.dart';
import 'top_switch_harness.dart';

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    KuteLayout.debugWeb = true;
  });
  tearDown(() {
    KuteLayout.debugWeb = false;
    SalSpriteCache.debugReset();
  });

  for (final (label, size) in [
    ('desktop', const Size(1440, 900)),
    ('phone', const Size(390, 844)),
    ('native', const Size(320, 640)),
  ]) {
    testWidgets('home and its drawer at $label', (tester) async {
      KuteLayout.debugWeb = label != 'native';
      if (deskFullDir != null) {
        await deskFullAssets(tester, clips: const [
          'body_wag',
          'body_nod',
          'body_think',
          'surprise',
        ]);
      }
      final router = await pumpTopSwitchShell(tester,
          size: size, dark: true, home: const BitcoinHomePanes());
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(WalletComposer), findsOneWidget);
      expect(find.byType(KuteTopNavBar), findsNothing);
      expect(find.text('What do you want to do?'), findsOneWidget);
      await deskFullShoot(tester, 'intent_$label');
      await tester.tap(find.byType(DrawerButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      await deskFullShoot(tester, 'intent_drawer_$label');
      await tester.tap(find.text('Bitcoin'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(router.routerDelegate.currentConfiguration.uri.toString(),
          '/home?tab=activity');
      expect(find.byType(KuteTopNavBar), findsOneWidget);
      await deskFullShoot(tester, 'intent_dashboard_$label');
      await tester.tap(find.byType(BackButton).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(
          router.routerDelegate.currentConfiguration.uri.toString(), '/home');
      expect(find.byType(WalletComposer), findsOneWidget);
      await tester.tap(find.byType(DrawerButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      await tester.tap(find.text('Dollars'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(router.routerDelegate.currentConfiguration.uri.path, '/usd');
      expect(find.byType(KuteTopNavBar), findsOneWidget);
      await tester.tap(find.text('Bitcoin').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(WalletComposer), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 7));
    });
  }

  testWidgets('send opens the same blank form from a shortcut or a command',
      (tester) async {
    final router = await pumpTopSwitchShell(tester,
        home: const BitcoinHomePanes(), locale: const Locale('de'));
    final input = find.byKey(const ValueKey('wallet-intent-input'));
    final container = ProviderScope.containerOf(tester.element(input));
    final watch = container.listen(sendTxProvider, (_, __) {});
    addTearDown(watch.close);
    for (final query in [null, 'Senden', 'Send €50 to Ana']) {
      if (query == null) {
        await tester.tap(find.text('Senden'));
      } else {
        await tester.enterText(input, query);
        await tester.testTextInput.receiveAction(TextInputAction.search);
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('send route'), findsOneWidget);
      expect(watch.read().amount, 0);
      expect(watch.read().address, isEmpty);
      router.pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.widget<TextField>(input).controller!.text, isEmpty);
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('typed command, free text and scanner use separate paths',
      (tester) async {
    final requests = <(WalletIntent, String)>[];
    var scans = 0;
    await pumpTopSwitchShell(
      tester,
      home: Scaffold(
        body: WalletComposer(
          onIntent: (intent, query) => requests.add((intent, query)),
          onScan: () => scans++,
        ),
      ),
    );
    final input = find.byKey(const ValueKey('wallet-intent-input'));
    await tester.enterText(input, ' Send €50 ');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.enterText(input, 'Bitcoin fees?');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.qr_code_scanner_rounded));
    expect(scans, 1);
    expect(requests, [
      (WalletIntent.send, 'Send €50'),
      (WalletIntent.search, 'Bitcoin fees?')
    ]);
    expect(tester.widget<TextField>(input).controller!.text, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 7));
  });
}
