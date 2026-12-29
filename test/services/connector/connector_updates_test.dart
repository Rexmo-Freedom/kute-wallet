import 'dart:async';
import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/settings_model.dart' as model;
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/connector/connector_updates.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/secure_storage.dart';
import 'package:kute/services/wallet_identity_service.dart';
import '../../helpers/fake_network.dart';
import '../../helpers/runtime_policy_fixture.dart';

void main() {
  const grant = 'test-grant';
  const client = 'ChatGPT';
  const read = 'balances:read';
  const month = Duration(days: 30);
  const first = '00000000-0000-4000-8000-000000000001';
  const second = '00000000-0000-4000-8000-000000000002';
  const unknown = '00000000-0000-4000-8000-000000000003';
  final waits = <http.Request>[];
  Future<http.Response> Function()? wake;
  late List<Map> sent;
  late List<Map> eligible;
  late DateTime until;
  late int checks;
  Completer<void>? hold;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    dotenv.loadFromString(envString: 'BACKEND=https://backend.test');
    WalletIdentityService.debugBind(pubkey: 'test-identity');
    AffiliateService.debugSessionToken =
        '${base64Url.encode(utf8.encode('test-identity|1|2000000000'))}.fixture';
    RuntimeCapabilitiesService.debugInstance = runtimePolicyFixture();
    until = DateTime.now().toUtc().add(month);
    checks = 0;
    waits.clear();
    wake = null;
    sent = [];
    eligible = [
      {
        'id': grant,
        'client': client,
        'scope': read,
        'expiresAt': until.toIso8601String(),
        'pending': false
      }
    ];
    hold = null;
  });
  tearDown(() {
    WalletIdentityService.debugBind(pubkey: null);
    AffiliateService.debugSessionToken = null;
    RuntimeCapabilitiesService.debugInstance?.dispose();
    RuntimeCapabilitiesService.debugInstance = null;
  });

  final dollars = StateProvider<double>((_) => 82);
  ProviderContainer wallet({bool locked = false}) {
    final c = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => model.SettingsModel(model.Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: true,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          balancePrivacy: 0,
          activeWalletId: 'w',
          wallets: [model.WalletConfig(id: 'w', name: 'Private')]))),
      oneBalanceProvider.overrideWith((ref) => OneBalanceState(
          dollarsUsd: ref.watch(dollars),
          investedUsd: 18,
          investingKnown: true,
          predictionsKnown: true)),
    ]);
    c.read(appLockedProvider.notifier).state = locked;
    c.read(sessionAuthProvider.notifier).state =
        SessionAuth(method: UnlockMethod.pin, unlockedAt: DateTime.now());
    c.read(connectorUpdatesProvider.notifier);
    return c;
  }

  Future<void> start(ProviderContainer c,
          {bool remember = true, String scope = read, String id = grant}) =>
      c
          .read(connectorUpdatesProvider.notifier)
          .start(c, 'w', id, client, scope, until, remember: remember);

  http.Response signal(List<String> ids) =>
      http.Response(jsonEncode({'ids': ids}), 200);

  MockClient mock() => MockClient((req) async {
        if (req.url.path == '/api/v1/connector/wait-refresh') {
          waits.add(req);
          return wake == null ? signal([]) : await wake!();
        }
        if (req.url.path.endsWith('/connections')) {
          checks++;
          if (hold != null) await hold!.future;
          return http.Response(jsonEncode({'connections': eligible}), 200);
        }
        if (req.url.path.endsWith('/refresh')) {
          sent.add(jsonDecode(req.body) as Map);
        }
        return http.Response('', 204);
      });

  group('on-demand reads', () {
    testWidgets('a completed pairing starts listening without the sheet',
        (tester) async {
      await withFakeNetwork(() async {
        final c = wallet();
        eligible.single
          ..['id'] = first
          ..['pending'] = true;
        await start(c, id: first);
        await tester.pump(const Duration(seconds: 4));
        expect(waits, isEmpty);
        expect(sent, isEmpty);
        eligible.single['pending'] = false;
        await tester.pump(const Duration(seconds: 7));
        expect(sent.single['id'], first);
        final req = waits.single;
        expect(req.method, 'POST');
        expect(req.url.host, 'backend.test');
        expect(req.url.query, isEmpty);
        expect(req.headers['authorization'],
            'Bearer ${AffiliateService.sessionToken}');
        expect(jsonDecode(req.body), {
          'ids': [first]
        });
        c.dispose();
      }, mock);
    });

    testWidgets('only requested live grants publish, even if unchanged',
        (tester) async {
      await withFakeNetwork(() async {
        final c = wallet();
        eligible.single['id'] = first;
        eligible.addAll([
          {...eligible.first, 'id': second},
          {...eligible.first, 'id': unknown}
        ]);
        await start(c, id: first);
        await start(c, id: second);
        final controller = c.read(connectorUpdatesProvider.notifier);
        controller.observeConnections(eligible);
        wake = () async => signal([unknown, second, second]);
        await tester.pump(const Duration(milliseconds: 10));
        expect(jsonDecode(waits.single.body), {
          'ids': [first, second]
        });
        expect(checks, 1);
        expect(sent.single['id'], second);
        expect(sent.single['snapshot']['dollars']['totalCents'], 10000);
        await tester.pump(const Duration(milliseconds: 100));
        expect(waits, hasLength(1));
        await tester.pump(const Duration(seconds: 1));
        expect(sent.map((s) => s['id']), [second, second]);
        expect(checks, 2);
        await controller.stop(second);
        await tester.pump(const Duration(seconds: 2));
        expect(jsonDecode(waits.last.body), {
          'ids': [first]
        });
        expect(sent, hasLength(2));
        c.dispose();
      }, mock);
    });

    testWidgets('early empty, unrelated and failed replies back off',
        (tester) async {
      await withFakeNetwork(() async {
        final c = wallet();
        eligible.single['id'] = first;
        await start(c, id: first);
        c.read(connectorUpdatesProvider.notifier).observeConnections(eligible);
        wake = () async => switch (waits.length) {
              1 => signal([]),
              2 => signal([unknown]),
              _ => http.Response('', 403),
            };
        for (var i = 1; i <= 4; i++) {
          await tester.pump(const Duration(seconds: 6));
          expect(waits, hasLength(i));
          await tester.pump(const Duration(seconds: 1));
        }
        expect(waits, hasLength(4));
        expect(checks, 0);
        expect(sent, isEmpty);
        await tester.pump(const Duration(seconds: 3));
        expect(sent.single['id'], first);
        c.dispose();
      }, mock);
    });

    testWidgets('a wake checks current scopes before sharing', (tester) async {
      await withFakeNetwork(() async {
        final c = wallet();
        eligible.single['id'] = first;
        await start(c, id: first);
        c.read(connectorUpdatesProvider.notifier).observeConnections(eligible);
        wake = () async {
          eligible.single['scope'] = 'balances:read activity:read';
          return signal([first]);
        };
        await tester.pump(const Duration(seconds: 10));
        expect(waits, hasLength(1));
        expect(checks, 1);
        expect(sent, isEmpty);
        expect(c.read(connectorUpdatesProvider), isEmpty);
        c.dispose();
      }, mock);
    });

    testWidgets('a wake during a heartbeat waits for its own grant check',
        (tester) async {
      await withFakeNetwork(() async {
        final c = wallet();
        eligible.single['id'] = first;
        await start(c, id: first);
        c.read(connectorUpdatesProvider.notifier).observeConnections(eligible);
        final outcome = Completer<http.Response>();
        wake = () async => waits.length < 5 ? signal([]) : await outcome.future;
        hold = Completer<void>();
        await tester.pump(const Duration(seconds: 31));
        expect(waits, hasLength(5));
        expect(checks, 1);
        outcome.complete(signal([first]));
        await tester.pump(const Duration(milliseconds: 50));
        expect(checks, 1);
        expect(sent, isEmpty);
        c.read(dollars.notifier).state = 94;
        hold!.complete();
        await tester.pump(const Duration(milliseconds: 10));
        expect(checks, 2);
        expect(sent.last['snapshot']['dollars']['totalCents'], 11200);
        c.dispose();
      }, mock);
    });

    for (final pause in ['lock', 'hide', 'stop', 'switch']) {
      testWidgets('a pending wake cannot publish after $pause', (tester) async {
        await withFakeNetwork(() async {
          final c = wallet();
          eligible.single['id'] = first;
          await start(c, id: first);
          final controller = c.read(connectorUpdatesProvider.notifier);
          controller.observeConnections(eligible);
          final outcome = Completer<http.Response>();
          wake = () => outcome.future;
          await tester.pump(const Duration(seconds: 2));
          expect(waits, hasLength(1));
          switch (pause) {
            case 'lock':
              c.read(appLockedProvider.notifier).state = true;
            case 'hide':
              c.read(appVisibleProvider.notifier).state = false;
            case 'stop':
              await controller.stop(first);
            case 'switch':
              c.read(viewedWalletIdProvider.notifier).state = 'other';
          }
          outcome.complete(signal([first]));
          await tester.pump(const Duration(minutes: 1));
          expect(waits, hasLength(1));
          expect(checks, 0);
          expect(sent, isEmpty);
          c.dispose();
        }, mock);
      });
    }
  }, skip: !const bool.fromEnvironment('KUTE_MCP'));

  testWidgets(
      'monthly live updates restore immediately after unlock and pause on blur, lock or wallet switch',
      (tester) async {
    await withFakeNetwork(() async {
      final original = wallet();
      await start(original);
      final saved = jsonEncode(await secureStorage.readAll());
      expect(saved, isNot('{}'));
      for (final name in [
        'test-identity',
        'test-grant',
        'balances:read',
        'dollars',
        'totalCents',
        'token',
        'ChatGPT'
      ]) {
        expect(saved, isNot(contains(name)));
      }
      original.dispose();
      final c = wallet(locked: true);
      await tester.pump(const Duration(seconds: 60));
      expect(checks, 0);
      c.read(appLockedProvider.notifier).state = false;
      await tester.pump(const Duration(milliseconds: 10));
      expect(c.read(connectorUpdatesProvider), {grant});
      expect(sent, hasLength(1));
      expect(sent.first['id'], grant);
      expect((sent.first['snapshot'] as Map).keys,
          unorderedEquals(['version', 'capturedAt', 'dollars']));
      c.read(appVisibleProvider.notifier).state = false;
      await tester.pump(const Duration(minutes: 1));
      expect(sent, hasLength(1));
      c.read(appVisibleProvider.notifier).state = true;
      await tester.pump(const Duration(milliseconds: 10));
      expect(sent, hasLength(2));
      c.read(viewedWalletIdProvider.notifier).state = 'other';
      await tester.pump(const Duration(minutes: 1));
      expect(sent, hasLength(2));
      c.read(viewedWalletIdProvider.notifier).state = 'w';
      await tester.pump(const Duration(milliseconds: 10));
      expect(sent, hasLength(3));
      await c.read(connectorUpdatesProvider.notifier).stop(grant);
      c.dispose();
      final reopened = wallet();
      await tester.pump(const Duration(minutes: 1));
      expect(sent, hasLength(3));
      expect(reopened.read(connectorUpdatesProvider), isEmpty);
      reopened.dispose();
    }, mock);
  }, skip: !const bool.fromEnvironment('KUTE_MCP'));

  testWidgets(
      'pending pairing, changed scopes and revoked grants never publish',
      (tester) async {
    await withFakeNetwork(() async {
      final c = wallet();
      await start(c);
      eligible.single['pending'] = true;
      await tester.pump(const Duration(seconds: 31));
      expect(checks, 1);
      expect(sent, isEmpty);
      eligible.single['pending'] = false;
      eligible.single['scope'] = 'balances:read activity:read';
      await tester.pump(const Duration(seconds: 31));
      expect(sent, isEmpty);
      expect(c.read(connectorUpdatesProvider), isEmpty);
      eligible.single['scope'] = read;
      await start(c);
      eligible.clear();
      await tester.pump(const Duration(seconds: 31));
      expect(sent, isEmpty);
      expect(c.read(connectorUpdatesProvider), isEmpty);
      c.dispose();
    }, mock);
  });

  testWidgets('a lock invalidates outstanding grants, expired grants stop',
      (tester) async {
    await withFakeNetwork(() async {
      final c = wallet();
      await start(c);
      hold = Completer<void>();
      await tester.pump(const Duration(seconds: 31));
      expect(checks, 1);
      c.read(appLockedProvider.notifier).state = true;
      hold!.complete();
      await tester.pump(const Duration(milliseconds: 10));
      expect(sent, isEmpty);
      eligible.single['expiresAt'] =
          DateTime.now().subtract(const Duration(minutes: 1)).toIso8601String();
      c.read(appLockedProvider.notifier).state = false;
      await tester.pump(const Duration(seconds: 31));
      expect(sent, isEmpty);
      expect(c.read(connectorUpdatesProvider), isEmpty);
      c.dispose();
    }, mock);
  });

  testWidgets('short and write-capable grants never persist', (tester) async {
    final c = wallet();
    await start(c, scope: 'balances:read drafts:create');
    await start(c, scope: 'balances:read views:send');
    await start(c, remember: false);
    until = DateTime.now().add(const Duration(days: 1));
    await start(c);
    expect(await secureStorage.readAll(), isEmpty);
    c.dispose();
  });

  testWidgets(
      'a burst shares only the latest figures after 5s and keeps the 30s heartbeat',
      (tester) async {
    await withFakeNetwork(() async {
      final c = wallet();
      c.read(oneBalanceProvider);
      await start(c);
      c.read(dollars.notifier).state = 90;
      await tester.pump(const Duration(seconds: 3));
      c.read(dollars.notifier).state = 92;
      await tester.pump(const Duration(seconds: 1));
      expect(sent, isEmpty);
      await tester.pump(const Duration(seconds: 2));
      expect(sent, hasLength(1));
      expect(sent.single['snapshot']['dollars']['totalCents'], 11000);
      c.read(dollars.notifier).state = 93;
      await tester.pump(const Duration(milliseconds: 10));
      c.read(dollars.notifier).state = 92;
      await tester.pump(const Duration(seconds: 6));
      expect(sent, hasLength(1));
      await tester.pump(const Duration(seconds: 19));
      expect(sent, hasLength(2));
      c.read(dollars.notifier).state = 100;
      await tester.pump(const Duration(milliseconds: 10));
      c.read(appLockedProvider.notifier).state = true;
      await tester.pump(const Duration(seconds: 10));
      expect(sent, hasLength(2));
      c.dispose();
    }, mock);
  });
}
