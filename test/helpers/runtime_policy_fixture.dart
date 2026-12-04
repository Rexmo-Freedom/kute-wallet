import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/services/runtime_capabilities_service.dart';

/// [also] names capabilities the answer carries beyond the default set
/// (e.g. the venues' `….browse`), each allowed unless [blocked] names it.
/// [revisionOf], when given, answers the revision on every fetch (a
/// backend that publishes a new one meanwhile). [reasons] names a blocked
/// capability's reason (`country_blocked` for a region refusal); the
/// default is `disabled`. [blocked] is read on every fetch, so a test may
/// change it between fetches. [decorations] adds fields to a blocked
/// capability's decision (`blockedBy`, `regions`), as a backend with the
/// region cascade sends them. [comingSoon] names capabilities answered
/// allowed but "coming soon" (withheld from the person all the same).
RuntimeCapabilitiesService runtimePolicyFixture(
        {Set<String> blocked = const {},
        Map<String, String> reasons = const {},
        Map<String, Map<String, Object?>> decorations = const {},
        Set<String> also = const {},
        Set<String> comingSoon = const {},
        int revision = 1,
        int Function()? revisionOf,
        int? maxLeverage,
        // The reason an allowed decision carries; the backend's own word is
        // 'allowed' (the only allow leverage trusts).
        String allowReason = ''}) =>
    RuntimeCapabilitiesService.forTesting(
      client: MockClient((request) async {
        final now = DateTime.now().toUtc();
        return http.Response(
            jsonEncode({
              'schemaVersion': 1,
              'revision': revisionOf?.call() ?? revision,
              'evaluatedAt': now.toIso8601String(),
              'expiresAt':
                  now.add(const Duration(minutes: 2)).toIso8601String(),
              'capabilities': {
                for (final id in [
                  'orchestra.swap',
                  'orchestra.swap.stablecoins',
                  'orchestra.swap.altcoins',
                  'crypto.deposit',
                  'orchestra.onetime_addresses',
                  'onramp.cashapp',
                  'hyperliquid.trade',
                  'hyperliquid.stocks',
                  'hyperliquid.referrer',
                  'hyperliquid.deposit',
                  'hyperliquid.withdraw',
                  'hyperliquid.close',
                  'polymarket.deposit',
                  'polymarket.close',
                  'polymarket.trade',
                  'polymarket.sports',
                  'polymarket.politics',
                  'polymarket.withdraw',
                  'trading.advanced',
                  ...also,
                ])
                  id: {
                    'allowed': !blocked.contains(id),
                    'reason': blocked.contains(id)
                        ? (reasons[id] ?? 'disabled')
                        : allowReason,
                    'comingSoon': comingSoon.contains(id),
                    if (blocked.contains(id)) ...?decorations[id],
                  },
              },
              'fees': {
                'fiat_deposit': {'mode': 'fixed', 'bps': 100},
                'cross_chain_send': {'mode': 'fixed', 'bps': 50},
                'venue_withdrawal': {'mode': 'fixed', 'bps': 0}
              },
              'ai': {'dailyLimit': 5},
              'investing': {'maxLeverage': maxLeverage},
            }),
            200);
      }),
      baseUrl: () => 'https://policy.test',
      sessionToken: () => AffiliateService.sessionToken,
      appVersion: () async => '2.0.4',
    );
