import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/app_router.dart';
import 'package:kute/services/exposure_example.dart';

void main() {
  const route = '/learn/exposure?asset=NATGAS&marginCents=2000&leverage=5';
  const base = 'http://localhost:5173/#';
  test('MCP illustration uses cents, round-trips and does no price lookup', () {
    final link = Uri.parse('$base$route');
    final e = ExposureExample.parse(Uri.parse(link.fragment))!;
    expect(e.asset, 'NATGAS');
    expect(e.marginCents, 2000);
    expect(e.leverage, 5);
    expect(e.exposureCents, 10000);
    expect(e.location, route);
    expect(
        ExposureExample.parse(Uri.parse(
                '/learn/exposure?asset=GENERIC&marginCents=100000000&leverage=100'))
            ?.exposureCents,
        10000000000);
  });

  test('rejects unknown markets, ambiguous values and any order fields', () {
    for (final other in [
      '$route&side=long',
      '$route&order=1',
      '$route&leverage=8',
      '$route&marginCents=50',
      '$route#other',
      'https://other.invalid$route',
      route.replaceFirst('NATGAS', 'GAS'),
      route.replaceFirst('2000', '100000001'),
      route.replaceFirst('2000', '20.00'),
      route.replaceFirst('2000', '-10'),
      route.replaceFirst('2000', '0'),
      route.replaceFirst('=5', '=101'),
      route.replaceFirst('=5', '=0'),
      route.replaceFirst('&leverage=5', ''),
    ]) {
      expect(ExposureExample.parse(Uri.parse(other)), isNull, reason: other);
    }
  });

  for (final cold in [false, true]) {
    testWidgets(
        'exposure example opens once with the normal lock guard (cold $cold)',
        (tester) async {
      var locked = cold;
      final r = GoRouter(
        initialLocation: route,
        redirect: AppRouter.redirectFor(
          sessionLocked: () => locked,
          initialRoute: '/splash',
          web: true,
          dollarsShown: (_) => true,
        ),
        routes: [
          for (final path in [
            '/splash',
            '/open_pin',
            '/home',
            '/usd',
            ExposureExample.path
          ])
            GoRoute(
                path: path, builder: (_, state) => Text(state.uri.toString())),
        ],
      );
      addTearDown(r.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: r));
      await tester.pumpAndSettle();
      if (cold) {
        expect(find.text('/splash'), findsOneWidget);
        r.go('/open_pin');
        await tester.pumpAndSettle();
        expect(find.text('/open_pin'), findsOneWidget);
        locked = false;
        r.go('/home');
        await tester.pumpAndSettle();
      }
      expect(find.text(route), findsOneWidget);
      r.go('/home');
      await tester.pumpAndSettle();
      expect(find.text('/usd'), findsOneWidget);
      r.go('$route&side=short');
      await tester.pumpAndSettle();
      expect(find.text('/home'), findsOneWidget);
    });
  }
}
