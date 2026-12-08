// The Max choice's figures (max_choice_sheet.dart) and the "Available"
// line that reads them (founder, 8 December 2026: the Predictions slip
// read "Available $20.15" while Max offered "Dollars $5.81" and "Dollars
// and Bitcoin $18.88", with $6.01 of Predictions cash, $14.05 of Investing
// cash, $0.62 of Dollars and 233 sats of Bitcoin, about $0.10):
//
//  * Bitcoin too small to swap counts for nothing and opens no sheet;
//  * "Dollars" is all the money already in dollars, the other venue's
//    cash included;
//  * "Dollars and Bitcoin" is that plus the Bitcoin that can really be
//    swapped, what Max writes and what Available reads;
//  * a "Dollars" pick takes no Bitcoin leg at Confirm; a typed amount, or
//    the other row, keeps the founder's order (Bitcoin before the other
//    venue).

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/shared/max_choice_sheet.dart';
import 'package:kute/screens/shared/slip_shortfall.dart';
import 'package:kute/services/funding/venue_shortfall.dart';
import 'package:kute/services/hyperliquid/hypercore_cash.dart'
    show hypercoreMaxOrderUsd;
import 'package:kute/services/one_balance/bet_funding_plan.dart';
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart';
import 'package:kute/services/one_balance/hyperliquid_venue_funder.dart';
import 'package:kute/services/one_balance/investments_spendable.dart';
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/polymarket/market_buy_quote.dart';
import 'package:kute/services/polymarket/polymarket_fee_terms.dart';
import 'package:money2/money2.dart';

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
/// it went towards the wallet's Bitcoin.
T _noRead<T>(ProviderListenable<T> provider) =>
    throw StateError('read $provider: the funding looked at the Bitcoin');

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(100)}));
  @override
  Future<void> updateRates() async {}
}

/// A wallet whose Bitcoin is read through the seams
/// (`debugFreshSpendingBitcoin`, `debugBitcoinLegEstimate`).
ProviderContainer _wallet() {
  final container = ProviderContainer(overrides: [
    settingsProvider.overrideWith((ref) => SettingsModel(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: false,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          activeWalletId: 'spending',
          wallets: [WalletConfig(id: 'spending', name: 'Spending')],
        ))),
    currencyProvider.overrideWith((ref) => _Currency()),
    sparkWalletInfoFeedProvider.overrideWithValue(const Stream.empty()),
  ]);
  addTearDown(container.dispose);
  return container;
}

/// The Predictions slip's two Max figures for a market at [price], as the
/// slip works them out (bet_slip_sheet.dart): the venue's own cash
/// ([predictionsUsd]), the wallet's Dollars ([dollarsUsd]), the Investing
/// cash ([investingUsd], net of its pull costs) and what the spending
/// Bitcoin lands ([bitcoinLandingUsd], as `spendingBitcoinLandingUsdProvider`
/// reads it, before the swappable rule). With no Bitcoin swapped, Dollars
/// too small to move on are left out ([slipDollarsReachUsd]).
({
  double dollarsUsd,
  double walletUsd,
  double bitcoinUsd,
  double otherSpendableUsd,
  double Function(double stake) fundUsdFor,
}) _predictions({
  required double predictionsUsd,
  required double investingUsd,
  required double dollarsUsd,
  required double bitcoinLandingUsd,
  double price = 0.5,
}) {
  const terms = PolymarketFeeTerms.worstCase;
  const reserve = PolymarketMarketBuyQuote.roundingHeadroom;
  final other = investmentsSpendable(dollarsUsd: dollarsUsd, sources: [
    (
      venue: OneBalanceVenue.investing,
      availableUsd: investingUsd,
      eta: const Duration(minutes: 5),
      minimumUsd: 1.0,
    ),
  ]).maxUsd;
  final bitcoin = swappableBitcoinLandingUsd(bitcoinLandingUsd);
  final venueOnly = terms.maxNotionalFor(predictionsUsd, price, reserve: reserve);
  double fundFor(double stake) => planBetFunding(
          requiredUsd: terms.allInCost(stake, price) + reserve,
          readyUsd: predictionsUsd)
      .fundUsd;
  double maxWith(double btc) => slipMaxWithReachUsd(
        venueMaxUsd: venueOnly,
        upperUsd: terms.maxNotionalFor(predictionsUsd + other + btc, price,
            reserve: reserve),
        reachUsd: btc > 0
            ? other + btc
            : slipDollarsReachUsd(reachUsd: other, dollarsUsd: dollarsUsd),
        fundUsdFor: fundFor,
      );
  final dollars = maxWith(0);
  return (
    dollarsUsd: dollars,
    walletUsd: bitcoin > 0 ? maxWith(bitcoin) : dollars,
    bitcoinUsd: bitcoin,
    otherSpendableUsd: other,
    fundUsdFor: fundFor,
  );
}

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

  group('Bitcoin too small to swap counts for nothing', () {
    test('the rule is the Bitcoin leg\'s own minimum, to the cent', () {
      expect(BitcoinLegRules.routeMinimumUsd, 1.0);
      // The founder's 233 sats, about $0.10.
      expect(swappableBitcoinLandingUsd(0.10), 0);
      expect(swappableBitcoinLandingUsd(0.99), 0);
      expect(swappableBitcoinLandingUsd(1.00), 1.00);
      expect(swappableBitcoinLandingUsd(50), 50);
      expect(swappableBitcoinLandingUsd(0), 0);
      expect(swappableBitcoinLandingUsd(-3), 0);
      expect(swappableBitcoinLandingUsd(double.nan), 0);
    });

    test('it is the floor the funding refuses a leg under', () {
      for (final landing in [0.10, 0.50, 0.99, 1.00, 1.01, 2.5]) {
        final split = planOrderSources(
            fundUsd: 10,
            dollarsUsd: 0,
            bitcoinMaxUsd: landing,
            otherVenueUsd: 100,
            bitcoinMinimumUsd: BitcoinLegRules.routeMinimumUsd);
        expect(split.bitcoinUsd > 0, swappableBitcoinLandingUsd(landing) > 0,
            reason: 'landing $landing');
      }
      // No leg can be sized for it either: 233 sats at $43,000.
      final sizing = BitcoinLegRules.size(
          dollarsShortUsd: 0.10, usdPerBtc: 43000, availableSats: 233);
      expect(sizing.plan, isNull);
    });

    test('the tickets\' providers apply it, the known one keeping "unknown"',
        () {
      ProviderContainer at(double landing, {double? known}) {
        final c = ProviderContainer(overrides: [
          spendingBitcoinLandingUsdProvider.overrideWith((_) => landing),
          spendingBitcoinLandingKnownUsdProvider.overrideWith((_) => known),
        ]);
        addTearDown(c.dispose);
        return c;
      }

      expect(at(0.10, known: 0.10).read(orderBitcoinLandingUsdProvider), 0);
      expect(
          at(0.10, known: 0.10).read(orderBitcoinLandingKnownUsdProvider), 0);
      expect(at(50, known: 50).read(orderBitcoinLandingUsdProvider), 50);
      expect(at(50, known: 50).read(orderBitcoinLandingKnownUsdProvider), 50);
      // Not read yet stays unknown, never "none".
      expect(at(0).read(orderBitcoinLandingKnownUsdProvider), isNull);
    });
  });

  group('slipMaxWithReachUsd', () {
    test('nothing to bring in: the venue\'s cash alone', () {
      expect(
          slipMaxWithReachUsd(
              venueMaxUsd: 5.81,
              upperUsd: 100,
              reachUsd: 0,
              fundUsdFor: (_) => throw StateError('not asked')),
          5.81);
    });
    test('the move and its headroom fit the reach, to the cent', () {
      // Cash covers $5; past it every dollar needs $1.10 sent.
      double fund(double amount) => amount <= 5 ? 0 : (amount - 5) * 1.10;
      final max = slipMaxWithReachUsd(
          venueMaxUsd: 5, upperUsd: 100, reachUsd: 11.11, fundUsdFor: fund);
      expect(fund(max) * (1 + kSlipMaxMoveHeadroom),
          lessThanOrEqualTo(11.11 + 1e-9));
      expect(fund(max + 0.01) * (1 + kSlipMaxMoveHeadroom),
          greaterThan(11.11));
      expect(max, 15);
    });
    test('the ticket\'s own word on the move stops it sooner', () {
      double fund(double amount) => amount <= 5 ? 0 : (amount - 5) * 1.10;
      // The reach alone gives $15 (above); a Confirm that takes no move
      // over $5.50 gives $10.
      expect(
          slipMaxWithReachUsd(
              venueMaxUsd: 5,
              upperUsd: 100,
              reachUsd: 11.11,
              fundUsdFor: fund,
              covers: (f) => f <= 5.50 + 1e-9),
          10);
      // It is never asked about an amount the venue's cash covers.
      expect(
          slipMaxWithReachUsd(
              venueMaxUsd: 5,
              upperUsd: 5,
              reachUsd: 11.11,
              fundUsdFor: fund,
              covers: (_) => throw StateError('not asked')),
          5);
    });

    test('never under what the venue\'s cash funds', () {
      expect(
          slipMaxWithReachUsd(
              venueMaxUsd: 7,
              upperUsd: 100,
              reachUsd: 0.5,
              // A move under the route minimum cannot be made.
              fundUsdFor: (a) => a <= 7 ? 0 : 1.0),
          7);
    });
  });

  group('the founder\'s case, 8 December 2026 (Predictions)', () {
    // Predictions $6.01, Investing $14.05, Dollars $0.62, 233 sats ≈ $0.10.
    final f = _predictions(
        predictionsUsd: 6.01,
        investingUsd: 14.05,
        dollarsUsd: 0.62,
        bitcoinLandingUsd: 0.10);

    test('233 sats add nothing and open no sheet', () {
      expect(f.bitcoinUsd, 0);
      expect(
          maxChoiceOffered(
              bitcoinUsd: f.bitcoinUsd,
              dollarsUsd: f.dollarsUsd,
              walletUsd: f.walletUsd,
              minimumUsd: 1),
          isFalse);
    });

    test('Max is the whole-dollars figure, about \$18, not \$5.81', () {
      expect(f.walletUsd, f.dollarsUsd);
      // What the slip showed as "Dollars" ($5.81 on its market's fees):
      // the Predictions cash alone, after the venue's fee.
      final predictionsOnly = PolymarketFeeTerms.worstCase.maxNotionalFor(
          6.01, 0.5,
          reserve: PolymarketMarketBuyQuote.roundingHeadroom);
      expect(predictionsOnly, lessThan(6.01));
      expect(predictionsOnly, greaterThan(5.5));
      // The Investing cash is in it.
      expect(f.dollarsUsd, greaterThan(predictionsOnly + 12));
      // About $18 on the venue's documented maximum fees: the Predictions
      // cash and what the Investing cash lands, after the fees and the
      // move's cost. His $0.62 of Dollars are not in it (below).
      expect(f.dollarsUsd, inInclusiveRange(17.9, 18.4));
      // And it is under the old line's $20.15 (everything before fees).
      final oldLine = slipAvailableUsd(
          venueUsd: 6.01,
          otherSpendableUsd: f.otherSpendableUsd,
          bitcoinUsd: 0.10);
      // (his Investing cash was "about" $14.05)
      expect(oldLine, closeTo(20.15, 0.1));
      expect(f.walletUsd, lessThan(oldLine));
    });

    test('Available is that figure: the cent Max writes', () {
      // The slip's line formats the stake Max fills, floored as Max
      // floors it; no other figure is in it.
      final written = (f.walletUsd * 100).floorToDouble() / 100;
      expect(written, f.walletUsd);
    });

    test('Bitcoin under the minimum, counted, made Max more than Confirm '
        'funds', () {
      // $0.90 of Bitcoin cannot be swapped either (no leg under $1).
      // Counted as the tickets used to, it raised Max ...
      const terms = PolymarketFeeTerms.worstCase;
      const reserve = PolymarketMarketBuyQuote.roundingHeadroom;
      double maxCounting(double dust) => slipMaxWithReachUsd(
          venueMaxUsd: 0,
          upperUsd: terms.maxNotionalFor(
              6.01 + f.otherSpendableUsd + dust, 0.5,
              reserve: reserve),
          reachUsd: f.otherSpendableUsd + dust,
          fundUsdFor: f.fundUsdFor);
      expect(maxCounting(0.10), greaterThan(f.walletUsd));
      final leaning = maxCounting(0.90);
      expect(leaning, greaterThan(f.walletUsd));
      // ... to a stake whose move Dollars and the Investing cash cannot
      // cover, with no Bitcoin leg to be had for the rest.
      expect(f.fundUsdFor(leaning), greaterThan(f.otherSpendableUsd));
      expect(swappableBitcoinLandingUsd(0.90), 0);
      // The figure Max writes now is one they cover.
      expect(f.fundUsdFor(f.walletUsd),
          lessThanOrEqualTo(f.otherSpendableUsd + 1e-9));
    });

    test('Dollars under \$1 cannot go on into a venue: they count for '
        'nothing, and the Investing cash alone lands the move', () {
      expect(kVenueCashOnwardMinimumUsd, 1.0);
      expect(slipDollarsReachUsd(reachUsd: 14.08, dollarsUsd: 0.62),
          closeTo(13.46, 1e-9));
      expect(slipDollarsReachUsd(reachUsd: 0.62, dollarsUsd: 0.62), 0);
      expect(slipDollarsReachUsd(reachUsd: 15, dollarsUsd: 0.99),
          closeTo(14.01, 1e-9));
      // A dollar or more goes on; none at all changes nothing.
      expect(slipDollarsReachUsd(reachUsd: 15, dollarsUsd: 1.00), 15);
      expect(slipDollarsReachUsd(reachUsd: 15, dollarsUsd: 0), 15);
      expect(slipDollarsReachUsd(reachUsd: double.nan, dollarsUsd: 0.5), 0);

      const investing = (
        venue: OneBalanceVenue.investing,
        availableUsd: 14.05,
        eta: Duration(minutes: 5),
        minimumUsd: 1.0,
      );
      // The move for the figure Max writes: the planner leaves the $0.62
      // alone and the Investing cash covers all of it.
      final fund = f.fundUsdFor(f.walletUsd);
      final alone = planDollarsShortfall(
          neededUsd: fund, dollarsUsd: 0, sources: [investing]);
      expect(alone.covers, isTrue);
      expect(alone.dollarsUsd, 0);

      // Counted, the $0.62 gave a larger stake (the tickets' figure before
      // this rule) whose move needs them too: a Dollars share under the
      // dollar a move onward takes, so the bet stopped at that step with
      // the Investing cash already sent.
      const terms = PolymarketFeeTerms.worstCase;
      const reserve = PolymarketMarketBuyQuote.roundingHeadroom;
      final counted = slipMaxWithReachUsd(
          venueMaxUsd: 0,
          upperUsd: terms.maxNotionalFor(6.01 + f.otherSpendableUsd, 0.5,
              reserve: reserve),
          reachUsd: f.otherSpendableUsd,
          fundUsdFor: f.fundUsdFor);
      expect(counted, greaterThan(f.walletUsd));
      final fundCounted = f.fundUsdFor(counted);
      expect(
          planDollarsShortfall(
                  neededUsd: fundCounted, dollarsUsd: 0, sources: [investing])
              .covers,
          isFalse);
      final mixed = planDollarsShortfall(
          neededUsd: fundCounted, dollarsUsd: 0.62, sources: [investing]);
      expect(mixed.covers, isTrue);
      expect(mixed.dollarsUsd, 0.62);
      expect(mixed.dollarsUsd, lessThan(kVenueCashOnwardMinimumUsd));
    });

    test('Confirm on it: the Investing cash covers what Dollars lack, no '
        'Bitcoin leg', () async {
      debugFreshSpendingBitcoin = () async => (sats: 233, usdPerBtc: 43000.0);
      debugBitcoinLegEstimate = (sats) async => sats / 1e8 * 43000 * 0.995;
      addTearDown(() {
        debugFreshSpendingBitcoin = null;
        debugBitcoinLegEstimate = null;
      });
      final fund = f.fundUsdFor(f.walletUsd);
      final s = await decideOrderSources(_wallet().read,
          fundUsd: fund,
          dollarsUsd: 0.62,
          otherVenueUsd: f.otherSpendableUsd - 0.62,
          investmentsCover: true);
      expect(s.route, OrderSourceRoute.otherVenue);
      expect(s.bitcoinUsd, 0);
      expect(s.plan, isNull);
    });
  });

  group('Bitcoin worth \$50, Dollars \$1.00, Investing \$14, Predictions \$6',
      () {
    final f = _predictions(
        predictionsUsd: 6,
        investingUsd: 14,
        dollarsUsd: 1.00,
        bitcoinLandingUsd: 50);

    setUp(() {
      // $50 of Bitcoin at $60,000, the route keeping 0.5%.
      debugFreshSpendingBitcoin =
          () async => (sats: (50 / 60000 * 1e8).round(), usdPerBtc: 60000.0);
      debugBitcoinLegEstimate = (sats) async => sats / 1e8 * 60000 * 0.995;
    });
    tearDown(() {
      debugFreshSpendingBitcoin = null;
      debugBitcoinLegEstimate = null;
    });

    test('the sheet is offered, Dollars counts the Investing cash, the '
        'wallet row is larger', () {
      expect(f.bitcoinUsd, 50);
      expect(
          maxChoiceOffered(
              bitcoinUsd: f.bitcoinUsd,
              dollarsUsd: f.dollarsUsd,
              walletUsd: f.walletUsd,
              minimumUsd: 1),
          isTrue);
      // Predictions cash and Dollars alone fund under $7.
      expect(f.dollarsUsd, greaterThan(17));
      expect(f.dollarsUsd, lessThan(6 + 1 + 14));
      expect(f.walletUsd, greaterThan(f.dollarsUsd + 40));
      expect(f.walletUsd, lessThan(6 + 1 + 14 + 50));
    });

    test('picking Dollars: no Bitcoin leg, the other venue covers the rest, '
        'the Bitcoin never read', () async {
      final fund = f.fundUsdFor(f.dollarsUsd);
      expect(fund, greaterThan(1.00));
      final other = f.otherSpendableUsd - 1.00;
      final s = await decideOrderSources(_noRead,
          fundUsd: fund,
          dollarsUsd: 1.00,
          otherVenueUsd: other,
          investmentsCover: 1.00 + other + 1e-9 >= fund,
          useBitcoin: false);
      expect(s.route, OrderSourceRoute.otherVenue);
      expect(s.bitcoinUsd, 0);
      expect(s.plan, isNull);
      expect(s.otherVenueUsd, closeTo(fund - 1.00, 0.011));
      expect(s.otherVenueUsd, lessThanOrEqualTo(other + 1e-9));
      // A smaller stake under the same pick: still no Bitcoin.
      final less = await decideOrderSources(_noRead,
          fundUsd: f.fundUsdFor(10),
          dollarsUsd: 1.00,
          otherVenueUsd: other,
          investmentsCover: true,
          useBitcoin: false);
      expect(less.route, OrderSourceRoute.otherVenue);
      expect(less.bitcoinUsd, 0);
    });

    test('a "Dollars" pick the dollars no longer cover moves nothing: it '
        'is short, never a Bitcoin leg', () async {
      final s = await decideOrderSources(_noRead,
          fundUsd: 30,
          dollarsUsd: 1.00,
          otherVenueUsd: 13,
          investmentsCover: false,
          useBitcoin: false);
      expect(s.route, OrderSourceRoute.insufficient);
      expect(s.bitcoinUsd, 0);
      expect(s.missingUsd, 16);
    });

    test('typing the same amount by hand: today\'s order, Bitcoin before '
        'the other venue', () async {
      final fund = f.fundUsdFor(f.dollarsUsd);
      final s = await decideOrderSources(_wallet().read,
          fundUsd: fund,
          dollarsUsd: 1.00,
          otherVenueUsd: f.otherSpendableUsd - 1.00,
          investmentsCover: true);
      expect(s.route, OrderSourceRoute.bitcoin);
      expect(s.bitcoinUsd, closeTo(fund - 1.00, 0.011));
      expect(s.otherVenueUsd, 0);
      expect(s.plan, isNotNull);
    });

    test('picking Dollars and Bitcoin: Bitcoin first, the other venue only '
        'for the rest', () async {
      final fund = f.fundUsdFor(f.walletUsd);
      final other = f.otherSpendableUsd - 1.00;
      final s = await decideOrderSources(_wallet().read,
          fundUsd: fund, dollarsUsd: 1.00, otherVenueUsd: other);
      expect(s.route, OrderSourceRoute.bitcoin);
      expect(s.bitcoinUsd, greaterThan(40));
      // Only what Dollars and Bitcoin cannot cover.
      expect(s.otherVenueUsd, greaterThan(0));
      expect(s.otherVenueUsd, lessThanOrEqualTo(other + 1e-9));
      expect(1.00 + s.bitcoinUsd + s.otherVenueUsd,
          greaterThanOrEqualTo(fund - 1e-9));
    });
  });

  group('Investing: the same rule, at the ticket\'s leverage', () {
    // A perp margin needs its notional's fees on top at the venue.
    double required(double margin, int lev) => margin * (1 + lev * 0.0019);

    for (final lev in [1, 5]) {
      test('${lev}x: Dollars counts the Predictions cash, in margin', () {
        // Investing $14.05, Predictions $6.01, Dollars $0.62, dust Bitcoin.
        const cash = 14.05;
        final other = investmentsSpendable(dollarsUsd: 0.62, sources: [
          (
            venue: OneBalanceVenue.predictions,
            availableUsd: 6.01,
            eta: const Duration(minutes: 1),
            minimumUsd: 1.0,
          ),
        ]).maxUsd;
        final bitcoin = swappableBitcoinLandingUsd(0.10);
        expect(bitcoin, 0);
        final venueMax =
            hypercoreMaxOrderUsd(availableUsd: cash, leverage: lev);
        const route = RouteCostModel(flatUsd: 0.10, rate: 0.001, minUsd: 1);
        double fundFor(double margin) {
          final short = ShortfallRules.shortfallUsd(
              requiredUsd: required(margin, lev), readyUsd: cash);
          if (short <= 0) return 0;
          return route
              .fundFor(OrderFundingEngine.targetUsd(shortfallUsd: short));
        }

        // The Investing ticket's Confirm, with no Bitcoin: the Predictions
        // cash covers what Dollars lack with the funding engine's buffer.
        bool confirmCovers(double fund) =>
            0.62 + 1e-9 >= fund ||
            OrderFundingEngine.decide(
                  needUsd: fund,
                  haveHereUsd: 0.62,
                  investmentsUsd: other - 0.62,
                ).route ==
                OrderFundingRoute.move;
        double maxOn({bool Function(double)? covers}) => slipMaxWithReachUsd(
            venueMaxUsd: venueMax,
            upperUsd:
                hypercoreMaxOrderUsd(availableUsd: cash + other, leverage: lev),
            reachUsd: slipDollarsReachUsd(reachUsd: other, dollarsUsd: 0.62),
            fundUsdFor: fundFor,
            covers: covers);
        final dollars = maxOn(covers: confirmCovers);
        // More than the Investing cash alone, less than everything added
        // up: a margin, never the notional it opens.
        expect(dollars, greaterThan(venueMax + 3));
        expect(dollars, lessThan(cash + other));
        // Confirm takes the move for it, and for nothing a cent over what
        // the reach or its own buffer allows.
        expect(confirmCovers(fundFor(dollars)), isTrue);
        expect(dollars, lessThanOrEqualTo(maxOn()));
        expect(
            maxChoiceOffered(
                bitcoinUsd: bitcoin, dollarsUsd: dollars, walletUsd: dollars),
            isFalse);
      });
    }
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
