// A prediction funded by a pull from the other venue (Investing cash sent
// straight into Predictions, nothing from Dollars) is a standing order from
// its accept, exactly as one funded from Dollars or Bitcoin: the Overview's
// "Placing" card is drawn from that record (dollars_activity_tab.dart).
//
// Founder, 8 December 2026, on the web app: a $10 prediction with $5.28 in
// Predictions pulled $5.33 from Investing; for the 42 seconds it funded,
// Sal said "Placing your prediction" and the Overview said "No open
// positions". The funding path was not the hole: the order's price was.
// The approval's worst price is the prepared quote's cap, a clean price on
// the market's increment (57¢), and the standing order rounded it to that
// increment again as 57 × 0.01, which is 0.5700000000000001 in floating
// point: a hair above the approval, so no order was kept and no card drawn,
// while the bet went on and was placed.

import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/constants/polymarket_constants.dart';
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/pending_bet_autofire.dart'
    show kPendingBetAutofireId, polymarketFundedWorstPrice;
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/usd/components/dollars_activity_tab.dart'
    show dollarsOverviewSlots;
import 'package:kute/services/funding/settlement_runner.dart'
    show SettlementStepUpHook;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/multi_source_move.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/prediction_funding_ledger.dart';
import 'package:kute/services/one_balance/predictions_venue_cash_order.dart';
import 'package:kute/services/one_balance/venue_cash_funded_order.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/polymarket/market_buy_quote.dart';
import 'package:kute/services/polymarket_order_v2.dart';
import 'package:kute/services/standing_orders/polymarket_signed_order.dart';
import 'package:kute/services/standing_orders/standing_order_store.dart';
import 'package:kute/services/standing_orders/standing_orders_provider.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show OrderType;

import 'fake_secret_store.dart';

final _now = DateTime.utc(2026, 12, 8, 9, 5, 47);

Settings _settings() => Settings(
      currency: 'USD',
      language: 'en',
      btcFormat: 'sats',
      backup: false,
      biometricsEnabled: false,
      bitcoinElectrumNode: 'x',
      nodeType: 'x',
      reviewDone: true,
      activeWalletId: 'w1',
      wallets: [WalletConfig(id: 'w1', name: 'Hot')],
    );

/// The Investing cash, straight into Predictions under the approval's leg
/// caps (the real rail's own check).
class _Investing implements VenueCashSource, DirectVenueCashSource {
  double cash = 20;
  final direct = <double>[];

  @override
  OneBalanceVenue get venue => OneBalanceVenue.investing;

  @override
  Duration get estimatedArrival => const Duration(minutes: 1);

  @override
  Future<double> availableUsd() async => cash;

  @override
  Future<VenueMoveResult> pull(double usd, {required String purpose}) =>
      throw StateError('nothing goes home to Dollars for this bet');

  @override
  bool canPullTo(VenueCashDestination destination) =>
      destination == VenueCashDestination.predictions;

  @override
  Future<VenueMoveResult> pullTo(VenueCashDestination destination, double usd,
      {required String purpose, required MoveAuthorization auth}) async {
    final grant = (auth as ApprovedLegAuthorization).grant;
    if (!DirectLegGrants.take(grant,
        venue: venue.name,
        destination: destination.code,
        amount: IntentUnits.usd(usd))) {
      throw const DirectRouteRefused('settlement_declined');
    }
    direct.add(usd);
    cash -= usd;
    return VenueMoveResult(
        quoteId: 'q_direct',
        orderId: 'ord_direct',
        sentUsd: usd,
        arrivingUsdEstimate: usd - 0.05);
  }
}

/// Dollars give nothing to this bet.
class _NoDollars implements VenueFunder {
  @override
  Future<VenueMoveResult> fund(
          {required double usd,
          required MoveAuthorization auth,
          String purpose = 'order_funding'}) =>
      throw StateError('no Dollars move for this bet');

  @override
  Future<VenueMoveQuote> estimate(double usd) async => VenueMoveQuote(
      arrivingUsd: usd, feeUsd: 0, fixedCostUsd: 0, minUsd: 1, maxUsd: 1000);

  @override
  Future<double> idleUsd() async => 0;

  @override
  Future<double> minimumUsd() async => 1;
}

Future<StandingSignedOrder?> _sign({
  required String tokenId,
  required double size,
  required double price,
  required double spendUsd,
  required bool negRisk,
  required OrderType orderType,
  required AuthGrant grant,
}) async {
  // The child grant is consumed against the exact order, as the trading
  // notifier does.
  PmGrants.consumeOrder(grant,
      walletId: 'w1',
      tokenId: tokenId,
      isBuy: true,
      size: size,
      price: price,
      orderType: orderType.name,
      spendUsd: orderType == OrderType.fak ? spendUsd : null);
  final order = OrderStructV2(
    salt: BigInt.one,
    maker: '0x${'ab' * 20}',
    signer: '0x${'ab' * 20}',
    tokenId: tokenId,
    makerAmount: BigInt.from((spendUsd * 1e6).round()),
    takerAmount: BigInt.from((size * 1e6).round()),
    side: 0,
    signatureType: 3,
    timestamp: BigInt.one,
    metadata: PolymarketConstants.bytes32Zero,
    builder: PolymarketConstants.bytes32Zero,
  );
  return StandingSignedOrder(
    signed: SignedOrderV2(order: order, signature: '0x${'cd' * 65}'),
    exchange: PolymarketConstants.exchangeAddress,
    orderType: orderType,
    negRisk: negRisk,
    orderHash: polymarketOrderHash(order, PolymarketConstants.exchangeAddress),
  );
}

void main() {
  late Directory dir;
  late StandingOrderStore store;
  late List<(String, Map<String, Object?>?)> events;

  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('standing_venue_cash_test');
    Hive.init(dir.path);
  });

  tearDownAll(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  setUp(() async {
    store = StandingOrderStore(
        secrets: FakeSecretStore(), boxName: 'standing_venue_cash');
    await (await Hive.openBox<String>('standing_venue_cash')).clear();
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
    StandingOrdersNotifier.clock = () => _now;
    AuthGrants.clock = () => _now;
    VenueCashFundedOrderRunner.clock = () => _now;
    FundedOrdersNotifier.persist = false;
    MultiSourceMoveStore.reset();
    DirectRouteRefusals.reset();
    OrderFundingJourney.reset();
    PredictionFundingLedger.reset();
    AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
  });

  tearDown(() {
    TrackingService.debugTrackObserver = null;
    StandingOrdersNotifier.clock = DateTime.now;
    AuthGrants.clock = DateTime.now;
    VenueCashFundedOrderRunner.clock = DateTime.now;
    FundedOrdersNotifier.persist = true;
    AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
  });

  test(
      'a \$10 prediction, \$5.28 in Predictions, the rest pulled straight '
      'from Investing: a standing order from the accept, the Overview\'s '
      'Placing card', () async {
    final investing = _Investing();
    // Dollars under the onward minimum are left alone: the venue covers it.
    const dollars = 0.62;
    final puller = VenueCashPuller(
      sources: [investing],
      readDollars: () => dollars,
      minimumUsd: (_) async => 1,
      sleep: (_) async {},
    );
    final placement = Completer<bool>();
    final c = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => SettingsModel(_settings())),
      standingOrderStoreProvider.overrideWithValue(store),
      standingPredictionSignerProvider.overrideWithValue(_sign),
      standingOrderWatchersProvider.overrideWithValue(
          StandingOrderWatchers(wakePredictions: () {}, wakeInvesting: () {})),
      bitcoinLegEnvProvider.overrideWithValue(BitcoinLegEnv(
        ownSpark: () async => 'spark1own',
        send: ({
          required String sparkAddress,
          required BitcoinLegPlan plan,
          required SettlementStepUpHook stepUp,
          required void Function() onSending,
        }) =>
            throw StateError('no bitcoin in this bet'),
        watcher: ({required DateTime since}) =>
            throw StateError('the balance is never the landing signal'),
        dollarsNow: () => dollars,
        freshDollars: () async => null,
        legStatus: (_) async => 'processing',
        legPollEvery: const Duration(milliseconds: 5),
      )),
      venueCashPullerProvider.overrideWithValue(puller),
      orderFundingControllerProvider.overrideWithValue(OrderFundingController(
          funderFor: (_) => _NoDollars(), dollarsUsd: () => dollars)),
    ]);
    addTearDown(() {
      if (!placement.isCompleted) placement.complete(false);
      c.dispose();
    });
    // The app's shell keeps the notifier alive from the start
    // (standing_orders_shell.dart).
    c.read(standingOrdersProvider);

    // The slip's plan before the approval: $5.33 into Predictions, all of
    // it from Investing.
    final plan = await puller.plan(
      neededUsd: 5.33,
      exclude: OneBalanceVenue.predictions,
      destination: VenueCashDestination.predictions,
    );
    expect(plan.dollarsUsd, 0);
    expect(plan.covers, isTrue);
    final directLegs =
        puller.directLegLimit(plan, VenueCashDestination.predictions);

    // The slip's prepared bet, as Confirm stored it, with the legs the
    // approval binds. The ticket showed 54¢, the book asks 55¢: the
    // quote's cap at 5% is 57¢, above the 56.7¢ the ticket price allows,
    // so 57¢ is the worst price approved.
    final quote = PolymarketMarketBuyQuote.fromBook(
        parsePolymarketOrderBook({
          'market': 'm',
          'asset_id': '111',
          'tick_size': '0.01',
          'neg_risk': false,
          'min_order_size': '1',
          'asks': [
            {'price': '0.55', 'size': '100'}
          ],
          'bids': [
            {'price': '0.53', 'size': '100'}
          ],
        }),
        tokenId: '111',
        amount: 10,
        slippagePct: 5);
    expect(quote.maxPrice, 0.57);
    final prepared = PendingBetIntent(
      tokenId: '111',
      amount: 10,
      slippagePct: 5,
      marketQuestion: 'Will it rain?',
      outcomeName: 'Yes',
      expectedPrice: 0.54,
      entrySource: 'market',
      directLegs: directLegs,
      marketQuote: quote,
    );
    expect(polymarketFundedWorstPrice(prepared), 0.57);
    final notifier = c.read(pendingPolymarketBetProvider.notifier);
    notifier.setIntent(prepared);
    // The ONE approval: the bet, its funding cap and the legs straight in,
    // issued as the bet's autofire grant (a small action inside the
    // session allowance issues it the same way, require_fresh_auth.dart).
    final grant = AuthGrantRegistry.instance.issueAutofire(
      kPendingBetAutofireId,
      PmGrants.fundedBetReview(
        PmGrants.betReview(
            walletId: 'w1',
            tokenId: prepared.tokenId,
            maxCostUsd: prepared.amount + 0.02,
            worstPrice: polymarketFundedWorstPrice(prepared),
            orderType: OrderType.fak.name),
        fundUsd: 5.33,
        venue: IntentVenue.polymarket,
        directLegs: directLegs,
      ),
      method: AuthGrantMethod.allowance,
    );

    // What the slip does with the approval (_runVenueCashFunded).
    final pending = c.read(pendingPolymarketBetProvider)!;
    notifier.setIntent(pending.copyWith(fundUsd: 5.33));
    final run = c.read(venueCashFundedOrderRunnerProvider).start(
          predictionsVenueCashRequest(
            c,
            grant: grant,
            pending: pending,
            label: const FundedOrderLabel(
              venue: OneBalanceVenue.predictions,
              orderUsd: 10,
              side: 'Yes',
              market: 'Will it rain?',
              marketKey: '111',
            ),
            legPlan: plan,
            fundUsd: 5.33,
            requiredUsd: 10.31,
            readyUsd: 5.28,
            balanceUsd: 5.28,
            moveId: MultiSourceMoveStore.newId(),
            entrySource: 'market',
          ),
        );
    expect(run.id, isNotEmpty);

    // The Investing leg is on its way, the bet queued behind it.
    for (var i = 0; i < 500 && investing.direct.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
    expect(investing.direct, hasLength(1));
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final bet = c.read(pendingPolymarketBetProvider)!;
    expect(bet.status, PendingBetStatus.awaitingBalance);
    expect(bet.funded, isTrue);

    // Accepted, its money on its way: a standing order, as for a bet
    // funded from Dollars or Bitcoin.
    final orders = c.read(standingOrdersProvider);
    expect(orders, hasLength(1));
    final order = orders.single;
    expect(order.venue, StandingOrderVenue.predictions);
    expect(order.isOpen, isTrue);
    expect(order.marketKey, '111');
    expect(order.amountUsd, 10);
    // Kept at the approved worst price itself, never a hair above it.
    expect(order.approvedPrice, 0.57);
    expect(bet.standingOrderId, order.id);
    // The approval stays live for the leg it also covers.
    expect(grant.consumed, isFalse);
    expect(grant.revoked, isFalse);

    // The Overview's first slot is that order's card: nothing else is
    // open, so without it the tab is the empty state.
    final slots = dollarsOverviewSlots(const [], orders,
        listed: const {}, now: _now);
    expect(slots, hasLength(1));
    expect(slots.single.id, 'poly-111');
    expect(slots.single.order?.id, order.id);
  });
}
