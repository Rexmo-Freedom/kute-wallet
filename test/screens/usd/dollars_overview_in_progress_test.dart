// The Dollars Overview shows what is being placed (founder, 9 November
// 2026: "On the Overview we must show exactly there what bets or
// investments are in progress of being implemented, as soon as they
// touch"), as ONE card from the accept to the listed position (founder,
// 10 November 2026, on 2.2.0 (98): "After the investment is placed, the old
// one stays there for a bit, until it eventually leaves. This can't be,
// show the actual one, with placing and when it's placed, we just show
// placed"): the order holds one slot, keyed by its position, drawn by the
// position's own row widget: "Placing" from the accept, placed the moment
// it fills (the fill's own figures), then the listed position in place,
// never a second or a stale card. A tap while it places opens the order's
// own slip again, locked (standing_order_slips.dart; founder, 11 November
// 2026: no white journey sheet, no Cancel); it counts toward the four;
// cancelled, it goes.
// Predictions and Investing alike.
//
// NOT PLACED, THE CARD STAYS (founder, 8 December 2026: "tried to place and
// it failed. it should show in the overview the failed prediction"): the
// same card in the same slot, saying "Could not place prediction" (an
// Investing order: "Order not placed") in place of "Placing", exactly
// while the order's ticket still says so (its funded order's stop): a tap
// opens that ticket again; a new try takes the slot with its Placing card;
// the stop cleared or its time up, the card goes; a cancelled order shows
// nothing; no empty state while one is shown.
//
// A filled order ends once (founder, 10 November 2026: sold, the Overview
// still showed "Prediction placed"): its sale or its result ends it for
// good; a read that lags never takes its card away (founder, 1 December
// 2026); the card waits for its position at most kDollarsFilledCardHold
// and leaves on time without another rebuild.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/hyperliquid_market.dart'
    show HlFill, HlPerpPosition;
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolymarketPosition, polymarketActivePositionsProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart'
    show
        PolymarketTradingNotifier,
        PolymarketTradingState,
        polymarketTradingProvider;
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/screens/portfolio/components/position_rows.dart'
    show HlPositionRow, PlacingBetRow, PolyPositionRow;
import 'package:kute/screens/shared/kute_motion.dart' show RollingFigure;
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/shared/standing_order_slips.dart';
import 'package:kute/screens/usd/components/dollars_activity_tab.dart';
import 'package:kute/screens/usd/usd_account_screen.dart'
    show
        InvestmentsBody,
        InvestmentsTab,
        UsdAccountScreen,
        dollarsOverviewEmptyProvider;
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/standing_orders/standing_order_store.dart';
import 'package:kute/services/standing_orders/standing_orders_provider.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show Position;

import '../../helpers/portfolio_overrides.dart' show PortfolioTestTrading;
import '../../services/standing_orders/fake_secret_store.dart';
import 'investments_harness.dart';

/// The standing orders' store without Hive: nothing waits on real I/O.
class _MemoryStore extends StandingOrderStore {
  _MemoryStore() : super(secrets: FakeSecretStore(), boxName: 'unused');

  @override
  Future<List<StandingOrder>> load(String walletId) async => const [];
  @override
  Future<void> save(StandingOrder order) async {}
  @override
  Future<void> remove(StandingOrder order) async {}
}

HlPerpPosition _perp(String coin, double margin, {double szi = 1}) =>
    HlPerpPosition(
    coin: coin,
    szi: szi,
    entryPx: 100,
    positionValue: margin * 2,
    unrealizedPnl: 0,
    returnOnEquity: 0,
    liquidationPx: null,
    marginUsed: margin,
    leverageType: 'cross',
    leverageValue: 2,
    maxLeverage: 40);

/// The account's positions, changed by the test (a fill landing).
class _Trading extends PortfolioTestTrading {
  _Trading(super.initial);

  void land(List<HlPerpPosition> positions) => state = AsyncData(
      HyperliquidTradingState(isInitialized: true, positions: positions));
}

StandingOrder _prediction(
        {String id = 'so_p',
        StandingOrderState state = StandingOrderState.funding,
        DateTime? at,
        String? token}) =>
    StandingOrder(
      id: id,
      walletId: 'spending',
      venue: StandingOrderVenue.predictions,
      marketKey: token ?? 'tok-$id',
      marketTitle: 'Will it rain tomorrow?',
      sideLabel: 'Yes',
      isBuy: true,
      size: 19.23,
      approvedPrice: 0.52,
      amountUsd: 10,
      orderKind: 'market',
      state: state,
      createdAt: at ?? DateTime.now(),
      updatedAt: at ?? DateTime.now(),
    );

StandingOrder _investing(
        {StandingOrderState state = StandingOrderState.funding,
        String coin = 'ETH',
        String? positionCoin,
        bool isBuy = true,
        String id = 'so_i',
        DateTime? at}) =>
    StandingOrder(
      id: id,
      walletId: 'spending',
      venue: StandingOrderVenue.investing,
      marketKey: coin,
      positionCoin: positionCoin,
      marketTitle: '$coin · Perp',
      sideLabel: isBuy ? 'long' : 'short',
      isBuy: isBuy,
      size: 20,
      approvedPrice: 3000,
      amountUsd: 20,
      orderKind: 'market',
      state: state,
      createdAt: at ?? DateTime.now(),
      updatedAt: at ?? DateTime.now(),
      leverage: 2,
      marketKind: 'perp',
    );

/// The funded orders the tickets read their stop from, set by the test.
class _Funded extends FundedOrdersNotifier {
  _Funded([this.initial = const []]);
  final List<FundedOrderRecord> initial;

  @override
  List<FundedOrderRecord> build() => initial;

  void put(List<FundedOrderRecord> records) => state = records;
}

/// A funded order on [marketKey] stopped before its money moved, as the
/// ticket there shows it ("Could not place prediction", "Try again").
FundedOrderRecord _stop(String marketKey,
        {String id = 'fo_stop',
        OneBalanceVenue venue = OneBalanceVenue.predictions,
        String side = 'Yes',
        String market = 'Rain tomorrow',
        double usd = 10,
        DateTime? at,
        FundedOrderKind kind = FundedOrderKind.order}) =>
    FundedOrderRecord(
      id: id,
      label: FundedOrderLabel(
          venue: venue,
          orderUsd: usd,
          side: side,
          market: market,
          marketKey: marketKey,
          kind: kind),
      stage: FundedOrderStage.failed,
      createdAt: at ?? DateTime.now(),
      updatedAt: at ?? DateTime.now(),
      stoppedAt: FundedOrderStage.preparing,
      moneyAt: FundedMoneyAt.investments,
      reason: 'refused',
    );

/// The Predictions positions the account lists, changed by the test (the
/// fill landing, the sale).
final _positions = StateProvider<List<PolymarketPosition>>((_) => const []);

PolymarketPosition _poly(String token) => PolymarketPosition(
    marketId: token,
    marketQuestion: 'Will it rain tomorrow?',
    outcome: 'Yes',
    size: 19.23,
    avgPrice: 0.52,
    currentPrice: 0.52,
    pnl: 0,
    pnlPercent: 0,
    isResolved: false,
    tokenId: token);

class _Prices extends LivePriceNotifier {
  @override
  LivePriceState build() => const LivePriceState(live: false, prices: {});
  @override
  void acquire() {}
  @override
  void release() {}
  @override
  void pause() {}
  @override
  void resume() {}
}

ProviderContainer _container(WidgetTester tester) => ProviderScope.containerOf(
    tester.element(find.byType(InvestmentsBody, skipOffstage: false)));

/// The real Predictions notifier over a state of the test's own, so the
/// Data API's reads can be played by hand (debugApplyPositionsRead).
class _Pm extends PolymarketTradingNotifier {
  @override
  Future<PolymarketTradingState> build() async => PolymarketTradingState(
        isAuthenticated: true,
        usdcBalance: 20,
        balanceKnown: true,
        walletAddress: '0x00000000000000000000000000000000000000ee',
        proxyWalletAddress: '0x00000000000000000000000000000000000000aa',
      );
}

/// The Data API's row for [token], [size] shares at 52c.
Position _apiRow(String token, double size) => Position(
      proxyWallet: '0x00000000000000000000000000000000000000aa',
      asset: token,
      conditionId: '0xc0nd',
      size: size,
      avgPrice: .52,
      initialValue: size * .52,
      currentValue: size * .52,
      cashPnl: 0,
      percentPnl: 0,
      totalBought: size,
      realizedPnl: 0,
      percentRealizedPnl: 0,
      curPrice: .52,
      redeemable: false,
      title: 'Will it rain tomorrow?',
      slug: 'rain',
      eventSlug: 'rain-tomorrow',
      outcome: 'Yes',
      outcomeIndex: 0,
      oppositeOutcome: 'No',
      oppositeAsset: 'rain-no',
    );

/// The same slot: the same place and width. Its height follows its words,
/// which wrap rather than cut (founder, 10 November 2026, on 2.2.0 (99):
/// "on the overview the text is cut"), so "Prediction placed" may take a
/// line more than "Placing".
void expectSameSlot(Rect actual, Rect slot) {
  expect(actual.topLeft, slot.topLeft);
  expect(actual.width, slot.width);
}

/// Overview is the last pill and the page opens on Investing (founder, 25
/// November 2026): these tests open Overview by the link that names it.
const _onOverview = UsdAccountScreen(initialTab: InvestmentsTab.activity);

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    OpenOnce.reset();
  });

  final squares = find.byKey(const ValueKey('dollars-activity-squares'));
  Finder inSquares(Finder f) => find.descendant(of: squares, matching: f);

  /// The card keyed [key] within the squares: its place among them. The
  /// hero above may gain its open P&L line as the first position lists
  /// (founder, 13 November 2026), moving the whole list, never the slot.
  Rect slotRect(WidgetTester tester, String key) => tester
      .getRect(inSquares(find.byKey(ValueKey(key))))
      .shift(-tester.getTopLeft(squares));

  /// The keys of the squares' cards, in order: every card is keyed by
  /// the position it is (or places into).
  List<String> order(WidgetTester tester) => [
        for (final e in inSquares(find.byWidgetPredicate((w) =>
                w.key is ValueKey<String> &&
                ((w.key! as ValueKey<String>).value.startsWith('poly-') ||
                    (w.key! as ValueKey<String>).value.startsWith('hl-'))))
            .evaluate())
          (e.widget.key! as ValueKey<String>).value,
      ];

  Finder text(String key, String words) => find.descendant(
      of: inSquares(find.byKey(ValueKey(key))),
      matching: find.textContaining(words));

  Finder figure(String key, String value) => find.descendant(
      of: inSquares(find.byKey(ValueKey(key))),
      matching:
          find.byWidgetPredicate((w) => w is RollingFigure && w.text == value));

  group('pure', () {
    final now = DateTime(2026, 11, 9, 12);
    StandingOrder at(StandingOrder o, StandingOrderState s, Duration ago) =>
        o.copyWith(state: s, updatedAt: now.subtract(ago));

    List<String?> ids(List<DollarsOverviewSlot> slots) =>
        [for (final s in slots) s.order?.id ?? s.id];

    test('one slot per order, newest first, keyed by its position; open '
        'ones always, a fresh fill until it hands over; failed, cancelled '
        'and old fills never; then the ranked positions', () {
      final a = at(_prediction(id: 'a'), StandingOrderState.funding,
          Duration.zero);
      final b = at(_investing(), StandingOrderState.posting, Duration.zero);
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(minutes: 1));
      final old = at(_prediction(id: 'o'), StandingOrderState.filled,
          const Duration(minutes: 6));
      final failed = at(_prediction(id: 'x'), StandingOrderState.failed,
          Duration.zero);
      final cancelled = at(_prediction(id: 'c'), StandingOrderState.cancelled,
          Duration.zero);
      final all = [old, failed, cancelled, filled, a, b];
      final slots =
          dollarsOverviewSlots(['hl-BTC'], all, listed: {'hl-BTC'}, now: now);
      expect([for (final s in slots) s.id],
          ['hl-ETH', 'poly-tok-a', 'poly-tok-f', 'hl-BTC']);
      expect(ids(slots), ['so_i', 'a', 'f', 'hl-BTC']);
      expect(
          ids(dollarsOverviewSlots(const [], all,
              listed: {}, now: now, ended: {'f'})),
          ['so_i', 'a'],
          reason: 'sold or settled: its card never returns');
      expect(ids(dollarsOverviewSlots(const [], all, listed: {}, now: now)),
          ['so_i', 'a', 'f'],
          reason: 'a read that lags (listed once, left out now) never '
              'takes a fresh fill\'s card away');
      expect(
          ids(dollarsOverviewSlots(const [], all,
              listed: {}, now: now, investing: false)),
          ['a', 'f']);
    });

    test('the slot is the position the order places into: the listed one, '
        'else the perp, or the spot holding for a spot order', () {
      final perp = _investing(coin: 'HYPE');
      final spot = StandingOrder.fromJson(
          {...perp.toJson(), 'marketKind': 'spot', 'leverage': 1})!;
      expect(dollarsStandingSlotId(perp, {}), 'hl-HYPE');
      expect(dollarsStandingSlotId(spot, {}), 'hl-spot-HYPE');
      expect(dollarsStandingSlotId(perp, {'hl-spot-HYPE'}), 'hl-spot-HYPE');
      expect(dollarsStandingSlotId(_prediction(id: 'p'), {}), 'poly-tok-p');
    });

    test('an order into a position already listed takes that position\'s '
        'slot: one slot, never two', () {
      final open = at(_investing(), StandingOrderState.posting, Duration.zero);
      final slots = dollarsOverviewSlots(['hl-BTC', 'hl-ETH'], [open],
          listed: {'hl-BTC', 'hl-ETH'}, now: now);
      expect([for (final s in slots) s.id], ['hl-ETH', 'hl-BTC']);
      expect(slots.first.order, open);
      expect(slots.last.order, isNull);
    });

    test('filled and listed: the listed slot says placed until the card '
        'hold; sold, or past the hold, the plain position', () {
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      final slots = dollarsOverviewSlots(['poly-tok-f'], [filled],
          listed: {'poly-tok-f'}, now: now);
      expect(slots.single.order, filled);
      expect(
          dollarsOverviewSlots(['poly-tok-f'], [filled],
                  listed: {'poly-tok-f'},
                  now: now,
                  ended: {'f'})
              .single
              .order,
          isNull,
          reason: 'sold or being sold');
      expect(
          dollarsOverviewSlots(['poly-tok-f'], [filled],
                  listed: {'poly-tok-f'},
                  now: filled.updatedAt.add(kDollarsFilledCardHold))
              .single
              .order,
          isNull,
          reason: 'past the card hold');
    });

    test('ended: a fill whose position is being sold or was sold after the '
        'accept', () {
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      expect(dollarsEndedOrders([filled]), isEmpty);
      expect(dollarsEndedOrders([filled], selling: {'poly-tok-f'}), ['f']);
      expect(
          dollarsEndedOrders([filled], soldAt: {
            'poly-tok-f': filled.createdAt.add(const Duration(seconds: 1))
          }),
          ['f']);
      expect(
          dollarsEndedOrders([filled], soldAt: {
            'poly-tok-f': filled.createdAt.subtract(const Duration(days: 1))
          }),
          isEmpty);
    });

    test('a fresh fill\'s position takes the first slot; the rest ranked',
        () {
      final filled = at(_investing(coin: 'SOL'), StandingOrderState.filled,
          const Duration(minutes: 1));
      expect(
          dollarsPinnedRanked(['hl-BTC', 'hl-ETH', 'hl-SOL'], [filled],
              now: now),
          ['hl-SOL', 'hl-BTC', 'hl-ETH']);
      expect(
          dollarsPinnedRanked(['hl-BTC', 'hl-SOL'], [
            at(_investing(coin: 'SOL'), StandingOrderState.filled,
                const Duration(minutes: 6))
          ], now: now),
          ['hl-BTC', 'hl-SOL'],
          reason: 'after the hold the ranking is back');
    });

    test('a filled card waits for its position at most the card hold, and '
        'once ended never comes back', () {
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      expect(ids(dollarsOverviewSlots(const [], [filled], listed: {}, now: now)),
          ['f']);
      expect(
          dollarsOverviewSlots(const [], [filled],
              listed: {}, now: now, ended: {'f'}),
          isEmpty,
          reason: 'the position listed once, then was sold');
      expect(
          dollarsOverviewSlots(const [], [
            at(_prediction(id: 'f'), StandingOrderState.filled,
                kDollarsFilledCardHold)
          ], listed: {}, now: now),
          isEmpty,
          reason: 'past the card hold');
    });

    test('a fill ends when its result is in (a settled prediction), never '
        'by its position listing', () {
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      final open = at(_prediction(id: 'o'), StandingOrderState.posting,
          Duration.zero);
      expect(dollarsEndedOrders([filled, open]), isEmpty);
      expect(
          dollarsEndedOrders([filled, open],
              settled: {'poly-tok-f', 'poly-tok-o'}),
          ['f'],
          reason: 'an open order is never ended here');
      expect(dollarsEndedOrders([filled], settled: {'poly-tok-other'}),
          isEmpty);
    });

    test('a builder dex (HIP-3) perp: the slot is the coin the account '
        'holds it by ("hl-xyz:NVDA"), never the displayed "hl-NVDA"; filled '
        'and listed, ONE slot (2.2.0 (101): a Nvidia short showed its '
        'placed card beside the listed position)', () {
      final nvda = at(
          _investing(coin: 'NVDA', positionCoin: 'xyz:NVDA', isBuy: false),
          StandingOrderState.filled,
          const Duration(seconds: 10));
      expect(dollarsStandingPositionIds(nvda),
          ['hl-xyz:NVDA', 'hl-spot-NVDA']);
      expect(dollarsStandingSlotId(nvda, {}), 'hl-xyz:NVDA',
          reason: 'not listed yet: the row it will list under');
      final listed = {'hl-BTC', 'hl-xyz:NVDA'};
      final slots = dollarsOverviewSlots(['hl-xyz:NVDA', 'hl-BTC'], [nvda],
          listed: listed, now: now);
      expect([for (final s in slots) s.id], ['hl-xyz:NVDA', 'hl-BTC']);
      expect(slots.first.order, nvda,
          reason: 'the listed row says placed: the order draws no card of '
              'its own');
      expect(
          dollarsPinnedRanked(['hl-BTC', 'hl-xyz:NVDA'], [nvda], now: now),
          ['hl-xyz:NVDA', 'hl-BTC']);
      // Another dex's Nvidia is another position: the order keeps its own.
      expect(dollarsStandingSlotId(nvda, {'hl-io:NVDA'}), 'hl-xyz:NVDA');
    });

    test('an Investing order kept before the position coin was (the '
        'displayed coin only) still finds its builder dex position: never '
        'its own card beside it', () {
      final legacy = at(_investing(coin: 'NVDA', isBuy: false),
          StandingOrderState.filled, const Duration(seconds: 10));
      expect(dollarsStandingPlacesInto(legacy, 'hl-xyz:NVDA'), isTrue);
      expect(dollarsStandingPlacesInto(legacy, 'hl-NVDA'), isTrue);
      expect(dollarsStandingPlacesInto(legacy, 'hl-xyz:NVDAX'), isFalse);
      expect(dollarsStandingPlacesInto(legacy, 'hl-spot-xyz:NVDA'), isFalse);
      final listed = {'hl-BTC', 'hl-xyz:NVDA'};
      expect(dollarsStandingSlotId(legacy, listed), 'hl-xyz:NVDA');
      final slots = dollarsOverviewSlots(['hl-xyz:NVDA', 'hl-BTC'], [legacy],
          listed: listed, now: now);
      expect([for (final s in slots) s.id], ['hl-xyz:NVDA', 'hl-BTC']);
      expect(slots.first.order, legacy);
      // A spot order matches its holding only.
      final spot = StandingOrder.fromJson(
          {...legacy.toJson(), 'marketKind': 'spot', 'leverage': 1})!;
      expect(dollarsStandingPlacesInto(spot, 'hl-xyz:NVDA'), isFalse);
      expect(dollarsStandingSlotId(spot, {}), 'hl-spot-NVDA');
    });

    test('the position coin is kept with the order', () {
      final o = _investing(coin: 'NVDA', positionCoin: 'xyz:NVDA');
      expect(StandingOrder.fromJson(o.toJson())!.positionCoin, 'xyz:NVDA');
      expect(o.copyWith(state: StandingOrderState.filled).positionCoin,
          'xyz:NVDA');
      expect(
          StandingOrder.fromJson({...o.toJson()}..remove('positionCoin'))!
              .positionCoin,
          isNull);
    });

    test('Investing closes: a perp closing, or closed by a fill after the '
        'accept, ends its filled order', () {
      final nvda = at(
          _investing(coin: 'NVDA', positionCoin: 'xyz:NVDA', isBuy: false),
          StandingOrderState.filled,
          const Duration(seconds: 10));
      HlFill fill(String dir, DateTime at, {String coin = 'xyz:NVDA'}) =>
          HlFill(
              coin: coin,
              px: 180,
              sz: 0.06,
              side: 'B',
              time: at.millisecondsSinceEpoch,
              closedPnl: 0,
              fee: 0,
              feeToken: 'USDC',
              oid: 1,
              hash: '0x',
              dir: dir,
              cloid: null);
      final closedAt = nvda.createdAt.add(const Duration(seconds: 5));
      final closes = dollarsHlCloses([
        fill('Open Short', nvda.createdAt),
        fill('Close Short', closedAt),
        fill('Close Long', closedAt, coin: 'BTC'),
      ]);
      expect(closes.keys, {'hl-xyz:NVDA', 'hl-BTC'});
      expect(closes['hl-xyz:NVDA']!.millisecondsSinceEpoch,
          closedAt.millisecondsSinceEpoch);
      expect(dollarsEndedOrders([nvda], soldAt: closes), ['so_i']);
      expect(dollarsEndedOrders([nvda], selling: {'hl-xyz:NVDA'}), ['so_i']);
      expect(
          dollarsEndedOrders([nvda],
              soldAt: dollarsHlCloses([fill('Open Short', closedAt)])),
          isEmpty,
          reason: 'its own opening fill is no sale');
      expect(
          dollarsEndedOrders([nvda],
              soldAt: dollarsHlCloses([
                fill('Close Short',
                    nvda.createdAt.subtract(const Duration(days: 1)))
              ])),
          isEmpty,
          reason: 'an earlier position of the coin');
    });

    // NOT PLACED (founder, 8 December 2026): one truth with the ticket.
    test('the stops a ticket still shows: stopped and not tried again, '
        'inside the ticket\'s own time and never past a day; one per '
        'market, orders only', () {
      final stop = _stop('tok-a', at: now);
      expect(StandingOrderSlips.stopsShown([stop], now), [stop]);
      expect(
          StandingOrderSlips.stopOn(
              [stop], StandingOrderVenue.predictions, 'tok-a', now),
          stop);
      expect(
          StandingOrderSlips.stopOn(
              [stop], StandingOrderVenue.investing, 'tok-a', now),
          isNull,
          reason: 'the other venue\'s ticket says nothing');
      // Tried again on the ticket (its stop cleared): nothing.
      expect(
          StandingOrderSlips.stopsShown([stop.copyWith(cleared: true)], now),
          isEmpty);
      // The ticket's own time for the notice.
      final end = now.add(FundedOrdersNotifier.stopStepsFor);
      expect(StandingOrderSlips.stopsShown([stop], end), [stop]);
      expect(
          StandingOrderSlips.stopsShown(
              [stop], end.add(const Duration(milliseconds: 1))),
          isEmpty);
      expect(
          StandingOrderSlips.stopsShown(
              [stop], now.add(const Duration(hours: 24, minutes: 1))),
          isEmpty,
          reason: 'never past a day');
      // A newer order on the market (records are newest first): its own
      // state is the ticket's, the older stop is not shown again.
      final newer = FundedOrderRecord(
          id: 'fo_new',
          label: stop.label,
          stage: FundedOrderStage.preparing,
          createdAt: now,
          updatedAt: now);
      expect(StandingOrderSlips.stopsShown([newer, stop], now), isEmpty);
      expect(
          StandingOrderSlips.stopsShown(
              [newer.copyWith(stage: FundedOrderStage.done), stop], now),
          isEmpty,
          reason: 'another order on the market accepted');
      // Margin added to a position has no card.
      expect(
          StandingOrderSlips.stopsShown([
            _stop('ETH',
                venue: OneBalanceVenue.investing,
                kind: FundedOrderKind.margin,
                at: now)
          ], now),
          isEmpty);
      // One per market, the newest.
      final other = _stop('tok-b', id: 'fo_b', at: now);
      final older = _stop('tok-a', id: 'fo_old', at: now);
      expect(StandingOrderSlips.stopsShown([other, stop, older], now),
          [other, stop]);
    });

    test('the failed orders shown: the stop\'s own order when it failed; '
        'cancelled, placed or on its way, none; no order on record, the '
        'stop\'s own facts', () {
      final began = now.subtract(const Duration(minutes: 2));
      final stop = _stop('tok-x', at: began);
      StandingOrder own(StandingOrderState s) =>
          at(_prediction(id: 'x'), s, const Duration(minutes: 1));
      final failed = own(StandingOrderState.failed);
      expect(dollarsFailedOrders([failed], [stop]), [failed]);
      expect(dollarsFailedOrders([own(StandingOrderState.cancelled)], [stop]),
          isEmpty,
          reason: 'the person cancelled it: nothing failed');
      expect(dollarsFailedOrders([own(StandingOrderState.filled)], [stop]),
          isEmpty);
      expect(dollarsFailedOrders([own(StandingOrderState.funding)], [stop]),
          isEmpty,
          reason: 'its own Placing card');
      expect(dollarsFailedOrders([failed], const []), isEmpty,
          reason: 'the ticket no longer says so');
      // An order from before the stop's funding began is another order.
      final earlier = at(_prediction(id: 'x'), StandingOrderState.failed,
          const Duration(minutes: 9));
      for (final all in [
        <StandingOrder>[],
        [earlier],
        [at(_prediction(id: 'other'), StandingOrderState.failed, Duration.zero)],
      ]) {
        final drawn = dollarsFailedOrders(all, [stop]).single;
        expect(drawn.id, '${kDollarsStopOrderId}fo_stop');
        expect(drawn.venue, StandingOrderVenue.predictions);
        expect(drawn.marketKey, 'tok-x');
        expect(drawn.marketTitle, 'Rain tomorrow');
        expect(drawn.sideLabel, 'Yes');
        expect(drawn.amountUsd, 10);
        expect(drawn.state, StandingOrderState.failed);
      }
      // Investing the same way.
      final eth = _stop('ETH',
          venue: OneBalanceVenue.investing, side: 'Long', at: began);
      final order = at(_investing(), StandingOrderState.failed, Duration.zero);
      expect(dollarsFailedOrders([order], [eth]), [order]);
      expect(dollarsFailedOrders(const [], [eth]).single.venue,
          StandingOrderVenue.investing);
    });

    test('a failed order shown keeps the slot it held while placing; a '
        'newer order on its market takes it; one drawn from its stop '
        'stands where its time puts it', () {
      final a = at(_prediction(id: 'a'), StandingOrderState.funding,
          Duration.zero);
      final x = at(_prediction(id: 'x'), StandingOrderState.failed,
          Duration.zero);
      final b = at(_investing(), StandingOrderState.posting, Duration.zero);
      expect(ids(dollarsOverviewSlots(['hl-BTC'], [a, x, b],
              listed: {'hl-BTC'}, now: now, failed: [x])),
          ['so_i', 'x', 'a', 'hl-BTC']);
      expect(
          ids(dollarsOverviewSlots(['hl-BTC'], [a, x, b],
              listed: {'hl-BTC'}, now: now)),
          ['so_i', 'a', 'hl-BTC'],
          reason: 'not shown by its ticket: it goes, as before');
      // The same market tried again: the new order's card is the slot's.
      final again = _prediction(id: 'x2', token: 'tok-x', at: now);
      final retried = dollarsOverviewSlots(const [], [x, again],
          listed: {}, now: now, failed: [x]);
      expect(ids(retried), ['x2']);
      // Listed already (the order was adding to it): the position's slot.
      final listed = dollarsOverviewSlots(['hl-BTC', 'poly-tok-x'], [x],
          listed: {'hl-BTC', 'poly-tok-x'}, now: now, failed: [x]);
      expect([for (final s in listed) s.id], ['poly-tok-x', 'hl-BTC']);
      expect(listed.first.order, x);
      // Drawn from its stop: on no record, placed among the orders by time.
      final old =
          _prediction(id: 'a', at: now.subtract(const Duration(minutes: 5)));
      final young = _investing(at: now);
      final drawn = dollarsStopOrder(_stop('tok-s',
          at: now.subtract(const Duration(minutes: 1))));
      final all = [old, young];
      expect(
          ids(dollarsOverviewSlots(const [], all,
              listed: {}, now: now, failed: [drawn])),
          ['so_i', drawn.id, 'a']);
      expect(all, [old, young], reason: 'the list given is not changed');
      expect(
          ids(dollarsOverviewSlots(const [], all,
              listed: {}, now: now, failed: [drawn], predictions: false)),
          ['so_i']);
    });

    test('the next hold end counts the instant a stop\'s card leaves', () {
      final stop = _stop('tok-a', at: now.subtract(const Duration(minutes: 5)));
      final leaves = stop.updatedAt
          .add(FundedOrdersNotifier.stopStepsFor)
          .add(const Duration(milliseconds: 1));
      expect(dollarsNextHoldEnd(const [], now: now, stops: [stop]), leaves);
      expect(StandingOrderSlips.stopsShown([stop], leaves), isEmpty);
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      expect(dollarsNextHoldEnd([filled], now: now, stops: [stop]),
          filled.updatedAt.add(kDollarsFilledCardHold));
      expect(dollarsNextHoldEnd(const [], now: leaves, stops: [stop]), isNull);
    });

    test('the next hold end: the card hold, then the slot hold, then none',
        () {
      final filled = at(_prediction(id: 'f'), StandingOrderState.filled,
          const Duration(seconds: 30));
      expect(dollarsNextHoldEnd([filled], now: now),
          filled.updatedAt.add(kDollarsFilledCardHold));
      expect(
          dollarsNextHoldEnd([filled],
              now: filled.updatedAt.add(kDollarsFilledCardHold)),
          filled.updatedAt.add(kDollarsFilledHold));
      expect(
          dollarsNextHoldEnd([filled],
              now: filled.updatedAt.add(kDollarsFilledHold)),
          isNull);
      expect(
          dollarsNextHoldEnd(
              [at(_prediction(), StandingOrderState.posting, Duration.zero)],
              now: now),
          isNull);
    });
  });

  testWidgets(
      'a prediction leads the squares from the accept as one card saying '
      'Placing; a tap opens its own slip again; failed with nothing on '
      'its ticket to say, or cancelled, it goes',
      (tester) async {
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      hyperliquidTradingProvider.overrideWith(() => PortfolioTestTrading(
          HyperliquidTradingState(
              isInitialized: true, positions: [_perp('BTC', 500)]))),
    ]);
    expect(order(tester), ['hl-BTC']);
    final notifier = _container(tester).read(standingOrdersProvider.notifier);

    notifier.debugReplace([_prediction()]);
    await tester.pump();
    expect(order(tester), ['poly-tok-so_p', 'hl-BTC']);
    final card = inSquares(find.byKey(const ValueKey('poly-tok-so_p')));
    // The position row's look (PortfolioPositionRow), built from the order.
    expect(find.descendant(of: card, matching: find.byType(PlacingBetRow)),
        findsOneWidget);
    expect(text('poly-tok-so_p', 'Placing'), findsOneWidget);
    expect(find.textContaining('Moving money'), findsNothing);
    expect(figure('poly-tok-so_p', r'$10.00'), findsOneWidget);
    // The existing square, two side by side.
    expect(inSquares(find.byKey(const ValueKey('portfolio-square'))),
        findsNWidgets(2));
    // No spinner anywhere on it.
    expect(inSquares(find.byType(CircularProgressIndicator)), findsNothing);

    notifier.debugReplace([_prediction(state: StandingOrderState.posting)]);
    await tester.pump();
    expect(text('poly-tok-so_p', 'Placing'), findsOneWidget);
    // Its tap is the slip its order was left on, again, locked on it
    // (the one way back, standing_order_slips.dart): never a journey
    // sheet, never a Cancel.
    addTearDown(StandingOrderSlips.debugReset);
    final opened = <Set<String>>[];
    StandingOrderSlips.remember(
        venue: StandingOrderVenue.predictions,
        marketKey: 'tok-so_p',
        orderId: 'so_p',
        open: (_, follow) async => opened.add(follow));
    await tester.tap(card);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(opened, [<String>{}]);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Cancel'), findsNothing);

    notifier
        .debugReplace([_prediction(state: StandingOrderState.needsApproval)]);
    await tester.pump();
    expect(text('poly-tok-so_p', 'Needs your approval'), findsOneWidget);

    notifier.debugReplace([_prediction(state: StandingOrderState.failed)]);
    await tester.pump();
    expect(order(tester), ['hl-BTC']);
    notifier.debugReplace([_prediction(state: StandingOrderState.cancelled)]);
    await tester.pump();
    expect(order(tester), ['hl-BTC']);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  // NOT PLACED, THE CARD STAYS (founder, 8 December 2026, of a prediction
  // whose funding failed with nothing moved: "tried to place and it
  // failed. it should show in the overview the failed prediction").
  group('not placed', () {
    const key = 'poly-tok-so_p';
    final empty = find.byKey(const ValueKey('dollars-activity-empty'));

    /// The taps that opened an order's ticket again from its record.
    List<String> reopened() {
      final opened = <String>[];
      addTearDown(StandingOrderSlips.debugReset);
      StandingOrderSlips.debugOpenRebuilt =
          (order, follow) async => opened.add('${order.id} past $follow');
      return opened;
    }

    testWidgets(
        'a prediction that could not be placed keeps its card in its slot, '
        'the same card saying so; a tap opens its ticket again; tried '
        'again, the new order\'s Placing card takes the slot',
        (tester) async {
      final clock = DateTime.now();
      late _Funded funded;
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            fundedOrdersProvider.overrideWith(() => funded = _Funded()),
            hyperliquidTradingProvider.overrideWith(() => PortfolioTestTrading(
                HyperliquidTradingState(
                    isInitialized: true, positions: [_perp('BTC', 500)]))),
          ]);
      final notifier =
          _container(tester).read(standingOrdersProvider.notifier);
      notifier.debugReplace([_prediction(at: clock)]);
      await tester.pump();
      expect(order(tester), [key, 'hl-BTC']);
      expect(text(key, 'Placing'), findsOneWidget);
      final slot = slotRect(tester, key);

      // Its funding stops, nothing moved: the ticket says "Could not place
      // prediction" (its stop), and so does its card, where it was.
      final stop = _stop('tok-so_p', at: clock);
      funded.put([stop]);
      notifier.debugReplace(
          [_prediction(state: StandingOrderState.failed, at: clock)]);
      await tester.pump();
      expect(order(tester), [key, 'hl-BTC']);
      final card = inSquares(find.byKey(const ValueKey(key)));
      expect(find.descendant(of: card, matching: find.byType(PlacingBetRow)),
          findsOneWidget);
      expect(text(key, 'Could not place prediction'), findsOneWidget);
      expect(text(key, 'Will it rain tomorrow?'), findsOneWidget);
      expect(figure(key, r'$10.00'), findsOneWidget);
      expect(find.textContaining('Placing'), findsNothing);
      expect(find.textContaining('Placement failed'), findsNothing);
      expectSameSlot(slotRect(tester, key), slot);
      // The same square beside the position's, nothing added to it.
      expect(inSquares(find.byKey(const ValueKey('portfolio-square'))),
          findsNWidgets(2));
      expect(inSquares(find.byType(CircularProgressIndicator)), findsNothing);
      expect(empty, findsNothing);

      // A tap: its ticket again, from its record, looking past no other
      // order (nothing placed, nothing retried by the card).
      final opened = reopened();
      await tester.tap(card);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(opened, ['so_p past {}']);
      expect(find.byType(BottomSheet), findsNothing);

      // "Try again" on the ticket clears its stop, then the new order is
      // on its way: its Placing card, in that same slot, the one card.
      funded.put([stop.copyWith(cleared: true)]);
      await tester.pump();
      expect(order(tester), ['hl-BTC']);
      funded.put([
        FundedOrderRecord(
            id: 'fo_again',
            label: stop.label,
            stage: FundedOrderStage.preparing,
            createdAt: clock,
            updatedAt: clock),
        stop.copyWith(cleared: true),
      ]);
      notifier.debugReplace([
        _prediction(state: StandingOrderState.failed, at: clock),
        _prediction(id: 'so_p2', token: 'tok-so_p', at: clock),
      ]);
      await tester.pump();
      expect(order(tester), [key, 'hl-BTC']);
      expect(text(key, 'Placing'), findsOneWidget);
      expect(find.textContaining('Could not place'), findsNothing);
      expectSameSlot(slotRect(tester, key), slot);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });

    testWidgets(
        'it leaves when its ticket stops saying so: on time by itself, '
        'never later', (tester) async {
      var clock = DateTime.now();
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            fundedOrdersProvider.overrideWith(
                () => _Funded([_stop('tok-so_p', at: clock)])),
          ]);
      _container(tester).read(standingOrdersProvider.notifier).debugReplace(
          [_prediction(state: StandingOrderState.failed, at: clock)]);
      await tester.pump();
      expect(order(tester), [key]);
      expect(text(key, 'Could not place prediction'), findsOneWidget);
      // Alone: the lone card under the heading, never the empty state.
      expect(empty, findsNothing);
      expect(find.byKey(const ValueKey('dollars-activity-positions-heading')),
          findsOneWidget);
      expect(inSquares(find.byKey(const ValueKey('portfolio-lone'))),
          findsOneWidget);
      expect(_container(tester).read(dollarsOverviewEmptyProvider), isFalse);

      // Still there just before the ticket's time for it is up...
      const shown = FundedOrdersNotifier.stopStepsFor;
      clock = clock.add(shown - const Duration(seconds: 1));
      await tester.pump(shown - const Duration(seconds: 1));
      await tester.pump();
      expect(order(tester), [key]);
      // ...and gone the moment it is, with no other rebuild.
      clock = clock.add(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(order(tester), isEmpty);
      expect(find.textContaining('Could not place'), findsNothing);
      expect(empty, findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });

    testWidgets(
        'an order the person cancelled shows nothing; nor one whose '
        'ticket has no stop to show', (tester) async {
      final clock = DateTime.now();
      late _Funded funded;
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            fundedOrdersProvider.overrideWith(
                () => funded = _Funded([_stop('tok-so_p', at: clock)])),
          ]);
      final notifier =
          _container(tester).read(standingOrdersProvider.notifier);
      notifier.debugReplace(
          [_prediction(state: StandingOrderState.cancelled, at: clock)]);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(order(tester), isEmpty);
      expect(find.textContaining('Could not place'), findsNothing);
      expect(empty, findsOneWidget);
      // Failed with nothing on its ticket to say (no stop): it goes.
      funded.put(const []);
      notifier.debugReplace(
          [_prediction(state: StandingOrderState.failed, at: clock)]);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(order(tester), isEmpty);
      expect(empty, findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });

    testWidgets(
        'a stop with no order on record: the card from what the ticket '
        'recorded of it, opening nothing', (tester) async {
      final clock = DateTime.now();
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            fundedOrdersProvider.overrideWith(
                () => _Funded([_stop('tok-so_p', at: clock, usd: 8)])),
          ]);
      await tester.pump();
      expect(order(tester), [key]);
      expect(text(key, 'Rain tomorrow'), findsOneWidget);
      expect(text(key, 'Could not place prediction'), findsOneWidget);
      expect(figure(key, r'$8.00'), findsOneWidget);
      expect(empty, findsNothing);
      final opened = reopened();
      await tester.tap(inSquares(find.byKey(const ValueKey(key))));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(opened, isEmpty);
      expect(find.byType(BottomSheet), findsNothing);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });

    testWidgets(
        'Investing the same way: "Order not placed" in the slot; its '
        'position listed already, the listed card says it, with the same '
        'tap', (tester) async {
      final clock = DateTime.now();
      late _Trading trading;
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            fundedOrdersProvider.overrideWith(() => _Funded([
                  _stop('ETH',
                      venue: OneBalanceVenue.investing,
                      side: 'Long',
                      market: 'Ethereum',
                      usd: 20,
                      at: clock),
                ])),
            hyperliquidTradingProvider.overrideWith(() => trading = _Trading(
                HyperliquidTradingState(
                    isInitialized: true, positions: [_perp('BTC', 500)]))),
          ]);
      final notifier =
          _container(tester).read(standingOrdersProvider.notifier);
      notifier.debugReplace([_investing(at: clock)]);
      await tester.pump();
      expect(text('hl-ETH', 'Long · Placing'), findsOneWidget);
      final slot = slotRect(tester, 'hl-ETH');

      notifier.debugReplace(
          [_investing(state: StandingOrderState.failed, at: clock)]);
      await tester.pump();
      expect(order(tester), ['hl-ETH', 'hl-BTC']);
      expect(text('hl-ETH', 'Long · Order not placed'), findsOneWidget);
      expect(figure('hl-ETH', r'$20.00'), findsOneWidget);
      expect(find.textContaining('Placing'), findsNothing);
      expectSameSlot(slotRect(tester, 'hl-ETH'), slot);
      final opened = reopened();
      await tester.tap(inSquares(find.byKey(const ValueKey('hl-ETH'))));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(opened, ['so_i past {}']);

      // The order was adding to a position the account lists: that card
      // stays the card and says it; never a second ETH card.
      trading.land([_perp('BTC', 500), _perp('ETH', 20)]);
      await tester.pump();
      await tester.pump();
      expect(order(tester), ['hl-ETH', 'hl-BTC']);
      expect(inSquares(find.byType(HlPositionRow)), findsNWidgets(2));
      expect(text('hl-ETH', 'Long · Order not placed'), findsOneWidget);
      expectSameSlot(slotRect(tester, 'hl-ETH'), slot);
      await tester.tap(inSquares(find.byKey(const ValueKey('hl-ETH'))));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(opened, ['so_i past {}', 'so_i past {}']);
      expect(find.byType(BottomSheet), findsNothing);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  });

  // A MARKET PAGE'S COLUMN (founder, 7 December 2026, of a position listed
  // under the ticket and again under "Open positions": "do not show it
  // twice. Just show the ammoutn we have please"): the page's own position
  // is its row above the list, so the list leaves it out by the id its row
  // lists under (a builder dex's "hl-xyz:NVDA").
  testWidgets(
      'a market page\'s column leaves its own position out, an order '
      'placing into it too; alone, no heading and no empty state',
      (tester) async {
    final trading = _Trading(HyperliquidTradingState(
        isInitialized: true,
        positions: [_perp('xyz:NVDA', 500), _perp('BTC', 300)]));
    await pumpInvestments(tester,
        child: const Scaffold(
          body: SingleChildScrollView(
            child: DollarsActivityTab(
                inPane: true,
                pnl: false,
                startInvesting: false,
                exclude: {'hl-xyz:NVDA'}),
          ),
        ),
        size: const Size(1440, 900),
        overrides: [
          hyperliquidTradingProvider.overrideWith(() => trading),
          fundedOrdersProvider.overrideWith(() => _Funded([
                _stop('NVDA', venue: OneBalanceVenue.investing, side: 'Long'),
              ])),
        ]);
    final heading =
        find.byKey(const ValueKey('dollars-activity-positions-heading'));
    final empty = find.byKey(const ValueKey('dollars-activity-empty'));
    expect(order(tester), ['hl-BTC']);
    expect(heading, findsOneWidget);

    // An order adding to the page's own position draws no card here.
    final notifier = ProviderScope.containerOf(
            tester.element(find.byType(DollarsActivityTab)))
        .read(standingOrdersProvider.notifier);
    notifier.debugReplace([_investing(coin: 'NVDA', positionCoin: 'xyz:NVDA')]);
    await tester.pump();
    expect(order(tester), ['hl-BTC']);
    expect(find.textContaining('Placing'), findsNothing);
    // Nor one that could not be placed (the page's own ticket says so).
    notifier.debugReplace([
      _investing(
          coin: 'NVDA',
          positionCoin: 'xyz:NVDA',
          state: StandingOrderState.failed)
    ]);
    await tester.pump();
    expect(order(tester), ['hl-BTC']);
    expect(find.textContaining('Order not placed'), findsNothing);

    // The page's own position the only one open: nothing at all.
    notifier.debugReplace(const []);
    trading.land([_perp('xyz:NVDA', 500)]);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(squares, findsNothing);
    expect(heading, findsNothing);
    expect(empty, findsNothing);

    // Nothing open anywhere: it says so, as before.
    trading.land(const []);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(heading, findsNothing);
    expect(empty, findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'nothing else open: the in-progress card alone, the full-width lone '
      'card (founder, 1 December 2026), under the heading; never the '
      'empty Sal',
      (tester) async {
    await pumpInvestments(tester, child: _onOverview);
    expect(find.byKey(const ValueKey('dollars-activity-empty')), findsOneWidget);
    _container(tester)
        .read(standingOrdersProvider.notifier)
        .debugReplace([_prediction()]);
    await tester.pump();
    expect(find.byKey(const ValueKey('dollars-activity-empty')), findsNothing);
    expect(find.byKey(const ValueKey('dollars-activity-positions-heading')),
        findsOneWidget);
    expect(inSquares(find.byKey(const ValueKey('portfolio-lone'))),
        findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets('in progress counts toward the four, in-progress first',
      (tester) async {
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      hyperliquidTradingProvider.overrideWith(() => PortfolioTestTrading(
          HyperliquidTradingState(isInitialized: true, positions: [
            _perp('BTC', 500),
            _perp('SOL', 400),
            _perp('HYPE', 300),
            _perp('DOGE', 200),
          ]))),
    ]);
    expect(order(tester), ['hl-BTC', 'hl-SOL', 'hl-HYPE', 'hl-DOGE']);
    _container(tester).read(standingOrdersProvider.notifier).debugReplace([
      _prediction(id: 'a'),
      _investing(),
    ]);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'poly-tok-a', 'hl-BTC', 'hl-SOL']);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Predictions, one card: Placing, then placed from the fill\'s own '
      'figures, then the listed position in the same slot saying placed, '
      'then its own line; sold, nothing comes back', (tester) async {
    var clock = DateTime.now();
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      dollarsOverviewClockProvider.overrideWithValue(() => clock),
      polymarketTradingProvider.overrideWith(_Pm.new),
      polymarketActivePositionsProvider
          .overrideWith((ref) => ref.watch(_positions)),
      livePriceProvider.overrideWith(_Prices.new),
    ]);
    final container = _container(tester);
    await container.read(polymarketTradingProvider.future);
    final notifier = container.read(standingOrdersProvider.notifier);
    const key = 'poly-tok-so_p';

    notifier.debugReplace([_prediction(at: clock)]);
    await tester.pump();
    expect(order(tester), [key]);
    expect(text(key, 'Placing'), findsOneWidget);
    final slot = slotRect(tester, key);

    // Filled, the position not read yet: the same card says placed at
    // once, with what the fill cost; never a placing card after the fill.
    notifier.debugReplace([
      _prediction(state: StandingOrderState.filled, at: clock)
          .copyWith(filledSize: 19.6, filledUsd: 9.8)
    ]);
    await tester.pump();
    expect(order(tester), [key]);
    expect(find.textContaining('placed'), findsNothing);
    expect(find.textContaining('Placing'), findsNothing);
    expect(figure(key, r'$9.80'), findsOneWidget);
    expectSameSlot(
        slotRect(tester, key), slot);

    // The position lists: the slot is the position's own row, under the
    // same key, in the same place, still saying placed. One card.
    container.read(_positions.notifier).state = [_poly('tok-so_p')];
    await tester.pump();
    await tester.pump();
    expect(order(tester), [key]);
    expect(inSquares(find.byType(PolyPositionRow)), findsOneWidget);
    expect(inSquares(find.byType(PlacingBetRow)), findsNothing);
    expect(find.textContaining('placed'), findsNothing);
    expectSameSlot(
        slotRect(tester, key), slot);

    // The card hold ends: the position's own line, nothing else changes.
    clock = clock.add(kDollarsFilledCardHold);
    await tester.pump(kDollarsFilledCardHold);
    await tester.pump();
    expect(order(tester), [key]);
    expect(find.textContaining('placed'), findsNothing);
    expect(inSquares(find.byType(PolyPositionRow)), findsOneWidget);

    // Sold (the sell sheet marks it selling, then sold): the position
    // goes, and nothing comes back, here or after the order is read again.
    container
        .read(polymarketTradingProvider.notifier)
        .markPositionSelling('tok-so_p');
    container.read(_positions.notifier).state = const [];
    await tester.pump();
    await tester.pump();
    expect(order(tester), isEmpty);
    notifier.debugReplace([
      _prediction(state: StandingOrderState.filled)
          .copyWith(updatedAt: clock)
    ]);
    await tester.pump();
    expect(order(tester), isEmpty);
    expect(find.textContaining('placed'), findsNothing);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Investing, one card: the venue lists the position before the order\'s '
      'answer: the listed row itself says Placing (a tap opens its ticket), '
      'then Order placed, then its own line; never a second card',
      (tester) async {
    var clock = DateTime.now();
    late _Trading trading;
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      dollarsOverviewClockProvider.overrideWithValue(() => clock),
      hyperliquidTradingProvider.overrideWith(() => trading = _Trading(
          HyperliquidTradingState(
              isInitialized: true, positions: [_perp('BTC', 500)]))),
    ]);
    final notifier = _container(tester).read(standingOrdersProvider.notifier);
    notifier.debugReplace([_investing()]);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(text('hl-ETH', 'Long · Placing'), findsOneWidget);
    expect(figure('hl-ETH', r'$20.00'), findsOneWidget);
    final slot = slotRect(tester, 'hl-ETH');

    // The venue lists ETH while the order still reads posting: the listed
    // row takes the slot and says Placing. Not two ETH cards.
    notifier.debugReplace([_investing(state: StandingOrderState.posting)]);
    trading.land([_perp('BTC', 500), _perp('ETH', 20)]);
    await tester.pump();
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(inSquares(find.byType(HlPositionRow)), findsNWidgets(2));
    expect(text('hl-ETH', 'Long · Placing'), findsOneWidget);
    expectSameSlot(
        slotRect(tester, 'hl-ETH'), slot);
    // Placing, its tap is the order's: its own ticket again, locked (no
    // journey sheet, no Cancel).
    addTearDown(StandingOrderSlips.debugReset);
    final opened = <Set<String>>[];
    StandingOrderSlips.remember(
        venue: StandingOrderVenue.investing,
        marketKey: 'ETH',
        orderId: 'so_i',
        open: (_, follow) async => opened.add(follow));
    await tester.tap(inSquares(find.byKey(const ValueKey('hl-ETH'))));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(opened, [<String>{}]);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Cancel'), findsNothing);

    // It fills: the same row says placed at once.
    notifier.debugReplace([
      _investing(state: StandingOrderState.filled)
          .copyWith(updatedAt: clock, filledSize: 0.0133, filledUsd: 40)
    ]);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(text('hl-ETH', 'Long · 2x · 1 ETH'), findsOneWidget);
    expect(find.textContaining('Placing'), findsNothing);

    // The card hold ends: the position's own line.
    clock = clock.add(kDollarsFilledCardHold);
    await tester.pump(kDollarsFilledCardHold);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(find.textContaining('Order placed'), findsNothing);
    expect(text('hl-ETH', 'Long · 2x · 1 ETH'), findsOneWidget);

    // Closed: the position goes and nothing comes back.
    trading.land([_perp('BTC', 500)]);
    await tester.pump();
    await tester.pump();
    expect(order(tester), ['hl-BTC']);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  testWidgets(
      'Investing, the fill before the listing: the order\'s card says Order '
      'placed with the fill\'s margin, then the position takes that same '
      'slot', (tester) async {
    late _Trading trading;
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      hyperliquidTradingProvider.overrideWith(() => trading = _Trading(
          HyperliquidTradingState(
              isInitialized: true, positions: [_perp('BTC', 500)]))),
    ]);
    final notifier = _container(tester).read(standingOrdersProvider.notifier);
    notifier.debugReplace([_investing()]);
    await tester.pump();
    final slot = slotRect(tester, 'hl-ETH');
    notifier.debugReplace([
      _investing(state: StandingOrderState.filled)
          .copyWith(filledSize: 0.0133, filledUsd: 40)
    ]);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(text('hl-ETH', 'Long · 2x · 0.0133 ETH'), findsOneWidget);
    expect(find.textContaining('placed'), findsNothing);
    // The margin at the fill: $40 notional at 2x.
    expect(figure('hl-ETH', r'$20.00'), findsOneWidget);

    trading.land([_perp('BTC', 500), _perp('ETH', 20)]);
    await tester.pump();
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(inSquares(find.byType(HlPositionRow)), findsNWidgets(2));
    expect(find.textContaining('placed'), findsNothing);
    expectSameSlot(
        slotRect(tester, 'hl-ETH'), slot);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  // Founder, 11 November 2026, on 2.2.0 (109): "it updates instantly in
  // the Portfolio but not on the Overview. Basically Overview should be
  // the same as Portfolio."
  testWidgets(
      'Investing, the account already shows the order placed (its position '
      'listed, its own fill after the accept) while its record still says '
      'posting: the plain Portfolio card at once, and the order settles as '
      'placed (Sal\'s "Order placed")', (tester) async {
    final posting = _investing(state: StandingOrderState.posting);
    final accepted = posting.createdAt;
    HlFill fill(String side, DateTime at) => HlFill(
          coin: 'ETH',
          px: 3000,
          sz: 0.0133,
          side: side,
          time: at.millisecondsSinceEpoch,
          closedPnl: 0,
          fee: 0.01,
          feeToken: 'USDC',
          oid: 9,
          hash: '0x9',
          dir: side == 'B' ? 'Open Long' : 'Open Short',
          cloid: null,
        );
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      standingOrderStoreProvider.overrideWithValue(_MemoryStore()),
      hyperliquidTradingProvider.overrideWith(() => _Trading(
          HyperliquidTradingState(
              isInitialized: true,
              positions: [_perp('BTC', 500), _perp('ETH', 20)],
              recentFills: [
                // An earlier order's, and the other side: never its own.
                fill('B', accepted.subtract(const Duration(minutes: 3))),
                fill('A', accepted.add(const Duration(seconds: 2))),
                fill('B', accepted.add(const Duration(seconds: 2))),
              ]))),
    ]);
    final notifier = _container(tester).read(standingOrdersProvider.notifier);
    final outcomes = <StandingOrder>[];
    final sub = notifier.outcomes.listen(outcomes.add);
    addTearDown(sub.cancel);
    notifier.debugReplace([posting]);
    await tester.pump();
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(find.textContaining('Placing'), findsNothing);
    expect(inSquares(find.byType(HlPositionRow)), findsNWidgets(2));
    await tester.pump();
    await tester.pump();
    final settled = notifier.byId('so_i')!;
    expect(settled.state, StandingOrderState.filled);
    expect(settled.filledSize, 0.0133);
    expect([for (final o in outcomes) o.state], [StandingOrderState.filled]);
    expect(find.textContaining('Placing'), findsNothing);
    expect(order(tester), ['hl-ETH', 'hl-BTC']);
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });

  for (final positionCoin in const ['xyz:NVDA', null]) {
    testWidgets(
        'Investing, a builder dex (HIP-3) stock perp (position coin '
        '$positionCoin): ONE card, the order\'s, then the listed position '
        'in the same slot saying placed; never both (2.2.0 (101))',
        (tester) async {
      late _Trading trading;
      await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
        hyperliquidTradingProvider.overrideWith(() => trading = _Trading(
            HyperliquidTradingState(
                isInitialized: true, positions: [_perp('BTC', 500)]))),
      ]);
      final notifier =
          _container(tester).read(standingOrdersProvider.notifier);
      final nvda = _investing(
          coin: 'NVDA', positionCoin: positionCoin, isBuy: false);
      notifier.debugReplace([
        nvda.copyWith(
            state: StandingOrderState.filled,
            updatedAt: DateTime.now(),
            filledSize: 0.06,
            filledUsd: 40)
      ]);
      await tester.pump();
      final slotKey = positionCoin == null ? 'hl-NVDA' : 'hl-xyz:NVDA';
      expect(order(tester), [slotKey, 'hl-BTC']);
      expect(text(slotKey, 'Short · 2x · 0.06 NVDA'), findsOneWidget);

      // The venue lists it under its dex-qualified coin.
      trading.land(
          [_perp('BTC', 500), _perp('xyz:NVDA', 20, szi: -0.06)]);
      await tester.pump();
      await tester.pump();
      expect(order(tester), ['hl-xyz:NVDA', 'hl-BTC']);
      expect(inSquares(find.byType(HlPositionRow)), findsNWidgets(2));
      expect(find.textContaining('placed'), findsNothing);
      expect(text('hl-xyz:NVDA', 'Short · 2x · 0.06 NVDA'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  }

  testWidgets(
      'a filled card whose position never lists leaves when its hold ends, '
      'with nothing else rebuilding the tab', (tester) async {
    var clock = DateTime.now();
    await pumpInvestments(tester, child: _onOverview, size: const Size(390, 1400), overrides: [
      dollarsOverviewClockProvider.overrideWithValue(() => clock),
      hyperliquidTradingProvider.overrideWith(() => PortfolioTestTrading(
          HyperliquidTradingState(
              isInitialized: true, positions: [_perp('BTC', 500)]))),
    ]);
    _container(tester).read(standingOrdersProvider.notifier).debugReplace(
        [_prediction(state: StandingOrderState.filled, at: clock)]);
    await tester.pump();
    expect(order(tester), ['poly-tok-so_p', 'hl-BTC']);

    clock = clock.add(kDollarsFilledCardHold - const Duration(seconds: 1));
    await tester.pump(kDollarsFilledCardHold - const Duration(seconds: 1));
    expect(order(tester), ['poly-tok-so_p', 'hl-BTC'],
        reason: 'still inside the hold');

    clock = clock.add(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(order(tester), ['hl-BTC'], reason: 'the hold ended on time');
    expect(tester.takeException(), isNull);
    await unmountInvestments(tester);
  });
  // Founder, 1 December 2026: "after placing prediction or hyperliquid bet,
  // when it is still thinking it shows up and disappears constantly". The
  // venues' reads lag right after an order: one lists the new position,
  // the next leaves it out, the next lists it again.
  group('steady while the reads catch up', () {
    testWidgets(
        'a prediction just bought: from the first read that lists it, ONE '
        'card, every read after, whatever the read says; the heading and the '
        'empty state never toggle', (tester) async {
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            polymarketTradingProvider.overrideWith(_Pm.new),
            livePriceProvider.overrideWith(_Prices.new),
          ]);
      final container = _container(tester);
      await container.read(polymarketTradingProvider.future);
      final pm = container.read(polymarketTradingProvider.notifier);
      const key = 'poly-rain-yes';
      final heading =
          find.byKey(const ValueKey('dollars-activity-positions-heading'));
      final empty = find.byKey(const ValueKey('dollars-activity-empty'));

      pm.notePendingFill(
          key: 'order-1', tokenId: 'rain-yes', shares: 19.23, costUsd: 10);
      final seen = <List<String>>[];
      final headings = <int>[];
      final empties = <int>[];
      for (final read in [
        [_apiRow('rain-yes', 19.23)],
        <Position>[],
        [_apiRow('rain-yes', 19.23)],
        <Position>[],
        <Position>[],
        [_apiRow('rain-yes', 19.23)],
      ]) {
        pm.debugApplyPositionsRead(read);
        await tester.pump();
        await tester.pump();
        seen.add(order(tester));
        headings.add(heading.evaluate().length);
        empties.add(empty.evaluate().length);
      }
      expect(seen, List.filled(6, [key]));
      expect(headings, List.filled(6, 1));
      expect(empties, List.filled(6, 0));
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });

    testWidgets(
        'an Investing order just filled: the account lists it, a read leaves '
        'it out, lists it again: ONE card in its slot the whole time; sold, '
        'it goes once and stays gone', (tester) async {
      var clock = DateTime.now();
      late _Trading trading;
      await pumpInvestments(tester,
          child: _onOverview,
          size: const Size(390, 1400),
          overrides: [
            dollarsOverviewClockProvider.overrideWithValue(() => clock),
            hyperliquidTradingProvider.overrideWith(() => trading = _Trading(
                HyperliquidTradingState(
                    isInitialized: true, positions: [_perp('BTC', 500)]))),
          ]);
      final notifier = _container(tester).read(standingOrdersProvider.notifier);
      notifier.debugReplace([_investing(state: StandingOrderState.posting)]);
      await tester.pump();
      final slot = slotRect(tester, 'hl-ETH');
      notifier.debugReplace([
        _investing(state: StandingOrderState.filled)
            .copyWith(updatedAt: clock, filledSize: 0.0133, filledUsd: 40)
      ]);
      await tester.pump();

      final seen = <List<String>>[];
      for (final listed in [true, false, true, false, true]) {
        clock = clock.add(const Duration(seconds: 5));
        trading.land([_perp('BTC', 500), if (listed) _perp('ETH', 20)]);
        await tester.pump();
        await tester.pump();
        seen.add(order(tester));
        expectSameSlot(slotRect(tester, 'hl-ETH'), slot);
      }
      expect(seen, List.filled(5, ['hl-ETH', 'hl-BTC']));
      expect(find.textContaining('Placing'), findsNothing);

      // Closed by a fill after the accept: it goes, and a lagging read
      // that still lists it is the position, never the order's card.
      trading.state = AsyncData(HyperliquidTradingState(
          isInitialized: true,
          positions: [_perp('BTC', 500)],
          recentFills: [
            HlFill(
                coin: 'ETH',
                px: 3000,
                sz: 0.0133,
                side: 'A',
                time: clock.millisecondsSinceEpoch,
                closedPnl: 0,
                fee: 0,
                feeToken: 'USDC',
                oid: 2,
                hash: '0x2',
                dir: 'Close Long',
                cloid: null),
          ]));
      await tester.pump();
      await tester.pump();
      expect(order(tester), ['hl-BTC']);
      expect(tester.takeException(), isNull);
      await unmountInvestments(tester);
    });
  });
}
