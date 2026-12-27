import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/settings_model.dart' as model;
import 'package:kute/notifications/firebase.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/settings/connected_ais.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/connector_invite.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/connector/connector_updates.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/wallet_identity_service.dart';
import 'package:kute/theme/app_theme.dart';
import '../../helpers/fake_network.dart';
import '../../helpers/runtime_policy_fixture.dart';

void main() {
  final session =
      '${base64Url.encode(utf8.encode('wallet|1|2000000000'))}.fixture';
  setUp(() => WalletIdentityService.debugBind(pubkey: 'wallet'));
  tearDown(() => WalletIdentityService.debugBind(pubkey: null));
  ProviderContainer setupWallet() {
    dotenv.loadFromString(envString: 'BACKEND=https://backend.test');
    RuntimeCapabilitiesService.debugInstance = runtimePolicyFixture();
    AffiliateService.debugSessionToken = session;
    addTearDown(() {
      RuntimeCapabilitiesService.debugInstance?.dispose();
      RuntimeCapabilitiesService.debugInstance = null;
      AffiliateService.debugSessionToken = null;
      FirebaseService.reviewSignal.value = false;
    });
    final container = ProviderContainer(overrides: [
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
      oneBalanceProvider.overrideWithValue(const OneBalanceState(
          dollarsUsd: 82,
          investedUsd: 18,
          investingKnown: true,
          predictionsKnown: true))
    ]);
    addTearDown(container.dispose);
    container.read(sessionAuthProvider.notifier).state =
        SessionAuth(method: UnlockMethod.pin, unlockedAt: DateTime.now());

    return container;
  }

  test('only completed, unexpired grants count, through the last expiry', () {
    final now = DateTime.utc(2026, 12, 27);
    final expired = {'expiresAt': now.toIso8601String(), 'pending': false};
    final later = now.add(const Duration(hours: 2));
    final pending = {'expiresAt': later.toIso8601String(), 'pending': true};
    expect(
        connectedUntil([
          expired,
          pending,
          {'expiresAt': 'bad', 'pending': false}
        ], now),
        isNull);
    expect(
        connectedUntil([
          {...pending, 'pending': false},
          {
            'expiresAt': now.add(const Duration(hours: 1)).toIso8601String(),
            'pending': false
          },
        ], now),
        later);
  });

  testWidgets('search invite tracks the server, foreground, expiry and lock',
      (tester) async {
    final container = setupWallet();
    var pending = true;
    var active = true;
    var calls = 0;
    await withFakeNetwork(() async {
      await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: Consumer(builder: (_, ref, __) {
          final invite =
              ref.watch(connectorInviteProvider).asData?.value == true;
          return SizedBox(key: ValueKey(invite));
        }),
      ));
      await tester.pumpAndSettle();
      final invite = find.byKey(const ValueKey(true));
      if (!connectorEnabled) {
        expect(invite, findsNothing);
        expect(calls, 0);
        return;
      }
      expect(invite, findsOneWidget);
      expect(calls, 1);
      pending = false;
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();
      expect(invite, findsNothing);
      expect(calls, 2);
      active = false;
      await tester.pump(const Duration(seconds: 25));
      await tester.pumpAndSettle();
      expect(invite, findsOneWidget);
      container.read(appVisibleProvider.notifier).state = false;
      await tester.pumpAndSettle();
      expect(invite, findsNothing);
      active = true;
      container.read(appVisibleProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(invite, findsNothing);
      active = false;
      container.invalidate(connectorInviteProvider);
      await tester.pumpAndSettle();
      expect(invite, findsOneWidget);
      container.read(appLockedProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(invite, findsNothing);
      expect(calls, 5);
      await tester.pumpWidget(const SizedBox.shrink());
    },
        () => MockClient((request) async {
              expect(request.url.path, '/api/v1/connector/connections');
              calls++;
              return http.Response(
                  jsonEncode({
                    'connections': [
                      if (active)
                        {
                          'pending': pending,
                          'expiresAt': DateTime.now()
                              .toUtc()
                              .add(const Duration(seconds: 20))
                              .toIso8601String()
                        }
                    ]
                  }),
                  200);
            }));
  });

  testWidgets('local ChatGPT is separate from remote setup and closes on lock',
      (tester) async {
    final c = setupWallet();
    final calls = <String>[];
    await withFakeNetwork(() async {
      await tester.pumpWidget(UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
              theme: ThemeData(extensions: [AppColorsExtension.light()]),
              home: const Scaffold(body: ConnectedAIs()))));
      await tester.pumpAndSettle();
      final local = find.text('Ask ChatGPT inside Kute');
      expect(find.text('Connect with ChatGPT'), findsOneWidget);
      if (const bool.fromEnvironment('KUTE_CHATGPT_PLAN')) {
        expect(local, findsOneWidget);
        await tester.tap(local);
        await tester.pumpAndSettle();
        expect(find.text('Continue with ChatGPT'), findsOneWidget);
        expect(find.text('Send to ChatGPT'), findsNothing);
        c.read(appLockedProvider.notifier).state = true;
        await tester.pumpAndSettle();
        expect(find.text('Continue with ChatGPT'), findsNothing);
        expect(find.text('Return to your unlocked wallet.'), findsOneWidget);
      } else {
        expect(local, findsNothing);
      }
      expect(calls, ['connections']);
      await tester.pumpWidget(const SizedBox.shrink());
    },
        () => MockClient((request) async {
              calls.add(request.url.pathSegments.last);
              return http.Response('{"connections":[]}', 200);
            }));
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  for (final valid in [true, false]) {
    testWidgets('only opens the confirmed wallet page (match $valid)',
        (tester) async {
      final c = setupWallet();
      var consumed = false;
      final router = GoRouter(routes: [
        GoRoute(
            path: '/',
            builder: (ctx, _) => Scaffold(
                body: TextButton(
                    onPressed: () => ConnectedAIs.open(ctx),
                    child: const Text('Inbox')))),
        GoRoute(
            path: '/usd',
            builder: (_, state) => Scaffold(body: Text('Wallet ${state.uri}'))),
      ]);
      addTearDown(router.dispose);
      final until = DateTime.now()
          .toUtc()
          .add(const Duration(minutes: 5))
          .toIso8601String();
      final grant = {
        'client': 'Example',
        'scope': 'balances:read views:send',
        'id': 'grant',
        'pending': false,
        'expiresAt': until,
        'viewUntil': until,
        'viewId': 'one-time',
        'viewName': 'positions',
      };
      await withFakeNetwork(() async {
        await tester.pumpWidget(UncontrolledProviderScope(
            container: c,
            child: MaterialApp.router(
                routerConfig: router,
                theme: ThemeData(extensions: [AppColorsExtension.light()]))));
        await tester.tap(find.text('Inbox'));
        await tester.pumpAndSettle();
        final open = find.text('Open Positions');
        expect(open, findsOneWidget);
        expect(find.textContaining('https://other.invalid'), findsNothing);
        expect(consumed, isFalse);
        await tester.ensureVisible(open);
        await tester.tap(open);
        await tester.pumpAndSettle();
        expect(consumed, isTrue);
        expect(find.text('Wallet /usd?tab=positions'),
            valid ? findsOneWidget : findsNothing);
        if (!valid) {
          expect(
              find.text('This page is no longer available.'), findsOneWidget);
          router.pop();
          await tester.pumpAndSettle();
        }
        await tester.pumpWidget(const SizedBox.shrink());
      },
          () => MockClient((request) async {
                if (request.url.pathSegments.last == 'take-view') {
                  expect(consumed, isFalse);
                  expect(jsonDecode(request.body), {'id': 'one-time'});
                  consumed = true;
                  return http.Response(
                      jsonEncode({'view': valid ? 'positions' : 'investing'}),
                      200);
                }
                expect(request.url.pathSegments.last, 'connections');
                return http.Response(
                    jsonEncode({
                      'connections': [
                        if (!consumed) grant,
                        {
                          ...grant,
                          'id': 'other',
                          'viewName': 'https://other.invalid'
                        },
                      ]
                    }),
                    200);
              }));
    });
  }

  testWidgets('setup copies only the public URL and never starts pairing',
      (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = setupWallet();
    final calls = <String>[];
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add((call.arguments as Map)['text'] as String);
      }
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    await withFakeNetwork(() async {
      await tester.pumpWidget(UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
              theme: ThemeData(extensions: [AppColorsExtension.light()]),
              home: const Scaffold(body: ConnectedAIs()))));
      await tester.pumpAndSettle();
      expect(find.textContaining('Open Kute on the web'), findsOneWidget);
      expect(find.textContaining('Connect with '), findsNothing);
      expect(find.byTooltip('Copy connector URL'), findsNothing);
      await tester.enterText(find.byType(TextField), 'ABCD EFGH JKLM');
      await tester.tap(find.text('Connect by URL'));
      await tester.pumpAndSettle();
      expect(find.textContaining('choose OAuth'), findsOneWidget);
      expect(find.textContaining('within 5 minutes'), findsOneWidget);
      expect(find.textContaining('15 minutes'), findsOneWidget);
      expect(find.textContaining('Disconnect'), findsOneWidget);
      await tester.tap(find.byTooltip('Copy connector URL'));
      await tester.pumpAndSettle();
      expect(copied, ['https://backend.test/mcp']);
      expect(find.text('URL copied'), findsOneWidget);
      expect(calls, ['connections']);
      container.read(appLockedProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(find.text('Connect by URL'), findsNothing);
      expect(find.byTooltip('Copy connector URL'), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
        () => MockClient((request) async {
              calls.add(request.url.pathSegments.last);
              return http.Response('{"connections":[]}', 200);
            }));
  });

  testWidgets(
      'pair, review a Dollars snapshot, unlock a demo, dismiss and disconnect',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = setupWallet();
    bool connected = false, demo = false;
    final calls = <String>[];
    final until = DateTime.now()
        .toUtc()
        .add(const Duration(minutes: 5))
        .toIso8601String();
    const grant = {
      'client': 'Example',
      'scope': 'balances:read drafts:create',
      'id': 'grant'
    };
    await withFakeNetwork(() async {
      await tester.pumpWidget(UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
              theme: ThemeData(extensions: [AppColorsExtension.light()]),
              home: const Scaffold(body: ConnectedAIs()))));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'ABCD EFGH JKLM');
      await tester.tap(find.text('Review access'));
      await tester.pumpAndSettle();
      expect(calls, ['connections', 'inspect']);
      expect(find.text('Connect by URL'), findsNothing);
      expect(find.text('Connect Example?'), findsOneWidget);
      expect(find.text(r'$82.00'), findsOneWidget);
      expect(find.text(r'$18.00'), findsOneWidget);
      expect(find.text('Share Dollars'), findsOneWidget);
      await tester.tap(find.text('One simulated order'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Share and allow demo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Share and allow demo'));
      await tester.pumpAndSettle();
      expect(connected, isTrue);
      expect(find.text('Connect by URL'), findsNothing);
      expect(find.text('Connect another assistant'), findsOneWidget);
      expect(find.text('Review access'), findsNothing);
      expect(find.byType(TextField), findsNothing);
      await tester.tap(find.text('Connect another assistant'));
      await tester.pumpAndSettle();
      expect(find.text('Review access'), findsOneWidget);
      await tester.tap(find.text('Connect another assistant'));
      await tester.pumpAndSettle();
      expect(find.text('Disconnect'), findsOneWidget);
      expect(find.textContaining('Last shared'), findsNothing);
      demo = true;
      FirebaseService.reviewSignal.value = true;
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsOneWidget);
      expect(find.textContaining('Last shared'), findsOneWidget);
      expect(find.textContaining('Last read'), findsOneWidget);
      container.read(appLockedProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsNothing);
      expect(find.textContaining('Last shared'), findsNothing);
      container.read(appLockedProvider.notifier).state = false;
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dismiss demo'));
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsNothing);
      await tester.tap(find.text('Disconnect'));
      await tester.pumpAndSettle();
      expect(connected, isFalse);
      expect(find.text('Connect by URL'), findsOneWidget);
      expect(calls, [
        'connections',
        'inspect',
        'approve',
        'connections',
        'connections',
        'dismiss',
        'connections',
        'disconnect',
        'connections'
      ]);
      await tester.pumpWidget(const SizedBox.shrink());
    },
        () => MockClient((request) async {
              final endpoint = request.url.pathSegments.last;
              calls.add(endpoint);
              if (endpoint == 'inspect') {
                return http.Response(jsonEncode(grant), 200);
              }
              if (endpoint == 'approve') {
                final body = jsonDecode(request.body) as Map;
                expect(body['snapshot']['dollars']['totalCents'], 10000);
                expect(
                    body.keys,
                    unorderedEquals([
                      'id',
                      'pair',
                      'scope',
                      'durationSeconds',
                      'snapshot'
                    ]));
                expect(body['durationSeconds'], 900);
                expect(body['scope'], 'balances:read drafts:create');
                connected = true;
              }
              if (endpoint == 'connections') {
                return http.Response(
                    jsonEncode({
                      'connections': [
                        if (connected)
                          {
                            ...grant,
                            'pending': false,
                            'expiresAt': until,
                            if (demo) ...{
                              'capturedAt': '2026-12-24T15:00:00Z',
                              'lastRead': '2026-12-24T15:05:00Z',
                              'review': 'review',
                              'reviewUntil': until
                            }
                          }
                      ],
                      if (demo)
                        'demo': {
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
                        }
                    }),
                    200);
              }
              if (endpoint == 'dismiss') demo = false;
              if (endpoint == 'disconnect') connected = false;
              return http.Response('', 204);
            }));
  });

  testWidgets(
      'a link only inspects; live sharing is narrowed, paused in background and stopped by lock',
      (tester) async {
    final c = setupWallet();
    const pair = 'ABCDEFGHJKLM';
    const approved = 'balances:read activity:read';
    final until = DateTime.now()
        .toUtc()
        .add(const Duration(minutes: 15))
        .toIso8601String();
    final calls = <String>[];
    final shared = <Map>[];
    var pending = true;
    await withFakeNetwork(() async {
      await tester.pumpWidget(UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
              theme: ThemeData(extensions: [AppColorsExtension.light()]),
              home: const Scaffold(body: ConnectedAIs(pair: pair)))));
      await tester.pumpAndSettle();
      expect(calls, ['inspect']);
      expect(find.text('Private'), findsOneWidget);
      expect(find.text('Share Dollars'), findsOneWidget);
      Future<void> tap(String label) async {
        await tester.ensureVisible(find.text(label));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await tap('Recent activity');
      await tap('Live updates');
      await tap('Share selected data');
      expect(calls, ['inspect', 'approve', 'connections']);
      expect(shared.single['scope'], approved);
      expect((shared.single['snapshot'] as Map).keys,
          unorderedEquals(['version', 'capturedAt', 'dollars', 'activity']));
      expect(c.read(connectorUpdatesProvider), {'g'});
      await tester.pump(const Duration(seconds: 31));
      await tester.pumpAndSettle();
      expect(calls.last, 'connections');
      expect(shared, hasLength(1));
      pending = false;
      final foregroundCalls = calls.length;
      c.read(appVisibleProvider.notifier).state = false;
      await tester.pump(const Duration(seconds: 61));
      expect(calls, hasLength(foregroundCalls));
      c.read(appVisibleProvider.notifier).state = true;
      await tester.pump(const Duration(seconds: 31));
      await tester.pumpAndSettle();
      expect(calls, contains('refresh'));
      expect(shared, hasLength(2));
      expect((shared.last['snapshot'] as Map).keys,
          unorderedEquals(['version', 'capturedAt', 'dollars', 'activity']));
      expect(shared.last.keys, unorderedEquals(['id', 'snapshot']));
      c.read(appLockedProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(c.read(connectorUpdatesProvider), isEmpty);
      c.read(appLockedProvider.notifier).state = false;
      await tester.pump(const Duration(seconds: 61));
      await tester.pumpAndSettle();
      expect(shared, hasLength(2));
      await tester.pumpWidget(const SizedBox.shrink());
    },
        () => MockClient((request) async {
              final endpoint = request.url.pathSegments.last;
              calls.add(endpoint);
              const base = {'id': 'g', 'client': 'Example'};
              if (endpoint == 'inspect') {
                return http.Response(
                    jsonEncode({
                      ...base,
                      'durationOptions': [900, 86400],
                      'scope':
                          'balances:read positions:read history:read markets:read bitcoin:read activity:read drafts:create'
                    }),
                    200);
              }
              if (endpoint == 'connections') {
                return http.Response(
                    jsonEncode({
                      'connections': [
                        {
                          ...base,
                          'expiresAt': until,
                          'pending': pending,
                          'scope': approved
                        }
                      ]
                    }),
                    200);
              }
              shared.add(jsonDecode(request.body) as Map);
              return http.Response('', 204);
            }));
  });
}
