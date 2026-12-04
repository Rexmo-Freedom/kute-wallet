// The Max choice's figures (max_choice_sheet.dart): when the sheet is
// offered, and the proof, per venue, that an order up to the Dollars
// figure is funded with no Bitcoin swapped, whatever estimate the
// funding reads at Confirm (every fee share the quote guard believes).

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/max_choice_sheet.dart';
import 'package:kute/services/funding/venue_shortfall.dart';
import 'package:kute/services/one_balance/bet_funding_plan.dart';
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/hyperliquid_venue_funder.dart';
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/predictions_venue_funder.dart';
import 'package:kute/services/one_balance/venue_funder.dart';

/// A Dollars → Investing route whose whole cost on a send of `x` is
/// [flat] plus [rate] of `x` (the quote guard's ceiling is 4%).
class _Route implements VenueFunder {
  _Route({required this.flat, required this.rate, this.min = 0});
  final double flat;
  final double rate;
  final double min;

  @override
  Future<VenueMoveQuote> estimate(double usd) async => VenueMoveQuote(
        arrivingUsd: usd - flat - usd * rate,
        feeUsd: flat + usd * rate,
        fixedCostUsd: flat,
        minUsd: min,
        maxUsd: double.infinity,
      );

  @override
  Future<VenueMoveResult> fund(
          {required double usd,
          required MoveAuthorization auth,
          String purpose = 'order_funding'}) =>
      throw StateError('nothing moves in this test');

  @override
  Future<double> idleUsd() async => 0;

  @override
  Future<double> minimumUsd() async => min;
}

/// `decideOrderSources` must answer before reading anything: a read means
/// it went past Dollars, towards Bitcoin.
T _noRead<T>(ProviderListenable<T> provider) =>
    throw StateError('read $provider: the funding looked past Dollars');

void main() {
  group('maxChoiceOffered', () {
    test('no Bitcoin: no sheet, Max fills at once', () {
      expect(
          maxChoiceOffered(bitcoinUsd: 0, dollarsUsd: 10, walletUsd: 30),
          isFalse);
    });
    test('Bitcoin and two different figures: the sheet', () {
      expect(
          maxChoiceOffered(bitcoinUsd: 20, dollarsUsd: 10, walletUsd: 30),
          isTrue);
    });
    test('equal to the cent: nothing to choose', () {
      expect(
          maxChoiceOffered(
              bitcoinUsd: 20, dollarsUsd: 10.004, walletUsd: 10.001),
          isFalse);
    });
    test('Bitcoin not known yet: the sheet, its row loading', () {
      expect(
          maxChoiceOffered(bitcoinUsd: null, dollarsUsd: 10, walletUsd: null),
          isTrue);
    });
    test('a Dollars figure under the minimum: nothing to choose', () {
      expect(
          maxChoiceOffered(
              bitcoinUsd: 20, dollarsUsd: 0.5, walletUsd: 30, minimumUsd: 1),
          isFalse);
    });
  });

  group('Predictions: Dollars never swaps Bitcoin', () {
    // A buy whose venue cash need is the stake plus a 2% fee.
    double required(double stake) => stake * 1.02;

    for (final (cash, dollars) in [
      (0.0, 10.0),
      (0.0, 1000.0),
      (5.0, 3.0),
      (12.34, 87.66),
      (250.0, 0.5),
    ]) {
      test('cash \$$cash, Dollars \$$dollars', () async {
        final venueMax = cash / 1.02;
        final max = dollarsOnlyMaxUsd(
          venueMaxUsd: venueMax,
          upperUsd: (cash + dollars) / 1.02,
          dollarsUsd: dollars,
          fundBoundFor: (stake) => predictionsDollarsFundBoundUsd(
              requiredUsd: required(stake), readyUsd: cash),
        );
        expect(max, greaterThanOrEqualTo(venueMax - 0.01));
        expect(max, lessThanOrEqualTo((cash + dollars) / 1.02));
        // It reaches into Dollars, not only the venue's cash.
        if (dollars >= 10) expect(max, greaterThan(cash + dollars * 0.9));
        // Every fee share the funding can read at Confirm (an estimate's,
        // capped at the guard's ceiling, or the fallback), for the Max
        // and every smaller stake.
        for (final stake in [max, max * 0.7, max * 0.3]) {
          for (final fee in [
            0.0,
            0.005,
            ShortfallRules.fallbackRouteFee,
            ShortfallRules.maxRouteFee,
          ]) {
            final plan = planBetFunding(
                requiredUsd: required(stake),
                readyUsd: cash,
                routeFee: fee,
                minUsd: kPredictionsMinMoveUsd);
            expect(plan.fundUsd, lessThanOrEqualTo(dollars + 1e-9),
                reason: 'stake $stake at fee $fee');
            if (plan.fundUsd <= 0) continue;
            final sources = await decideOrderSources(_noRead,
                fundUsd: plan.fundUsd,
                dollarsUsd: dollars,
                otherVenueUsd: 500);
            expect(sources.route, OrderSourceRoute.dollars);
            expect(sources.bitcoinUsd, 0);
          }
        }
      });
    }

    test('an estimate above the ceiling falls back, never above it', () {
      expect(
          ShortfallRules.routeFeeFrom(sentUsd: 100, arrivingUsd: 90), isNull);
      expect(ShortfallRules.fallbackRouteFee,
          lessThanOrEqualTo(ShortfallRules.maxRouteFee));
    });
  });

  group('Investing: Dollars never swaps Bitcoin', () {
    // A perp margin needing 0.1% on top at the venue.
    double shortfall(double margin, double cash) => ShortfallRules.shortfallUsd(
        requiredUsd: margin * 1.001, readyUsd: cash);

    for (final (cash, dollars, flat) in [
      (0.0, 30.0, 1.24),
      (0.0, 1000.0, 1.24),
      (0.49, 8.10, 1.02),
      (40.0, 25.0, 2.5),
      (100.0, 0.9, 1.24),
    ]) {
      test('cash \$$cash, Dollars \$$dollars, flat \$$flat', () async {
        final venueMax = cash / 1.001;
        final max = dollarsOnlyMaxUsd(
          venueMaxUsd: venueMax,
          upperUsd: (cash + dollars) / 1.001,
          dollarsUsd: dollars,
          fundBoundFor: (m) => investingDollarsFundBoundUsd(
              shortfallUsd: shortfall(m, cash),
              flatCostUsd: flat,
              minMoveUsd: 0.8),
        );
        expect(max, greaterThanOrEqualTo(venueMax - 0.01));
        if (dollars >= 25) expect(max, greaterThan(cash + dollars * 0.8));
        // Any route whose cost is at most the flat cost read plus the
        // guard's share, at the Max and under it: what the Confirm's own
        // sizing sends fits in Dollars.
        for (final margin in [max, max * 0.6]) {
          final short = shortfall(margin, cash);
          if (short <= 0) continue;
          final target = OrderFundingEngine.targetUsd(shortfallUsd: short);
          for (final rate in [0.0, 0.001, 0.02, ShortfallRules.maxRouteFee]) {
            for (final f in [0.0, flat]) {
              final size = await HyperliquidVenueFunder.sizeFunding(
                  _Route(flat: f, rate: rate, min: 0.8),
                  neededUsd: target);
              expect(size.covers(target), isTrue);
              expect(size.fundUsd, lessThanOrEqualTo(dollars + 1e-9),
                  reason: 'margin $margin, rate $rate, flat $f');
              final sources = await decideOrderSources(_noRead,
                  fundUsd: size.fundUsd,
                  dollarsUsd: dollars,
                  otherVenueUsd: 500);
              expect(sources.route, OrderSourceRoute.dollars);
            }
          }
        }
      });
    }

    test('no move needed: the Investing cash alone, no bound read', () {
      final max = dollarsOnlyMaxUsd(
        venueMaxUsd: 50,
        upperUsd: 50,
        dollarsUsd: 0,
        fundBoundFor: (_) => null,
      );
      expect(max, 50);
    });
  });

  group('RouteCostModel: Max sizes the move the Confirm sends', () {
    for (final (flat, rate) in [(1.0, 0.001), (1.24, 0.0), (0.0, 0.02)]) {
      test('flat \$$flat, rate $rate', () async {
        final route = _Route(flat: flat, rate: rate, min: 0.8);
        final model = RouteCostModel.fromQuote(await route.estimate(500),
            askedUsd: 500)!;
        for (final target in [1.0, 4.6, 25.0, 480.0]) {
          final size = await HyperliquidVenueFunder.sizeFunding(route,
              neededUsd: target);
          expect(size.covers(target), isTrue);
          expect(model.fundFor(target), greaterThanOrEqualTo(size.fundUsd),
              reason: 'target $target');
          expect(model.fundFor(target), lessThan(size.fundUsd + 0.02));
        }
      });
    }
  });
}
