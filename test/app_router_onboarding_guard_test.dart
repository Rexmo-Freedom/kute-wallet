// A DEVICE WITH A WALLET AND A PIN NEVER LANDS ON THE FIRST-RUN SCREENS.
// `app.kutemoney.com/#/start` (a bookmark, or the old kutewallet.com address
// redirected with its fragment) opened the start screen on a browser that
// already had a wallet; "Log in" then asked for a new PIN that could never
// be saved (2 December 2026). While locked, `/start`, `/set_pin` and
// `/confirm_pin` on such a device go to splash (which opens the PIN
// screen). A fresh install, the restore-secrets return path, a missing or
// unreadable PIN at boot, a shared link's quick wallet and anything while
// unlocked (adding a wallet from inside the app) behave as before.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/app_router.dart';
import 'package:kute/services/secure/storage_bootstrap.dart';

void main() {
  late bool locked;
  late bool walletOnDisk;
  late bool pinOnDevice;
  late bool pinUnreadable;
  late bool loaded;
  late Completer<void> load;
  late StorageBootState? boot;
  late bool restoringSecrets;
  late int pinChecks;

  void begin() {
    locked = true;
    walletOnDisk = true;
    pinOnDevice = true;
    pinUnreadable = false;
    loaded = true;
    load = Completer<void>();
    boot = null;
    restoringSecrets = false;
    pinChecks = 0;
  }

  GoRouter router(String initial) {
    GoRoute stub(String path) =>
        GoRoute(path: path, builder: (_, __) => Text('route:$path'));
    final r = GoRouter(
      initialLocation: initial,
      redirect: AppRouter.redirectFor(
        sessionLocked: () => locked,
        initialRoute: '/splash',
        hasWallet: () => loaded && walletOnDisk,
        guestShareView: () => true,
        walletsLoading: () => loaded ? null : load.future,
        bootState: () => boot,
        hasPinMaterial: () async {
          pinChecks++;
          if (pinUnreadable) throw StateError('unreadable');
          return pinOnDevice;
        },
        restoringSecrets: () => restoringSecrets,
      ),
      routes: [
        stub('/splash'),
        stub('/start'),
        stub('/set_pin'),
        stub('/confirm_pin'),
        stub('/open_pin'),
        stub('/restore_secrets'),
        stub('/home'),
        GoRoute(
            path: '/s/:venue/:slug',
            builder: (_, __) => const Text('route:guest')),
      ],
    );
    addTearDown(r.dispose);
    return r;
  }

  String location(GoRouter r) =>
      r.routerDelegate.currentConfiguration.uri.toString();

  Future<GoRouter> open(WidgetTester tester, String initial) async {
    final r = router(initial);
    await tester.pumpWidget(MaterialApp.router(routerConfig: r));
    await tester.pumpAndSettle();
    return r;
  }

  group('a wallet and a PIN on this device, locked', () {
    testWidgets('`/#/start` at a cold start (splash not run yet): splash, '
        'never the start screen', (tester) async {
      begin();
      final r = await open(tester, '/start');
      expect(location(r), '/splash');
      expect(find.text('route:/start'), findsNothing);
    });

    for (final path in ['/start', '/set_pin', '/confirm_pin']) {
      testWidgets('$path after the splash classified ok: splash',
          (tester) async {
        begin();
        boot = StorageBootState.ok;
        final r = await open(tester, path);
        expect(location(r), '/splash');
      });
    }

    testWidgets('a stale navigation to /start from inside the app: splash',
        (tester) async {
      begin();
      boot = StorageBootState.ok;
      final r = await open(tester, '/open_pin');
      expect(location(r), '/open_pin');
      r.go('/start');
      await tester.pumpAndSettle();
      expect(location(r), '/splash');
      r.go('/open_pin');
      await tester.pumpAndSettle();
      r.push('/set_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/set_pin'), findsNothing);
    });

    testWidgets('the wallet list still loading: waits for it, then splash',
        (tester) async {
      begin();
      loaded = false;
      final r = router('/start');
      await tester.pumpWidget(MaterialApp.router(routerConfig: r));
      await tester.pump();
      expect(find.text('route:/start'), findsNothing,
          reason: 'no decision before the list is in');
      loaded = true;
      load.complete();
      await tester.pumpAndSettle();
      expect(location(r), '/splash');
    });

    testWidgets('a PIN store that cannot be read: splash owns it',
        (tester) async {
      begin();
      pinUnreadable = true;
      final r = await open(tester, '/start');
      expect(location(r), '/splash');
    });
  });

  group('everything else is unchanged', () {
    testWidgets('a fresh install: the start screen, no PIN read',
        (tester) async {
      begin();
      walletOnDisk = false;
      final r = await open(tester, '/start');
      expect(location(r), '/start');
      expect(find.text('route:/start'), findsOneWidget);
      r.push('/set_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/set_pin'), findsOneWidget);
      r.push('/confirm_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/confirm_pin'), findsOneWidget);
      expect(pinChecks, 0);
    });

    testWidgets('a fresh install whose list is still loading: the start '
        'screen once it is in', (tester) async {
      begin();
      walletOnDisk = false;
      loaded = false;
      final r = router('/start');
      await tester.pumpWidget(MaterialApp.router(routerConfig: r));
      await tester.pump();
      loaded = true;
      load.complete();
      await tester.pumpAndSettle();
      expect(location(r), '/start');
    });

    testWidgets('a fresh browser after the splash: start, as the splash '
        'sends it', (tester) async {
      begin();
      walletOnDisk = false;
      boot = StorageBootState.fresh;
      final r = await open(tester, '/splash');
      r.go('/start');
      await tester.pumpAndSettle();
      expect(location(r), '/start');
    });

    testWidgets('adding a wallet from inside the app (unlocked): the PIN '
        'screens open, nothing checked', (tester) async {
      begin();
      locked = false;
      boot = StorageBootState.ok;
      final r = await open(tester, '/home');
      r.push('/set_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/set_pin'), findsOneWidget);
      r.push('/confirm_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/confirm_pin'), findsOneWidget);
      expect(pinChecks, 0);
    });

    testWidgets('the restore-secrets return path: a new PIN on purpose',
        (tester) async {
      begin();
      boot = StorageBootState.ok;
      restoringSecrets = true;
      final r = await open(tester, '/restore_secrets');
      r.go('/set_pin');
      await tester.pumpAndSettle();
      expect(location(r), '/set_pin');
      r.push('/confirm_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/confirm_pin'), findsOneWidget);
    });

    for (final state in [
      StorageBootState.secretsMissing,
      StorageBootState.storageUnavailable,
    ]) {
      testWidgets('the splash found the PIN ${state.name}: set_pin opens',
          (tester) async {
        begin();
        boot = state;
        final r = await open(tester, '/restore_secrets');
        r.go('/set_pin');
        await tester.pumpAndSettle();
        expect(location(r), '/set_pin');
        expect(pinChecks, 0);
      });
    }

    testWidgets('wallets but no PIN material ("add as a new wallet" from '
        'Restore wallets): set_pin opens', (tester) async {
      begin();
      boot = StorageBootState.bindingMismatch;
      pinOnDevice = false;
      final r = await open(tester, '/restore_secrets');
      r.go('/set_pin');
      await tester.pumpAndSettle();
      expect(location(r), '/set_pin');
      expect(pinChecks, 1);
    });

    testWidgets('a shared link with no wallet: the guest page, and its quick '
        'wallet reaches set_pin', (tester) async {
      begin();
      walletOnDisk = false;
      final r = await open(tester, '/s/i/BTC');
      expect(find.text('route:guest'), findsOneWidget);
      r.push('/set_pin');
      await tester.pumpAndSettle();
      expect(find.text('route:/set_pin'), findsOneWidget);
    });

    testWidgets('a shared link with a wallet, locked: splash, as before',
        (tester) async {
      begin();
      final r = await open(tester, '/s/i/BTC');
      expect(location(r), '/splash');
    });
  });

  group('onboardingMayBeGuarded', () {
    test('only the first-run paths, only while locked', () {
      bool g(String path,
              {bool locked = true,
              StorageBootState? boot,
              bool restoring = false}) =>
          AppRouter.onboardingMayBeGuarded(
              locked: locked,
              path: path,
              boot: boot,
              restoringSecrets: restoring);
      expect(g('/start'), isTrue);
      expect(g('/set_pin', boot: StorageBootState.ok), isTrue);
      expect(g('/confirm_pin', boot: StorageBootState.fresh), isTrue);
      expect(g('/open_pin'), isFalse);
      expect(g('/splash'), isFalse);
      expect(g('/start', locked: false), isFalse);
      expect(g('/set_pin', restoring: true), isFalse);
      expect(g('/set_pin', boot: StorageBootState.secretsMissing), isFalse);
      expect(g('/set_pin', boot: StorageBootState.storageUnavailable),
          isFalse);
    });
  });
}
