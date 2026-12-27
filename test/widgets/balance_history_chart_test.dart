import 'package:coingecko_api/data/market_chart_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/models/balance_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/models/transactions_model.dart';
import 'package:kute/providers/analytics_provider.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/coingecko_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/screens/analytics/components/balance_history_chart.dart';
import 'package:kute/screens/analytics/components/home_analytics_widget.dart';
import 'package:kute/screens/home/bitcoin_home_panes.dart'
    show BitcoinSideColumn, bitcoinSidePlotHeight;
import 'package:kute/screens/shared/charts/kute_line_chart.dart';
import 'package:kute/screens/shared/charts/kute_trend_chart.dart';
import 'package:kute/screens/shared/charts/kute_trend_window.dart';
import 'package:kute/screens/shared/no_activity_state.dart';
import 'package:kute/screens/shared/rolling_number_text.dart';
import 'package:kute/screens/usd/components/usd_balance_chart.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:money2/money2.dart';

/// The Balance charts (Bitcoin wallets and Dollars), restyled as a
/// brokerage app's balance chart: a range row under the plot (1M to
/// start, remembered for the session), no scale or gridlines, a dotted
/// baseline at the first value on screen, the neutral line colour, a
/// quiet change line above the plot (never "-100.0%"), the scrubbed
/// balance written there instead of on a card, and with no history Sal's
/// empty state, as Activity's (founder, 31 October 2026: "no balance
/// should also show Sal").
void main() {
  final now = DateTime(2026, 10, 5, 18, 0);

  group('the series and the ranges', () {
    test('one deposit today: an hour of what was held before, then it', () {
      // João's Dollars case: $5.02 arriving three hours ago, nothing
      // before. The line rises from nothing, never from the left edge.
      final deposit = now.subtract(const Duration(hours: 3));
      final h =
          BalanceHistory(opening: 0, changes: [(deposit, 5.02)], current: 5.02);
      final s = balanceSeries(h, now);
      expect(s.cellMinutes, 15);
      expect(s.times.first, deposit.subtract(kBalanceMinLeadIn));
      expect(s.times.last, now);
      expect(s.values.first, 0);
      expect(s.values.last, 5.02);
      expect(s.values.toSet(), {0, 5.02});
      // Three hours is younger than every range: each shows all of it.
      for (final r in BalanceRange.values) {
        expect(s.spanFor(r), s.extent, reason: '$r');
      }
    });

    test('a deposit this very second still rises from nothing', () {
      final h =
          BalanceHistory(opening: 0, changes: [(now, 17520)], current: 17520);
      final s = balanceSeries(h, now);
      expect(s.values.first, 0);
      expect(s.values.last, 17520);
      expect(s.times.last.difference(s.times.first), kBalanceMinLeadIn);
    });

    test('a long history: the grid coarsens, a twelfth of lead-in', () {
      final first = now.subtract(const Duration(days: 270));
      final h = BalanceHistory(
        opening: 0,
        changes: [
          (first, 250000),
          (now.subtract(const Duration(days: 96)), 300000),
          (now.subtract(const Duration(days: 4)), 690400),
        ],
        current: 690400,
      );
      final s = balanceSeries(h, now);
      expect(s.cellMinutes, 60);
      expect(s.length, lessThanOrEqualTo(kBalanceMaxCells + 2));
      expect(
          s.times.first, first.subtract(const Duration(days: 22, hours: 12)));
      expect(s.values.first, 0);
      expect(s.values.last, 690400);
      // Grid points sit on whole hours after the first one.
      expect(s.times[1].minute, 0);
    });

    test('money came and went the same day: the history starts later', () {
      final blip = DateTime(2026, 9, 10, 10);
      final stay = DateTime(2026, 10, 1, 9);
      final h = BalanceHistory(
        opening: 0,
        changes: [
          (blip, 5000),
          (blip.add(const Duration(minutes: 30)), 0),
          (stay, 12000),
        ],
        current: 12000,
      );
      final s = balanceSeries(h, now);
      expect(s.times.first.isAfter(blip), isTrue);
      expect(s.times.first.isBefore(stay), isTrue);
    });

    test('a balance held under an hour never shows; for hours, it does', () {
      // Steady at 7,000 for weeks. 110,000 in and on to Investments in 20
      // minutes, straddling an hour; later 50,000 in for three hours.
      final quick = DateTime(2026, 10, 3, 15, 55);
      final slow = DateTime(2026, 10, 4, 9, 0);
      final h = BalanceHistory(
        opening: 0,
        changes: [
          (DateTime(2026, 9, 1, 12), 7000),
          (quick, 117000),
          (quick.add(const Duration(minutes: 20)), 7000),
          (slow, 57000),
          (slow.add(const Duration(hours: 3)), 7000),
        ],
        current: 7000,
      );
      final s = balanceSeries(h, now);
      expect(s.values.contains(117000), isFalse);
      expect(s.values.contains(57000), isTrue);
    });

    test(
        'money held for hours but gone the same day does not start the '
        'history', () {
      final morning = DateTime(2026, 9, 20, 9);
      final stay = DateTime(2026, 10, 1, 9);
      final h = BalanceHistory(
        opening: 0,
        changes: [
          (morning, 30000),
          (morning.add(const Duration(hours: 4)), 0),
          (stay, 12000),
        ],
        current: 12000,
      );
      final s = balanceSeries(h, now);
      expect(s.times.first.isAfter(morning), isTrue);
    });

    test('money held before the first change: a short lead-in on it', () {
      final c0 = now.subtract(const Duration(days: 12));
      final h =
          BalanceHistory(opening: 100, changes: [(c0, 150)], current: 150);
      final s = balanceSeries(h, now);
      expect(s.times.first, c0.subtract(const Duration(days: 1)));
      expect(s.values.first, 100);
    });

    test('no change on record: the last week, flat at the balance', () {
      const h = BalanceHistory(opening: 0, changes: [], current: 1200);
      final s = balanceSeries(h, now);
      expect(s.times.last.difference(s.times.first), const Duration(days: 7));
      expect(s.values.every((v) => v == 1200), isTrue);
    });

    test('each range reaches back its length from now; ALL is everything', () {
      final h = BalanceHistory(
        opening: 0,
        changes: [(now.subtract(const Duration(days: 500)), 50000)],
        current: 50000,
      );
      for (final r in BalanceRange.values) {
        // As the chart lays it: the day on its own hourly grid.
        final s = balanceSeries(h, now, range: r);
        final start = s.times[(s.extent - s.spanFor(r)).round()];
        if (r == BalanceRange.all) {
          expect(start, s.times.first);
        } else {
          final cut = now.subtract(r.duration!);
          expect(start.isBefore(cut), isFalse, reason: '$r');
          // Within a grid step (and a clock change) of the cut.
          expect(start.difference(cut).inMinutes, lessThan(s.cellMinutes + 61),
              reason: '$r');
        }
      }
      // The day starts exactly a day back, whatever the history's grid.
      final day = balanceSeries(h, now, range: BalanceRange.day);
      expect(day.times.first, now.subtract(const Duration(days: 1)));
      expect(day.spanFor(BalanceRange.day), day.extent);
      // No 3M (founder, 10 December 2026: "i also do not want the 3M
      // options").
      expect([for (final r in BalanceRange.values) r.label],
          ['1D', '1W', '1M', '1Y', 'ALL']);
    });
  });

  group('the shared line chart', () {
    test('scale levels stay round (other charts still draw a scale)', () {
      expect(kuteScaleLevels(-2190, 19710), [0, 10000]);
      expect(kuteScaleLevels(-0.1, 1.1), [0, 0.5, 1]);
      expect(kuteScaleLevels(-0.1, 1.1, minStep: 1), [0, 1]);
    });

    test('a stepped line is drawn flat, then straight up or down', () {
      final path =
          kuteStepPath(const [Offset(0, 10), Offset(10, 10), Offset(20, 2)]);
      expect(path.getBounds(), const Rect.fromLTRB(0, 2, 20, 10));
    });
  });

  group('on screen', () {
    Settings settings({int privacy = 0}) => Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: false,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          activeWalletId: 'spending',
          balancePrivacy: privacy,
          wallets: [WalletConfig(id: 'spending', name: 'Spending')],
        );

    Widget app(Widget child, {Size design = const Size(430, 932)}) =>
        ScreenUtilInit(
          designSize: design,
          builder: (_, __) => MaterialApp(
            locale: const Locale('en'),
            theme: buildLightTheme(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: SingleChildScrollView(child: child)),
          ),
        );

    Future<void> pump(
        WidgetTester tester, Widget child, List<Override> overrides) async {
      tester.view.physicalSize = const Size(393, 852) * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester
          .pumpWidget(ProviderScope(overrides: overrides, child: app(child)));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> settle(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 8));
    }

    String header(WidgetTester tester) => tester
        .widget<Text>(find.byKey(const ValueKey('balance-chart-header')))
        .textSpan!
        .toPlainText();

    String headline(WidgetTester tester) => tester
        .widget<RollingNumberText>(
            find.byKey(const ValueKey('balance-chart-headline')))
        .text;

    KuteTrendChart chartOf(WidgetTester tester) =>
        tester.widget<KuteTrendChart>(find.byType(KuteTrendChart));

    Finder plot() => find.byKey(const ValueKey('trend-chart-plot'));

    /// Nothing ever on the balance: the Activity empty state, Sal centred
    /// with "No balance history yet" and its line.
    void expectNoHistory(WidgetTester tester) {
      final empty = find.byKey(const ValueKey('balance-chart-no-history'));
      expect(empty, findsOneWidget);
      final state = tester.widget<NoActivityState>(empty);
      expect(state.title, 'No balance history yet');
      expect(state.subtitle, 'It starts with your first transaction.');
    }

    /// A long press, then a slide: the scrub.
    Future<TestGesture> scrub(WidgetTester tester, Offset at) async {
      final touch = await tester.startGesture(at);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 150));
      return touch;
    }

    /// A bare Balance chart over [history], in dollars, ending [now].
    Widget bare(BalanceHistory history) => BalanceHistoryChart(
          history: history,
          format: (v) => '\$${v.toStringAsFixed(2)}',
          trackingChart: 'valuation',
          now: now,
        );

    /// 100 for months, 150 since three days ago.
    final rising = BalanceHistory(
      opening: 0,
      changes: [
        (now.subtract(const Duration(days: 200)), 100),
        (now.subtract(const Duration(days: 3)), 150),
      ],
      current: 150,
    );

    List<Override> plain({int privacy = 0}) => [
          settingsProvider
              .overrideWith((_) => SettingsModel(settings(privacy: privacy))),
        ];

    List<Override> dollars() {
      final history = BalanceHistory(
        opening: 0,
        changes: [(DateTime.now().subtract(const Duration(hours: 3)), 5.02)],
        current: 5.02,
      );
      return [
        ...plain(),
        usdBalanceProvider.overrideWithValue(5.02),
        usdBalanceStepsProvider.overrideWithValue(history),
      ];
    }

    testWidgets(
        'Dollars: the headline, the range row (1M) under the plot; a change '
        'from zero is the whole balance, so the line under it says nothing',
        (tester) async {
      await pump(tester, const UsdBalanceChart(), dollars());
      expect(find.byType(KuteChartRangeRow), findsOneWidget);
      for (final r in ['1D', '1W', '1M', '1Y', 'ALL']) {
        expect(find.text(r), findsOneWidget, reason: r);
      }
      expect(find.text('3M'), findsNothing);
      final chart = chartOf(tester);
      // 1D leads the row; 1M is still the one lit to start.
      expect(chart.rangeLabels, ['1D', '1W', '1M', '1Y', 'ALL']);
      expect(chart.selectedRange, BalanceRange.month.index);
      expect(chart.rangeLabels![chart.selectedRange], '1M');
      expect(chart.values.last, 5.02);
      // Up over the month: the result colour.
      expect(
          kuteTrendResultColor(AppColorsExtension.light(), chart.values.first,
              chart.values.last),
          AppColors.marketUp);
      expect(headline(tester), r'$5.02');
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);
      expect(find.textContaining('%'), findsNothing);
      expect(find.textContaining('Past month'), findsNothing);
      // The range row 16 px under the plot.
      expect(tester.getTopLeft(find.byType(KuteChartRangeRow)).dy,
          closeTo(tester.getBottomLeft(plot()).dy + 16 * 393 / 430, 1));
      await settle(tester);
    });

    testWidgets('a range tapped sets the points drawn and the change line',
        (tester) async {
      final s = balanceSeries(rising, now);
      await pump(tester, bare(rising), plain());
      expect(chartOf(tester).values,
          kuteTrendWindow(s, s.spanFor(BalanceRange.month)).values);
      // One quiet line: the change as a percent, the period left to the
      // range row.
      expect(header(tester), '▲ 50.0%');

      await tester.tap(find.text('1W'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(chartOf(tester).values,
          kuteTrendWindow(s, s.spanFor(BalanceRange.week)).values);
      expect(header(tester), '▲ 50.0%');

      await tester.tap(find.text('ALL'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(chartOf(tester).values.first, 0);
      // From the lead-in's nothing the change is the whole balance:
      // nothing said.
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);

      // 1D (founder, 10 December 2026: "so we can see by hour"): the last
      // 24 hours at each hour's close. Nothing moved today: a flat line at
      // the balance, never an empty plot, and no change to name.
      await tester.tap(find.text('1D'));
      await tester.pump(const Duration(milliseconds: 400));
      final day = chartOf(tester);
      expect(day.selectedRange, BalanceRange.day.index);
      expect(day.times!.first, now.subtract(const Duration(days: 1)));
      expect(day.times!.last, now);
      // `now` is on the hour: the start, 23 hours' closes, now.
      expect(day.values, List.filled(25, 150.0));
      expect([
        for (var i = 1; i < day.times!.length; i++)
          day.times![i].difference(day.times![i - 1])
      ], everyElement(const Duration(hours: 1)));
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);
      await settle(tester);
    });

    testWidgets(
        '1D: a deposit three hours ago is a step inside the day, and the '
        'change line reads it', (tester) async {
      final topUp = BalanceHistory(
        opening: 0,
        changes: [
          (now.subtract(const Duration(days: 200)), 100),
          (now.subtract(const Duration(hours: 3, minutes: 10)), 150),
        ],
        current: 150,
      );
      final container = ProviderContainer(overrides: [
        ...plain(),
        balanceChartRangeProvider('bitcoin')
            .overrideWith((ref) => BalanceRange.day),
      ]);
      addTearDown(container.dispose);
      tester.view.physicalSize = const Size(393, 852) * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(UncontrolledProviderScope(
          container: container, child: app(bare(topUp))));
      await tester.pump(const Duration(milliseconds: 700));
      final chart = chartOf(tester);
      // 21 points at 100 (a day ago to the 14:00 close), then 150 from
      // the 15:00 close to now.
      expect(chart.values,
          [...List.filled(21, 100.0), ...List.filled(4, 150.0)]);
      expect(chart.times![21], DateTime(2026, 10, 5, 15));
      expect(header(tester), '▲ 50.0%');
      await settle(tester);
    });

    for (final width in const [320.0, 375.0]) {
      testWidgets(
          'five pills on a ${width.toInt()} pt phone: each label whole inside '
          'its fifth of the row, on one line', (tester) async {
        tester.view.physicalSize = Size(width, 700) * 2;
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        // In the Balance card's own 16 pt padding (usd_balance_chart.dart).
        await tester.pumpWidget(ProviderScope(
          overrides: plain(),
          child: app(Padding(
            padding: const EdgeInsets.all(16),
            child: Padding(
                padding: const EdgeInsets.all(16), child: bare(rising)),
          )),
        ));
        await tester.pump(const Duration(milliseconds: 700));
        expect(tester.takeException(), isNull);
        final row = tester.getRect(find.byType(KuteChartRangeRow));
        const labels = ['1D', '1W', '1M', '1Y', 'ALL'];
        final slot = row.width / labels.length;
        for (var i = 0; i < labels.length; i++) {
          final text = find.descendant(
              of: find.byType(KuteChartRangeRow),
              matching: find.text(labels[i]));
          expect(text, findsOneWidget, reason: labels[i]);
          final rect = tester.getRect(text);
          // Inside its own slot with room each side (the pill's rounding).
          expect(rect.left, greaterThanOrEqualTo(row.left + slot * i + 4),
              reason: labels[i]);
          expect(rect.right, lessThanOrEqualTo(row.left + slot * (i + 1) - 4),
              reason: labels[i]);
          final paragraph = tester.renderObject<RenderParagraph>(text);
          expect(paragraph.didExceedMaxLines, isFalse, reason: labels[i]);
        }
        await settle(tester);
      });
    }

    testWidgets('the range is remembered when the chart is built afresh',
        (tester) async {
      final container = ProviderContainer(overrides: plain());
      addTearDown(container.dispose);
      tester.view.physicalSize = const Size(393, 852) * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      Future<void> show(Key key) async {
        await tester.pumpWidget(UncontrolledProviderScope(
          container: container,
          child: app(KeyedSubtree(key: key, child: bare(rising))),
        ));
        await tester.pump(const Duration(milliseconds: 700));
      }

      await show(const ValueKey('a'));
      await tester.tap(find.text('1Y'));
      await tester.pump(const Duration(milliseconds: 400));
      await show(const ValueKey('b'));
      expect(chartOf(tester).selectedRange, BalanceRange.year.index);
      // The Dollars chart keeps its own choice.
      expect(container.read(balanceChartRangeProvider('dollars')),
          BalanceRange.month);
      await settle(tester);
    });

    testWidgets('the change line: down, emptied, no change', (tester) async {
      BalanceHistory to(double from, double end) => BalanceHistory(
            opening: 0,
            changes: [
              (now.subtract(const Duration(days: 200)), from),
              (now.subtract(const Duration(days: 3)), end),
            ],
            current: end,
          );
      Finder line() => find.byKey(const ValueKey('balance-chart-header'));
      await pump(tester, bare(to(200, 150)), plain());
      expect(header(tester), '▼ 25.0%');
      expect(chartOf(tester).lineColor, isNull);
      await pump(tester, bare(to(100, 0)), plain());
      // An account emptied: the change is the whole balance, never
      // "-100.0%".
      expect(line(), findsNothing);
      expect(find.textContaining('100.0%'), findsNothing);
      // A first deposit next to a crumb: still the whole balance.
      await pump(tester, bare(to(5, 150)), plain());
      expect(line(), findsNothing);
      await pump(tester, bare(to(100, 100)), plain());
      expect(line(), findsNothing);
      expect(find.text('No change'), findsNothing);
      await settle(tester);
    });

    testWidgets(
        'a scrub writes the balance under the finger in the headline and '
        'its moment in the quiet line; release puts now back', (tester) async {
      await pump(tester, bare(rising), plain());
      final rect = tester.getRect(plot());
      final touch = await scrub(tester, rect.centerRight.translate(-8, 0));
      expect(headline(tester), r'$150.00');
      expect(header(tester), isNot(contains('%')));
      // Back to the left: the older balance and its own day.
      await touch.moveTo(rect.centerLeft.translate(2, 0));
      await tester.pump(const Duration(milliseconds: 150));
      expect(headline(tester), r'$100.00');
      expect(header(tester), startsWith('Sep '));
      await touch.up();
      await tester.pump(const Duration(milliseconds: 150));
      expect(headline(tester), r'$150.00');
      expect(header(tester), '▲ 50.0%');
      await settle(tester);
    });

    testWidgets(
        'no history: Sal\'s empty state with its title and line, no '
        'headline, no chart, no range row', (tester) async {
      const history = BalanceHistory(opening: 0, changes: [], current: 0);
      await pump(tester, bare(history), plain());
      expectNoHistory(tester);
      expect(
          find.byKey(const ValueKey('balance-chart-headline')), findsNothing);
      expect(find.byKey(const ValueKey('balance-chart-empty')), findsNothing);
      expect(plot(), findsNothing);
      expect(find.byType(KuteChartRangeRow), findsNothing);
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);
      await settle(tester);
    });

    testWidgets('balances hidden: dots for every figure, no change',
        (tester) async {
      await pump(tester, bare(rising), plain(privacy: 1));
      expect(headline(tester), '••••••');
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);
      expect(find.textContaining('▲'), findsNothing);
      expect(find.textContaining(r'$'), findsNothing);
      await settle(tester);
    });

    testWidgets(
        'the laptop\'s scale: only where a host asks for it AND the window '
        'is EXPANDED; round levels written as the figure is, each level with '
        'where the plot draws it, the dates under the plot; balances hidden: '
        'the dates alone', (tester) async {
      final scale = find.byKey(const ValueKey('trend-chart-scale'));
      final dates = find.byKey(const ValueKey('trend-chart-times'));
      Widget asked(Widget chart) =>
          BalanceChartPlotHeight(height: 240, scale: true, child: chart);
      Future<void> laptop(Widget child, List<Override> overrides) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(ProviderScope(
            overrides: overrides,
            child: app(child, design: const Size(1440, 900))));
        for (var i = 0; i < 20; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      // Nobody asked: the chart as it always was, on a laptop too.
      await laptop(bare(rising), plain());
      expect(chartOf(tester).axes, isNull);
      expect(scale, findsNothing);
      expect(dates, findsNothing);
      await settle(tester);

      // Asked on a phone: still none.
      await pump(tester, asked(bare(rising)), plain());
      expect(chartOf(tester).axes, isNull);
      expect(scale, findsNothing);
      expect(dates, findsNothing);
      await settle(tester);

      // Asked on a laptop: the month's 100 then 150, as the figure is
      // written.
      await laptop(asked(bare(rising)), plain());
      final chart = chartOf(tester);
      expect(chart.axes?.valueLabel, isNotNull);
      final labels = [
        for (final t in tester.widgetList<Text>(
            find.descendant(of: scale, matching: find.byType(Text))))
          t.data!
      ];
      expect(labels, [r'$100.00', r'$120.00', r'$140.00']);
      final s = kuteTrendScaleOf(
          values: chart.values, startValue: chart.values.first);
      final top = tester.getRect(plot()).top;
      for (final text in labels) {
        final box = tester
            .getRect(find.descendant(of: scale, matching: find.text(text)));
        expect(
            box.center.dy - top,
            closeTo(
                kuteTrendPlotY(s, double.parse(text.substring(1)), chart.height),
                0.6));
      }
      expect(dates, findsOneWidget);
      expect(tester.getRect(dates).top, tester.getRect(plot()).bottom);
      await settle(tester);

      // Hidden: no figure on the scale, the dates stay.
      await laptop(asked(bare(rising)), plain(privacy: 1));
      expect(chartOf(tester).axes, isNotNull);
      expect(chartOf(tester).axes!.valueLabel, isNull);
      expect(scale, findsNothing);
      expect(find.textContaining(r'$'), findsNothing);
      expect(dates, findsOneWidget);
      await settle(tester);
    });

    testWidgets(
        'the laptop\'s scale takes the host\'s own writer and unit: a line '
        'in sats labelled in dollars has round dollar levels',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      // 400,000 sats, then 620,000: $280 then $434 at $70,000 a bitcoin.
      const perSat = 70000 / 1e8;
      final sats = BalanceHistory(
        opening: 0,
        changes: [
          (now.subtract(const Duration(days: 200)), 400000),
          (now.subtract(const Duration(days: 3)), 620000),
        ],
        current: 620000,
      );
      await tester.pumpWidget(ProviderScope(
          overrides: plain(),
          child: app(BalanceChartPlotHeight(
            height: 240,
            scale: true,
            child: BalanceHistoryChart(
              history: sats,
              format: (v) => '\$${(v * perSat).toStringAsFixed(2)}',
              trackingChart: 'valuation',
              now: now,
              scaleFormat: (v, step) =>
                  '\$${(v * perSat).toStringAsFixed(step >= 1 ? 0 : 2)}',
              scalePerValue: perSat,
              scaleMinStep: 0.01,
            ),
          ), design: const Size(1440, 900))));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final labels = [
        for (final t in tester.widgetList<Text>(find.descendant(
            of: find.byKey(const ValueKey('trend-chart-scale')),
            matching: find.byType(Text))))
          t.data!
      ];
      expect(labels, [r'$300', r'$350', r'$400']);
      await settle(tester);
    });

    /// [held]: how long ago the sats arrived. [priceAgo]: the bitcoin
    /// price that many days ago (70,000 always, unless a test moves it);
    /// the price now is 70,000.
    List<Override> bitcoin({
      double current = 17520,
      Duration held = const Duration(hours: 2),
      double Function(int ago)? priceAgo,
    }) {
      final history = BalanceHistory(
        opening: 0,
        changes: current == 0
            ? const []
            : [(DateTime.now().subtract(held), current)],
        current: current,
      );
      final prices = [
        for (var ago = 90; ago >= 1; ago--)
          MarketChartData(
            DateTime.now().subtract(Duration(days: ago)),
            price: priceAgo?.call(ago) ?? 70000,
            marketCap: 0,
            totalVolume: 0,
          ),
      ];
      // The past day every hour, at the price now.
      final day = [
        for (var ago = 23; ago >= 0; ago--)
          MarketChartData(
            DateTime.now().subtract(Duration(hours: ago)),
            price: 70000,
            marketCap: 0,
            totalVolume: 0,
          ),
      ];
      return [
        ...plain(),
        bitcoinMarketDataProvider.overrideWith(() => _Market(prices)),
        bitcoinMarketDataLast24hProvider.overrideWith(() => _MarketDay(day)),
        bitcoinOHLCByDaysProvider.overrideWith((ref, days) async => []),
        bitcoinBalanceStepsProvider.overrideWith((_) => history),
        bitcoinBalanceInFormatByDayProvider.overrideWith((_) => {}),
        viewedWalletBalanceProvider.overrideWithValue(WalletBalance(
            onChainBtcBalance: 0, sparkBitcoinbalance: current.round())),
        polymarketBalanceProvider.overrideWith((_) => 0),
        selectedCurrencyProvider.overrideWith(
            (ref, code) => Money.fromNumWithCurrency(70000, AppCurrencies.usd)),
        selectedCurrencyProviderFromUSD.overrideWith(
            (ref, code) => Money.fromNumWithCurrency(1, AppCurrencies.usd)),
        viewedWalletProvider.overrideWithValue(null),
        viewedWalletTransactionsProvider.overrideWithValue(Transaction.empty()),
      ];
    }

    testWidgets(
        'Bitcoin home: the balance\'s worth in the currency alone (no ₿ '
        'figure, no second line), its own range row, a scrub reads the '
        'line; Price keeps its row and LIVE',
        (tester) async {
      await pump(tester, const HomeAnalyticsWidget(surface: 'home'), bitcoin());
      // Balance is the landing tab here (no activity list passed).
      expect(find.text('LIVE'), findsNothing);
      expect(find.byType(KuteChartRangeRow), findsOneWidget);
      // 17,520 sats at $70,000, and the sats nowhere on the card.
      expect(headline(tester), r'$12.26');
      expect(
          find.byKey(const ValueKey('balance-chart-secondary')), findsNothing);
      expect(find.textContaining('₿'), findsNothing);
      // The first deposit is inside the month: the change would be the
      // whole balance, so the quiet line says nothing.
      expect(find.byKey(const ValueKey('balance-chart-header')), findsNothing);
      expect(find.textContaining('Past month'), findsNothing);
      // The line is the worth too: its last point the figure.
      expect(chartOf(tester).values.last, closeTo(12.264, 1e-9));
      final rect = tester.getRect(plot());
      final touch = await scrub(tester, rect.centerRight.translate(-8, 0));
      expect(headline(tester), r'$12.26');
      // Scrubbing: the moment under the finger alone.
      expect(header(tester), isNot(startsWith(' · ')));
      expect(header(tester), isNot(contains('₿')));
      await touch.up();
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      await tester.tap(find.text('Price'));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      // The Price tab's own row (not the Balance chart's) keeps its 3M.
      expect(find.text('3M'), findsOneWidget);
      expect(find.text('LIVE'), findsOneWidget);
      await settle(tester);
    });

    testWidgets(
        'Bitcoin home on a laptop (the right column): the Balance chart '
        'wears the scale in the currency, round amounts of it, whatever '
        'unit the hero leads with, and the dates; on a phone the same '
        'widget has none', (tester) async {
      final scale = find.byKey(const ValueKey('trend-chart-scale'));
      final dates = find.byKey(const ValueKey('trend-chart-times'));
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(ProviderScope(
          overrides: bitcoin(),
          child: app(
              const Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: 430,
                  height: 800,
                  child: BitcoinSideColumn(
                      child: HomeAnalyticsWidget(
                          surface: 'home', showPrice: false)),
                ),
              ),
              design: const Size(1440, 900))));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      List<String> levels() => [
            for (final t in tester.widgetList<Text>(
                find.descendant(of: scale, matching: find.byType(Text))))
              t.data!
          ];
      // Round amounts of the currency, whole ones without the cents, each
      // where the plot draws that worth.
      void expectCurrencyScale() {
        expect(headline(tester), r'$12.26');
        final chart = chartOf(tester);
        expect(chart.height, bitcoinSidePlotHeight(900));
        expect(chart.axes?.valueLabel, isNotNull);
        expect(chart.axes!.minStep, 0.01);
        final labels = levels();
        expect(labels, [r'$0', r'$5', r'$10']);
        final s = kuteTrendScaleOf(
            values: chart.values, startValue: chart.values.first);
        final top = tester.getRect(plot()).top;
        for (final (i, text) in labels.indexed) {
          final box = tester
              .getRect(find.descendant(of: scale, matching: find.text(text)));
          expect(
              box.center.dy - top,
              closeTo(
                  kuteTrendPlotY(s, i * 5.0, chart.height), 0.6));
        }
        expect(find.textContaining('₿'), findsNothing);
      }

      expectCurrencyScale();
      expect(dates, findsOneWidget);
      await settle(tester);

      // The hero in the currency first: the same card.
      await tester.pumpWidget(ProviderScope(
          overrides: [
            ...bitcoin(),
            settingsProvider.overrideWith((_) => SettingsModel(
                settings().copyWith(mainDenomination: 'fiat'))),
          ],
          child: app(
              const Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: 430,
                  height: 800,
                  child: BitcoinSideColumn(
                      child: HomeAnalyticsWidget(
                          surface: 'home', showPrice: false)),
                ),
              ),
              design: const Size(1440, 900))));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expectCurrencyScale();
      await settle(tester);

      // No price known yet: the amount as the app writes a bitcoin one,
      // on a scale of round sats.
      await tester.pumpWidget(ProviderScope(
          overrides: [
            ...bitcoin(),
            selectedCurrencyProvider.overrideWith(
                (ref, code) => Money.fromNumWithCurrency(0, AppCurrencies.usd)),
          ],
          child: app(
              const Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: 430,
                  height: 800,
                  child: BitcoinSideColumn(
                      child: HomeAnalyticsWidget(
                          surface: 'home', showPrice: false)),
                ),
              ),
              design: const Size(1440, 900))));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(headline(tester), '₿17,520');
      expect(chartOf(tester).axes!.minStep, 1);
      expect(levels(), ['₿0', '₿5,000', '₿10,000', '₿15,000']);
      await settle(tester);

      await pump(tester, const HomeAnalyticsWidget(surface: 'home'), bitcoin());
      expect(chartOf(tester).axes, isNull);
      expect(scale, findsNothing);
      expect(dates, findsNothing);
      await settle(tester);
    });

    testWidgets(
        'Bitcoin home: the line is what the bitcoin was worth, moving with '
        'the price while the sats stand still; its last point the price '
        'now, and the change is the worth\'s', (tester) async {
      // 17,520 sats held for sixty days; a bitcoin was 35,000 until ten
      // days ago, 70,000 since.
      await pump(
          tester,
          const HomeAnalyticsWidget(surface: 'home'),
          bitcoin(
              held: const Duration(days: 60),
              priceAgo: (ago) => ago > 10 ? 35000 : 70000));
      final values = chartOf(tester).values;
      // The past month: the same sats all along, worth half at first.
      expect(values.first, closeTo(17520 / 1e8 * 35000, 1e-9));
      expect(values.last, closeTo(17520 / 1e8 * 70000, 1e-9));
      expect(values.toSet().length, 2);
      for (var i = 1; i < values.length; i++) {
        expect(values[i], greaterThanOrEqualTo(values[i - 1]));
      }
      expect(headline(tester), r'$12.26');
      // Doubled over the month.
      expect(header(tester), '▲ 100.0%');
      expect(find.textContaining('₿'), findsNothing);
      await settle(tester);
    });

    testWidgets('Bitcoin home with nothing held: the caption, no chart',
        (tester) async {
      await pump(tester, const HomeAnalyticsWidget(surface: 'home'),
          bitcoin(current: 0));
      expectNoHistory(tester);
      expect(plot(), findsNothing);
      expect(find.byType(KuteChartRangeRow), findsNothing);
      await settle(tester);
    });

    testWidgets('Dollars with nothing held: the caption, no chart',
        (tester) async {
      await pump(tester, const UsdBalanceChart(), [
        ...plain(),
        usdBalanceProvider.overrideWithValue(0),
        usdBalanceStepsProvider.overrideWithValue(
            const BalanceHistory(opening: 0, changes: [], current: 0)),
      ]);
      expectNoHistory(tester);
      expect(plot(), findsNothing);
      await settle(tester);
    });

    testWidgets('Bitcoin wallet screen: the same chart, a touch reads it',
        (tester) async {
      await pump(
          tester,
          const HomeAnalyticsWidget(
              surface: 'wallet_detail', showBalanceHeadline: false),
          bitcoin());
      expect(find.byType(KuteTrendChart), findsOneWidget);
      final rect = tester.getRect(plot());
      final touch = await scrub(tester, rect.centerRight.translate(-8, 0));
      expect(headline(tester), r'$12.26');
      expect(header(tester), isNot(contains('₿')));
      await touch.up();
      await settle(tester);
    });
  });
}

class _MarketDay extends BitcoinMarketDataLast24hNotifier {
  _MarketDay(this.data);
  final List<MarketChartData> data;
  @override
  Future<List<MarketChartData>> build() async => data;
}

class _Market extends BitcoinMarketDataNotifier {
  _Market(this.data);
  final List<MarketChartData> data;
  @override
  Future<List<MarketChartData>> build() async => data;
}
