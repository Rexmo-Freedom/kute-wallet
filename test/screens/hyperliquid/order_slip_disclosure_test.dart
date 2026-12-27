import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/kute_dog_scenes.dart' show KuteDogGlance;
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
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/capability_block_note.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/services/hyperliquid/hypercore_cash.dart';
import 'package:kute/services/hyperliquid/hyperliquid_rounding.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_swap_orders.dart';
import '../../helpers/shell_bar_harness.dart';

class _LivePrices extends HlLivePricesNotifier {
  static int acquired = 0;
  static int released = 0;
  @override
  HlLivePriceState build() => const HlLivePriceState(mids: {'BTC': 60000});
  @override
  void acquire() => acquired++;
  @override
  void release() => released++;
  @override
  void watchCoins(List<String> coins, {Map<String, String>? wire}) {}

  void publishMid(double price) =>
      state = HlLivePriceState(mids: {'BTC': price});
}

/// The slip's fee summary shows fiat through [currencyProvider], whose real
/// notifier loads cached rates from Hive. Tests never open Hive.
class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(1)}));
  @override
  Future<void> updateRates() async {}
}

/// Advanced order types are gated on the backend runtime policy and the
/// confirm stays disabled while it is unknown (c7096a09). These tests are
/// about the ticket, so the policy allows everything.
class _AllowedCapabilities extends Fake implements RuntimeCapabilitiesService {
  _AllowedCapabilities([this.blocked = const {}]);

  /// Capabilities an admin switched off for one test.
  final Set<String> blocked;
  static const blockedMessage = 'This feature is currently unavailable in Kute.';

  @override
  CapabilityDecision decision(String id) =>
      CapabilityDecision(
          allowed: !blocked.contains(id),
          reason: blocked.contains(id) ? '' : 'allowed');
  @override
  String? blockReason(String id) =>
      blocked.contains(id) ? blockedMessage : null;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {
    for (final id in ids) {
      if (blocked.contains(id)) {
        throw CapabilityUnavailableException(id, decision(id));
      }
    }
  }

  @override
  int? get maxLeverage => null;
  @override
  int offeredLeverage(int venueMax) => venueMax;
}

/// The confirm's own gate check (RuntimeCapabilitiesService.instance):
/// records that the order reached it, then stops it there as a region
/// block would, before anything is signed or sent.
class _StopAtConfirm extends _AllowedCapabilities {
  int checks = 0;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {
    checks++;
    throw CapabilityUnavailableException(
        ids.first, const CapabilityDecision(allowed: false));
  }
}

final _availableFunds = StateProvider<double>((_) => 500);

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

/// The hot ticket's door when the venue cannot cover the order and Dollars
/// cannot fund the move: named after the order alone, never "Add $X · …"
/// (owner decision).
final Matcher _dollarDoor = allOf(isNotEmpty, isNot(startsWith('Add ')));

/// The empty ticket's button: the order and that it is the minimum, no
/// amount, also when its tap tops up first and then places the minimum.
const String _emptyOrder = 'Long minimum on BTC';

Future<void> _pumpSlip(WidgetTester tester,
    {double available = 500,
    bool isLong = true,
    double width = 390,
    double height = 844,
    Set<String> blocked = const {},
    HlMarket market = _market,
    List<HlPerpPosition>? positions,
    FakeSwapOrders? swaps,
    bool ai = false}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: false,
          ))),
      hyperliquidLivePricesProvider.overrideWith(_LivePrices.new),
      _availableFunds.overrideWith((_) => available),
      hyperliquidWithdrawableProvider
          .overrideWith((ref) => ref.watch(_availableFunds)),
      hyperliquidSpotBalancesProvider.overrideWith((_) => []),
      swapOrdersProvider.overrideWith((_) => swaps ?? FakeSwapOrders()),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      hyperliquidOrderbookProvider
          .overrideWith((_, __) => Stream.value(const HlOrderBookState())),
      aiEnabledProvider.overrideWith((_) async => ai),
      currencyProvider.overrideWith((_) => _Currency()),
      runtimeCapabilitiesProvider
          .overrideWithValue(_AllowedCapabilities(blocked)),
      if (positions != null)
        hyperliquidPerpPositionsProvider.overrideWith((_) => positions),
    ],
    // The bar over the slip is the slip's button (shell_bar_harness.dart).
    child: shellBarApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: HlOrderSlipSheet(market: market, initialIsLong: isLong),
        ),
      ),
    ),
  ));
  await _settle(tester);
}

/// What the ticket on screen declares for the bar, read through its own
/// [KuteBarContextScope] where the bar cannot speak for it:
///
///   * under a sheet pushed over the slip (the gate's "Investing
///     unavailable") the bar follows the topmost route, by design
///     (kute_bar_context.dart), so the slip's button is not painted;
///   * on the Advanced page the covered slip's band drops its translation
///     wrapper once its ticker stops (rubber_band_progress.dart,
///     `if (_halted) return widget.child`), which remounts the slip's
///     scope and re-pushes its context ABOVE the page's, so the bar shows
///     the default pill there instead of the page's button (a lib bug,
///     31 October 2026; the two geometry tests below read the bar and
///     catch it).
///
/// The on-stage scope is the one ticket in view: the slip, or the
/// Advanced page over it (the slip is offstage under a fullscreen route).
/// (Read through the harness: [scopeContext], [scopeLabel], [scopeEnabled].)

/// Settles everything but the "Deposit incoming" working sign, which spins
/// for as long as a deposit is on its way (pumpAndSettle would never end).
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Types [amount] on the plain ticket's keypad, one frame per key, after
/// clearing whatever the figure holds.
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
  await _settle(tester);
}

/// Scale and TWAP are tiles beside Market and Limit on the Advanced
/// page's order types.
Future<void> _pickType(WidgetTester tester, String type) async {
  final tile = find.byKey(ValueKey('hl-adv-type-${type.toLowerCase()}'));
  await tester.ensureVisible(tile);
  await tester.tap(tile);
  await tester.pumpAndSettle();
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
    _LivePrices.acquired = 0;
    _LivePrices.released = 0;
  });

  testWidgets('the slip is the moment of decision: no Sal button, even with '
      'Sal on', (tester) async {
    await _pumpSlip(tester, ai: true);
    // The title, and the empty ticket's button.
    expect(find.text('Long BTC'), findsOneWidget);
    expect(find.text(_emptyOrder), findsOneWidget);
    expect(find.byType(KuteDogGlance), findsNothing);
    expect(find.bySemanticsLabel('Ask Sal'), findsNothing);
    expect(find.byType(KuteCloseButton), findsOneWidget);
    // Advanced is a pill on the amount's row, right of Max; the default
    // settings show no chip and no dot.
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
    _expectAdvancedBesideMax(tester);
    expect(find.byKey(const ValueKey('slip-advanced-chip')), findsNothing);
    expect(find.byKey(const ValueKey('slip-advanced-dot')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Back from full-screen advanced discards the limit and reduce-only '
      'draft and keeps side and amount', (tester) async {
    await _pumpSlip(tester);
    expect(find.text('Est. liquidation'), findsNothing);
    // The plain ticket's figures are tiles; leverage and margin mode live
    // in Advanced, never as a row here.
    expect(find.text('Position size').hitTestable(), findsOneWidget);
    expect(find.text('Leverage'), findsNothing);
    expect(find.text('Size'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    final advancedRoute =
        ModalRoute.of(tester.element(find.text('Long BTC · Advanced')))!;
    expect(advancedRoute, isA<PageRoute>());
    expect((advancedRoute as PageRoute).fullscreenDialog, isTrue);
    expect(_LivePrices.acquired, 1);
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsNothing);
    expect(find.text('Size'), findsOneWidget);
    await tester.ensureVisible(find.text('Limit'));
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), '59000');
    await tester.ensureVisible(find.text('Expert settings'));
    await tester.tap(find.text('Expert settings'));
    await tester.pumpAndSettle();
    final reduceOnly = find.text('Reduce-only (never opens a new position)');
    await tester.ensureVisible(reduceOnly);
    await tester.tap(reduceOnly);
    await tester.pumpAndSettle();
    expect(scopeLabel(tester),
        'Place Long BTC limit');
    await tester.tap(find.byType(KuteBackButton));
    await tester.pumpAndSettle();

    // The plain ticket is always a plain market order (5c4c007c): the
    // limit price and reduce-only set on Advanced are gone, the side and
    // the amount stay.
    expect(find.textContaining('Limit order'), findsNothing);
    expect(barPrimaryLabel(tester),
        _emptyOrder);
    expect(find.text('Size'), findsNothing);
    expect(find.text('Est. liquidation'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Limit price'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Reduce-only (never opens a new position)'), findsNothing);
    expect(_LivePrices.acquired, 1);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    expect(_LivePrices.released, 1);
  });

  group('a deposit into Investing on its way', () {
    testWidgets('says Deposit incoming instead of a second deposit',
        (tester) async {
      await _pumpSlip(tester,
          available: 0,
          swaps: FakeSwapOrders([
            poolDepositRow(id: 'ord_1', network: 'HYPERCORE', usd: 25),
          ]));
      expect(barPrimaryLabel(tester), r'Deposit incoming · $25.00');
      expect(barPrimaryEnabled(tester), isFalse);
      // The bar says it; no line and no spinner on the sheet, under the bar.
      expect(
          find.text(
              'Your money is on its way. This button unlocks when it lands.'),
          findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Add more'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('a smaller deposit on its way offers no Add more',
        (tester) async {
      await _pumpSlip(tester,
          available: 0,
          swaps: FakeSwapOrders([
            poolDepositRow(id: 'ord_1', network: 'HYPERCORE', usd: 2),
          ]));
      expect(barPrimaryLabel(tester),
          r'Deposit incoming · $2.00');
      // Never on the Investing ticket, short or not (founder, 11
      // November 2026).
      expect(find.byKey(const ValueKey('slip-deposit-add-more')),
          findsNothing);
      await _typeOnKeypad(tester, '20');
      expect(find.byKey(const ValueKey('slip-deposit-add-more')),
          findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('a deposit into Predictions is not this slip\'s',
        (tester) async {
      await _pumpSlip(tester,
          available: 0,
          swaps: FakeSwapOrders([
            poolDepositRow(id: 'ord_1', network: 'POLYGON', usd: 25),
          ]));
      expect(barPrimaryLabel(tester),
          _emptyOrder);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('failed: the deposit button comes back with a note',
        (tester) async {
      final swaps = FakeSwapOrders([
        poolDepositRow(id: 'ord_1', network: 'HYPERCORE', usd: 25),
      ]);
      await _pumpSlip(tester, available: 0, swaps: swaps);
      swaps.set([
        poolDepositRow(
            id: 'ord_1', network: 'HYPERCORE', usd: 25, status: 'refunded'),
      ]);
      await _settle(tester);
      expect(barPrimaryLabel(tester), _emptyOrder);
      expect(barPrimaryEnabled(tester), isTrue);
      expect(find.text("Your deposit didn't go through. You can deposit again."),
          findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  group('Max beside the amount, available and minimum under it', () {
    String typed(WidgetTester tester) =>
        tester.widget<BigAmountDisplay>(find.byType(BigAmountDisplay)).amountText;

    Future<void> typeOnKeypad(WidgetTester tester, String amount) async {
      final pad = find.byType(AmountKeypad);
      final backspace = find.descendant(
          of: pad, matching: find.byIcon(Icons.backspace_rounded));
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

    Finder infoLine() => find.descendant(
        of: find.byType(BigAmountDisplay),
        matching: find.textContaining('Minimum '));

    TextSpan minimumSpan(WidgetTester tester) =>
        (tester.widget<Text>(infoLine()).textSpan! as TextSpan)
            .children!
            .cast<TextSpan>()
            .singleWhere((s) => s.text!.startsWith('Minimum '));

    Color errorInk(WidgetTester tester) => Theme.of(
            tester.element(find.byType(BigAmountDisplay)))
        .extension<AppColorsExtension>()!
        .error;

    testWidgets('one small Max beside the figure fills the funded maximum',
        (tester) async {
      await _pumpSlip(tester);
      // No Min, no full-width chip row: one Max, on the figure's row.
      expect(find.byType(AmountQuickChips), findsNothing);
      expect(find.text('Min'), findsNothing);
      final max = find.descendant(
          of: find.byType(BigAmountDisplay),
          matching: find.byType(AmountMaxChip));
      expect(max, findsOneWidget);
      final chip = tester.getRect(max);
      final figure = tester.getRect(find.descendant(
          of: find.byType(BigAmountDisplay), matching: find.byType(FittedBox)));
      expect(chip.center.dy, closeTo(figure.center.dy, 1));
      expect(chip.left, greaterThanOrEqualTo(figure.right));
      expect(chip.height, lessThan(figure.height));
      expect(chip.width, lessThan(390 / 4));

      // Under it what Max would write (founder, 8 December 2026: the
      // line and Max are one figure, never the $500.00 of cash no order
      // can be), then the minimum on a line of its own.
      final line = tester.widget<Text>(infoLine()).textSpan!.toPlainText();
      expect(line, matches(RegExp(r'^Minimum \$\d+\.\d{2}$')));
      // Fees and the 1% market slippage reserved out of the same cash.
      final written =
          hypercoreMaxOrderUsd(availableUsd: 500).toStringAsFixed(2);
      expect(find.text('Available \$$written'), findsOneWidget);
      expect(find.text(r'Available $500.00'), findsNothing);

      await tester.tap(find.bySemanticsLabel('Use maximum'));
      await tester.pumpAndSettle();
      expect(typed(tester), written);
      expect(find.text('Available \$$written'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'below the minimum turns the minimum red, says nothing else and '
        'keeps the order shut', (tester) async {
      await _pumpSlip(tester);
      expect(minimumSpan(tester).style?.color, isNot(errorInk(tester)));

      await typeOnKeypad(tester, '1');
      expect(minimumSpan(tester).style?.color, errorInk(tester));
      // No second minimum message above the keypad; the button names
      // the same figure the line does, and does something.
      expect(find.textContaining('Minimum is'), findsNothing);
      final minimum = minimumSpan(tester).text!;
      expect(barPrimaryLabel(tester), minimum);
      expect(barPrimaryEnabled(tester), isTrue);

      await typeOnKeypad(tester, '50');
      // Over the minimum: just the figure, no minimum line.
      expect(
          tester
              .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
              .minimumLabel,
          isNull);
      expect(barPrimaryEnabled(tester), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'under the minimum one tap writes it and places it through the '
        'normal confirm, tracked as min', (tester) async {
      final events = <(String, Map<String, Object?>?)>[];
      TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
      addTearDown(() => TrackingService.debugTrackObserver = null);
      final gate = _StopAtConfirm();
      RuntimeCapabilitiesService.debugInstance = gate;
      addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
      await _pumpSlip(tester);
      await typeOnKeypad(tester, '1');
      final minimum = minimumSpan(tester).text!;
      expect(barPrimaryLabel(tester), minimum);
      expect(gate.checks, 0);
      await tapBarPrimary(tester);
      // The minimum went into the figure and on into the normal confirm,
      // once, whose gate stopped it with its sheet.
      expect('Minimum \$${typed(tester)}', minimum);
      // At the minimum: just the figure, no minimum line.
      expect(
          tester
              .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
              .minimumLabel,
          isNull);
      expect(gate.checks, 1);
      expect(find.text('Investing unavailable'), findsOneWidget);
      expect(scopeLabel(tester), 'Long \$${typed(tester)}');
      await tester.pumpWidget(const SizedBox.shrink());
      final abandoned =
          events.lastWhere((e) => e.$1 == 'hyperliquid_order_slip_abandoned');
      expect(abandoned.$2?['amount_method'], 'min');
    });

    testWidgets('a zero amount is the order at the minimum again',
        (tester) async {
      await _pumpSlip(tester);
      await typeOnKeypad(tester, '0');
      expect(barPrimaryLabel(tester), _emptyOrder);
      expect(barPrimaryEnabled(tester), isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    // A coin near two dollars traded in whole units. A 1x short used to
    // open on 10.08, whose order at the 1% slippage price was 9.98, and
    // the venue refused it.
    const coarse = HlMarket(
      coin: 'SPCX',
      wireCoin: 'SPCX',
      assetId: 7,
      kind: HlMarketKind.perp,
      szDecimals: 0,
      maxLeverage: 10,
      onlyIsolated: false,
      markPx: 2.016,
      midPx: 2.016,
      prevDayPx: 2.016,
      dayNtlVlm: 0,
    );
    for (final isLong in [false, true]) {
      testWidgets(
          '${isLong ? 'a long' : 'a short'} offers a minimum the venue '
          'accepts as sent', (tester) async {
        await _pumpSlip(tester, market: coarse, isLong: isLong);
        expect(typed(tester), '');
        final figure =
            minimumSpan(tester).text!.replaceFirst(r'Minimum $', '');
        final amount = double.parse(figure);
        final size = sizeFromUsd(usd: amount, px: 2.016, szDecimals: 0);
        final wire = double.parse(slippagePrice(
            referencePx: 2.016,
            isBuy: isLong,
            slippage: 0.01,
            szDecimals: 0,
            isSpot: false));
        expect(size * wire, greaterThanOrEqualTo(10));
        // Nothing typed: the minimum order; a tap places the figure.
        expect(barPrimaryLabel(tester), '${isLong ? 'Long' : 'Short'} minimum on SPCX');
        expect(barPrimaryEnabled(tester), isTrue);
        // The old figure is now under the minimum: the button offers it.
        await typeOnKeypad(tester, '10.08');
        expect(barPrimaryLabel(tester),
            minimumSpan(tester).text);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }

    testWidgets('an empty account has no Max, only the deposit door',
        (tester) async {
      await _pumpSlip(tester, available: 0);
      expect(find.byType(AmountMaxChip), findsNothing);
      expect(barPrimaryLabel(tester),
          _emptyOrder);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets('empty account can deposit with a blank amount', (tester) async {
    await _pumpSlip(tester, available: 0);
    // The plain ticket types on its own keypad (9a81c35d); clear it.
    final backspace = find.descendant(
        of: find.byType(AmountKeypad),
        matching: find.byIcon(Icons.backspace_rounded));
    for (var i = 0; i < 8; i++) {
      await tester.tap(backspace);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(barPrimaryLabel(tester), _emptyOrder);
    expect(barPrimaryEnabled(tester), isTrue);
    // No fee to speak of yet: the fee figure reads zero, never a dash.
    expect(
        find.descendant(
            of: find.byKey(const ValueKey('order-slip-fee-tile')),
            matching: find.text(r'$0')),
        findsOneWidget);
    expect(find.text('—'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final available in [0.0, 5.0]) {
    testWidgets(
        'insufficient balance \$available with hyperliquid.deposit withheld: '
        'the door is disabled and says why', (tester) async {
      await _pumpSlip(tester,
          available: available, blocked: {'hyperliquid.deposit'});
      if (available > 0) await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), 'Add money to Dollars');
      expect(barPrimaryEnabled(tester), isFalse);
      expect(find.text(_AllowedCapabilities.blockedMessage), findsOneWidget);
      // A tap on the shut door opens nothing.
      await tapBarPrimary(tester);
      expect(find.byType(HlOrderSlipSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('a funded order is untouched by the deposit switch',
      (tester) async {
    await _pumpSlip(tester, blocked: {'hyperliquid.deposit'});
    expect(barPrimaryLabel(tester), _emptyOrder);
    expect(barPrimaryEnabled(tester), isTrue);
    expect(find.text(_AllowedCapabilities.blockedMessage), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'hyperliquid.trade withheld: the ticket opens, the confirm is '
      'disabled and the reason sits above it', (tester) async {
    await _pumpSlip(tester, blocked: {'hyperliquid.trade'});
    // The market and the ticket stay readable.
    expect(find.text('Position size').hitTestable(), findsOneWidget);
    expect(barPrimaryLabel(tester), _emptyOrder);
    expect(barPrimaryEnabled(tester), isFalse);
    final note = find.byType(CapabilityBlockNote);
    expect(note, findsOneWidget);
    expect(
        find.descendant(
            of: note, matching: find.text(_AllowedCapabilities.blockedMessage)),
        findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'trade and deposit both withheld: the deposit door shuts too and the '
      'reason is said once', (tester) async {
    await _pumpSlip(tester,
        available: 0, blocked: {'hyperliquid.trade', 'hyperliquid.deposit'});
    expect(barPrimaryLabel(tester), 'Add money to Dollars');
    expect(barPrimaryEnabled(tester), isFalse);
    expect(find.byType(CapabilityBlockNote), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('advanced keeps the short direction explicit for TWAP',
      (tester) async {
    await _pumpSlip(tester, isLong: false);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Short BTC · Advanced'), findsOneWidget);
    await _pickType(tester, 'TWAP');
    expect(find.text('Short BTC · Advanced').hitTestable(), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    // The title, and the empty ticket's button.
    expect(find.text('Short BTC'), findsOneWidget);
    expect(barPrimaryLabel(tester),
        'Short minimum on BTC');
    // Even at 1x a short can be liquidated. The plain ticket keeps just
    // its two figures; the estimate is on the Advanced page.
    await _typeOnKeypad(tester, '20');
    expect(find.text('Est. liquidation'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Est. liquidation'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'a 1x long has no liquidation worth saying: no "\$0.0" line, '
      'plain or Advanced', (tester) async {
    await _pumpSlip(tester);
    await _typeOnKeypad(tester, '20');
    expect(find.text('Est. liquidation'), findsNothing);
    expect(find.text(r'$0.0'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Est. liquidation'), findsNothing);
    expect(find.text(r'$0.0'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('empty TWAP account offers funding before completing the order',
      (tester) async {
    await _pumpSlip(tester, available: 0);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    await _pickType(tester, 'TWAP');
    await tester.enterText(find.byType(TextField).first, '');
    await tester.enterText(find.byType(TextField).at(1), '2');
    await tester.pumpAndSettle();

    // Nothing typed on a Pro ticket: no order to size a Dollars move on,
    // so the plain door (it opens the Dollar deposit too).
    expect(scopeLabel(tester), 'Add money to Dollars');
    expect(scopeEnabled(tester), isTrue);
    expect(find.text('Duration must be between 5 minutes and 7 days.'),
        findsOneWidget);

    // Back returns a plain market order (5c4c007c); still the deposit
    // door, since the account is empty.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.textContaining('TWAP'), findsNothing);
    expect(barPrimaryLabel(tester),
        _emptyOrder);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'TWAP funding preserves duration and validation for funded orders',
      (tester) async {
    await _pumpSlip(tester);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    await _pickType(tester, 'TWAP');
    await tester.enterText(find.byType(TextField).first, '600');
    await tester.enterText(find.byType(TextField).at(1), '2');
    await tester.pumpAndSettle();

    expect(scopeLabel(tester), _dollarDoor);
    expect(scopeEnabled(tester), isTrue);

    // Over the venue's \$100 TWAP minimum once the size is floored.
    await tester.enterText(find.byType(TextField).first, '150');
    await tester.pumpAndSettle();
    expect(scopeLabel(tester), 'Start TWAP · 2m');
    expect(scopeEnabled(tester), isFalse);

    await tester.enterText(find.byType(TextField).at(1), '30');
    await tester.pumpAndSettle();
    expect(scopeLabel(tester), 'Start TWAP · 30m');
    expect(scopeEnabled(tester), isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('advanced stays live without creating a second price feed',
      (tester) async {
    await _pumpSlip(tester);
    final container = ProviderScope.containerOf(
        tester.element(find.byType(HlOrderSlipSheet)));
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    final prices =
        container.read(hyperliquidLivePricesProvider.notifier) as _LivePrices;
    prices.publishMid(61000);
    await tester.pumpAndSettle();
    expect(find.text(r'$61,000'), findsOneWidget); // 5 sig figs since d62340f3

    container.read(_availableFunds.notifier).state = 0;
    await tester.pumpAndSettle();
    expect(scopeLabel(tester), _emptyOrder);
    expect(scopeEnabled(tester), isTrue);
    expect(_LivePrices.acquired, 1);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(barPrimaryLabel(tester), _emptyOrder);
    expect(find.text('Est. liquidation'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    expect(_LivePrices.released, 1);
  });
  for (final keyboard in [0.0, 300.0]) {
    testWidgets(
        'advanced funding action stays pinned under long content with keyboard $keyboard',
        (tester) async {
      await _pumpSlip(tester, available: 0, width: 320, height: 700);
      await tester.ensureVisible(find.byKey(const ValueKey('slip-advanced-button')));
      await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
      await tester.pumpAndSettle();
      tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      final scroll = find.byKey(const ValueKey('hl-advanced-form-scroll'));
      final position = tester
          .state<ScrollableState>(find
              .descendant(of: scroll, matching: find.byType(Scrollable))
              .first)
          .position;
      expect(position.maxScrollExtent, greaterThan(0));
      expect(position.pixels, 0);
      if (keyboard > 0) {
        // As the page's primary button the bar RIDES ABOVE the keyboard
        // (founder, 31 October 2026; kute_shell_bar.dart): up, its
        // bottom above the keys, and down again when they go.
        expect(barIsUp(tester), isTrue);
        expect(tester.getRect(barPrimaryText(_emptyOrder)).bottom,
            lessThanOrEqualTo(700 - keyboard));
        tester.view.viewInsets = FakeViewPadding.zero;
        await tester.pumpAndSettle();
      }
      expect(barIsUp(tester), isTrue);
      // The empty ticket's one action (it tops up, then places). FAILS
      // until the lib bug under [scopeContext] is fixed: the bar shows
      // the default pill on Advanced.
      final action = barPrimaryText(_emptyOrder);
      // The long form scrolls; the action is the bar, outside it
      // (kute_shell_bar.dart), reachable without scrolling. The bar floats
      // over the form, which pads its own end clear of it.
      expect(find.ancestor(of: action, matching: scroll), findsNothing);
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(700));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('advanced funding action rests at bottom when content fits',
      (tester) async {
    // Advanced grew titled sections (c5a9ad1c, 8a4803b1); 1600 no longer
    // holds the whole form, so the page is made tall enough that it does.
    const height = 3600.0;
    await _pumpSlip(tester, available: 0, height: height);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    final scroll = find.byKey(const ValueKey('hl-advanced-form-scroll'));
    final position = tester
        .state<ScrollableState>(find
            .descendant(of: scroll, matching: find.byType(Scrollable))
            .first)
        .position;
    expect(position.maxScrollExtent, 0);
    // The action is the bar, resting at the foot (its 2.h of air). FAILS
    // until the lib bug under [scopeContext] is fixed: the bar shows the
    // default pill on Advanced.
    expect(barPrimaryText(_emptyOrder), findsOneWidget);
    expect(tester.getRect(findBarPrimary()).bottom,
        closeTo(height - 2 * height / 932, 1));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'leverage follows Advanced: allowed, the Advanced page has the one '
      'Leverage group in the app\'s own words, no region cap note',
      (tester) async {
    // The policy fake allows Advanced (and publishes no cap): leverage is
    // unlocked up to the market's own 40x (order_slip_leverage_control_
    // test.dart drives the control; leverage_blocked_test.dart the lock).
    await _pumpSlip(tester);
    expect(find.byType(Slider), findsNothing, reason: 'not on the simple ticket');
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    expect(find.text('Long BTC · Advanced'), findsOneWidget);
    expect(find.byKey(const ValueKey('order-slip-leverage-group')),
        findsOneWidget);
    expect(find.text('Cross'), findsNothing);
    expect(find.text('Isolated'), findsNothing);
    expect(find.text('Margin mode'), findsNothing);
    expect(find.textContaining('limits leverage'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'trading.advanced withheld: Advanced stays, a tap opens the sheet only',
      (tester) async {
    await _pumpSlip(tester, blocked: {'trading.advanced'});
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('slip-advanced-button')));
    await tester.pumpAndSettle();
    // The sheet's "Got it" is the bar (kute_bar_context.dart).
    expect(barPrimaryText('Got it'), findsOneWidget);
    expect(find.text('Long BTC · Advanced'), findsNothing);
    await tester.tap(findBarPrimary());
    await tester.pumpAndSettle();
    expect(find.text('Long BTC · Advanced'), findsNothing);
    expect(find.byKey(const ValueKey('slip-advanced-button')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('against a position already held (one net position per market)',
      () {
    HlPerpPosition held(double szi) => HlPerpPosition(
          coin: 'BTC',
          szi: szi,
          entryPx: 60000,
          positionValue: szi.abs() * 60000,
          unrealizedPnl: 0,
          returnOnEquity: 0,
          liquidationPx: null,
          marginUsed: szi.abs() * 60000,
          leverageType: 'isolated',
          leverageValue: 1,
          maxLeverage: 40,
        );

    Future<void> typeOnKeypad(WidgetTester tester, String amount) async {
      final pad = find.byType(AmountKeypad);
      final backspace = find.descendant(
          of: pad, matching: find.byIcon(Icons.backspace_rounded));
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

    String? note(WidgetTester tester) =>
        tester.widget<BigAmountDisplay>(find.byType(BigAmountDisplay)).noteLabel;
    String? minimum(WidgetTester tester) => tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .minimumLabel;

    for (final cross in [false, true]) {
      testWidgets(
          'a 10x ${cross ? 'cross' : 'isolated'} long opened elsewhere: an '
          'add is a plain order, open while Advanced is withheld',
          (tester) async {
        final tenX = HlPerpPosition(
          coin: 'BTC',
          szi: 0.01,
          entryPx: 60000,
          positionValue: 600,
          unrealizedPnl: 0,
          returnOnEquity: 0,
          liquidationPx: 55000,
          marginUsed: 60,
          leverageType: cross ? 'cross' : 'isolated',
          leverageValue: 10,
          maxLeverage: 40,
        );
        await _pumpSlip(tester,
            positions: [tenX], blocked: {'trading.advanced'});
        await typeOnKeypad(tester, '50');
        expect(barPrimaryLabel(tester), 'Add to long · \$50.00');
        expect(barPrimaryEnabled(tester), isTrue);
        expect(find.byType(CapabilityBlockNote), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }

    testWidgets('no position: the plain order, no line', (tester) async {
      await _pumpSlip(tester, positions: const []);
      expect(barPrimaryLabel(tester), _emptyOrder);
      expect(note(tester), isNull);
      expect(find.byKey(const ValueKey('slip-position-pill')), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    for (final long in [true, false]) {
      final side = long ? 'long' : 'short';
      final other = long ? 'short' : 'long';
      final szi = long ? 0.01 : -0.01;

      testWidgets('same side adds to the $side', (tester) async {
        await _pumpSlip(tester, isLong: long, positions: [held(szi)]);
        await typeOnKeypad(tester, '50');
        expect(barPrimaryLabel(tester), 'Add to $side · \$50.00');
        // Adding to it is a small pill under the amount, not a line.
        expect(note(tester), isNull);
        final pill = find.byKey(const ValueKey('slip-position-pill'));
        expect(pill, findsOneWidget);
        expect(
            find.descendant(
                of: pill,
                matching: find.text(
                    '${long ? '▲' : '▼'} Adds to your ${long ? 'Long' : 'Short'}')),
            findsOneWidget);
        expect(barPrimaryEnabled(tester), isTrue);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('a smaller opposite order reduces the $side, under \$10 too',
          (tester) async {
        await _pumpSlip(tester, isLong: !long, positions: [held(szi)]);
        await typeOnKeypad(tester, '300');
        expect(barPrimaryLabel(tester), 'Reduce $side · \$300.00');
        expect(note(tester),
            'You hold a $side of 0.01 BTC — this reduces it to 0.005 BTC');
        // No venue minimum on an exit.
        expect(minimum(tester), isNull);
        await typeOnKeypad(tester, '3');
        expect(barPrimaryLabel(tester), 'Reduce $side · \$3.00');
        expect(barPrimaryEnabled(tester), isTrue);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('an equal opposite order closes the $side', (tester) async {
        // A sliver of balance: closing needs no margin, so no deposit door.
        await _pumpSlip(tester,
            isLong: !long, available: 5, positions: [held(szi)]);
        await typeOnKeypad(tester, '600');
        expect(barPrimaryLabel(tester), 'Close $side');
        expect(note(tester), 'You hold a $side of 0.01 BTC — this closes it');
        expect(barPrimaryEnabled(tester), isTrue);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('a larger opposite order flips to $other', (tester) async {
        await _pumpSlip(tester, isLong: !long, positions: [held(szi)]);
        await typeOnKeypad(tester, '660');
        expect(barPrimaryLabel(tester), 'Flip to $other · \$660.00');
        expect(
            note(tester),
            'You hold a $side of 0.01 BTC — this closes it and opens a '
            '$other of 0.001 BTC');
        expect(barPrimaryEnabled(tester), isTrue);
        await tester.pumpWidget(const SizedBox.shrink());
      });

      testWidgets('a flip whose new $other is under the minimum offers it',
          (tester) async {
        await _pumpSlip(tester, isLong: !long, positions: [held(szi)]);
        await typeOnKeypad(tester, '605');
        // 0.00008 BTC past the position is about \$5: under the minimum.
        final min = minimum(tester)!;
        expect(barPrimaryLabel(tester), min);
        final amount = double.parse(min.replaceFirst(r'Minimum $', ''));
        expect(amount, greaterThan(610));
        await tapBarPrimary(tester);
        expect(barPrimaryLabel(tester), startsWith('Flip to $other'));
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  });

  group('an empty ticket', () {
    // The ticket's one action is the bar (a sheet over it may carry
    // another button of its own, never the bar's).
    String typed(WidgetTester tester) => tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .amountText;
    String minimum(WidgetTester tester) => tester
        .widget<BigAmountDisplay>(find.byType(BigAmountDisplay))
        .minimumLabel!
        .replaceFirst(r'Minimum $', '');

    testWidgets('opens at zero and types from there, nothing to delete',
        (tester) async {
      await _pumpSlip(tester);
      expect(typed(tester), '');
      // The amount, and the fee figure under it.
      expect(find.text(r'$0'), findsNWidgets(2));
      final pad = find.byType(AmountKeypad);
      for (final key in ['2', '5']) {
        await tester.tap(find.descendant(of: pad, matching: find.text(key)));
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(typed(tester), '25');
      expect(barPrimaryLabel(tester), r'Long $25.00');
      expect(barPrimaryEnabled(tester), isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('the button names the minimum and a tap places exactly it',
        (tester) async {
      final events = <(String, Map<String, Object?>?)>[];
      TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
      addTearDown(() => TrackingService.debugTrackObserver = null);
      final gate = _StopAtConfirm();
      RuntimeCapabilitiesService.debugInstance = gate;
      addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
      await _pumpSlip(tester);
      final min = minimum(tester);
      expect(min, '10.26');
      expect(barPrimaryLabel(tester), _emptyOrder);
      expect(barPrimaryEnabled(tester), isTrue);
      await tapBarPrimary(tester);
      // The minimum went into the figure and on into the normal confirm,
      // whose gate stopped it with its sheet.
      expect(typed(tester), min);
      expect(gate.checks, 1);
      expect(find.text('Investing unavailable'), findsOneWidget);
      expect(scopeLabel(tester), 'Long \$$min');
      await tester.pumpWidget(const SizedBox.shrink());
      final abandoned =
          events.lastWhere((e) => e.$1 == 'hyperliquid_order_slip_abandoned');
      expect(abandoned.$2?['amount_method'], 'min_direct');
    });

    testWidgets('typing turns the button into the typed order and its checks',
        (tester) async {
      await _pumpSlip(tester);
      final min = minimum(tester);
      await _typeOnKeypad(tester, '1');
      expect(barPrimaryLabel(tester), 'Minimum \$$min');
      await _typeOnKeypad(tester, '20');
      expect(barPrimaryLabel(tester), r'Long $20.00');
      expect(barPrimaryEnabled(tester), isTrue);
      await _typeOnKeypad(tester, '600');
      expect(barPrimaryLabel(tester), r'Long $600.00');
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'less in Investments than the minimum: the one button says "Add '
        '\$X · the order" from the start', (tester) async {
      await _pumpSlip(tester, available: 5);
      expect(typed(tester), '');
      // Nothing typed: the order's short name; the tap tops up first.
      expect(barPrimaryLabel(tester), _emptyOrder);
      expect(barPrimaryEnabled(tester), isTrue);
      // One action, the bar: no Add or Deposit button drawn on the ticket.
      expect(
          find.descendant(
              of: find.byType(HlOrderSlipSheet),
              matching: find.byType(AppButton)),
          findsNothing);
      expect(findBarPrimary(), findsOneWidget);
      expect(find.textContaining(RegExp(r'^Add \$')), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets(
        'less than the minimum with the deposit withheld: the shut door '
        'still says where the money goes', (tester) async {
      await _pumpSlip(tester, available: 5, blocked: {'hyperliquid.deposit'});
      expect(barPrimaryLabel(tester), 'Add money to Dollars');
      expect(barPrimaryEnabled(tester), isFalse);
      // The door is shut here, so nothing opens over the ticket.
      await tapBarPrimary(tester);
      expect(find.byType(HlOrderSlipSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
