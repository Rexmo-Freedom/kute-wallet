// Pair references (founder decision, 1 December 2026): the two sides of
// one payment or one share carry the same one-way reference, and nothing
// raw (hash, id, token, referral code) ever reaches an event.

import 'dart:convert';
import 'dart:math';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' as breez;
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/share_link_model.dart';
import 'package:kute/screens/share/share_market_sheet.dart'
    show shareLinkWithReferral, shareRefOfLink;
import 'package:kute/services/pair_refs.dart';
import 'package:kute/services/share_link_events.dart';
import 'package:kute/services/share_target.dart';
import 'package:kute/services/share_targets.dart';
import 'package:kute/services/tracking_service.dart';

const _hash =
    '9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08';

breez.Payment _payment({
  required String id,
  required breez.PaymentType type,
  required breez.PaymentMethod method,
  breez.PaymentDetails? details,
}) =>
    breez.Payment(
      id: id,
      paymentType: type,
      status: breez.PaymentStatus.completed,
      amount: BigInt.from(2100),
      fees: BigInt.zero,
      timestamp: BigInt.from(1764590000),
      method: method,
      details: details,
    );

breez.SparkHtlcDetails _htlc(String hash) => breez.SparkHtlcDetails(
      paymentHash: hash,
      expiryTime: BigInt.from(1764600000),
      status: breez.SparkHtlcStatus.preimageShared,
    );

breez.PaymentDetails _lightning(String hash) => breez.PaymentDetails.lightning(
      invoice: 'lnbc21u1pfakeinvoicefortests',
      destinationPubkey:
          '02aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',
      htlcDetails: _htlc(hash),
    );

/// Every string value in [params], nested maps and lists included.
String _flat(Map<String, Object>? params) => jsonEncode(params ?? const {});

void main() {
  late List<(String, Map<String, Object>?)> seen;
  late List<(String, Object)> setOnce;

  setUp(() {
    TrackingService.setDisabled(true);
    ShareTargets.debugReset();
    PairRefs.debugReset();
    seen = [];
    setOnce = [];
    TrackingService.debugTrackObserver = (e, p) => seen.add((e, p));
    TrackingService.debugSetOnceObserver = (n, v) => setOnce.add((n, v));
  });
  tearDown(() {
    TrackingService.debugTrackObserver = null;
    TrackingService.debugSetOnceObserver = null;
    ShareTargets.debugReset();
  });

  Map<String, Object>? paramsOf(String event) =>
      seen.lastWhere((e) => e.$1 == event).$2;

  group('pay_ref', () {
    test('Lightning: payer and payee get the same pay_ref', () {
      // Each wallet has its own payment record id; the hash is shared.
      final sent = _payment(
          id: 'payer-record-1',
          type: breez.PaymentType.send,
          method: breez.PaymentMethod.lightning,
          details: _lightning(_hash));
      final received = _payment(
          id: 'payee-record-9',
          type: breez.PaymentType.receive,
          method: breez.PaymentMethod.lightning,
          details: _lightning(_hash.toUpperCase()));
      final payerRef = PairRefs.payRefOf(sent);
      final payeeRef = PairRefs.payRefOf(received);
      expect(payerRef, isNotNull);
      expect(payerRef, payeeRef);
      expect(payerRef, TrackingService.orderRef(_hash));
      expect(payerRef, startsWith('ref_'));

      PairRefs.rememberSent(sent);
      TrackingService.sendCompleted(
        flow: 'pay',
        network: 'lightning',
        asset: 'btc',
        amountSats: 2100,
        dedupeKey: sent.id,
        payRef: PairRefs.sentPayRef(sent.id),
      );
      TrackingService.transactionReceived(
        network: 'lightning',
        amountSats: 2100,
        payRef: PairRefs.payRefOf(received),
      );
      final out = paramsOf('send_completed')!;
      final inn = paramsOf('transaction_received')!;
      expect(out['pay_ref'], payerRef);
      expect(inn['pay_ref'], payerRef);
      // send_ref: the install-local reference of the payer's record id.
      expect(out['send_ref'], TrackingService.localRef(sent.id));
      expect(inn['amount_sats'], 2100);
      for (final p in [out, inn]) {
        final flat = _flat(p).toLowerCase();
        expect(flat, isNot(contains(_hash)));
        expect(flat, isNot(contains('payer-record-1')));
        expect(flat, isNot(contains('payee-record-9')));
        expect(flat, isNot(contains('lnbc')));
      }
    });

    test('a Spark HTLC transfer pairs by its payment hash too', () {
      final p = _payment(
          id: 'x',
          type: breez.PaymentType.send,
          method: breez.PaymentMethod.spark,
          details: breez.PaymentDetails.spark(htlcDetails: _htlc(_hash)));
      expect(PairRefs.payRefOf(p), TrackingService.orderRef(_hash));
    });

    test('excluded rails send no pay_ref', () {
      final excluded = [
        // A plain Spark transfer: its id is listed by the public explorer.
        _payment(
            id: 'spark-transfer-id',
            type: breez.PaymentType.receive,
            method: breez.PaymentMethod.spark,
            details: const breez.PaymentDetails.spark()),
        // USDB (Spark token): the token tx hash is public.
        _payment(
            id: 'token-id',
            type: breez.PaymentType.receive,
            method: breez.PaymentMethod.token,
            details: breez.PaymentDetails.token(
              metadata: breez.PaymentTokenMetadata(
                identifier: 'btkn1usdb',
                issuerPublicKey: '02bb',
                name: 'USDB',
                ticker: 'USDB',
                decimals: 6,
                maxSupply: BigInt.from(1000000),
                isFreezable: false,
              ),
              txHash: 'aa' * 32,
              txType: breez.TokenTransactionType.transfer,
            )),
        // On-chain deposit and withdrawal: public txids.
        _payment(
            id: 'dep',
            type: breez.PaymentType.receive,
            method: breez.PaymentMethod.deposit,
            details: breez.PaymentDetails.deposit(txId: 'cc' * 32, vout: 0)),
        _payment(
            id: 'wd',
            type: breez.PaymentType.send,
            method: breez.PaymentMethod.withdraw,
            details: breez.PaymentDetails.withdraw(
                txId: 'dd' * 32, vout: 0, destinationAddress: 'bc1qdest')),
        // No live payload (a cache shell).
        _payment(
            id: 'shell',
            type: breez.PaymentType.receive,
            method: breez.PaymentMethod.lightning),
      ];
      for (final p in excluded) {
        expect(PairRefs.payRefOf(p), isNull, reason: p.id);
        PairRefs.rememberSent(p);
        expect(PairRefs.sentPayRef(p.id), isNull);
      }
      expect(PairRefs.payRefOf(null), isNull);
      TrackingService.transactionReceived(network: 'bitcoin', amountSats: 5);
      TrackingService.sendCompleted(
          flow: 'pay', network: 'bitcoin', asset: 'btc', dedupeKey: 'tx-x');
      expect(paramsOf('transaction_received')!.containsKey('pay_ref'), isFalse);
      expect(paramsOf('send_completed')!.containsKey('pay_ref'), isFalse);
    });
  });

  group('share_ref on market links', () {
    test('a minted token is 10 base32 chars and random', () {
      final a = newShareToken();
      final b = newShareToken();
      expect(a, matches(RegExp(r'^[a-z2-7]{10}$')));
      expect(a, isNot(b));
      expect(newShareToken(Random(1)), newShareToken(Random(1)));
    });

    test('the sharer and the opener carry the same share_ref', () {
      const token = 'abcde23456';
      final deep = ShareTarget.of(
              investing: false, slug: 'who-wins', outcome: 'Ana')!
          .link();
      final link = shareLinkWithReferral(deep, code: 'KUTE42', token: token);
      expect(link,
          'https://app.kutewallet.com/#/s/p/who-wins?o=Ana&r=KUTE42&s=$token');
      final sharerSide = shareRefOfLink(link)['share_ref'];
      expect(sharerSide, TrackingService.orderRef(token));

      final parsed = ShareTarget.parseLocation(Uri.parse(link.split('#').last))!;
      expect(parsed.target.token, token);
      ShareTargets.ingest(parsed.target,
          referral: parsed.referral, walletState: 'none');
      return Future<void>.delayed(Duration.zero).then((_) {
        final opened = paramsOf('share_link_opened')!;
        expect(opened['share_ref'], sharerSide);
        expect(opened['sharer_ref'], TrackingService.orderRef('KUTE42'));
        final flat = _flat(opened);
        expect(flat, isNot(contains(token)));
        expect(flat, isNot(contains('KUTE42')));
        expect(setOnce, [('first_share_ref', sharerSide!)]);
        expect(TrackingService.shareArrivalParams(), {'share_ref': sharerSide});
      });
    });

    test('an old link without a token opens as before, with no share_ref',
        () async {
      final parsed = ShareTarget.parseLocation(
          Uri.parse('/s/p/who-wins?o=Ana&r=KUTE42'))!;
      expect(parsed.target.token, isNull);
      expect(parsed.target,
          ShareTarget.of(investing: false, slug: 'who-wins', outcome: 'Ana'));
      ShareTargets.ingest(parsed.target,
          referral: parsed.referral, walletState: 'unlocked');
      await Future<void>.delayed(Duration.zero);
      final opened = paramsOf('share_link_opened')!;
      expect(opened.containsKey('share_ref'), isFalse);
      // The sharer still joins through the referral code's reference.
      expect(opened['sharer_ref'], TrackingService.orderRef('KUTE42'));
      expect(setOnce, isEmpty);
      expect(TrackingService.shareArrivalParams(), isEmpty);
      expect(shareRefOfLink(webShareLinkWithReferral(
          'https://app.kutewallet.com/#/s/p/who-wins')), isEmpty);
    });

    test('a token of the wrong shape is dropped alone', () {
      final parsed =
          ShareTarget.parseLocation(Uri.parse('/s/i/BTC?s=NOT!ATOKEN&r=AB1'))!;
      expect(parsed.target.slug, 'BTC');
      expect(parsed.target.token, isNull);
      expect(parsed.referral, 'AB1');
    });

    test('the token survives the park and an older park still decodes', () {
      final t = ShareTarget.of(investing: true, slug: 'BTC')!
          .withToken('zzzzz22222');
      final back = ShareTarget.decode(t.encode())!;
      expect(back.token, 'zzzzz22222');
      final old = ShareTarget.decode('p|who-wins|Ana')!;
      expect(old.token, isNull);
      expect(old.slug, 'who-wins');
    });

    test('the invite link never carries a token', () {
      expect(webShareLinkWithReferral('https://example.com/x',
              referralCode: 'AB1', token: 'abcde23456'),
          'https://app.kutewallet.com/#/?r=AB1');
    });
  });

  group('share_ref on claim links', () {
    test('creator and claimer carry the same share_ref, never the id', () {
      const id = 'lnk_01JDZK4M7Q2X9V3T5R6W8Y0ABC';
      ShareLinkEvents.created(ShareLinkKind.dollars, 500, linkId: id);
      ShareLinkEvents.shared(ShareLinkKind.dollars,
          result: 'success', linkId: id);
      ShareLinkEvents.claimed(ShareLinkKind.dollars, 500, linkId: id);
      ShareLinkEvents.paid(ShareLinkKind.dollars, 500, linkId: id);
      ShareLinkEvents.cancelled(ShareLinkKind.dollars, linkId: id);
      final ref = TrackingService.orderRef(id);
      for (final e in [
        'share_link_created',
        'share_link_shared',
        'share_link_claimed',
        'share_link_paid',
        'share_link_cancelled',
      ]) {
        expect(paramsOf(e)!['share_ref'], ref, reason: e);
        expect(_flat(paramsOf(e)), isNot(contains(id)), reason: e);
      }
      expect(setOnce, [('first_share_ref', ref)]);
    });

    test('without an id, no share_ref', () {
      ShareLinkEvents.created(ShareLinkKind.bitcoin, 2100);
      expect(paramsOf('share_link_created')!.containsKey('share_ref'), isFalse);
    });
  });

  group('first money action after a share arrival', () {
    test('carries share_ref once; a funding leg does not use it up', () {
      TrackingService.noteShareArrival('abcde23456');
      final ref = TrackingService.orderRef('abcde23456');
      TrackingService.track('swap_completed',
          params: {'purpose': 'conversion_leg'});
      expect(paramsOf('swap_completed')!.containsKey('share_ref'), isFalse);
      TrackingService.track('quick_wallet_started', params: {
        'entry_source': 'share_link',
        ...TrackingService.shareArrivalParams(),
      });
      expect(paramsOf('quick_wallet_started')!['share_ref'], ref);
      TrackingService.track('polymarket_bet_placed',
          params: {'amount_usd': 5.0});
      expect(paramsOf('polymarket_bet_placed')!['share_ref'], ref);
      TrackingService.track('hyperliquid_order_placed',
          params: {'amount_usd': 7.0});
      expect(
          paramsOf('hyperliquid_order_placed')!.containsKey('share_ref'),
          isFalse);
    });

    test('no arrival: money events are unchanged', () {
      TrackingService.track('polymarket_bet_placed',
          params: {'amount_usd': 5.0});
      expect(paramsOf('polymarket_bet_placed'), {'amount_usd': 5.0});
    });
  });

  group('send_ref of a public id is install-local', () {
    const txid =
        '4a5e1e4baab89f3a32518a88c31bc87f618f76673e2cc77ab2127b7afdeda33b';
    tearDown(() => TrackingService.debugSetLocalRefSecret(null));

    String? sendRefOn(String secret, String dedupe) {
      TrackingService.debugSetLocalRefSecret(secret);
      TrackingService.sendCompleted(
          flow: 'bitcoin_software',
          network: 'bitcoin',
          asset: 'btc',
          amountSats: 1,
          dedupeKey: dedupe);
      return seen.isEmpty ? null : seen.last.$2?['send_ref'] as String?;
    }

    test('two installs differ for the same txid; one install is stable', () {
      final a1 = TrackingService.localRef(txid);
      TrackingService.debugSetLocalRefSecret('a' * 64);
      final a = TrackingService.localRef(txid);
      expect(TrackingService.localRef(txid), a);
      TrackingService.debugSetLocalRefSecret('b' * 64);
      final b = TrackingService.localRef(txid);
      expect(a, isNot(b));
      expect(a, matches(RegExp(r'^ref_[0-9a-f]{16}$')));
      // Never the public one-way reference anyone can compute.
      for (final r in [a, b, a1]) {
        expect(r, isNot(TrackingService.orderRef(txid)));
      }
    });

    test('send_completed carries the install-local send_ref and dedupes', () {
      final first = sendRefOn('c' * 64, txid);
      expect(first, isNotNull);
      expect(first, isNot(TrackingService.orderRef(txid)));
      expect(_flat(seen.last.$2), isNot(contains(txid)));
      final count = seen.length;
      // The same send again on this install: once only.
      TrackingService.sendCompleted(
          flow: 'bitcoin_software',
          network: 'bitcoin',
          asset: 'btc',
          amountSats: 1,
          dedupeKey: txid);
      expect(seen.length, count);
      // Another install, the same txid: a different reference.
      final other = sendRefOn('d' * 64, txid);
      expect(other, isNot(first));
    });
  });
}
