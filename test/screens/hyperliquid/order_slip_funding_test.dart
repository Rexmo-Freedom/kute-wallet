// A hot Investing ticket short of venue cash funds the order from Dollars:
// the button is the order when Dollars cover the move (with the Move fee
// in the fee rows), the funding door, still named after the order, when
// they do not (its tap funds X from the spending bitcoin when it covers
// it, else opens the Investments Receive sheet), and a Ledger ticket is
// not touched by any of it. The line under the amount names only the
// minimum.

import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/home/components/deposit_sheet.dart'
    show MoveLockedSide;
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/screens/hyperliquid/components/hl_error_copy.dart'
    show HlTradeErrorNotice;
import 'package:kute/screens/shared/rubber_band_progress.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/market_side_toggle.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/hyperliquid_fee_summary.dart';
import 'package:kute/screens/shared/money_fee_summary.dart';
import 'package:kute/screens/shared/slip_stat_tiles.dart' show SlipJourney;
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/services/one_balance/bitcoin_funded_order.dart'
    show
        spendingBitcoinLandingKnownUsdProvider,
        spendingBitcoinLandingUsdProvider,
        fundedOrderGraph,
        SlipFundingDecision,
        SlipFundingRoute,
        SpendingBitcoin,
        debugBitcoinLegEstimate,
        debugFreshSpendingBitcoin,
        debugStartSlipBitcoinChain;
import 'package:kute/services/one_balance/hyperliquid_move_rail.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/money_steps.dart';
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/screens/shared/slip_shortfall.dart'
    show SlipFundingSteps, SlipVenue, debugShowSlipReceiveSheet;
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_hyperliquid_move_rail.dart';
import '../../helpers/fake_swap_orders.dart';
import '../../helpers/ink_contrast.dart';
import '../../helpers/render_png.dart';
import '../../helpers/shell_bar_harness.dart';
import '../../helpers/runtime_policy_fixture.dart';
import '../../helpers/hl_flat_positions.dart';

/// The Dollars door: what is added, then the order placed right after it
/// ("Add \$X · \$Y on Yes", "Add \$X · Long \$Y").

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
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(1)}));
  @override
  Future<void> updateRates() async {}
}

class _Allowed extends Fake implements RuntimeCapabilitiesService {
  @override
  CapabilityDecision decision(String id) =>
      const CapabilityDecision(allowed: true);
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

/// Counts the confirm's place-time capability check and stops it there.
class _StopAtConfirm extends _Allowed {
  int checks = 0;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {
    checks++;
    throw CapabilityUnavailableException(
        ids.first, const CapabilityDecision(allowed: false));
  }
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

class _Funded extends FundedOrdersNotifier {
  _Funded(this.records);
  final List<FundedOrderRecord> records;
  @override
  List<FundedOrderRecord> build() => records;

  /// The run moves on (or stops) while the ticket is open.
  void put(List<FundedOrderRecord> next) => state = next;
}

/// An order of $20 whose $12 come from Bitcoin through Dollars (the
/// venue holding the rest): the Bitcoin leg landed in Dollars, the move
/// on into Investing running, or [stopped] there with the money in
/// Investments.
FundedOrderRecord _secondLeg({bool stopped = false}) {
  var g = fundedOrderGraph(
    venue: OneBalanceVenue.investing,
    orderUsd: 20,
    legs: const [
      MoneyStep(
          id: 'leg:bitcoin>dollars',
          kind: MoneyStepKind.leg,
          from: MoneyPlace.bitcoin,
          to: MoneyPlace.dollars,
          usd: 12),
      MoneyStep(
          id: 'leg:dollars:onward',
          kind: MoneyStepKind.leg,
          from: MoneyPlace.dollars,
          usd: 12,
          after: ['leg:bitcoin>dollars']),
    ],
  );
  g = MoneyStepGraph([
    for (final s in g.steps)
      s.copyWith(
          status: switch (s.id) {
        'leg:bitcoin>dollars' => MoneyStepStatus.done,
        'leg:dollars:onward' =>
          stopped ? MoneyStepStatus.failed : MoneyStepStatus.running,
        _ => s.status,
      }),
  ]);
  return FundedOrderRecord(
    id: 'fo_legs',
    label: const FundedOrderLabel(
      venue: OneBalanceVenue.investing,
      orderUsd: 20,
      side: 'Long',
      market: 'BTC',
      marketKey: 'BTC',
    ),
    stage: stopped ? FundedOrderStage.failed : FundedOrderStage.preparing,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    addUsd: 12,
    btcRowIds: const {'q_btc'},
    stoppedAt: stopped ? FundedOrderStage.preparing : null,
    moneyAt: stopped ? FundedMoneyAt.investments : null,
    reason: stopped ? 'timeout' : null,
    steps: g,
  );
}

FundedOrderRecord _btcRecord(FundedOrderStage stage,
        {String marketKey = 'BTC', bool slow = false}) =>
    FundedOrderRecord(
      id: 'fo_1',
      label: FundedOrderLabel(
        venue: OneBalanceVenue.investing,
        orderUsd: 20,
        side: 'Long',
        market: marketKey,
        marketKey: marketKey,
      ),
      stage: stage,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      addUsd: 6,
      btcRowIds: const {'q_btc'},
      slow: slow,
    );

/// An order funded from Dollars or the Predictions cash (no Bitcoin leg).
FundedOrderRecord _fundedOrder(FundedOrderStage stage,
        {FundedOrderStage? stoppedAt,
        FundedMoneyAt? moneyAt,
        String? reason,
        String? message}) =>
    FundedOrderRecord(
      id: 'fo_dollars',
      label: const FundedOrderLabel(
        venue: OneBalanceVenue.investing,
        orderUsd: 20,
        side: 'Long',
        market: 'BTC',
        marketKey: 'BTC',
      ),
      stage: stage,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      venueRowIds: const {'q_move'},
      stoppedAt: stoppedAt,
      moneyAt: moneyAt,
      reason: reason,
      message: message,
    );

Future<void> _pumpSlip(WidgetTester tester,
    {required double venueUsd,
    required double dollarsUsd,
    required FakeHyperliquidMoveRail rail,
    bool dark = false,
    List<FundedOrderRecord>? funded,
    bool withWallet = false,
    double width = 390,
    double textScale = 1,
    double bitcoinUsd = 0,
    bool bitcoinKnown = true}) async {
  tester.view.physicalSize = Size(width, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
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
            wallets: withWallet
                ? [WalletConfig(id: 'w1', name: 'Spending')]
                : const [],
            activeWalletId: withWallet ? 'w1' : null,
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
      if (funded != null)
        fundedOrdersProvider.overrideWith(() => _Funded(funded)),
      if (bitcoinUsd > 0 || !bitcoinKnown) ...[
        spendingBitcoinLandingUsdProvider
            .overrideWith((_) => bitcoinKnown ? bitcoinUsd : 0),
        spendingBitcoinLandingKnownUsdProvider
            .overrideWith((_) => bitcoinKnown ? bitcoinUsd : null),
      ],
    ],
    // The bar over the slip is the slip's button (shell_bar_harness.dart).
    child: shellBarApp(
      dark: dark,
      wrap: textScale == 1
          ? null
          : (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(textScale)),
                child: child!,
              ),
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

/// The loading dots animate for as long as they wait: pump, never settle.
Future<void> _frames(WidgetTester tester, [int n = 10]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _typeOnKeypad(WidgetTester tester, String amount) async {
  final pad = find.byType(AmountKeypad);
  final backspace =
      find.descendant(of: pad, matching: find.byIcon(Icons.backspace_rounded));
  for (var i = 0; i < 8; i++) {
    await tester.tap(backspace);
    await tester.pump();
  }
  for (final key in amount.split('')) {
    await tester.tap(find.descendant(of: pad, matching: find.text(key)));
    await tester.pump();
  }
  await _frames(tester);
}


/// The colour the ticket's one button (the bar, kute_shell_bar.dart)
/// letters its label in.
Color? _buttonLabelColor(WidgetTester tester) => tester
    .widget<Text>(
        find.descendant(of: findBarPrimary(), matching: find.byType(Text)))
    .style
    ?.color;

/// The move fee the ticket's one fee row folds in: the summary's
/// `moveFeeUsd`, with `state` standing for its "Calculating…" while the
/// plan is still being read, in the shape the old standalone row had.
({double? usd, String? state}) _moveFeeRow(WidgetTester tester) {
  final summary = tester
      .widget<HyperliquidFeeSummary>(find.byType(HyperliquidFeeSummary));
  expect(summary.moveFeeLabel, 'Move fee');
  return (
    usd: summary.moveFeeUsd,
    state: summary.moveFeePending ? 'Calculating…' : null,
  );
}

void main() {
  late FakeHyperliquidMoveRail rail;
  late List<(String, Map<String, Object?>?)> events;

  // The renders (BET_SLIP_ON_COLOUR_RENDER=<dir>) draw the app's Inter.
  setUpAll(() async {
    if (Platform.environment['BET_SLIP_ON_COLOUR_RENDER'] != null) {
      await loadRenderFonts();
    }
  });

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    rail = FakeHyperliquidMoveRail();
    // A 0.1% route with the $1 gas float on an empty account.
    rail.quote = const VenueMoveQuote(
        arrivingUsd: 0,
        feeUsd: 0.02,
        fixedCostUsd: 1,
        minUsd: 0.8,
        maxUsd: 107600);
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() {
    TrackingService.debugTrackObserver = null;
    debugShowHlDollarsDeposit = null;
    rail.creditedController.close();
  });

  testWidgets(
      'Dollars that cover the move: the button is the order and the Move fee shows',
      (tester) async {
    await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 100, rail: rail);
    await _typeOnKeypad(tester, '20');
    expect(barPrimaryLabel(tester), startsWith('Long '));
    expect(barPrimaryEnabled(tester), isTrue);
    expect(find.text('Deposit to invest'), findsNothing);
    expect(find.textContaining(RegExp(r'^Add \$[^ ]+ · ')), findsNothing);
    // The $20 order needs $20.24 at the venue; the route keeps ~0.1% and
    // the float: $21.27 leaves Dollars, $1.03 of it is the move.
    final row = _moveFeeRow(tester);
    expect(row.state, isNull);
    expect(row.usd, closeTo(1.03, 0.011));
    // One fee row: the move is a detail of the venue fee, never a second
    // "Move fee" row on the ticket.
    expect(find.text('Move fee'), findsNothing);
    final feeRow = find.descendant(
        of: find.byType(HyperliquidFeeSummary),
        matching: find.byType(MoneyFeeSummary));
    expect(feeRow, findsOneWidget);
    await tester.ensureVisible(feeRow);
    await tester.tap(feeRow);
    await _frames(tester);
    expect(find.text('Move fee'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'Investments short of the move and no bitcoin: "Add X · the order" '
      'opens the Investments Receive sheet, never the Move sheet',
      (tester) async {
    final doors = <(MoveLockedSide, double?)>[];
    final receives = <(SlipVenue, double)>[];
    final sheet = Completer<void>();
    debugShowHlDollarsDeposit = (side, target) {
      doors.add((side, target));
      return sheet.future;
    };
    debugShowSlipReceiveSheet = (venue, addUsd) {
      receives.add((venue, addUsd));
      return sheet.future;
    };
    addTearDown(() => debugShowSlipReceiveSheet = null);
    await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 5, rail: rail);
    await _typeOnKeypad(tester, '20');
    // Only the order, never the top-up it needs.
    expect(barPrimaryEnabled(tester), isTrue);
    // The $20.24 need plus the engine's safety buffer (2%, ≥ $0.25) lands,
    // so $21.68 has to leave Dollars; $5 are there.
    expect(barPrimaryLabel(tester), 'Long \$20.00');
    expect(_moveFeeRow(tester).usd, closeTo(1.03, 0.011));

    await tapBarPrimary(tester, settle: false);
    await _frames(tester, 3);
    expect(receives, [(SlipVenue.investing, 16.68)]);
    expect(doors, isEmpty);
    expect(events.where((e) => e.$1 == 'slip_top_up_opened').length, 1);
    final topUp = events.singleWhere((e) => e.$1 == 'slip_top_up_opened').$2!;
    expect(topUp['suggested_source'], 'receive');
    // Exact amounts beside the legacy buckets: the $20.24 the venue lacks
    // and the $16.68 Investments lack.
    expect(topUp['shortfall_usd'], 20.24);
    expect(topUp['top_up_usd'], 16.68);
    expect(topUp['shortfall_bucket'], '10-100');
    expect(topUp['top_up_bucket'], '10-100');
    // Repeat taps while the sheet is up open nothing more.
    expect(barPrimaryEnabled(tester), isFalse);
    await tapBarPrimary(tester, settle: false);
    await _frames(tester, 3);
    expect(receives, hasLength(1));
    sheet.complete();
    await _frames(tester, 3);
    expect(barPrimaryEnabled(tester), isTrue);
    expect(barPrimaryLabel(tester), r'Long $20.00');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('nothing typed on an empty account: the minimum order, or the door for it',
      (tester) async {
    await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 100, rail: rail);
    expect(barPrimaryLabel(tester), startsWith('Long '));
    expect(barPrimaryEnabled(tester), isTrue);
    expect(_moveFeeRow(tester).usd, greaterThan(1));
    await tester.pumpWidget(const SizedBox.shrink());

    await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 0, rail: rail);
    // Nothing typed: the minimum order; the tap tops up first.
    expect(barPrimaryLabel(tester), 'Long minimum on BTC');
    expect(barPrimaryEnabled(tester), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });


  // The button that names the minimum (nothing typed, or an amount under
  // it) places it in ONE tap through the normal confirm, funded or not;
  // where even Dollars cannot fund the minimum the under-the-minimum tap
  // only writes it and the button becomes the door for it.
  for (final venue in [0.0, 3.0, 500.0]) {
    for (final typed in [null, '1']) {
      final what = typed == null ? 'nothing typed' : 'under the minimum';
      testWidgets('$what, venue \$$venue, Dollars cover: one tap confirms '
          'the minimum once', (tester) async {
        final gate = _StopAtConfirm();
        RuntimeCapabilitiesService.debugInstance = gate;
        addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
        await _pumpSlip(tester, venueUsd: venue, dollarsUsd: 100, rail: rail);
        if (typed != null) {
          await _typeOnKeypad(tester, typed);
          expect(barPrimaryLabel(tester), startsWith('Minimum \$'));
        }
        await tapBarPrimary(tester, settle: false);
        await _frames(tester, 10);
        expect(gate.checks, 1);
        expect(find.text(r'$10.26'), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  testWidgets(
      'under the minimum and Dollars cannot fund it: the tap writes the '
      'minimum, confirms nothing and the button is the door for it',
      (tester) async {
    final gate = _StopAtConfirm();
    RuntimeCapabilitiesService.debugInstance = gate;
    addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
    await _pumpSlip(tester, venueUsd: 3, dollarsUsd: 0, rail: rail);
    await _typeOnKeypad(tester, '1');
    expect(barPrimaryLabel(tester), startsWith('Minimum \$'));
    await tapBarPrimary(tester, settle: false);
    await _frames(tester, 10);
    expect(gate.checks, 0);
    expect(find.text(r'$10.26'), findsOneWidget);
    expect(barPrimaryLabel(tester), r'Long $10.26');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'nothing typed, venue cash under the minimum and no Dollars: '
      'the minimum order from the start, the one action',
      (tester) async {
    await _pumpSlip(tester, venueUsd: 3, dollarsUsd: 0, rail: rail);
    // Nothing typed: the one action is the minimum order, no amounts;
    // its tap still tops up and places the minimum.
    expect(barPrimaryLabel(tester), 'Long minimum on BTC');
    expect(barPrimaryEnabled(tester), isTrue);
    // One action, the bar: no Add or Deposit button drawn on the ticket.
    expect(
        find.descendant(
            of: find.byType(HlOrderSlipSheet),
            matching: find.byType(AppButton)),
        findsNothing);
    expect(findBarPrimary(), findsOneWidget);
    expect(find.textContaining(RegExp(r'^Add \$')), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';
    // The bet slip letters its button the same way (see
    // bet_slip_deposit_door_loading_test): the button is the bar
    // (kute_shell_bar.dart), whose label ink contrasts with its fill
    // (white in light, the background in dark) for the trade and the
    // funding door alike, never the side colour (founder decision).
    final ink = dark ? AppColorsExtension.dark().background : Colors.white;
    testWidgets('$mode: the door contrasts with its fill, the order is '
        'inked the same', (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0, dollarsUsd: 0, rail: rail, dark: dark);
      await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), r'Long $20.00');
      expect(_buttonLabelColor(tester), ink);
      expect(_buttonLabelColor(tester), isNot(AppColors.marketUp));
      await tester.pumpWidget(const SizedBox.shrink());

      await _pumpSlip(tester,
          venueUsd: 500, dollarsUsd: 0, rail: rail, dark: dark);
      await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), startsWith('Long '));
      // The bar's ink, never the side colour (founder).
      expect(_buttonLabelColor(tester), ink);
      expect(_buttonLabelColor(tester), isNot(AppColors.marketUp));
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('venue cash that covers the order: no move, no Move fee row',
      (tester) async {
    await _pumpSlip(tester, venueUsd: 500, dollarsUsd: 0, rail: rail);
    await _typeOnKeypad(tester, '20');
    expect(barPrimaryLabel(tester), startsWith('Long '));
    expect(barPrimaryEnabled(tester), isTrue);
    expect(find.text('Move fee'), findsNothing);
    final row = _moveFeeRow(tester);
    expect(row.usd, isNull);
    expect(row.state, isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a route that cannot be read falls back to the route fee, never blocks',
      (tester) async {
    rail.estimateError = StateError('no estimate');
    await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 100, rail: rail);
    await _typeOnKeypad(tester, '20');
    expect(barPrimaryLabel(tester), startsWith('Long '));
    expect(barPrimaryEnabled(tester), isTrue);
    // 2% of $20.24 as the fallback.
    expect(_moveFeeRow(tester).usd, closeTo(0.42, 0.011));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  group('an order funded from bitcoin shows its steps', () {
    Future<void> pumpAt(WidgetTester tester, FundedOrderStage stage,
        {bool slow = false}) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 0,
          rail: rail,
          funded: [_btcRecord(stage, slow: slow)]);
    }

    testWidgets('adding: the first step runs, one busy button',
        (tester) async {
      await pumpAt(tester, FundedOrderStage.adding);
      expect(barPrimaryLabel(tester), r'Adding $6.00 to Dollars');
      // Once in the steps, and on the bar (the busy button reads its step).
      expect(
          find.descendant(
              of: find.byType(SlipFundingSteps),
              matching: find.text(r'Adding $6.00 to Dollars')),
          findsOneWidget);
      expect(barPrimaryText(r'Adding $6.00 to Dollars'), findsOneWidget);
      expect(barPrimaryBusy(tester), isTrue);
      expect(barPrimaryEnabled(tester), isFalse);
      expect(find.byType(SlipFundingSteps), findsOneWidget);
      expect(find.byKey(const ValueKey('slip-funding-step-active-0')),
          findsOneWidget);
      expect(find.text('Preparing your order'), findsOneWidget);
      expect(find.text(r'Opening $20.00 Long BTC'), findsOneWidget);
      expect(find.byKey(const ValueKey('slip-funding-slow')), findsNothing);
      // Never the old "moving to Investing" wording.
      expect(find.textContaining('Moving'), findsNothing);
    });

    testWidgets('taking longer than usual is said under the steps',
        (tester) async {
      await pumpAt(tester, FundedOrderStage.adding, slow: true);
      expect(find.text('Taking longer than expected. Hang tight, almost done.'), findsOneWidget);
    });

    testWidgets('preparing: the first step done, the second runs',
        (tester) async {
      await pumpAt(tester, FundedOrderStage.preparing);
      expect(barPrimaryLabel(tester), 'Preparing your order');
      expect(find.byKey(const ValueKey('slip-funding-step-done-0')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('slip-funding-step-active-1')),
          findsOneWidget);
    });

    testWidgets('placing: the order itself, at its fresh price',
        (tester) async {
      await pumpAt(tester, FundedOrderStage.placing);
      expect(barPrimaryLabel(tester), r'Opening $20.00 Long BTC');
      expect(find.byKey(const ValueKey('slip-funding-step-done-1')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('slip-funding-step-active-2')),
          findsOneWidget);
    });

    testWidgets('an old ready record adds no message above the order button',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_btcRecord(FundedOrderStage.ready)]);
      await _typeOnKeypad(tester, '20');
      expect(find.text(r'Your $6.00 is in Investments. Tap to place.'),
          findsNothing);
      expect(find.byKey(const ValueKey('slip-funding-ready')), findsNothing);
      expect(barPrimaryLabel(tester), startsWith('Long '));
      expect(barPrimaryEnabled(tester), isTrue);
      expect(find.byType(SlipFundingSteps), findsNothing);
    });

    testWidgets('another market\'s run shows no steps here',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_btcRecord(FundedOrderStage.adding, marketKey: 'ETH')]);
      expect(find.byType(SlipFundingSteps), findsNothing);
    });
  });

  group('every funded order shows its steps, whatever funds it', () {
    RubberBandProgressState band(WidgetTester tester) =>
        tester.state<RubberBandProgressState>(
            find.byKey(const ValueKey('order-slip-funded-progress')));

    testWidgets('from Dollars: the move, then the order, one busy button',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_fundedOrder(FundedOrderStage.preparing)]);
      expect(barPrimaryLabel(tester), 'Preparing your order');
      expect(barPrimaryBusy(tester), isTrue);
      expect(barPrimaryEnabled(tester), isFalse);
      // Said once in the steps; the bar, busy with no busy label of its
      // own, reads the same step (kute_shell_bar.dart), and a screen
      // reader still hears it on the ticket.
      expect(barPrimaryContext(tester).busyLabel, isNull);
      expect(
          find.descendant(
              of: find.byType(SlipFundingSteps),
              matching: find.text('Preparing your order')),
          findsOneWidget);
      expect(barPrimaryText('Preparing your order'), findsOneWidget);
      // The Semantics around the ticket's bar scope (the bar is the button).
      final said = tester.widget<Semantics>(find
          .ancestor(
              of: find.byType(KuteBarContextScope),
              matching: find.byType(Semantics))
          .first);
      expect(said.properties.label, 'Preparing your order');
      expect(said.properties.liveRegion, isTrue);
      expect(find.byKey(const ValueKey('slip-funding-step-active-0')),
          findsOneWidget);
      expect(find.text(r'Opening $20.00 Long BTC'), findsOneWidget);
      // No Bitcoin step without a Bitcoin leg.
      expect(find.textContaining('to Investments'), findsNothing);
      await _frames(tester, 20);
      expect(band(tester).stretch, greaterThan(0));
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('from the Predictions cash: then the order itself',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_fundedOrder(FundedOrderStage.placing)]);
      expect(barPrimaryLabel(tester), r'Opening $20.00 Long BTC');
      expect(find.byKey(const ValueKey('slip-funding-step-done-0')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('slip-funding-step-active-1')),
          findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'refused once the money landed: the ticket as it was, and that the '
        'money is in Investing, said once', (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [
            _fundedOrder(FundedOrderStage.failed,
                stoppedAt: FundedOrderStage.placing,
                moneyAt: FundedMoneyAt.venue,
                reason: 'placement',
                message: 'Order rejected.')
          ]);
      // The plain ticket comes back as it was: no journey, the stop said
      // once in the notice, the figures, Advanced and the keypad there.
      expect(find.byType(SlipFundingSteps), findsNothing);
      expect(
          find.text(r'Order rejected. Your $20.00 is in Investing. '
              'Tap to try again.'),
          findsOneWidget);
      expect(find.byType(HlTradeErrorNotice), findsOneWidget);
      expect(find.byKey(const ValueKey('order-slip-funded-stop')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('order-slip-size-tile')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
      expect(find.byType(AmountKeypad), findsOneWidget);
      expect(barPrimaryBusy(tester), isFalse);
      await _frames(tester, 20);
      expect(band(tester).stretch, 0);
      expect(band(tester).ticking, isFalse);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'while the money moves: the order on top, the '
        'journey under it; a stop mid second leg brings the typed ticket '
        'back', (tester) async {
      // Dollars hold what the record's first leg brought: the stop below
      // says the money is in Dollars, and the button promises the same
      // order again only while a tap can fund it (8 December 2026).
      await _pumpSlip(tester,
          venueUsd: 8, dollarsUsd: 20.06, rail: rail, funded: const []);
      await _typeOnKeypad(tester, '20');
      final funded = ProviderScope.containerOf(
              tester.element(find.byType(HlOrderSlipSheet)))
          .read(fundedOrdersProvider.notifier) as _Funded;
      funded.put([_secondLeg()]);
      await _frames(tester);
      // The top: the order as one big number, the whole order, its line
      // under it; the side and the figures fold away for the journey. No
      // second line of where the money comes from.
      expect(find.byKey(const ValueKey('slip-order-figure')), findsOneWidget);
      expect(find.text(r'$20.00'), findsOneWidget);
      expect(find.text('Long BTC · Market order'), findsOneWidget);
      expect(find.byType(MarketSideToggle), findsNothing);
      expect(find.byType(SlipFundingSteps), findsOneWidget);
      expect(find.textContaining(' + '), findsNothing);
      expect(find.byType(AmountKeypad), findsNothing);
      expect(find.byKey(const ValueKey('order-slip-size-tile')), findsNothing);
      expect(find.byKey(const ValueKey('slip-advanced-button')), findsNothing);

      // The second leg lands: the figure stays the order.
      funded.put([
        _secondLeg().copyWith(
            steps: MoneyStepGraph([
          for (final s in _secondLeg().steps.steps)
            s.id == 'leg:dollars:onward'
                ? s.copyWith(status: MoneyStepStatus.done)
                : s,
        ]))
      ]);
      await _frames(tester);
      expect(find.text(r'$20.00'), findsOneWidget);

      // Stopped mid second leg: the ticket comes back exactly as typed.
      funded.put([_secondLeg(stopped: true)]);
      await _frames(tester);
      expect(find.byKey(const ValueKey('slip-order-figure')), findsNothing);
      expect(find.byType(SlipFundingSteps), findsNothing);
      expect(
          tester
              .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
              .amountText,
          '20');
      expect(find.byKey(const ValueKey('order-slip-size-tile')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
      expect(find.byType(AmountKeypad), findsOneWidget);
      expect(find.byKey(const ValueKey('order-slip-funded-stop')),
          findsOneWidget);
      expect(find.textContaining('is in Dollars'), findsOneWidget);
      expect(find.byType(MarketSideToggle), findsOneWidget);
      // The button is the same order again, said so.
      expect(barPrimaryLabel(tester), startsWith('Try again · '));
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'a stopped order the wallet cannot fund again (no Dollars, no '
        'Bitcoin): the button is the plain one, never "Try again"',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 8, dollarsUsd: 0, rail: rail, funded: const []);
      await _typeOnKeypad(tester, '20');
      final funded = ProviderScope.containerOf(
              tester.element(find.byType(HlOrderSlipSheet)))
          .read(fundedOrdersProvider.notifier) as _Funded;
      funded.put([_secondLeg(stopped: true)]);
      await _frames(tester);
      expect(find.byKey(const ValueKey('order-slip-funded-stop')),
          findsOneWidget);
      expect(barPrimaryLabel(tester), r'Long $20.00');
      expect(find.textContaining('Try again'), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    for (final (width, scale, dark) in [
      (390.0, 1.0, false),
      (390.0, 1.0, true),
      (320.0, 1.5, false),
      (320.0, 1.5, true),
    ]) {
      final mode = '${dark ? 'dark' : 'light'}, $width pt, text x$scale';
      testWidgets(
          'the locked ticket\'s journey reads like the bet slip\'s: the stage '
          'over the step at work, nothing tiny, nothing cut ($mode)',
          (tester) async {
        await _pumpSlip(tester,
            venueUsd: 8,
            dollarsUsd: 0,
            rail: rail,
            funded: const [],
            dark: dark,
            width: width,
            textScale: scale);
        await _typeOnKeypad(tester, '20');
        (ProviderScope.containerOf(
                    tester.element(find.byType(HlOrderSlipSheet)))
                .read(fundedOrdersProvider.notifier) as _Funded)
            .put([_secondLeg()]);
        await _frames(tester, 16);
        final dir = Platform.environment['BET_SLIP_ON_COLOUR_RENDER'];
        if (dir != null) {
          await writeViewPng(tester,
              '$dir/investing_journey_${width.round()}_x${scale}_${dark ? 'dark' : 'light'}.png');
        }
        final title = find.byKey(const ValueKey('money-steps-title'));
        final detail = find.byKey(const ValueKey('money-steps-detail'));
        expect(
            find.descendant(of: title, matching: find.text('Preparing your order')),
            findsOneWidget);
        expect(
            find.descendant(
                of: detail, matching: find.text(r'Moving $12.00 from Dollars')),
            findsOneWidget);
        final style = tester
            .widget<RichText>(
                find.descendant(of: title, matching: find.byType(RichText)).last)
            .text
            .style!;
        expect(style.fontSize, greaterThanOrEqualTo(16.sp - 0.01));
        expect(style.fontWeight!.value, greaterThanOrEqualTo(600));
        final page = (dark ? AppColorsExtension.dark() : AppColorsExtension.light())
            .background;
        // Everything there at 4.5:1, or on the Long ticket's green (white
        // as ever) at all the full white gives: the sheet's own ink.
        final c = tester.element(find.byType(SlipJourney)).colors;
        final full = math.min(
            4.5, contrastRatio(c.textPrimary, c.background) - 0.01);
        expectInksRead(tester, find.byType(SlipJourney),
            page: page, text: full, reason: mode);
        for (final e in find
            .descendant(
                of: find.byType(SlipJourney), matching: find.byType(RichText))
            .evaluate()) {
          final p = e.renderObject! as RenderParagraph;
          var seen = 1.0;
          e.visitAncestorElements((a) {
            if (a.widget case Opacity(:final opacity)) seen *= opacity;
            return true;
          });
          if (seen < 0.05 || !p.hasSize || p.size.isEmpty) continue;
          final text = p.text.toPlainText();
          expect(p.text.style?.fontSize ?? 0, greaterThanOrEqualTo(13.sp - 0.01),
              reason: '$mode: "$text"');
        }
        for (final e in find
            .descendant(
                of: find.byType(HlOrderSlipSheet), matching: find.byType(RichText))
            .evaluate()) {
          final p = e.renderObject! as RenderParagraph;
          if (!p.attached || !p.hasSize || p.size.isEmpty) continue;
          expect(p.didExceedMaxLines, isFalse,
              reason: '$mode: "${p.text.toPlainText()}" cut');
          final r = MatrixUtils.transformRect(
              p.getTransformTo(null), Offset.zero & p.size);
          expect(r.right, lessThanOrEqualTo(width + 0.5),
              reason: '$mode: "${p.text.toPlainText()}"');
        }
        // No amounts under the stations, the order's line in the body size.
        expect(
            find.byWidgetPredicate((w) =>
                w.key is ValueKey<String> &&
                (w.key! as ValueKey<String>)
                    .value
                    .startsWith('money-steps-station-amount-')),
            findsNothing);
        expect(
            tester
                .widget<Text>(find.byKey(const ValueKey('slip-order-figure-line')))
                .style!
                .fontSize,
            greaterThanOrEqualTo(16.sp - 0.01));
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }

    testWidgets(
        'after a stop with the money in Investing: "Try again" is the same '
        'order on the money already there, nothing added or moved',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 500,
          dollarsUsd: 0,
          rail: rail,
          funded: [
            _fundedOrder(FundedOrderStage.failed,
                stoppedAt: FundedOrderStage.placing,
                moneyAt: FundedMoneyAt.venue,
                reason: 'placement',
                message: 'Order rejected.')
          ]);
      // Nothing typed: the minimum order, again.
      expect(barPrimaryLabel(tester), 'Try again · Long minimum on BTC');
      expect(barPrimaryEnabled(tester), isTrue);
      expect(find.textContaining(RegExp(r'^Add \$')), findsNothing);
      expect(rail.deposits, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('closed mid-way and reopened: the current step',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_fundedOrder(FundedOrderStage.preparing)]);
      expect(find.byKey(const ValueKey('slip-funding-step-active-0')),
          findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await _pumpSlip(tester,
          venueUsd: 0,
          dollarsUsd: 100,
          rail: rail,
          funded: [_fundedOrder(FundedOrderStage.placing)]);
      expect(find.byKey(const ValueKey('slip-funding-step-active-1')),
          findsOneWidget);
      expect(barPrimaryLabel(tester), r'Opening $20.00 Long BTC');
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'an unfunded order (the Investing cash is there): the button is '
        'drawn up while it places',
        (tester) async {
      AffiliateService.debugSessionToken = 'test-session';
      final policy = runtimePolicyFixture();
      RuntimeCapabilitiesService.debugInstance = policy;
      addTearDown(() {
        RuntimeCapabilitiesService.debugInstance = null;
        AffiliateService.debugSessionToken = null;
      });
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester,
          venueUsd: 100, dollarsUsd: 0, rail: rail, withWallet: true);
      await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), startsWith('Long '));
      RubberBandProgressState placement() =>
          tester.state<RubberBandProgressState>(find.descendant(
              of: find.byKey(const ValueKey('order-slip-placement-band')),
              matching: find.byType(RubberBandProgress)));
      expect(placement().stretch, 0);
      expect(placement().ticking, isFalse);
      await tapBarPrimary(tester, settle: false);
      var pulled = 0.0;
      var low = double.infinity;
      var sawBusy = false;
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        // The ticket's own busy flag, through its bar scope: a sheet the
        // placement ends in (its answer) takes the bar for itself.
        final busy = tester
            .widget<KuteBarContextScope>(
                find.byType(KuteBarContextScope).first)
            .barContext
            .busy;
        sawBusy = sawBusy || busy;
        final s = placement().stretch;
        if (busy && s > pulled) pulled = s;
        if (!busy && sawBusy && s < low) low = s;
      }
      expect(sawBusy, isTrue);
      expect(pulled, greaterThan(0));
      expect(pulled, lessThanOrEqualTo(RubberBandProgress.defaultMaxStretch));
      // No funded steps for an order the cash already covers.
      expect(find.byType(SlipFundingSteps), findsNothing);
      // Never past rest on the way (the success and failure releases are
      // the button's own: slip_cta_rubber_band_test).
      expect(low, greaterThanOrEqualTo(-1e-9));
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
      // The harness has no venue: let its reads time out.
      await tester.pump(const Duration(minutes: 1));
    });
  });

  group('the "Add" door decides on the spending bitcoin at the tap', () {
    // The same decision and states as the bet slip
    // (bet_slip_deposit_door_loading_test): parity.
    late List<SlipFundingDecision> chains;
    late List<double> receives;
    late List<double?> doors;

    setUp(() {
      chains = [];
      receives = [];
      doors = [];
      debugStartSlipBitcoinChain = (venue, decision) async {
        expect(venue, OneBalanceVenue.investing);
        chains.add(decision);
      };
      debugShowSlipReceiveSheet = (venue, addUsd) async {
        receives.add(addUsd);
      };
      debugShowHlDollarsDeposit = (side, target) async {
        doors.add(target);
      };
      // The route keeps 0.5%.
      debugBitcoinLegEstimate = (sats) async => sats / 1e8 * 60000 * 0.995;
    });

    tearDown(() {
      debugStartSlipBitcoinChain = null;
      debugShowSlipReceiveSheet = null;
      debugBitcoinLegEstimate = null;
      debugFreshSpendingBitcoin = null;
    });

    testWidgets(
        'a first tap while the bitcoin is still loading waits, busy, then '
        'runs the chain once it is read: no sheet', (tester) async {
      final fresh = Completer<SpendingBitcoin?>();
      debugFreshSpendingBitcoin = () => fresh.future;
      await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 5, rail: rail);
      await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), r'Long $20.00');

      await tapBarPrimary(tester, settle: false);
      await _frames(tester, 3);
      // The balance is still being read: the door's own busy state, never
      // a sheet.
      expect(barPrimaryBusy(tester), isTrue);
      expect(barPrimaryLabel(tester), 'Calculating…');
      expect(barPrimaryEnabled(tester), isFalse);
      expect(chains, isEmpty);
      expect(receives, isEmpty);
      expect(doors, isEmpty);

      fresh.complete((sats: 100000, usdPerBtc: 60000.0));
      await _frames(tester, 3);
      expect(chains, hasLength(1));
      expect(chains.single.route, SlipFundingRoute.bitcoin);
      expect(chains.single.addUsd, 16.68);
      expect(chains.single.plan!.targetUsd, 16.68);
      expect(chains.single.plan!.maxSats, lessThanOrEqualTo(100000));
      expect(receives, isEmpty);
      expect(doors, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        "bitcoin short of X once the route's spread is counted: the "
        'Investments Receive sheet for X, never the chain or the Move sheet',
        (tester) async {
      // $16.68 of bitcoin for an X of $16.68: the route keeps 0.5%.
      debugFreshSpendingBitcoin = () async =>
          (sats: (16.68 / 60000 * 1e8).round(), usdPerBtc: 60000.0);
      await _pumpSlip(tester, venueUsd: 0, dollarsUsd: 5, rail: rail);
      await _typeOnKeypad(tester, '20');
      await tapBarPrimary(tester, settle: false);
      await _frames(tester, 3);
      expect(receives, [16.68]);
      expect(chains, isEmpty);
      expect(doors, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets(
      'Available is the whole wallet as Max writes it, and Max fills an '
      'order the ticket funds itself', (tester) async {
    String? line() => tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .trailingCaption;
    double available() {
      expect(line(), startsWith(r'Available $'));
      return double.parse(line()!.substring(r'Available $'.length));
    }

    // $0.49 of Investing cash and $8.10 in Dollars (the founder's case:
    // the ticket read "Available $0.49"). The line is the order the whole
    // wallet funds, after the move's and the order's costs (founder, 8
    // December 2026): never the $8.59 sum, which no order can be.
    await _pumpSlip(tester, venueUsd: 0.49, dollarsUsd: 8.10, rail: rail);
    expect(available(), greaterThan(5));
    expect(available(), lessThan(8.59));
    expect(find.textContaining(r'Available $0.49'), findsNothing);
    // The minimum stays, on its own line.
    expect(find.textContaining('Minimum'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());

    // Enough in Dollars to clear the venue minimum: Max is an order past
    // the $0.49 here that the move from Dollars covers, so the button is
    // the order, never "Add".
    await _pumpSlip(tester, venueUsd: 0.49, dollarsUsd: 30, rail: rail);
    final shown = available();
    await tester.tap(find.text('Max'));
    await _frames(tester, 15);
    expect(barPrimaryLabel(tester), startsWith('Long '));
    expect(barPrimaryEnabled(tester), isTrue);
    expect(find.textContaining(RegExp(r'^Add \$[^ ]+ · ')), findsNothing);
    // Most of the $30.49, less the move's and the order's costs.
    final margin = double.parse(barPrimaryLabel(tester).split(r'$').last);
    expect(margin, greaterThan(25));
    expect(margin, lessThan(30.49));
    // The line said exactly that, and still does.
    expect(shown, margin);
    expect(available(), margin);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  group('Max choice (founder, 1 December 2026)', () {
    double barMargin(WidgetTester tester) =>
        double.parse(barPrimaryLabel(tester).split(r'$').last);

    double rowUsd(WidgetTester tester, String choice) {
      final row = find.byKey(ValueKey('max-choice-$choice'));
      final text = tester
          .widgetList<Text>(
              find.descendant(of: row, matching: find.byType(Text)))
          .map((t) => t.data ?? '')
          .lastWhere((t) => t.startsWith(r'$'));
      return double.parse(text.substring(1).replaceAll(',', ''));
    }

    testWidgets(
        'with Bitcoin, Max asks: Dollars fills what Dollars fund, no Bitcoin',
        (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0.49, dollarsUsd: 30, bitcoinUsd: 50, rail: rail);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsOneWidget);
      expect(find.text('Dollars'), findsOneWidget);
      expect(find.text('Dollars and Bitcoin'), findsOneWidget);
      expect(find.text('Your Bitcoin is swapped to dollars for this order.'),
          findsOneWidget);
      final dollars = rowUsd(tester, 'dollars');
      final wallet = rowUsd(tester, 'wallet');
      expect(dollars, greaterThan(20));
      expect(dollars, lessThan(30.49));
      expect(wallet, greaterThan(dollars + 40));
      expect(events.where((e) => e.$1 == 'max_choice_shown'), hasLength(1));
      await tester.tap(find.byKey(const ValueKey('max-choice-dollars')));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(barPrimaryLabel(tester), startsWith('Long '));
      expect(barMargin(tester), closeTo(dollars, 0.001));
      // The order the Dollars figure stands for is a plain move from
      // Dollars: no "Add", no Bitcoin leg shown.
      expect(find.textContaining(RegExp(r'^Add \$[^ ]+ · ')), findsNothing);
      final picked =
          events.singleWhere((e) => e.$1 == 'max_choice_selected').$2!;
      expect(picked['venue'], 'investing');
      expect(picked['choice'], 'dollars');
      expect(picked['amount_usd'], closeTo(dollars, 0.001));
      // Max's own event as before.
      expect(events.where((e) => e.$1 == 'order_slip_available_tapped'),
          hasLength(1));
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('Dollars and Bitcoin fills the whole wallet', (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0.49, dollarsUsd: 30, bitcoinUsd: 50, rail: rail);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      final wallet = rowUsd(tester, 'wallet');
      await tester.tap(find.byKey(const ValueKey('max-choice-wallet')));
      await _frames(tester, 10);
      expect(barMargin(tester), closeTo(wallet, 0.001));
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('no Bitcoin: Max fills at once, no sheet', (tester) async {
      await _pumpSlip(tester, venueUsd: 0.49, dollarsUsd: 30, rail: rail);
      await tester.tap(find.text('Max'));
      await _frames(tester, 10);
      expect(find.text('Use maximum'), findsNothing);
      expect(barMargin(tester), greaterThan(25));
      expect(events.where((e) => e.$1 == 'max_choice_shown'), isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'Bitcoin not known yet: its row loads and cannot be picked; '
        'dismissing writes nothing', (tester) async {
      await _pumpSlip(tester,
          venueUsd: 0.49, dollarsUsd: 30, bitcoinKnown: false, rail: rail);
      await tester.tap(find.text('Max'));
      await _frames(tester, 6);
      final walletRow = find.byKey(const ValueKey('max-choice-wallet'));
      expect(find.descendant(of: walletRow, matching: find.byType(SkeletonBar)),
          findsOneWidget);
      await tester.tap(walletRow);
      await _frames(tester, 4);
      expect(find.text('Use maximum'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await _frames(tester, 6);
      expect(find.text('Use maximum'), findsNothing);
      expect(events.where((e) => e.$1 == 'max_choice_dismissed'),
          hasLength(1));
      expect(events.where((e) => e.$1 == 'order_slip_available_tapped'),
          isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'Max is the whole wallet even when the Investing cash covers the '
        'amount typed (it used to be the Investing cash alone)',
        (tester) async {
      await _pumpSlip(tester, venueUsd: 100, dollarsUsd: 60, rail: rail);
      await _typeOnKeypad(tester, '20');
      await tester.tap(find.text('Max'));
      await _frames(tester, 10);
      expect(barMargin(tester), greaterThan(140));
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
