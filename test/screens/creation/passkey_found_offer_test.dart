// "We found your wallet" (founder, 1 December 2026; passkey_found_offer.dart):
// the phones' quiet start check (Breez's home, then Kute Money's, once per
// install), the offer sheet with its other-home action ("Find older
// wallets" / "Find newer wallets", never on the web), the in-memory
// hand-off, and the start screen and Create account wiring.

import 'dart:async';
import 'dart:typed_data';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/breez/sdk_instance.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/creation/passkey_choice.dart';
import 'package:kute/screens/creation/passkey_found_offer.dart';
import 'package:kute/screens/creation/set_pin.dart' show recoveryModeProvider;
import 'package:kute/screens/creation/start.dart';
import 'package:kute/screens/shared/custom_alert_dialog.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/secure/flutter_secret_store.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:local_auth/local_auth.dart';

import '../../helpers/kute_bar_test_support.dart';
import '../../services/support/fake_secret_store.dart';

const phrase =
    'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';
final kuteCred = Uint8List.fromList([7, 8, 9]);
final breezCred = Uint8List.fromList([4, 5, 6]);
final _cancelled = PasskeyError.prf(PrfProviderError.userCancelled());
final _notFound =
    PasskeyError.prf(PrfProviderError.credentialNotFound('none here'));

PasskeyDiscovery _found(PasskeyHome home, List<String> labels) =>
    PasskeyDiscovery(
        labels: labels,
        credentialId: home == PasskeyHome.kuteMoney ? kuteCred : breezCred,
        home: home);

FoundPasskeyWallet _wallet(PasskeyHome home, String label) =>
    FoundPasskeyWallet(
        label: label,
        home: home,
        credentialId: home == PasskeyHome.kuteMoney ? kuteCred : breezCred);

class _FakeLocalAuth extends LocalAuthentication {
  @override
  Future<bool> isDeviceSupported() async => true;
  @override
  Future<bool> get canCheckBiometrics async => true;
  @override
  Future<List<BiometricType>> getAvailableBiometrics() async =>
      const [BiometricType.face];
}

class _SlowLocalAuth extends LocalAuthentication {
  _SlowLocalAuth(this.types);
  final Future<List<BiometricType>> types;
  @override
  Future<List<BiometricType>> getAvailableBiometrics() => types;
}

class _Settings extends SettingsModel {
  _Settings()
      : super(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: false,
          biometricsEnabled: true,
          bitcoinElectrumNode: 'https://blockstream.info/api',
          nodeType: 'Blockstream',
          reviewDone: false,
          wallets: const [],
        ));

  @override
  Future<WalletConfig> addWallet(WalletConfig newWallet) async {
    state = state.copyWith(
        wallets: [...state.wallets, newWallet], activeWalletId: newWallet.id);
    return newWallet;
  }

  @override
  Future<void> setRecoveryCheckAddress(String walletId, String address) async {}
}

Widget _app({required RouterConfig<Object> router, List<Override>? overrides}) =>
    ProviderScope(
      overrides: overrides ?? const [],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp.router(
          builder: withKuteShellBar,
          routerConfig: router,
          theme: ThemeData(
              splashFactory: NoSplash.splashFactory,
              fontFamily: 'Inter',
              extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );

Future<void> _frames(WidgetTester tester, [int n = 12]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<(String, Map<String, Object>?)> events;

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    PasskeyFoundHandoff.debugReset();
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() {
    TrackingService.debugTrackObserver = null;
    PasskeyFoundHandoff.debugReset();
  });

  Map<String, Object>? last(String name) =>
      events.where((e) => e.$1 == name).map((e) => e.$2).lastOrNull;

  group('the phones\' start check', () {
    late List<PasskeyHome> asked;

    PasskeyStartCheck check(
            Map<PasskeyHome, Object> answers /* discovery or error */) =>
        PasskeyStartCheck(
          enabled: true,
          claimOnce: () => true,
          discover: (home) async {
            asked.add(home);
            final a = answers[home]!;
            if (a is PasskeyDiscovery) return a;
            throw a;
          },
        );

    setUp(() => asked = []);

    test('the order: Breez first, then Kute Money, as the restore asks',
        () {
      expect(PasskeyStartCheck.order,
          [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(PasskeyStartCheck.order, PasskeyHomes.restoreOrder(web: false));
    });

    test('wallets on Breez\'s home: Kute Money is not asked', () async {
      final found = await check({
        PasskeyHome.breez: _found(PasskeyHome.breez, ['Daily · 1']),
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(asked, [PasskeyHome.breez]);
      expect(found.single.home, PasskeyHome.breez);
      expect(found.single.credentialId, breezCred);
      expect(last('passkey_start_check'),
          {'result': 'found', 'passkey_home': 'breez'});
      expect(PasskeyFoundHandoff.homesChecked, {PasskeyHome.breez});
    });

    test('Breez first, then Kute Money only when Breez has no credential',
        () async {
      final found = await check({
        PasskeyHome.breez: _notFound,
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(found.single.home, PasskeyHome.kuteMoney);
      expect(found.single.credentialId, kuteCred);
      expect(last('passkey_start_check'),
          {'result': 'found', 'passkey_home': 'kutemoney'});
      expect(PasskeyFoundHandoff.homesChecked,
          {PasskeyHome.breez, PasskeyHome.kuteMoney});
    });

    test('a Breez passkey with no wallet listed: Kute Money is asked next',
        () async {
      final found = await check({
        PasskeyHome.breez: _found(PasskeyHome.breez, const []),
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(found.single.home, PasskeyHome.kuteMoney);
    });

    test('Breez\'s RP refused by the platform: Kute Money is asked next',
        () async {
      final found = await check({
        PasskeyHome.breez: PasskeyError.prf(PrfProviderError.configuration(
            'RP not configured for this app')),
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(found.single.home, PasskeyHome.kuteMoney);
    });

    test('none on either home: nothing, reported as none', () async {
      final found = await check(
          {PasskeyHome.breez: _notFound, PasskeyHome.kuteMoney: _notFound}).run();
      expect(found, isEmpty);
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(last('passkey_start_check'),
          {'result': 'none', 'passkey_home': 'kutemoney'});
    });

    test('the system sheet closed: stops there, reported as cancelled',
        () async {
      final found = await check({
        PasskeyHome.breez: _cancelled,
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(found, isEmpty);
      expect(asked, [PasskeyHome.breez]);
      expect(last('passkey_start_check'),
          {'result': 'cancelled', 'passkey_home': 'breez'});
    });

    test('any other failure: quiet, reported as error', () async {
      final found = await check({
        PasskeyHome.breez: StateError('boom'),
        PasskeyHome.kuteMoney: _found(PasskeyHome.kuteMoney, ['Savings · 1']),
      }).run();
      expect(found, isEmpty);
      expect(asked, [PasskeyHome.breez]);
      expect(last('passkey_start_check'),
          {'result': 'error', 'passkey_home': 'breez'});
    });

    test('off where it does not apply (the web)', () {
      expect(const PasskeyStartCheck(enabled: false).applies, isFalse);
    });
  });

  group('the hand-off', () {
    test('a held wallet is taken once, and never after the time limit', () {
      var now = DateTime(2026, 12, 1, 12);
      PasskeyFoundHandoff.clock = () => now;
      PasskeyFoundHandoff.holdRestore(_wallet(PasskeyHome.kuteMoney, 'Savings · 1'),
          walletCount: 0);
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0)?.label,
          'Savings · 1');
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
      PasskeyFoundHandoff.holdRestore(_wallet(PasskeyHome.kuteMoney, 'Savings · 1'),
          walletCount: 0);
      now = now.add(const Duration(minutes: 11));
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
    });

    test('a held pin is taken once, and never after the time limit', () {
      var now = DateTime(2026, 12, 1, 12);
      PasskeyFoundHandoff.clock = () => now;
      PasskeyFoundHandoff.holdCreate(PasskeyHome.kuteMoney, kuteCred,
          walletCount: 0);
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 0)?.credentialId,
          kuteCred);
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 0), isNull);
      PasskeyFoundHandoff.holdCreate(PasskeyHome.kuteMoney, kuteCred,
          walletCount: 0);
      now = now.add(const Duration(minutes: 11));
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 0), isNull);
    });

    test('review sequence 1: a pick from before a wallet was created never '
        'restores itself into Add wallet', () {
      // Start offer → Restore (held with no wallet) → … a wallet is created
      // in between → Add wallet → Restore within 10 minutes.
      PasskeyFoundHandoff.holdRestore(_wallet(PasskeyHome.kuteMoney, 'Savings · 1'),
          walletCount: 0);
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 1), isNull);
      // And it is gone, not just refused.
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
    });

    test('clear drops both hand-offs', () {
      PasskeyFoundHandoff.holdCreate(PasskeyHome.kuteMoney, kuteCred,
          walletCount: 0);
      PasskeyFoundHandoff.clear();
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 0), isNull);
      PasskeyFoundHandoff.holdRestore(_wallet(PasskeyHome.kuteMoney, 'Savings · 1'),
          walletCount: 0);
      PasskeyFoundHandoff.clear();
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
    });
  });

  group('the offer sheet', () {
    late PasskeyFoundChoice? result;
    late List<PasskeyHome> asked;

    Future<void> open(
      WidgetTester tester, {
      required List<FoundPasskeyWallet> wallets,
      bool web = false,
      bool? legacyKuteReachable,
      Object? other,
    }) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      result = null;
      asked = [];
      final router = GoRouter(routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () async {
                  result = await showPasskeyFoundOffer(
                    context,
                    wallets: wallets,
                    surface: PasskeyFoundSurface.start,
                    methodName: 'Face ID',
                    web: web,
                    legacyKuteReachable: legacyKuteReachable,
                    discoverOther: (home) async {
                      asked.add(home);
                      if (other is PasskeyDiscovery) return other;
                      throw other ?? _notFound;
                    },
                  );
                },
                child: const Text('OPEN'),
              ),
            ),
          ),
        ),
      ]);
      addTearDown(router.dispose);
      await tester.pumpWidget(_app(router: router));
      await tester.tap(find.text('OPEN'));
      await _frames(tester);
    }

    testWidgets('one Kute wallet: the copy, the wallet, both actions, and '
        '"Find older wallets"', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1710000000000')]);
      expect(find.text('We found your wallet'), findsOneWidget);
      expect(
          find.text('It is saved with your Face ID. Restore it, or create a '
              'new wallet.'),
          findsOneWidget);
      expect(find.text('Savings'), findsOneWidget);
      expect(find.text('Restore'), findsOneWidget);
      expect(find.text('Create a new wallet'), findsOneWidget);
      expect(find.text('Find older wallets'), findsOneWidget);
      expect(last('passkey_found_offer_shown'),
          {'surface': 'start', 'wallets': 1, 'passkey_home': 'kutemoney'});

      await tester.tap(find.text('Restore'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.restore);
      expect(result!.wallet!.home, PasskeyHome.kuteMoney);
      expect(last('passkey_found_offer_action'),
          {'surface': 'start', 'action': 'restore'});
    });

    testWidgets('"Find older wallets" adds the Breez wallets, each kept on its '
        'own home', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1710000000000')],
          other: _found(PasskeyHome.breez, ['Daily · 1700000000000']));
      await tester.tap(find.text('Find older wallets'));
      await _frames(tester);
      expect(asked, [PasskeyHome.breez]);
      expect(events.where((e) => e.$1 == 'passkey_found_offer_action').single.$2,
          {'surface': 'start', 'action': 'find_other_home'});
      expect(find.text('We found your wallets'), findsOneWidget);
      expect(find.text('Savings'), findsOneWidget);
      expect(find.text('Daily'), findsOneWidget);
      expect(find.text('Find older wallets'), findsNothing);
      // Several wallets: no single Restore; each row restores its own.
      expect(find.text('Restore'), findsNothing);

      await tester.tap(find.text('Daily'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.restore);
      expect(result!.wallet!.home, PasskeyHome.breez);
      expect(result!.wallet!.credentialId, breezCred);
    });

    testWidgets('"Create a new wallet" with both homes: pinned to Kute\'s',
        (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')],
          other: _found(PasskeyHome.breez, ['Daily · 1']));
      await tester.tap(find.text('Find older wallets'));
      await _frames(tester);
      await tester.tap(find.text('Create a new wallet'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.createNew);
      expect(result!.wallet!.home, PasskeyHome.kuteMoney);
      expect(result!.wallet!.credentialId, kuteCred);
    });

    testWidgets('the other home has nothing (or is closed): the list stays, '
        'the action goes', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')],
          other: _cancelled);
      await tester.tap(find.text('Find older wallets'));
      await _frames(tester);
      expect(find.text('We found your wallet'), findsOneWidget);
      expect(find.text('Savings'), findsOneWidget);
      expect(find.text('Find older wallets'), findsNothing);
      expect(result, isNull);
    });

    testWidgets('Breez wallets only: "Find newer wallets" asks Kute\'s home; '
        'Create a new wallet then carries no Breez pin', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.breez, 'Daily · 1')],
          other: _notFound);
      expect(find.text('Find newer wallets'), findsOneWidget);
      expect(find.text('Find older wallets'), findsNothing);
      await tester.tap(find.text('Find newer wallets'));
      await _frames(tester);
      expect(asked, [PasskeyHome.kuteMoney]);
      expect(find.text('Find newer wallets'), findsNothing);
      await tester.tap(find.text('Create a new wallet'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.createNew);
      expect(result!.wallet, isNull);
    });

    testWidgets('the other home already asked in this run: no action',
        (tester) async {
      PasskeyFoundHandoff.markChecked(PasskeyHome.breez);
      await open(tester, wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')]);
      expect(find.text('Find older wallets'), findsNothing);
    });

    testWidgets('the web never offers Breez, nor kutewallet.com where the '
        'page cannot reach it', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')], web: true);
      expect(find.text('Find older wallets'), findsNothing);
      expect(find.text('Find newer wallets'), findsNothing);
      expect(asked, isEmpty);
    });

    testWidgets('web: "Find older wallets" asks the legacy kutewallet.com '
        'home, and its wallet restores there', (tester) async {
      await open(tester,
          wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')],
          web: true,
          legacyKuteReachable: true,
          other: PasskeyDiscovery(
              labels: const ['Old · 1'],
              credentialId: breezCred,
              home: PasskeyHome.kute));
      expect(find.text('Find older wallets'), findsOneWidget);
      await tester.tap(find.text('Find older wallets'));
      await _frames(tester);
      expect(asked, [PasskeyHome.kute]);
      expect(find.text('Old'), findsOneWidget);
      // A new wallet still goes on Kute Money's passkey only.
      await tester.tap(find.text('Old'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.restore);
      expect(result!.wallet!.home, PasskeyHome.kute);
      expect(PasskeyHomes.markerFor(result!.wallet!.home), 'kute-1');
    });

    testWidgets('web, legacy wallets only in the list: never a new wallet on '
        'kutewallet.com', (tester) async {
      await open(tester,
          wallets: [
            FoundPasskeyWallet(
                label: 'Old · 1', home: PasskeyHome.kute, credentialId: null),
          ],
          web: true,
          legacyKuteReachable: true);
      expect(find.text('Find older wallets'), findsNothing);
      await tester.tap(find.text('Create a new wallet'));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.createNew);
      expect(result!.wallet, isNull);
    });

    testWidgets('the phones never ask the legacy kutewallet.com home',
        (tester) async {
      await open(tester,
          wallets: [
            FoundPasskeyWallet(
                label: 'Old · 1', home: PasskeyHome.kute, credentialId: null),
          ],
          legacyKuteReachable: true);
      expect(find.text('Find older wallets'), findsNothing);
      expect(find.text('Find newer wallets'), findsNothing);
      expect(asked, isEmpty);
    });

    testWidgets('dismissed: nothing chosen', (tester) async {
      await open(tester, wallets: [_wallet(PasskeyHome.kuteMoney, 'Savings · 1')]);
      await tester.tapAt(const Offset(20, 20));
      await _frames(tester);
      expect(result!.action, PasskeyFoundAction.dismissed);
      expect(last('passkey_found_offer_action'),
          {'surface': 'start', 'action': 'dismissed'});
    });
  });

  group('the start screen', () {
    late List<PasskeyHome> asked;
    late bool claimed;

    Future<GoRouter> pumpStart(WidgetTester tester,
        {List<String> kuteLabels = const ['Savings · 1710000000000'],
        LocalAuthentication? localAuth}) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final check = PasskeyStartCheck(
        enabled: true,
        claimOnce: () {
          if (claimed) return false;
          claimed = true;
          return true;
        },
        discover: (home) async {
          asked.add(home);
          if (home == PasskeyHome.kuteMoney && kuteLabels.isNotEmpty) {
            return _found(PasskeyHome.kuteMoney, kuteLabels);
          }
          throw _notFound;
        },
      );
      final router = GoRouter(initialLocation: '/start', routes: [
        GoRoute(
            path: '/start',
            builder: (_, __) =>
                Start(
                    passkeyCheck: check,
                    localAuth: localAuth ?? _FakeLocalAuth())),
        GoRoute(
            path: '/set_pin',
            builder: (_, __) => const Scaffold(body: Text('SET PIN'))),
      ]);
      addTearDown(router.dispose);
      final never = Completer<Settings>();
      await tester.pumpWidget(_app(
          router: router,
          overrides: [
            initialSettingsProvider.overrideWith((ref) => never.future)
          ]));
      await _frames(tester, 20);
      return router;
    }

    setUp(() {
      asked = [];
      claimed = false;
    });

    testWidgets('found: the offer opens; Restore goes to the PIN in recovery '
        'mode with the wallet held in memory', (tester) async {
      await pumpStart(tester);
      // Breez's home first (nothing there), then Kute Money's.
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(find.text('We found your wallet'), findsOneWidget);
      // Both homes were asked: no "Find older / newer wallets".
      expect(find.text('Find older wallets'), findsNothing);
      expect(find.text('Find newer wallets'), findsNothing);
      final container = ProviderScope.containerOf(
          tester.element(find.byType(Start)));
      await tester.tap(find.text('Restore'));
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      expect(container.read(recoveryModeProvider), isTrue);
      final held = PasskeyFoundHandoff.takeRestore(walletCount: 0)!;
      expect(held.label, 'Savings · 1710000000000');
      expect(held.credentialId, kuteCred);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('review sequence 2: Restore, back out of the PIN, then Log in: '
        'the pick is gone', (tester) async {
      final router = await pumpStart(tester);
      await tester.tap(find.text('Restore'));
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      router.pop();
      await _frames(tester, 20);
      expect(find.byType(Start), findsOneWidget);
      // Backing out alone drops it.
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
      // Held again, then Log in (another flow) drops it too.
      PasskeyFoundHandoff.holdRestore(_wallet(PasskeyHome.kuteMoney, 'Savings · 1'),
          walletCount: 0);
      await tester.tap(find.text('Log in'));
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      expect(PasskeyFoundHandoff.takeRestore(walletCount: 0), isNull);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('Create account tapped on Start drops a held pin',
        (tester) async {
      await pumpStart(tester, kuteLabels: const []);
      PasskeyFoundHandoff.holdCreate(PasskeyHome.kuteMoney, kuteCred,
          walletCount: 0);
      await tester.tap(kuteBarPrimary);
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 0), isNull);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('a tap on Log in while the unlock name is read: no offer over '
        'the PIN screen', (tester) async {
      final probe = Completer<List<BiometricType>>();
      await pumpStart(tester, localAuth: _SlowLocalAuth(probe.future));
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(find.text('We found your wallet'), findsNothing);
      await tester.tap(find.text('Log in'));
      await _frames(tester, 20);
      probe.complete(const [BiometricType.face]);
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      expect(find.text('We found your wallet'), findsNothing);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('Create a new wallet: the normal create path, pinned to the '
        'found Kute passkey', (tester) async {
      await pumpStart(tester);
      final container = ProviderScope.containerOf(
          tester.element(find.byType(Start)));
      await tester.tap(find.text('Create a new wallet'));
      await _frames(tester, 20);
      expect(find.text('SET PIN'), findsOneWidget);
      expect(container.read(recoveryModeProvider), isFalse);
      expect(PasskeyFoundHandoff.offeredThisSession, isTrue);
      final held = PasskeyFoundHandoff.takeCreate(walletCount: 0)!;
      expect(held.home, PasskeyHome.kuteMoney);
      expect(held.credentialId, kuteCred);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('none: nothing on screen changes', (tester) async {
      await pumpStart(tester, kuteLabels: const []);
      expect(asked, [PasskeyHome.breez, PasskeyHome.kuteMoney]);
      expect(find.text('We found your wallet'), findsNothing);
      expect(find.text('Log in'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('only once per install', (tester) async {
      claimed = true; // an earlier open already ran it
      await pumpStart(tester);
      expect(asked, isEmpty);
      expect(find.text('We found your wallet'), findsNothing);
      await tester.pump(const Duration(seconds: 3));
    });
  });

  group('Create account', () {
    late FakeKeychain keychain;
    late List<String> order;
    late List<Uint8List?> pinnedTo;

    setUp(() {
      keychain = FakeKeychain();
      SecretStores.debugOverride(
          local: keychain.local, synced: keychain.synced);
      order = [];
      pinnedTo = [];
    });
    tearDown(SecretStores.debugReset);

    Future<_Settings> pumpChoice(WidgetTester tester,
        {List<String> labels = const ['Savings · 1710000000000'],
        Object? discoverError,
        bool web = false}) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final settings = _Settings();
      Wallet w(String label) => Wallet(
          seed: Seed.mnemonic(mnemonic: phrase, passphrase: null),
          label: label);
      final ceremonies = PasskeyCeremonies(
        signIn: (l) async => throw UnimplementedError(),
        register: (l, n) async => throw UnimplementedError(),
        hasLegacyCredential: () async => false,
        hasKnownCredential: () async => false,
        cacheLabel: (_) async {},
        scheduleProvisioning: ({
          required mnemonic,
          required walletId,
          required evmDerivationVersion,
        }) {},
        kute: PasskeyHomeCeremonies(
          platformRefusesRp: () async => false,
          signIn: (l) async {
            order.add('sign_in');
            return w(l);
          },
          register: (l, n) async {
            order.add('register');
            return w(l);
          },
          discover: () async {
            order.add('discover');
            if (discoverError != null) throw discoverError;
            return _found(PasskeyHome.kuteMoney, labels);
          },
          signInOnCredential: (l, id) async {
            order.add('sign_in_on');
            pinnedTo.add(id);
            return w(l);
          },
          hasKnownCredential: () async => false,
          markPending: (_) async {},
          publishLabel: (_) {},
          breezFallback: !web,
          tapBeforeFoundSignIn: web,
        ),
      );
      final router = GoRouter(initialLocation: '/passkey_choice', routes: [
        GoRoute(
            path: '/passkey_choice',
            builder: (_, __) => PasskeyChoice(
                  nextRoute: '/home',
                  ceremonies: ceremonies,
                  localAuth: _FakeLocalAuth(),
                )),
        GoRoute(
            path: '/home',
            builder: (_, __) => const Scaffold(body: Text('HOME'))),
        GoRoute(
            path: '/recover_wallet',
            builder: (_, __) => const Scaffold(body: Text('RECOVER'))),
      ]);
      addTearDown(router.dispose);
      await tester.pumpWidget(_app(router: router, overrides: [
        settingsProvider.overrideWith((ref) => settings),
        breezSDKProvider.overrideWith((ref) async =>
            BreezSdkSpark.forTesting(connectSdk: (_) async => throw 'test')),
      ]));
      await tester.pumpAndSettle();
      return settings;
    }

    testWidgets('nothing known and wallets found: the offer, nothing created',
        (tester) async {
      final settings = await pumpChoice(tester);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      expect(order, ['discover']);
      expect(find.text('We found your wallet'), findsOneWidget);
      expect(settings.state.wallets, isEmpty);
      expect(last('passkey_found_offer_shown'),
          {'surface': 'create', 'wallets': 1, 'passkey_home': 'kutemoney'});
      // Kute's home was asked: "Find older wallets" asks Breez's.
      expect(find.text('Find older wallets'), findsOneWidget);
    });

    testWidgets('"Create a new wallet": a new label pinned to the found '
        'credential, nothing registered', (tester) async {
      final settings = await pumpChoice(tester);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      await tester.tap(find.text('Create a new wallet'));
      await _frames(tester, 30);
      expect(order, ['discover', 'sign_in_on']);
      expect(pinnedTo.single, kuteCred);
      final saved = settings.state.wallets.single;
      expect(saved.passkeyProvider, PasskeyHomes.markerKuteMoney);
      expect(saved.passkeyLabel, isNot('Savings · 1710000000000'));
      expect(find.text('HOME'), findsOneWidget);
      expect(last('passkey_found_offer_action'),
          {'surface': 'create', 'action': 'create_new'});
    });

    testWidgets('Restore: the existing restore, the wallet in hand',
        (tester) async {
      final settings = await pumpChoice(tester);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      await tester.tap(find.text('Restore'));
      await _frames(tester, 20);
      expect(find.text('RECOVER'), findsOneWidget);
      expect(settings.state.wallets, isEmpty);
      final held = PasskeyFoundHandoff.takeRestore(walletCount: 0)!;
      expect(held.label, 'Savings · 1710000000000');
      expect(held.home, PasskeyHome.kuteMoney);
      expect(held.credentialId, kuteCred);
    });

    testWidgets('dismissed: nothing created, Continue works again, and the '
        'next Continue signs in as before', (tester) async {
      final settings = await pumpChoice(tester);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      await tester.tapAt(const Offset(20, 20));
      await _frames(tester);
      expect(settings.state.wallets, isEmpty);
      expect(kuteBarPrimaryProbe(tester).onPressed, isNotNull);
      await tester.tap(kuteBarPrimary);
      await _frames(tester, 30);
      expect(order, ['discover', 'sign_in']);
      expect(settings.state.wallets, hasLength(1));
    });

    testWidgets('the discovery fails (relays unreachable): the connection '
        'message, nothing created, no 12-word wallet, Continue works again',
        (tester) async {
      final settings = await pumpChoice(tester,
          discoverError: PasskeyError.relayConnectionFailed('offline'));
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      expect(order, ['discover']);
      expect(settings.state.wallets, isEmpty);
      expect(find.text('You seem to be offline. Check your connection and '
          'try again.'), findsOneWidget);
      expect(kuteBarPrimaryProbe(tester).onPressed, isNotNull);
      expect(last('passkey_found_discovery_failed'), isNotNull);
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('web, a passkey with no wallet: one confirmation, and its '
        'Continue runs the pinned sign-in', (tester) async {
      final settings =
          await pumpChoice(tester, labels: const [], web: true);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      expect(order, ['discover']);
      expect(find.text('Create your wallet'), findsOneWidget);
      await tester.tap(find.descendant(
          of: find.byType(CustomAlertDialog),
          matching: find.text('Continue')));
      await _frames(tester, 30);
      expect(order, ['discover', 'sign_in_on']);
      expect(pinnedTo.single, kuteCred);
      expect(settings.state.wallets.single.passkeyProvider,
          PasskeyHomes.markerKuteMoney);
    });

    testWidgets('web, the confirmation cancelled: nothing created, and the '
        'retry signs in on that passkey without a second discovery',
        (tester) async {
      final settings =
          await pumpChoice(tester, labels: const [], web: true);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      await tester.tap(find.text('Cancel'));
      await _frames(tester);
      expect(settings.state.wallets, isEmpty);
      await tester.tap(kuteBarPrimary);
      await _frames(tester, 30);
      expect(order, ['discover', 'sign_in_on']);
      expect(pinnedTo.single, kuteCred);
      expect(settings.state.wallets, hasLength(1));
    });

    testWidgets('phones, a passkey with no wallet: no confirmation',
        (tester) async {
      final settings = await pumpChoice(tester, labels: const []);
      await tester.tap(kuteBarPrimary);
      await _frames(tester, 30);
      expect(find.text('Create your wallet'), findsNothing);
      expect(order, ['discover', 'sign_in_on']);
      expect(settings.state.wallets, hasLength(1));
    });

    testWidgets('entered by another route: a stale start-screen pin is '
        'dropped, not used', (tester) async {
      // Held for a flow with no wallet, then this screen opens with one.
      PasskeyFoundHandoff.holdCreate(PasskeyHome.kuteMoney, kuteCred,
          walletCount: 5);
      await pumpChoice(tester);
      expect(PasskeyFoundHandoff.takeCreate(walletCount: 5), isNull);
      await tester.tap(kuteBarPrimary);
      await _frames(tester);
      // Not pinned: the discovery ran.
      expect(order, ['discover']);
    });
  });
}
