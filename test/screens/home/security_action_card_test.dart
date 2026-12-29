import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/wallet_backup_provider.dart';
import 'package:kute/screens/home/bitcoin_home_panes.dart';
import 'package:kute/screens/home/home_wallet_switcher.dart';
import 'package:kute/screens/shared/kute_notice_card.dart';
import 'package:kute/screens/shared/kute_success_overlay.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/theme/app_theme.dart';

import '../../helpers/kute_bar_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => KuteConfirmation.debugFeedbackOverride = () async {});
  tearDown(() => KuteConfirmation.debugFeedbackOverride = null);

  /// Labels the passkey reminder ran for, and what each run returns.
  late List<String> runs;
  late PasskeyLabelBackupResult runResult;
  setUp(() {
    runs = [];
    runResult = const PasskeyLabelBackupResult(
        succeeded: true, cancelled: false, republished: 1);
  });

  Future<void> pump(WidgetTester tester, WalletConfig? pending,
      {bool dark = false,
      double width = 430,
      Widget? body,
      Set<String> pendingLabels = const {}}) async {
    tester.view.physicalSize = Size(width, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer(overrides: [
      pendingSpendingWalletBackupProvider.overrideWithValue(pending),
      passkeyPendingLabelsProvider.overrideWithValue(pendingLabels),
      passkeyLabelBackupRunnerProvider
          .overrideWithValue((label, {required surface}) async {
        runs.add(label);
        return runResult;
      }),
    ]);
    addTearDown(container.dispose);
    final router = GoRouter(initialLocation: '/home', routes: [
      GoRoute(
          path: '/home',
          builder: (_, __) => Scaffold(
              body: body ??
                  Column(children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: const SecurityActionCard(),
                    ),
                  ]))),
      GoRoute(
          path: '/backup_wallet',
          builder: (_, state) =>
              Scaffold(body: Text('route:backup_wallet ${state.extra}'))),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp.router(
          routerConfig: router,
          theme: ThemeData(
              fontFamily: 'Inter',
              brightness: dark ? Brightness.dark : Brightness.light,
              extensions: [
                dark ? AppColorsExtension.dark() : AppColorsExtension.light()
              ]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // Done is the shell bar over the navigator.
          builder: withKuteShellBar,
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  final wallet = WalletConfig(id: 'w1', name: 'Spending', sparkEnabled: true);

  const link = SecurityActionCard.inline();
  final linkButton = find.byKey(const ValueKey('activity-backup-link'));
  for (final width in [320.0, 820.0, 1440.0]) {
    testWidgets('Activity link at width $width, no card or extra copy',
        (tester) async {
      final body = width >= 1000
          ? BitcoinActivityPane(
              onRefresh: () async {},
              empty: false,
              list: (_, __) =>
                  const SliverToBoxAdapter(child: Text('Activity rows')),
              activityFooter: link,
            )
          : const Column(children: [Text('Activity rows'), link]);
      await pump(tester, wallet, body: body, width: width, dark: width == 820);
      expect(find.byType(KuteNoticeCard), findsNothing);
      expect(find.text('In case you lose your phone'), findsNothing);
      expect(find.text('Back up'), findsNothing);
      expect(find.text('Back up your wallet'), findsOneWidget);
      expect(
          tester.getRect(linkButton).top,
          greaterThanOrEqualTo(
              tester.getRect(find.text('Activity rows')).bottom));
      expect(tester.getSize(linkButton).height, greaterThanOrEqualTo(44));
      // Ahem assigns a full em to each character, even spaces. The button
      // follows the label plus its hit padding instead of filling the row.
      expect(
          tester.getSize(linkButton).width,
          closeTo(
              tester.getSize(find.text('Back up your wallet')).width + 32, 1));
      expect(tester.getSize(linkButton).width, lessThan(width));
      expect(tester.takeException(), isNull);
      await tester.tap(linkButton);
      await tester.pumpAndSettle();
      expect(find.text('route:backup_wallet w1'), findsOneWidget);
    });
  }

  testWidgets('Activity footer takes no space after backup', (tester) async {
    await pump(tester, null, body: const Column(children: [link]));
    expect(linkButton, findsNothing);
    expect(tester.getSize(find.byType(SecurityActionCard)).height, 0);
  });

  for (final dark in [false, true]) {
    testWidgets(
        'the backup reminder is one compact row with a single action '
        '(${dark ? 'dark' : 'light'})', (tester) async {
      await pump(tester, wallet, dark: dark);
      expect(find.text('Back up your wallet'), findsOneWidget);
      expect(find.text('In case you lose your phone'), findsOneWidget);
      expect(find.text('Back up'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
      // No animated border sweep any more.
      expect(
          find.descendant(
              of: find.byType(SecurityActionCard),
              matching: find.byType(CustomPaint)),
          findsNothing);
      // No taller than the old two-line card (about 80 at this size).
      expect(tester.getSize(find.byType(SecurityActionCard)).height,
          lessThanOrEqualTo(72));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the row and its button both open the backup flow',
      (tester) async {
    await pump(tester, wallet);
    await tester.tap(find.text('Back up'));
    await tester.pumpAndSettle();
    expect(find.text('route:backup_wallet w1'), findsOneWidget);

    await pump(tester, wallet);
    await tester.tap(find.text('Back up your wallet'));
    await tester.pumpAndSettle();
    expect(find.text('route:backup_wallet w1'), findsOneWidget);
  });

  final passkey = WalletConfig(
      id: 'p1',
      name: 'Spending',
      sparkEnabled: true,
      isPasskey: true,
      passkeyLabel: 'Spending Wallet · 1',
      passkeyProvider: 'breez-0.17',
      backedUp: false);

  testWidgets('Activity link publishes a passkey label without showing words',
      (tester) async {
    await pump(tester, passkey, body: link);
    expect(find.text('Finish saving this wallet'), findsOneWidget);
    expect(find.byType(KuteNoticeCard), findsNothing);
    await tester.tap(linkButton);
    await tester.pumpAndSettle();
    expect(runs, ['Spending Wallet · 1']);
    expect(find.textContaining('route:backup_wallet'), findsNothing);
    expect(find.byType(KuteConfirmation), findsOneWidget);
  });

  testWidgets('an unpublished passkey label asks for one passkey confirmation',
      (tester) async {
    await pump(tester, passkey);
    expect(find.text('Finish saving this wallet'), findsOneWidget);
    expect(find.text('Saves its name, never your keys'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);
    expect(tester.getSize(find.byType(SecurityActionCard)).height,
        lessThanOrEqualTo(72));

    await tester.tap(find.text('Confirm'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    // The ceremony ran for this wallet's label; no words were revealed.
    expect(runs, ['Spending Wallet · 1']);
    expect(find.textContaining('route:backup_wallet'), findsNothing);
    // Done is the shared result sheet the words backup ends on, not a
    // toast: the title, the wallet, Done closes it.
    expect(find.byType(KuteConfirmation), findsOneWidget);
    expect(find.text('Wallet backed up'), findsOneWidget);
    expect(
        find.descendant(
            of: find.byType(KuteConfirmation), matching: find.text('Spending')),
        findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    await tester.tap(kuteBarPrimaryWithText('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(KuteConfirmation), findsNothing);
  });

  testWidgets('a failed confirmation keeps the reminder and says so',
      (tester) async {
    runResult = const PasskeyLabelBackupResult(
        succeeded: false, cancelled: false, republished: 0);
    await pump(tester, passkey);
    await tester.tap(find.text('Finish saving this wallet'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
        find.text("Couldn't save this wallet's name. Check your "
            'connection and try again.'),
        findsOneWidget);
    expect(find.text('Finish saving this wallet'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(runs, hasLength(1));
  });

  testWidgets('a backed-up passkey wallet with a pending label still asks',
      (tester) async {
    await pump(tester, passkey.copyWith(backedUp: true),
        pendingLabels: const {'Spending Wallet · 1'});
    expect(find.text('Finish saving this wallet'), findsOneWidget);
  });

  testWidgets('an unbacked legacy passkey wallet opens the words backup',
      (tester) async {
    final legacy = WalletConfig(
        id: 'l1',
        name: 'Spending',
        sparkEnabled: true,
        isPasskey: true,
        backedUp: false);
    await pump(tester, legacy);
    expect(find.text('Back up your wallet'), findsOneWidget);
    await tester.tap(find.text('Back up'));
    await tester.pumpAndSettle();
    expect(find.text('route:backup_wallet l1'), findsOneWidget);
    expect(runs, isEmpty);
  });

  testWidgets('nothing shows once the wallet is backed up', (tester) async {
    await pump(tester, null);
    expect(find.text('Back up your wallet'), findsNothing);
    expect(tester.getSize(find.byType(SecurityActionCard)).height, 0);
  });
}
