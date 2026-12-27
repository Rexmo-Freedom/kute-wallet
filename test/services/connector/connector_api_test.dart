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

import '../../helpers/fake_network.dart';
import '../../helpers/runtime_policy_fixture.dart';

void main() {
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
      AffiliateService.debugSessionToken = 'test-wallet-session';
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
        expect(r.headers['authorization'], 'Bearer test-wallet-session');
      }
      expect(jsonDecode(calls.first.body),
          {'id': 'id', 'pair': 'pair', 'snapshot': snapshot.toJson()});
      expect(jsonDecode(calls.last.body),
          {'id': 'id', 'snapshot': snapshot.toJson()});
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

    test('blocks locked sessions and unsafe destinations before transport',
        () async {
      await run(() async {
        unlocked = false;
        await expectLater(api.connections(), throwsStateError);
        unlocked = true;
        for (final base in [
          'http://backend.test',
          'https://user@backend.test',
          '/relative'
        ]) {
          dotenv.loadFromString(envString: 'BACKEND=$base');
          await expectLater(
              api.approve('id', 'pair', snapshot, null), throwsStateError);
        }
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
