import 'package:flutter_test/flutter_test.dart';
import 'package:kute/l10n/l10n.dart' show l10nForLanguage;
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/services/exposure_availability.dart';
import 'package:kute/services/runtime_capabilities_service.dart';

import '../helpers/runtime_policy_fixture.dart';

const gas = HlMarket(
  coin: 'NATGAS',
  wireCoin: 'xyz:NATGAS',
  assetId: 110001,
  kind: HlMarketKind.perp,
  szDecimals: 2,
  maxLeverage: 5,
  onlyIsolated: true,
  markPx: 3,
  midPx: 3,
  prevDayPx: 3,
  dayNtlVlm: 0,
  category: 'commodities',
  dex: 'xyz',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => AffiliateService.debugSessionToken = 'test-session');
  tearDown(() => AffiliateService.debugSessionToken = null);
  final en = l10nForLanguage('en');
  final pt = l10nForLanguage('pt');

  ExposureAvailability resolve(RuntimeCapabilitiesService policy,
          {HlMarket market = gas, int leverage = 5}) =>
      ExposureAvailability.resolve(
          policy: policy, market: market, leverage: leverage);

  test('unverified at launch, allowed after refresh, unverified after logout',
      () async {
    final policy = runtimePolicyFixture(allowReason: 'allowed');
    addTearDown(policy.dispose);
    final missing = resolve(policy);
    expect(missing.checking, isTrue);
    expect(missing.allowed, isFalse);
    expect(missing.message(en), en.capabilityPolicyUnavailable);
    expect(await policy.refresh(), isTrue);
    expect(resolve(policy).allowed, isTrue);
    expect(resolve(policy).message(en), isNull);
    AffiliateService.debugSessionToken = null;
    expect(resolve(policy).allowed, isFalse);
    expect(resolve(policy).checking, isTrue);
  });

  test('Advanced withdrawal blocks 5× without blocking 1×', () async {
    final blocked = <String>{};
    final policy =
        runtimePolicyFixture(allowReason: 'allowed', blocked: blocked);
    addTearDown(policy.dispose);
    await policy.refresh();
    expect(resolve(policy).allowed, isTrue);
    blocked.add(kHlLeverageCapability);
    await policy.refresh(fresh: true);
    final denied = resolve(policy);
    expect(denied.allowed, isFalse);
    expect(denied.checking, isFalse);
    expect(denied.message(en), en.hlLeverageNotAvailable);
    expect(denied.message(pt), pt.hlLeverageNotAvailable);
    expect(resolve(policy, leverage: 1).allowed, isTrue);
  });

  test('market limit applies exactly; a higher multiplier is never clamped',
      () async {
    final policy = runtimePolicyFixture(allowReason: 'allowed', maxLeverage: 1);
    addTearDown(policy.dispose);
    await policy.refresh();
    expect(resolve(policy).allowed, isTrue);
    final denied = resolve(policy, leverage: 6);
    expect(denied.allowed, isFalse);
    expect(denied.message(en), en.hlLeverageAboveMarketMax(5));
  });

  test('a regional trade block applies even at 1× and precedes Advanced',
      () async {
    final policy = runtimePolicyFixture(
      allowReason: 'allowed',
      blocked: {'hyperliquid.trade', kHlLeverageCapability},
      reasons: {'hyperliquid.trade': 'country_blocked'},
    );
    addTearDown(policy.dispose);
    await policy.refresh();
    for (final n in [1, 5]) {
      final result = resolve(policy, leverage: n);
      expect(result.allowed, isFalse);
      expect(result.message(en), en.capabilityRegionRestricted);
    }
  });

  test('a stock-only refusal names the reason and leaves gas alone', () async {
    final policy = runtimePolicyFixture(
      allowReason: 'allowed',
      blocked: {'hyperliquid.stocks'},
      decorations: {
        'hyperliquid.stocks': {'message': 'Equities unavailable'}
      },
    );
    addTearDown(policy.dispose);
    await policy.refresh();
    expect(resolve(policy).allowed, isTrue);
    final denied = resolve(policy, market: gas.copyWith(category: 'stocks'));
    expect(denied.allowed, isFalse);
    expect(denied.message(en), 'Equities unavailable');
  });

  test('coming soon is a refusal even with an allow', () async {
    final policy = runtimePolicyFixture(
        allowReason: 'allowed', comingSoon: {kHlLeverageCapability});
    addTearDown(policy.dispose);
    await policy.refresh();
    expect(resolve(policy).allowed, isFalse);
    expect(resolve(policy).message(en), en.capabilityComingSoon);
  });

  for (final reason in ['', 'offline_grace', 'country_unknown', 'other']) {
    test('an unverified allow ($reason) cannot enable leverage', () async {
      final policy = runtimePolicyFixture(allowReason: reason);
      addTearDown(policy.dispose);
      await policy.refresh();
      expect(resolve(policy).checking, isTrue);
      expect(resolve(policy).allowed, isFalse);
    });
  }
}
