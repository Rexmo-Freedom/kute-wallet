// The Predictions position page on the desk (founder, 7 December 2026, of
// a held "Warriors vs. Pelicans" on a 2000 px browser window: "this
// screen is very mobile oriented. make it work well on desktop"). On the
// desk it is the market page's shape: the market's own chart across the
// left, the held outcome marked on it as the market page marks it, and
// one column at the right: what the position is worth, the two figures,
// the dial as the what-if tool, then the cards. A phone and MEDIUM are as
// they were.
//
// Checked at 1440x900, 1920x1080 and 2400x1300 for every state the page
// has (a game, a Yes / No market held on No, an event of many outcomes, a
// resting sell, a settled win and a settled loss), and on a phone, which
// keeps its own order and draws no chart; shot when asked:
//   DESK_FULL_RENDER=<dir> flutter test \
//     test/render/poly_position_desk_render_test.dart
//
// And sold (founder, the same day: "once sell is done, exit the screen
// also, nothing else to do there right"): on the desk the page stays
// under the sell ticket's side panel, so a sale of the whole position
// takes the page away as the ticket closes; a sale of part of it keeps
// the page. The ticket here is a stand-in route and the sale is recorded
// as the ticket records it (markSoldOptimistically): no order is placed.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/advisor_provider.dart' show aiEnabledProvider;
import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/polymarket_cost_basis_provider.dart';
import 'package:kute/providers/polymarket_game_lines_provider.dart';
import 'package:kute/providers/polymarket_game_timeline_provider.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_sats_pnl_provider.dart'
    show predictionUsdCostProvider;
import 'package:kute/providers/polymarket_sports_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/screens/polymarket/components/market_chart.dart';
import 'package:kute/screens/polymarket/components/position_detail_sheet.dart';
import 'package:kute/screens/polymarket/components/position_journey.dart';
import 'package:kute/screens/polymarket/components/position_speedometer.dart';
import 'package:kute/screens/polymarket/components/sell_sheet.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/services/tracking_service.dart';

import '../helpers/balance_privacy.dart';
import 'desk_full_support.dart';

class _NoGames extends SportsLiveNotifier {
  @override
  Map<String, SportsMatchUpdate> build() => const {};
  @override
  void connect() {}
}

class _NoTimeline extends PolyGameTimelineNotifier {
  @override
  PolyGameTimeline build(String arg) => PolyGameTimeline.empty;
}

class _NoCostBasis extends StateNotifier<Map<String, double>>
    implements PolymarketCostBasisNotifier {
  _NoCostBasis() : super(const {});
  @override
  Future<void> addCost(String tokenId, double paidUsdc) async {}
  @override
  Future<void> reset(String tokenId) async {}
  @override
  Future<void> scaleByRemaining(
      String tokenId, double fractionRemaining) async {}
  @override
  double? costFor(String tokenId) => null;
}

/// The account as the page reads it: its resting [orders].
class _Trading extends PolymarketTradingNotifier {
  _Trading(this.orders);
  final List<Order> orders;
  @override
  Future<PolymarketTradingState> build() async =>
      PolymarketTradingState(openOrders: orders);
}

/// The account as the sell ticket finds it: signed in, [_state]'s rows.
class _Account extends PolymarketTradingNotifier {
  _Account(this._state);
  final PolymarketTradingState _state;
  @override
  Future<PolymarketTradingState> build() async => _state;
}

class _Prices extends LivePriceNotifier {
  @override
  LivePriceState build() => const LivePriceState();
}

/// A made-up but plausible history for [token] ending now at [last]: a
/// soft walk, the same for a token on every run.
List<PolymarketPricePoint> _history(String token, double last) {
  final now = DateTime.now();
  var seed = token.codeUnits.fold<int>(7, (a, b) => (a * 31 + b) & 0x7fffffff);
  double rnd() {
    seed = (seed * 1103515245 + 12345) & 0x7fffffff;
    return seed / 0x7fffffff - 0.5;
  }

  const n = 160;
  final walk = <double>[last];
  for (var i = 1; i < n; i++) {
    walk.add((walk.last + rnd() * 0.02 - 0.0004).clamp(0.01, 0.99));
  }
  return [
    for (var i = 0; i < n; i++)
      PolymarketPricePoint(
          timestamp: now.subtract(Duration(hours: n - 1 - i)),
          price: walk[n - 1 - i]),
  ];
}

// ── A game: Warriors vs. Pelicans, the Warriors held ──────────────────

final _nba = PolymarketEvent(
  id: 'e-nba',
  slug: 'nba-gsw-nop',
  title: 'Warriors vs. Pelicans',
  volume: 820000,
  volume24hr: 96000,
  liquidity: 140000,
  category: 'sports',
  conditionId: 'c-nba',
  gameId: 4411,
  // A fixed day far ahead: the header's kickoff reads the same on every
  // run (the phone's shots are compared byte for byte).
  startTime: DateTime(2031, 3, 14, 19, 30),
  endDate: DateTime(2031, 3, 14, 19, 30),
  description: 'In the upcoming NBA game, if the Warriors win, the market '
      'resolves to "Warriors". If the Pelicans win, it resolves to '
      '"Pelicans".',
  teams: const [
    PolymarketTeam(name: 'Pelicans', abbreviation: 'nop', ordering: 'home'),
    PolymarketTeam(name: 'Warriors', abbreviation: 'gsw', ordering: 'away'),
  ],
  outcomes: const [
    PolymarketOutcome(name: 'Warriors', price: 0.585, tokenId: 'gsw'),
    PolymarketOutcome(name: 'Pelicans', price: 0.415, tokenId: 'nop'),
  ],
);

/// 8.47 Warriors shares bought at about 60¢, now 58.5%.
const _warriors = PolymarketPosition(
  marketId: 'c-nba',
  marketQuestion: 'Warriors vs. Pelicans',
  outcome: 'Warriors',
  size: 8.47,
  avgPrice: 0.6033,
  currentPrice: 0.585,
  pnl: -0.15,
  pnlPercent: -3,
  isResolved: false,
  tokenId: 'gsw',
  eventSlug: 'nba-gsw-nop',
);

// ── A Yes / No market, held on No ─────────────────────────────────────

final _aliens = PolymarketEvent(
  id: 'aliens',
  slug: 'aliens-before-2027',
  title: 'Will the US confirm that aliens exist before 2027?',
  volume: 1200000,
  liquidity: 50000,
  category: 'science',
  endDate: DateTime(2027, 1, 1),
  conditionId: 'c-aliens',
  description: 'This market will resolve to "Yes" if the President of the '
      'United States publicly confirms the existence of extraterrestrial '
      'life by December 31, 2026. Otherwise it resolves to "No".',
  outcomes: const [
    PolymarketOutcome(
        name: 'Yes', price: 0.06, tokenId: 'y', conditionId: 'c-aliens'),
    PolymarketOutcome(
        name: 'No', price: 0.94, tokenId: 'n', conditionId: 'c-aliens'),
  ],
);

PolymarketPosition _no({bool resolved = false, bool? won}) =>
    PolymarketPosition(
      marketId: 'c-aliens',
      marketQuestion: 'Will the US confirm that aliens exist before 2027?',
      outcome: 'No',
      size: 40,
      avgPrice: 0.9,
      currentPrice: resolved ? (won == true ? 1 : 0) : 0.94,
      pnl: 1.6,
      pnlPercent: 4.4,
      isResolved: resolved,
      won: won,
      tokenId: 'n',
      eventSlug: 'aliens-before-2027',
      endDateStr: '2027-01-01T00:00:00Z',
    );

// ── An event of many outcomes, one of them held ───────────────────────

final _election = PolymarketEvent(
  id: 'el',
  slug: 'presidential-election-winner-2028',
  title: 'Presidential Election Winner 2028',
  volume: 9200000,
  liquidity: 900000,
  category: 'politics',
  endDate: DateTime(2028, 11, 7),
  conditionId: 'c-el',
  description: 'Resolves to the winner of the 2028 US presidential election.',
  outcomes: [
    for (final (i, (name, p)) in const [
      ('J.D. Vance', 0.29),
      ('Gavin Newsom', 0.21),
      ('Alexandria Ocasio-Cortez', 0.08),
      ('Marco Rubio', 0.06),
      ('Josh Shapiro', 0.05),
      ('Pete Buttigieg', 0.04),
      ('Andy Beshear', 0.03),
    ].indexed)
      PolymarketOutcome(
        name: name,
        question: 'Will $name win the 2028 US Presidential Election?',
        price: p,
        tokenId: 'el$i-y',
        noTokenId: 'el$i-n',
        conditionId: 'c-el$i',
      ),
  ],
);

/// 100 Newsom Yes shares bought at 17¢, now 21%.
const _newsom = PolymarketPosition(
  marketId: 'c-el1',
  marketQuestion: 'Will Gavin Newsom win the 2028 US Presidential Election?',
  outcome: 'Yes',
  size: 100,
  avgPrice: 0.17,
  currentPrice: 0.21,
  pnl: 4,
  pnlPercent: 23.5,
  isResolved: false,
  tokenId: 'el1-y',
  eventSlug: 'presidential-election-winner-2028',
  endDateStr: '2028-11-07T00:00:00Z',
);

/// A sell of the Warriors resting at 72¢.
final _restingSell = Order(
  id: 'rest-sell',
  market: 'c-nba',
  assetId: 'gsw',
  owner: 'x',
  side: 'SELL',
  price: '0.72',
  originalSize: '8.47',
  sizeMatched: '0',
  outcome: 'Warriors',
);

final Map<String, PolymarketEvent> _events = {
  for (final e in [_nba, _aliens, _election]) e.slug: e,
};

/// [account]: the positions come from it, as in the app, rather than
/// from [position] alone (the sale tests).
List<Override> _overrides(PolymarketPosition position,
        {List<Order> orders = const [], PolymarketTradingState? account}) =>
    [
      balancePrivacyOverride(0),
      if (account == null) ...[
        polymarketClaimablePositionsProvider
            .overrideWithValue([if (position.isResolved) position]),
        polymarketActivePositionsProvider
            .overrideWithValue([if (!position.isResolved) position]),
      ],
      livePriceProvider.overrideWith(_Prices.new),
      sportsLiveProvider.overrideWith(_NoGames.new),
      polyGameTimelineProvider.overrideWith(_NoTimeline.new),
      aiEnabledProvider.overrideWith((ref) async => false),
      polymarketCostBasisProvider.overrideWith((ref) => _NoCostBasis()),
      predictionUsdCostProvider.overrideWith((ref, id) async => null),
      polymarketTradingProvider.overrideWith(
          () => account == null ? _Trading(orders) : _Account(account)),
      for (final e in _events.values) ...[
        polymarketEventDetailsProvider(e.slug).overrideWith((ref) async => e),
        polyGameLinesProvider
            .overrideWith((ref, slug) async => PolyGameLines.fromEvent(e)),
      ],
      polyPositionJourneyProvider.overrideWith((ref, key) async => null),
      polymarketMarketHistoryProvider.overrideWith((ref, params) async {
        for (final e in _events.values) {
          for (final o in e.outcomes) {
            if (o.tokenId == params.tokenId) {
              return _history(params.tokenId, o.price);
            }
            if (o.noTokenId == params.tokenId) {
              return _history(params.tokenId, 1 - o.price);
            }
          }
        }
        return _history(params.tokenId, 0.5);
      }),
    ];

typedef _State = (String, PolymarketPosition, List<Order>);

final List<_State> _states = [
  ('game', _warriors, const []),
  ('game_pending_sell', _warriors, [_restingSell]),
  ('yesno_no', _no(), const []),
  ('event', _newsom, const []),
  ('won', _no(resolved: true, won: true), const []),
  ('lost', _no(resolved: true, won: false), const []),
];

/// The three desks the founder's window is checked at.
const List<(String, Size)> _desks = [
  ('1440x900', Size(1440, 900)),
  ('1920x1080', Size(1920, 1080)),
  ('2400x1300', Size(2400, 1300)),
];

const (String, Size) _phone = ('430x932', Size(430, 932));

Future<void> _pump(WidgetTester tester, _State state, Size size,
    {bool dark = false}) async {
  final (_, position, orders) = state;
  await pumpDeskPage(tester,
      size: size,
      dark: dark,
      // The account as the app has it once Predictions was opened (the
      // shell builds it): the page lists its resting orders.
      page: Consumer(builder: (context, ref, _) {
        ref.watch(polymarketTradingProvider);
        return PositionDetailSheet(position: position);
      }),
      overrides: _overrides(position, orders: orders),
      frames: 20);
}

const _chartKey = ValueKey('poly-position-desk-chart');
const _columnKey = ValueKey('poly-position-desk-column');
const _protectKey = ValueKey('poly-position-protect');

// ── Sold ──────────────────────────────────────────────────────────────

const _wallet = '0x00000000000000000000000000000000000000aa';
const _homeKey = ValueKey('where-the-position-was-opened-from');

/// The Warriors as the account lists them before the sale.
PolymarketTradingState _holding() => PolymarketTradingState(
      isAuthenticated: true,
      usdcBalance: 10,
      walletAddress: '0x00000000000000000000000000000000000000ee',
      proxyWalletAddress: _wallet,
      openPositions: [
        Position(
          proxyWallet: _wallet,
          asset: 'gsw',
          conditionId: 'c-nba',
          size: 8.47,
          avgPrice: 0.6033,
          initialValue: 8.47 * 0.6033,
          currentValue: 8.47 * 0.585,
          cashPnl: -0.15,
          percentPnl: -3,
          totalBought: 8.47,
          realizedPnl: 0,
          percentRealizedPnl: 0,
          curPrice: 0.585,
          redeemable: false,
          title: 'Warriors vs. Pelicans',
          slug: 'nba-gsw-nop',
          eventSlug: 'nba-gsw-nop',
          outcome: 'Warriors',
          outcomeIndex: 0,
          oppositeOutcome: 'Pelicans',
          oppositeAsset: 'nop',
        ),
      ],
    );

/// The position's page opened, as the app opens it, over a home page on a
/// 1440x900 desk. Returns the root navigator and the account.
Future<(NavigatorState, PolymarketTradingNotifier)> _open(
    WidgetTester tester) async {
  const size = Size(1440, 900);
  final router = GoRouter(routes: [
    GoRoute(
        path: '/',
        builder: (_, __) =>
            const Scaffold(key: _homeKey, body: SizedBox.expand())),
  ]);
  addTearDown(router.dispose);
  await pumpDeskRouter(tester,
      size: size,
      dark: false,
      router: router,
      overrides: _overrides(_warriors, account: _holding()));
  final home = tester.element(find.byKey(_homeKey));
  final container = ProviderScope.containerOf(home);
  // The account is read before the page opens, as the shell has it.
  await container.read(polymarketTradingProvider.future);
  PositionDetailSheet.show(home, position: _warriors);
  await deskFullFrames(tester, 12);
  expect(_page, findsOneWidget);
  return (
    Navigator.of(home, rootNavigator: true),
    container.read(polymarketTradingProvider.notifier),
  );
}

final Finder _page = find.byType(PositionDetailSheet, skipOffstage: false);

/// The page is gone and can be opened again (a later buy of the same
/// outcome opens its page as any other).
void _expectLeft() {
  expect(_page, findsNothing);
  expect(OpenOnce.isOpen('${PositionDetailSheet.routeName}:gsw'), isFalse);
}

/// A route over the page under [name] (the sell ticket's side panel, the
/// sold confirmation): see-through, as both are.
void _cover(NavigatorState navigator, String name) =>
    navigator.push<void>(PageRouteBuilder<void>(
      settings: RouteSettings(name: name),
      opaque: false,
      pageBuilder: (_, __, ___) => const SizedBox.expand(),
    ));

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    PolyDialDragMemory.debugReset();
    OpenOnce.reset();
    KuteSideFlow.reset();
  });

  // ── The desk: the market page's shape ──────────────────────────────

  for (final state in _states) {
    for (final (label, size) in _desks) {
      testWidgets(
          'desk ${state.$1} $label: the chart across the left, one column '
          'at the right', (tester) async {
        await _pump(tester, state, size);
        expect(tester.takeException(), isNull);
        final resolved = state.$2.isResolved;

        // One chart, the market's own, from the left edge to the column
        // and down to the window's foot: no band left empty under it.
        expect(
            find.descendant(
                of: find.byKey(_chartKey), matching: find.byType(MarketChart)),
            findsOneWidget);
        expect(find.byType(MarketChart), findsOneWidget);
        final chart = tester.getRect(find.byKey(_chartKey));
        final column = tester.getRect(find.byKey(_columnKey));
        expect(chart.left, kuteDeskGutter);
        expect(chart.bottom, closeTo(size.height - kuteDeskGutter, 1));
        expect(chart.height, greaterThanOrEqualTo(420));
        expect(column.left - chart.right, closeTo(kuteDeskGutter, 1));
        expect(column.right, closeTo(size.width - kuteDeskGutter, 1));
        expect(column.width, inInclusiveRange(400, 520));

        // The column: the figures first, then the dial at its own size,
        // then Protect it and the cards.
        Rect inColumn(Finder f) {
          final r = tester.getRect(f);
          expect(r.left, greaterThanOrEqualTo(column.left - 0.5));
          expect(r.right, lessThanOrEqualTo(column.right + 0.5));
          return r;
        }

        final pnl = inColumn(find.byKey(PositionDetailSheet.pnlFigureKey));
        final payout =
            inColumn(find.byKey(PositionDetailSheet.payoutFigureKey));
        final details = inColumn(find.byKey(PositionDetailSheet.detailsRowKey));
        final closing =
            inColumn(find.byKey(PositionDetailSheet.closingConditionsKey));
        expect(payout.top, closeTo(pnl.top, 2));
        var above = pnl.bottom;
        if (resolved) {
          expect(find.byType(PolyPositionSpeedometer), findsNothing);
        } else {
          final dial = inColumn(find.byType(PolyPositionSpeedometer));
          expect(dial.width, lessThanOrEqualTo(kPolyDeskDialWidth));
          expect(dial.top, greaterThan(pnl.bottom));
          final protect = inColumn(find.byKey(_protectKey));
          expect(protect.top, greaterThan(dial.bottom));
          above = protect.bottom;
        }
        expect(details.top, greaterThan(above));
        expect(closing.top, greaterThan(details.bottom));

        // "View market" stays: it opens the event's whole page (its other
        // outcomes, buying more), not only the chart.
        inColumn(find.byKey(PositionDetailSheet.seeMarketRowKey));

        expectDeskNothingStretched(tester, allow: [find.byKey(_chartKey)]);
        await deskFullEnd(tester);
      });
    }

    testWidgets('phone ${state.$1}: its own order, no chart', (tester) async {
      await _pump(tester, state, _phone.$2);
      expect(tester.takeException(), isNull);
      expect(find.byKey(_chartKey), findsNothing);
      expect(find.byKey(_columnKey), findsNothing);
      expect(find.byType(MarketChart), findsNothing);
      final pnl = tester.getRect(find.byKey(PositionDetailSheet.pnlFigureKey));
      final details =
          tester.getRect(find.byKey(PositionDetailSheet.detailsRowKey));
      expect(details.top, greaterThan(pnl.bottom));
      if (!state.$2.isResolved) {
        // The dial leads, across the screen, then Protect it, then the
        // figures.
        final dial = tester.getRect(find.byType(PolyPositionSpeedometer));
        final protect = tester.getRect(find.byKey(_protectKey));
        expect(dial.width, greaterThan(kPolyDeskDialWidth));
        expect(protect.top, greaterThan(dial.bottom));
        expect(pnl.top, greaterThan(protect.bottom));
      }
      await deskFullEnd(tester);
    });
  }

  testWidgets(
      'a browser window too narrow for the desk keeps the two panes: no '
      'chart', (tester) async {
    KuteLayout.debugWeb = true;
    addTearDown(() => KuteLayout.debugWeb = false);
    await _pump(tester, _states.first, const Size(1000, 700));
    expect(tester.takeException(), isNull);
    expect(find.byKey(_chartKey), findsNothing);
    expect(find.byType(MarketChart), findsNothing);
    expect(find.byType(PolyPositionSpeedometer), findsOneWidget);
    await deskFullEnd(tester);
  });

  // ── Sold ───────────────────────────────────────────────────────────

  testWidgets(
      'sold whole from the ticket: the page waits under it, then leaves as '
      'it closes', (tester) async {
    final (navigator, account) = await _open(tester);
    _cover(navigator, SellSheet.routeName);
    await deskFullFrames(tester, 4);

    account.markSoldOptimistically(
        tokenId: 'gsw', sharesSold: 8.47, heldShares: 8.47, proceedsUsd: 4.95);
    await deskFullFrames(tester, 4);
    // The ticket finishes first: nothing changes beside it meanwhile.
    expect(_page, findsOneWidget);

    // The ticket closes itself and the sold confirmation follows, as
    // sell_sheet.dart does it.
    navigator.popUntil((r) => r.settings.name != SellSheet.routeName);
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _cover(navigator, 'sold-confirmation'));
    await deskFullFrames(tester, 12);
    _expectLeft();

    // Done on the confirmation: back where the position was opened from.
    navigator.pop();
    await deskFullFrames(tester, 8);
    expect(find.byKey(_homeKey), findsOneWidget);
    expect(navigator.canPop(), isFalse);
    expect(tester.takeException(), isNull);
    await deskFullEnd(tester);
  });

  testWidgets('sold whole with nothing over the page: it closes',
      (tester) async {
    final (navigator, account) = await _open(tester);
    account.markSoldOptimistically(
        tokenId: 'gsw', sharesSold: 8.47, heldShares: 8.47, proceedsUsd: 4.95);
    await deskFullFrames(tester, 12);
    _expectLeft();
    expect(find.byKey(_homeKey), findsOneWidget);
    expect(navigator.canPop(), isFalse);
    expect(tester.takeException(), isNull);
    await deskFullEnd(tester);
  });

  testWidgets(
      'sold whole under the sold confirmation: taken from under it, the '
      'confirmation stays', (tester) async {
    final (navigator, account) = await _open(tester);
    _cover(navigator, 'sold-confirmation');
    await deskFullFrames(tester, 4);
    account.markSoldOptimistically(
        tokenId: 'gsw', sharesSold: 8.47, heldShares: 8.47, proceedsUsd: 4.95);
    await deskFullFrames(tester, 8);
    _expectLeft();
    expect(navigator.canPop(), isTrue);
    navigator.pop();
    await deskFullFrames(tester, 8);
    expect(find.byKey(_homeKey), findsOneWidget);
    expect(navigator.canPop(), isFalse);
    expect(tester.takeException(), isNull);
    await deskFullEnd(tester);
  });

  testWidgets(
      'sold in part, or another position sold: the page stays',
      (tester) async {
    final (navigator, account) = await _open(tester);
    _cover(navigator, SellSheet.routeName);
    await deskFullFrames(tester, 4);

    account.markSoldOptimistically(
        tokenId: 'gsw', sharesSold: 3, heldShares: 8.47, proceedsUsd: 1.75);
    account.markSoldOptimistically(
        tokenId: 'nop', sharesSold: 5, heldShares: 5, proceedsUsd: 2.05);
    await deskFullFrames(tester, 4);
    navigator.popUntil((r) => r.settings.name != SellSheet.routeName);
    await deskFullFrames(tester, 12);

    expect(_page, findsOneWidget);
    expect(find.byKey(_chartKey), findsOneWidget);
    expect(tester.takeException(), isNull);
    await deskFullEnd(tester);
  });

  for (final state in _states) {
    for (final (label, size) in [..._desks, _phone]) {
      for (final dark in [false, true]) {
        final mode = dark ? 'dark' : 'light';
        // Dark only where the founder's window is.
        if (dark && label != '1920x1080') continue;
        testWidgets('render: ${state.$1} $label $mode',
            skip: deskFullDir == null, (tester) async {
          await deskFullAssets(tester);
          await _pump(tester, state, size, dark: dark);
          expect(tester.takeException(), isNull);
          await deskFullShoot(tester, 'pm_position_${state.$1}_${label}_$mode');
          await deskFullEnd(tester);
        });
      }
    }
  }
}
