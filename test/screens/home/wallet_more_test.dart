import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/shell_wallet_provider.dart';
import 'package:kute/screens/home/shell_venue_tabs.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/home/wallet_task.dart' show WalletAsset;
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/usd/usd_account_screen.dart' show InvestmentsTab;
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/theme/app_theme.dart';

class _Policy extends Fake implements RuntimeCapabilitiesService {
  _Policy(this.allowed);
  final Set<String> allowed;
  @override
  bool allows(String id) => allowed.contains(id);
}

Finder _row(String key) => find.byKey(ValueKey('wallet-more-$key'));

Future<void> _open(
  WidgetTester tester, {
  Size size = const Size(402, 874),
  bool watchOnly = false,
  List<String>? drawer,
  bool pinned = false,
  Set<String> allowed = const {},
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(OpenOnce.reset);
  final router = GoRouter(routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => Scaffold(
        body: Consumer(builder: (context, ref, _) {
          if (pinned) {
            return SizedBox(
                width: 262,
                child: WalletSidebar(
                    asset: WalletAsset.dollars,
                    onHome: () => drawer!.add('home'),
                    onClose: () => drawer!.add('close'),
                    onActivity: () => drawer!.add('activity'),
                    onScan: () => drawer!.add('scan'),
                    onPortfolio: () => drawer!.add('portfolio'),
                    onBitcoin: () => drawer!.add('bitcoin'),
                    onDollars: () => drawer!.add('dollars')));
          }
          return TextButton(
            onPressed: () => drawer == null
                ? showWalletMore(context, ref)
                : showWalletSidebar(context, ref,
                    onHome: () => drawer.add('home'),
                    onActivity: () => drawer.add('activity'),
                    onScan: () => drawer.add('scan'),
                    onPortfolio: () => drawer.add('portfolio'),
                    onBitcoin: () => drawer.add('bitcoin'),
                    onDollars: () => drawer.add('dollars')),
            child: const Text('Open'),
          );
        }),
      ),
    ),
    for (final name in ['settings', 'affiliate'])
      GoRoute(
          path: '/$name',
          builder: (_, __) => Scaffold(body: Text('opened $name'))),
    for (final (name, tab) in [
      ('polymarket', InvestmentsTab.predictions),
      ('hyperliquid', InvestmentsTab.investing)
    ])
      GoRoute(
        path: '/$name',
        redirect: (context, _) => spendingVenueRedirect(context, tab),
        builder: (_, __) => Scaffold(body: Text('opened Ledger $name')),
      ),
    GoRoute(
        path: '/usd',
        builder: (_, state) => Scaffold(body: Text(state.uri.toString()))),
  ]);
  addTearDown(router.dispose);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      runtimeCapabilitiesProvider.overrideWithValue(_Policy(allowed)),
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: true,
            activeWalletId: 'spending',
            wallets: [
              WalletConfig(id: 'spending', name: 'Spending'),
              WalletConfig(
                  id: 'watch',
                  name: 'Watch',
                  sparkEnabled: false,
                  isWatchOnly: true),
            ],
          ))),
      if (watchOnly) shellWalletIdProvider.overrideWith((_) => 'watch'),
    ],
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      builder: (_, __) => MaterialApp.router(
        theme: ThemeData(extensions: [AppColorsExtension.light()]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        routerConfig: router,
      ),
    ),
  ));
  await tester.pumpAndSettle();
  if (pinned) return;
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

Finder _sidebar(String name) => find.byKey(ValueKey('wallet-sidebar-$name'));

void main() {
  testWidgets('Narrow drawer dismisses before the wallet handles the action',
      (tester) async {
    final taps = <String>[];
    await _open(tester,
        size: const Size(320, 568),
        drawer: taps,
        allowed: {'hyperliquid.browse'});
    expect(_sidebar('investing'), findsOneWidget);
    expect(_sidebar('predictions'), findsNothing);
    await tester.ensureVisible(_sidebar('dollars'));
    await tester.tap(_sidebar('dollars'));
    await tester.pumpAndSettle();
    expect(taps, ['dollars']);
    expect(_sidebar('home'), findsNothing);
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(_sidebar('close'));
    await tester.pumpAndSettle();
    expect(_sidebar('home'), findsNothing);
    expect(taps, ['dollars']);
  });
  testWidgets(
      'Fixed sidebar uses callbacks without dismissing or pushing another wallet',
      (tester) async {
    final taps = <String>[];
    await _open(tester,
        size: const Size(1366, 800), drawer: taps, pinned: true);
    expect(_sidebar('predictions'), findsNothing);
    expect(_sidebar('investing'), findsNothing);
    for (final id in [
      'home',
      'activity',
      'scan',
      'bitcoin',
      'dollars',
      'portfolio',
      'close'
    ]) {
      await tester.tap(_sidebar(id));
      await tester.pumpAndSettle();
    }
    expect(taps, [
      'home',
      'activity',
      'scan',
      'bitcoin',
      'dollars',
      'portfolio',
      'close'
    ]);
    expect(_sidebar('home'), findsOneWidget);
    expect(_sidebar('settings').hitTestable(), findsOneWidget);
  });
  testWidgets(
      'Mobile navigation cannot link a watch-only wallet to markets or dollars',
      (tester) async {
    await _open(tester,
        watchOnly: true,
        drawer: [],
        allowed: {'hyperliquid.browse', 'polymarket.browse'});
    for (final name in [
      'bitcoin',
      'dollars',
      'portfolio',
      'investing',
      'predictions'
    ]) {
      expect(_sidebar(name), findsNothing);
    }
    await tester.tap(_sidebar('settings'));
    await tester.pumpAndSettle();
    expect(find.text('opened settings'), findsOneWidget);
  });

  testWidgets('Unavailable funding, referrals and markets leave no dead ends',
      (tester) async {
    await _open(tester);
    expect(find.text('More'), findsOneWidget);
    for (final id in ['addMoney', 'referrals', 'investing', 'predictions']) {
      expect(_row(id), findsNothing);
    }
    for (final id in [
      'search',
      'activity',
      'goals',
      'portfolio',
      'wallets',
      'settings',
      'support'
    ]) {
      expect(_row(id), findsOneWidget);
    }
    await tester.tap(_row('settings'));
    await tester.pumpAndSettle();
    expect(find.text('opened settings'), findsOneWidget);
    expect(find.byType(WalletMoreGlyph), findsNothing);
  });

  testWidgets('Watch-only accounts never borrow spending views',
      (tester) async {
    await _open(tester,
        watchOnly: true,
        size: const Size(820, 1024),
        allowed: {'hyperliquid.browse', 'polymarket.browse'});
    for (final id in ['portfolio', 'goals', 'investing', 'predictions']) {
      expect(_row(id), findsNothing);
    }
    expect(_row('wallets'), findsOneWidget);
    expect(_row('activity'), findsOneWidget);
    expect(find.byType(AppBottomSheetCloseButton), findsOneWidget);
    await tester.tap(find.byType(AppBottomSheetCloseButton));
    await tester.pumpAndSettle();
    expect(find.byType(WalletMoreGlyph), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('All eligible destinations fit via scroll on a short phone',
      (tester) async {
    await _open(tester, size: const Size(320, 568), allowed: {
      'onramp.cashapp',
      'affiliate.program',
      'hyperliquid.browse',
      'polymarket.browse'
    });
    for (final id in ['addMoney', 'referrals', 'investing', 'predictions']) {
      expect(_row(id), findsOneWidget);
    }
    await tester.ensureVisible(_row('support'));
    await tester.pumpAndSettle();
    expect(_row('support').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Referrals open the existing affiliate route when available',
      (tester) async {
    await _open(tester, allowed: {'affiliate.program'});
    await tester.tap(_row('referrals'));
    await tester.pumpAndSettle();
    expect(find.text('opened affiliate'), findsOneWidget);
  });

  testWidgets('A wallet change discards a pending market selection',
      (tester) async {
    await _open(tester, allowed: {'hyperliquid.browse'});
    final container = ProviderScope.containerOf(
        tester.element(_row('investing')),
        listen: false);
    final press =
        await tester.startGesture(tester.getCenter(_row('investing')));
    container.read(shellWalletIdProvider.notifier).state = 'watch';
    await press.up();
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(find.byType(WalletMoreGlyph), findsNothing);
  });

  for (final (destination, capability, other) in [
    ('predictions', 'polymarket.browse', 'investing'),
    ('investing', 'hyperliquid.browse', 'predictions')
  ]) {
    testWidgets('Desktop menu opens $destination on the same Dollars balance',
        (tester) async {
      await _open(tester, size: const Size(1440, 900), allowed: {capability});
      expect(_row(other), findsNothing);
      await tester.ensureVisible(_row(destination));
      await tester.pumpAndSettle();
      await tester.tap(_row(destination));
      await tester.pumpAndSettle();
      expect(find.text('/usd?tab=$destination'), findsOneWidget);
    });
  }
}
