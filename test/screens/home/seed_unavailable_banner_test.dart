import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/breez/sdk_instance.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/home/components/seed_unavailable_banner.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<ProviderContainer> pump(WidgetTester tester, Object error,
      {List<Override> overrides = const []}) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer(overrides: [
      breezSDKProvider
          .overrideWith((ref) => Future<BreezSdkSpark>.error(error)),
      ...overrides,
    ]);
    addTearDown(container.dispose);
    final router = GoRouter(initialLocation: '/home', routes: [
      GoRoute(
          path: '/home',
          builder: (_, __) => const Scaffold(
              body: Column(children: [SeedUnavailableBanner()]))),
      GoRoute(
          path: '/restore_secrets',
          builder: (_, state) =>
              Scaffold(body: Text('route:restore_secrets ${state.extra}'))),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp.router(
          routerConfig: router,
          theme: ThemeData(
              fontFamily: 'Inter', extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ));
    await tester.pumpAndSettle();
    return container;
  }

  Settings passkeySettings() => Settings(
        currency: 'USD',
        language: 'en',
        btcFormat: 'sats',
        backup: false,
        biometricsEnabled: false,
        bitcoinElectrumNode: '',
        nodeType: 'Blockstream',
        reviewDone: true,
        wallets: [
          WalletConfig(
              id: 'w1',
              name: 'Spending',
              isPasskey: true,
              passkeyLabel: 'Spending · 1796144089000',
              passkeyProvider: 'kute-1'),
        ],
        activeWalletId: 'w1',
      );

  testWidgets('an unreadable spending seed links to Restore wallets',
      (tester) async {
    await pump(
        tester, const SeedUnavailableException(SeedUnavailableReason.storage));
    expect(find.text('This wallet needs to be restored on this phone.'),
        findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('seed-unavailable-banner')));
    await tester.pumpAndSettle();
    expect(find.textContaining('route:restore_secrets'), findsOneWidget);
    expect(find.textContaining('walletUnavailable'), findsOneWidget);
  });

  testWidgets('a locked session or another error shows no banner',
      (tester) async {
    for (final error in [const SeedLockedException(), StateError('offline')]) {
      await pump(tester, error);
      expect(
          find.byKey(const ValueKey('seed-unavailable-banner')), findsNothing);
    }
  });

  testWidgets(
      'web: a passkey wallet whose seed cache is gone asks for one tap, '
      'which runs the passkey check and connects', (tester) async {
    final checked = <String>[];
    var fail = true;
    final container = await pump(
      tester,
      const PasskeyCeremonyNeededException(),
      overrides: [
        settingsProvider.overrideWith((_) => SettingsModel(passkeySettings())),
        walletOpenPasskeyCheckProvider.overrideWithValue((label) async {
          checked.add(label);
          if (fail) throw StateError('NotAllowedError');
        }),
      ],
    );
    // The login flow's own words, never the restore banner.
    expect(find.text('Confirm to open Spending.'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);
    expect(
        find.byKey(const ValueKey('seed-unavailable-banner')), findsNothing);
    // A cancelled check leaves the card for another tap.
    await tester.tap(find.byKey(const ValueKey('wallet-open-tap-notice')));
    await tester.pumpAndSettle();
    expect(checked, ['Spending · 1796144089000']);
    expect(find.text('Confirm to open Spending.'), findsOneWidget);
    // The next tap's check succeeds: the connect runs again.
    var reconnects = 0;
    container.listen(breezSDKProvider, (_, next) {
      if (next.isLoading) reconnects++;
    });
    fail = false;
    await tester.tap(find.byKey(const ValueKey('wallet-open-tap-notice')));
    await tester.pump();
    expect(checked, hasLength(2));
    expect(reconnects, greaterThan(0));
  });
}
