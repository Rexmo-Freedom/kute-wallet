// No leg under its own minimum is ever planned, so none is approved and
// then refused with the other legs already gone (8 December 2026). At
// planning time, before any approval, a leg under its route's minimum is
// raised to the minimum when its source holds that much (the surplus
// stays where it lands), or left out with another source covering it; and
// when neither is possible the plan does not cover, so the ticket shows
// its "not enough" and nothing moves.
//
// The hole this closes: Dollars under the dollar a move on into a venue
// takes ([kVenueCashOnwardMinimumUsd]), counted next to the other venue's
// cash. The plan was approved, the other venue's leg went, and the
// Dollars step was refused.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/slip_shortfall.dart'
    show slipDollarsReachUsd, slipDollarsShortfallUsd;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/one_balance/route_minimums.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';

const _investing = OneBalanceVenue.investing;
const _predictions = OneBalanceVenue.predictions;

class _Cash implements VenueCashSource {
  _Cash(this.venue, this.usd);

  @override
  final OneBalanceVenue venue;
  double usd;

  @override
  Duration get estimatedArrival => kVenuePullEta[venue]!;
  @override
  Future<double> availableUsd() async => usd;
  @override
  Future<VenueMoveResult> pull(double usd, {required String purpose}) =>
      throw StateError('a plan moves nothing');
}

VenueCashPuller _puller(
        {required double dollars, double investing = 0, double predictions = 0}) =>
    VenueCashPuller(
      sources: [
        if (predictions > 0) _Cash(_predictions, predictions),
        if (investing > 0) _Cash(_investing, investing),
      ],
      readDollars: () => dollars,
      // The fixed floors the app plans on without a live limit.
      minimumUsd: (venue) async => venueFloorUsd(venue),
    );

/// The funding never looks at the Bitcoin in these cases.
T _noRead<T>(ProviderListenable<T> provider) =>
    throw StateError('read $provider');

double _lands(double usd) => venuePullArrives(usd, kVenuePullCost[_investing]!);

void main() {
  group('Dollars under a dollar, next to the other venue\'s cash', () {
    // The wallet of the bet slip's pinned case: Investing $14.05, Dollars
    // $0.62.
    test('left out when the venue covers the whole move alone', () async {
      final plan = await _puller(dollars: 0.62, investing: 14.05).plan(
          neededUsd: 12,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(plan.covers, isTrue);
      expect(plan.dollarsUsd, 0);
      expect(plan.pulls.single.venue, _investing);
      expect(plan.pulls.single.arrivingUsd, greaterThanOrEqualTo(12 - 1e-9));
    });

    test(
        'a move that needs them too does NOT cover: nothing to approve, '
        'no Dollars share in the plan', () async {
      final alone = _lands(14.05);
      // Past what the Investing cash lands alone, within what it lands
      // with the $0.62.
      final needed = alone + 0.40;
      expect(needed, lessThan(alone + 0.62));
      final plan = await _puller(dollars: 0.62, investing: 14.05).plan(
          neededUsd: needed,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(plan.covers, isFalse,
          reason: 'it used to cover, with a Dollars step of \$0.62 that was '
              'then refused');
      expect(plan.dollarsUsd, 0);
      expect(plan.uncoveredUsd, greaterThan(0));
      // The same figures, the pure planner counting the Dollars: what the
      // plan used to be.
      final before = planDollarsShortfall(
          neededUsd: needed,
          dollarsUsd: 0.62,
          sources: await _puller(dollars: 0.62, investing: 14.05)
              .candidates(exclude: _predictions),
          exclude: _predictions);
      expect(before.covers, isTrue);
      expect(before.dollarsUsd, lessThan(kVenueCashOnwardMinimumUsd));
    });

    test('both directions: an Investing order next to Predictions cash',
        () async {
      final puller = _puller(dollars: 0.62, predictions: 6);
      final lands = venuePullArrives(6, kVenuePullCost[_predictions]!);
      final plan = await puller.plan(
          neededUsd: lands + 0.40,
          exclude: _investing,
          destination: VenueCashDestination.investing);
      expect(plan.covers, isFalse);
      expect(plan.dollarsUsd, 0);
    });

    test('they count next to a Bitcoin leg landing in Dollars with them',
        () async {
      final alone = _lands(14.05);
      final plan = await _puller(dollars: 0.62, investing: 14.05).plan(
          neededUsd: alone + 0.40,
          exclude: _predictions,
          destination: VenueCashDestination.predictions,
          // $3 of Bitcoin lands in Dollars for the same move.
          onwardWithUsd: 3);
      expect(plan.covers, isTrue);
      expect(plan.dollarsUsd, closeTo(0.62, 1e-9));
    });

    test('a dollar or more of Dollars goes as before', () async {
      final alone = _lands(14.05);
      final plan = await _puller(dollars: 1.00, investing: 14.05).plan(
          neededUsd: alone + 0.40,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(plan.covers, isTrue);
      expect(plan.dollarsUsd, closeTo(1.00, 1e-9));
    });

    test('a move whose destination IS Dollars counts them, as before',
        () async {
      final plan = await _puller(dollars: 0.62, investing: 14.05)
          .plan(neededUsd: _lands(14.05) + 0.40);
      expect(plan.covers, isTrue);
      expect(plan.dollarsUsd, closeTo(0.62, 1e-9));
    });
  });

  group('a venue\'s leg under its route minimum', () {
    test('the Investing floor is never under the CCTP minimum', () {
      expect(venueFloorUsd(_investing),
          greaterThanOrEqualTo(kInvestingCctpMinimumUsd));
    });

    test(
        'is raised to the minimum when the venue holds it: the surplus '
        'lands with the rest', () async {
      // Ten cents short of Dollars, Investing holds plenty.
      final plan = await _puller(dollars: 5, investing: 8.33).plan(
          neededUsd: 5.10,
          exclude: _predictions,
          destination: VenueCashDestination.predictions);
      expect(plan.covers, isTrue);
      final leg = plan.pulls.single;
      final cost = kVenuePullCost[_investing]!;
      expect(leg.usd, greaterThanOrEqualTo(kInvestingCctpMinimumUsd));
      expect(leg.usd,
          greaterThanOrEqualTo(venueFloorUsd(_investing) + cost.fixedUsd - 1e-9));
      expect(leg.usd, lessThanOrEqualTo(8.33));
      // More lands than was missing: it stays at the destination.
      expect(leg.arrivingUsd, greaterThan(0.10));
    });

    test('is never planned when the venue holds less than the minimum',
        () async {
      final cost = kVenuePullCost[_investing]!;
      for (final cash in [
        0.20, // what the founder's order left at Investing
        0.90,
        venueFloorUsd(_investing) + cost.fixedUsd - 0.02,
      ]) {
        final plan = await _puller(dollars: 5, investing: cash).plan(
            neededUsd: 5.10,
            exclude: _predictions,
            destination: VenueCashDestination.predictions);
        expect(plan.pulls, isEmpty, reason: 'Investing \$$cash');
        expect(plan.covers, isFalse, reason: 'Investing \$$cash');
        // And it reaches nothing: Max and Available never count it.
        expect(
            await _puller(dollars: 5, investing: cash)
                .reachUsd(exclude: _predictions),
            closeTo(5, 1e-9),
            reason: 'Investing \$$cash');
      }
    });

    test('every leg of every order\'s plan clears its own minimum', () async {
      // Both directions, covering or not.
      for (final (dest, own) in [
        (VenueCashDestination.predictions, _predictions),
        (VenueCashDestination.investing, _investing),
      ]) {
        for (final needed in [1.0, 1.5, 2.0, 3.3, 5.0, 7.77, 9.99, 12.0]) {
          for (final dollars in [0.0, 0.62, 0.99, 1.0, 4.0]) {
            final plan = await _puller(
                    dollars: dollars, investing: 8.33, predictions: 6.84)
                .plan(neededUsd: needed, exclude: own, destination: dest);
            final at = '$needed from $dollars to ${dest.name}';
            for (final leg in plan.pulls) {
              expect(leg.venue, isNot(own), reason: at);
              expect(leg.usd,
                  greaterThanOrEqualTo(venueFloorUsd(leg.venue) - 1e-9),
                  reason: '$at: ${leg.venue.name}');
            }
            expect(
                plan.dollarsUsd == 0 ||
                    plan.dollarsUsd >= kVenueCashOnwardMinimumUsd,
                isTrue,
                reason: '$at: Dollars ${plan.dollarsUsd}');
          }
        }
      }
    });

    test(
        'a purchase of Bitcoin keeps its own rule: the venue\'s leg goes '
        'and Dollars too small to buy with stay where they are', () async {
      // The Swap's case (deposit_sheet_dollars_venue_cash_test.dart): the
      // venue cannot cover the whole purchase alone.
      final plan = await _puller(dollars: 0.42, predictions: 3.52)
          .plan(neededUsd: 3.80, destination: VenueCashDestination.bitcoin);
      expect(plan.pulls.single.venue, _predictions);
      expect(plan.pulls.single.usd,
          greaterThanOrEqualTo(venueFloorUsd(_predictions) - 1e-9));
      // And still left out whenever the venues cover alone.
      final covered = await _puller(dollars: 0.42, predictions: 30)
          .plan(neededUsd: 3.80, destination: VenueCashDestination.bitcoin);
      expect(covered.covers, isTrue);
      expect(covered.dollarsUsd, 0);
    });
  });

  group('the order\'s sources (decideOrderSources), no Bitcoin', () {
    test(
        'Dollars under a dollar and the other venue short alone: short, by '
        'what Investments lack without them', () async {
      // $13.87 to move; Investing lands $13.47 alone; with the $0.62 the
      // figures cover, but the $0.62 cannot move on.
      final s = await decideOrderSources(_noRead,
          fundUsd: 13.87,
          dollarsUsd: 0.62,
          otherVenueUsd: 13.47,
          investmentsCover: true,
          useBitcoin: false);
      expect(s.route, OrderSourceRoute.insufficient);
      // What to add: at least a dollar, so Dollars can then move on.
      expect(s.missingUsd, 1.00);
      expect(s.otherVenueUsd, 0);
    });

    test('the other venue covering the whole move alone gives all of it',
        () async {
      final s = await decideOrderSources(_noRead,
          fundUsd: 13.00,
          dollarsUsd: 0.62,
          otherVenueUsd: 13.47,
          useBitcoin: false);
      expect(s.route, OrderSourceRoute.otherVenue);
      expect(s.otherVenueUsd, 13.00,
          reason: 'never the move less Dollars that cannot go');
    });

    test('a dollar or more of Dollars: the rest from the other venue, as '
        'before', () async {
      final s = await decideOrderSources(_noRead,
          fundUsd: 13.87,
          dollarsUsd: 1.00,
          otherVenueUsd: 13.47,
          useBitcoin: false);
      expect(s.route, OrderSourceRoute.otherVenue);
      expect(s.otherVenueUsd, closeTo(12.87, 1e-9));
    });
  });

  group('the ticket before Confirm', () {
    test('a stake that needs the Dollars under a dollar is short there',
        () {
      // The ticket's check: the move against the reach that can really
      // go (Dollars under a dollar left out of it).
      const dollars = 0.62;
      final reach = dollars + _lands(14.05);
      final usable = slipDollarsReachUsd(reachUsd: reach, dollarsUsd: dollars);
      expect(usable, closeTo(_lands(14.05), 1e-9));
      final fund = _lands(14.05) + 0.40;
      expect(slipDollarsShortfallUsd(topUpUsd: fund, dollarsUsd: reach), 0,
          reason: 'what the ticket used to read: covered');
      expect(slipDollarsShortfallUsd(topUpUsd: fund, dollarsUsd: usable),
          greaterThan(0),
          reason: 'now: short, before anything is approved');
      // A stake the venue covers alone is not short.
      expect(
          slipDollarsShortfallUsd(
              topUpUsd: _lands(14.05) - 0.10, dollarsUsd: usable),
          0);
    });
  });
}
