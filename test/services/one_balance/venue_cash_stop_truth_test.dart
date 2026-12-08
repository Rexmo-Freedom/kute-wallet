// What a venue-cash order says when it stops (venue_cash_funded_order.dart
// `_truth`, slip_shortfall.dart `fundedStopLine`): only what really
// happened to its money. The founder's bet of 8 December 2026: its one
// leg, $2.07 from Investing, was refused as too small with nothing moved,
// and the slip said "Your $8.00 is in Dollars. Tap to place." over $0.62
// of Dollars. Nothing moved: the plain "this did not complete"; part of
// the money landed somewhere: that place and that amount.

import 'dart:async';

import 'package:flutter/material.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/helpers/auth_grant.dart';
import 'package:kute/helpers/venue_intents.dart';
import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/screens/shared/slip_shortfall.dart'
    show fundedStopLine, slipStoppedDoorIsRetry;
import 'package:kute/services/funding/settlement_runner.dart'
    show SettlementStepUpHook;
import 'package:kute/services/one_balance/bitcoin_funded_order.dart';
import 'package:kute/services/one_balance/bitcoin_to_dollars_leg.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/multi_source_move.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/venue_cash_funded_order.dart';
import 'package:kute/services/one_balance/venue_cash_source.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/tracking_service.dart';

final _now = DateTime.utc(2026, 12, 8, 10, 19);

String _money(double usd) => '\$${usd.toStringAsFixed(2)}';

/// The other venue's cash. Straight into the order's venue under the
/// approval; [directError] is thrown there instead (a refusal that is not
/// about the route: the leg does not go at all), [refuseDirect] sends it
/// home to Dollars, where [homeError] is thrown instead.
class _Other implements VenueCashSource, DirectVenueCashSource {
  _Other(this.venue, this.cash);

  @override
  final OneBalanceVenue venue;
  double cash;
  Object? directError;
  String? refuseDirect;
  Object? homeError;

  /// The straight-in leg waits here before it goes.
  Completer<void>? gate;
  final direct = <double>[];
  final home = <double>[];

  @override
  Duration get estimatedArrival => kVenuePullEta[venue]!;
  @override
  Future<double> availableUsd() async => cash;

  @override
  Future<VenueMoveResult> pull(double usd, {required String purpose}) async {
    final e = homeError;
    if (e != null) throw e;
    home.add(usd);
    cash -= usd;
    return VenueMoveResult(
        quoteId: 'q_home',
        orderId: 'ord_home',
        sentUsd: usd,
        arrivingUsdEstimate: usd - 0.05);
  }

  @override
  bool canPullTo(VenueCashDestination destination) =>
      destination != VenueCashDestination.dollars;

  @override
  Future<VenueMoveResult> pullTo(VenueCashDestination destination, double usd,
      {required String purpose, required MoveAuthorization auth}) async {
    final refusal = refuseDirect;
    if (refusal != null) throw DirectRouteRefused(refusal);
    final grant = (auth as ApprovedLegAuthorization).grant;
    if (!DirectLegGrants.take(grant,
        venue: venue.name,
        destination: destination.code,
        amount: IntentUnits.usd(usd))) {
      throw const DirectRouteRefused('settlement_declined');
    }
    await gate?.future;
    final e = directError;
    if (e != null) throw e;
    direct.add(usd);
    cash -= usd;
    return VenueMoveResult(
        quoteId: 'q_direct',
        orderId: 'ord_direct',
        sentUsd: usd,
        arrivingUsdEstimate: usd - 0.29);
  }
}

class _Run {
  _Run({
    required this.venue,
    required this.orderUsd,
    required this.fundUsd,
    required this.readyUsd,
    required this.dollars,
    required double otherCash,
  }) : other = _Other(
            OneBalanceVenue.values.firstWhere((v) => v != venue), otherCash);

  final OneBalanceVenue venue;
  final double orderUsd;
  final double fundUsd;
  final double readyUsd;
  double dollars;
  final _Other other;

  /// What the order's own move from Dollars answers (default: it goes).
  OrderFundingOutcome Function(double usd)? onQueue;
  Completer<void>? queueGate;

  /// What the move on from Dollars answers (default: it goes).
  OrderFundingOutcome Function(double usd)? onMore;

  /// Orchestra statuses by order id (default: completed).
  final statuses = <String, String>{};
  final queued = <double>[];
  final more = <double>[];
  var dropped = 0;

  late ProviderContainer c;
  late VenueCashPuller puller;
  late VenueCashPlan plan;
  late String runId;
  late AuthGrant grant;

  FundedOrderRecord get record =>
      c.read(fundedOrdersProvider).firstWhere((r) => r.id == runId);

  Future<void> until(bool Function() ok, {int tries = 1500}) async {
    for (var i = 0; i < tries && !ok(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 2));
    }
    expect(ok(), isTrue);
  }

  BitcoinLegEnv get env => BitcoinLegEnv(
        ownSpark: () async => 'spark1own',
        send: ({
          required String sparkAddress,
          required BitcoinLegPlan plan,
          required SettlementStepUpHook stepUp,
          required void Function() onSending,
        }) =>
            throw StateError('no bitcoin in this order'),
        watcher: ({required DateTime since}) =>
            throw StateError('the balance is never the landing signal'),
        dollarsNow: () => dollars,
        freshDollars: () async => null,
        legStatus: (id) async => statuses[id] ?? 'completed',
        legPollEvery: const Duration(milliseconds: 1),
        checkDollars: () {},
      );

  Future<BitcoinFundedRun> start() async {
    puller = VenueCashPuller(
      sources: [other],
      readDollars: () => dollars,
      minimumUsd: (_) async => 1,
      sleep: (_) async {},
    );
    c = ProviderContainer(overrides: [
      bitcoinLegEnvProvider.overrideWithValue(env),
      venueCashPullerProvider.overrideWithValue(puller),
    ]);
    addTearDown(c.dispose);
    final destination = venueCashDestinationOf(venue);
    plan = await puller.plan(
        neededUsd: fundUsd, exclude: venue, destination: destination);
    expect(plan.covers, isTrue);
    grant = AuthGrants.issue(
      SensitiveIntent(
        action: venue == OneBalanceVenue.investing
            ? SensitiveAction.hlOrder
            : SensitiveAction.pmBet,
        walletId: 'w',
        venue: venue == OneBalanceVenue.investing
            ? IntentVenue.hyperliquid
            : IntentVenue.polymarket,
        destination: 'm',
        asset: 'm',
        amountMax: IntentUnits.usd(orderUsd),
        limits: {
          VenueLimit.directLegs: puller.directLegLimit(plan, destination),
        },
        ttl: AuthGrants.autofireTtl,
      ),
      method: AuthGrantMethod.biometric,
      now: _now,
    );
    final run = c.read(venueCashFundedOrderRunnerProvider).start(
          VenueCashFundedRequest(
            venue: venue,
            grant: grant,
            label: FundedOrderLabel(
              venue: venue,
              orderUsd: orderUsd,
              side: venue == OneBalanceVenue.investing ? 'Long' : 'Yes',
              market: 'm',
              marketKey: 'm',
            ),
            fundUsd: fundUsd,
            readyUsd: readyUsd,
            plan: plan,
            queue: ({required double fundUsd, required double readyUsd}) async {
              await queueGate?.future;
              queued.add(fundUsd);
              if (fundUsd <= 0) return const OrderFundingNotNeeded();
              final answer = onQueue?.call(fundUsd);
              if (answer != null) return answer;
              dollars -= fundUsd;
              return OrderFundingFunded(VenueMoveResult(
                  quoteId: 'q_dollars',
                  orderId: 'ord_dollars',
                  sentUsd: fundUsd,
                  arrivingUsdEstimate: fundUsd - 0.05,
                  operationId: 'op_dollars'));
            },
            fundMore: (controller, usd) async {
              more.add(usd);
              final answer = onMore?.call(usd);
              if (answer != null) return answer;
              dollars -= usd;
              return OrderFundingFunded(VenueMoveResult(
                  quoteId: 'q_onward',
                  orderId: 'ord_onward',
                  sentUsd: usd,
                  arrivingUsdEstimate: usd - 0.05));
            },
            dropOrder: () {
              dropped++;
              grant.revoke();
            },
            // The venue never holds enough in these runs: the order is
            // placed only by a test that lets it.
            awaitPlacement: ({required onCredited}) async {
              for (var i = 0; i < 3000; i++) {
                if (grant.revoked) return false;
                await Future<void>.delayed(const Duration(milliseconds: 2));
              }
              return false;
            },
          ),
        );
    runId = run.id;
    return run;
  }
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    AuthGrants.clock = () => _now;
    FundedOrdersNotifier.persist = false;
    MultiSourceMoveStore.reset();
    DirectRouteRefusals.reset();
    OrderFundingJourney.reset();
    VenueCashFundedOrderRunner.dollarsCatchUp =
        const Duration(milliseconds: 20);
    VenueCashFundedOrderRunner.dollarsPollEvery =
        const Duration(milliseconds: 2);
    TrackingService.debugTrackObserver = (_, __) {};
  });

  tearDown(() {
    AuthGrants.clock = DateTime.now;
    FundedOrdersNotifier.persist = true;
    TrackingService.debugTrackObserver = null;
    VenueCashFundedOrderRunner.dollarsCatchUp = const Duration(seconds: 30);
    VenueCashFundedOrderRunner.dollarsPollEvery =
        const Duration(milliseconds: 500);
    VenueCashFundedOrderRunner.legMaxWait = const Duration(minutes: 12);
  });

  /// The founder's bet: $8.00 on Yes, $6.84 ready in Predictions, $1.72
  /// to fund, Dollars $0.62 (under the dollar a move on takes), so the
  /// whole move is one leg from Investing.
  _Run foundersBet() => _Run(
        venue: OneBalanceVenue.predictions,
        orderUsd: 8,
        fundUsd: 1.72,
        readyUsd: 6.84,
        dollars: 0.62,
        otherCash: 8.33,
      );

  /// An Investing order of $10.76: $5.00 from Dollars and the rest from
  /// Predictions.
  _Run twoSources() => _Run(
        venue: OneBalanceVenue.investing,
        orderUsd: 10.76,
        fundUsd: 9.11,
        readyUsd: 2.37,
        dollars: 5,
        otherCash: 5,
      );

  group('nothing moved: the plain line, never a place', () {
    test(
        'the founder\'s bet: its one leg, \$2.07 from Investing, refused as '
        'under the minimum', () async {
      final h = foundersBet();
      h.other.directError =
          const RouteUnavailable('hyperliquid_cctp_below_minimum');
      final run = await h.start();
      // The plan the approval bound: Investing alone, the leg the report
      // names; Dollars under a dollar are left where they are.
      expect(h.plan.dollarsUsd, 0);
      expect(h.plan.pulls.single.venue, OneBalanceVenue.investing);
      expect(h.plan.pulls.single.usd, closeTo(2.07, 0.011));

      expect(await run.ended, BitcoinFundedEnd.notSent);
      expect(h.other.direct, isEmpty);
      expect(h.other.home, isEmpty);
      expect(h.queued.where((usd) => usd > 0), isEmpty);
      expect(h.dollars, 0.62);
      expect(h.dropped, 1);

      final record = h.record;
      expect(record.stage, FundedOrderStage.failed);
      expect(record.reason, 'not_sent');
      expect(record.moneyAt, isNull);
      expect(record.movedUsd, isNull);
      final line = fundedStopLine(l10n, record, _money);
      expect(line, isNot(contains('is in Dollars')));
      expect(line, isNot(contains('is in Predictions')));
      expect(line, isNot(contains('Tap to place')));
      expect(line, record.message ?? l10n.betActionNotCompleted);
      // Before: the lie on the slip.
      expect(line, isNot(l10n.slipFundingReadyToPlace(_money(8))));
    });

    test('the same leg refused on the way home too (the second try)', () async {
      final h = foundersBet();
      h.other.refuseDirect = 'no_route';
      h.other.homeError =
          const RouteUnavailable('hyperliquid_cctp_below_minimum');
      final run = await h.start();
      expect(await run.ended, BitcoinFundedEnd.notSent);
      final record = h.record;
      expect(record.reason, 'not_sent');
      expect(record.moneyAt, isNull);
      expect(fundedStopLine(l10n, record, _money),
          record.message ?? l10n.betActionNotCompleted);
    });

    test('Dollars\' own share refused, and the other leg refused: nothing '
        'left anywhere', () async {
      final h = twoSources();
      h.onQueue = (_) => const OrderFundingRefused('route_unavailable');
      h.other.directError = const RouteUnavailable('below_minimum');
      final run = await h.start();
      await run.ended;
      await h.until(() => !h.record.stage.active);
      expect(h.dollars, 5);
      expect(h.other.cash, 5);
      final record = h.record;
      expect(record.reason, 'not_sent');
      expect(record.moneyAt, isNull);
      expect(fundedStopLine(l10n, record, _money),
          isNot(contains('is in Dollars')));
    });

    test('a record with no words and no place is never an empty line', () {
      final record = FundedOrderRecord(
        id: 'r',
        label: const FundedOrderLabel(
            venue: OneBalanceVenue.predictions,
            orderUsd: 8,
            side: 'Yes',
            market: 'm',
            marketKey: 'm'),
        stage: FundedOrderStage.failed,
        createdAt: _now,
        updatedAt: _now,
        reason: 'venue_cash_pending',
      );
      expect(fundedStopLine(l10n, record, _money), l10n.betActionNotCompleted);
    });
  });

  group('part of the money landed: that place, that amount', () {
    test(
        'Dollars\' \$5.00 went into Investing, then the Predictions leg was '
        'refused: "Your \$5.00 is in Investing"', () async {
      final h = twoSources();
      // The leg is refused only once the Dollars have gone.
      h.other.gate = Completer<void>();
      h.other.directError = const RouteUnavailable('below_minimum');
      final run = await h.start();
      await h.until(() => h.queued.contains(5));
      h.other.gate!.complete();
      await run.ended;
      expect(h.dollars, 0);
      expect(h.other.cash, 5, reason: 'the refused leg left nothing');

      final record = h.record;
      expect(record.stage, FundedOrderStage.failed);
      expect(record.moneyAt, FundedMoneyAt.venue);
      expect(record.movedUsd, 5);
      expect(fundedStopLine(l10n, record, _money),
          endsWith(l10n.slipFundingInInvesting(_money(5))));
      // Never the whole order, never Dollars.
      expect(fundedStopLine(l10n, record, _money),
          isNot(contains(_money(10.76))));
    });

    test(
        'the Predictions leg came home to Dollars and its move on was '
        'refused: "Your \$4.15 is in Dollars"', () async {
      final h = twoSources();
      h.other.refuseDirect = 'no_route';
      h.onMore = (_) => const OrderFundingRefused('route_unavailable');
      final run = await h.start();
      await run.ended;
      expect(h.other.home, hasLength(1));
      final landed = h.other.home.single - 0.05;

      final record = h.record;
      expect(record.stage, FundedOrderStage.ready);
      expect(record.moneyAt, FundedMoneyAt.investments);
      expect(record.movedUsd, closeTo(landed, 0.005));
      expect(fundedStopLine(l10n, record, _money),
          l10n.slipFundingReadyToPlace(_money(record.movedUsd!)));
      expect(fundedStopLine(l10n, record, _money),
          isNot(contains(_money(10.76))));
    });

    test(
        'Dollars\' share refused while the other leg was still being sent: '
        'said again once it went, "Your \$3.91 is in Investing"', () async {
      final h = twoSources();
      h.other.gate = Completer<void>();
      h.onQueue = (_) => const OrderFundingRefused('route_unavailable');
      final run = await h.start();
      await run.ended;
      // Stopped with the leg not known yet: nothing is claimed.
      expect(h.record.reason, 'not_sent');
      expect(h.record.moneyAt, isNull);
      // The leg goes all the same (it was already with its rail).
      h.other.gate!.complete();
      await h.until(() => h.record.moneyAt != null);
      final record = h.record;
      expect(h.other.direct, hasLength(1));
      expect(record.moneyAt, FundedMoneyAt.venue);
      expect(record.reason, 'venue_refused');
      expect(record.movedUsd, closeTo(h.other.direct.single - 0.29, 0.005));
      expect(fundedStopLine(l10n, record, _money),
          endsWith(l10n.slipFundingInInvesting(_money(record.movedUsd!))));
    });

    test(
        'everything went and one leg is only late: the order\'s own amount, '
        'as before', () async {
      VenueCashFundedOrderRunner.legMaxWait = const Duration(milliseconds: 15);
      final h = twoSources();
      h.statuses['ord_direct'] = 'processing';
      final run = await h.start();
      expect(await run.ended, BitcoinFundedEnd.ready);
      final record = h.record;
      expect(record.reason, 'timeout');
      expect(record.moneyAt, FundedMoneyAt.venue);
      expect(record.movedUsd, isNull);
      expect(fundedStopLine(l10n, record, _money),
          l10n.slipFundingInInvesting(_money(10.76)));
    });
  });

  group('the record', () {
    test('keeps the amount across a restart', () {
      final record = FundedOrderRecord(
        id: 'r',
        label: const FundedOrderLabel(
            venue: OneBalanceVenue.investing,
            orderUsd: 10.76,
            side: 'Long',
            market: 'BTC',
            marketKey: 'BTC'),
        stage: FundedOrderStage.failed,
        createdAt: _now,
        updatedAt: _now,
        reason: 'venue_cash_pending',
        moneyAt: FundedMoneyAt.venue,
        movedUsd: 5,
      );
      final again = FundedOrderRecord.fromJson(record.toJson())!;
      expect(again.movedUsd, 5);
      expect(again.moneyAt, FundedMoneyAt.venue);
      expect(fundedStopLine(l10n, again, _money),
          l10n.slipFundingInInvesting(_money(5)));
    });

    test('the Bitcoin path names what its leg added, as before', () {
      final record = FundedOrderRecord(
        id: 'r',
        label: const FundedOrderLabel(
            venue: OneBalanceVenue.predictions,
            orderUsd: 8,
            side: 'Yes',
            market: 'm',
            marketKey: 'm'),
        stage: FundedOrderStage.ready,
        createdAt: _now,
        updatedAt: _now,
        addUsd: 3,
        reason: 'timeout',
        moneyAt: FundedMoneyAt.investments,
      );
      expect(fundedStopLine(l10n, record, _money),
          l10n.slipFundingReadyToPlace(_money(3)));
    });
  });

  group('the stopped ticket\'s button', () {
    test('reads "Try again" on its door only while the Bitcoin covers what '
        'is missing', () {
      // The founder: $1.72 to add, 233 sats too small to swap.
      expect(slipStoppedDoorIsRetry(bitcoinAddUsd: 1.72, bitcoinUsd: 0), isFalse);
      expect(
          slipStoppedDoorIsRetry(bitcoinAddUsd: 1.72, bitcoinUsd: 1.5), isFalse);
      expect(
          slipStoppedDoorIsRetry(bitcoinAddUsd: 1.72, bitcoinUsd: 1.72), isTrue);
      expect(slipStoppedDoorIsRetry(bitcoinAddUsd: 1.72, bitcoinUsd: 40), isTrue);
      // Nothing missing from Bitcoin: no door to name.
      expect(slipStoppedDoorIsRetry(bitcoinAddUsd: 0, bitcoinUsd: 40), isFalse);
    });
  });
}
