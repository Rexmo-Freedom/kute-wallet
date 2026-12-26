import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/app_router.dart';

void main() {
  late bool locked;

  Future<GoRouter> pump(WidgetTester tester) async {
    GoRoute stub(String path) =>
        GoRoute(path: path, builder: (_, __) => Text(path));
    final r = GoRouter(
      initialLocation: '/splash',
      redirect: AppRouter.redirectFor(
        sessionLocked: () => locked,
        initialRoute: '/splash',
      ),
      routes: [
        stub('/splash'),
        stub('/start'),
        stub('/open_pin'),
        stub('/referrer_code'),
        stub('/usd'),
        GoRoute(
            path: '/home',
            builder: (_, __) => const Text('/home'),
            routes: [stub('pay')]),
      ],
    );
    addTearDown(r.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: r));
    await tester.pumpAndSettle();
    return r;
  }

  String location(GoRouter r) =>
      r.routerDelegate.currentConfiguration.uri.toString();

  Future<void> go(WidgetTester tester, GoRouter r, String target) async {
    r.go(target);
    await tester.pumpAndSettle();
  }

  testWidgets('unlock opens the wallet home', (tester) async {
    locked = true;
    final r = await pump(tester);
    await go(tester, r, '/open_pin');
    locked = false;
    await go(tester, r, '/home');
    expect(location(r), '/home');
  });

  testWidgets('wallet creation passes its own screens, then opens home',
      (tester) async {
    locked = true;
    final r = await pump(tester);
    await go(tester, r, '/start');
    locked = false;
    await go(tester, r, '/referrer_code');
    expect(location(r), '/referrer_code');
    await go(tester, r, '/home');
    expect(location(r), '/home');
  });

  testWidgets('a link naming its place goes there', (tester) async {
    locked = false;
    for (final target in [
      '/home?tab=activity',
      '/home/pay',
      '/usd?tab=x',
      '/usd'
    ]) {
      final r = await pump(tester);
      await go(tester, r, target);
      expect(location(r), target, reason: target);
      await go(tester, r, '/home');
      expect(location(r), '/home', reason: target);
    }
  });

  testWidgets('a locked wallet cannot open the command surface',
      (tester) async {
    locked = true;
    final r = await pump(tester);
    await go(tester, r, '/home');
    expect(location(r), '/splash');
  });
}
