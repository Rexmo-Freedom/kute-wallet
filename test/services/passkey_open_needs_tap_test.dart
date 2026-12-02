// A passkey wallet whose seed cache is gone (on the web: the plain copies
// purged at boot on 1 December 2026) must not start a passkey check from
// the wallet connect: Safari refuses a check that no tap started, the
// connect failed, and the Bitcoin home read ₿0. The connect now asks only
// what the device holds (`allowCeremony: false`) and gets a typed
// PasskeyCeremonyNeededException; the home's tap runs the one check, and
// the seed it derives is cached in the vault, never the plain store.

import 'dart:convert';
import 'dart:io';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/services/passkey_prf_service.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/secure/flutter_secret_store.dart';
import 'package:kute/services/secure/web_vault/vault_router.dart';

import 'secure/web_vault/vault_fakes.dart';
import 'support/fake_secret_store.dart';

class _Client implements PasskeyClient {
  _Client(this.credential);

  final Uint8List credential;
  final signIns = <SignInRequest>[];

  @override
  Future<SignInResponse> signIn({required SignInRequest request}) async {
    signIns.add(request);
    return SignInResponse(
      wallet: Wallet(
          seed: Seed.entropy(Uint8List.fromList(List.filled(16, 7))),
          label: request.label ?? 'Default'),
      labels: const [],
      credential: PasskeyCredential(credentialId: credential),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

String _hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const label = 'Spending Wallet · 1796144089000';
  final cred = Uint8List.fromList([9, 8, 7]);
  final seed = Seed.entropy(Uint8List.fromList(List.filled(16, 7)));
  late Directory hiveDir;
  late _Client client;

  setUp(() async {
    PasskeyPrfService.clearMemory();
    hiveDir = await Directory.systemTemp.createTemp('passkey_open_tap');
    Hive.init(hiveDir.path);
    await Hive.openBox('settings');
    client = _Client(cred);
    PasskeyService.debugSetHomeClient(PasskeyHome.kute, client);
    PasskeyService.debugResetPendingLabels();
  });

  tearDown(() async {
    PasskeyService.debugSetHomeClient(PasskeyHome.kute, null);
    PasskeyService.debugResetPendingLabels();
    PasskeyPrfService.clearMemory();
    SecretStores.debugReset();
    await Hive.close();
    await hiveDir.delete(recursive: true);
  });

  group('device-local stores', () {
    late FakeKeychain keychain;

    setUp(() {
      keychain = FakeKeychain();
      SecretStores.debugOverride(
          local: keychain.local, synced: keychain.synced);
    });

    test('a pinned wallet with no seed cache asks for a tap, never prompts',
        () async {
      keychain.seed('passkey_kute1_credential_id', _hex(cred));
      await expectLater(
          PasskeyService.kute.getWallet(label: label, allowCeremony: false),
          throwsA(isA<PasskeyCeremonyNeededException>()));
      expect(client.signIns, isEmpty);
    });

    test('the tap runs one pinned check; the next connect needs none',
        () async {
      keychain.seed('passkey_kute1_credential_id', _hex(cred));
      final tapped = await PasskeyService.kute.getWallet(label: label);
      expect(tapped.seed, seed);
      expect(client.signIns.single.allowCredentials!.single, cred);
      expect(keychain.peek(PasskeyService.kute.seedCacheKey(label, cred)),
          isNotNull);
      // A later load (session memory gone) connects from the cache.
      PasskeyService.clearSession();
      final again =
          await PasskeyService.kute.getWallet(label: label, allowCeremony: false);
      expect(again.seed, seed);
      expect(client.signIns, hasLength(1));
    });

    test('a connect waiting on a tap does not stop the tap\'s own check',
        () async {
      keychain.seed('passkey_kute1_credential_id', _hex(cred));
      final connect =
          PasskeyService.kute.getWallet(label: label, allowCeremony: false);
      final tap = PasskeyService.kute.getWallet(label: label);
      await expectLater(
          connect, throwsA(isA<PasskeyCeremonyNeededException>()));
      expect((await tap).seed, seed);
      expect(client.signIns, hasLength(1));
    });
  });

  test('web: after the purge, the tap caches the seed in the vault only',
      () async {
    final db = MemoryVaultDb();
    final seedKey = PasskeyService.kute.seedCacheKey(label, cred);
    await db.writePlain('passkey_kute1_credential_id', _hex(cred));
    await db.writePlain(seedKey,
        jsonEncode({'label': label, 'seed': jsonEncode({'t': 'e', 'h': '07' * 16})}));
    final vault = await newVault(db);
    await vault.create('555555');
    final router =
        VaultStoragePlatform(vault: vault, plain: await db.readPlain());
    expect(await router.purgeMisfiledSecrets(), 1);
    final previous = FlutterSecureStoragePlatform.instance;
    FlutterSecureStoragePlatform.instance = router;
    addTearDown(() => FlutterSecureStoragePlatform.instance = previous);
    SecretStores.debugReset();

    // The connect: no cache, no check.
    await expectLater(
        PasskeyService.kute.getWallet(label: label, allowCeremony: false),
        throwsA(isA<PasskeyCeremonyNeededException>()));
    expect(client.signIns, isEmpty);

    // The tap: one check, the seed written to the vault.
    expect((await PasskeyService.kute.getWallet(label: label)).seed, seed);
    expect(client.signIns, hasLength(1));
    expect(vault.has(seedKey), isTrue);
    expect(db.plain.containsKey(seedKey), isFalse);

    // The next load connects from the vault with no check.
    PasskeyService.clearSession();
    expect(
        (await PasskeyService.kute.getWallet(label: label, allowCeremony: false))
            .seed,
        seed);
    expect(client.signIns, hasLength(1));
  });
}
