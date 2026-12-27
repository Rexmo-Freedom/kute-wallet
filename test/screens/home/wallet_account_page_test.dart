import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/analytics_provider.dart'
    show bitcoinBalanceStepsProvider;
import 'package:kute/providers/polymarket_browse_provider.dart'
    show polymarketActivePositionsProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/analytics/components/balance_history_chart.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/home/wallet_task.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/charts/kute_trend_chart.dart';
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
      const bitcoin =
          BalanceHistory(opening: 125000, changes: [], current: 125000);
      addTearDown(child.dispose);
      await pumpInvestments(tester,
          size: size,
          designSize: KuteLayout.designSizeFor(size),
          balance: _amount,
          dark: size.width >= 402,
          overrides: [bitcoinBalanceStepsProvider.overrideWith((_) => bitcoin)],
          child: Scaffold(
              body: ValueListenableBuilder<Widget>(
                  valueListenable: child, builder: (_, page, __) => page)));
      List<(double, double)> geometry(ActivityScope scope) {
        expect(tester.takeException(), isNull);
        final panel = find.byType(WalletTaskPanel);
        expect(panel, findsOneWidget);
        expect(find.byType(WalletBalances), findsNothing);
        expect(tester.widget<WalletTaskPanel>(panel).request.task,
            WalletTask.balance);
        expect(
            tester
                .widget<AllActivityPreview>(find.byType(AllActivityPreview))
                .scope,
            scope);
        expect(find.byType(WalletFrame), findsOneWidget);
        final leftAndWidth = <(double, double)>[];
        double bottom = 0;
        for (final finder in [
          find.byType(WalletFigure),
          find.byType(BalanceHistoryChart),
          find.byType(WalletActions),
          find.byKey(const ValueKey('wallet-account-details')),
          find.byType(AllActivityPreview),
        ]) {
          final rect =
              tester.getRect(find.descendant(of: panel, matching: finder));
          expect(rect.top, greaterThanOrEqualTo(bottom));
          bottom = rect.bottom;
          leftAndWidth.add((rect.left, rect.width));
        }
        return leftAndWidth;
      }

      final btc = geometry(ActivityScope.bitcoin);
      expect(
          find.descendant(
              of: find.byType(WalletTaskPanel), matching: find.text('Goals')),
          findsOneWidget);
      expect(
          tester
              .widget<BalanceHistoryChart>(find.byType(BalanceHistoryChart))
              .history,
          same(bitcoin));
      child.value = _account;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      final usd = geometry(ActivityScope.investments);
      expect(
          find.descendant(
              of: find.byType(WalletTaskPanel),
              matching: find.text('Portfolio')),
          findsOneWidget);
      expect(find.textContaining('Available'), findsOneWidget);
      expect(find.textContaining('Invested'), findsOneWidget);
      expect(usd, btc);
      await unmountInvestments(tester);
    });
  }

  for (final (privacy, fresh, task) in [
    (0, true, WalletTask.available),
    (0, true, WalletTask.investments),
    (1, true, WalletTask.investments),
    (2, true, WalletTask.available),
    (0, false, WalletTask.investments),
  ]) {
    testWidgets(
        'Split explains incoming and unavailable money only when visible and current ($privacy, $fresh, $task)',
        (tester) async {
      await pumpInvestments(tester,
          balancePrivacy: privacy,
          balance: OneBalanceState(
            dollarsUsd: 82,
            investedUsd: 18,
            investingKnown: fresh,
            predictionsKnown: fresh,
            inFlight: const [
              InFlightMove(kind: InFlightKind.incomingDollars, usd: 5)
            ],
            waiting: const {OneBalanceVenue.investing: 7},
          ),
          child: Scaffold(
            body: SingleChildScrollView(
                child: WalletTaskPanel(
              request: WalletRequest(task),
              bitcoin: const SizedBox.shrink(),
              onRequest: (_) {},
              onMoney: (_, __) {},
              onScan: () {},
              onClear: () {},
            )),
          ));
      final expected = privacy == 0 && fresh ? findsOneWidget : findsNothing;
      expect(find.text(r'Incoming $5.00'), expected);
      expect(
          find.text(r'$7.00 unavailable until balancing completes'), expected);
      expect(find.text(r'$82.00'), expected);
      expect(find.text(r'$18.00'), expected);
      expect(find.text('Syncing'),
          !fresh && privacy == 0 ? findsOneWidget : findsNothing);
      expect(find.byType(BalanceHistoryChart), findsNothing);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  }

  for (final privacy in [0, 1, 2]) {
    testWidgets(
        'Conversion preview masks amounts without changing the request at privacy $privacy',
        (tester) async {
      const request = WalletRequest(WalletTask.convert,
          asset: WalletAsset.dollars, dollars: 37);
      final opened = <WalletRequest>[];
      await pumpInvestments(tester,
          balancePrivacy: privacy,
          child: Scaffold(
            body: WalletTaskPanel(
              request: request,
              bitcoin: const SizedBox.shrink(),
              onRequest: (_) {},
              onMoney: (_, action) => opened.add(action),
              onScan: () {},
              onClear: () {},
            ),
          ));
      expect(
          find.text(r'$37.00'), privacy == 0 ? findsOneWidget : findsNothing);
      expect(find.text('••••••'), privacy == 0 ? findsNothing : findsOneWidget);
      expect(opened, isEmpty);
      await tester.tap(find.byKey(const ValueKey('wallet-open-dollars')));
      expect(opened.single, same(request));
      await unmountInvestments(tester);
    });

    testWidgets('Scrubbing compact history respects privacy $privacy',
        (tester) async {
      final earlier = DateTime.now().subtract(const Duration(days: 3));
      final cash =
          BalanceHistory(opening: 67, changes: [(earlier, 82.0)], current: 82);
      await pumpInvestments(tester,
          child: const Scaffold(body: _account),
          balance: _amount,
          balancePrivacy: privacy,
          overrides: [usdBalanceStepsProvider.overrideWithValue(cash)]);
      final trend = tester.widget<KuteTrendChart>(find.byType(KuteTrendChart));
      final readout = find.byKey(const ValueKey('balance-chart-headline'));
      expect(tester.widget<Text>(readout).data,
          privacy == 0 ? r'$82.00' : '••••••');
      trend.onScrub!(KuteTrendPoint(index: 0, value: 67, time: earlier));
      await tester.pump();
      expect(tester.widget<Text>(readout).data,
          privacy == 0 ? r'$67.00' : '••••••');
      if (privacy != 0) {
        expect(find.textContaining(r'$67'), findsNothing);
        expect(find.textContaining(r'$82'), findsNothing);
        expect(
            find.byKey(const ValueKey('balance-chart-header')), findsNothing);
        expect(trend.axes, isNull);
      }
      trend.onScrub!(null);
      await tester.pump();
      expect(tester.widget<Text>(readout).data,
          privacy == 0 ? r'$82.00' : '••••••');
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
    await tester.ensureVisible(find.byType(WalletActions));
    await tester.pump();
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('balance-chart-headline')))
            .data,
        '••••••');
    expect(find.textContaining('82'), findsNothing);
    expect(find.textContaining('18'), findsNothing);
    expect(find.textContaining('100'), findsNothing);
    expect(find.byType(WalletActions), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'A deep link opens one response. Follow-ups stay on that route until reset',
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
    final panel = find.byType(WalletTaskPanel);
    expect(tester.widget<WalletTaskPanel>(panel).request.asset,
        WalletAsset.bitcoin);
    expect(
        find.descendant(
            of: find.byType(WalletTaskPanel), matching: find.text('Goals')),
        findsOneWidget);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-chart-toggle')));
    expect(
        tester.widget<WalletTaskPanel>(panel).request.task, WalletTask.chart);
    expect(router.routeInformationProvider.value.uri.toString(),
        bitcoinAccountLocation);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-new-task')));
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
    expect(find.text('Spending account · Cash'), findsOneWidget);
    expect(find.text(r'$100.00'), findsOneWidget);
    expect(find.text(r'$82.00'), findsOneWidget);
    final plot = find.byType(BalanceChartPlotHeight);
    expect(tester.widget<BalanceChartPlotHeight>(plot).compactHeader, isTrue);
    final initialHeight = tester.widget<BalanceChartPlotHeight>(plot).height;
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-chart-toggle')));
    expect(tester.widget<BalanceChartPlotHeight>(plot).height,
        greaterThan(initialHeight));
    final chart =
        tester.widget<BalanceHistoryChart>(find.byType(BalanceHistoryChart));
    expect(chart.history, same(cash));
    expect(chart.rangeKey, 'dollars');
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('No invented data or duplicate empty scene when history is empty',
      (tester) async {
    await pumpInvestments(tester,
        child: const Scaffold(body: _account),
        overrides: [
          usdBalanceStepsProvider.overrideWithValue(
            const BalanceHistory(opening: 0, changes: [], current: 0),
          )
        ]);
    expect(find.byType(BalanceHistoryChart), findsNothing);
    expect(find.textContaining('No balance history yet'), findsNothing);
    await tapAndPump(tester, find.byKey(const ValueKey('wallet-chart-toggle')));
    expect(find.textContaining('No balance history yet'), findsOneWidget);
    expect(find.byType(BalanceHistoryChart), findsNothing);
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
