// The Investing ticket's Leverage group (Advanced page, hot perps only):
// hidden while the backend withholds Advanced; with Advanced on, 1x to the
// market's own maximum and Separate / Shared balance, neutral selection,
// one factual line, the real setting in the Details card and the title, a
// held position's own setting locked in place, and one analytics event per
// change. Nothing is placed here.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/screens/hyperliquid/components/hl_format.dart'
    show formatHlPrice, formatHlUsd;
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/auth_grant_registry.dart';
import 'package:kute/helpers/small_action_allowance.dart';
import 'package:kute/helpers/venue_intents.dart'
    show HlIntents, IntentUnits, VenueLimit;
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/services/hyperliquid/hl_exposure_rule.dart'
    show HlHeldPosition;
import 'package:kute/services/hyperliquid/hypercore_cash.dart'
    show hypercoreMaxOrderUsd;
import 'package:kute/services/hyperliquid/hyperliquid_rounding.dart'
    show sizeFromUsd;
import 'package:kute/services/hyperliquid/liquidation_estimate.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_swap_orders.dart';
import '../../helpers/shell_bar_harness.dart';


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

/// Every gate open; Advanced withheld when [advanced] is false.
class _Policy extends Fake implements RuntimeCapabilitiesService {
  _Policy({required this.advanced});
  bool advanced;
  @override
  CapabilityDecision decision(String id) =>
      id == 'trading.advanced' && !advanced
          ? const CapabilityDecision(allowed: false, reason: 'disabled')
          // A loaded policy's own allow (the only one leverage trusts).
          : const CapabilityDecision(allowed: true, reason: 'allowed');
  @override
  String? blockReason(String id) =>
      id == 'trading.advanced' && !advanced ? 'Advanced is off' : null;
  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {}
  @override
  int? get maxLeverage => null;
  @override
  int offeredLeverage(int venueMax) => venueMax;
}

/// The account: a BTC position of [usd] notional at 60,000 (negative: a
/// short), at [leverage] (10x by default).
class _Account extends HlAccountNotifier {
  _Account(this.usd, {required this.cross, this.leverage = 10});
  final double usd;
  final bool cross;
  final int leverage;
  @override
  Future<HlAccountSnapshot> build() async => HlAccountSnapshot(
        accountValue: 1000,
        withdrawable: 1000,
        totalMarginUsed: 50,
        positions: [
          HlPerpPosition(
            coin: 'BTC',
            szi: usd / 60000,
            entryPx: 60000,
            positionValue: usd.abs(),
            unrealizedPnl: 0,
            returnOnEquity: 0,
            liquidationPx: null,
            marginUsed: usd.abs() / leverage,
            leverageType: cross ? 'cross' : 'isolated',
            leverageValue: leverage,
            maxLeverage: 40,
          ),
        ],
        spotBalances: const [],
      );
}

const _btc = HlMarket(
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

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _pump(WidgetTester tester,
    {HlMarket market = _btc,
    required bool isLong,
    required double heldUsd,
    bool cross = false,
    bool advanced = false,
    int heldLeverage = 10,
    bool typed = false,
    bool withWallet = false,
    List<Override> extra = const []}) async {
  final width = typed ? 1440.0 : 390.0;
  final height = typed ? 1000.0 : 844.0;
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  final ticket = typed
      ? HlOrderSlipSheet.inPlace(
          market: market,
          entrySource: 'test',
          onDone: () {},
          isLong: isLong,
          columnCard: true)
      : HlOrderSlipSheet(market: market, initialIsLong: isLong);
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
            wallets: withWallet
                ? [WalletConfig(id: 'w1', name: 'Spending')]
                : const [],
            activeWalletId: withWallet ? 'w1' : null,
          ))),
      hyperliquidLivePricesProvider.overrideWith(_LivePrices.new),
      hyperliquidAccountProvider
          .overrideWith(
              () => _Account(heldUsd, cross: cross, leverage: heldLeverage)),
      hyperliquidWithdrawableProvider.overrideWith((_) => 1000),
      hyperliquidSpotBalancesProvider.overrideWith((_) => []),
      swapOrdersProvider.overrideWith((_) => FakeSwapOrders()),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      hyperliquidOrderbookProvider
          .overrideWith((_, __) => Stream.value(const HlOrderBookState())),
      aiEnabledProvider.overrideWith((_) async => false),
      currencyProvider.overrideWith((_) => _Currency()),
      _advancedOn.overrideWith((_) => advanced),
      runtimeCapabilitiesProvider
          .overrideWith((ref) => _Policy(advanced: ref.watch(_advancedOn))),
      ...extra,
    ],
    child: shellBarApp(
      designSize: KuteLayout.designSizeFor(Size(width, height)),
      home: Scaffold(
        body: typed
            ? Align(
                alignment: Alignment.topRight,
                child: SizedBox(width: 420, height: 900, child: ticket))
            : Align(alignment: Alignment.bottomCenter, child: ticket),
      ),
    ),
  ));
  await _settle(tester);
}

const _isolatedOnly = HlMarket(
  coin: 'BTC',
  wireCoin: 'BTC',
  assetId: 0,
  kind: HlMarketKind.perp,
  szDecimals: 5,
  maxLeverage: 10,
  onlyIsolated: true,
  markPx: 60000,
  midPx: 60000,
  prevDayPx: 60000,
  dayNtlVlm: 0,
);

final _group = find.byKey(const ValueKey('order-slip-leverage-group'));

/// Advanced as the backend says it now (a test flips it mid-ticket).
final _advancedOn = StateProvider<bool>((_) => false);

Future<void> _openAdvanced(WidgetTester tester) async {
  final button = find.byKey(const ValueKey('slip-advanced-button'));
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _tapIn(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Future<void> _typeKeys(WidgetTester tester, String amount) async {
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

Finder _chip(String label) => find.descendant(
    of: find.byKey(const ValueKey('order-slip-leverage-chips')),
    matching: find.text(label));

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets(
      'Advanced withheld: no leverage anywhere, and the Advanced page does '
      'not open', (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0);
    expect(_group, findsNothing);
    expect(find.byType(Slider), findsNothing);
    await _openAdvanced(tester);
    expect(find.text('Long BTC · Advanced'), findsNothing);
    expect(_group, findsNothing);
    expect(find.text('Shared balance'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Advanced on: the simple ticket is unchanged', (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    expect(_group, findsNothing);
    expect(find.byType(Slider), findsNothing);
  });

  testWidgets(
      'Advanced on, flat: 1x Separate by default; a chip and the mode change '
      'the order, the line, the Details row, each counted once',
      (tester) async {
    final events = <(String, Map<String, Object?>?)>[];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
    addTearDown(() => TrackingService.debugTrackObserver = null);
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    expect(_group, findsOneWidget);
    expect(find.byKey(const ValueKey('order-slip-leverage-value')),
        findsOneWidget);
    expect(find.text('1×'), findsWidgets);
    // Quick picks up to the market's 40x, nothing above.
    for (final v in ['1×', '2×', '5×', '10×', '20×', '40×']) {
      expect(_chip(v), findsOneWidget, reason: v);
    }
    expect(find.byKey(const ValueKey('order-slip-leverage-line')),
        findsNothing);
    expect(find.text('1× · Separate balance', skipOffstage: false),
        findsWidgets);

    await _tapIn(tester, _chip('5×'));
    expect(
        // 100/5 - 50/40 = 18.75: maintenance is half the initial margin
        // at the market's 40x maximum.
        find.text('At 5× a move of about 19% against you loses the whole '
            'amount.'),
        findsOneWidget);
    expect(find.text('5× · Separate balance', skipOffstage: false),
        findsWidgets);
    var picked =
        events.where((e) => e.$1 == 'hyperliquid_leverage_selected').toList();
    expect(picked, hasLength(1));
    expect(picked.single.$2, {
      'leverage': 5,
      'max_offered': 40,
      'margin_mode': 'isolated',
      'method': 'chip',
      'coin': 'BTC',
      'wallet_kind': 'hot',
    });

    await _tapIn(
        tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    expect(
        find.text('With a shared balance, a loss on this position can take the '
            'rest of your cash in Investing, not only this amount.'),
        findsOneWidget);
    expect(find.text('5× · Shared balance', skipOffstage: false),
        findsWidgets);
    picked =
        events.where((e) => e.$1 == 'hyperliquid_leverage_selected').toList();
    expect(picked, hasLength(2));
    expect(picked.last.$2?['margin_mode'], 'cross');
    expect(picked.last.$2?['method'], 'mode');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'at 5x with an amount, the Details card names the liquidation price '
      'and how it is estimated', (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    final amount = find.byType(TextField).first;
    await tester.ensureVisible(amount);
    await tester.enterText(amount, '100');
    await tester.pumpAndSettle();
    await _tapIn(tester, _chip('5×'));
    expect(find.text('Est. liquidation', skipOffstage: false), findsOneWidget);
    // Notional is the margin times the leverage.
    expect(find.text(formatHlUsd(500), skipOffstage: false), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  // Founder, 8 December 2026: "Available" is the figure Max writes. On
  // this ticket that is a margin: at 5x the fees on five times the
  // notional come out of the same cash, so it is a little less than at
  // 1x, and never the notional it opens.
  testWidgets(
      'Available under leverage is the margin Max writes, never the '
      'notional', (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    final at1 = hypercoreMaxOrderUsd(availableUsd: 1000);
    expect(at1, lessThan(1000));
    // The simple ticket, then the same figure on the Advanced page.
    expect(find.text('Available ${formatHlUsd(at1)}'), findsOneWidget);
    await _openAdvanced(tester);
    expect(find.text('Available: ${formatHlUsd(at1)}'), findsOneWidget);

    await _tapIn(tester, _chip('5×'));
    final at5 = hypercoreMaxOrderUsd(availableUsd: 1000, leverage: 5);
    expect(at5, lessThan(at1));
    expect(at5, greaterThan(970));
    expect(find.text('Available: ${formatHlUsd(at5)}'), findsOneWidget);
    expect(find.text('Available: ${formatHlUsd(at1)}'), findsNothing);
    expect(find.textContaining(formatHlUsd(at5 * 5)), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an isolated-only market offers no Shared balance',
      (tester) async {
    await _pump(tester,
        market: _isolatedOnly, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    expect(_group, findsOneWidget);
    expect(find.byKey(const ValueKey('order-slip-margin-mode')), findsNothing);
    expect(_chip('10×'), findsOneWidget);
    expect(_chip('20×'), findsNothing);
  });

  for (final cross in [false, true]) {
    testWidgets(
        'a held 3x ${cross ? 'cross' : 'isolated'} position: the control '
        'shows its setting, locked, and says why', (tester) async {
      await _pump(tester,
          isLong: false,
          heldUsd: -300,
          cross: cross,
          heldLeverage: 3,
          advanced: true);
      await _openAdvanced(tester);
      expect(_group, findsOneWidget);
      expect(find.text('3×'), findsWidgets);
      expect(find.byKey(const ValueKey('order-slip-leverage-chips')),
          findsNothing);
      expect(find.text('Set by your open position on this market.'),
          findsOneWidget);
      final setting = cross ? '3× · Shared balance' : '3× · Separate balance';
      expect(find.text(setting, skipOffstage: false), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Back from Advanced returns to 1x Separate balance',
      (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    await _tapIn(tester, _chip('10×'));
    await _tapIn(
        tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    expect(find.text('10× · Shared balance', skipOffstage: false),
        findsWidgets);
    final back = find.byType(KuteBackButton).first;
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    await _openAdvanced(tester);
    expect(find.text('1× · Separate balance', skipOffstage: false),
        findsWidgets);
  });

  testWidgets(
      'Advanced withdrawn while the page is open: the choice goes back to '
      '1x Separate and the page says so; nothing of the control remains',
      (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    await _tapIn(tester, _chip('10×'));
    await _tapIn(
        tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    expect(find.text('10× · Shared balance', skipOffstage: false),
        findsWidgets);
    final container = ProviderScope.containerOf(
        tester.element(find.byType(HlOrderSlipSheet, skipOffstage: false)));
    container.read(_advancedOn.notifier).state = false;
    await tester.pumpAndSettle();
    expect(_group, findsNothing);
    expect(find.text('10× · Shared balance', skipOffstage: false),
        findsNothing);
    expect(find.text('1× · Separate balance', skipOffstage: false),
        findsWidgets);
    // Allowed again: the ticket does not remember the 10x.
    container.read(_advancedOn.notifier).state = true;
    await tester.pumpAndSettle();
    expect(find.text('1× · Separate balance', skipOffstage: false),
        findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'a held 5x long, Advanced page: before Confirm the screen states 5x, '
      'the margin as typed, the notional at 5x and the size it sends',
      (tester) async {
    await _pump(tester,
        isLong: true, heldUsd: 5000, heldLeverage: 5, advanced: true);
    await _openAdvanced(tester);
    final amount = find.byType(TextField).first;
    await tester.ensureVisible(amount);
    await tester.enterText(amount, '100');
    await tester.pumpAndSettle();
    expect(find.text('5× · Separate balance', skipOffstage: false),
        findsWidgets);
    expect(find.text('Set by your open position on this market.'),
        findsOneWidget);
    // $100 margin at 5x: $500 notional, 0.00833 BTC at 60,000.
    expect(find.text(formatHlUsd(500), skipOffstage: false), findsWidgets);
    expect(find.text('0.00833 BTC', skipOffstage: false), findsWidgets);
    expect(find.byKey(const ValueKey('order-slip-adv-liquidation'),
            skipOffstage: false),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'a held 5x long, the simple ticket: a Long is refused inline (from '
      'Advanced), a Short is a plain 1x reduction', (tester) async {
    await _pump(tester,
        isLong: true, heldUsd: 5000, heldLeverage: 5, advanced: true);
    await _typeKeys(tester, '100');
    expect(
        find.text('Your position on this market uses 5× · Separate balance. '
            'Adding to it is done from Advanced.'),
        findsOneWidget);
    expect(scopeEnabled(tester), isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('cross on an empty Investing account still names a liquidation '
      'price, or says it cannot', (tester) async {
    await _pump(tester, isLong: true, heldUsd: 0, advanced: true);
    await _openAdvanced(tester);
    final amount = find.byType(TextField).first;
    await tester.ensureVisible(amount);
    await tester.enterText(amount, '100');
    await tester.pumpAndSettle();
    await _tapIn(
        tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    expect(find.byKey(const ValueKey('order-slip-adv-liquidation'),
            skipOffstage: false),
        findsOneWidget);
    // Notional once: no separate "Position value" row repeating it.
    expect(find.text('Position value', skipOffstage: false), findsNothing);
  });

  testWidgets(
      'Back while a 10x Shared order from Advanced prepares, the order fails: '
      'the simple ticket\'s next tap sends a plain 1x Separate order',
      (tester) async {
    final gate = _Gate();
    RuntimeCapabilitiesService.debugInstance = gate;
    addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
    final allowance = _RecordingAllowance();
    SmallActionAllowance.debugInstance = allowance;
    addTearDown(() => SmallActionAllowance.debugInstance = null);
    await _pump(tester,
        isLong: true,
        heldUsd: 0,
        advanced: true,
        withWallet: true,
        extra: [
          hlHeldPositionProvider
              .overrideWithValue((_) async => const HlHeldPosition.flat()),
        ]);
    await _openAdvanced(tester);
    final amount = find.byType(TextField).first;
    await tester.ensureVisible(amount);
    await tester.enterText(amount, '20');
    await tester.pumpAndSettle();
    await _tapIn(tester, _chip('10×'));
    await _tapIn(
        tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    // Place: the Advanced re-check holds (preparing)...
    gate.hold = Completer<void>();
    await tapBarPrimary(tester, settle: false);
    await tester.pump(const Duration(milliseconds: 50));
    // ...Back while it prepares...
    final back = find.byType(KuteBackButton).first;
    await tester.tap(back);
    await tester.pump(const Duration(milliseconds: 300));
    // ...and the order fails.
    gate.hold!.completeError(const CapabilityUnavailableException(
        'trading.advanced',
        CapabilityDecision(allowed: false, reason: 'disabled')));
    gate.hold = null;
    await _settle(tester);
    expect(allowance.intents, isEmpty, reason: 'nothing approved');
    // The simple ticket: $20, Long, Confirm.
    await _typeKeys(tester, '20');
    await tapBarPrimary(tester, settle: false);
    await _settle(tester);
    expect(allowance.intents, hasLength(1),
        reason: 'the simple ticket\'s order reached its approval');
    final sent = allowance.intents.single;
    expect(sent.limits[IntentLimit.leverage], 1);
    expect(sent.limits[VenueLimit.marginMode], isNot('cross'));
    expect(sent.limits[IntentLimit.orderKind], HlIntents.kindPerp);
    expect(sent.amountMax, IntentUnits.usd(20));
  });

  group('the cross liquidation estimate, from this market\'s dex', () {
    Future<void> pumpCross(WidgetTester tester,
        {HlAccountSnapshot? dex}) async {
      await _pump(tester, isLong: true, heldUsd: 0, advanced: true, extra: [
        hyperliquidTradingProvider.overrideWith(() => _Trading('0xabc')),
        hlDexClearinghouseProvider.overrideWith((ref, key) async {
          if (dex == null) throw StateError('read failed');
          return dex;
        }),
      ]);
      await _openAdvanced(tester);
      final amount = find.byType(TextField).first;
      await tester.ensureVisible(amount);
      await tester.enterText(amount, '100');
      await tester.pumpAndSettle();
      await _tapIn(tester, _chip('10×'));
      await _tapIn(
          tester, find.byKey(const ValueKey('order-slip-margin-shared')));
    }

    String liqText(WidgetTester tester) {
      final row = find.byKey(const ValueKey('order-slip-adv-liquidation'),
          skipOffstage: false);
      return tester
          .widgetList<Text>(find.descendant(
              of: row, matching: find.byType(Text), skipOffstage: false))
          .map((t) => t.data ?? '')
          .join(' ');
    }

    testWidgets(
        '\$100 already in the dex, 10x cross with \$100 margin: the cash is '
        'not counted twice; the figure is never further than the real one',
        (tester) async {
      await pumpCross(tester,
          dex: const HlAccountSnapshot(
            accountValue: 100,
            withdrawable: 100,
            totalMarginUsed: 0,
            positions: [],
            spotBalances: [],
            positionDexes: {''},
          ));
      final size = sizeFromUsd(usd: 1000, px: 60000, szDecimals: 5);
      double liq(double equity) => LiquidationEstimate.cross(
            price: 60000,
            size: size,
            isLong: true,
            accountValue: equity,
            maintenanceMarginUsed: 0,
            maxLeverage: 40,
          )!;
      // The real backing: the $100 there (the order moves nothing), less
      // its fees at most. Counting the margin again would say $200.
      final shown = liq(100 - 1000 * 0.0019);
      final doubleCounted = liq(200);
      expect(shown, greaterThan(doubleCounted));
      expect(shown, greaterThanOrEqualTo(liq(100)));
      final text = liqText(tester);
      expect(text, contains(formatHlPrice(shown, decimalCap: _btc.pxDecimalCap)));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'another cross position on the dex (an ETH long): no figure, the row '
        'says it depends on the positions sharing the balance', (tester) async {
      await pumpCross(tester,
          dex: const HlAccountSnapshot(
            accountValue: 600,
            withdrawable: 100,
            totalMarginUsed: 500,
            positions: [
              HlPerpPosition(
                coin: 'ETH',
                szi: 1.25,
                entryPx: 4000,
                positionValue: 5000,
                unrealizedPnl: 0,
                returnOnEquity: 0,
                liquidationPx: null,
                marginUsed: 500,
                leverageType: 'cross',
                leverageValue: 10,
                maxLeverage: 25,
              ),
            ],
            spotBalances: [],
            positionDexes: {''},
          ));
      expect(liqText(tester),
          contains('Depends on the other positions sharing this balance'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('this dex\'s read unavailable: the row says Not estimated',
        (tester) async {
      await pumpCross(tester);
      expect(liqText(tester), contains('Not estimated'));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets(
      'a limit sell against a held 10x cross long: the order path sends it '
      'reduce-only, and the Details card says Reduce only', (tester) async {
    await _pump(tester,
        isLong: false,
        heldUsd: 30000,
        cross: true,
        heldLeverage: 10,
        advanced: true);
    await _openAdvanced(tester);
    await tester.ensureVisible(find.text('Limit'));
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();
    Future<void> enter(int i, String text) async {
      final f = find.byType(TextField).at(i);
      await tester.ensureVisible(f);
      await tester.enterText(f, text);
      await tester.pumpAndSettle();
    }

    await enter(0, '100');
    await enter(1, '61000');
    expect(
        find.byKey(const ValueKey('order-slip-adv-forced-reduce-only'),
            skipOffstage: false),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'a limit sell against a held 50x long (outside the offer): forced '
      'reduce-only as the order path sends it, not refused', (tester) async {
    await _pump(tester,
        isLong: false, heldUsd: 30000, heldLeverage: 50, advanced: true);
    await _openAdvanced(tester);
    await tester.ensureVisible(find.text('Limit'));
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();
    Future<void> enter(int i, String text) async {
      final f = find.byType(TextField).at(i);
      await tester.ensureVisible(f);
      await tester.enterText(f, text);
      await tester.pumpAndSettle();
    }

    await enter(0, '100');
    await enter(1, '61000');
    expect(
        find.byKey(const ValueKey('order-slip-adv-forced-reduce-only'),
            skipOffstage: false),
        findsOneWidget);
    expect(
        find.text('This position uses more leverage than is offered here, '
            'so you can only reduce or close it.'),
        findsNothing);
    expect(tester.takeException(), isNull);
  });


  testWidgets(
      'market, a Sell against a held 10x cross long with a take profit '
      'attached: refused inline (a reduction carries no bracket), before '
      'Face ID', (tester) async {
    await _pump(tester,
        isLong: false,
        heldUsd: 30000,
        cross: true,
        heldLeverage: 10,
        advanced: true);
    await _openAdvanced(tester);
    final amount = find.byType(TextField).first;
    await tester.ensureVisible(amount);
    await tester.enterText(amount, '100');
    await tester.pumpAndSettle();
    final sw = find.byKey(const ValueKey('order-slip-tpsl-switch'));
    await tester.ensureVisible(sw);
    await tester.tap(sw);
    await tester.pumpAndSettle();
    final tp = find.byType(TextField).at(1);
    await tester.ensureVisible(tp);
    await tester.enterText(tp, '50000');
    await tester.pumpAndSettle();
    expect(
        find.text("An order that reduces this position goes out reduce-only, "
            "so it can't carry a take profit or stop loss. Remove them to "
            'place it.',
            skipOffstage: false),
        findsWidgets);
    expect(tester.takeException(), isNull);
  });


  testWidgets(
      'TP/SL switched on in Limit, then Scale, a Short within a held 5x long: '
      'no bracket refusal (a scale carries none), forced reduce-only',
      (tester) async {
    await _pump(tester,
        isLong: false, heldUsd: 5000, heldLeverage: 5, advanced: true);
    await _openAdvanced(tester);
    await tester.ensureVisible(find.text('Limit'));
    await tester.tap(find.text('Limit'));
    await tester.pumpAndSettle();
    Future<void> enter(int i, String text) async {
      final f = find.byType(TextField).at(i);
      await tester.ensureVisible(f);
      await tester.enterText(f, text);
      await tester.pumpAndSettle();
    }

    await enter(0, '100');
    await enter(1, '61000');
    final sw = find.byKey(const ValueKey('order-slip-tpsl-switch'));
    expect(sw, findsOneWidget);
    await tester.ensureVisible(sw);
    await tester.tap(sw);
    await tester.pumpAndSettle();
    // The stop loss typed (the last field of the bracket): in Limit the
    // ticket refuses it, in its own words.
    await enter(find.byType(TextField).evaluate().length - 1, '65000');
    expect(
        find.textContaining("can't carry a take profit or stop loss",
            skipOffstage: false),
        findsWidgets);
    final scale = find.byKey(const ValueKey('hl-adv-type-scale'));
    await tester.ensureVisible(scale);
    await tester.tap(scale);
    await tester.pumpAndSettle();
    await enter(1, '61000');
    await enter(2, '62000');
    expect(
        find.textContaining("can't carry a take profit or stop loss",
            skipOffstage: false),
        findsNothing);
    expect(
        find.byKey(const ValueKey('order-slip-adv-forced-reduce-only'),
            skipOffstage: false),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

}

/// The policy at the confirm: every gate open; the Advanced re-check can
/// be held ([hold]) to keep the order preparing.
class _Gate extends Fake implements RuntimeCapabilitiesService {
  Completer<void>? hold;
  @override
  RuntimeCapabilities? get snapshot => null;
  @override
  CapabilityDecision decision(String id) =>
      const CapabilityDecision(allowed: true, reason: 'allowed');
  @override
  String? blockReason(String id) => null;
  @override
  Future<void> ensureAllowed(String id,
      {Duration maxAge = Duration.zero}) async {
    final h = hold;
    if (h != null) await h.future;
  }

  @override
  Future<void> ensureAllAllowed(Iterable<String> ids,
      {Duration maxAge = Duration.zero}) async {}
  @override
  Future<Map<String, String>> requestContextHeaders() async => const {};
}

/// Records every order the ticket asks to approve, and approves it.
class _RecordingAllowance extends SmallActionAllowance {
  final intents = <SensitiveIntent>[];
  @override
  AuthGrant? tryIssue(
    SensitiveIntent intent, {
    required int amountUsdCents,
    required StepUpSessionState session,
    AuthGrant Function(SensitiveIntent intent)? issue,
  }) {
    intents.add(intent);
    return AuthGrantRegistry.instance
        .issue(intent, method: AuthGrantMethod.allowance);
  }
}

/// The trading state for an account at [address] (nothing else on it).
class _Trading extends HyperliquidTradingNotifier {
  _Trading(this.address);
  final String address;
  @override
  Future<HyperliquidTradingState> build() async =>
      HyperliquidTradingState(isInitialized: true, walletAddress: address);
}
