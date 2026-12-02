// The web vault's key audit (vault_keys.dart) must stay complete: every
// key the app writes through secure storage matches an EXPLICIT rule, and
// every literal under a broad ordinary prefix (`passkey_*`,
// `kute_affiliate_*`, ...) has been reviewed here. That is how the Kute
// home's passkey seed cache (`passkey_kute1_seed_v1__`) once fell through
// `passkey_*` into the plain store unnoticed. A new key fails this test
// until it is classified (and, under a broad prefix, listed below).

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/secure/web_vault/vault_keys.dart';

/// Concrete keys (one sample per runtime pattern) the writers build: grep
/// `SecretStores.`, `secureStorage`, the passkey services, Polymarket,
/// standing orders, affiliate and tracking. Value: secret on the web.
const Map<String, bool> _written = {
  'v2:wallet:w1.mnemonic': true,
  'v2:wallet:w1.mnemonic.next': true,
  'mnemonic_w1': true,
  'mnemonic': true,
  'pin': true,
  'pin_hash': true,
  'biometric_pin': true,
  'prf_seed_v1__ab': true,
  'passkey017_seed_v1__ab': true,
  'passkey_kute1_seed_v1__ab': true,
  'passkey_kute2_seed_v1__ab': true,
  'pm_api_credentials_w1': true,
  'kute_affiliate_session': true,
  'failed_pin_attempts': false,
  'lockout_until': false,
  'xpub_w1': false,
  'external_address_w1': false,
  'pm_proxy_wallet_w1': false,
  'pm_setup_verified_w1': false,
  'prf_credential_id_v1__ab': false,
  'passkey017_credential_id': false,
  'passkey_kute1_credential_id': false,
  'passkey_kute2_credential_id': false,
  'passkey_registered_v1': false,
  'passkey017_recovery_manifest_v1': false,
  'standing_order:o1': false,
  'kute.binding.v1': false,
  'bio_domain_state_v1': false,
  'kute_affiliate_code': false,
  'kute_affiliate_referred_by': false,
  'kute_affiliate_session_address': false,
  'kute_pending_referrer': false,
  'kute_device_uuid': false,
  'kute_local_ref_secret': false,
  'kute_aliased_affiliate': false,
  'analytics_first_money_action_at': false,
  'analytics_lifetime_money_actions': false,
  'reviewDone': false,
  'fcmToken': false,
  'backendJwt': false,
};

/// Literals under a broad ordinary prefix found in the secure-storage
/// writers that are not analytics event names: reviewed, with their
/// classification (or null: not a storage key at all, a parameter or a
/// Hive key).
const Map<String, bool?> _reviewedBroad = {
  'passkey_kute1_seed_v1__': true,
  'passkey_kute1_credential_id': false,
  'passkey_kute1_pending_labels': null, // Hive settings key
  'passkey_kute2_seed_v1__': true,
  'passkey_kute2_credential_id': false,
  'passkey_kute2_pending_labels': null, // Hive settings key
  'passkey_pending_labels': null, // Hive settings key
  'passkey_cached_label': null, // Hive settings key
  'passkey_cached_label_kept': null, // analytics step
  'passkey_recovery_manifest_retired': null, // Hive flag
  'passkey_registered_v1': false,
  'passkey_home': null, // analytics parameter
  'passkey_seed_cache': null, // analytics step
  'kute_affiliate_code': false,
  'kute_affiliate_referred_by': false,
  'kute_affiliate_session': true,
  'kute_affiliate_session_address': false,
  'kute_aliased_affiliate': false,
  'analytics_first_money_action_at': false,
  'analytics_lifetime_money_actions': false,
  'analytics_opt_in': null, // Hive
  'analytics_chart_scrubbed': null, // analytics
  'hl_order': null, // flow name
  'passkey_unavailable': null, // analytics reason
};

const _broadPrefixes = [
  'passkey_',
  'kute_affiliate_',
  'analytics_',
  'hl_',
  'kute_aliased_',
  'kute_install_attribution_',
  'kute_venue_owner_v1',
];

bool _explicitlyListed(String key) {
  final base = key.endsWith('.next') ? key.substring(0, key.length - 5) : key;
  return webVaultKeyClasses.any((r) => r.matches(key) || r.matches(base));
}

void main() {
  test('every key the app writes matches an explicit rule, as expected', () {
    for (final e in _written.entries) {
      expect(_explicitlyListed(e.key), isTrue, reason: 'no rule: ${e.key}');
      expect(isVaultSecretKey(e.key), e.value, reason: e.key);
    }
  });

  test('every literal under a broad prefix in the writers was reviewed', () {
    final events = File('test/analytics/event_catalog.txt')
        .readAsLinesSync()
        .map((l) => l.trim())
        .toSet();
    final writer = RegExp(
        r'SecretStores\.|secureStorage|syncedSecureStorage|FlutterSecureStorage\(');
    final literal = RegExp(r"'([A-Za-z0-9_.:]+)'");
    final unreviewed = <String>{};
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      if (f.path.contains('/l10n/') || f.path.contains('/web_vault/')) continue;
      final src = f.readAsStringSync();
      if (!writer.hasMatch(src)) continue;
      for (final m in literal.allMatches(src)) {
        final s = m.group(1)!;
        if (!_broadPrefixes.any(s.startsWith)) continue;
        if (events.contains(s) || _reviewedBroad.containsKey(s)) continue;
        unreviewed.add('$s (${f.path})');
      }
    }
    expect(unreviewed, isEmpty,
        reason: 'Classify these in vault_keys.dart (a secret must never '
            'fall through a broad ordinary prefix), then list them here.');
    for (final e in _reviewedBroad.entries) {
      if (e.value == null) continue;
      expect(isVaultSecretKey(e.key + (e.key.endsWith('__') ? 'ab' : '')),
          e.value, reason: e.key);
    }
  });
}
