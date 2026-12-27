import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show polymarketActivePositionsProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/analytics/components/balance_history_chart.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';

import '../../helpers/portfolio_overrides.dart' show NoLivePolyPrices;
import '../usd/dollars_overview_no_cut_test.dart' show longPositions;
import '../usd/investments_harness.dart';

const _account = UsdAccountScreen(
  overview: WalletAccountPage.dollars(
      balance: WalletFigure(value: '125,000 Sats', detail: '£ 120.00')),
  initialTab: InvestmentsTab.activity,
);
const _bitcoin = WalletAccountPage.bitcoin(
    balance: WalletFigure(value: '125,000 Sats', detail: '£ 120.00'));
const _amount = OneBalanceState(
    dollarsUsd: 82,
    investedUsd: 18,
    investingKnown: true,
    predictionsKnown: true);

void main() {
  setUpAll(() async {
    final font = FontLoader('Inter');
    for (final weight in ['Regular', 'SemiBold', 'Bold']) {
      font.addFont(rootBundle.load('lib/assets/fonts/Inter-$weight.ttf'));
    }
    await font.load();
    await (FontLoader('MaterialIcons')
          ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf')))
        .load();
  });

  for (final size in const [
    Size(320, 568),
    Size(402, 874),
    Size(692, 989),
    Size(820, 1180),
    Size(1024, 768),
    Size(1440, 900)
  ]) {
    testWidgets('Account navigation, actions and activity align at $size',
        (tester) async {
      final child = ValueNotifier<Widget>(_bitcoin);
      addTearDown(child.dispose);
      await pumpInvestments(tester,
          size: size,
          designSize: KuteLayout.designSizeFor(size),
          balance: _amount,
          dark: size.width >= 402,
          child: Scaffold(
              body: ValueListenableBuilder<Widget>(
                  valueListenable: child, builder: (_, page, __) => page)));
      List<Rect> geometry(ActivityScope scope) {
        expect(tester.takeException(), isNull);
        expect(
            tester
                .widget<AllActivityPreview>(
                    find.byType(AllActivityPreview, skipOffstage: false))
                .scope,
            scope);
        expect(find.byType(WalletFrame), findsOneWidget);
        return [
          for (final finder in [
            find.byKey(const ValueKey('account-tab-bitcoin')),
            find.byKey(const ValueKey('account-tab-dollars')),
            find.byType(WalletActions),
            find.byKey(const ValueKey('wallet-account-details'),
                skipOffstage: false),
            find.byType(AllActivityPreview, skipOffstage: false),
          ])
            tester.getRect(finder),
        ];
      }

      final btc = geometry(ActivityScope.bitcoin);
      expect(find.text('Goals', skipOffstage: false), findsOneWidget);
      child.value = _account;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      final usd = geometry(ActivityScope.investments);
      expect(find.text('Portfolio', skipOffstage: false), findsOneWidget);
      expect(find.textContaining('Available'), findsOneWidget);
      expect(find.textContaining('Invested'), findsOneWidget);
      expect(usd, btc);
      await unmountInvestments(tester);
    });
  }

  testWidgets('Hidden Dollars stay private at large text on a small phone',
      (tester) async {
    await pumpInvestments(tester,
        size: const Size(320, 568),
        child: const Scaffold(body: _account),
        balance: _amount,
        balancePrivacy: 1,
        textScale: 1.65,
        locale: const Locale('pt'));
    await tester.scrollUntilVisible(find.byType(WalletActions), 140,
        scrollable: find
            .descendant(
                of: find.byType(CustomScrollView).first,
                matching: find.byType(Scrollable))
            .first);
    expect(find.textContaining('82'), findsNothing);
    expect(find.textContaining('18'), findsNothing);
    expect(find.textContaining('100'), findsNothing);
    expect(find.byType(WalletActions), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('A deep link starts expanded, switching stays on that page',
      (tester) async {
    final router = GoRouter(initialLocation: bitcoinAccountLocation, routes: [
      GoRoute(
          path: '/home',
          builder: (_, state) => Scaffold(
              body: state.uri.queryParameters['asset'] == 'bitcoin'
                  ? _bitcoin
                  : const Text('Overview'))),
      GoRoute(
          path: '/usd', builder: (_, state) => const Scaffold(body: _account)),
    ]);
    addTearDown(router.dispose);
    await pumpInvestments(tester, child: Router.withConfig(config: router));
    await tapAndPump(tester, find.byKey(const ValueKey('account-tab-dollars')));
    expect(router.routeInformationProvider.value.uri.toString(),
        bitcoinAccountLocation);
    expect(find.text('Portfolio', skipOffstage: false), findsOneWidget);
    await tapAndPump(tester, find.byKey(const ValueKey('account-tab-bitcoin')));
    expect(router.routeInformationProvider.value.uri.toString(),
        bitcoinAccountLocation);
    expect(find.text('Goals', skipOffstage: false), findsOneWidget);
    await tapAndPump(tester, find.byType(BackButton));
    expect(find.text('Overview'), findsOneWidget);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Dollars chart shows spending cash history, separate from the unified total',
      (tester) async {
    final cash = BalanceHistory(
        opening: 0, changes: [(DateTime(2026, 1, 1), 82.0)], current: 82);
    await pumpInvestments(tester,
        child: const Scaffold(body: _account),
        balance: _amount,
        overrides: [usdBalanceStepsProvider.overrideWithValue(cash)]);
    await tapAndPump(tester, find.byTooltip('Charts'));
    final chart =
        tester.widget<BalanceHistoryChart>(find.byType(BalanceHistoryChart));
    expect(chart.history, same(cash));
    expect(chart.rangeKey, 'dollars');
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Open positions stay visible as plain rows above Dollars activity',
      (tester) async {
    await pumpInvestments(tester,
        size: const Size(375, 1200),
        child: const Scaffold(body: _account),
        overrides: [
          polymarketActivePositionsProvider
              .overrideWith((_) => longPositions()),
          livePriceProvider.overrideWith(NoLivePolyPrices.new),
        ]);
    await tester.pump(const Duration(milliseconds: 450));
    for (final p in longPositions()) {
      expect(find.byKey(ValueKey('poly-${p.tokenId}')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('portfolio-square')), findsNothing);
    expect(find.byKey(const ValueKey('portfolio-lone')), findsNothing);
    expect(
        find.byType(AllActivityPreview, skipOffstage: false), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });
}
