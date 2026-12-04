// Leverage is locked unless the backend allows Advanced (founder,
// 30 November 2026: "the leverage is just literally hidden behind the
// advanced"; caps are Hyperliquid's own, the policy's maxLeverage is not
// applied). Locked (Advanced withheld, unknown, or no policy ever seen)
// every Investing order is 1x isolated, exactly as when leverage was
// blocked (14 October 2026). Unlocked, an order may carry up to the
// market's own maximum, isolated or cross where the market allows it.
//
// These tests hold the rule at every layer: the one place that decides
// (RuntimeCapabilitiesService.hlLeverageLimitsFor), the order notifier's
// leverage write, the intent a grant binds, the one exchange door every
// leverage write takes, the exposure rule, queued orders, the Ledger
// path and a scan of the sources. An order above what is offered when it
// is signed is refused, never lowered to fit.
//
// The real order path (funding, sizing at 5x, a held position never
// rewritten, Advanced withdrawn between ticket and placement) is driven in
// test/services/hyperliquid/hl_exposure_rule_test.dart; the ticket's
// control in test/screens/hyperliquid/order_slip_leverage_control_test.dart.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/constants/hyperliquid_constants.dart';
import 'package:kute/helpers/auth_grant.dart' show IntentLimit;
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/l10n.dart' show l10nForLanguage;
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/hyperliquid_model.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart'
    show hlLeverageChips, hlLeverageLossPct;
import 'package:kute/screens/ledger/hyperliquid/ledger_hl_execution_target.dart';
import 'package:kute/services/hyperliquid/hl_exposure_rule.dart';
import 'package:kute/services/hyperliquid/hyperliquid_exchange_service.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show EthPrivateKey;

const _perp = HlMarket(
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

/// A builder-dex perp that is isolated only (`marginMode: noCross`).
const _isolatedOnly = HlMarket(
  coin: 'xyz:TSLA',
  wireCoin: 'xyz:TSLA',
  assetId: 110000,
  kind: HlMarketKind.perp,
  szDecimals: 3,
  maxLeverage: 10,
  onlyIsolated: false,
  marginMode: 'noCross',
  markPx: 300,
  midPx: 300,
  prevDayPx: 300,
  dayNtlVlm: 0,
  dex: 'xyz',
);

HlPerpPosition _held({required int leverage, required bool cross}) =>
    HlPerpPosition(
      coin: 'BTC',
      szi: 0.01,
      entryPx: 60000,
      positionValue: 600,
      unrealizedPnl: 0,
      returnOnEquity: 0,
      liquidationPx: 55000,
      marginUsed: 600 / leverage,
      leverageType: cross ? 'cross' : 'isolated',
      leverageValue: leverage,
      maxLeverage: 40,
    );

/// The policy as the app reads it: `trading.advanced` allowed ([advanced])
/// or not; every other gate open.
class _Policy extends Fake implements RuntimeCapabilitiesService {
  bool advanced = false;
  bool comingSoon = false;

  /// The reason a positive Advanced decision carries ('' for a loaded
  /// policy's own allow).
  String allowReason = 'allowed';

  @override
  CapabilityDecision decision(String id) => id == 'trading.advanced'
      ? CapabilityDecision(
          allowed: advanced,
          comingSoon: comingSoon,
          reason: advanced ? allowReason : 'unknown_capability')
      : const CapabilityDecision(allowed: true);
}

/// `.clamp(1, <anything>maxLeverage)` across any whitespace or newlines.
final _venueMaxClamp = RegExp(
    r'\.clamp\(\s*1\s*,\s*[\w.!?]*[mM]axLeverage\w*\s*\)',
    multiLine: true);

void main() {
  late _Policy policy;
  setUp(() => RuntimeCapabilitiesService.debugInstance = policy = _Policy());
  tearDown(() => RuntimeCapabilitiesService.debugInstance = null);

  void unlock() => policy.advanced = true;

  test('the source scan catches a venue-max clamp spread over lines', () {
    const sample = '''
        final lev = widget.leverage
            .clamp(1, widget.market.offeredMaxLeverage)
            .toInt();
        final b = x.clamp(
            1,
            market.maxLeverage);
        final ok = requested.clamp(1, cap).toInt();
''';
    expect(_venueMaxClamp.allMatches(sample).length, 2);
  });

  test('the switch is trading.advanced, and it is not allowed offline', () {
    expect(kHlLeverageCapability, 'trading.advanced');
    expect(kOfflineAllowedCapabilities, isNot(contains('trading.advanced')));
  });

  group('locked (Advanced withheld): exactly 1x isolated, as when blocked',
      () {
    test('the offer, the clamp and the grant binding', () {
      expect(kHlLockedLeverage, 1);
      final service = RuntimeCapabilitiesService.instance;
      expect(service.hlLeverageUnlocked, isFalse);
      expect(service.hlLeverageLimitsFor(_perp), HlLeverageLimits.locked);
      expect(HlLeverageLimits.locked.unlocked, isFalse);
      expect(hlAppLeverage(40, _perp), 1);
      expect(hlAppLeverage(0, _perp), 1);
      expect(HlIntents.clampLeverage(_perp, 20), 1);
    });

    test('only a trusted allow unlocks: advisory, grace or offline allows '
        'are locked', () {
      policy.advanced = true;
      for (final reason in [
        'offline_grace',
        'country_unknown',
        'policy_unavailable',
        '',
        'something_new',
      ]) {
        policy.allowReason = reason;
        expect(RuntimeCapabilitiesService.instance.hlLeverageUnlocked, isFalse,
            reason: reason);
        expect(RuntimeCapabilitiesService.instance.hlLeverageLimitsFor(_perp),
            HlLeverageLimits.locked);
      }
      policy.allowReason = 'allowed';
      expect(RuntimeCapabilitiesService.instance.hlLeverageUnlocked, isTrue);
    });

    test('coming soon is locked too', () {
      policy
        ..advanced = true
        ..comingSoon = true;
      expect(RuntimeCapabilitiesService.instance.hlLeverageUnlocked, isFalse);
    });

    test('a flat market is written 1x isolated', () {
      final write = HyperliquidTradingNotifier.leverageWriteFor(
          _perp, const [], 1,
          limits: HlLeverageLimits.locked);
      expect(write, (leverage: 1, isCross: false));
    });

    test('more than 1x or cross is refused, never written lower', () {
      expect(
          () => HyperliquidTradingNotifier.leverageWriteFor(_perp, const [], 20,
              limits: HlLeverageLimits.locked),
          throwsA(isA<LeverageCapExceededException>()
              .having((e) => e.maxLeverage, 'cap', 1)
              .having((e) => e.marketMaximum, 'market', isFalse)));
      expect(
          () => HyperliquidTradingNotifier.leverageWriteFor(_perp, const [], 1,
              limits: HlLeverageLimits.locked, isCross: true),
          throwsA(isA<CrossMarginUnavailableException>()));
      expect(
          () => HyperliquidTradingNotifier.ensureOrderLeverage(_perp, 2, false,
              reduceOnly: false),
          throwsA(isA<LeverageCapExceededException>()));
      expect(
          () => HyperliquidTradingNotifier.ensureOrderLeverage(_perp, 1, true,
              reduceOnly: false),
          throwsA(isA<CrossMarginUnavailableException>()));
      // An exit makes no write: a held position's own leverage passes.
      HyperliquidTradingNotifier.ensureOrderLeverage(_perp, 10, true,
          reduceOnly: true);
    });

    for (final cross in [false, true]) {
      test(
          'an add to a 10x ${cross ? 'cross' : 'isolated'} position opened '
          'elsewhere writes nothing: that position is never rewritten', () {
        final write = HyperliquidTradingNotifier.leverageWriteFor(
            _perp, [_held(leverage: 10, cross: cross)], 1,
            limits: HlLeverageLimits.locked);
        expect(write, isNull);
      });
    }

    test('the locked refusal is a plain sentence, never "in your region"',
        () {
      final en = l10nForLanguage('en');
      expect(const LeverageCapExceededException(1).messageIn(en),
          allOf(en.hlLeverageNotAvailable, isNot(contains('region'))));
      expect(
          const LeverageCapExceededException(40, marketMaximum: true)
              .messageIn(en),
          allOf(en.hlLeverageAboveMarketMax(40), isNot(contains('region'))));
    });
  });

  group('unlocked (Advanced allowed): the market\'s own maximum', () {
    setUp(unlock);

    test('isolated or cross, up to the market maximum', () {
      final limits =
          RuntimeCapabilitiesService.instance.hlLeverageLimitsFor(_perp);
      expect(
          limits, const HlLeverageLimits(maxLeverage: 40, crossAllowed: true));
      expect(limits.unlocked, isTrue);
      expect(hlAppLeverage(5, _perp), 5);
      expect(
          HlIntents.openPosition(
                  walletId: 'w',
                  market: _perp,
                  isLong: true,
                  marginUsd: 50,
                  leverage: 5,
                  isCross: true)
              .limits[IntentLimit.leverage],
          5);
      expect(
          HyperliquidTradingNotifier.leverageWriteFor(_perp, const [], 5,
              limits: limits),
          (leverage: 5, isCross: false));
      expect(
          HyperliquidTradingNotifier.leverageWriteFor(_perp, const [], 40,
              limits: limits, isCross: true),
          (leverage: 40, isCross: true));
    });

    test('above the market maximum is refused', () {
      expect(
          () => HyperliquidTradingNotifier.ensureOrderLeverage(
              _perp, 41, false,
              reduceOnly: false),
          throwsA(isA<LeverageCapExceededException>()
              .having((e) => e.maxLeverage, 'cap', 40)
              .having((e) => e.marketMaximum, 'market', isTrue)));
    });

    test('an isolated-only market never offers cross', () {
      expect(_isolatedOnly.onlyIsolated, isTrue);
      final limits = RuntimeCapabilitiesService.instance
          .hlLeverageLimitsFor(_isolatedOnly);
      expect(limits,
          const HlLeverageLimits(maxLeverage: 10, crossAllowed: false));
      expect(
          () => HyperliquidTradingNotifier.ensureOrderLeverage(
              _isolatedOnly, 2, true,
              reduceOnly: false),
          throwsA(isA<CrossMarginUnavailableException>()));
    });

    test('spot carries no leverage', () {
      const spot = HlMarket(
        coin: 'HYPE',
        wireCoin: '@107',
        assetId: 10107,
        kind: HlMarketKind.spot,
        szDecimals: 2,
        maxLeverage: 1,
        onlyIsolated: false,
        markPx: 40,
        midPx: 40,
        prevDayPx: 40,
        dayNtlVlm: 0,
      );
      expect(RuntimeCapabilitiesService.instance.hlLeverageLimitsFor(spot),
          HlLeverageLimits.locked);
      expect(HlIntents.clampLeverage(spot, 5), 1);
    });
  });

  group('the write decision against what the market already holds', () {
    const limits = HlLeverageLimits(maxLeverage: 40, crossAllowed: true);
    ({int leverage, bool isCross})? plan(
            HlHeldPosition held, int lev, bool cross,
            {bool resting = false,
            ({int leverage, bool isCross})? current,
            HlLeverageLimits l = limits}) =>
        HyperliquidTradingNotifier.leveragePlanFor(_perp, held, lev, cross,
            limits: l, restingOpeningOrders: resting, currentSetting: current);

    test('unknown position: refused, never read as flat', () {
      expect(
          () => plan(const HlHeldPosition.unknown(), 1, false),
          throwsA(isA<HlExposureRefusedException>().having((e) => e.refusal,
              'refusal', HlExposureRefusal.positionUnknown)));
    });

    test('an open position is never rewritten', () {
      final pos = HlHeldPosition.of(_held(leverage: 3, cross: false));
      expect(plan(pos, 3, false), isNull);
      expect(
          () => plan(pos, 5, false),
          throwsA(isA<HlLeverageSettingException>().having((e) => e.refusal,
              'refusal', HlLeverageSettingRefusal.position)));
      expect(
          () => plan(pos, 3, true), throwsA(isA<HlLeverageSettingException>()));
      // Sized under the position, and it is gone: refused, never written
      // fresh at the inherited 3x.
      expect(
          () => HyperliquidTradingNotifier.leveragePlanFor(
              _perp, const HlHeldPosition.flat(), 3, false,
              limits: limits, sizedUnder: HlSettingSource.position),
          throwsA(isA<HlLeverageSettingException>().having((e) => e.refusal,
              'refusal', HlLeverageSettingRefusal.settingGone)));
      // Sized under resting orders, and one filled into a position at the
      // SAME setting: fine, no write. At another setting: refused.
      expect(
          HyperliquidTradingNotifier.leveragePlanFor(_perp, pos, 3, false,
              limits: limits, sizedUnder: HlSettingSource.restingOrders),
          isNull);
      expect(
          () => HyperliquidTradingNotifier.leveragePlanFor(
              _perp, pos, 5, false,
              limits: limits, sizedUnder: HlSettingSource.restingOrders),
          throwsA(isA<HlLeverageSettingException>().having((e) => e.refusal,
              'refusal', HlLeverageSettingRefusal.position)));
      // The orders went and the market is flat: refused.
      expect(
          () => HyperliquidTradingNotifier.leveragePlanFor(
              _perp, const HlHeldPosition.flat(), 3, false,
              limits: limits, sizedUnder: HlSettingSource.restingOrders),
          throwsA(isA<HlLeverageSettingException>().having((e) => e.refusal,
              'refusal', HlLeverageSettingRefusal.settingGone)));
      // Outside the offer (locked): no add at all.
      expect(
          () => plan(pos, 3, false, l: HlLeverageLimits.locked),
          throwsA(isA<HlExposureRefusedException>().having((e) => e.refusal,
              'refusal', HlExposureRefusal.leveragedPosition)));
    });

    test('resting opening orders: the market\'s current setting or nothing',
        () {
      const flat = HlHeldPosition.flat();
      // The venue says 5x isolated: a 5x isolated order makes no write.
      expect(
          plan(flat, 5, false,
              resting: true, current: (leverage: 5, isCross: false)),
          isNull);
      // Anything else would change how the resting orders fill: refused.
      expect(
          () => plan(flat, 10, false,
              resting: true, current: (leverage: 5, isCross: false)),
          throwsA(isA<HlLeverageSettingException>()
              .having((e) => e.refusal, 'refusal',
                  HlLeverageSettingRefusal.restingOrders)
              .having((e) => e.leverage, 'leverage', 5)));
      expect(
          () => plan(flat, 5, true,
              resting: true, current: (leverage: 5, isCross: false)),
          throwsA(isA<HlLeverageSettingException>()));
      // The setting could not be read: refused, never assumed.
      expect(
          () => plan(flat, 1, false, resting: true),
          throwsA(isA<HlLeverageSettingException>().having((e) => e.refusal,
              'refusal', HlLeverageSettingRefusal.unreadable)));
      // Locked: resting orders are not judged at all, exactly the old
      // rule (the unconditional 1x isolated write on a flat market).
      expect(
          plan(flat, 1, false,
              resting: true,
              current: (leverage: 10, isCross: false),
              l: HlLeverageLimits.locked),
          (leverage: 1, isCross: false));
      expect(plan(flat, 1, false, resting: true, l: HlLeverageLimits.locked),
          (leverage: 1, isCross: false));
      // No resting orders: the write as asked.
      expect(plan(flat, 5, true), (leverage: 5, isCross: true));
    });

    test('activeAssetData is read as documented, anything else refuses', () {
      expect(
          HyperliquidModel.parseActiveAssetLeverage({
            'user': '0x0',
            'coin': 'APT',
            'leverage': {'type': 'cross', 'value': 3},
            'maxTradeSzs': ['1', '1'],
            'availableToTrade': ['1', '1'],
            'markPx': '4.4716',
          }),
          (leverage: 3, isCross: true));
      expect(
          HyperliquidModel.parseActiveAssetLeverage({
            'coin': 'xyz:XYZ100',
            'leverage': {'type': 'isolated', 'value': 20, 'rawUsd': '0.0'},
          }),
          (leverage: 20, isCross: false));
      for (final bad in <Object?>[
        null,
        'x',
        {'leverage': null},
        {
          'leverage': {'type': 'portfolio', 'value': 3}
        },
        {
          'leverage': {'type': 'cross', 'value': 0}
        },
        {
          'leverage': {'type': 'cross', 'value': 2.5}
        },
        {
          'leverage': {'type': 'cross', 'value': '3'}
        },
      ]) {
        expect(() => HyperliquidModel.parseActiveAssetLeverage(bad),
            throwsFormatException,
            reason: '$bad');
      }
    });
  });

  test('the exposure rule with explicit limits: the matrix', () {
    const offer = HlLeverageLimits(maxLeverage: 40, crossAllowed: true);
    const isolatedOnly =
        HlLeverageLimits(maxLeverage: 40, crossAllowed: false);
    HlExposureCheck check(HlPerpPosition p, HlLeverageLimits l,
            {bool isBuy = true, double size = 0.001}) =>
        hlExposureCheck(
            market: _perp,
            held: HlHeldPosition.of(p),
            isBuy: isBuy,
            size: size,
            limits: l);
    final cases = <(
      HlPerpPosition,
      HlLeverageLimits,
      HlExposureVerdict,
      HlExposureRefusal?
    )>[
      // Locked: only 1x isolated takes adds.
      (
        _held(leverage: 1, cross: false),
        HlLeverageLimits.locked,
        HlExposureVerdict.allowed,
        null
      ),
      (
        _held(leverage: 3, cross: false),
        HlLeverageLimits.locked,
        HlExposureVerdict.refused,
        HlExposureRefusal.leveragedPosition
      ),
      (
        _held(leverage: 1, cross: true),
        HlLeverageLimits.locked,
        HlExposureVerdict.refused,
        HlExposureRefusal.crossPosition
      ),
      // Unlocked: within the market maximum, isolated or cross.
      (
        _held(leverage: 3, cross: false),
        offer,
        HlExposureVerdict.allowed,
        null
      ),
      (_held(leverage: 20, cross: true), offer, HlExposureVerdict.allowed, null),
      (
        _held(leverage: 50, cross: false),
        offer,
        HlExposureVerdict.refused,
        HlExposureRefusal.aboveOffer
      ),
      // Cross not offered on this market.
      (
        _held(leverage: 3, cross: true),
        isolatedOnly,
        HlExposureVerdict.refused,
        HlExposureRefusal.crossPosition
      ),
    ];
    for (final (pos, limits, verdict, refusal) in cases) {
      final c = check(pos, limits);
      final what = '${pos.leverageValue}x ${pos.leverageType} @ $limits';
      expect(c.verdict, verdict, reason: what);
      expect(c.refusal, refusal, reason: what);
    }
    // Outside the offer, the closing side within the position: reduce-only.
    expect(
        check(_held(leverage: 3, cross: true), HlLeverageLimits.locked,
                isBuy: false, size: 0.01)
            .verdict,
        HlExposureVerdict.reduceOnly);
    // Within the offer above 1x or in cross: a flip is refused (close
    // first; the new side would inherit the setting); a reduction goes
    // out reduce-only on the wire, and cannot carry a TP/SL bracket.
    for (final cross in [false, true]) {
      final flip = check(_held(leverage: 3, cross: cross), offer,
          isBuy: false, size: 0.05);
      expect(flip.refusal, HlExposureRefusal.flipLeveraged);
      final reduce = check(_held(leverage: 3, cross: cross), offer,
          isBuy: false, size: 0.005);
      expect(reduce.verdict, HlExposureVerdict.reduceOnly);
      expect(reduce.allows(sentReduceOnly: true), isTrue);
      expect(reduce.refusalFor(sentReduceOnly: false),
          HlExposureRefusal.reductionWithBracket);
    }
    // Outside the offer, a reduction not sent reduce-only names the
    // position's own reason.
    expect(
        check(_held(leverage: 50, cross: false), offer,
                isBuy: false, size: 0.005)
            .refusalFor(sentReduceOnly: false),
        HlExposureRefusal.aboveOffer);
    // Moving a resting closing-side order that is not reduce-only on such
    // a position: refused with the sentence for a move, not a bracket one.
    const resting = HlOpenOrder(
      coin: 'BTC',
      oid: 9,
      isBuy: false,
      limitPx: 61000,
      sz: 0.005,
      origSz: 0.005,
      timestamp: 1,
      cloid: null,
      reduceOnly: false,
      orderType: 'Limit',
      isTrigger: false,
      triggerPx: null,
    );
    expect(
        hlMoveExposureRefusal(
            _perp, resting, HlHeldPosition.of(_held(leverage: 3, cross: true)),
            limits: offer),
        HlExposureRefusal.moveNotReduceOnly);
    final en = l10nForLanguage('en');
    expect(hlExposureRefusalText(en, HlExposureRefusal.moveNotReduceOnly),
        allOf(contains('moved'), isNot(contains('take profit'))));
    // A 1x isolated position flips as asked, as it always did.
    expect(
        check(_held(leverage: 1, cross: false), offer,
                isBuy: false, size: 0.05)
            .verdict,
        HlExposureVerdict.allowed);
    // An unknown position is still refused, whatever is offered.
    expect(
        hlExposureCheck(
                market: _perp,
                held: const HlHeldPosition.unknown(),
                isBuy: true,
                size: 0.001,
                limits: offer)
            .refusal,
        HlExposureRefusal.positionUnknown);
  });

  group('queued orders, judged at fire time with the limits then in force',
      () {
    PendingHlOrderIntent intent({int leverage = 5, bool cross = false}) =>
        PendingHlOrderIntent(
          coin: 'BTC',
          kind: HlMarketKind.perp,
          isLong: true,
          marginUsd: 100,
          leverage: leverage,
          isCross: cross,
          slippagePct: 1,
          expectedPx: 60000,
          marketLabel: 'BTC',
          market: _perp,
        );

    test('Advanced withdrawn since it was approved: refused, never at 1x', () {
      expect(
          () => ensureHlQueuedOrderExposure(
              (_) => const HlHeldPosition.flat(), intent()),
          throwsA(isA<LeverageCapExceededException>()));
      expect(
          () => ensureHlQueuedOrderExposure((_) => const HlHeldPosition.flat(),
              intent(leverage: 1, cross: true)),
          throwsA(isA<CrossMarginUnavailableException>()));
    });

    test('still offered: passes, and binds its margin mode', () {
      unlock();
      ensureHlQueuedOrderExposure(
          (_) => const HlHeldPosition.flat(), intent(cross: true));
      final bound = pendingHlOrderPlacementIntent(intent(cross: true), _perp,
          walletId: 'w');
      expect(bound.limits[IntentLimit.leverage], 5);
      expect(bound.limits.values, contains('cross'));
      // An isolated queued order binds as it always did (no margin mode).
      final isolated =
          pendingHlOrderPlacementIntent(intent(), _perp, walletId: 'w');
      expect(isolated.limits.values, isNot(contains('isolated')));
    });
  });

  test('a Ledger ticket stays 1x isolated, whatever the spending wallet is '
      'offered', () {
    unlock();
    expect(ledgerHlLeverage(_perp, 1), 1);
    expect(() => ledgerHlLeverage(_perp, 2),
        throwsA(isA<LeverageCapExceededException>()));
    // A 3x position the spending wallet could add to is reductions-only
    // for the Ledger.
    expect(
        () => ledgerHlEnsureExposureOn(
            HlHeldPosition.of(_held(leverage: 3, cross: false)), _perp,
            isBuy: true, size: 0.001),
        throwsA(isA<HlExposureRefusedException>()));
  });

  test('the ticket\'s quick picks never go above the offer', () {
    expect(hlLeverageChips(1), [1]);
    expect(hlLeverageChips(3), [1, 2, 3]);
    expect(hlLeverageChips(10), [1, 2, 5, 10]);
    expect(hlLeverageChips(40), [1, 2, 5, 10, 20, 40]);
    // P = 100/L - 50/max: maintenance is half the initial margin at the
    // market's maximum.
    expect(hlLeverageLossPct(40, 40), '1.25');
    expect(hlLeverageLossPct(3, 3), '17');
    expect(hlLeverageLossPct(2, 3), '33');
    expect(hlLeverageLossPct(5, 40), '19');
    expect(hlLeverageLossPct(20, 40), '3.75');
    expect(hlLeverageLossPct(10, 10), '5');
  });

  group('the one exchange door every leverage write takes', () {
    late List<String> posted;
    late HyperliquidExchangeService exchange;

    setUp(() {
      posted = [];
      final key = EthPrivateKey.fromHex(
          '0x0123456789012345678901234567890101234567890123456789012345678901');
      exchange = HyperliquidExchangeService(
        credentials: key,
        walletAddress: key.address.hexEip55,
        httpClient: MockClient((request) async {
          final action = (jsonDecode(request.body)
              as Map<String, dynamic>)['action'] as Map<String, dynamic>;
          posted.add(jsonEncode(action));
          return http.Response(
              jsonEncode({
                'status': 'ok',
                'response': {'type': 'default'}
              }),
              200);
        }),
      );
    });

    Future<void> write(int lev, bool cross,
            {int venueMax = 40, bool onlyIsolated = false}) =>
        exchange.updateLeverage(
            assetId: 0,
            isCross: cross,
            leverage: lev,
            venueMaxLeverage: venueMax,
            onlyIsolated: onlyIsolated);

    test('locked: refuses more than 1x and cross before signing', () async {
      await expectLater(write(2, false), throwsArgumentError);
      await expectLater(write(1, true), throwsArgumentError);
      expect(posted, isEmpty);
      await write(1, false);
      final action = jsonDecode(posted.single) as Map<String, dynamic>;
      expect(action['type'], 'updateLeverage');
      expect(action['leverage'], 1);
      expect(action['isCross'], isFalse);
    });

    test('the door\'s refusal is its own type (an ArgumentError, told '
        'apart from any other)', () async {
      await expectLater(
          write(2, false), throwsA(isA<HlLeverageNotOfferedError>()));
      final src = File('lib/providers/hyperliquid_trading_provider.dart')
          .readAsStringSync();
      expect(src, contains('on HlLeverageNotOfferedError'));
      expect(src, isNot(contains('on ArgumentError {')));
    });

    test('unlocked: up to the market maximum, cross where allowed', () async {
      unlock();
      await expectLater(write(41, false), throwsArgumentError);
      await expectLater(write(0, false), throwsArgumentError);
      await expectLater(
          write(2, true, onlyIsolated: true), throwsArgumentError);
      // The Ledger executor's call (1x isolated only).
      await expectLater(write(2, false, venueMax: 1, onlyIsolated: true),
          throwsArgumentError);
      expect(posted, isEmpty);
      await write(5, true);
      final action = jsonDecode(posted.single) as Map<String, dynamic>;
      expect(action['leverage'], 5);
      expect(action['isCross'], isTrue);
    });
  });

  test('no source sends leverage around the rule', () {
    final offenders = <String>[];
    final callers = <String>{};
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final path = entity.path;
      final text = entity.readAsStringSync();
      // The venue maximum must never become an order's leverage, however
      // the call is spread over lines or whatever holds the market
      // (`widget.market.offeredMaxLeverage`, `m.maxLeverage`, ...).
      for (final m in _venueMaxClamp.allMatches(text)) {
        offenders.add('$path: ${m.group(0)!.replaceAll(RegExp(r'\s+'), ' ')}');
      }
      if (RegExp(r'isCross:\s*true').hasMatch(text)) {
        offenders.add('$path: isCross: true');
      }
      if (RegExp(r'\.updateLeverage\(').hasMatch(text)) callers.add(path);
    }
    expect(offenders, isEmpty);
    expect(
        callers,
        unorderedEquals([
          'lib/providers/hyperliquid_trading_provider.dart',
          'lib/screens/ledger/hyperliquid/ledger_hl_execution_target.dart',
          'lib/services/hardware/ledger/ledger_hyperliquid_executor.dart',
        ]));
  });

  test('every hot order path refuses unoffered leverage before its grant', () {
    final src = File('lib/providers/hyperliquid_trading_provider.dart')
        .readAsStringSync();
    for (final name in [
      'openPosition',
      'placeLimit',
      'placeScale',
      'placeTwap',
      'placeTrailingStop',
    ]) {
      final start = src.indexOf('Future<HlOrderResult> $name(');
      expect(start, greaterThan(0), reason: name);
      final consume = src.indexOf('GrantGuard.consume(', start);
      final check = src.indexOf('ensureOrderLeverage(', start);
      expect(check, greaterThan(start), reason: name);
      expect(check, lessThan(consume), reason: '$name checks before consume');
    }
  });
}
