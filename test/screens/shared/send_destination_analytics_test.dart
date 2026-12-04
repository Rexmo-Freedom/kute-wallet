// Where an outside send goes (founder, 1 December 2026): categories, an
// allowlisted provider and a local repeat count only. Never an address,
// the part before the @, an invoice, or a reference of any of them.

import 'dart:convert';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' as breez;
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/swap_order_model.dart';
import 'package:kute/models/transactions_model.dart';
import 'package:kute/screens/shared/send/send_destination_analytics.dart';
import 'package:kute/services/tracking_service.dart';

const _source = breez.PaymentRequestSource();

breez.SendPaymentMethod _bitcoin() => breez.SendPaymentMethod.bitcoinAddress(
      address: const breez.BitcoinAddressDetails(
          address: 'bc1qexampleexampleexampleexample',
          network: breez.BitcoinNetwork.bitcoin,
          source: _source),
      feeQuote: breez.SendOnchainFeeQuote(
        id: 'q',
        expiresAt: BigInt.one,
        speedFast: breez.SendOnchainSpeedFeeQuote(
            userFeeSat: BigInt.one, l1BroadcastFeeSat: BigInt.one),
        speedMedium: breez.SendOnchainSpeedFeeQuote(
            userFeeSat: BigInt.one, l1BroadcastFeeSat: BigInt.one),
        speedSlow: breez.SendOnchainSpeedFeeQuote(
            userFeeSat: BigInt.one, l1BroadcastFeeSat: BigInt.one),
        isEstimate: false,
      ),
    );

breez.SendPaymentMethod _bolt11() => breez.SendPaymentMethod.bolt11Invoice(
      invoiceDetails: breez.Bolt11InvoiceDetails(
        expiry: BigInt.from(3600),
        invoice: const breez.Bolt11Invoice(
            bolt11: 'lnbc1fakeinvoice', source: _source),
        minFinalCltvExpiryDelta: BigInt.from(18),
        network: breez.BitcoinNetwork.bitcoin,
        payeePubkey: '02cc',
        paymentHash: 'ab' * 32,
        paymentSecret: 'cd' * 32,
        routingHints: const [],
        timestamp: BigInt.one,
      ),
      lightningFeeSats: BigInt.zero,
    );

SparkTransaction _lnSend(String id, String? lnAddress) => SparkTransaction(
      id: id,
      timestamp: DateTime(2026, 12, 1),
      isConfirmed: true,
      details: breez.Payment(
        id: id,
        paymentType: breez.PaymentType.send,
        status: breez.PaymentStatus.completed,
        amount: BigInt.from(1000),
        fees: BigInt.zero,
        timestamp: BigInt.one,
        method: breez.PaymentMethod.lightning,
        details: breez.PaymentDetails.lightning(
          invoice: 'lnbc1x',
          destinationPubkey: '02dd',
          htlcDetails: breez.SparkHtlcDetails(
              paymentHash: 'ee' * 32,
              expiryTime: BigInt.one,
              status: breez.SparkHtlcStatus.preimageShared),
          lnurlPayInfo: breez.LnurlPayInfo(lnAddress: lnAddress),
        ),
      ),
    );

SwapOrder _order(String id, String address,
        {String coinTo = 'USDC', String networkTo = 'POLYGON'}) =>
    SwapOrder(
      activityDirection: 'send',
      id: id,
      coinFrom: 'USDB',
      networkFrom: 'SPARK',
      coinTo: coinTo,
      networkTo: networkTo,
      depositAddress: 'spark1deposit',
      depositAmount: '5.00',
      withdrawalAmount: '4.90',
      status: 'finished',
      timestamp: 1,
      withdrawalAddress: address,
      depositMin: '0',
      depositMax: '0',
      rate: '0',
      refundAddress: 'spark1refund',
    );

void main() {
  group('dest_type', () {
    test('each destination kind maps to its type', () {
      expect(sendDestForMethod(_bitcoin()), {'dest_type': 'onchain_address'});
      expect(sendDestForMethod(_bolt11()), {'dest_type': 'invoice'});
      expect(
          sendDestForMethod(breez.SendPaymentMethod.sparkAddress(
              address: 'spark1someone', fee: BigInt.zero)),
          {'dest_type': 'spark_address'});
      expect(sendDestLnurl(address: 'maria@paykute.com'),
          {'dest_type': 'kute_user', 'dest_provider': 'kute'});
      expect(sendDestLnurl(address: 'Maria@PayKute.com'),
          {'dest_type': 'kute_user', 'dest_provider': 'kute'});
      expect(sendDestLnurl(address: 'bob@walletofsatoshi.com'),
          {'dest_type': 'lightning_address', 'dest_provider': 'walletofsatoshi.com'});
      expect(sendDestLnurl(lnurlDomain: 'livingroomofsatoshi.com'),
          {'dest_type': 'lnurl', 'dest_provider': 'walletofsatoshi.com'});
      expect(sendDestLnurl(lnurlDomain: 'paykute.com'),
          {'dest_type': 'kute_user', 'dest_provider': 'kute'});
      expect(sendDestLnurl(address: 'x@example.org', kuteRecipient: true),
          {'dest_type': 'kute_user', 'dest_provider': 'kute'});
      expect(sendDestType(SendDestType.coinAddress),
          {'dest_type': 'coin_address'});
    });

    test('an off-list domain is other, a missing one too', () {
      expect(sendDestLnurl(address: 'joao@lobo-family.pt'),
          {'dest_type': 'lightning_address', 'dest_provider': 'other'});
      expect(sendDestLnurl(lnurlDomain: 'pay.smallshop.example'),
          {'dest_type': 'lnurl', 'dest_provider': 'other'});
      expect(sendDestLnurl(), {'dest_type': 'lnurl', 'dest_provider': 'other'});
      expect(sendDestProvider('WWW.Strike.Me'), 'strike.me');
      expect(sendDestProvider('evil-strike.me'), 'other');
      expect(sendDestProvider('strike.me.example'), 'other');
    });

    test('the allowlist holds public providers only, lower-cased', () {
      for (final e in kSendDestProviderAllowlist.entries) {
        expect(e.key, e.key.toLowerCase());
        expect(e.key, isNot(contains('@')));
      }
      expect(kSendDestProviderAllowlist['paykute.com'], 'kute');
    });
  });

  group('dest_repeat', () {
    test('first, repeat and unknown', () {
      expect(sendDestRepeat(1), {'dest_repeat': 'first', 'dest_send_count': 1});
      expect(
          sendDestRepeat(3), {'dest_repeat': 'repeat', 'dest_send_count': 3});
      expect(sendDestRepeat(null), {'dest_repeat': 'unknown'});
    });

    test('Lightning address sends are counted from the history', () {
      final history = [
        _lnSend('a', 'bob@strike.me'),
        _lnSend('b', 'BOB@strike.me'),
        _lnSend('c', 'ana@strike.me'),
        _lnSend('d', null),
      ];
      expect(lnAddressSendCount(history, 'bob@strike.me'), 3);
      // The send just made is already in the history: counted once.
      expect(lnAddressSendCount(history, 'bob@strike.me', sentPaymentId: 'b'),
          2);
      expect(lnAddressSendCount(history, 'new@strike.me'), 1);
    });

    test('coin address sends are counted from the activity rows', () {
      final rows = [
        _order('o1', '0xAbC'),
        _order('o2', '0xabc'),
        _order('o3', '0xabc', networkTo: 'ARBITRUM'),
        _order('o4', '0xdef'),
      ];
      expect(
          coinAddressSendCount(rows,
              address: '0xABC',
              coinTo: 'usdc',
              networkTo: 'polygon',
              orderId: 'o2'),
          2);
      expect(
          coinAddressSendCount(rows,
              address: '0xabc',
              coinTo: 'USDC',
              networkTo: 'POLYGON',
              orderId: 'new'),
          3);
    });
  });

  test('send_completed carries the categories, never the destination', () {
    final seen = <(String, Map<String, Object>?)>[];
    TrackingService.setDisabled(true);
    TrackingService.debugTrackObserver = (e, p) => seen.add((e, p));
    addTearDown(() => TrackingService.debugTrackObserver = null);
    TrackingService.sendCompleted(
      flow: 'pay',
      network: 'lightning',
      asset: 'btc',
      amountSats: 1000,
      dedupeKey: 'dest-test-1',
      destination: {
        ...sendDestLnurl(
            address: 'joao.lobo@lobo-family.pt',
            lnurlDomain: 'lobo-family.pt'),
        ...sendDestRepeat(2),
      },
    );
    TrackingService.sendFailed(
      flow: 'pay',
      network: 'lightning',
      asset: 'btc',
      error: 'x',
      destination: sendDestLnurl(address: 'maria.silva@strike.me'),
    );
    final done = seen.singleWhere((e) => e.$1 == 'send_completed').$2!;
    expect(done['dest_type'], 'lightning_address');
    expect(done['dest_provider'], 'other');
    expect(done['dest_repeat'], 'repeat');
    expect(done['dest_send_count'], 2);
    final failed = seen.singleWhere((e) => e.$1 == 'send_failed').$2!;
    expect(failed['dest_provider'], 'strike.me');
    for (final (_, p) in seen) {
      final flat = jsonEncode(p).toLowerCase();
      for (final secret in [
        'joao',
        'lobo',
        'lobo-family',
        'maria',
        'silva',
        '@',
      ]) {
        expect(flat, isNot(contains(secret)), reason: secret);
      }
    }
  });
}
