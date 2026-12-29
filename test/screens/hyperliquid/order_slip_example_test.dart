import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_orderbook_provider.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/swap_orders_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/shared/amount_keypad_panel.dart';
import 'package:kute/screens/shared/market_side_toggle.dart';
import 'package:kute/services/exposure_example.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:money2/money2.dart';

import '../../helpers/fake_swap_orders.dart';
import '../../helpers/runtime_policy_fixture.dart';
import '../../helpers/shell_bar_harness.dart';

const _example =
    ExposureExample(asset: 'NATGAS', marginCents: 2000, leverage: 5);
const _market = HlMarket(
  coin: 'NATGAS',
  wireCoin: 'xyz:NATGAS',
  assetId: 110001,
  kind: HlMarketKind.perp,
  szDecimals: 2,
  maxLeverage: 10,
  onlyIsolated: true,
  markPx: 2.5,
  midPx: 2.5,
  prevDayPx: 2.5,
  dayNtlVlm: 0,
  category: 'commodities',
  dex: 'xyz',
);

class _Prices extends HlLivePricesNotifier {
  @override
  HlLivePriceState build() => const HlLivePriceState(mids: {'NATGAS': 2.5});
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

class _Account extends HlAccountNotifier {
  @override
  Future<HlAccountSnapshot> build() async => HlAccountSnapshot(
        accountValue: 100,
        withdrawable: 100,
        totalMarginUsed: 0,
        positions: const [],
        positionDexes: const {'', 'xyz'},
        spotBalances: const [],
      );
}

class _NoOrder extends PendingHyperliquidOrderNotifier {
  @override
  PendingHlOrderIntent? build() => null;
}

Future<void> _frames(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<ProviderContainer> _show(
    WidgetTester tester, Set<String> blocked) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  installShellBar();
  final policy = runtimePolicyFixture(allowReason: 'allowed', blocked: blocked);
  await policy.refresh();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      runtimeCapabilitiesProvider.overrideWith((ref) {
        policy.addListener(ref.notifyListeners);
        ref.onDispose(policy.dispose);
        return policy;
      }),
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: false,
            wallets: const [],
          ))),
      hyperliquidLivePricesProvider.overrideWith(_Prices.new),
      hyperliquidAccountProvider.overrideWith(_Account.new),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      hyperliquidOrderbookProvider
          .overrideWith((_, __) => Stream.value(const HlOrderBookState())),
      hyperliquidOiCappedProvider.overrideWith((_, __) async => <String>{}),
      pendingHyperliquidOrderProvider.overrideWith(_NoOrder.new),
      swapOrdersProvider.overrideWith((_) => FakeSwapOrders()),
      aiEnabledProvider.overrideWith((_) async => false),
      currencyProvider.overrideWith((_) => _Currency()),
      usdBalanceProvider.overrideWith((_) => 100),
    ],
    child: shellBarApp(home: const Scaffold(body: SizedBox.expand())),
  ));
  final context = tester.element(find.byType(Scaffold).first);
  final container = ProviderScope.containerOf(context);
  HlOrderSlipSheet.showExample(context, market: _market, example: _example);
  await _frames(tester);
  return container;
}

Finder _key(String key) => find.byKey(ValueKey(key));

void _checkPreview(WidgetTester tester,
    {required bool blocked, String amount = '20'}) {
  expect(find.byType(HlOrderSlipSheet), findsOneWidget);
  expect(
      tester.widget<BigAmountDisplay>(find.byType(BigAmountDisplay)).amountText,
      amount);
  final chip = tester.widget<AmountActionChip>(_key('hl-example-leverage'));
  expect(chip.label, '5×');
  expect(chip.onTap, isNull);
  if (blocked) {
    expect(chip.icon, Icons.lock_outline_rounded);
    expect(find.text("Leverage isn't available right now."), findsOneWidget);
  } else {
    expect(find.text('40 NATGAS'), findsOneWidget);
  }
  expect(_key('slip-advanced-button'), findsNothing);
  expect(_key('order-slip-leverage-slider'), findsNothing);
  expect(_key('hl-example-block'), blocked ? findsOneWidget : findsNothing);
  for (final name in ['order-slip-size-tile', 'order-slip-fee-tile']) {
    expect(_key(name), blocked ? findsNothing : findsOneWidget);
  }
  expect(barPrimaryContext(tester).source, 'exposure_preview');
  expect(barPrimaryLabel(tester), 'Done');
  expect(barPrimaryEnabled(tester), isTrue);
  expect(tester.takeException(), isNull);
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    AffiliateService.debugSessionToken = 'test-session';
  });
  tearDown(() => AffiliateService.debugSessionToken = null);

  testWidgets(
      'a blocked preview keeps the requested amount and multiplier while editing locally',
      (tester) async {
    final container = await _show(tester, {kHlLeverageCapability});
    _checkPreview(tester, blocked: true);
    final toggle = find.byType(MarketSideToggle);
    expect(tester.widget<MarketSideToggle>(toggle).isUp, isTrue);
    await tester.tap(find.descendant(of: toggle, matching: find.text('Short')));
    await _frames(tester);
    expect(tester.widget<MarketSideToggle>(toggle).isUp, isFalse);
    final pad = find.byType(AmountKeypad);
    await tester.tap(find.descendant(
        of: pad, matching: find.byIcon(Icons.backspace_rounded)));
    await tester.pump();
    await tester.tap(find.descendant(of: pad, matching: find.text('5')));
    await _frames(tester);
    _checkPreview(tester, blocked: true, amount: '25');
    await tapBarPrimary(tester, settle: false);
    await _frames(tester);
    expect(find.byType(HlOrderSlipSheet), findsNothing);
    expect(container.read(pendingHyperliquidOrderProvider), isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'policy withdrawal removes size and fee from an already open preview',
      (tester) async {
    final blocked = <String>{};
    final container = await _show(tester, blocked);
    _checkPreview(tester, blocked: false);
    blocked.add(kHlLeverageCapability);
    await container.read(runtimeCapabilitiesProvider).refresh(fresh: true);
    await _frames(tester);
    _checkPreview(tester, blocked: true);
    expect(container.read(pendingHyperliquidOrderProvider), isNull);
  });
}
