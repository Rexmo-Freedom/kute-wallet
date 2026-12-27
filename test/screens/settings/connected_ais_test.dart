import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/models/settings_model.dart' as model;
import 'package:kute/notifications/firebase.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/settings/connected_ais.dart';
import 'package:kute/services/one_balance/one_balance_state.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/theme/app_theme.dart';
import '../../helpers/fake_network.dart';
import '../../helpers/runtime_policy_fixture.dart';

void main() {
  testWidgets(
      'pair, review a Dollars snapshot, unlock a demo, dismiss and disconnect',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    dotenv.loadFromString(envString: 'BACKEND=https://backend.test');
    RuntimeCapabilitiesService.debugInstance = runtimePolicyFixture();
    AffiliateService.debugSessionToken = 'test-session';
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
      expect(find.text('Connect Example?'), findsOneWidget);
      expect(find.text(r'$82.00'), findsOneWidget);
      expect(find.text(r'$18.00'), findsOneWidget);
      await tester.tap(find.text('Share and allow demo'));
      await tester.pumpAndSettle();
      expect(connected, isTrue);
      expect(find.text('Disconnect'), findsOneWidget);
      demo = true;
      FirebaseService.reviewSignal.value = true;
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsOneWidget);
      container.read(appLockedProvider.notifier).state = true;
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsNothing);
      container.read(appLockedProvider.notifier).state = false;
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dismiss demo'));
      await tester.pumpAndSettle();
      expect(find.text('0.5 DEMO_MARKET'), findsNothing);
      await tester.tap(find.text('Disconnect'));
      await tester.pumpAndSettle();
      expect(connected, isFalse);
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
                expect(body.keys, unorderedEquals(['id', 'pair', 'snapshot']));
                connected = true;
              }
              if (endpoint == 'connections') {
                return http.Response(
                    jsonEncode({
                      'connections': [
                        if (connected)
                          {
                            ...grant,
                            'expiresAt': until,
                            if (demo) ...{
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
}
