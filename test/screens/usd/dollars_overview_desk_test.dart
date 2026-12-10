// The Dollars Overview on a laptop is a dashboard (founder, 8 December
// 2026; dollars_overview_desk.dart): figures the top bar does not carry,
// one chart card on the app's switch, "Moving now" and "Trending
// predictions", and in the column at the right the open positions and
// "Latest". A phone, MEDIUM and the stacked Overview of a narrow EXPANDED
// window keep theirs.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/balance_history.dart' show BalanceHistory;
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/hyperliquid_model.dart' show HyperliquidCandle;
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/models/transactions_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_candles_provider.dart';
import 'package:kute/providers/hyperliquid_insights_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/hyperliquid_sats_pnl_provider.dart'
    show hyperliquidActivityFillsProvider, hyperliquidUserFillsProvider;
import 'package:kute/providers/hyperliquid_sparkline_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/providers/open_pnl_history_provider.dart'
    show OpenPnlSources;
import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/polymarket_sports_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceStepsProvider;
import 'package:kute/screens/analytics/components/balance_history_chart.dart'
    show BalanceHistoryChart;
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart'
    show HlIconAvailability;
import 'package:kute/screens/hyperliquid/components/hl_market_card.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/portfolio/investments_portfolio.dart'
    show PortfolioSection, portfolioSectionProvider;
import 'package:kute/screens/portfolio/portfolio_filters.dart';
import 'package:kute/screens/portfolio/portfolio_screen.dart'
    show PortfolioScreen;
import 'package:kute/screens/search/components/search_rows.dart'
    show SearchPredictionRow;
import 'package:kute/screens/shared/charts/kute_trend_chart.dart'
    show KuteTrendChart, kuteTrendPlotY, kuteTrendScaleOf;
import 'package:kute/screens/shared/kute_pill_tabs.dart';
import 'package:kute/screens/shared/position_rows_card.dart'
    show PositionStatTile;
import 'package:kute/screens/shared/rolling_number_text.dart'
    show RollingNumberText;
import 'package:kute/screens/usd/components/dollars_overview_desk.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/services/hyperliquid/hl_sparkline_cache.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';

import '../../helpers/portfolio_overrides.dart' show PortfolioTestTrading;
import '../hyperliquid/hl_market_map_fixture.dart';
import 'investments_harness.dart';

class _LivePrices extends HlLivePricesNotifier {
  @override
  HlLivePriceState build() => const HlLivePriceState();
  @override
  void watchCoins(List<String> coins, {Map<String, String>? wire}) {}
  @override
  void focus(String coin, {String? wire}) {}
  @override
  void unfocus(String coin) {}
  @override
  void acquire() {}
  @override
  void release() {}
}

class _Sports extends SportsLiveNotifier {
  @override
  Map<String, SportsMatchUpdate> build() => {};
  @override
  void connect() {}
}

PolymarketEvent _event(String id, String title, double yes,
        {String? slug, bool ended = false}) =>
    PolymarketEvent(
      id: id,
      slug: slug ?? id,
      title: title,
      volume: 1000000,
      liquidity: 500000,
      category: 'politics',
      conditionId: 'c-$id',
      ended: ended,
      outcomes: [
        PolymarketOutcome(name: 'Yes', price: yes),
        PolymarketOutcome(name: 'No', price: 1 - yes),
      ],
    );

final _events = [
  // A timed crypto round leads the feed: never listed.
  _event('round', 'Bitcoin Up or Down, 5 minutes', 0.5,
      slug: 'btc-updown-5m-1791152100'),
  _event('fed', 'Will the Fed cut rates in December?', 0.62),
  _event('over', 'Did it rain yesterday?', 0.99, ended: true),
  _event('apple', 'Will Apple be the largest company in 2026?', 0.38),
  _event('btc', 'Will Bitcoin reach \$150k this year?', 0.21),
  _event('gpt', 'Will OpenAI release GPT-6 before July?', 0.44),
  _event('rain', 'Will it rain in Lisbon on Christmas Day?', 0.31),
  _event('gold', 'Will gold close the year above \$4,500?', 0.48),
];

class _Feed extends PolyFeedNotifier {
  @override
  PolyFeedState build(PolyFeedQuery arg) =>
      PolyFeedState(events: _events, done: true);
}

HlPerpPosition _perp(String coin, double szi, double pnl,
        {double margin = 50}) =>
    HlPerpPosition(
        coin: coin,
        szi: szi,
        entryPx: 100,
        positionValue: margin * 2 + pnl,
        unrealizedPnl: pnl,
        returnOnEquity: pnl / margin,
        liquidationPx: null,
        marginUsed: margin,
        leverageType: 'cross',
        leverageValue: 2,
        maxLeverage: 40);

HlFill _opened(HlPerpPosition p, DateTime now) => HlFill(
      coin: p.coin,
      px: 100,
      sz: p.szi.abs(),
      side: p.szi > 0 ? 'B' : 'A',
      time: now.subtract(const Duration(days: 10)).millisecondsSinceEpoch,
      closedPnl: 0,
      fee: 0,
      feeToken: 'USDC',
      oid: p.coin.hashCode,
      hash: '0xopen-${p.coin}',
      dir: p.szi > 0 ? 'Open Long' : 'Open Short',
      cloid: null,
      startPosition: 0,
    );

PolymarketTransaction _bet(String id, DateTime at, double usd) =>
    PolymarketTransaction(
      id: id,
      timestamp: at,
      activity: Activity(
        proxyWallet: '0xself',
        timestamp: at.millisecondsSinceEpoch ~/ 1000,
        conditionId: '0x$id',
        type: 'TRADE',
        size: usd * 2,
        usdcSize: usd,
        transactionHash: '0x$id',
        side: 'BUY',
        asset: 'yes',
        outcomeIndex: 0,
        title: 'Will it rain tomorrow?',
        outcome: 'Yes',
        eventSlug: '',
      ),
    );

Transaction _bets(DateTime now, int count) => Transaction(
      bitcoinTransactions: const [],
      sparkTransactions: const [],
      sparkUnclaimedDeposits: const [],
      usdbTokenTransactions: const [],
      swapOrderTransactions: const [],
      polymarketTransactions: [
        for (var i = 0; i < count; i++)
          _bet('bet$i', now.subtract(Duration(hours: i + 1)), 7.25 + i),
      ],
    );

/// The founder's own book (8 December 2026): one Bitcoin short worth
/// $15.21, open profits $0.00.
final _flat = [_perp('BTC', -0.0003, 0, margin: 15.21)];

/// A long up $3.10 and a short down $1.20.
final _two = [_perp('ETH', 0.4, 3.1), _perp('BTC', -0.065, -1.2)];

OneBalanceState _balance(List<HlPerpPosition> perps) {
  var investing = 0.0;
  for (final p in perps) {
    investing += p.marginUsed + p.unrealizedPnl;
  }
  return OneBalanceState(
    dollarsUsd: 25,
    investedUsd: investing,
    investedByVenue: {
      OneBalanceVenue.investing: investing,
      OneBalanceVenue.predictions: 0,
    },
    investingKnown: true,
    predictionsKnown: true,
  );
}

const _laptop = Size(1440, 900);

final _desk = find.byKey(const ValueKey('dollars-overview-desk'));
final _figures = find.byKey(const ValueKey('dollars-desk-figures'));
final _chartCard = find.byKey(const ValueKey('dollars-desk-chart'));
final _switch = find.byKey(const ValueKey('dollars-desk-chart-switch'));
final _moving = find.byKey(const ValueKey('dollars-desk-moving'));
final _trending = find.byKey(const ValueKey('dollars-desk-trending'));
final _latest = find.byKey(const ValueKey('dollars-desk-latest'));
final _column = find.byKey(const ValueKey('dollars-positions-column'));
final _hero = find.byKey(const ValueKey('dollars-overview-hero'));

Future<void> _pump(
  WidgetTester tester, {
  Size size = _laptop,
  List<HlPerpPosition> perps = const [],
  bool browseInvesting = true,
  bool browsePredictions = true,
  int balancePrivacy = 0,
  int bets = 3,
  bool dollarHistory = true,
  List<Override> overrides = const [],
  GoRouter? router,

  /// The open positions' trades and prices, in place of the fixture's.
  OpenPnlSources Function(DateTime now)? sources,
}) async {
  final now = DateTime.now();
  await pumpInvestments(tester,
      size: size,
      designSize: KuteLayout.designSizeFor(size),
      browseInvesting: browseInvesting,
      browsePredictions: browsePredictions,
      balancePrivacy: balancePrivacy,
      balance: _balance(perps),
      history: bets == 0 ? null : _bets(now, bets),
      // As under the app's shell: the rows' ink has the page's Material.
      child: router == null
          ? const Scaffold(body: UsdAccountScreen())
          : InheritedGoRouter(
              goRouter: router,
              child: const Scaffold(body: UsdAccountScreen())),
      openPnlSources: sources?.call(now) ?? OpenPnlSources(
        activity: (_) async => const [],
        candles: (_, wire, interval, window) async {
          final start = now.subtract(window);
          final span = window.inMinutes ~/ 20;
          return [
            for (var i = 0; i < 20; i++)
              HyperliquidCandle(
                  openTime: start.add(Duration(minutes: span * i)),
                  closeTime: start.add(Duration(minutes: span * (i + 1))),
                  open: 100,
                  high: 100,
                  low: 100,
                  close: 100.0 + i % 3,
                  volume: 1),
          ];
        },
        polyHistory: (_, __, ___) async => null,
      ),
      overrides: [
        hyperliquidBrowseUniverseProvider
            .overrideWithValue(AsyncValue.data(hlMarketMapFixture)),
        hyperliquidPerpMarketsProvider
            .overrideWith((_) async => hlMarketMapFixture),
        hyperliquidBuilderMarketsMissingProvider.overrideWithValue(false),
        hyperliquidLivePricesProvider.overrideWith(_LivePrices.new),
        hyperliquidSparklineStoreProvider.overrideWithValue(
            HlSparklineStore(fetch: (wire) async => const [100, 101, 102])),
        polyBrowseFeedProvider.overrideWith(_Feed.new),
        sportsLiveProvider.overrideWith(_Sports.new),
        usdBalanceStepsProvider.overrideWithValue(dollarHistory
            ? BalanceHistory(
                opening: 0,
                changes: [
                  (now.subtract(const Duration(days: 20)), 40),
                  (now.subtract(const Duration(days: 3)), 25),
                ],
                current: 25,
              )
            : const BalanceHistory(opening: 0, changes: [], current: 0)),
        if (perps.isNotEmpty) ...[
          hyperliquidUserFillsProvider
              .overrideWith((_) async => [for (final p in perps) _opened(p, now)]),
          hyperliquidTradingProvider.overrideWith(() => PortfolioTestTrading(
              HyperliquidTradingState(
                  isInitialized: true,
                  positions: perps,
                  recentFills: [for (final p in perps) _opened(p, now)]))),
        ],
        ...overrides,
      ]);
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  // With nothing open the page opens on Investing: the Overview is a pick.
  if (perps.isEmpty) {
    final nav = find.byKey(const ValueKey('dollars-desk-nav-activity'));
    if (nav.evaluate().isNotEmpty) {
      await tester.tap(nav);
    } else {
      await tapPill(tester, 'Overview');
    }
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(UsdAccountScreen)));

String _tileValue(WidgetTester tester, String key) => tester
    .widget<Text>(find
        .descendant(
            of: find.byKey(ValueKey(key)), matching: find.byType(Text))
        .at(1))
    .data!;

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    HlIconAvailability.debugEveryLogoKnown = true;
  });
  tearDown(() => HlIconAvailability.debugEveryLogoKnown = false);

  test('the dashboard is where the Overview splits and the window draws the '
      'positions column', () {
    // A phone, MEDIUM, and an EXPANDED window too narrow for the pane
    // beside the column.
    expect(dollarsOverviewDesk(390), isFalse);
    expect(dollarsOverviewDesk(820), isFalse);
    expect(dollarsOverviewDesk(910), isFalse);
    expect(dollarsOverviewDesk(921), isFalse);
    expect(dollarsOverviewDesk(922), isTrue);
    expect(dollarsOverviewDesk(1280), isTrue);
    expect(dollarsOverviewDesk(1920), isTrue);
    // In a browser the column starts with the left navigation.
    KuteLayout.debugWeb = true;
    addTearDown(() => KuteLayout.debugWeb = false);
    expect(dollarsOverviewDesk(1000), isFalse);
    expect(dollarsOverviewDesk(1099), isFalse);
    expect(dollarsOverviewDesk(1100), isTrue);
  });

  test('Trending predictions is the browser\'s Trending in its order, never '
      'an ended market or a timed round', () {
    final listed = dollarsDeskTrendingPredictions(_events);
    expect([for (final e in listed) e.id], ['fed', 'apple', 'btc', 'gpt']);
    expect(
        [for (final e in dollarsDeskTrendingPredictions(_events, max: 5)) e.id],
        ['fed', 'apple', 'btc', 'gpt', 'rain']);
  });

  testWidgets(
      'a laptop, one flat position: figures the bar does not carry, one chart '
      'card on Balance, the two lists side by side, the position and Latest '
      'in the column', (tester) async {
    await _pump(tester, perps: _flat);
    expect(_desk, findsOneWidget);
    // The enormous Open profits hero is gone.
    expect(_hero, findsNothing);

    // Figures: Invested with its count, then what each venue holds. Never
    // the total, Available or Open profits, which the top bar carries.
    final tiles = find.descendant(
        of: _figures, matching: find.byType(PositionStatTile));
    expect([for (final t in tester.widgetList<PositionStatTile>(tiles)) t.label],
        ['Invested', 'Investing', 'Predictions']);
    expect(_tileValue(tester, 'dollars-desk-figure-invested'), r'$15.21');
    expect(
        find.descendant(of: _figures, matching: find.text('1 position')),
        findsOneWidget);
    expect(_tileValue(tester, 'dollars-desk-figure-investing'), r'$15.21');
    // Flat: no arrow, no colour.
    expect(find.descendant(of: _figures, matching: find.text(r'$0.00')),
        findsNWidgets(2));
    expect(_tileValue(tester, 'dollars-desk-figure-predictions'), r'$0.00');
    for (final repeated in ['Available', 'Dollars', 'Open profits']) {
      expect(find.descendant(of: _figures, matching: find.text(repeated)),
          findsNothing);
    }

    // One chart card at a sane height (the plot at its shortest on a 900
    // window, the dates' row under it), on Balance.
    expect(_chartCard, findsOneWidget);
    final card = tester.getSize(_chartCard);
    expect(card.height, inInclusiveRange(304, 369));
    expect(card.height, lessThan(_laptop.height / 2));
    final pills = tester.widget<KutePillTabs>(
        find.descendant(of: _switch, matching: find.byType(KutePillTabs)));
    expect([for (final i in pills.items) i.label], ['Balance', 'Open profits']);
    expect(pills.selectedIndex, 0);
    expect(find.byType(BalanceHistoryChart), findsOneWidget);
    expect(
        tester
            .widget<RollingNumberText>(
                find.byKey(const ValueKey('balance-chart-headline')))
            .text,
        r'$25.00');

    // The lists: four rows each, the browsers' own, side by side.
    expect(find.byKey(const ValueKey('dollars-desk-markets-row')),
        findsOneWidget);
    expect(find.descendant(of: _moving, matching: find.text('Moving now')),
        findsOneWidget);
    expect(find.descendant(of: _moving, matching: find.byType(HlMarketCard)),
        findsNWidgets(kDollarsDeskMarketRows));
    expect(
        find.descendant(
            of: _trending, matching: find.text('Trending predictions')),
        findsOneWidget);
    final rows = tester.widgetList<SearchPredictionRow>(find.descendant(
        of: _trending, matching: find.byType(SearchPredictionRow)));
    expect([for (final r in rows) r.event.id], ['fed', 'apple', 'btc', 'gpt']);
    expect(tester.getTopLeft(_moving).dy, tester.getTopLeft(_trending).dy);
    expect(tester.getTopLeft(_moving).dx,
        lessThan(tester.getTopLeft(_trending).dx));
    expect(find.text('See all'), findsNWidgets(3));

    // The column: the position as it was, then Latest.
    expect(tester.widget<Offstage>(_column).offstage, isFalse);
    expect(
        find.descendant(
            of: _column,
            matching: find.byKey(const ValueKey('dollars-activity-squares'))),
        findsOneWidget);
    expect(find.descendant(of: _column, matching: _latest), findsOneWidget);
    expect(find.descendant(of: _latest, matching: find.text('Latest')),
        findsOneWidget);
    // The three bets and the open: the newest four.
    expect(find.descendant(of: _latest, matching: find.text('Prediction · Yes')),
        findsNWidgets(3));
    expect(
        tester.getTopLeft(_latest).dy,
        greaterThanOrEqualTo(tester
            .getBottomLeft(
                find.byKey(const ValueKey('dollars-activity-squares')))
            .dy));
    // No Open profits strip in the column beside the chart card.
    expect(find.byKey(const ValueKey('dollars-pnl-strip')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'a narrow EXPANDED window keeps the stacked hero, MEDIUM and a phone '
      'their Overview: no dashboard, no Latest', (tester) async {
    await _pump(tester, perps: _flat, size: const Size(910, 700));
    expect(_desk, findsNothing);
    expect(_hero, findsOneWidget);
    expect(_latest, findsNothing);
    expect(_moving, findsNothing);
    await unmountInvestments(tester);

    for (final size in const [Size(820, 1180), Size(390, 844)]) {
      await _pump(tester, perps: _flat, size: size);
      expect(_desk, findsNothing, reason: '$size');
      expect(_figures, findsNothing, reason: '$size');
      expect(_latest, findsNothing, reason: '$size');
      expect(_moving, findsNothing, reason: '$size');
      expect(_trending, findsNothing, reason: '$size');
      expect(find.byKey(const ValueKey('dollars-pnl-strip')), findsOneWidget,
          reason: '$size');
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    }
  });

  // ONE SWITCH ON THE PHONE'S CARD (founder, 8 December 2026): the chart
  // card under the positions wears the laptop card's "Balance" | "Open
  // profits"; nothing else of the narrow Overview moves.
  final strip = find.byKey(const ValueKey('dollars-pnl-strip'));
  final stripSwitch = find.byKey(const ValueKey('dollars-pnl-switch'));
  String figureOf(WidgetTester tester, String key) =>
      tester.widget<RollingNumberText>(find.byKey(ValueKey(key))).text;

  for (final size in const [Size(390, 844), Size(375, 812), Size(820, 1180)]) {
    testWidgets(
        'a phone and a tablet ($size): the card opens on Open profits, '
        '"Balance" draws the Dollars balance at the same height, and the '
        'pick is the laptop card\'s own event and state', (tester) async {
      final events = recordEvents();
      await _pump(tester, perps: _two, size: size);
      expect(strip, findsOneWidget);
      final pills = tester.widget<KutePillTabs>(find.descendant(
          of: stripSwitch, matching: find.byType(KutePillTabs)));
      expect(
          [for (final i in pills.items) i.label], ['Balance', 'Open profits']);
      expect(pills.selectedIndex, 1);
      // Its name is the switch now, once.
      expect(find.byKey(const ValueKey('dollars-pnl-label')), findsNothing);
      expect(figureOf(tester, 'dollars-pnl-figure'), r'+$1.90');
      expect(find.byKey(const ValueKey('dollars-pnl-chart')), findsOneWidget);
      final open = tester.getSize(strip);

      await tester.tap(
          find.descendant(of: stripSwitch, matching: find.text('Balance')));
      await _settle(tester);
      expect(_container(tester).read(dollarsDeskChartProvider),
          DollarsDeskChart.balance);
      expect(figureOf(tester, 'dollars-balance-figure'), r'$25.00');
      expect(find.byKey(const ValueKey('dollars-pnl-figure')), findsNothing);
      expect(find.byKey(const ValueKey('dollars-pnl-chart')), findsNothing);
      final line = tester.widget<KuteTrendChart>(
          find.byKey(const ValueKey('dollars-balance-chart')));
      expect(line.values.last, 25);
      // Still, and no period picker on the compact card.
      expect(line.rangeLabels, isNull);
      expect(find.byKey(const ValueKey('trend-chart-ranges')), findsNothing);
      expect(tester.getSize(strip), open);
      expect(
          events.where((e) => e.$1 == 'analytics_tab_selected').single.$2, {
        'tab': 'balance',
        'from_tab': 'open_profits',
        'surface': 'overview',
      });
      // The pill's tap is not the card's: the Portfolio did not open.
      expect(tester.takeException(), isNull);

      // Nothing else of the laptop's dashboard on a narrow Overview.
      expect(_desk, findsNothing);
      expect(_figures, findsNothing);
      expect(_moving, findsNothing);
      expect(_latest, findsNothing);
      await unmountInvestments(tester);
    });
  }

  testWidgets(
      'the phone\'s card: about as tall with the switch as with its name; no '
      'balance history, no switch; nothing open, no card', (tester) async {
    await _pump(tester, perps: _two, size: const Size(390, 844));
    final switched = tester.getSize(strip).height;
    await unmountInvestments(tester);

    await _pump(tester,
        perps: _two, size: const Size(390, 844), dollarHistory: false);
    expect(stripSwitch, findsNothing);
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('dollars-pnl-label')))
            .data,
        'Open profits');
    expect(figureOf(tester, 'dollars-pnl-figure'), r'+$1.90');
    final named = tester.getSize(strip).height;
    expect(switched - named, inInclusiveRange(0, 8));
    await unmountInvestments(tester);

    // Nothing open: no chart card at all, as before, balance history or not.
    await _pump(tester, size: const Size(390, 844));
    expect(strip, findsNothing);
    expect(stripSwitch, findsNothing);
    expect(find.byKey(const ValueKey('dollars-balance-chart')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'the phone\'s card, balances hidden: dots on Open profits and on '
      'Balance', (tester) async {
    await _pump(tester,
        perps: _two, size: const Size(390, 844), balancePrivacy: 1);
    expect(figureOf(tester, 'dollars-pnl-figure'), '••••••');
    await tester.tap(
        find.descendant(of: stripSwitch, matching: find.text('Balance')));
    await _settle(tester);
    expect(figureOf(tester, 'dollars-balance-figure'), '••••••');
    expect(find.descendant(of: strip, matching: find.textContaining(r'$')),
        findsNothing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'the switch is the phone\'s and the tablet\'s card only: not the stacked '
      'hero, not the column\'s strip beside a browser', (tester) async {
    await _pump(tester, perps: _two, size: const Size(910, 700));
    expect(_hero, findsOneWidget);
    expect(stripSwitch, findsNothing);
    expect(find.byKey(const ValueKey('dollars-pnl-label')), findsOneWidget);
    await unmountInvestments(tester);

    await _pump(tester, perps: _two);
    await tester.tap(find.byKey(const ValueKey('dollars-desk-nav-investing')));
    await _settle(tester);
    expect(stripSwitch, findsNothing);
    while (tester.takeException() != null) {}
    await unmountInvestments(tester);
  });

  testWidgets(
      'gating: a venue whose browse is closed has no list and the other takes '
      'the row; both closed, no list at all', (tester) async {
    await _pump(tester, perps: _flat, browsePredictions: false);
    expect(_trending, findsNothing);
    expect(_moving, findsOneWidget);
    expect(find.byKey(const ValueKey('dollars-desk-markets-row')), findsNothing);
    expect(tester.getSize(_moving).width, tester.getSize(_chartCard).width);
    await unmountInvestments(tester);

    await _pump(tester, perps: _flat, browseInvesting: false);
    expect(_moving, findsNothing);
    expect(_trending, findsOneWidget);
    expect(tester.getSize(_trending).width, tester.getSize(_chartCard).width);
    await unmountInvestments(tester);

    await _pump(tester,
        perps: _flat, browseInvesting: false, browsePredictions: false);
    expect(_moving, findsNothing);
    expect(_trending, findsNothing);
    // The rest of the dashboard stands.
    expect(_figures, findsOneWidget);
    expect(_chartCard, findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'gating: an account with one venue has no tile and no list of the other, '
      '"Amount at stake" beside Invested', (tester) async {
    await _pump(tester, perps: _flat, overrides: [
      portfolioVenuesProvider.overrideWithValue(
          const PortfolioVenues(trading: true, predictions: false)),
    ]);
    final tiles = find.descendant(
        of: _figures, matching: find.byType(PositionStatTile));
    expect([for (final t in tester.widgetList<PositionStatTile>(tiles)) t.label],
        ['Invested', 'Amount at stake']);
    expect(_tileValue(tester, 'dollars-desk-figure-at-stake'), r'$15.21');
    expect(find.descendant(of: _figures, matching: find.text('Predictions')),
        findsNothing);
    expect(_trending, findsNothing);
    expect(_moving, findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'balances hidden: the tiles and the chart\'s figure are dots, the '
      'venues\' open profits go; market prices stay', (tester) async {
    await _pump(tester, perps: _two, balancePrivacy: 1);
    for (final key in [
      'dollars-desk-figure-invested',
      'dollars-desk-figure-investing',
      'dollars-desk-figure-predictions',
    ]) {
      expect(_tileValue(tester, key), '••••••', reason: key);
    }
    // No figure of the account anywhere on the pane.
    expect(
        find.descendant(of: _desk, matching: find.textContaining(r'$1.90')),
        findsNothing);
    expect(
        find.descendant(of: _figures, matching: find.textContaining(r'$')),
        findsNothing);
    expect(
        tester
            .widget<RollingNumberText>(
                find.byKey(const ValueKey('balance-chart-headline')))
            .text,
        '••••••');
    // The markets are not the person's: their rows stand as they were.
    expect(find.descendant(of: _moving, matching: find.byType(HlMarketCard)),
        findsNWidgets(kDollarsDeskMarketRows));
    expect(find.descendant(of: _trending, matching: find.text('62%')),
        findsOneWidget);

    // Open profits on the card: dots, no percent, the line in the text ink.
    await tester.tap(
        find.descendant(of: _switch, matching: find.text('Open profits')));
    await _settle(tester);
    expect(
        tester
            .widget<RollingNumberText>(
                find.byKey(const ValueKey('dollars-pnl-figure')))
            .text,
        '••••••');
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('dollars-pnl-percent')))
            .data,
        ' ');
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'balances hidden: Latest\'s amounts are dots at the first privacy '
      'level already, and at the deepest', (tester) async {
    // Shown: the rows carry their amounts.
    await _pump(tester, perps: _flat);
    expect(find.descendant(of: _latest, matching: find.text('••••')),
        findsNothing);
    expect(
        find.descendant(of: _latest, matching: find.textContaining(r'$')),
        findsNWidgets(kDollarsDeskLatestRows));
    await unmountInvestments(tester);

    for (final level in [1, 2]) {
      await _pump(tester, perps: _flat, balancePrivacy: level);
      expect(find.descendant(of: _latest, matching: find.text('••••')),
          findsNWidgets(kDollarsDeskLatestRows),
          reason: 'level $level');
      expect(
          find.descendant(of: _latest, matching: find.textContaining(r'$')),
          findsNothing,
          reason: 'level $level');
      // The column's positions are dots too.
      expect(
          find.descendant(of: _column, matching: find.textContaining(r'$')),
          findsNothing,
          reason: 'level $level');
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    }
  });

  testWidgets(
      'nothing held: the dashboard still stands (the chart on Balance, the '
      'lists), no tiles, and the column is "No open positions" with its '
      '"Start investing"', (tester) async {
    await _pump(tester, bets: 0);
    expect(_desk, findsOneWidget);
    // All of them would read $0.00.
    expect(_figures, findsNothing);
    // Balance alone: its name, no switch.
    expect(_chartCard, findsOneWidget);
    expect(_switch, findsNothing);
    expect(
        tester
            .widget<Text>(
                find.byKey(const ValueKey('dollars-desk-chart-label')))
            .data,
        'Balance');
    expect(find.byType(BalanceHistoryChart), findsOneWidget);
    expect(_moving, findsOneWidget);
    expect(_trending, findsOneWidget);

    // The empty state is the column's, once.
    expect(tester.widget<Offstage>(_column).offstage, isFalse);
    expect(
        find.descendant(
            of: _column,
            matching: find.byKey(const ValueKey('dollars-activity-empty'))),
        findsOneWidget);
    expect(find.text('No open positions'), findsOneWidget);
    expect(_latest, findsNothing);
    final start = find.byKey(const ValueKey('dollars-start-investing-wide'));
    expect(find.descendant(of: _column, matching: start), findsOneWidget);
    await tester.tap(find.descendant(
        of: start, matching: find.text('Start investing')));
    await _settle(tester);
    expect(
        _container(tester).read(investmentsTabProvider), InvestmentsTab.investing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('never had a dollar and nothing open: no chart card',
      (tester) async {
    await _pump(tester, bets: 0, dollarHistory: false);
    expect(_desk, findsOneWidget);
    expect(_chartCard, findsNothing);
    expect(_moving, findsOneWidget);
    expect(_trending, findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  test('the plot\'s height: the window\'s less the rest of the page, never '
      'under 152 nor over 520', () {
    expect(dollarsDeskPlotHeight(700), 152);
    expect(dollarsDeskPlotHeight(900), 152);
    expect(dollarsDeskPlotHeight(996), 152);
    expect(dollarsDeskPlotHeight(1080), 236);
    expect(dollarsDeskPlotHeight(1260), 416);
    expect(dollarsDeskPlotHeight(1350), 506);
    expect(dollarsDeskPlotHeight(1364), 520);
    expect(dollarsDeskPlotHeight(2000), 520);
  });

  for (final (size, plotHeight) in const [
    (Size(1440, 900), 152.0),
    (Size(1920, 1080), 236.0),
    (Size(2000, 1260), 416.0),
    (Size(2400, 1350), 506.0),
  ]) {
    testWidgets(
        'a ${size.width.toInt()} x ${size.height.toInt()} window: the plot '
        'is ${plotHeight.toInt()} tall on both charts, the card keeps its '
        'height across the switch, and the two lists start on screen',
        (tester) async {
      await _pump(tester, perps: _two, size: size);
      Rect plot() =>
          tester.getRect(find.byKey(const ValueKey('trend-chart-plot')));
      expect(plot().height, plotHeight);
      final card = tester.getSize(_chartCard);
      // The lists under the card: their heading and their first rows
      // inside the window, all of them on a tall one.
      final lists = tester.getRect(_moving);
      expect(lists.top + 120, lessThan(size.height));
      if (size.height >= 1000) {
        expect(lists.bottom, lessThanOrEqualTo(size.height));
      }
      await tester.tap(
          find.descendant(of: _switch, matching: find.text('Open profits')));
      await _settle(tester);
      expect(plot().height, plotHeight);
      expect(tester.getSize(_chartCard), card);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  }

  testWidgets(
      'the laptop\'s scale on both charts: dollar levels in a column at the '
      'right, each level with where the plot draws it (zero one of them on '
      'Open profits), the dates under the plot; balances hidden: the dates '
      'alone; the phone\'s card: no scale', (tester) async {
    final scale = find.byKey(const ValueKey('trend-chart-scale'));
    final dates = find.byKey(const ValueKey('trend-chart-times'));
    final plot = find.byKey(const ValueKey('trend-chart-plot'));
    List<String> labels() => [
          for (final t in tester.widgetList<Text>(
              find.descendant(of: scale, matching: find.byType(Text))))
            t.data!
        ];
    void expectLevels(KuteTrendChart chart) {
      final s = kuteTrendScaleOf(
          values: chart.values,
          startValue: chart.baseline ?? chart.values.first);
      final top = tester.getRect(plot).top;
      expect(labels(), isNotEmpty);
      for (final text in labels()) {
        expect(text, matches(RegExp(r'^\$\d+(\.\d\d)?$')));
        final box = tester
            .getRect(find.descendant(of: scale, matching: find.text(text)));
        expect(
            box.center.dy - top,
            closeTo(
                kuteTrendPlotY(
                    s, double.parse(text.substring(1)), chart.height),
                0.6));
        expect(box.right, closeTo(tester.getRect(plot).right, 0.01));
      }
    }

    await _pump(tester, perps: _two, size: const Size(1920, 1080));
    // Balance: $0 to $40 then $25, in dollars.
    final balance = tester.widget<KuteTrendChart>(find.descendant(
        of: find.byType(BalanceHistoryChart),
        matching: find.byType(KuteTrendChart)));
    expect(balance.axes?.valueLabel, isNotNull);
    expectLevels(balance);
    expect(labels(), containsAll([r'$0', r'$20', r'$40']));
    expect(dates, findsOneWidget);
    expect(tester.getRect(dates).top, tester.getRect(plot).bottom);

    await tester.tap(
        find.descendant(of: _switch, matching: find.text('Open profits')));
    await _settle(tester);
    final pnl = tester.widget<KuteTrendChart>(
        find.byKey(const ValueKey('dollars-pnl-chart')));
    expect(pnl.axes?.valueLabel, isNotNull);
    expectLevels(pnl);
    // Zero, written as its neighbours are (half dollars keep the cents).
    expect(labels().first, anyOf(r'$0', r'$0.00'));
    expect(dates, findsOneWidget);
    await unmountInvestments(tester);

    // Hidden: no figure on either scale.
    await _pump(tester,
        perps: _two, size: const Size(1920, 1080), balancePrivacy: 1);
    expect(scale, findsNothing);
    expect(dates, findsOneWidget);
    expect(
        find.descendant(of: _chartCard, matching: find.textContaining(r'$')),
        findsNothing);
    await tester.tap(
        find.descendant(of: _switch, matching: find.text('Open profits')));
    await _settle(tester);
    expect(scale, findsNothing);
    expect(dates, findsOneWidget);
    expect(
        find.descendant(of: _chartCard, matching: find.textContaining(r'$')),
        findsNothing);
    await unmountInvestments(tester);

    // The phone's card: as it was.
    await _pump(tester, perps: _two, size: const Size(390, 844));
    expect(scale, findsNothing);
    expect(dates, findsNothing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'the chart switch: Open profits draws the open P&L line with its '
      'ranges, the card keeps its height, and the pick is the strip\'s event '
      'with the Overview as its surface', (tester) async {
    final events = recordEvents();
    await _pump(tester, perps: _two);
    final before = tester.getSize(_chartCard);
    expect(find.byKey(const ValueKey('dollars-pnl-chart')), findsNothing);

    await tester.tap(
        find.descendant(of: _switch, matching: find.text('Open profits')));
    await _settle(tester);
    expect(_container(tester).read(dollarsDeskChartProvider),
        DollarsDeskChart.openProfits);
    expect(find.byType(BalanceHistoryChart), findsNothing);
    expect(
        tester
            .widget<RollingNumberText>(
                find.byKey(const ValueKey('dollars-pnl-figure')))
            .text,
        r'+$1.90');
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('dollars-pnl-percent')))
            .data,
        '+1.9%');
    final chart = tester.widget<KuteTrendChart>(
        find.byKey(const ValueKey('dollars-pnl-chart')));
    expect(chart.values.last, closeTo(1.9, 1e-9));
    expect(chart.zeroSplit, isTrue);
    expect(chart.baseline, 0);
    // Opened ten days back: the past day, the past week, and all of it.
    expect(chart.rangeLabels, ['1D', '1W', 'ALL']);
    expect(chart.rangeMaxWidth, KuteLayout.paneWidth);
    expect(tester.getSize(_chartCard), before);

    final picked =
        events.where((e) => e.$1 == 'analytics_tab_selected').toList();
    expect(picked.single.$2, {
      'tab': 'open_profits',
      'from_tab': 'balance',
      'surface': 'overview',
    });

    // A range is the line's own pick; the card's tap is not taken by it.
    _container(tester).read(portfolioSectionProvider.notifier).state =
        PortfolioSection.charts;
    await tester.tap(find.descendant(
        of: find.byKey(const ValueKey('trend-chart-ranges')),
        matching: find.text('1W')));
    await _settle(tester);
    expect(
        tester
            .widget<KuteTrendChart>(
                find.byKey(const ValueKey('dollars-pnl-chart')))
            .selectedRange,
        1);
    expect(_container(tester).read(portfolioSectionProvider),
        PortfolioSection.charts);

    // 1D: the last 24 hours of the same line at each hour's close.
    await tester.tap(find.descendant(
        of: find.byKey(const ValueKey('trend-chart-ranges')),
        matching: find.text('1D')));
    await _settle(tester);
    final day = tester.widget<KuteTrendChart>(
        find.byKey(const ValueKey('dollars-pnl-chart')));
    expect(day.selectedRange, 0);
    expect(day.times!.last.difference(day.times!.first),
        const Duration(days: 1));
    expect(day.times!.length, inInclusiveRange(25, 26));
    expect(day.values.last, closeTo(1.9, 1e-9));
    // The day on its own scale; the longer ranges against zero.
    expect(day.baseline, isNull);
    expect(tester.getSize(_chartCard), before);

    // Back to Balance.
    await tester
        .tap(find.descendant(of: _switch, matching: find.text('Balance')));
    await _settle(tester);
    expect(find.byType(BalanceHistoryChart), findsOneWidget);
    expect(tester.getSize(_chartCard), before);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Open profits on 1D with a position not charted: the line and its '
      'last point are the charted position alone, no cliff in the last hour',
      (tester) async {
    // ETH (0.4 long from 100) up 5 cents at every hour's close over the
    // last day: +$0.02 an hour, +$3.10 at its last candle and live. BTC's
    // prices cannot be read: not charted (-$1.20 live).
    await _pump(tester,
        perps: _two,
        sources: (now) => OpenPnlSources(
              activity: (_) async => const [],
              candles: (_, wire, interval, window) async {
                if (wire != 'ETH') return null;
                double px(DateTime close) {
                  final hours = now.difference(close).inMinutes / 60;
                  return 107.75 - 0.05 * (hours > 24 ? 24 : hours);
                }

                return [
                  for (var t = now.subtract(window);
                      t.isBefore(now);
                      t = t.add(const Duration(hours: 1)))
                    HyperliquidCandle(
                        openTime: t,
                        closeTime: t.add(const Duration(hours: 1)),
                        open: px(t),
                        high: px(t.add(const Duration(hours: 1))),
                        low: px(t),
                        close: px(t.add(const Duration(hours: 1))),
                        volume: 1),
                ];
              },
              polyHistory: (_, __, ___) async => null,
            ));
    await tester.tap(
        find.descendant(of: _switch, matching: find.text('Open profits')));
    await _settle(tester);
    await tester.tap(find.descendant(
        of: find.byKey(const ValueKey('trend-chart-ranges')),
        matching: find.text('1D')));
    await _settle(tester);
    final day = tester.widget<KuteTrendChart>(
        find.byKey(const ValueKey('dollars-pnl-chart')));
    expect(day.rangeLabels![day.selectedRange], '1D');
    final v = day.values;
    expect(v.length, inInclusiveRange(25, 26));
    expect(v.first, closeTo(0.4 * 6.55, 1e-6));
    for (var i = 1; i < v.length; i++) {
      expect(v[i] - v[i - 1], inInclusiveRange(-1e-6, 0.02 + 1e-6),
          reason: '$i');
    }
    // ETH alone at the end, as at every hour: never BTC's -$1.20 with it.
    expect(v.last, closeTo(3.1, 1e-6));
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'the card\'s tap opens the Portfolio on Balances, as the phone\'s Open '
      'profits card', (tester) async {
    // The Portfolio is a screen pushed on its route (app_router.dart): a
    // router of the test's own takes the push.
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, __) => const SizedBox.shrink()),
      GoRoute(
          path: PortfolioScreen.route,
          builder: (_, __) => const SizedBox.shrink()),
    ]);
    addTearDown(router.dispose);
    await _pump(tester, perps: _flat, router: router);
    _container(tester).read(portfolioSectionProvider.notifier).state =
        PortfolioSection.activity;
    await tester.tap(find.byKey(const ValueKey('balance-chart-headline')));
    await tester.pump();
    expect(_container(tester).read(portfolioSectionProvider),
        PortfolioSection.balances);
    expect(router.routeInformationProvider.value.uri.path,
        PortfolioScreen.route);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      '"See all" on a list is a tap on that venue\'s pill: Investing on '
      'Trending, Predictions', (tester) async {
    final events = recordEvents();
    await _pump(tester, perps: _flat);
    await tester
        .tap(find.byKey(const ValueKey('dollars-desk-moving-see-all')));
    await _settle(tester);
    final container = _container(tester);
    expect(container.read(investmentsTabProvider), InvestmentsTab.investing);
    final selection = container.read(hlBrowseSelectionProvider);
    expect(selection.tab, HlBrowseTab.trending);
    expect(
        events.where((e) => e.$1 == 'analytics_tab_selected').single.$2, {
      'tab': 'investing',
      'from_tab': 'activity',
      'surface': 'investments',
    });
    expect(events.where((e) => e.$1 == 'hyperliquid_tab_opened'), hasLength(1));
    // Behind another pill the lists are not built.
    expect(_moving, findsNothing);
    expect(_trending, findsNothing);

    await tester.tap(find.byKey(const ValueKey('dollars-desk-nav-activity')));
    await _settle(tester);
    events.clear();
    await tester
        .tap(find.byKey(const ValueKey('dollars-desk-trending-see-all')));
    await _settle(tester);
    expect(container.read(investmentsTabProvider), InvestmentsTab.predictions);
    expect(
        events.where((e) => e.$1 == 'analytics_tab_selected').single.$2, {
      'tab': 'predictions',
      'from_tab': 'activity',
      'surface': 'investments',
    });
    expect(events.where((e) => e.$1 == 'polymarket_tab_opened'), hasLength(1));
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'a Moving now row opens its market page, as from the browser, saying '
      'it came from the Overview', (tester) async {
    final events = recordEvents();
    await _pump(tester, perps: _flat, overrides: [
      // The page's own reads (no network in a test).
      hyperliquidExactMarketProvider
          .overrideWith((ref, key) => hlMarketMapFixture.first),
      hyperliquidActiveAssetCtxProvider
          .overrideWith((ref, wire) => const Stream.empty()),
      hyperliquidOrderbookProvider
          .overrideWith((ref, wire) => const Stream.empty()),
      hyperliquidPerpPositionsProvider.overrideWith((_) => const []),
      hyperliquidSpotBalancesProvider.overrideWith((_) => const []),
      hyperliquidActivityFillsProvider.overrideWith((_) => const []),
      hyperliquidLiveCandlesProvider.overrideWith((ref, key) =>
          Stream.value(const HlLiveCandlesState(candles: []))),
      hyperliquidTradeFlowProvider.overrideWith(
          (ref, coin) => Stream.value(const HlTradeFlowState())),
    ]);
    final first = tester.widget<HlMarketCard>(find
        .descendant(of: _moving, matching: find.byType(HlMarketCard))
        .first);
    await tester.tap(find
        .descendant(of: _moving, matching: find.byType(HlMarketCard))
        .first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final sheet =
        tester.widget<HlMarketDetailSheet>(find.byType(HlMarketDetailSheet));
    expect(sheet.market.coin, first.market.coin);
    expect(sheet.source, 'overview');
    final viewed =
        events.where((e) => e.$1 == 'hyperliquid_market_viewed').single;
    expect(viewed.$2?['coin'], first.market.coin);
    expect(viewed.$2?['entry_source'], 'overview');
    // The page's own exceptions in this bare harness are not this test's.
    while (tester.takeException() != null) {}
    await unmountInvestments(tester);
  });

  testWidgets(
      'a Trending predictions row is the market\'s view with the Overview as '
      'its source; Latest\'s "See all" is the Activity screen on the '
      'Investments scope', (tester) async {
    final events = recordEvents();
    await _pump(tester, perps: _flat);
    await tester
        .tap(find.byKey(const ValueKey('dollars-desk-latest-see-all')));
    await tester.pump();
    final opened =
        events.where((e) => e.$1 == 'activity_history_opened').single;
    expect(opened.$2?['entry_source'], 'overview');
    expect(opened.$2?['scope'], 'investments');
    while (tester.takeException() != null) {}
    await unmountInvestments(tester);

    events.clear();
    await _pump(tester, perps: _flat);
    await tester.tap(find.byKey(const ValueKey('dollars-desk-trending-fed')));
    await tester.pump();
    final viewed = events.where((e) => e.$1 == 'polymarket_viewed').single;
    expect(viewed.$2?['source'], 'overview');
    while (tester.takeException() != null) {}
    await unmountInvestments(tester);
  });
}
