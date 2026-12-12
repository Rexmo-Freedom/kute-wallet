// Every figure Max writes on the Investing ticket is one Confirm funds as
// shown (review of kute-wallet 1b59aac9): the reviewer's case, a route with
// a $1 flat cost and 0.1% fee, $20 of Investing cash and $5 in Dollars,
// nothing typed. Max used to write $24.31, sized on the fallback share
// with no flat cost, and Confirm then opened the Receive sheet. Max now
// reads the route first and the order goes through the one approval with
// no sheet: with no Bitcoin, and with $3 of Bitcoin through each row of
// the Max choice.
//
// Founder, 8 December 2026: the "Available" line is the figure Max writes;
// the "Dollars" row is all the money already in dollars (the Predictions
// cash too) and the order it fills swaps no Bitcoin; Bitcoin too small to
// swap, and Dollars too small to move on, count for nothing.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/spark_address_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart'
    show BigAmountDisplay;
import 'package:kute/screens/shared/slip_shortfall.dart';
import 'package:kute/services/funding/settlement_runner.dart'
    show SettlementStepUpHook;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart';
import 'package:kute/services/one_balance/bitcoin_to_venue_leg.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/hyperliquid_move_rail.dart';
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_hyperliquid_move_rail.dart';
import '../../helpers/fake_swap_orders.dart';
import '../../helpers/hl_flat_positions.dart';
import '../../helpers/runtime_policy_fixture.dart';
import '../../helpers/shell_bar_harness.dart';

const _ownSpark =
    'spark1pgss93sy072yrmtad5cy2srwjhq8ekzuw78yhr808jn6htqfh9w8p8h9mfwlv9';
const _hlAccount = '0x2222222222222222222222222222222222222222';

class _LivePrices extends HlLivePricesNotifier {
  @override
  HlLivePriceState build() => const HlLivePriceState(mids: {'BTC': 60000});
  @override
  void acquire() {}
  @override
  void release() {}
  @override
  void watchCoins(List<String> coins, {Map<String, String>? wire}) {}
}

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(60000)}));
  @override
  Future<void> updateRates() async {}
}

class _Allowed extends Fake implements RuntimeCapabilitiesService {
  @override
  CapabilityDecision decision(String id) =>
      const CapabilityDecision(allowed: true, reason: 'allowed');
  @override
  String? blockReason(String id) => null;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {}
  @override
  int? get maxLeverage => null;
  @override
  int offeredLeverage(int venueMax) => venueMax;
}

class _Account extends HlAccountNotifier {
  _Account(this.withdrawable);
  final double withdrawable;
  @override
  Future<HlAccountSnapshot> build() async => HlAccountSnapshot(
        accountValue: withdrawable,
        withdrawable: withdrawable,
        totalMarginUsed: 0,
        positions: const [],
        spotBalances: const [],
      );
}

const _market = HlMarket(
  coin: 'BTC',
  wireCoin: 'BTC',
  assetId: 0,
  kind: HlMarketKind.perp,
  szDecimals: 5,
  maxLeverage: 40,
  onlyIsolated: false,
  markPx: 60000,
  midPx: 60000,
  prevDayPx: 60000,
  dayNtlVlm: 0,
);

/// The reviewer's route: a $1 flat cost and 0.1% of what is sent, priced
/// at the very amount asked.
class _Rail extends FakeHyperliquidMoveRail {
  int estimates = 0;
  bool fail = false;

  /// Held: the estimate does not answer until it completes.
  Completer<void>? gate;
  @override
  Future<VenueMoveQuote> estimate(
      {required double usd, required bool deposit}) async {
    estimates++;
    await gate?.future;
    if (fail) throw StateError('no estimate');
    return VenueMoveQuote(
        arrivingUsd: usd * 0.999 - 1,
        feeUsd: usd * 0.001,
        fixedCostUsd: 1,
        minUsd: 0.8,
        maxUsd: 107600);
  }
}

class _Funder implements VenueFunder {
  final sent = <double>[];
  @override
  Future<VenueMoveResult> fund(
      {required double usd,
      required MoveAuthorization auth,
      String purpose = 'order_funding'}) async {
    sent.add(usd);
    return VenueMoveResult(
        quoteId: 'q_venue', sentUsd: usd, arrivingUsdEstimate: usd);
  }

  @override
  Future<VenueMoveQuote> estimate(double usd) async => VenueMoveQuote(
      arrivingUsd: usd, feeUsd: 0, fixedCostUsd: 0, minUsd: 1, maxUsd: 1000);

  @override
  Future<double> idleUsd() async => 0;

  @override
  Future<double> minimumUsd() async => 1;
}

class _Landed extends DollarsLandingWatcher {
  _Landed()
      : super(
          statusOf: (_) async => null,
          dollarsNow: () => 0,
          freshDollars: () async => null,
          kickSync: () {},
        );

  @override
  Future<DollarsLandingOutcome> watch({
    required String Function() id,
    required double baselineUsd,
    required double minRiseUsd,
    required double enoughUsd,
    void Function()? onSlow,
  }) async =>
      const DollarsLanded(byStatus: true, freshDollarsUsd: 100);
}

int _bitcoinSends = 0;

/// What the wallet's own reading says Dollars hold (the tests that follow
/// an order past its approval set it).
double _envDollars = 0;

/// Predictions cash the order can draw on: straight into Investing within
/// the approval's caps, home to Dollars otherwise. Every pull recorded.
class _Predictions implements VenueCashSource, DirectVenueCashSource {
  _Predictions(this.cash);
  final double cash;
  final direct = <double>[];
  final home = <double>[];

  @override
  OneBalanceVenue get venue => OneBalanceVenue.predictions;

  @override
  Duration get estimatedArrival => const Duration(minutes: 1);

  @override
  Future<double> availableUsd() async => cash;

  @override
  Future<VenueMoveResult> pull(double usd, {required String purpose}) async {
    home.add(usd);
    return VenueMoveResult(
        quoteId: 'q_home', sentUsd: usd, arrivingUsdEstimate: usd);
  }

  @override
  bool canPullTo(VenueCashDestination destination) =>
      destination == VenueCashDestination.investing;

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
    return VenueMoveResult(
        quoteId: 'q_direct', sentUsd: usd, arrivingUsdEstimate: usd);
  }
}

BitcoinLegEnv _env() => BitcoinLegEnv(
      ownSpark: () async => _ownSpark,
      send: ({
        required String sparkAddress,
        required BitcoinLegPlan plan,
        required SettlementStepUpHook stepUp,
        required void Function() onSending,
      }) async {
        _bitcoinSends++;
        onSending();
        return BitcoinLegTicket(
            quoteId: 'q_btc',
            sats: plan.sats,
            estimatedOutUsd: plan.targetUsd,
            minOutUsd: plan.targetUsd);
      },
      watcher: ({required DateTime since}) => _Landed(),
      dollarsNow: () => _envDollars,
      freshDollars: () async => _envDollars,
      planDirect: ({
        required OneBalanceVenue venue,
        required double fundUsd,
        required double addUsd,
        required double dollarsUsd,
        required BitcoinLegPlan via,
        required String ownVenue,
        required int directMaxSats,
      }) async =>
          const DirectBitcoinPlan.viaDollars(DirectBitcoinReason.costlier),
      sendDirect: ({
        required OneBalanceVenue venue,
        required String ownVenue,
        required String ownSpark,
        required int sats,
        required double targetUsd,
        required SettlementStepUpHook stepUp,
        required void Function() onSending,
      }) async =>
          throw StateError('the direct leg was not chosen'),
    );

Future<void> _pumpSlip(WidgetTester tester, _Rail rail, _Funder funder,
    {required double venueUsd,
    required double dollarsUsd,
    double bitcoinUsd = 0,
    // Predictions cash within reach (none unless the test holds some).
    _Predictions? predictions}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      hlLeverageDecisionProvider.overrideWithValue((_, __) async {}),
      hlFlatPositionsOverride,
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: false,
            wallets: [WalletConfig(id: 'w1', name: 'Spending')],
            activeWalletId: 'w1',
          ))),
      hyperliquidLivePricesProvider.overrideWith(_LivePrices.new),
      hyperliquidAccountProvider.overrideWith(() => _Account(venueUsd)),
      swapOrdersProvider.overrideWith((_) => FakeSwapOrders()),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      hyperliquidOrderbookProvider
          .overrideWith((_, __) => Stream.value(const HlOrderBookState())),
      aiEnabledProvider.overrideWith((_) async => false),
      currencyProvider.overrideWith((_) => _Currency()),
      runtimeCapabilitiesProvider.overrideWithValue(_Allowed()),
      usdBalanceProvider.overrideWith((_) => dollarsUsd),
      hyperliquidMoveRailProvider.overrideWithValue(rail),
      sparkSelfAddressProvider.overrideWith((_) async => _ownSpark),
      venueCashPullerProvider.overrideWith((_) => VenueCashPuller(
          sources: [if (predictions != null) predictions],
          readDollars: () => dollarsUsd,
          minimumUsd: (_) async => 1)),
      bitcoinLegEnvProvider.overrideWith((_) => _env()),
      orderFundingControllerProvider.overrideWithValue(OrderFundingController(
          funderFor: (_) => funder, dollarsUsd: () => dollarsUsd)),
      spendingBitcoinLandingUsdProvider.overrideWith((_) => bitcoinUsd),
      spendingBitcoinLandingKnownUsdProvider.overrideWith((_) => bitcoinUsd),
    ],
    child: shellBarApp(
      home: const Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: HlOrderSlipSheet(market: _market, initialIsLong: true),
        ),
      ),
    ),
  ));
  await _frames(tester);
}

Future<void> _frames(WidgetTester tester, [int n = 10]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

double _barMargin(WidgetTester tester) =>
    double.parse(barPrimaryLabel(tester).split(r'$').last);

/// The dollars on the "Available $X" line under the amount.
double _available(WidgetTester tester) {
  final line = tester
      .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
      .trailingCaption!;
  expect(line, startsWith(r'Available $'));
  return double.parse(
      line.substring(r'Available $'.length).replaceAll(',', ''));
}

List<FundedOrderRecord> _orders(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(HlOrderSlipSheet)))
        .read(fundedOrdersProvider);

double _rowUsd(WidgetTester tester, String choice) {
  final row = find.byKey(ValueKey('max-choice-$choice'));
  final text = tester
      .widgetList<Text>(find.descendant(of: row, matching: find.byType(Text)))
      .map((t) => t.data ?? '')
      .lastWhere((t) => t.startsWith(r'$'));
  return double.parse(text.substring(1).replaceAll(',', ''));
}

void main() {
  late _Rail rail;
  late _Funder funder;
  late List<SensitiveIntent> approvals;
  late List<String> sheets;
  late List<String> events;
  late RuntimeCapabilitiesService policy;

  setUp(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    AffiliateService.debugSessionToken = 'test-session';
    policy = runtimePolicyFixture();
    RuntimeCapabilitiesService.debugInstance = policy;
    expect(await policy.refresh(), isTrue);
    FundedOrdersNotifier.persist = false;
    OrderFundingJourney.reset();
    rail = _Rail();
    funder = _Funder();
    _bitcoinSends = 0;
    _envDollars = 0;
    approvals = [];
    sheets = [];
    events = [];
    TrackingService.debugTrackObserver = (e, _) => events.add(e);
    // $3 of Bitcoin at $60,000 (5,000 sats) when a test holds any.
    debugFreshSpendingBitcoin = () async => (sats: 5000, usdPerBtc: 60000.0);
    debugBitcoinLegEstimate = (sats) async => sats / 1e8 * 60000 * 0.995;
    debugOwnVenueDeposit = (_) async => _hlAccount;
    debugShowHlDollarsDeposit = (side, _) async => sheets.add('dollars');
    debugShowSlipTopUpSheet = (venue, _) async => sheets.add('top_up');
    debugShowSlipReceiveSheet = (venue, _) async => sheets.add('receive');
    debugShowEmptySlipDepositSheet =
        (venue, _) async => sheets.add('deposit:$venue');
    debugHlOrderFundingApproval = (intent) async {
      approvals.add(intent);
      return AuthGrantRegistry.instance.issueAutofire(
          kPendingHlOrderAutofireId, intent,
          method: AuthGrantMethod.biometric);
    };
  });

  tearDown(() {
    debugFreshSpendingBitcoin = null;
    debugBitcoinLegEstimate = null;
    debugOwnVenueDeposit = null;
    debugShowHlDollarsDeposit = null;
    debugShowSlipTopUpSheet = null;
    debugShowSlipReceiveSheet = null;
    debugShowEmptySlipDepositSheet = null;
    debugHlOrderFundingApproval = null;
    AuthGrantRegistry.instance.cancelAutofire(kPendingHlOrderAutofireId);
    RuntimeCapabilitiesService.debugInstance = null;
    policy.dispose();
    FundedOrdersNotifier.persist = true;
    AffiliateService.debugSessionToken = null;
    TrackingService.debugTrackObserver = null;
    rail.creditedController.close();
  });

  Future<void> release(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(minutes: 31));
  }

  Future<void> confirm(WidgetTester tester) async {
    expect(barPrimaryEnabled(tester), isTrue);
    await tapBarPrimary(tester, settle: false);
    await _frames(tester, 20);
  }

  testWidgets(
      'no Bitcoin, Investing \$20 and Dollars \$5: Max writes what the route '
      'funds and Confirm places it, no Receive sheet', (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    await _pumpSlip(tester, rail, funder, venueUsd: 20, dollarsUsd: 5);
    // The route was read as the ticket opened, so the line under the
    // amount is already the figure Max writes.
    expect(rail.estimates, greaterThanOrEqualTo(1));
    final available = _available(tester);
    await tester.tap(find.text('Max'));
    await _frames(tester, 10);
    // No choice to make: no sheet.
    expect(find.text('Use maximum'), findsNothing);
    final margin = _barMargin(tester);
    expect(margin, greaterThan(20));
    // Never the fallback-sized $24.31.
    expect(margin, lessThan(24.31));
    expect(available, margin);
    expect(_available(tester), margin);
    await confirm(tester);
    expect(sheets, isEmpty);
    expect(approvals, hasLength(1));
    expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
    expect(_bitcoinSends, 0);
    await release(tester);
  });

  testWidgets(
      'while the route is first read the line says the balance is updating, '
      'then it is the figure Max writes', (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    rail.gate = Completer<void>();
    await _pumpSlip(tester, rail, funder, venueUsd: 20, dollarsUsd: 5);
    expect(
        tester
            .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
            .trailingCaption,
        'Updating balance…');
    rail.gate!.complete();
    await _frames(tester, 3);
    final available = _available(tester);
    expect(available, greaterThan(20));
    await tester.tap(find.text('Max'));
    await _frames(tester, 10);
    expect(_barMargin(tester), available);
    expect(_available(tester), available);
    await release(tester);
  });

  testWidgets('a typed \$19 places from the Investing cash, as before',
      (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    await _pumpSlip(tester, rail, funder, venueUsd: 20, dollarsUsd: 5);
    for (final k in ['1', '9']) {
      await tester.tap(find.text(k).last);
      await tester.pump();
    }
    await _frames(tester);
    expect(barPrimaryLabel(tester), endsWith(r'$19.00'));
    await confirm(tester);
    expect(sheets, isEmpty);
    await release(tester);
  });

  // 8 December 2026: can a second ticket on the SAME venue spend the cash
  // of an order already accepted? Queued or placing, no (it was already
  // taken off the ready cash). Held behind its live funding chain, not
  // queued yet, it could: an order small enough to need no funding sized
  // on the first order's cash.
  testWidgets(
      'an order on another market held behind its funding chain owns its '
      'Investing cash: this ticket cannot place from it', (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    await _pumpSlip(tester, rail, funder, venueUsd: 20, dollarsUsd: 0);
    final c = ProviderScope.containerOf(
        tester.element(find.byType(HlOrderSlipSheet)));
    // An ETH order of $15 accepted a moment ago: $13 of it is the cash
    // here, $2 on its way; its chain is live, the order not queued yet.
    final run = c.read(fundedOrdersProvider.notifier).start(
        const FundedOrderLabel(
            venue: OneBalanceVenue.investing,
            orderUsd: 15,
            side: 'Long',
            market: 'ETH',
            marketKey: 'ETH'),
        stage: FundedOrderStage.adding);
    c.read(pendingHyperliquidOrderProvider.notifier).setIntent(
        PendingHlOrderIntent(
            coin: 'ETH',
            kind: HlMarketKind.perp,
            isLong: true,
            marginUsd: 15,
            leverage: 1,
            slippagePct: 1,
            expectedPx: 3000,
            marketLabel: 'ETH',
            fundUsd: 2,
            requiredUsd: 15,
            fundedRunId: run));
    for (final k in ['1', '9']) {
      await tester.tap(find.text(k).last);
      await tester.pump();
    }
    await _frames(tester);
    // $19 no longer fits the $5 that is free: it would need funding, and
    // a second funded order waits for the first. Nothing to tap.
    await confirm(tester);
    // The tap is refused before anything is approved, sent or placed.
    expect(events.where((e) => e == 'hyperliquid_order_blocked'), hasLength(1));
    expect(approvals, isEmpty);
    expect(funder.sent, isEmpty);
    expect(sheets, isEmpty);

    // The first order is over: the cash is this ticket's again, and the
    // same tap goes through.
    c.read(fundedOrdersProvider.notifier).stop(run,
        stage: FundedOrderStage.failed, reason: 'not_sent');
    c.read(pendingHyperliquidOrderProvider.notifier).clear();
    await _frames(tester);
    expect(barPrimaryLabel(tester), endsWith(r'$19.00'));
    await confirm(tester);
    expect(events.where((e) => e == 'hyperliquid_order_blocked'), hasLength(1),
        reason: 'not blocked a second time');
    expect(approvals, isEmpty, reason: 'placed from its own cash, no funding');
    await release(tester);
  });

  testWidgets(
      'no estimate to be had: Max is the Investing cash alone, which places; '
      'the next tap reads the route again', (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    rail.fail = true;
    await _pumpSlip(tester, rail, funder, venueUsd: 20, dollarsUsd: 5);
    // The line is the Investing cash's own figure meanwhile, never one
    // sized on a route nobody read.
    final available = _available(tester);
    await tester.tap(find.text('Max'));
    await _frames(tester, 10);
    final margin = _barMargin(tester);
    expect(margin, lessThanOrEqualTo(20));
    expect(margin, greaterThan(19));
    expect(available, margin);
    final reads = rail.estimates;
    rail.fail = false;
    await tester.tap(find.text('Max'));
    await _frames(tester, 10);
    expect(rail.estimates, greaterThan(reads));
    expect(_barMargin(tester), greaterThan(20));
    await release(tester);
  });

  for (final row in ['dollars', 'wallet']) {
    testWidgets(
        'Bitcoin \$3, Investing \$20, Dollars \$5: the "$row" row places '
        'with no Receive sheet', (tester) async {
      await _pumpSlip(tester, rail, funder,
          venueUsd: 20, dollarsUsd: 5, bitcoinUsd: 2.9);
      await tester.tap(find.text('Max'));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsOneWidget);
      await tester.tap(find.byKey(ValueKey('max-choice-$row')));
      await _frames(tester, 10);
      final margin = _barMargin(tester);
      expect(margin, greaterThan(20));
      // Never the fallback-sized $27.18.
      expect(margin, lessThan(27.18));
      await confirm(tester);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      if (row == 'dollars') {
        expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
        expect(_bitcoinSends, 0);
      } else {
        expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      }
      await release(tester);
    });
  }

  group('Dollars is all the money already in dollars (founder, 8 December '
      '2026)', () {
    // $20 of Investing cash, $5 in Dollars, $10 of Predictions cash and
    // plenty of Bitcoin ($60 of it; the tickets read $50 landing).
    Future<({_Predictions predictions, double dollars, double wallet})>
        openChoice(WidgetTester tester) async {
      debugFreshSpendingBitcoin =
          () async => (sats: 100000, usdPerBtc: 60000.0);
      _envDollars = 5;
      final predictions = _Predictions(10);
      await _pumpSlip(tester, rail, funder,
          venueUsd: 20,
          dollarsUsd: 5,
          bitcoinUsd: 50,
          predictions: predictions);
      final available = _available(tester);
      await tester.tap(find.text('Max'));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsOneWidget);
      final dollars = _rowUsd(tester, 'dollars');
      final wallet = _rowUsd(tester, 'wallet');
      // More than the Investing cash and Dollars alone fund ($24.31 at
      // the very most): the Predictions cash is in it.
      expect(dollars, greaterThan(26));
      expect(dollars, lessThan(20 + 5 + 10));
      expect(wallet, greaterThan(dollars + 40));
      // The line under the amount is the whole-wallet figure Max writes.
      expect(available, wallet);
      return (predictions: predictions, dollars: dollars, wallet: wallet);
    }

    testWidgets(
        'the row counts the Predictions cash, and its order is funded from '
        'Dollars and that cash, no Bitcoin leg', (tester) async {
      final choice = await openChoice(tester);
      await tester.tap(find.byKey(const ValueKey('max-choice-dollars')));
      await _frames(tester, 10);
      expect(_barMargin(tester), choice.dollars);
      await confirm(tester);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNotNull);
      expect(_bitcoinSends, 0);
      expect(choice.predictions.direct, hasLength(1));
      expect(choice.predictions.direct.single, lessThanOrEqualTo(10));
      expect(choice.predictions.home, isEmpty);
      expect(funder.sent, hasLength(1));
      expect(funder.sent.single, lessThanOrEqualTo(5));
      expect(_orders(tester).single.stage, isNot(FundedOrderStage.failed));
      await release(tester);
    });

    testWidgets(
        'the same amount typed by hand keeps the usual order: Bitcoin '
        'brings the rest, the Predictions cash is never touched',
        (tester) async {
      final choice = await openChoice(tester);
      // Away from the sheet, nothing picked.
      await tester.tapAt(const Offset(195, 40));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e == 'max_choice_selected'), isEmpty);
      for (final k in choice.dollars.toStringAsFixed(2).split('')) {
        await tester.tap(find.text(k).last);
        await tester.pump();
      }
      await _frames(tester);
      expect(_barMargin(tester), choice.dollars);
      await confirm(tester);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNull);
      expect(_bitcoinSends, 1);
      expect(choice.predictions.direct, isEmpty);
      expect(choice.predictions.home, isEmpty);
      await release(tester);
    });

    testWidgets('Dollars and Bitcoin: its order swaps Bitcoin', (tester) async {
      final choice = await openChoice(tester);
      await tester.tap(find.byKey(const ValueKey('max-choice-wallet')));
      await _frames(tester, 10);
      expect(_barMargin(tester), choice.wallet);
      await confirm(tester);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      await release(tester);
    });

    testWidgets(
        'the founder\'s wallet on this ticket: Bitcoin too small to swap '
        'opens no sheet, and Available is what Max writes', (tester) async {
      // Investing $14.05, Predictions $6.01, Dollars $0.62 and 233 sats,
      // about $0.10.
      debugFreshSpendingBitcoin = () async => (sats: 233, usdPerBtc: 60000.0);
      _envDollars = 0.62;
      final predictions = _Predictions(6.01);
      await _pumpSlip(tester, rail, funder,
          venueUsd: 14.05,
          dollarsUsd: 0.62,
          bitcoinUsd: 0.10,
          predictions: predictions);
      final available = _available(tester);
      // The Investing cash and what the Predictions cash lands, after the
      // costs: never the $20.68 sum, the dust, or the $0.62 of Dollars
      // (under the dollar a move on into Investing takes).
      expect(available, greaterThan(14.05));
      expect(available, lessThan(14.05 + 6.01));
      await tester.tap(find.text('Max'));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e.startsWith('max_choice_')), isEmpty);
      expect(_barMargin(tester), available);
      expect(_available(tester), available);
      await confirm(tester);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNotNull);
      expect(_bitcoinSends, 0);
      // The Predictions cash covers the whole move, straight in; the
      // $0.62 stay where they are, so no step is too small to go.
      expect(predictions.direct, hasLength(1));
      expect(funder.sent, isEmpty);
      expect(_orders(tester).single.stage, isNot(FundedOrderStage.failed));
      await release(tester);
    });
  });

  testWidgets('a double tap on Max opens one sheet', (tester) async {
    await _pumpSlip(tester, rail, funder,
        venueUsd: 20, dollarsUsd: 5, bitcoinUsd: 2.9);
    await tester.tap(find.text('Max'));
        // Both taps land before the sheet is up.
      // Both taps land before the sheet is up.
    await tester.tap(find.text('Max'), warnIfMissed: false);
    await _frames(tester, 10);
    expect(find.text('Use maximum'), findsOneWidget);
    expect(events.where((e) => e == 'max_choice_shown'), hasLength(1));
    await release(tester);
  });

  testWidgets(
      'a Dollars figure under the order minimum is not offered: Max fills '
      'the whole wallet as before', (tester) async {
    await _pumpSlip(tester, rail, funder,
        venueUsd: 0, dollarsUsd: 8, bitcoinUsd: 50);
    await tester.tap(find.text('Max'));
    await _frames(tester, 10);
    expect(find.text('Use maximum'), findsNothing);
    expect(_barMargin(tester), greaterThan(40));
    await release(tester);
  });
}
