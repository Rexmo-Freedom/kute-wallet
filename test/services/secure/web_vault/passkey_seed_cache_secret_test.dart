// A passkey wallet's cached seed is a recovery phrase: on the web it must
// live in the vault, never in the plain store. The Kute home's cache key
// was missing from the secret rules from 26 November to 1 December 2026
// and matched the ordinary `passkey_*` rule, so the phrase sat unencrypted
// in the browser's storage.

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/secure/web_vault/vault_keys.dart';
import 'package:kute/services/secure/web_vault/vault_router.dart';

import 'vault_fakes.dart';

void main() {
  final credential = Uint8List.fromList(List.generate(16, (i) => i + 1));

  test('every passkey home caches its seed under a secret key', () {
    for (final home in [PasskeyService.breez, PasskeyService.kute]) {
      for (final label in ['Spending Wallet · 1796144089000', null]) {
        final key = home.seedCacheKey(label, credential);
        expect(isVaultSecretKey(key), isTrue,
            reason: 'seed cache key of ${home.home} is not secret: $key');
      }
    }
  });

  test('the pin and the flags of a passkey home stay ordinary', () {
    expect(isVaultSecretKey(PasskeyService.kute.credentialIdKey), isFalse);
    expect(isVaultSecretKey(PasskeyService.breez.credentialIdKey), isFalse);
  });

  test('a plain copy written before the rule existed is deleted at boot',
      () async {
    final db = MemoryVaultDb();
    final seedKey = PasskeyService.kute
        .seedCacheKey('Spending Wallet · 1796144089000', credential);
    await db.writePlain(seedKey, '{"seed":{"t":"m","m":"made up"}}');
    await db.writePlain('kute_device_uuid', 'abc');
    final vault = await newVault(db);
    final router =
        VaultStoragePlatform(vault: vault, plain: await db.readPlain());
    expect(await router.purgeMisfiledSecrets(), 1);
    expect(db.plain.containsKey(seedKey), isFalse);
    expect(db.plain['kute_device_uuid'], 'abc');
    // Nothing left to purge, and the key now reads as absent (the owner
    // derives it again and writes it to the vault).
    expect(await router.purgeMisfiledSecrets(), 0);
    expect(await router.read(key: seedKey, options: const {}), isNull);
  });
}
