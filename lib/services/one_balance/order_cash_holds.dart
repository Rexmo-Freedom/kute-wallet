// lib/services/one_balance/order_cash_holds.dart
//
// "That venue's cash is the order's that is on its way." What an order the
// person ACCEPTED holds of its OWN venue's cash, from the accept until it
// is placed, failed, cancelled or dropped: the cash that was already there
// for it and the money that lands there for it (founder, 8 December 2026:
// an Investing order of $10.53 was on its way with $8.33 ready and $2.63
// arriving; a Predictions ticket opened meanwhile counted that whole
// Investing cash in Available and Max, its funding was approved on it,
// the Investing leg was then refused as too small and the bet stopped).
//
// The committed-funds ledger (`committed_funds.dart`) holds what an order
// is about to MOVE: Dollars, Bitcoin, the OTHER venue's cash. This file
// holds what it is about to SPEND where it is. The two never overlap: a
// leg's cash is in the ledger until it is sent, in transit it is nowhere,
// and landed at the order's venue it is counted here.
//
// Nothing is stored. The hold is read from the order itself, so it cannot
// outlive it and needs no release call:
//
//  * the queued order (`pendingHyperliquidOrderProvider`,
//    `pendingPolymarketBetProvider`) while it is accepted and not over:
//    waiting for its money, placing, or its answer not in yet, and the
//    step before (held behind a live funding chain). What it holds is what
//    it will spend: the Investing order's required cash, the bet's stake
//    plus the venue's fee ceiling and the rounding cent;
//  * a funding chain still live at the venue with no queued order behind
//    it (`fundedOrdersProvider`: margin added to a position, the moment
//    before an order is queued): its order's amount.
//
// It ends with the order: placed (the cash is spent and the venue's read
// shows it), failed, cancelled, dropped (the intent is cleared or over,
// the record no longer live). A restart starts with no queued order and
// no live record; a standing order resumed after it queues its order
// again (`standing_orders_provider.dart`), and the hold is back with it.
//
// Readers: the venue-cash puller (`venue_cash_source.dart`: every plan,
// reach and candidate for another order or a move to Dollars), and the
// instant figures built on the last venue read
// (`investments_spendable.dart`). An order's own reads never count its
// own hold (`exceptOrderOn`).
//
// Privacy: local only, nothing here is tracked.

import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/providers/pending_hyperliquid_order_provider.dart'
    show
        PendingHlOrderAutoFire,
        PendingHlOrderIntent,
        PendingHyperliquidOrderNotifier,
        pendingHyperliquidOrderProvider;
import 'package:kute/providers/pending_polymarket_bet_provider.dart'
    show PendingBetIntent, pendingPolymarketBetProvider;
import 'package:kute/providers/venue_sweeper_provider.dart'
    show pendingBetBlocksNewBet, pendingBetHoldsCash;
import 'package:kute/services/funding/owned_address_resolver.dart'
    show ProviderReader;
import 'package:kute/services/one_balance/committed_funds.dart';
import 'package:kute/services/one_balance/funded_orders.dart';
import 'package:kute/services/one_balance/money_steps.dart' show MoneyPlace;
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/polymarket/market_buy_quote.dart'
    show PolymarketMarketBuyQuote;
import 'package:kute/services/polymarket/polymarket_fee_terms.dart';

double _clean(double v) => v.isFinite && v > 0 ? v : 0;

/// The Predictions cash the bet in [intent] takes: its stake plus the
/// venue's fee ceiling at the order's worst price (a limit's own price,
/// else the shown price plus its slippage, exactly as the bet slip sizes
/// it) and the rounding cent. The documented fee maxima when the market's
/// own were not read: it can only hold a little more. Pure.
double pendingBetCashUsd(PendingBetIntent intent) {
  final stake = _clean(intent.amount);
  if (stake <= 0) return 0;
  final price = intent.isLimit && intent.limitPrice > 0
      ? intent.limitPrice.clamp(0.0001, 0.9999).toDouble()
      : (intent.expectedPrice * (1 + intent.slippagePct / 100))
          .clamp(0.01, 0.99)
          .toDouble();
  final terms = intent.feeTerms ?? PolymarketFeeTerms.worstCase;
  return terms.allInCost(stake, price) +
      PolymarketMarketBuyQuote.roundingHeadroom;
}

/// What the accepted order on [venue] holds of that venue's own cash
/// right now: see the file header. Zero when no order is on its way
/// there. Pure.
double orderVenueCashHoldUsd(
  OneBalanceVenue venue, {
  required PendingHlOrderIntent? investingOrder,
  required PendingBetIntent? predictionsBet,
  required List<FundedOrderRecord> runs,
}) {
  var held = 0.0;
  switch (venue) {
    case OneBalanceVenue.investing:
      final order = investingOrder;
      if (order != null &&
          PendingHyperliquidOrderNotifier.blocksNewOrder(order, runs)) {
        held = _clean(PendingHlOrderAutoFire.requiredFor(order));
      }
    case OneBalanceVenue.predictions:
      final bet = predictionsBet;
      if (bet != null &&
          (pendingBetHoldsCash(bet) || pendingBetBlocksNewBet(bet, runs))) {
        held = pendingBetCashUsd(bet);
      }
  }
  // A chain still moving money for the venue, whatever is queued behind
  // it: at least its order's amount.
  final run = FundedOrdersNotifier.activeOf(runs, venue);
  if (run != null && run.label.kind != FundedOrderKind.transfer) {
    held = math.max(held, _clean(run.label.orderUsd));
  }
  return held;
}

/// [orderVenueCashHoldUsd] for the app's own state, followed live: the
/// figures built on it move the moment an order is accepted or ends.
final orderVenueCashHeldProvider =
    Provider.family<double, OneBalanceVenue>((ref, venue) {
  final runs = ref.watch(fundedOrdersProvider);
  return orderVenueCashHoldUsd(
    venue,
    investingOrder: venue == OneBalanceVenue.investing
        ? ref.watch(pendingHyperliquidOrderProvider)
        : null,
    predictionsBet: venue == OneBalanceVenue.predictions
        ? ref.watch(pendingPolymarketBetProvider)
        : null,
    runs: runs,
  );
});

OneBalanceVenue? _venueOfCash(MoneyPlace from) => switch (from) {
      MoneyPlace.investing => OneBalanceVenue.investing,
      MoneyPlace.predictions => OneBalanceVenue.predictions,
      _ => null,
    };

/// Everything accepted orders hold of [from] right now, for a check (the
/// puller's plan, reach and candidates): what the ledger holds for legs
/// about to leave it, and, for a venue's cash, what the order on its way
/// at that venue will spend there. Less the order on [exceptOrderOn]'s
/// own: its share is not someone else's.
double heldForOrdersUsd(ProviderReader read, MoneyPlace from,
    {OneBalanceVenue? exceptOrderOn}) {
  var held = 0.0;
  try {
    held = read(committedFundsProvider.notifier)
        .heldUsd(from, exceptHeldOn: exceptOrderOn);
  } catch (_) {}
  final venue = _venueOfCash(from);
  if (venue != null && venue != exceptOrderOn) {
    try {
      held += read(orderVenueCashHeldProvider(venue));
    } catch (_) {}
  }
  return held;
}

/// What accepted orders hold of [venue]'s cash right now, watched: the
/// ledger's share and the venue's own order's. What the instant figures
/// take off the last venue read.
double watchVenueCashHeldUsd(Ref ref, OneBalanceVenue venue) =>
    watchCommittedUsd(ref, venueCashPlaceOf(venue)) +
    ref.watch(orderVenueCashHeldProvider(venue));
