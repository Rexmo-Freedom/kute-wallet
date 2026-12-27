// lib/services/pair_refs.dart
//
// PAIR REFERENCES OF PAYMENTS (founder decision, 1 December 2026: "do all
// of this"). PostHog knows what each person does; `pay_ref` lets it join
// the two people of one payment: the payer's `send_completed` /
// `transaction_sent` and the payee's `transaction_received` carry the same
// one-way reference (TrackingService.orderRef) of a value BOTH wallets
// observe.
//
// Per rail (Breez Spark SDK `Payment.details`):
//   * Lightning (`PaymentDetails.lightning`, and a Spark HTLC transfer,
//     `PaymentDetails.spark` with `htlcDetails`): the PAYMENT HASH. Payer
//     and payee see the same hash; it lives in the invoice only and no
//     public explorer lists it. INCLUDED.
//   * Spark transfers (BTC to a Spark address, `PaymentDetails.spark`
//     without an HTLC) and Spark tokens (USDB Dollars,
//     `PaymentDetails.token`'s `txHash`): the Spark explorer (Sparkscan,
//     public API) lists every address's transfers with their ids, so a
//     reference of the id could be matched back to addresses. EXCLUDED.
//   * On-chain deposits / withdrawals and every public chain: the txid is
//     public. EXCLUDED.
//
// The `Payment.id` itself is a per-wallet record id (the payer's and the
// payee's differ on Lightning), so `send_ref` (its reference, used only to
// fire once) stays as it is and `pay_ref` rides beside it.
//
// The hash never leaves the device: only `pay_ref`.

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' as breez;

import 'package:kute/services/tracking_service.dart';

abstract final class PairRefs {
  /// `pay_ref` for a Lightning payment hash (hex, any case); null when
  /// empty.
  static String? payRefForHash(String? paymentHash) {
    final h = paymentHash?.trim().toLowerCase() ?? '';
    if (h.isEmpty) return null;
    return TrackingService.orderRef(h);
  }

  /// `pay_ref` for [payment] when its rail is included (see the file
  /// header), else null.
  static String? payRefOf(breez.Payment? payment) {
    final d = payment?.details;
    if (d is breez.PaymentDetails_Lightning) {
      return payRefForHash(d.htlcDetails.paymentHash);
    }
    if (d is breez.PaymentDetails_Spark) {
      return payRefForHash(d.htlcDetails?.paymentHash);
    }
    return null;
  }

  /// `pay_ref` of payments this app just sent, by their `Payment.id`, for
  /// the send flow's outcome event (the send providers return the id
  /// only). Bounded; analytics bookkeeping only.
  static final Map<String, String> _sent = {};

  /// Remembers [payment]'s `pay_ref` (when its rail has one) under its id.
  static void rememberSent(breez.Payment payment) {
    try {
      final ref = payRefOf(payment);
      if (ref == null || payment.id.isEmpty) return;
      if (_sent.length >= 64) _sent.remove(_sent.keys.first);
      _sent[payment.id] = ref;
    } catch (_) {/* analytics only */}
  }

  /// [rememberSent] for a payment still inside the send's own response.
  /// The read happens INSIDE the guard: this runs right after the money
  /// moved, in the send's own try block, so nothing here (not even
  /// reading the response) may ever throw and turn a payment that went
  /// through into a reported failure.
  static void rememberSentFrom(breez.Payment Function() read) {
    try {
      rememberSent(read());
    } catch (_) {/* analytics only */}
  }

  /// The `pay_ref` remembered for the sent payment [paymentId], or null.
  static String? sentPayRef(String? paymentId) =>
      paymentId == null ? null : _sent[paymentId];

  static void debugReset() => _sent.clear();
}
