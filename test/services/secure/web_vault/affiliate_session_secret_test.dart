// The backend wallet session token (`kute_affiliate_session`) is a vault
// secret on the web since 1 December 2026: an old plain copy is deleted at
// boot, a read while locked waits for the unlock, and a write while
// locked throws (the affiliate model keeps the token in memory then).

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/secure/web_vault/seed_vault.dart';
import 'package:kute/services/secure/web_vault/vault_router.dart';

import 'vault_fakes.dart';

const _key = 'kute_affiliate_session';

void main() {
  test('an old plain copy is purged; the address stays ordinary', () async {
    final db = MemoryVaultDb();
    await db.writePlain(_key, 'token');
    await db.writePlain('kute_affiliate_session_address', '{"pubkey":"p"}');
    final vault = await newVault(db);
    final router =
        VaultStoragePlatform(vault: vault, plain: await db.readPlain());
    expect(await router.purgeMisfiledSecrets(), 1);
    expect(db.plain.containsKey(_key), isFalse);
    expect(db.plain['kute_affiliate_session_address'], '{"pubkey":"p"}');
  });

  test('locked: a write throws, a stored token waits for the PIN', () async {
    final db = MemoryVaultDb();
    final vault = await newVault(db);
    await vault.create('123456');
    final router = VaultStoragePlatform(vault: vault, plain: {});
    await router.write(key: _key, value: 'token', options: const {});
    expect(db.plain.containsKey(_key), isFalse);
    vault.lock();
    expect(() => router.write(key: _key, value: 'next', options: const {}),
        throwsA(isA<VaultLockedException>()));
    var read = false;
    final pending = router
        .read(key: _key, options: const {})
        .then((v) => read = v == 'token');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(read, isFalse);
    expect(await router.checkPin('123456'), WebPinCheck.match);
    await pending;
    expect(read, isTrue);
  });
}
