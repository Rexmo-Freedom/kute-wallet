// The bet slip takes its money in the founder's order (15 October 2026:
// "We should always prioritize bitcoin balances and usdb balance to fund
// whatever. Only move from polymarket and hyperliquid and between them
// when there really isn't any balance left ... because those swaps are
// slower"): a $10 bet with $0 in Predictions and $5 in Dollars takes the
// rest from Bitcoin when there is Bitcoin, never from the $7 of Investing
// cash; only with no Bitcoin does the Investing cash come in, through the
// venue-cash runner, its steps on the slip from the approval.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart' show HlMarketKind;
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/pending_bet_autofire.dart'
    show kPendingBetAutofireId;
import 'package:kute/providers/pending_hyperliquid_order_provider.dart'
    show
        PendingHlOrderIntent,
        PendingHlOrderStatus,
        pendingHyperliquidOrderProvider;
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_bet_controller.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_open_orders_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/providers/spark_address_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceProvider;
import 'package:kute/screens/polymarket/components/bet_slip_sheet.dart';
import 'package:kute/screens/polymarket/components/slip_chrome.dart';
import 'package:kute/screens/shared/slip_shortfall.dart';
import 'package:kute/services/funding/settlement_runner.dart'
    show SettlementStepUpHook;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart';
import 'package:kute/services/one_balance/bitcoin_to_venue_leg.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/one_balance/order_cash_holds.dart'
    show heldForOrdersUsd;
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/predictions_venue_funder.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/polymarket/polymarket_fee_terms.dart';
import 'package:kute/services/polymarket/predictions_funding_window.dart'
    show PolymarketMarketWindow;
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_swap_orders.dart';
import '../../helpers/runtime_policy_fixture.dart';
import '../../helpers/money_steps_finders.dart';
import '../../helpers/euro_settings.dart';
import '../../helpers/shell_bar_harness.dart';

const _ownSpark =
    'spark1pgss93sy072yrmtad5cy2srwjhq8ekzuw78yhr808jn6htqfh9w8p8h9mfwlv9';
const _pmDeposit = '0x1111111111111111111111111111111111111111';

class _Prices extends LivePriceNotifier {
  @override
  LivePriceState build() => const LivePriceState();
  @override
  void acquire() {}
  @override
  void release() {}
  @override
  void addTokens(List<String> tokenIds, {bool pin = true}) {}
}

/// What Predictions hold: nothing, unless the test says otherwise.
double _predictionsCash = 0;

class _Trading extends PolymarketTradingNotifier {
  @override
  Future<PolymarketTradingState> build() async =>
      PolymarketTradingState(usdcBalance: _predictionsCash);
}

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency()
      : super(CurrencyState({
          'USD': Fixed.fromInt(60000),
          // $1 is €0.92: a stray conversion shows in the figures.
          'EUR': Fixed.parse('0.92'),
        }));
  @override
  Future<void> updateRates() async {}
}

/// The venue's side of a bet: the book and the account are not asked.
class _Controller extends PolymarketBetController {
  _Controller(super.ref);

  @override
  Future<PendingBetIntent> prepareIntent(PendingBetIntent intent,
          {bool requireFreshCollateral = false}) async =>
      intent;

  @override
  SensitiveIntent? reviewIntent(PendingBetIntent intent) => PmGrants.betReview(
        walletId: 'w',
        tokenId: intent.tokenId,
        maxCostUsd: intent.amount * 1.1,
        worstPrice: 0.6,
        orderType: 'fak',
      );

  @override
  void prefetchForSend(PendingBetIntent intent) {}
}

/// The Dollars → Predictions move, recording what left.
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

/// $7 of Investing cash (with the $5 of Dollars, enough for the $10
/// bet and its fees): straight into Predictions within the approval's
/// caps, home to Dollars otherwise. Every pull recorded.
class _Investing implements VenueCashSource, DirectVenueCashSource {
  double cash = 7;
  final direct = <double>[];
  final home = <double>[];

  @override
  OneBalanceVenue get venue => OneBalanceVenue.investing;

  @override
  Duration get estimatedArrival => const Duration(minutes: 5);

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
    return VenueMoveResult(
        quoteId: 'q_direct', sentUsd: usd, arrivingUsdEstimate: usd);
  }
}

/// The wallet behind the Bitcoin leg: the via-Dollars leg goes (the direct
/// one is costlier here) and its dollars land at once.
class _Env {
  var sends = 0;

  /// What the wallet's own reading says Dollars hold ($5, as the slip is
  /// pumped unless the test says otherwise); a Bitcoin leg lands [lands]
  /// more.
  double dollars = 5;
  double lands = 15;

  BitcoinLegEnv get env => BitcoinLegEnv(
        ownSpark: () async => _ownSpark,
        send: ({
          required String sparkAddress,
          required BitcoinLegPlan plan,
          required SettlementStepUpHook stepUp,
          required void Function() onSending,
        }) async {
          sends++;
          onSending();
          return BitcoinLegTicket(
              quoteId: 'q_btc',
              sats: plan.sats,
              estimatedOutUsd: plan.targetUsd,
              minOutUsd: plan.targetUsd);
        },
        watcher: ({required DateTime since}) => _Landed(dollars, lands),
        dollarsNow: () => dollars,
        freshDollars: () async => dollars + lands,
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
}

class _Landed extends DollarsLandingWatcher {
  _Landed(this.dollars, this.lands)
      : super(
          statusOf: (_) async => null,
          dollarsNow: () => dollars,
          freshDollars: () async => null,
          kickSync: () {},
        );

  final double dollars;
  final double lands;

  @override
  Future<DollarsLandingOutcome> watch({
    required String Function() id,
    required double baselineUsd,
    required double minRiseUsd,
    required double enoughUsd,
    void Function()? onSlow,
  }) async =>
      DollarsLanded(byStatus: true, freshDollarsUsd: dollars + lands);
}

const _outcomes = [
  PolymarketOutcome(name: 'Yes', price: 0.5, tokenId: 'yes-token'),
  PolymarketOutcome(name: 'No', price: 0.5, tokenId: 'no-token'),
];

late _Env _env;
late _Funder _funder;
late _Investing _investing;

Future<void> _pumpSlip(WidgetTester tester,
    {String? slug,
    double? initialAmountUsd = 10,
    String currency = 'USD',
    // What Dollars hold.
    double dollars = 5,
    // The CLOB's word on the market (null: not read).
    PolymarketMarketWindow? window,
    List<PolymarketOutcome> outcomes = _outcomes,
    // What the spending Bitcoin lands, as the slip's figures read it.
    double bitcoinUsd = 0}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      settingsProvider.overrideWith((ref) => SettingsModel(Settings(
            currency: currency,
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: '',
            reviewDone: true,
            wallets: [WalletConfig(id: 'w', name: 'Spending')],
            activeWalletId: 'w',
          ))),
      polymarketTradingProvider.overrideWith(_Trading.new),
      swapOrdersProvider.overrideWith((ref) => FakeSwapOrders()),
      livePriceProvider.overrideWith(_Prices.new),
      polymarketOpenOrdersProvider
          .overrideWith((ref) => Stream.value(const <Order>[])),
      aiEnabledProvider.overrideWith((ref) async => false),
      currencyProvider.overrideWith((ref) => _Currency()),
      // $5 in Dollars (unless the test says otherwise).
      usdBalanceProvider.overrideWithValue(dollars),
      polymarketFeeTermsProvider
          .overrideWith((ref, _) async => PolymarketFeeTerms.worstCase),
      polymarketBetControllerProvider.overrideWith(_Controller.new),
      polymarketMarketWindowReaderProvider
          .overrideWithValue((_) async => window),
      sparkSelfAddressProvider.overrideWith((_) async => _ownSpark),
      // $7 of Investing cash.
      venueCashPullerProvider.overrideWith((ref) => VenueCashPuller(
          sources: [_investing],
          readDollars: () => dollars,
          minimumUsd: (_) async => 1,
          // What other accepted orders hold, as the app wires it.
          committedUsd: (from, exceptOrderOn) =>
              heldForOrdersUsd(ref.read, from, exceptOrderOn: exceptOrderOn))),
      bitcoinLegEnvProvider.overrideWith((_) => _env.env),
      orderFundingControllerProvider.overrideWithValue(OrderFundingController(
          funderFor: (_) => _funder, dollarsUsd: () => dollars)),
      spendingBitcoinLandingUsdProvider.overrideWith((_) => bitcoinUsd),
      spendingBitcoinLandingKnownUsdProvider.overrideWith((_) => bitcoinUsd),
    ],
    // The bar over the slip is the slip's button (shell_bar_harness.dart).
    child: shellBarApp(
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: BetSlipSheet(
              marketQuestion: 'Will it rain?',
              marketSlug: slug,
              outcomes: outcomes,
              initialAmountUsd: initialAmountUsd),
        ),
      ),
    ),
  ));
  await _frames(tester);
}

/// The busy button animates for as long as it waits: pump, never settle.
Future<void> _frames(WidgetTester tester, [int n = 10]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

PolySlipCta _cta(WidgetTester tester) =>
    tester.widget<PolySlipCta>(find.byType(PolySlipCta));

/// The slip's one button is the bar: it reads what the slip declared, and
/// the tap lands there. One frame, never settle: the tap starts the steps.
Future<void> _tapCta(WidgetTester tester) async {
  expect(barPrimaryLabel(tester), _cta(tester).label);
  expect(barPrimaryEnabled(tester), isTrue);
  await tapBarPrimary(tester, settle: false);
}

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(BetSlipSheet)));

void main() {
  late RuntimeCapabilitiesService policy;
  late List<SensitiveIntent> approvals;
  late List<String> sheets;
  late List<(String, Map<String, Object?>?)> events;

  setUp(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    PredictionsVenueFunder.debugRouteShare = (_) async => 0;
    AffiliateService.debugSessionToken = 'test-session';
    FundedOrdersNotifier.persist = false;
    OrderFundingJourney.reset();
    DirectRouteRefusals.reset();
    policy = runtimePolicyFixture();
    RuntimeCapabilitiesService.debugInstance = policy;
    _env = _Env();
    _funder = _Funder();
    _investing = _Investing();
    _predictionsCash = 0;
    approvals = [];
    sheets = [];
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
    debugBitcoinLegEstimate = (sats) async => sats / 1e8 * 60000 * 0.995;
    debugOwnVenueDeposit = (_) async => _pmDeposit;
    debugShowSlipTopUpSheet = (venue, _) async => sheets.add('top_up');
    debugShowSlipReceiveSheet = (venue, _) async => sheets.add('receive');
    // The ONE prompt, approved.
    debugPmBetFundingApproval = (intent) async {
      approvals.add(intent);
      return AuthGrantRegistry.instance.issueAutofire(
          kPendingBetAutofireId, intent,
          method: AuthGrantMethod.biometric);
    };
  });

  tearDown(() {
    PredictionsVenueFunder.debugRouteShare = null;
    debugFreshSpendingBitcoin = null;
    debugBitcoinLegEstimate = null;
    debugOwnVenueDeposit = null;
    debugShowSlipTopUpSheet = null;
    debugShowSlipReceiveSheet = null;
    debugPmBetFundingApproval = null;
    TrackingService.debugTrackObserver = null;
    AuthGrantRegistry.instance.cancelAutofire(kPendingBetAutofireId);
    FundedOrdersNotifier.persist = true;
    RuntimeCapabilitiesService.debugInstance = null;
    AffiliateService.debugSessionToken = null;
  });

  Future<void> release(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    policy.dispose();
    // Past the autofire grant's own 30-minute life.
    await tester.pump(const Duration(minutes: 31));
  }

  Future<void> placeAndFinish(WidgetTester tester) async {
    final notifier =
        _container(tester).read(pendingPolymarketBetProvider.notifier);
    notifier.updateStatus(PendingBetStatus.placing);
    await _frames(tester, 3);
    notifier.updateStatus(PendingBetStatus.done);
    await _frames(tester, 3);
  }

  for (final minutes in [5, 15]) {
    testWidgets(
        'Bitcoin $minutes-minute bet uses ordinary approval, funding and placement',
        (tester) async {
      debugFreshSpendingBitcoin =
          () async => (sats: 1000000, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      final epoch = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      await _pumpSlip(tester, slug: 'btc-updown-${minutes}m-$epoch');
      expect(_cta(tester).label, isNot('Transfer to Polymarket'));
      expect(find.textContaining('Transfer first, then place your bet.'),
          findsNothing);
      expect(approvals, isEmpty);
      expect(_funder.sent, isEmpty);
      expect(_container(tester).read(pendingPolymarketBetProvider), isNull);
      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, hasLength(1));
      expect(approvals.single.action, SensitiveAction.pmBet);
      expect(_env.sends, 1);
      expect(_funder.sent, hasLength(1));
      expect(_investing.direct, isEmpty);
      final intent = _container(tester).read(pendingPolymarketBetProvider);
      expect(intent, isNotNull);
      final record = _container(tester).read(fundedOrdersProvider).single;
      expect(record.label.kind, FundedOrderKind.order);
      expect(record.steps.byId('place'), isNotNull);
      await placeAndFinish(tester);
      expect(_container(tester).read(fundedOrdersProvider).single.stage,
          FundedOrderStage.done);
      expect(approvals, hasLength(1),
          reason: 'one approved bet, no separate transfer action');
      await release(tester);
    });
  }

  testWidgets(
      'a \$10 bet, \$5 Dollars, Bitcoin, \$7 Investing: Bitcoin brings the '
      'rest, the Investing cash is never touched', (tester) async {
    // Plenty of spending bitcoin.
    debugFreshSpendingBitcoin = () async => (sats: 1000000, usdPerBtc: 60000.0);
    expect(await policy.refresh(), isTrue);
    await _pumpSlip(tester);
    // Dollars and Investing cover it: the button is the bet itself.
    expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);
    expect(_cta(tester).label, isNot(startsWith(r'Add $')));

    await _tapCta(tester);
    await _frames(tester, 10);

    expect(sheets, isEmpty);
    // ONE approval: the bet, its move and the Bitcoin leg; no Investing
    // leg bound into it.
    expect(approvals, hasLength(1));
    expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
    expect(approvals.single.limits[VenueLimit.directLegs], isNull);
    expect(_env.sends, 1);
    expect(_investing.direct, isEmpty);
    expect(_investing.home, isEmpty);
    expect(_funder.sent, hasLength(1));
    // The steps show only the sources used.
    final record = _container(tester).read(fundedOrdersProvider).single;
    expect(record.steps.byId('leg:investing'), isNull);
    expect(findMoneyStepContaining('from Investing'), findsNothing);
    expect(find.text('Placing \$10.00 on Yes'), findsOneWidget);
    final started =
        events.where((e) => e.$1 == 'order_funding_started').first.$2!;
    expect(started['funding_source'], 'bitcoin');
    expect(started['other_venue_used'], isFalse);

    await placeAndFinish(tester);
    expect(_container(tester).read(fundedOrdersProvider).single.stage,
        FundedOrderStage.done);
    expect(approvals, hasLength(1));
    await release(tester);
  });

  testWidgets(
      'no Bitcoin: Dollars and the Investing cash at once, the steps on the '
      'slip from the approval, the Investing cash straight into Predictions',
      (tester) async {
    debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
    expect(await policy.refresh(), isTrue);
    await _pumpSlip(tester);
    expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);

    await _tapCta(tester);
    await _frames(tester, 10);

    expect(sheets, isEmpty);
    expect(approvals, hasLength(1));
    // The Investing leg straight in is bound into the one approval.
    expect(approvals.single.limits[VenueLimit.directLegs], isNotNull);
    expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
    expect(_env.sends, 0);
    // Both sources went, neither waiting on the other's landing.
    expect(_funder.sent, [5.0]);
    expect(_investing.direct, hasLength(1));
    expect(_investing.home, isEmpty);
    // The step graph, on the slip, from the approval.
    final record = _container(tester).read(fundedOrdersProvider).single;
    expect([for (final l in record.steps.legs) l.id],
        ['leg:investing', 'leg:dollars']);
    expect(findMoneyStepContaining('from Investing'), findsOneWidget);
    expect(findMoneyStepContaining('from Dollars'), findsOneWidget);
    // The step list names the active step once; the bar (the slip's busy
    // button) says OK, which only closes the slip (founder, 10 November
    // 2026, on 2.2.0 (99)).
    expect(
        find.descendant(
            of: find.byType(SlipFundingSteps),
            matching: find.text('Getting your prediction ready')),
        findsOneWidget);
    expect(barPrimaryBusy(tester), isTrue);
    expect(barPrimaryLabel(tester), 'OK');
    expect(find.text('Placing \$10.00 on Yes'), findsOneWidget);
    final pending = _container(tester).read(pendingPolymarketBetProvider)!;
    expect(pending.status, PendingBetStatus.awaitingBalance);
    final started =
        events.where((e) => e.$1 == 'order_funding_started').first.$2!;
    expect(started['funding_source'], 'venue_cash');
    expect(started['other_venue_used'], isTrue);

    await placeAndFinish(tester);
    expect(_container(tester).read(fundedOrdersProvider).single.stage,
        FundedOrderStage.done);
    expect(approvals, hasLength(1));
    await release(tester);
  });

  // Founder decision, 11 November 2026 (2.2.0 (106), real money: an
  // amount tapped on a Bitcoin 5-minute round started a swap into
  // Predictions before Confirm): pre-funding is removed. Money moves ONLY
  // after the person accepts. An amount typed, tapped or held, on a fast
  // round or anywhere, asks nothing, moves nothing and queues nothing;
  // an approval still valid from an earlier bet authorises nothing here.
  group('nothing moves before Confirm (founder, 11 November 2026)', () {
    Future<void> type(WidgetTester tester, String amount) async {
      final pad = find.byType(AmountKeypad);
      for (final key in amount.split('')) {
        await tester.tap(find.descendant(of: pad, matching: find.text(key)));
        await tester.pump();
      }
    }

    /// An earlier bet's approval on this very outcome, with caps far above
    /// anything typed here, still inside its 30 minutes.
    AuthGrant earlierApproval() => AuthGrantRegistry.instance.issueAutofire(
        kPendingBetAutofireId,
        PmGrants.fundedBetReview(
            PmGrants.betReview(
                walletId: 'w',
                tokenId: 'yes-token',
                maxCostUsd: 500,
                worstPrice: 0.99,
                orderType: 'fak'),
            fundUsd: 500,
            venue: OneBalanceVenue.predictions.name),
        method: AuthGrantMethod.biometric);

    // A round as the feed gives it: its market named, so the CLOB's word
    // on it is read.
    const round = [
      PolymarketOutcome(
          name: 'Up', price: 0.5, tokenId: 'yes-token', conditionId: '0xc0'),
      PolymarketOutcome(
          name: 'Down', price: 0.5, tokenId: 'no-token', conditionId: '0xc0'),
    ];

    /// Nothing asked, nothing moved, nothing queued.
    void expectUntouched(WidgetTester tester, AuthGrant earlier) {
      final c = _container(tester);
      expect(approvals, isEmpty, reason: 'no approval prompt before Confirm');
      expect(_funder.sent, isEmpty, reason: 'no move from Dollars');
      expect(_env.sends, 0, reason: 'no Bitcoin leg');
      expect(_investing.direct, isEmpty, reason: 'no Investing pull');
      expect(_investing.home, isEmpty, reason: 'no Investing pull home');
      expect(c.read(pendingPolymarketBetProvider), isNull,
          reason: 'no bet armed or queued');
      expect(c.read(fundedOrdersProvider), isEmpty,
          reason: 'no funded order started');
      expect(sheets, isEmpty);
      expect(find.byType(SlipFundingSteps), findsNothing,
          reason: 'no steps of a move on the slip');
      // The earlier approval was neither used nor replaced.
      expect(earlier.consumed, isFalse);
      expect(earlier.revoked, isFalse);
      expect(
          identical(
              AuthGrantRegistry.instance.peekAutofire(kPendingBetAutofireId),
              earlier),
          isTrue);
      for (final name in [
        'order_funding_started',
        'bet_slip_place',
        'step_up_auth',
      ]) {
        expect(events.where((e) => e.$1 == name), isEmpty, reason: name);
      }
      expect(events.where((e) => e.$1.contains('prefund')), isEmpty);
    }

    for (final minutes in [5, 15]) {
      testWidgets(
          'a $minutes-minute round: an amount held for seconds with an '
          'earlier approval still valid moves nothing; Confirm funds and '
          'places it as a standing order', (tester) async {
        debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
        expect(await policy.refresh(), isTrue);
        final epoch = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final earlier = earlierApproval();
        // Dollars cover the whole move and the market takes orders: the
        // very case the removed pre-funding started a move on.
        await _pumpSlip(tester,
            slug: 'btc-updown-${minutes}m-$epoch',
            initialAmountUsd: null,
            dollars: 100,
            outcomes: round,
            window: const PolymarketMarketWindow(
                acceptingOrders: true, closed: false));
        expectUntouched(tester, earlier);

        // An amount goes in and stays for several seconds.
        await type(tester, '2');
        await _frames(tester, 30);
        expect(_cta(tester).label, contains(r'$2'));
        expectUntouched(tester, earlier);

        // Edited to $20 and held again: still nothing.
        await type(tester, '0');
        await _frames(tester, 50);
        expect(_cta(tester).label, contains(r'$20'));
        expectUntouched(tester, earlier);

        // Confirm: ONE approval, asked now, for this bet; then the move.
        await _tapCta(tester);
        await _frames(tester, 10);
        expect(approvals, hasLength(1));
        expect(approvals.single.action, SensitiveAction.pmBet);
        expect(approvals.single.limits[VenueLimit.fundingUsd], isNotNull);
        // The earlier approval went with the new one; it funded nothing.
        expect(earlier.revoked, isTrue);
        expect(earlier.consumed, isFalse);
        expect(_funder.sent, hasLength(1));
        expect(_env.sends, 0);
        // The bet stands behind its money: queued, its steps on the
        // slip, the button "OK" (a standing order, placed on landing).
        final pending = _container(tester).read(pendingPolymarketBetProvider)!;
        expect(pending.status, PendingBetStatus.awaitingBalance);
        expect(pending.amount, 20);
        expect(pending.tokenId, 'yes-token');
        final record = _container(tester).read(fundedOrdersProvider).single;
        expect(record.label.kind, FundedOrderKind.order);
        expect(record.steps.byId('place'), isNotNull);
        expect(find.byType(SlipFundingSteps), findsOneWidget);
        expect(barPrimaryLabel(tester), 'OK');
        final started =
            events.where((e) => e.$1 == 'order_funding_started').toList();
        expect(started, hasLength(1));
        expect(started.single.$2!['market_kind'], 'short');

        await placeAndFinish(tester);
        expect(_container(tester).read(fundedOrdersProvider).single.stage,
            FundedOrderStage.done);
        expect(approvals, hasLength(1));
        expect(_funder.sent, hasLength(1));
        await release(tester);
      });
    }

    testWidgets(
        'a slip opened with an amount and closed without Confirm: nothing '
        'asked, nothing moved, the earlier approval left alone',
        (tester) async {
      debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      final epoch = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final earlier = earlierApproval();
      await _pumpSlip(tester,
          slug: 'btc-updown-5m-$epoch',
          initialAmountUsd: 20,
          dollars: 100,
          outcomes: round,
          window: const PolymarketMarketWindow(
              acceptingOrders: true, closed: false));
      await _frames(tester, 50);
      expectUntouched(tester, earlier);
      // The slip goes: still nothing, and no approval dropped or issued.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 5));
      expect(approvals, isEmpty);
      expect(_funder.sent, isEmpty);
      expect(earlier.revoked, isFalse);
      expect(earlier.consumed, isFalse);
      policy.dispose();
      await tester.pump(const Duration(minutes: 31));
    });
  });

  // Euros in Settings change nothing on the money path (founder, 8 November
  // 2026): the field, the fee, the minimum, the button and the order are
  // all dollars, and what is typed is what reaches the venue.
  group('euros in Settings', () {
    Future<void> type(WidgetTester tester, String amount) async {
      final pad = find.byType(AmountKeypad);
      for (final key in amount.split('')) {
        await tester.tap(find.descendant(of: pad, matching: find.text(key)));
        await tester.pump();
      }
      await _frames(tester, 3);
    }

    BigAmountDisplay hero(WidgetTester tester) =>
        tester.widget<BigAmountDisplay>(find.byType(BigAmountDisplay));

    testWidgets(
        'typing 9: the field, the button and the order are exactly \$9',
        (tester) async {
      debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester, initialAmountUsd: null, currency: 'EUR');
      // The rate is live, and far from 1: nothing below is a coincidence.
      expect(
          _container(tester)
              .read(selectedCurrencyProviderFromUSD('EUR'))
              .toDouble(),
          0.92);
      // The minimum in dollars, before anything is typed.
      expect(hero(tester).prefix, r'$');
      expect(hero(tester).minimumLabel, contains(r'$1.00'));
      expectNoEuroOnScreen(tester);

      await type(tester, '9');
      expect(hero(tester).prefix, r'$');
      expect(hero(tester).amountText, '9');
      expect(hero(tester).conversionLabel, isNull);
      expect(_cta(tester).label, contains(r'$9.00'));
      expect(hero(tester).trailingCaption, contains(r'$'));
      expectNoEuroOnScreen(tester);

      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, hasLength(1));
      // What goes to the venue: exactly the 9 typed, not 9 / 0.92.
      final pending = _container(tester).read(pendingPolymarketBetProvider)!;
      expect(pending.amount, 9.0);
      expect(find.text(r'Placing $9.00 on Yes'), findsOneWidget);
      expectNoEuroOnScreen(tester);
      await placeAndFinish(tester);
      await release(tester);
    });

    testWidgets('a carried amount opens as itself, not converted',
        (tester) async {
      await _pumpSlip(tester, initialAmountUsd: 10, currency: 'EUR');
      expect(hero(tester).amountText, '10');
      expect(_cta(tester).label, contains(r'$10.00'));
      expectNoEuroOnScreen(tester);
      await release(tester);
    });

    testWidgets('Max fills the dollars it says, the field and the stake',
        (tester) async {
      debugFreshSpendingBitcoin = () async => (sats: 0, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester, initialAmountUsd: null, currency: 'EUR');
      await tester.tap(find.bySemanticsLabel('Use maximum'));
      await _frames(tester, 3);
      final typed = double.parse(hero(tester).amountText);
      expect(typed, greaterThan(0));
      // No rate between the figure typed and the button's stake.
      final money = NumberFormat.simpleCurrency(name: 'USD').format(typed);
      expect(barPrimaryLabel(tester), contains(money));
      expectNoEuroOnScreen(tester);
      await release(tester);
    });
  });

  // The button that names the market's minimum (nothing typed, or a stake
  // under the floor) places that minimum in ONE tap, funded on the path a
  // typed amount takes: one approval, one move, the steps on the slip.
  for (final typed in [null, 0.5]) {
    final what = typed == null ? 'nothing typed' : 'a stake under the floor';
    testWidgets('$what: one tap places the minimum, funded, one approval',
        (tester) async {
      debugFreshSpendingBitcoin =
          () async => (sats: 1000000, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester, initialAmountUsd: typed);
      expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);
      expect(_cta(tester).label,
          typed == null ? 'Place minimum on Yes' : r'Minimum $1.00');

      await _tapCta(tester);
      await _frames(tester, 10);

      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.action, SensitiveAction.pmBet);
      expect(_funder.sent, hasLength(1));
      final pending = _container(tester).read(pendingPolymarketBetProvider)!;
      expect(pending.amount, 1.0);
      // The figure on top reads the minimum while it is placed.
      expect(find.text(r'$1.00'), findsOneWidget);
      expect(find.text(r'Placing $1.00 on Yes'), findsOneWidget);
      final tapped =
          events.where((e) => e.$1 == 'prediction_place_cta_tapped').toList();
      expect(tapped, hasLength(1));
      expect(tapped.single.$2?['amount_usd'], 1.0);

      await placeAndFinish(tester);
      expect(_container(tester).read(fundedOrdersProvider).single.stage,
          FundedOrderStage.done);
      expect(approvals, hasLength(1));
      await release(tester);
    });
  }

  // Founder, 1 December 2026: Max asks between what Dollars fund and the
  // whole wallet; Dollars must never swap Bitcoin. Founder, 8 December
  // 2026: "Dollars" is all the money already in dollars (the other
  // venue's cash too), Bitcoin too small to swap counts for nothing, and
  // the Available line is the figure Max writes.
  group('Max choice', () {
    double rowUsd(WidgetTester tester, String choice) {
      final row = find.byKey(ValueKey('max-choice-$choice'));
      final text = tester
          .widgetList<Text>(
              find.descendant(of: row, matching: find.byType(Text)))
          .map((t) => t.data ?? '')
          .lastWhere((t) => t.startsWith(r'$'));
      return double.parse(text.substring(1).replaceAll(',', ''));
    }

    BigAmountDisplay hero(WidgetTester tester) =>
        tester.widget<BigAmountDisplay>(find.byType(BigAmountDisplay));

    /// The dollars on the "Available $X" line.
    double availableUsd(WidgetTester tester) {
      final line = hero(tester).trailingCaption!;
      expect(line, startsWith(r'Available $'));
      return double.parse(
          line.substring(r'Available $'.length).replaceAll(',', ''));
    }

    double fieldUsd(WidgetTester tester) =>
        double.parse(hero(tester).amountText.replaceAll(',', ''));

    Future<void> type(WidgetTester tester, String amount) async {
      final pad = find.byType(AmountKeypad);
      for (final key in amount.split('')) {
        await tester.tap(find.descendant(of: pad, matching: find.text(key)));
        await tester.pump();
      }
      await _frames(tester, 3);
    }

    /// $50 of Dollars, $7 of Investing cash and plenty of Bitcoin: opens
    /// the sheet and returns its two figures.
    Future<({double dollars, double wallet})> openChoice(
        WidgetTester tester) async {
      debugFreshSpendingBitcoin =
          () async => (sats: 1000000, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      _env.dollars = 50;
      await _pumpSlip(tester,
          initialAmountUsd: null, dollars: 50, bitcoinUsd: 590);
      final available = availableUsd(tester);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsOneWidget);
      final rows =
          (dollars: rowUsd(tester, 'dollars'), wallet: rowUsd(tester, 'wallet'));
      // Dollars and the $7 of Investing cash, less what the move costs.
      expect(rows.dollars, greaterThan(50));
      expect(rows.dollars, lessThan(57));
      expect(rows.wallet, greaterThan(600));
      // The line under the amount is the whole-wallet figure Max writes.
      expect(available, rows.wallet);
      return rows;
    }

    testWidgets(
        'Dollars: the row counts the Investing cash, and the bet it fills '
        'is funded from Dollars and that cash, no Bitcoin leg',
        (tester) async {
      final rows = await openChoice(tester);
      await tester.tap(find.byKey(const ValueKey('max-choice-dollars')));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(fieldUsd(tester), rows.dollars);
      final picked =
          events.singleWhere((e) => e.$1 == 'max_choice_selected').$2!;
      expect(picked['venue'], 'predictions');
      expect(picked['choice'], 'dollars');
      final tapped =
          events.where((e) => e.$1 == 'bet_slip_available_tapped').toList();
      expect(tapped, hasLength(1));
      expect(tapped.single.$2!.containsKey('bitcoin_usd'), isFalse);

      await _tapCta(tester);
      await _frames(tester, 10);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      // No Bitcoin leg: the Investing cash, straight in, is the leg bound
      // into the one approval.
      expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNotNull);
      expect(_env.sends, 0);
      expect(_investing.direct, hasLength(1));
      expect(_investing.direct.single, lessThanOrEqualTo(7));
      expect(_investing.home, isEmpty);
      expect(_funder.sent, hasLength(1));
      expect(_funder.sent.single, lessThanOrEqualTo(50));
      final started =
          events.where((e) => e.$1 == 'order_funding_started').first.$2!;
      expect(started['funding_source'], isNot('bitcoin'));
      expect(started['other_venue_used'], isTrue);
      await placeAndFinish(tester);
      await release(tester);
    });

    testWidgets(
        'the same amount typed by hand keeps the usual order: Bitcoin '
        'brings the rest, the Investing cash is never touched',
        (tester) async {
      final rows = await openChoice(tester);
      // Away from the sheet, nothing picked.
      await tester.tapAt(const Offset(195, 40));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e.$1 == 'max_choice_selected'), isEmpty);
      await type(tester, rows.dollars.toStringAsFixed(2));
      expect(fieldUsd(tester), rows.dollars);

      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNull);
      expect(_env.sends, 1);
      expect(_investing.direct, isEmpty);
      expect(_investing.home, isEmpty);
      await placeAndFinish(tester);
      await release(tester);
    });

    testWidgets(
        'Dollars, then a larger amount typed: the mark is gone and Bitcoin '
        'is used again', (tester) async {
      final rows = await openChoice(tester);
      await tester.tap(find.byKey(const ValueKey('max-choice-dollars')));
      await _frames(tester, 10);
      // The figure cleared, then a dollar more than the row wrote.
      final pad = find.byType(AmountKeypad);
      final backspace = find.descendant(
          of: pad, matching: find.byIcon(Icons.backspace_rounded));
      while (hero(tester).amountText.isNotEmpty) {
        await tester.tap(backspace);
        await tester.pump();
      }
      await type(tester, (rows.dollars + 1).toStringAsFixed(2));
      expect(fieldUsd(tester), closeTo(rows.dollars + 1, 1e-9));
      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      expect(_env.sends, 1);
      await placeAndFinish(tester);
      await release(tester);
    });

    testWidgets(
        'Dollars and Bitcoin: the bet it fills swaps Bitcoin under the one '
        'approval', (tester) async {
      final rows = await openChoice(tester);
      await tester.tap(find.byKey(const ValueKey('max-choice-wallet')));
      await _frames(tester, 10);
      expect(fieldUsd(tester), rows.wallet);
      final picked =
          events.singleWhere((e) => e.$1 == 'max_choice_selected').$2!;
      expect(picked['choice'], 'wallet');
      final tapped =
          events.singleWhere((e) => e.$1 == 'bet_slip_available_tapped').$2!;
      expect(tapped['bitcoin_usd'], 590.0);

      // The leg lands what it was sized for.
      _env.lands = 595;
      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNotNull);
      expect(_env.sends, 1);
      expect(_funder.sent, hasLength(1));
      final record = _container(tester).read(fundedOrdersProvider).single;
      expect(record.stage, isNot(FundedOrderStage.failed));
      expect(record.reason, isNull);
      await placeAndFinish(tester);
      expect(_container(tester).read(fundedOrdersProvider).single.stage,
          FundedOrderStage.done);
      await release(tester);
    });

    testWidgets(
        'the founder\'s case: Bitcoin too small to swap opens no sheet, and '
        'Available is what Max writes', (tester) async {
      // 8 December 2026: Predictions $6.01, Investing $14.05, Dollars
      // $0.62 and 233 sats, about $0.10. The line said $20.15 and the
      // sheet offered $5.81 against $18.88.
      debugFreshSpendingBitcoin = () async => (sats: 233, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      _predictionsCash = 6.01;
      _investing.cash = 14.05;
      _env.dollars = 0.62;
      await _pumpSlip(tester,
          initialAmountUsd: null, dollars: 0.62, bitcoinUsd: 0.10);
      final available = availableUsd(tester);
      // The Predictions cash and what the Investing cash lands, after
      // fees and the move's cost: never the $20.15 sum, never the dust on
      // top, and not the $0.62 of Dollars either (under the dollar a
      // move on into Predictions takes, they cannot join the bet).
      expect(available, greaterThan(17.9));
      expect(available, lessThan(18.6));

      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e.$1.startsWith('max_choice_')), isEmpty);
      expect(fieldUsd(tester), available);
      // The line does not move once the figure is written.
      expect(availableUsd(tester), available);
      final tapped =
          events.singleWhere((e) => e.$1 == 'bet_slip_available_tapped').$2!;
      expect(tapped.containsKey('bitcoin_usd'), isFalse);
      // The bet is the button, not a door for more money.
      expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);

      await _tapCta(tester);
      await _frames(tester, 10);
      expect(sheets, isEmpty);
      expect(approvals, hasLength(1));
      expect(approvals.single.limits[VenueLimit.fundBtc], isNull);
      expect(approvals.single.limits[VenueLimit.directLegs], isNotNull);
      expect(_env.sends, 0);
      // The Investing cash covers the whole move, straight in; the $0.62
      // stay where they are, so no step is too small to go.
      expect(_investing.direct, hasLength(1));
      expect(_investing.direct.single, lessThanOrEqualTo(14.05));
      expect(_investing.home, isEmpty);
      expect(_funder.sent, isEmpty);
      final record = _container(tester).read(fundedOrdersProvider).single;
      expect(record.stage, isNot(FundedOrderStage.failed));
      expect(record.reason, isNull);
      await placeAndFinish(tester);
      expect(_container(tester).read(fundedOrdersProvider).single.stage,
          FundedOrderStage.done);
      await release(tester);
    });

    testWidgets(
        'Dollars under a dollar next to the Investing cash: a stake typed '
        'past Max is short before Confirm, nothing approved, nothing moved',
        (tester) async {
      // The same wallet. A stake past what the Investing cash lands alone
      // would need the $0.62 too, and Dollars under the move's dollar
      // cannot go on. It used to be approved all the same: the Investing
      // cash went and the Dollars step was then refused. No leg under its
      // own minimum is ever approved (8 December 2026): the slip is short
      // here, its plain door, and the tap moves nothing.
      debugFreshSpendingBitcoin = () async => (sats: 233, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      _predictionsCash = 6.01;
      _investing.cash = 14.05;
      _env.dollars = 0.62;
      await _pumpSlip(tester,
          initialAmountUsd: null, dollars: 0.62, bitcoinUsd: 0.10);
      final max = availableUsd(tester);
      await type(tester, (max + 0.40).toStringAsFixed(2));
      await _frames(tester, 3);
      expect(
          find.byKey(const ValueKey('bet-slip-deposit-door')), findsOneWidget);
      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, isEmpty);
      expect(_investing.direct, isEmpty);
      expect(_investing.home, isEmpty);
      expect(_funder.sent, isEmpty);
      expect(_env.sends, 0);
      expect(_container(tester).read(fundedOrdersProvider), isEmpty);
      // The way to add money, as on any slip that is short.
      expect(sheets, ['receive']);
      await release(tester);
    });

    // The founder's sequence of 8 December 2026 on the ticket itself: an
    // Investing order of $10.53 on its way ($8.33 ready at Investing),
    // Predictions $6.84, Dollars $0.62, Bitcoin too small to swap.
    PendingHlOrderIntent investingOrder() => PendingHlOrderIntent(
          coin: 'BTC',
          kind: HlMarketKind.perp,
          isLong: true,
          marginUsd: 10.53,
          leverage: 1,
          slippagePct: 1,
          expectedPx: 100000,
          marketLabel: 'BTC',
          status: PendingHlOrderStatus.awaitingBalance,
          fundUsd: 2.63,
          requiredUsd: 10.53,
          readyAtQueueUsd: 8.33,
          arrivingUsd: 2.41,
        );

    Future<void> foundersWallet(WidgetTester tester,
        {double? initialAmountUsd}) async {
      debugFreshSpendingBitcoin = () async => (sats: 233, usdPerBtc: 60000.0);
      expect(await policy.refresh(), isTrue);
      _predictionsCash = 6.84;
      _investing.cash = 8.33;
      _env.dollars = 0.62;
      await _pumpSlip(tester,
          initialAmountUsd: initialAmountUsd, dollars: 0.62, bitcoinUsd: 0.10);
    }

    testWidgets(
        'an Investing order on its way holds its cash: Available and Max '
        'leave it out, and count it again once the order is over',
        (tester) async {
      await foundersWallet(tester);
      // Before the order: the Investing cash is the bet's to reach.
      final free = availableUsd(tester);
      expect(free, greaterThan(13.5));

      final orders =
          _container(tester).read(pendingHyperliquidOrderProvider.notifier);
      orders.setIntent(investingOrder());
      await _frames(tester, 6);
      // The Predictions cash alone, fees off: never the $16.45 the report
      // shows, and not the $0.62 either (under the dollar a move takes).
      final held = availableUsd(tester);
      expect(held, lessThan(6.84));
      expect(held, greaterThan(6.2));
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsNothing);
      expect(fieldUsd(tester), held);
      expect(availableUsd(tester), held);

      // The order ends unplaced: its cash is free again.
      orders.updateStatus(PendingHlOrderStatus.failed, errorMessage: 'no');
      await _frames(tester, 6);
      expect(availableUsd(tester), free);
      await release(tester);
    });

    testWidgets(
        'the founder\'s \$8 bet while the order is on its way: short before '
        'Confirm, nothing approved, nothing pulled from Investing',
        (tester) async {
      await foundersWallet(tester, initialAmountUsd: 8);
      // With the Investing cash free the bet is the button.
      expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);

      final orders =
          _container(tester).read(pendingHyperliquidOrderProvider.notifier);
      orders.setIntent(investingOrder());
      await _frames(tester, 6);
      expect(
          find.byKey(const ValueKey('bet-slip-deposit-door')), findsOneWidget);
      await _tapCta(tester);
      await _frames(tester, 10);
      expect(approvals, isEmpty);
      expect(_investing.direct, isEmpty);
      expect(_investing.home, isEmpty);
      expect(_funder.sent, isEmpty);
      expect(_env.sends, 0);
      expect(_container(tester).read(fundedOrdersProvider), isEmpty);
      expect(sheets, ['receive']);

      // The order fills or fails: the same bet is the button again.
      orders.updateStatus(PendingHlOrderStatus.failed, errorMessage: 'no');
      await _frames(tester, 6);
      expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);
      await release(tester);
    });

    testWidgets(
        'a bet that stopped with nothing moved says so, and its button '
        'promises no retry the same check would refuse', (tester) async {
      await foundersWallet(tester, initialAmountUsd: 8);
      final c = _container(tester);
      c.read(pendingHyperliquidOrderProvider.notifier).setIntent(
          investingOrder());
      // The bet's funding stopped before anything moved (its one leg was
      // refused): the record the chain leaves.
      final runs = c.read(fundedOrdersProvider.notifier);
      final id = runs.start(
          const FundedOrderLabel(
              venue: OneBalanceVenue.predictions,
              orderUsd: 8,
              side: 'Yes',
              market: 'Will it rain?',
              marketKey: 'yes-token'),
          stage: FundedOrderStage.preparing);
      runs.stop(id, stage: FundedOrderStage.failed, reason: 'not_sent');
      await _frames(tester, 6);
      final l10n =
          AppLocalizations.of(tester.element(find.byType(BetSlipSheet)));
      expect(find.text(l10n.betActionNotCompleted), findsOneWidget);
      expect(find.textContaining('is in Dollars'), findsNothing);
      expect(find.textContaining('Tap to place'), findsNothing);
      // The plain door: the bet, no "Try again".
      expect(
          find.byKey(const ValueKey('bet-slip-deposit-door')), findsOneWidget);
      expect(_cta(tester).label, isNot(contains(l10n.walletsTryAgain)));
      await release(tester);
    });

    testWidgets(
        'while the route Max is sized on is first read, the line says the '
        'balance is updating and Max waits; then both are one figure',
        (tester) async {
      _predictionsCash = 6.01;
      // The ticket reads the route's share through the venue's own funder.
      final gate = Completer<void>();
      PredictionsVenueFunder.debugRouteShare = (_) async {
        await gate.future;
        return 0;
      };
      await _pumpSlip(tester, initialAmountUsd: null, dollars: 50);
      expect(hero(tester).trailingCaption, 'Updating balance…');
      await tester.tap(find.text('Max'), warnIfMissed: false);
      await _frames(tester, 3);
      expect(hero(tester).amountText, isEmpty);
      expect(events.where((e) => e.$1 == 'bet_slip_available_tapped'), isEmpty);

      gate.complete();
      await _frames(tester, 3);
      final available = availableUsd(tester);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(fieldUsd(tester), available);
      expect(availableUsd(tester), available);
      await release(tester);
    });

    testWidgets('a double tap on Max opens one sheet', (tester) async {
      await _pumpSlip(tester,
          initialAmountUsd: null, dollars: 50, bitcoinUsd: 590);
      await tester.tap(find.text('Max'));
            // Both taps land before the sheet is up.
      // Both taps land before the sheet is up.
    await tester.tap(find.text('Max'), warnIfMissed: false);
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsOneWidget);
      expect(events.where((e) => e.$1 == 'max_choice_shown'), hasLength(1));
      await release(tester);
    });

    testWidgets('no Bitcoin: Max fills at once', (tester) async {
      await _pumpSlip(tester, initialAmountUsd: null, dollars: 50);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e.$1 == 'max_choice_shown'), isEmpty);
      expect(events.where((e) => e.$1 == 'bet_slip_available_tapped'),
          hasLength(1));
      await release(tester);
    });
  });
}
