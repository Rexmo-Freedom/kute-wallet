// Cash an accepted order holds at its own venue (order_cash_holds.dart):
// while the order is on its way, the cash it will spend there and the
// money arriving for it are nobody else's. The founder's sequence of 8
// December 2026, to the figures of the report: an Investing order of
// $10.53 accepted with $8.33 ready and $2.63 arriving from Predictions,
// then a Predictions ticket opened while it was on its way. Its reach,
// Max, Available and funding plan must leave the Investing cash out; and
// the hold is gone on every end of the order.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/hyperliquid_market.dart' show HlMarketKind;
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceProvider;
import 'package:kute/screens/shared/slip_shortfall.dart'
    show slipDollarsReachUsd, slipMaxWithReachUsd;
import 'package:kute/services/one_balance/committed_funds.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/investments_spendable.dart';
import 'package:kute/services/one_balance/money_steps.dart' show MoneyPlace;
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/one_balance/order_cash_holds.dart';
import 'package:kute/services/one_balance/route_minimums.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';

const _investing = OneBalanceVenue.investing;
const _predictions = OneBalanceVenue.predictions;

class _Settings extends SettingsModel {
  _Settings()
      : super(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: '',
            reviewDone: true,
            wallets: [WalletConfig(id: 'a', name: 'A')]));
}

/// A venue's cash as the venue itself reports it. Nothing is ever sent.
class _Cash implements VenueCashSource {
  _Cash(this.venue, this.usd);

  @override
  final OneBalanceVenue venue;
  double usd;
  final pulls = <double>[];

  @override
  Duration get estimatedArrival => kVenuePullEta[venue]!;
  @override
  Future<double> availableUsd() async => usd;
  @override
  Future<VenueMoveResult> pull(double usd, {required String purpose}) async {
    pulls.add(usd);
    throw StateError('nothing may move in these tests');
  }
}

/// The founder's Investing order: $10.53 of margin, $8.33 of it already
/// at Investing, $2.63 sent for the rest.
PendingHlOrderIntent _order(
        {PendingHlOrderStatus status = PendingHlOrderStatus.awaitingBalance,
        String? runId,
        String? standingOrderId}) =>
    PendingHlOrderIntent(
      coin: 'BTC',
      kind: HlMarketKind.perp,
      isLong: true,
      marginUsd: 10.53,
      leverage: 1,
      slippagePct: 1,
      expectedPx: 100000,
      marketLabel: 'BTC',
      status: status,
      fundUsd: 2.63,
      requiredUsd: 10.53,
      readyAtQueueUsd: 8.33,
      arrivingUsd: 2.41,
      fundedRunId: runId,
      standingOrderId: standingOrderId,
    );

/// A bet of $8 at 50¢ queued behind its money.
PendingBetIntent _bet(
        {PendingBetStatus status = PendingBetStatus.awaitingBalance,
        String? runId}) =>
    PendingBetIntent(
      tokenId: 'yes-token',
      amount: 8,
      slippagePct: 5,
      marketQuestion: 'Will it rain?',
      outcomeName: 'Yes',
      expectedPrice: 0.5,
      status: status,
      fundUsd: 1.72,
      fundReadyUsd: 6.84,
      fundArrivingUsd: 1.72,
      fundedRunId: runId,
      queuedAt: DateTime(2026, 12, 8, 10, 19),
    );

const _orderLabel = FundedOrderLabel(
  venue: _investing,
  orderUsd: 10.53,
  side: 'Long',
  market: 'BTC',
  marketKey: 'BTC',
);

const _betLabel = FundedOrderLabel(
  venue: _predictions,
  orderUsd: 8,
  side: 'Yes',
  market: 'Will it rain?',
  marketKey: 'yes-token',
);

class _World {
  _World({required double dollars, double investing = 0, double predictions = 0})
      : investing = _Cash(_investing, investing),
        predictions = _Cash(_predictions, predictions) {
    c = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => _Settings()),
      usdBalanceProvider.overrideWithValue(dollars),
      venueCashSourcesProvider
          .overrideWithValue([this.predictions, this.investing]),
      routeMinimumsProvider
          .overrideWithValue(RouteMinimums(fetch: (_) async => null)),
    ]);
  }

  late final ProviderContainer c;
  final _Cash investing;
  final _Cash predictions;

  VenueCashPuller get puller => c.read(venueCashPullerProvider);
  PendingHyperliquidOrderNotifier get orders =>
      c.read(pendingHyperliquidOrderProvider.notifier);
  PendingPolymarketBetNotifier get bets =>
      c.read(pendingPolymarketBetProvider.notifier);
  FundedOrdersNotifier get runs => c.read(fundedOrdersProvider.notifier);

  /// The venues read again into the picture the instant figures use.
  Future<void> read() => c.read(venueCashSnapshotProvider).refresh(c.read);

  /// What a ticket on [venue] shows of the rest of Investments, at once.
  InvestmentsSpendable other(OneBalanceVenue venue) =>
      c.read(investmentsSpendableExcludingProvider(venue));

  double held(OneBalanceVenue venue) =>
      c.read(orderVenueCashHeldProvider(venue));
}

/// What an untouched $8.33 at Investing reaches for a bet: the leg's cost
/// taken off.
double _arrives(double usd) =>
    venuePullArrives(usd, kVenuePullCost[_investing]!);

void main() {
  setUp(() {
    FundedOrdersNotifier.persist = false;
  });
  tearDown(() {
    FundedOrdersNotifier.persist = true;
    CommittedFundsNotifier.resetClock();
  });

  group('the founder\'s sequence, 8 December 2026 10:19', () {
    test('before any order the Investing cash is a bet\'s to reach', () async {
      final w = _World(dollars: 0.62, investing: 8.33, predictions: 9.53);
      addTearDown(w.c.dispose);
      await w.read();
      expect(w.held(_investing), 0);
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62 + _arrives(8.33), 0.011));
      expect(w.other(_predictions).venueCashUsd, 8.33);
    });

    test(
        'an Investing order on its way holds its \$8.33: a Predictions '
        'ticket\'s reach, Max, Available and funding plan leave it out',
        () async {
      final w = _World(dollars: 0.62, investing: 8.33, predictions: 9.53);
      addTearDown(w.c.dispose);
      // The ticket was on screen before the order: its picture of the
      // venues is from then.
      await w.read();
      final reachBefore = await w.puller.reachUsd(exclude: _predictions);
      expect(reachBefore, greaterThan(8));

      // 10:19:20 Confirm. The order's chain is live, its Predictions leg
      // about to leave ($2.69 pulled for $2.63), the order held behind it.
      final runId = w.runs.start(_orderLabel, stage: FundedOrderStage.preparing);
      w.c
          .read(committedFundsProvider.notifier)
          .hold(MoneyPlace.predictions, _investing, usd: 2.69, runId: runId);
      w.orders.setIntent(_order(
          status: PendingHlOrderStatus.awaitingDeposit, runId: runId));
      expect(w.held(_investing), closeTo(10.53, 1e-9),
          reason: 'held from the accept, before the order is queued');

      // The leg left Predictions; the order waits for its money.
      w.predictions.usd = 6.84;
      w.c.read(committedFundsProvider.notifier).venueCashSent(_predictions);
      w.orders.setIntent(_order(runId: runId));
      expect(w.held(_investing), closeTo(10.53, 1e-9));

      // 10:19:39 the bet slip. With NO new venue read (the picture is the
      // one from before the order), the instant figures already leave the
      // Investing cash out.
      final other = w.other(_predictions);
      expect(other.venueCashUsd, 0);
      expect(other.maxUsd, closeTo(0.62, 1e-9));

      // The engine's own reach, read fresh: Dollars alone.
      final reach = await w.puller.reachUsd(exclude: _predictions);
      expect(reach, closeTo(0.62, 1e-9));
      expect(await w.c.read(venueCashReachExcludingProvider(_predictions).future),
          closeTo(0.62, 1e-9));

      // Max and Available (the figure Max writes): Dollars under a dollar
      // cannot move on alone, so the reach is nothing and Max is the
      // Predictions cash's own figure ($6.70 here), not $16.45.
      final dollarsReach = slipDollarsReachUsd(reachUsd: reach, dollarsUsd: 0.62);
      expect(dollarsReach, 0);
      expect(
          slipMaxWithReachUsd(
            venueMaxUsd: 6.70,
            upperUsd: 6.70 + other.maxUsd,
            reachUsd: dollarsReach,
            fundUsdFor: (stake) => stake <= 6.70 ? 0 : stake - 6.70,
          ),
          6.70);

      // 10:19:55 Confirm of an $8 bet: $1.72 to fund. The plan takes
      // nothing from Investing and does not cover: nothing to approve.
      final plan = await w.puller.plan(
          neededUsd: 1.72,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(plan.pulls, isEmpty);
      expect(plan.covers, isFalse);
      expect(w.investing.pulls, isEmpty);

      // 10:19:46 the order's money lands at Investing ($2.41): it is the
      // order's too. What is left over ($0.21) is under any route.
      w.investing.usd = 10.74;
      await w.read();
      expect(w.other(_predictions).venueCashUsd, 0);
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62, 1e-9));
      final landed = await w.puller.plan(
          neededUsd: 1.72,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(landed.pulls, isEmpty);
      expect(landed.covers, isFalse);

      // 10:19:59 the order fills: its cash is spent, the hold is over.
      w.orders.updateStatus(PendingHlOrderStatus.placing);
      expect(w.held(_investing), closeTo(10.53, 1e-9),
          reason: 'still held while it is being placed');
      w.investing.usd = 0.20;
      w.runs.setStage(runId, FundedOrderStage.done);
      w.orders.updateStatus(PendingHlOrderStatus.done);
      expect(w.c.read(pendingHyperliquidOrderProvider), isNull);
      expect(w.held(_investing), 0);
      await w.read();
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62, 1e-9),
          reason: 'what is left at Investing is under its route');
    });

    test('the order\'s own reads never count its own hold', () async {
      final w = _World(dollars: 0.62, investing: 8.33, predictions: 6.84);
      addTearDown(w.c.dispose);
      w.orders.setIntent(_order());
      // The order's own venue is the one left out of its reach; the other
      // venue's cash is still its to plan on.
      expect(await w.puller.reachUsd(exclude: _investing), greaterThan(6));
      expect(
          heldForOrdersUsd(w.c.read, MoneyPlace.investing,
              exceptOrderOn: _investing),
          0);
      expect(heldForOrdersUsd(w.c.read, MoneyPlace.investing),
          closeTo(10.53, 1e-9));
    });
  });

  group('every end of the order releases the hold', () {
    Future<_World> held() async {
      final w = _World(dollars: 0.62, investing: 10.74, predictions: 6.84);
      addTearDown(w.c.dispose);
      await w.read();
      final runId = w.runs.start(_orderLabel, stage: FundedOrderStage.preparing);
      w.orders.setIntent(_order(runId: runId));
      expect(w.other(_predictions).venueCashUsd, 0);
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62, 1e-9));
      return w;
    }

    Future<void> expectFree(_World w) async {
      expect(w.held(_investing), 0);
      // At once, on the picture already there ...
      expect(w.other(_predictions).venueCashUsd, 10.74);
      // ... and on a fresh read.
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62 + _arrives(10.74), 0.011));
    }

    String runOf(_World w) => w.c.read(fundedOrdersProvider).single.id;

    test('failed: the money that landed is the venue\'s free cash again',
        () async {
      final w = await held();
      w.runs.stop(runOf(w),
          stage: FundedOrderStage.failed,
          reason: 'placement',
          moneyAt: FundedMoneyAt.venue);
      w.orders.updateStatus(PendingHlOrderStatus.failed, errorMessage: 'no');
      await expectFree(w);
    });

    test('cancelled or dropped: the order is cleared', () async {
      final w = await held();
      w.runs.remove(runOf(w));
      w.orders.clear();
      await expectFree(w);
    });

    test('stopped while held behind its chain: the chain ends, the order '
        'that never queued holds nothing', () async {
      final w = _World(dollars: 0.62, investing: 10.74, predictions: 6.84);
      addTearDown(w.c.dispose);
      await w.read();
      final runId = w.runs.start(_orderLabel, stage: FundedOrderStage.preparing);
      w.orders.setIntent(_order(
          status: PendingHlOrderStatus.awaitingDeposit, runId: runId));
      expect(w.held(_investing), closeTo(10.53, 1e-9));
      w.runs.stop(runId,
          stage: FundedOrderStage.failed, reason: 'not_sent');
      await expectFree(w);
    });

    test('a restart holds nothing until the standing order is resumed, '
        'then it holds again', () async {
      final before = await held();
      expect(before.held(_investing), closeTo(10.53, 1e-9));
      // A new process: no queued order, no live record.
      final w = _World(dollars: 0.62, investing: 10.74, predictions: 6.84);
      addTearDown(w.c.dispose);
      await w.read();
      await expectFree(w);
      // The standing order is resumed: its order is queued again, waiting
      // for its money (standing_orders_provider.dart).
      w.orders.setIntent(_order(standingOrderId: 'so_1'));
      expect(w.held(_investing), closeTo(10.53, 1e-9));
      expect(w.other(_predictions).venueCashUsd, 0);
      expect(await w.puller.reachUsd(exclude: _predictions),
          closeTo(0.62, 1e-9));
      // And it ends like any other.
      w.orders.updateStatus(PendingHlOrderStatus.failed, errorMessage: 'no');
      await expectFree(w);
    });
  });

  group('the other direction: a bet on its way holds its Predictions cash',
      () {
    test('an Investing ticket\'s reach and plan leave it out, then it ends',
        () async {
      final w = _World(dollars: 0.62, investing: 0.20, predictions: 8.60);
      addTearDown(w.c.dispose);
      await w.read();
      expect(w.other(_investing).venueCashUsd, 8.60);

      w.bets.setIntent(_bet());
      // The stake, the venue's fee ceiling at the worst price, the cent.
      final cash = pendingBetCashUsd(_bet());
      expect(cash, greaterThan(8.0));
      expect(cash, lessThan(8.60));
      expect(w.held(_predictions), cash);
      expect(w.other(_investing).venueCashUsd, 0);
      expect(await w.puller.reachUsd(exclude: _investing), closeTo(0.62, 1e-9));
      final plan = await w.puller.plan(
          neededUsd: 5,
          exclude: _investing,
          destination: VenueCashDestination.investing);
      expect(plan.pulls, isEmpty);
      expect(plan.covers, isFalse);

      // Being placed, and sent with its answer not in yet: still held.
      w.bets.updateStatus(PendingBetStatus.placing);
      expect(w.held(_predictions), cash);
      w.bets.updateStatus(PendingBetStatus.awaitingConfirmation);
      expect(w.held(_predictions), cash);

      // Failed: nothing was spent, the cash is free again.
      w.bets.updateStatus(PendingBetStatus.failed, errorMessage: 'no');
      expect(w.held(_predictions), 0);
      expect(w.other(_investing).venueCashUsd, 8.60);
      expect(await w.puller.reachUsd(exclude: _investing), greaterThan(8));
    });

    test('held behind a live chain it holds; a slip only being filled in '
        'holds nothing', () async {
      final w = _World(dollars: 0.62, investing: 0.20, predictions: 8.60);
      addTearDown(w.c.dispose);
      // A slip being filled in: nothing accepted.
      w.bets.setIntent(_bet(status: PendingBetStatus.awaitingDeposit));
      expect(w.held(_predictions), 0);
      // Accepted, its chain live.
      final runId = w.runs.start(_betLabel, stage: FundedOrderStage.preparing);
      w.bets.setIntent(
          _bet(status: PendingBetStatus.awaitingDeposit, runId: runId));
      expect(w.held(_predictions), pendingBetCashUsd(_bet()));
      // The chain stops, the bet is dropped.
      w.runs.stop(runId, stage: FundedOrderStage.failed, reason: 'not_sent');
      w.bets.clear();
      expect(w.held(_predictions), 0);
    });

    test('placed: cleared, the venue\'s read shows what is left', () async {
      final w = _World(dollars: 0.62, investing: 0.20, predictions: 8.60);
      addTearDown(w.c.dispose);
      w.bets.setIntent(_bet());
      expect(w.held(_predictions), greaterThan(8));
      w.predictions.usd = 0.42;
      w.bets.updateStatus(PendingBetStatus.done);
      expect(w.held(_predictions), 0);
      await w.read();
      expect(w.other(_investing).venueCashUsd, 0,
          reason: '\$0.42 is under the route minimum');
    });
  });

  group('the pure rule', () {
    test('margin being added by a live chain holds its amount, a transfer '
        'holds nothing', () {
      FundedOrderRecord run(FundedOrderKind kind) => FundedOrderRecord(
            id: 'r',
            label: FundedOrderLabel(
                venue: _investing,
                orderUsd: 4,
                side: 'Long',
                market: 'BTC',
                marketKey: 'BTC',
                kind: kind),
            stage: FundedOrderStage.preparing,
            createdAt: DateTime(2026, 12, 8),
            updatedAt: DateTime(2026, 12, 8),
          );
      double held(FundedOrderKind kind) => orderVenueCashHoldUsd(_investing,
          investingOrder: null, predictionsBet: null, runs: [run(kind)]);
      expect(held(FundedOrderKind.margin), 4);
      expect(held(FundedOrderKind.order), 4);
      expect(held(FundedOrderKind.transfer), 0);
      expect(
          orderVenueCashHoldUsd(_predictions,
              investingOrder: null,
              predictionsBet: null,
              runs: [run(FundedOrderKind.order)]),
          0,
          reason: 'the other venue\'s chain holds nothing here');
    });

    test('a finished or failed order holds nothing', () {
      for (final status in [
        PendingHlOrderStatus.done,
        PendingHlOrderStatus.failed,
        PendingHlOrderStatus.unconfirmed,
      ]) {
        expect(
            orderVenueCashHoldUsd(_investing,
                investingOrder: _order(status: status),
                predictionsBet: null,
                runs: const []),
            0,
            reason: status.name);
      }
      for (final status in [
        PendingBetStatus.done,
        PendingBetStatus.failed,
      ]) {
        expect(
            orderVenueCashHoldUsd(_predictions,
                investingOrder: null,
                predictionsBet: _bet(status: status),
                runs: const []),
            0,
            reason: status.name);
      }
    });
  });
}
