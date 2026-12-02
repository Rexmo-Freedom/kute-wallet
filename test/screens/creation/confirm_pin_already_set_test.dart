// A PIN that can never be saved here (this device already has one and the
// wallets it guards: PinAlreadySetException) must not leave the person on a
// "try again" toast. The normal start takes over: splash, then the PIN
// screen. Any other failure still shows the toast and stays.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/auth_model.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/creation/confirm_pin.dart';
import 'package:kute/screens/creation/set_pin.dart';
import 'package:kute/screens/shared/custom_keypad.dart';
import 'package:kute/services/secure/flutter_secret_store.dart';
import 'package:kute/services/secure/storage_bootstrap.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

import '../../helpers/kute_bar_test_support.dart';
import '../../services/support/fake_secret_store.dart';

/// setPinAsync always refused with [error].
class _RefusingAuth extends AuthModel {
  _RefusingAuth(this.error);
  final Object error;
  int calls = 0;

  @override
  Future<void> setPinAsync(String pin, {bool replace = false}) async {
    calls++;
    throw error;
  }
}

Settings _withWallet() => Settings(
      wallets: [WalletConfig(id: 'w1', name: 'Spending')],
      activeWalletId: 'w1',
      currency: 'USD',
      language: 'en',
      btcFormat: 'sats',
      backup: true,
      biometricsEnabled: false,
      bitcoinElectrumNode: 'ssl://example.com:50002',
      nodeType: 'electrum',
      reviewDone: true,
    );

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory hive;

  setUpAll(() async {
    hive = await Directory.systemTemp.createTemp('confirm_pin_already_set');
    Hive.init(hive.path);
    await Hive.openBox('settings');
  });
  tearDownAll(() async {
    await Hive.close();
    await hive.delete(recursive: true);
  });

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    final keychain = FakeKeychain();
    SecretStores.debugOverride(local: keychain.local, synced: keychain.synced);
  });
  tearDown(SecretStores.debugReset);

  Future<(ProviderContainer, GoRouter)> pump(
      WidgetTester tester, AuthModel auth) async {
    const size = Size(390, 844);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer(overrides: [
      settingsProvider.overrideWith((ref) => SettingsModel(_withWallet())),
      storageBootStateProvider.overrideWith((ref) => StorageBootState.ok),
      authModelProvider.overrideWith((ref) => auth),
      pinProvider.overrideWith((ref) => '123456'),
      // "Log in" on the start screen: the restore path.
      recoveryModeProvider.overrideWith((ref) => true),
    ]);
    addTearDown(container.dispose);
    final router = GoRouter(initialLocation: '/confirm_pin', routes: [
      GoRoute(
          path: '/confirm_pin', builder: (_, __) => const ConfirmPin()),
      GoRoute(
          path: '/splash',
          builder: (_, __) => const Scaffold(body: Text('route:splash'))),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: KuteLayout.designSizeFor(size),
        builder: (_, __) => MaterialApp.router(
          builder: withKuteShellBar,
          routerConfig: router,
          theme: ThemeData(
              fontFamily: 'Inter', extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ));
    await _settle(tester);
    return (container, router);
  }

  Future<void> confirm(WidgetTester tester) async {
    for (final d in '123456'.split('')) {
      await tester.tap(find.descendant(
          of: find.byType(CustomKeypad), matching: find.text(d)));
      await tester.pump();
    }
    await _settle(tester);
    kuteBarPrimaryContext(tester).onPrimary!();
    await _settle(tester);
  }

  String location(GoRouter r) =>
      r.routerDelegate.currentConfiguration.uri.toString();

  testWidgets('PIN already set: no toast, the normal start (splash, then '
      'the PIN screen) takes over', (tester) async {
    final auth = _RefusingAuth(const PinAlreadySetException());
    final (container, router) = await pump(tester, auth);
    await confirm(tester);
    expect(auth.calls, 1);
    expect(location(router), '/splash');
    expect(find.text('route:splash'), findsOneWidget);
    expect(find.text("Couldn't save your PIN. Please try again."),
        findsNothing);
    expect(container.read(pinProvider), '');
    expect(container.read(recoveryModeProvider), isFalse);
    expect(container.read(confirmPinLoadingProvider), isFalse);
  });

  testWidgets('an unreadable PIN is not absent either: splash owns it',
      (tester) async {
    final auth = _RefusingAuth(const PinAlreadySetException(unreadable: true));
    final (_, router) = await pump(tester, auth);
    await confirm(tester);
    expect(location(router), '/splash');
  });

  testWidgets('any other failure: the toast, and the screen stays',
      (tester) async {
    final auth = _RefusingAuth(StateError('disk full'));
    final (container, router) = await pump(tester, auth);
    await confirm(tester);
    expect(location(router), '/confirm_pin');
    expect(find.text("Couldn't save your PIN. Please try again."),
        findsOneWidget);
    expect(container.read(confirmPinLoadingProvider), isFalse);
  });
}
