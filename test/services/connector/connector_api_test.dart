import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/wallet_identity_service.dart';

import '../../helpers/fake_network.dart';
import '../../helpers/runtime_policy_fixture.dart';

void main() {
  final session =
      '${base64Url.encode(utf8.encode('wallet|1|2000000000'))}.fixture';
  setUp(() => WalletIdentityService.debugBind(pubkey: 'wallet'));
  tearDown(() => WalletIdentityService.debugBind(pubkey: null));
  TestWidgetsFlutterBinding.ensureInitialized();
  const demo = {
    'version': 1,
    'kind': 'limit_order',
    'venue': 'hyperliquid',
    'marketType': 'spot',
    'marketId': 'DEMO_MARKET',
    'side': 'buy',
    'quantity': '0.5',
    'quantityUnit': 'base',
    'limitPrice': '20.00',
    'quoteCurrency': 'USDC',
    'timeInForce': 'GTC'
  };
  test('only the exact simulated order is accepted', () {
    expect(isDemoOrder(demo), isTrue);
    for (final key in demo.keys) {
      expect(isDemoOrder({...demo}..remove(key)), isFalse, reason: key);
      expect(isDemoOrder({...demo, key: 'other'}), isFalse, reason: key);
    }
    expect(isDemoOrder({...demo, 'execute': true}), isFalse);
    expect(isDemoOrder({...demo, 'quantity': 0.5}), isFalse);
    expect(isDemoOrder(null), isFalse);
    expect(isDemoOrder(jsonEncode(demo)), isFalse);
  });

  group('wallet connector requests', () {
    final snapshot = DollarsSnapshot.from(
      const OneBalanceState(
          dollarsUsd: 10, predictionsKnown: true, investingKnown: true),
      DateTime.utc(2026, 12, 20),
    )!;
    final calls = <http.Request>[];
    var unlocked = true;
    late ConnectorApi api;

    setUp(() {
      dotenv.loadFromString(envString: 'BACKEND=https://backend.test');
      RuntimeCapabilitiesService.debugInstance = runtimePolicyFixture();
      AffiliateService.debugSessionToken = session;
      calls.clear();
      unlocked = true;
      api = ConnectorApi(() => unlocked);
    });

    tearDown(() {
      RuntimeCapabilitiesService.debugInstance?.dispose();
      RuntimeCapabilitiesService.debugInstance = null;
      AffiliateService.debugSessionToken = null;
    });

    Future<void> run(Future<void> Function() body,
            {bool lockDuringRequest = false, int status = 204}) =>
        withFakeNetwork(
            body,
            () => MockClient((r) async {
                  calls.add(r);
                  if (lockDuringRequest) unlocked = false;
                  return http.Response(
                      status == 204 ? '' : '{"review":"private"}', status);
                }));

    test('approval and refresh send only scoped fields over the wallet session',
        () async {
      await run(() async {
        await api.approve('id', 'pair', snapshot, null);
        await api.refresh('id', snapshot);
      });
      expect(calls.map((r) => r.url.path),
          ['/api/v1/connector/approve', '/api/v1/connector/refresh']);
      for (final r in calls) {
        expect(r.method, 'POST');
        expect(r.url.host, 'backend.test');
        expect(r.url.query, isEmpty);
        expect(r.headers['authorization'], 'Bearer $session');
      }
      expect(jsonDecode(calls.first.body), {
        'id': 'id',
        'pair': 'pair',
        'scope': 'balances:read',
        'durationSeconds': 900,
        'snapshot': snapshot.toJson()
      });
      expect(jsonDecode(calls.last.body),
          {'id': 'id', 'snapshot': snapshot.toJson()});
    });

    test('review link requires the same unlocked session on return', () async {
      const ref = '01020304-1234-4567-89ab-0123456789ab';
      await run(() async {
        expect(await api.openReview(ref), {'review': 'private'});
      }, status: 200);
      expect(calls.single.url.path, '/api/v1/connector/review');
      expect(calls.single.url.query, isEmpty);
      expect(jsonDecode(calls.single.body), {'reference': ref});
      await run(() async {
        await expectLater(api.openReview(ref), throwsStateError);
      }, status: 200, lockDuringRequest: true);
    });

    test('review, push and disconnect omit the snapshot and pairing code',
        () async {
      await run(() async {
        await api.device('id', 'test-device');
        await api.dismiss('review-id');
        await api.disconnect('id');
      });
      expect(calls.map((r) => jsonDecode(r.body)), [
        {'id': 'id', 'device': 'test-device'},
        {'id': 'review-id'},
        {'id': 'id'},
      ]);
    });

    test('connector setup uses the configured HTTPS origin and public path',
        () {
      expect(
          ConnectorApi.publicEndpoint.toString(), 'https://backend.test/mcp');
      dotenv.loadFromString(
          envString: 'BACKEND=https://staging.test:8443/api/v1/');
      expect(ConnectorApi.publicEndpoint.toString(),
          'https://staging.test:8443/mcp');
    });

    test('blocks locked sessions and unsafe destinations before transport',
        () async {
      await run(() async {
        unlocked = false;
        await expectLater(api.connections(), throwsStateError);
        unlocked = true;
        for (final base in [
          'http://backend.test',
          'https://user@backend.test',
          'https://backend.test/?secret=private',
          'https://backend.test/#/connect-ai?pair=SECRET',
          'https://[invalid',
          '/relative'
        ]) {
          dotenv.loadFromString(envString: 'BACKEND="$base"');
          expect(ConnectorApi.publicEndpoint, isNull, reason: base);
          await expectLater(
              api.approve('id', 'pair', snapshot, null), throwsStateError);
        }
      });
      expect(calls, isEmpty);
    });

    test(
        'missing SDK config and no identity fail locally before a server request',
        () async {
      WalletIdentityService.debugBind(pubkey: null);
      await run(() async {
        await expectLater(
            api.connections(),
            throwsA(isA<ConnectorFailure>().having(
                (e) => e.message, 'reason', contains('Breez SDK key'))));
      });
      expect(calls, isEmpty);
    });

    test('only inspect treats a 404 as an invalid code', () async {
      await run(() async {
        await expectLater(
            api.connections(),
            throwsA(isA<ConnectorFailure>().having(
                (e) => e.message, 'reason', contains('aren’t enabled'))));
        await expectLater(
            api.inspect('ABCDEFGHIJKL'),
            throwsA(isA<ConnectorFailure>()
                .having((e) => e.message, 'reason', contains('Code invalid'))));
      }, status: 404);
      expect(calls, hasLength(2));
    });

    test('blocks stale wallet identity before sending any data', () async {
      await run(() async {
        WalletIdentityService.debugBind(pubkey: 'different');
        await expectLater(
            api.approve('id', 'pair', snapshot, null), throwsStateError);
      });
      expect(calls, isEmpty);
    });

    test('drops a response if the wallet locks during the request', () async {
      await run(() async {
        await expectLater(api.connections(), throwsStateError);
      }, lockDuringRequest: true, status: 200);
      expect(calls, hasLength(1));
    });

    test('does not expose a failure response payload', () async {
      await run(() async {
        await expectLater(
            api.connections(),
            throwsA(isA<StateError>().having((error) => error.message,
                'message', isNot(contains('private')))));
      }, status: 403);
    });
  });
}
