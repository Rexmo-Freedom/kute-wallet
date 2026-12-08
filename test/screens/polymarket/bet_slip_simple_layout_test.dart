import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/kute_dog_scenes.dart' show KuteDogGlance;
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/ledger/ledger_pm_buying_power_provider.dart';
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_open_orders_provider.dart';
import 'package:kute/providers/pending_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_bet_controller.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/services/polymarket/placement_waits.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceProvider;
import 'package:kute/services/one_balance/predictions_venue_funder.dart'
    show PredictionsVenueFunder;
import 'package:kute/services/polymarket/polymarket_fee_terms.dart';
import 'package:kute/services/polymarket_clob_websocket.dart'
    show PolymarketBookMessage, PolymarketLiveBooks;
import 'package:kute/screens/polymarket/components/bet_slip_sheet.dart';
import 'package:kute/screens/polymarket/components/slip_chrome.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/capability_block_note.dart';
import 'package:kute/screens/shared/polymarket_fee_summary.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_swap_orders.dart';
import '../../helpers/runtime_policy_fixture.dart';
import '../../helpers/shell_bar_harness.dart';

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

class _Trading extends PolymarketTradingNotifier {
  _Trading(this.balance);
  final double balance;
  @override
  Future<PolymarketTradingState> build() async =>
      PolymarketTradingState(usdcBalance: balance);
}

/// A first prediction whose one-time account setup does not finish:
/// [prepareIntent] (setup, then the price read) fails like the real one.
class _SetupController extends PolymarketBetController {
  _SetupController(super.ref, this.error);
  final Object error;
  var prepares = 0;
  @override
  Future<PendingBetIntent> prepareIntent(PendingBetIntent intent,
      {bool requireFreshCollateral = false}) async {
    prepares++;
    throw error;
  }
}

/// Records the stake each placement reaches the price read with, then
/// stops it there, before anything is approved or signed.
class _RecordingController extends PolymarketBetController {
  _RecordingController(super.ref);
  final amounts = <double>[];
  @override
  Future<PendingBetIntent> prepareIntent(PendingBetIntent intent,
      {bool requireFreshCollateral = false}) async {
    amounts.add(intent.amount);
    throw StateError('stopped by the test');
  }
}

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(100)}));
  @override
  Future<void> updateRates() async {}
}

Future<void> _pumpSlip(WidgetTester tester,
    {double balance = 100,
    double width = 390,
    double height = 844,
    double keyboard = 0,
    String question = 'Will it rain?',
    List<Order> orders = const [],
    List<PolymarketOutcome> outcomes = const [
      PolymarketOutcome(name: 'Yes', price: 0.5),
      PolymarketOutcome(name: 'No', price: 0.5),
    ],
    PolymarketFeeTerms? feeTerms,
    FakeSwapOrders? swaps,
    List<Override> extraOverrides = const [],
    String? sideLabelPos,
    String? sideLabelNeg,
    String fontFamily = 'Inter',
    // Most tests here are about a $10 bet, so they open with one carried
    // in; null opens empty like a plain tap does.
    double? initialAmountUsd = 10,
    String? ledgerWalletId,
    // One balance: the spending account's Dollars. Zero, so a short bet
    // shows the Dollars door (still named after the bet) like the old
    // deposit door did; a balance that covers the move shows the bet.
    double dollars = 0,
    bool settle = true}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetViewInsets);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      settingsProvider.overrideWith((ref) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: '',
            reviewDone: true,
          ))),
      polymarketTradingProvider.overrideWith(() => _Trading(balance)),
      swapOrdersProvider.overrideWith((ref) => swaps ?? FakeSwapOrders()),
      livePriceProvider.overrideWith(_Prices.new),
      polymarketOpenOrdersProvider.overrideWith((ref) => Stream.value(orders)),
      aiEnabledProvider.overrideWith((ref) async => false),
      usdBalanceProvider.overrideWithValue(dollars),
      // A fee figure (the venue's, the move's) formats through the app's
      // rates, whose real notifier opens Hive.
      currencyProvider.overrideWith((ref) => _Currency()),
      if (feeTerms != null)
        polymarketFeeTermsProvider.overrideWith((ref, _) async => feeTerms),
      ...extraOverrides,
    ],
    // The bar over the slip is the slip's button (shell_bar_harness.dart).
    child: shellBarApp(
      fontFamily: fontFamily,
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Align(
          alignment: Alignment.bottomCenter,
          child: BetSlipSheet(
              marketQuestion: question,
              outcomes: outcomes,
              sideLabelPos: sideLabelPos,
              sideLabelNeg: sideLabelNeg,
              initialAmountUsd: initialAmountUsd,
              ledgerWalletId: ledgerWalletId),
        ),
      ),
    ),
  ));
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    // "Deposit incoming" spins until the money lands: pump, never settle.
    await tester.pump(const Duration(milliseconds: 500));
  }
}

/// The compact slip has no TextField: the amount is typed on its own
/// pinned keypad so the OS keyboard never covers the ticket. Clears the
/// figure with backspace, then types [amount] key by key.
Future<void> _typeOnKeypad(WidgetTester tester, String amount) async {
  final pad = find.byType(AmountKeypad);
  final backspace =
      find.descendant(of: pad, matching: find.byIcon(Icons.backspace_rounded));
  // One frame per key, as a finger would: the keypad edits the value it
  // was last built with.
  for (var i = 0; i < 8; i++) {
    await tester.tap(backspace);
    await tester.pump();
  }
  for (final key in amount.split('')) {
    await tester.tap(find.descendant(of: pad, matching: find.text(key)));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

/// Advanced opens only while `trading.advanced` is allowed, and with no
/// readable policy it is withheld. The tests that open it read a policy
/// that allows everything, released in the body (before the pending-timer
/// check) by [_release].
Future<RuntimeCapabilitiesService> _allowEverything() async {
  AffiliateService.debugSessionToken = 'test-session';
  final policy = runtimePolicyFixture();
  RuntimeCapabilitiesService.debugInstance = policy;
  expect(await policy.refresh(), isTrue);
  return policy;
}

Future<void> _release(
    WidgetTester tester, RuntimeCapabilitiesService policy) async {
  await tester.pumpWidget(const SizedBox.shrink());
  policy.dispose();
  RuntimeCapabilitiesService.debugInstance = null;
  AffiliateService.debugSessionToken = null;
}


/// Advanced is the pill on the amount's row, right of Max when Max shows,
/// reading "Advanced" with its sliders; the header has none.
void _expectAdvancedBesideMax(WidgetTester tester) {
  final button = find.byKey(const ValueKey('slip-advanced-button'));
  expect(find.descendant(of: find.byType(BigAmountDisplay), matching: button),
      findsOneWidget);
  expect(find.descendant(of: button, matching: find.text('Advanced')),
      findsOneWidget);
  expect(find.descendant(of: button, matching: find.byIcon(Icons.tune_rounded)),
      findsOneWidget);
  final max = find.byType(AmountMaxChip);
  if (max.evaluate().isNotEmpty) {
    final maxRect = tester.getRect(max);
    final pillRect = tester.getRect(button);
    expect(pillRect.left, greaterThan(maxRect.right));
    expect((pillRect.center.dy - maxRect.center.dy).abs(), lessThan(1));
    expect(pillRect.height, closeTo(maxRect.height, 1));
  }
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    // The short slip reads the venue's estimate for its "Move fee" row:
    // a route keeping nothing, answered at once, never the network.
    PredictionsVenueFunder.debugRouteShare = (_) async => 0;
  });
  tearDown(() => PredictionsVenueFunder.debugRouteShare = null);

  testWidgets(
      'the slip is the moment of decision: no Sal button, even with '
      'Sal on', (tester) async {
    await _pumpSlip(tester, extraOverrides: [
      aiEnabledProvider.overrideWith((ref) async => true),
    ]);
    expect(find.text('Will it rain?'), findsWidgets);
    expect(find.byType(KuteDogGlance), findsNothing);
    expect(find.bySemanticsLabel('Ask Sal'), findsNothing);
    // Advanced is a pill on the amount's row, right of Max; the default
    // settings show no chip and no dot.
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
    _expectAdvancedBesideMax(tester);
    expect(find.byKey(const ValueKey('slip-advanced-chip')), findsNothing);
    expect(find.byKey(const ValueKey('slip-advanced-dot')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('simple slip keeps selection, amount, payout and fees visible',
      (tester) async {
    await _pumpSlip(tester);
    expect(find.text('Payout if you win'), findsOneWidget);
    // What Max would write under the figure (founder, 8 December 2026):
    // the stake $100 of cash funds once the venue's fee is counted, not
    // the cash itself. A stake is typed, so no minimum.
    final max = PolymarketFeeTerms.worstCase
        .maxNotionalFor(100, 0.5, reserve: 0.01);
    expect(max, lessThan(100));
    expect(find.text('Available \$${max.toStringAsFixed(2)}'), findsOneWidget);
    expect(find.text(r'Available $100.00'), findsNothing);
    expect(find.text(r'Minimum $1.00'), findsNothing);
    expect(find.text('Limit'), findsNothing);
    expect(find.text('Estimated shares'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('NO'));
    await _typeOnKeypad(tester, '20');
    expect(find.text(r'$20'), findsOneWidget);
    expect(find.text(r'Place $20.00 on No'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  // Founder, 12 November 2026, on 2.2.0 (110): "Payout if you win $4.83"
  // on a $4.83 bet. A side over 95c capped at 99.9c by the slippage paid
  // the stake back, whatever the odds.
  testWidgets(
      'the payout is what the stake buys at the side\'s price, never at the '
      'slippage cap: a 97c side pays more than the stake', (tester) async {
    await _pumpSlip(tester, outcomes: const [
      PolymarketOutcome(name: 'Yes', price: 0.97),
      PolymarketOutcome(name: 'No', price: 0.03),
    ]);
    final payout = find.byKey(const ValueKey('bet-slip-payout-tile'));
    // $10 at 97c: 10.30 shares, $1 each if it wins (at the 99.9c cap it
    // read $10.01).
    expect(find.descendant(of: payout, matching: find.text(r'$10.30')),
        findsOneWidget);
    expect(find.descendant(of: payout, matching: find.text(r'$10.01')),
        findsNothing);
    // At 50c the stake doubles, as the odds say.
    await _pumpSlip(tester);
    expect(find.descendant(of: payout, matching: find.text(r'$20.00')),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Advanced opens a full page and Back keeps the side and amount',
      (tester) async {
    final policy = await _allowEverything();
    await _pumpSlip(tester);
    await tester.tap(find.text('NO'));
    await _typeOnKeypad(tester, '20');
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Advanced prediction'), findsOneWidget);
    expect(tester.getSize(find.byType(Scaffold).last).height, 844);
    // The advanced field edits the same draft the keypad typed into.
    final advancedController =
        tester.widget<TextField>(find.byType(TextField)).controller;
    expect(advancedController!.text, '20');
    expect(find.text(r'Place $20.00 on No'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '35');
    await tester.ensureVisible(find.text('Limit'));
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byIcon(Icons.add_rounded));
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    // The order's rows are the page's summary card, in place (the
    // Advanced redesign: no Details sheet).
    await tester
        .ensureVisible(find.byKey(const ValueKey('bet-slip-advanced-summary')));
    expect(find.text('Until canceled'), findsOneWidget);
    expect(find.textContaining(r'Place $35.00 limit at'), findsOneWidget);
    await tester.tap(find.byType(KuteBackButton));
    await tester.pumpAndSettle();
    // Side and amount survive Back; the limit set on Advanced does not.
    // The plain slip is always a plain market prediction (5c4c007c).
    expect(find.text('Advanced prediction'), findsNothing);
    expect(find.text('Estimated shares'), findsNothing);
    expect(find.text(r'$35'), findsOneWidget);
    expect(advancedController.text, '35');
    expect(find.text(r'Place $35.00 on No'), findsOneWidget);
    expect(find.textContaining('limit at'), findsNothing);
    expect(find.textContaining('Limit · '), findsNothing);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Until canceled'), findsNothing);
    expect(find.text(r'Place $35.00 on No'), findsOneWidget);
    await tester.tap(find.byType(KuteBackButton));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets('system Back from Advanced preserves side and edited amount',
      (tester) async {
    final policy = await _allowEverything();
    await _pumpSlip(tester);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('NO'));
    await tester.enterText(find.byType(TextField), '25');
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Advanced prediction'), findsNothing);
    expect(find.text(r'$25'), findsOneWidget);
    expect(find.text(r'Place $25.00 on No'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets('empty Predictions balance offers deposit directly',
      (tester) async {
    await _pumpSlip(tester, balance: 0);
    expect(find.textContaining(RegExp(r'^Place \$[^ ]+ on ')), findsOneWidget);
    expect(find.text('Max'), findsNothing);
    expect(find.text('Enter an amount'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  group('a deposit into Predictions on its way', () {
    Finder incoming() =>
        find.byKey(const ValueKey('bet-slip-deposit-incoming'));
    Finder door() => find.byKey(const ValueKey('bet-slip-deposit-door'));

    testWidgets('says Deposit incoming instead of offering a second deposit',
        (tester) async {
      final policy = await _allowEverything();
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'POLYGON', usd: 20),
      ]);
      await _pumpSlip(tester, balance: 0, swaps: swaps, settle: false);
      expect(incoming(), findsOneWidget);
      expect(door(), findsNothing);
      final cta = tester.widget<PolySlipCta>(incoming());
      expect(cta.enabled, isFalse);
      expect(cta.label, r'Deposit incoming · $20.00');
      expect(
          find.text(
              'Your money is on its way. This button unlocks when it lands.'),
          findsNothing);
      expect(find.text('Add more'), findsNothing);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });

    testWidgets('a deposit into Investing is not this slip\'s', (tester) async {
      final policy = await _allowEverything();
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'HYPERCORE', usd: 20),
      ]);
      await _pumpSlip(tester, balance: 0, swaps: swaps);
      expect(incoming(), findsNothing);
      expect(door(), findsOneWidget);
      await _release(tester, policy);
    });

    testWidgets('a smaller deposit on its way offers Add more', (tester) async {
      final policy = await _allowEverything();
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'POLYGON', usd: 2),
      ]);
      await _pumpSlip(tester, balance: 0, swaps: swaps, settle: false);
      expect(incoming(), findsOneWidget);
      expect(
          find.byKey(const ValueKey('slip-deposit-add-more')), findsOneWidget);
      await _release(tester, policy);
    });

    testWidgets('landed: stays incoming while the balance catches up',
        (tester) async {
      final policy = await _allowEverything();
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'POLYGON', usd: 20),
      ]);
      await _pumpSlip(tester, balance: 0, swaps: swaps, settle: false);
      swaps.set([
        poolDepositRow(
            id: 'ord_1', network: 'POLYGON', usd: 20, status: 'success'),
      ]);
      await tester.pump(const Duration(milliseconds: 500));
      expect(incoming(), findsOneWidget);
      expect(door(), findsNothing);
      await _release(tester, policy);
    });

    testWidgets('failed: the deposit button comes back with a note',
        (tester) async {
      final policy = await _allowEverything();
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'POLYGON', usd: 20),
      ]);
      await _pumpSlip(tester, balance: 0, swaps: swaps, settle: false);
      swaps.set([
        poolDepositRow(
            id: 'ord_1', network: 'POLYGON', usd: 20, status: 'refunded'),
      ]);
      await tester.pumpAndSettle();
      expect(incoming(), findsNothing);
      expect(door(), findsOneWidget);
      expect(
          find.text("Your deposit didn't go through. You can deposit again."),
          findsOneWidget);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });
  });

  group('with polymarket.deposit withheld', () {
    // Mutable, so a refresh can flip the admin switch mid-test.
    final blocked = <String>{};
    late RuntimeCapabilitiesService policy;
    setUp(() {
      AffiliateService.debugSessionToken = 'test-session';
      blocked
        ..clear()
        ..add('polymarket.deposit');
      policy = runtimePolicyFixture(blocked: blocked);
      RuntimeCapabilitiesService.debugInstance = policy;
    });
    tearDown(() {
      RuntimeCapabilitiesService.debugInstance = null;
      AffiliateService.debugSessionToken = null;
    });

    PolySlipCta door(WidgetTester tester) => tester.widget<PolySlipCta>(
        find.byKey(const ValueKey('bet-slip-deposit-door')));

    testWidgets('insufficient balance: the door is disabled and says why',
        (tester) async {
      expect(await policy.refresh(), isTrue);
      // $5 cannot cover the $10 default stake.
      await _pumpSlip(tester, balance: 5);
      expect(door(tester).label, r'Place $10.00 on Yes');
      expect(door(tester).enabled, isFalse);
      expect(find.text('This feature is currently unavailable in Kute.'),
          findsOneWidget);
      // A tap on the shut door opens nothing and places nothing.
      await tester.tap(find.byKey(const ValueKey('bet-slip-deposit-door')));
      await tester.pumpAndSettle();
      expect(find.byType(BetSlipSheet), findsOneWidget);
      expect(door(tester).enabled, isFalse);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
    });

    testWidgets('the door follows the admin switch live', (tester) async {
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester, balance: 0);
      expect(door(tester).enabled, isFalse);
      blocked.clear();
      expect(await policy.refresh(), isTrue);
      await tester.pumpAndSettle();
      expect(door(tester).enabled, isTrue);
      expect(find.text('This feature is currently unavailable in Kute.'),
          findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
    });

    testWidgets('a funded bet is untouched by the deposit switch',
        (tester) async {
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester);
      expect(find.byKey(const ValueKey('bet-slip-deposit-door')), findsNothing);
      expect(find.text(r'Place $10.00 on Yes'), findsOneWidget);
      expect(find.text('This feature is currently unavailable in Kute.'),
          findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
    });
  });

  group('with polymarket.trade withheld', () {
    late RuntimeCapabilitiesService policy;
    setUp(() {
      AffiliateService.debugSessionToken = 'test-session';
      policy = runtimePolicyFixture(blocked: {'polymarket.trade'});
      RuntimeCapabilitiesService.debugInstance = policy;
    });
    tearDown(() {
      RuntimeCapabilitiesService.debugInstance = null;
      AffiliateService.debugSessionToken = null;
    });

    testWidgets(
        'the market stays on screen; Place is disabled with the reason '
        'above it', (tester) async {
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester);
      // No wall: the question, the payout and the amount are all still
      // there to read.
      expect(find.text('Will it rain?'), findsOneWidget);
      expect(find.text('Payout if you win'), findsOneWidget);
      expect(find.text('Predictions unavailable here'), findsNothing);
      // The bar is the slip's button: it reads the stake and is disabled.
      expect(barPrimaryLabel(tester), r'Place $10.00 on Yes');
      expect(barPrimaryEnabled(tester), isFalse);
      final note = find.byType(CapabilityBlockNote);
      expect(note, findsOneWidget);
      expect(
          find.descendant(
              of: note,
              matching:
                  find.text('This feature is currently unavailable in Kute.')),
          findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
    });

    testWidgets('a short balance does not offer a deposit for a dead bet',
        (tester) async {
      expect(await policy.refresh(), isTrue);
      await _pumpSlip(tester, balance: 0);
      final door = tester.widget<PolySlipCta>(
          find.byKey(const ValueKey('bet-slip-deposit-door')));
      expect(door.enabled, isFalse);
      expect(find.byType(CapabilityBlockNote), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      policy.dispose();
    });
  });

  testWidgets('Max excludes the unfilled portion of resting buy orders',
      (tester) async {
    final policy = await _allowEverything();
    await _pumpSlip(tester, orders: const [
      Order(
          id: 'buy',
          market: 'm',
          assetId: 'a',
          owner: 'o',
          side: 'BUY',
          price: '0.5',
          originalSize: '100',
          sizeMatched: '20',
          outcome: 'Yes'),
      Order(
          id: 'sell',
          market: 'm',
          assetId: 'a',
          owner: 'o',
          side: 'SELL',
          price: '0.5',
          originalSize: '100',
          sizeMatched: '0',
          outcome: 'Yes'),
    ]);
    // 100 cash less the unfilled 80 shares of the resting buy at 50c is
    // what Max works on; with a stake typed no minimum line shows.
    expect(find.text(r'Minimum $1.00'), findsNothing);
    // Max beside the figure stakes all of it: the largest stake
    // whose stake plus worst-case venue fees, plus the market buy's
    // rounding cent, still fits the $60. The fee is sized at the side's
    // live price (50c), not the slippage-raised order price (52.5c): a
    // buy's fee per dollar is larger at the lower price, which is where
    // the placement check sizes it, so a Max sized at 52.5c was refused.
    await tester.tap(find.byType(AmountMaxChip));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    final staked = double.parse(
        tester.widget<TextField>(find.byType(TextField)).controller!.text);
    const terms = PolymarketFeeTerms.worstCase;
    expect(staked, terms.maxNotionalFor(60, 0.5, reserve: 0.01));
    expect(terms.allInCost(staked, 0.5) + 0.01, lessThanOrEqualTo(60));
    expect(staked, lessThan(terms.maxNotionalFor(60, 0.525)));
    expect(staked, greaterThan(50));
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets(
      'one small Max beside the figure; available and minimum under it, '
      'the minimum red while the stake is under it', (tester) async {
    final policy = await _allowEverything();
    // Opened empty: the minimum shows until a stake is typed.
    await _pumpSlip(tester, balance: 60, initialAmountUsd: null);
    String typed() => tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .amountText;
    final hero = find.byType(BigAmountDisplay);
    Finder infoLine() =>
        find.descendant(of: hero, matching: find.textContaining('Minimum '));
    TextSpan minimumSpan() =>
        (tester.widget<Text>(infoLine()).textSpan! as TextSpan)
            .children!
            .cast<TextSpan>()
            .singleWhere((s) => s.text!.startsWith('Minimum '));
    final errorInk =
        Theme.of(tester.element(hero)).extension<AppColorsExtension>()!.error;
    bool placeEnabled() =>
        tester.widget<PolySlipCta>(find.byType(PolySlipCta)).enabled;

    // No Min, no full-width chip row: one Max, on the figure's row.
    expect(find.byType(AmountQuickChips), findsNothing);
    expect(find.text('Min'), findsNothing);
    final max = find.descendant(of: hero, matching: find.byType(AmountMaxChip));
    expect(max, findsOneWidget);
    final figure = tester
        .getRect(find.descendant(of: hero, matching: find.byType(FittedBox)));
    expect(tester.getRect(max).center.dy, closeTo(figure.center.dy, 1));
    // One quiet line: the market's minimum, no available figure.
    expect(tester.widget<Text>(infoLine()).textSpan!.toPlainText(),
        r'Minimum $1.00');
    expect(minimumSpan().style?.color, isNot(errorInk));

    await _typeOnKeypad(tester, '0.5');
    expect(minimumSpan().style?.color, errorInk);
    // Said once, on that line: nothing small above the keypad.
    expect(find.textContaining('Minimum is'), findsNothing);
    // ...and on the button, which now fills it instead of sitting dead.
    expect(find.textContaining('Minimum '), findsNWidgets(2));
    expect(tester.widget<PolySlipCta>(find.byType(PolySlipCta)).label,
        r'Minimum $1.00');
    expect(placeEnabled(), isTrue);

    final available = tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .trailingCaption;
    await tester.tap(find.bySemanticsLabel('Use maximum'));
    await tester.pumpAndSettle();
    const terms = PolymarketFeeTerms.worstCase;
    final fundable = terms.maxNotionalFor(60, 0.5, reserve: 0.01);
    expect(double.parse(typed()), fundable);
    // The line beside it is that figure, before the tap and after.
    expect(available, 'Available \$${fundable.toStringAsFixed(2)}');
    expect(
        tester
            .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
            .trailingCaption,
        available);
    // A stake over the minimum: just the figure, no minimum line.
    expect(infoLine(), findsNothing);
    expect(placeEnabled(), isTrue);
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets(
      'estimated fee uses the live curve and Kute rate at the live price, '
      'not the slippage cap', (tester) async {
    // A live read: a 3% curve and Kute's 20 bps taker rate.
    const terms = PolymarketFeeTerms(
        rate: 0.03, exponent: 1, builderTakerBps: 20, builderMakerBps: 0);
    await _pumpSlip(tester, feeTerms: terms, outcomes: const [
      PolymarketOutcome(name: 'Yes', price: 0.5, tokenId: 'yes-token'),
      PolymarketOutcome(name: 'No', price: 0.5, tokenId: 'no-token'),
    ]);
    await _typeOnKeypad(tester, '20');

    // $20 at the 50c live price is 40 shares: 40 × 0.03 × 0.5 × 0.5 =
    // $0.30 to Polymarket plus 20 bps of $20 = $0.04 to Kute. Priced at
    // the 52.5c slippage cap it read $0.33, short of what the venue takes.
    final summary =
        tester.widget<PolymarketFeeSummary>(find.byType(PolymarketFeeSummary));
    expect(summary.price, 0.5);
    expect(summary.shares, 40);
    expect(terms.totalFee(summary.shares, summary.price), closeTo(0.34, 1e-9));
    expect(find.text('Estimated fee'), findsOneWidget);
    expect(find.text(r'$0.34'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'the fee never opens in place: a tap shows its breakdown in a sheet '
      'and the figures keep their height', (tester) async {
    const terms = PolymarketFeeTerms(
        rate: 0.03, exponent: 1, builderTakerBps: 20, builderMakerBps: 0);
    await _pumpSlip(tester, feeTerms: terms, outcomes: const [
      PolymarketOutcome(name: 'Yes', price: 0.5, tokenId: 'yes-token'),
      PolymarketOutcome(name: 'No', price: 0.5, tokenId: 'no-token'),
    ]);
    await _typeOnKeypad(tester, '20');
    final fee = find.byKey(const ValueKey('bet-slip-fee-tile'));
    final payout = find.byKey(const ValueKey('bet-slip-payout-tile'));
    final feeRect = tester.getRect(fee);
    final payoutRect = tester.getRect(payout);
    final keypad = tester.getRect(find.byType(AmountKeypad));
    // Two figures, no boxes and no line under them.
    expect(find.textContaining('profit'), findsNothing);
    expect(find.text('Polymarket fee'), findsNothing);

    await tester.tap(fee);
    await tester.pumpAndSettle();
    final sheet = find.byKey(const ValueKey('money-fee-breakdown-sheet'));
    expect(sheet, findsOneWidget);
    expect(find.descendant(of: fee, matching: find.text('Polymarket fee')),
        findsNothing);
    for (final part in ['Polymarket fee', 'Kute fee']) {
      final label = find.descendant(of: sheet, matching: find.text(part));
      expect(label, findsOneWidget);
      // One line: no taller than the one-word label beside it.
      expect(tester.getSize(label).height,
          tester.getSize(find.descendant(of: sheet, matching: find.text('Kute fee'))).height);
    }
    expect(tester.getRect(fee), feeRect);
    expect(tester.getRect(payout), payoutRect);
    expect(tester.getRect(find.byType(AmountKeypad)), keypad);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'small screen: the action is the bar, reachable over the keypad; the '
      'OS keyboard (which the compact slip never raises) hides the bar, '
      'and it comes back when the keyboard goes', (tester) async {
    await _pumpSlip(tester, width: 320, keyboard: 300);
    expect(tester.takeException(), isNull);
    // As the slip's button the bar RIDES ABOVE the keyboard (founder, 31
    // October 2026; kute_shell_bar.dart): up, its bottom above the keys.
    expect(barIsUp(tester), isTrue);
    expect(find.text(r'Place $10.00 on Yes'), findsOneWidget);
    expect(tester.getRect(find.text(r'Place $10.00 on Yes')).bottom,
        lessThanOrEqualTo(tester.view.physicalSize.height /
                tester.view.devicePixelRatio -
            300));
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(barIsUp(tester), isTrue);
    expect(barPrimaryLabel(tester), r'Place $10.00 on Yes');
    final action = tester.getRect(barPrimaryText(r'Place $10.00 on Yes'));
    expect(action.bottom, lessThanOrEqualTo(844));
    expect(action.top, greaterThan(0));
    expect(findBarPrimary().hitTestable(), findsOneWidget);
    final scroll = tester
        .widget<SingleChildScrollView>(find.byType(SingleChildScrollView));
    expect(scroll.physics, isA<ClampingScrollPhysics>());
  });
  for (final keyboard in [0.0, 300.0]) {
    testWidgets(
        'advanced funding action stays pinned under long content with keyboard \$keyboard',
        (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          balance: 0,
          width: 320,
          height: 700,
          question:
              'Will the city report more than one hundred millimeters of rainfall '
              'during the first full week of October, according to the official '
              'weather station, with the final report published before the end of the month?');
      await tester.ensureVisible(find.byKey(const ValueKey('slip-advanced-button')));
      await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
      await tester.pumpAndSettle();
      tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
      await tester.pumpAndSettle();
      final scroll =
          find.byKey(const ValueKey('prediction-advanced-form-scroll'));
      final action =
          barPrimaryTextContaining(RegExp(r'^Place \$[^ ]+ on '));
      final position = tester
          .state<ScrollableState>(find
              .descendant(of: scroll, matching: find.byType(Scrollable))
              .first)
          .position;
      // The long form scrolls; the action is the bar, outside it
      // (kute_shell_bar.dart), so it is reachable without scrolling. The
      // bar floats over the form, which pads its own end clear of it.
      expect(position.maxScrollExtent, greaterThan(0));
      expect(find.ancestor(of: action, matching: scroll), findsNothing);
      expect(position.pixels, 0);
      if (keyboard > 0) {
        // The slip's button rides above the keyboard (founder, 31
        // October 2026): up, and still up when the keys go.
        expect(barIsUp(tester), isTrue);
        tester.view.viewInsets = FakeViewPadding.zero;
        await tester.pumpAndSettle();
      }
      expect(barIsUp(tester), isTrue);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(700));
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });
  }

  testWidgets('advanced funding action rests at bottom when content fits',
      (tester) async {
    final policy = await _allowEverything();
    await _pumpSlip(tester, balance: 0, height: 1600);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    final scroll =
        find.byKey(const ValueKey('prediction-advanced-form-scroll'));
    final position = tester
        .state<ScrollableState>(find
            .descendant(of: scroll, matching: find.byType(Scrollable))
            .first)
        .position;
    expect(position.maxScrollExtent, 0);
    // The action is the bar, resting at the foot (its 2.h of air).
    expect(barPrimaryTextContaining(RegExp(r'^Place \$[^ ]+ on ')),
        findsOneWidget);
    expect(tester.getRect(findBarPrimary()).bottom,
        closeTo(1600 - 2 * 1600 / 932, 1));
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets(
      'trading.advanced withheld: Advanced stays, a tap opens the sheet only',
      (tester) async {
    AffiliateService.debugSessionToken = 'test-session';
    final policy = runtimePolicyFixture(blocked: {'trading.advanced'});
    RuntimeCapabilitiesService.debugInstance = policy;
    expect(await policy.refresh(), isTrue);
    await _pumpSlip(tester);
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    // The sheet's "Got it" is the bar (kute_bar_context.dart).
    expect(barPrimaryText('Got it'), findsOneWidget);
    expect(find.text('Advanced prediction'), findsNothing);
    await tester.tap(findBarPrimary());
    await tester.pumpAndSettle();
    expect(find.text('Advanced prediction'), findsNothing);
    expect(find.text(r'Place $10.00 on Yes'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _release(tester, policy);
  });

  testWidgets('no readable policy: Advanced opens the sheet, not the page',
      (tester) async {
    await _pumpSlip(tester);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    // The sheet's "Got it" is the bar (kute_bar_context.dart).
    expect(barPrimaryText('Got it'), findsOneWidget);
    expect(find.text('Advanced prediction'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  group('first prediction: the account setup does not finish', () {
    const outcomes = [
      PolymarketOutcome(name: 'Yes', price: 0.5, tokenId: '1'),
      PolymarketOutcome(name: 'No', price: 0.5, tokenId: '2'),
    ];
    for (final (timedOut, line) in [
      (
        true,
        'Your Predictions account is still being set up. This can take a '
            'minute. Try again shortly.'
      ),
      (
        false,
        'Your Predictions account could not finish setting up. Your money is '
            'safe. Try again.'
      ),
    ]) {
      testWidgets(
          '${timedOut ? 'still running' : 'failed'}: the slip says so with a '
          'Retry instead of the spinner just stopping', (tester) async {
        final policy = await _allowEverything();
        late _SetupController controller;
        await _pumpSlip(tester, outcomes: outcomes, extraOverrides: [
          polymarketBetControllerProvider.overrideWith((ref) => controller =
              _SetupController(
                  ref,
                  PolymarketSetupIncomplete(
                      timedOut: timedOut,
                      cause: timedOut ? null : StateError('busy')))),
        ]);
        await tester.tap(find.text(r'Place $10.00 on Yes'));
        await tester.pumpAndSettle();
        expect(controller.prepares, 1);
        // Before, the status went to failed but the slip showed nothing:
        // the spinner stopped and the button read "Place" again.
        expect(find.text('Could not place prediction'), findsOneWidget);
        expect(find.text(line), findsOneWidget);
        final retry = find.byKey(const ValueKey('bet-slip-retry'));
        expect(retry, findsOneWidget);
        // Retry runs the whole tap again (nothing was sent the first time).
        await tester.tap(retry);
        await tester.pumpAndSettle();
        expect(controller.prepares, 2);
        expect(find.text(line), findsOneWidget);
        expect(tester.takeException(), isNull);
        await _release(tester, policy);
      });
    }
  });

  group('under the minimum', () {
    PolySlipCta cta(WidgetTester tester) =>
        tester.widget<PolySlipCta>(find.byType(PolySlipCta));
    // Outcomes with tokens, so a tap goes on into the placement.
    const placeable = [
      PolymarketOutcome(
          name: 'Yes', price: 0.5, conditionId: 'cond-1', tokenId: '1'),
      PolymarketOutcome(
          name: 'No', price: 0.5, conditionId: 'cond-1', tokenId: '2'),
    ];

    testWidgets(
        'the button names the minimum and one tap places exactly it, '
        'on the typed path', (tester) async {
      final events = <(String, Map<String, Object?>?)>[];
      TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
      addTearDown(() => TrackingService.debugTrackObserver = null);
      final policy = await _allowEverything();
      late _RecordingController controller;
      await _pumpSlip(tester, outcomes: placeable, extraOverrides: [
        polymarketBetControllerProvider
            .overrideWith((ref) => controller = _RecordingController(ref)),
      ]);
      await _typeOnKeypad(tester, '0.5');
      expect(cta(tester).label, r'Minimum $1.00');
      expect(cta(tester).enabled, isTrue);
      expect(find.textContaining('Place'), findsNothing);
      events.clear();
      await tapBarPrimary(tester, settle: false);
      await tester.pumpAndSettle();
      // The minimum went into the figure and on into the placement, once,
      // the way a typed $1.00 would.
      expect(find.text(r'$1'), findsOneWidget);
      expect(controller.amounts, [1.0]);
      final tapped =
          events.where((e) => e.$1 == 'prediction_place_cta_tapped').toList();
      expect(tapped, hasLength(1));
      expect(tapped.single.$2?['amount_usd'], 1.0);
      final step = events.lastWhere((e) => e.$1 == 'polymarket_bet_step');
      expect(step.$2?['amount_method'], 'min');
      expect(
          events.any((e) =>
              e.$1 == 'bet_slip_available_tapped' && e.$2?['chip'] == 'min'),
          isTrue);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });

    for (final covered in [true, false]) {
      testWidgets(
          covered
              ? 'a Ledger: one tap on the minimum opens its review at it'
              : 'a Ledger that cannot cover the minimum: the tap writes it '
                  'and the button turns into the deposit door', (tester) async {
        final events = <(String, Map<String, Object?>?)>[];
        TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
        addTearDown(() => TrackingService.debugTrackObserver = null);
        final policy = await _allowEverything();
        await _pumpSlip(tester,
            initialAmountUsd: null,
            outcomes: placeable,
            ledgerWalletId: 'ledger-1',
            extraOverrides: [
              ledgerPmPendingBetProvider.overrideWith((ref, _) async => false),
              ledgerPmBuyingPowerProvider.overrideWith((ref, _) async =>
                  LedgerPmBuyingPower(
                      // $50, or $0.80: the typed $0.50 fits, $1.00 not.
                      balance: BigInt.from(covered ? 50000000 : 800000),
                      reserved: BigInt.zero,
                      allowances: const {})),
            ]);
        await _typeOnKeypad(tester, '0.5');
        expect(cta(tester).label, r'Minimum $1.00');
        await tapBarPrimary(tester, settle: false);
        await tester.pump();
        await tester.pump();
        expect(find.text(r'$1'), findsOneWidget);
        final reviews = events
            .where((e) => e.$1 == 'ledger_prediction_review_opened')
            .toList();
        if (covered) {
          expect(reviews, hasLength(1));
          expect(reviews.single.$2?['amount_usd'], 1.0);
        } else {
          expect(reviews, isEmpty);
          await tester.pumpAndSettle();
          expect(find.byKey(const ValueKey('bet-slip-deposit-door')),
              findsOneWidget);
        }
        await _release(tester, policy);
      });
    }

    testWidgets('a typed amount over the minimum places what was typed',
        (tester) async {
      final policy = await _allowEverything();
      late _RecordingController controller;
      await _pumpSlip(tester, outcomes: placeable, extraOverrides: [
        polymarketBetControllerProvider
            .overrideWith((ref) => controller = _RecordingController(ref)),
      ]);
      await _typeOnKeypad(tester, '3');
      expect(cta(tester).label, r'Place $3.00 on Yes');
      await tapBarPrimary(tester, settle: false);
      await tester.pumpAndSettle();
      expect(controller.amounts, [3.0]);
      expect(find.text(r'$3'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });

    testWidgets('a zero amount is the bet at the minimum again',
        (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester);
      await _typeOnKeypad(tester, '0');
      expect(cta(tester).label, 'Place minimum on Yes');
      expect(cta(tester).enabled, isTrue);
      await _release(tester, policy);
    });

    testWidgets('above the minimum the button is the bet', (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester);
      await _typeOnKeypad(tester, '3');
      expect(cta(tester).label, r'Place $3.00 on Yes');
      expect(cta(tester).enabled, isTrue);
      await _release(tester, policy);
    });
  });

  group('slip title', () {
    test('shows the question once when the event repeats it', () {
      const same = 'Villena: Francesco Maestrelli vs Oliver Tarvet';
      expect(polySlipTitle('$same: $same'), same);
      expect(polySlipTitle('$same: ${same.toUpperCase()}.'),
          '${same.toUpperCase()}.');
      expect(polySlipTitle('Villena:  villena:   A vs B'), 'villena:   A vs B');
      expect(
          polySlipTitle('Maestrelli vs Tarvet: Maestrelli vs Tarvet - Set 1'),
          'Maestrelli vs Tarvet - Set 1');
      // A different question, or an event that is only a word prefix,
      // keeps the joined title.
      expect(polySlipTitle('NBA Finals: Who wins game 7?'),
          'NBA Finals: Who wins game 7?');
      expect(polySlipTitle('Bit: Bitcoin above 100k?'),
          'Bit: Bitcoin above 100k?');
      expect(polySlipTitle('Will it rain?'), 'Will it rain?');
    });

    testWidgets('the header shows a single-market event once', (tester) async {
      const same = 'Villena: Francesco Maestrelli vs Oliver Tarvet';
      await _pumpSlip(tester, question: '$same: $same');
      expect(find.text(same), findsOneWidget);
      expect(find.text('$same: $same'), findsNothing);
    });
  });

  testWidgets('a long outcome name is not cut on a 375 wide phone',
      (tester) async {
    // Real glyph widths: the test font draws every letter a full em wide,
    // so no name would ever fit. Registered under its own family so the
    // other tests keep the default.
    await tester.runAsync(() async {
      final loader = FontLoader('SlipInter')
        ..addFont(rootBundle.load('lib/assets/fonts/Inter-Bold.ttf'));
      await loader.load();
    });
    await _pumpSlip(tester,
        fontFamily: 'SlipInter',
        width: 375,
        height: 812,
        question: 'Villena: Francesco Maestrelli vs Oliver Tarvet',
        sideLabelPos: 'Francesco Maestrelli',
        sideLabelNeg: 'Oliver Tarvet');
    for (final name in ['Francesco Maestrelli', 'Oliver Tarvet']) {
      final paragraph =
          tester.renderObject<RenderParagraph>(find.text(name).first);
      expect(paragraph.didExceedMaxLines, isFalse, reason: name);
    }
    expect(tester.takeException(), isNull);
  });

  group('an empty slip', () {
    PolySlipCta cta(WidgetTester tester) =>
        tester.widget<PolySlipCta>(find.byType(PolySlipCta));
    const outcomes = [
      PolymarketOutcome(
          name: 'Yes', price: 0.5, conditionId: 'cond-1', tokenId: '1'),
      PolymarketOutcome(
          name: 'No', price: 0.5, conditionId: 'cond-1', tokenId: '2'),
    ];
    // The CLOB's own floor for this market: 10 shares at 50c is $5.
    final tenShares =
        polymarketMinOrderSizeProvider.overrideWith((ref, _) async => 10.0);

    testWidgets('opens at zero and types from there, nothing to delete',
        (tester) async {
      final events = <(String, Map<String, Object?>?)>[];
      TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
      addTearDown(() => TrackingService.debugTrackObserver = null);
      final policy = await _allowEverything();
      await _pumpSlip(tester, initialAmountUsd: null);
      // The amount, and the payout and fee figures under it.
      expect(find.text(r'$0'), findsNWidgets(3));
      expect(cta(tester).label, 'Place minimum on Yes');
      expect(cta(tester).enabled, isTrue);
      await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
      await tester.pumpAndSettle();
      final step = events.lastWhere((e) => e.$1 == 'polymarket_bet_step');
      expect(step.$2?['amount_method'], 'none');
      await tester.tap(find.byType(KuteBackButton));
      await tester.pumpAndSettle();
      // The first key is the amount: no prefill to clear first.
      await tester.tap(find.descendant(
          of: find.byType(AmountKeypad), matching: find.text('7')));
      await tester.pumpAndSettle();
      expect(find.text(r'$7'), findsOneWidget);
      expect(cta(tester).label, r'Place $7.00 on Yes');
      await _release(tester, policy);
    });

    testWidgets(
        'the button names the market\'s minimum and a tap places '
        'exactly it', (tester) async {
      final events = <(String, Map<String, Object?>?)>[];
      TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
      addTearDown(() => TrackingService.debugTrackObserver = null);
      final policy = await _allowEverything();
      late _RecordingController controller;
      await _pumpSlip(tester,
          initialAmountUsd: null,
          outcomes: outcomes,
          extraOverrides: [
            tenShares,
            polymarketBetControllerProvider
                .overrideWith((ref) => controller = _RecordingController(ref)),
          ]);
      expect(find.text(r'$0'), findsNWidgets(3));
      expect(find.text(r'Minimum $5.00'), findsOneWidget);
      expect(cta(tester).label, 'Place minimum on Yes');
      expect(cta(tester).enabled, isTrue);
      await tapBarPrimary(tester, settle: false);
      await tester.pumpAndSettle();
      expect(controller.amounts, [5.0]);
      expect(find.text(r'$5'), findsOneWidget);
      final step = events.lastWhere((e) => e.$1 == 'polymarket_bet_step');
      expect(step.$2?['amount_method'], 'min_direct');
      expect(events.any((e) => e.$1 == 'bet_slip_available_tapped'), isFalse);
      await _release(tester, policy);
    });

    testWidgets('typing turns the button into the typed bet and its checks',
        (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          initialAmountUsd: null,
          outcomes: outcomes,
          extraOverrides: [tenShares]);
      await _typeOnKeypad(tester, '3');
      expect(cta(tester).label, r'Minimum $5.00');
      await _typeOnKeypad(tester, '7');
      expect(cta(tester).label, r'Place $7.00 on Yes');
      expect(cta(tester).enabled, isTrue);
      await _typeOnKeypad(tester, '200');
      expect(
          find.byKey(const ValueKey('bet-slip-deposit-door')), findsOneWidget);
      await _release(tester, policy);
    });

    testWidgets('an amount carried in still opens on it', (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          initialAmountUsd: 12,
          outcomes: outcomes,
          extraOverrides: [tenShares]);
      expect(find.text(r'$12'), findsOneWidget);
      expect(cta(tester).label, r'Place $12.00 on Yes');
      await _release(tester, policy);
    });

    testWidgets('a Ledger slip opens empty with the same minimum button',
        (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          initialAmountUsd: null,
          ledgerWalletId: 'ledger-1',
          extraOverrides: [
            ledgerPmPendingBetProvider.overrideWith((ref, _) async => false),
            ledgerPmBuyingPowerProvider.overrideWith((ref, _) async =>
                LedgerPmBuyingPower(
                    balance: BigInt.from(50000000),
                    reserved: BigInt.zero,
                    allowances: const {})),
          ]);
      expect(find.text(r'$0'), findsNWidgets(3));
      expect(cta(tester).label, 'Place minimum on Yes');
      expect(cta(tester).enabled, isTrue);
      await _typeOnKeypad(tester, '0.5');
      expect(cta(tester).label, r'Minimum $1.00');
      await _typeOnKeypad(tester, '5');
      expect(cta(tester).label, 'Review prediction');
      await _release(tester, policy);
    });

    testWidgets(
        'less in Investments than the minimum: the one button says '
        '"Add \$X · the order", the bet named after it', (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          balance: 3,
          initialAmountUsd: null,
          outcomes: outcomes,
          extraOverrides: [tenShares]);
      expect(find.text(r'$0'), findsNWidgets(3));
      // Nothing typed: the bet's short name, no amounts; the tap still
      // adds what the $5 minimum lacks, then places it.
      expect(cta(tester).label, 'Place minimum on Yes');
      expect(cta(tester).enabled, isTrue);
      expect(find.byType(PolySlipCta), findsOneWidget);
      expect(find.textContaining(RegExp(r'^Add \$')), findsNothing);
      await _release(tester, policy);
    });
  });

  // Founder, 13 November 2026, on 2.2.0 (122): $500 on a 0.45c Yes read
  // "Payout if you win $111,111.11", the stake over the mid. While typing
  // the payout is the live ask book walked at the cap the order is sent
  // with; a book that cannot take the stake shuts Place before the tap.
  group('the payout walks the live book', () {
    const outcomes = [
      PolymarketOutcome(name: 'Yes', price: 0.0045, tokenId: 'walk-yes'),
      PolymarketOutcome(name: 'No', price: 0.9955, tokenId: 'walk-no'),
    ];
    const terms = PolymarketFeeTerms(
        rate: 0, exponent: 1, builderTakerBps: 0, builderMakerBps: 0);

    void seed(List<(String, String)> asks) {
      PolymarketLiveBooks.instance.debugSeed(PolymarketBookMessage.fromJson({
        'event_type': 'book',
        'asset_id': 'walk-yes',
        'market': 'm',
        'asks': [for (final (p, s) in asks) {'price': p, 'size': s}],
        'bids': [
          {'price': '0.004', 'size': '5000'},
        ],
        'hash': 'h',
      }));
    }

    // The cheap end of the founder's book: $0.70 at or under 1c.
    const cheapEnd = [
      ('0.005', '20'),
      ('0.006', '14'),
      ('0.007', '20'),
      ('0.01', '38'),
    ];

    setUp(PolymarketLiveBooks.instance.reset);
    tearDown(PolymarketLiveBooks.instance.reset);

    PolySlipCta cta(WidgetTester tester) =>
        tester.widget<PolySlipCta>(find.byType(PolySlipCta));
    Finder payoutTile() => find.byKey(const ValueKey('bet-slip-payout-tile'));

    testWidgets('a deep book: \$500 pays the ~8.1k shares it buys, not 111k',
        (tester) async {
      final policy = await _allowEverything();
      seed([
        ...cheapEnd,
        ('0.019', '38'),
        ('0.02', '50'),
        ('0.03', '1200'),
        ('0.05', '2000'),
        ('0.06', '2000'),
        ('0.09', '5000'),
        ('0.79', '1000'),
      ]);
      await _pumpSlip(tester,
          balance: 1000, outcomes: outcomes, feeTerms: terms);
      await _typeOnKeypad(tester, '500');
      // $500 walks to the 9c level: 8,064.15 shares, $1 each.
      expect(
          find.descendant(of: payoutTile(), matching: find.text(r'$8,064.15')),
          findsOneWidget);
      expect(
          find.descendant(
              of: payoutTile(), matching: find.text(r'$111,111.11')),
          findsNothing);
      expect(find.byKey(const ValueKey('bet-slip-thin-book-note')),
          findsNothing);
      expect(cta(tester).label, r'Place $500.00 on Yes');
      expect(cta(tester).enabled, isTrue);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });

    testWidgets(
        'a book that cannot take the stake: the slip says so and Place is '
        'shut before the tap', (tester) async {
      final policy = await _allowEverything();
      // $2.43 for sale in all.
      const twoDollars = [...cheapEnd, ('0.019', '38'), ('0.02', '50')];
      seed(twoDollars);
      await _pumpSlip(tester,
          balance: 1000, outcomes: outcomes, feeTerms: terms);
      await _typeOnKeypad(tester, '500');
      expect(
          find.text('Up to \$2.42 fills now at this price. Nothing was '
              'bought. Try that amount or less.'),
          findsOneWidget);
      expect(find.byKey(const ValueKey('bet-slip-thin-book')), findsOneWidget);
      expect(cta(tester).label, r'Place $500.00 on Yes');
      expect(cta(tester).enabled, isFalse);
      // A tap on the shut button starts nothing.
      await tester.tap(find.byType(PolySlipCta), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(cta(tester).enabled, isFalse);

      // Only the $0.70 under 1c: under the venue's $1 floor, the plain
      // not-enough-shares words.
      seed(cheapEnd);
      await _typeOnKeypad(tester, '500');
      expect(
          find.text('There are not enough shares available at this price. '
              'Try a smaller amount or wait.'),
          findsOneWidget);
      expect(cta(tester).enabled, isFalse);

      // A stake the book takes opens Place again.
      seed(twoDollars);
      await _typeOnKeypad(tester, '2');
      expect(find.byKey(const ValueKey('bet-slip-thin-book-note')),
          findsNothing);
      expect(cta(tester).label, r'Place $2.00 on Yes');
      expect(cta(tester).enabled, isTrue);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });

    testWidgets('no book known yet: the estimate at the side\'s price, '
        'nothing shut', (tester) async {
      final policy = await _allowEverything();
      await _pumpSlip(tester,
          balance: 1000, outcomes: outcomes, feeTerms: terms);
      await _typeOnKeypad(tester, '10');
      expect(find.descendant(of: payoutTile(), matching: find.text(r'$2,222.22')),
          findsOneWidget);
      expect(find.byKey(const ValueKey('bet-slip-thin-book-note')),
          findsNothing);
      expect(cta(tester).enabled, isTrue);
      expect(tester.takeException(), isNull);
      await _release(tester, policy);
    });
  });
}
