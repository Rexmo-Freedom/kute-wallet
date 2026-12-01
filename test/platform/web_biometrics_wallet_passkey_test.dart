// One passkey (web_biometrics.dart): a browser holding a Kute-home passkey
// wallet unlocks with THAT passkey (one `get` on kutewallet.com, the
// dedicated unlock salt, nothing created); a 12-word-only browser can still
// enrol its own credential from Settings; an old own-credential enrolment
// keeps working; a wallet passkey that leaves the browser turns biometric
// unlock off and the PIN stays the way in.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/platform/web_biometrics.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/secure/web_vault/seed_vault.dart';
import 'package:kute/services/secure/web_vault/web_vault.dart';

import '../services/secure/web_vault/vault_fakes.dart';

const _pinHex = '0a0b0c0d';
final _walletId =
    WebBiometrics.encodeCredentialId(Uint8List.fromList([10, 11, 12, 13]));

void main() {
  late Directory hiveDir;
  late MemoryVaultDb db;
  late SeedVault vault;
  late List<(String id, Uint8List input, String? rpId)> asserted;
  late int created;
  String? pinHex;

  Future<void> putWallets(List<Map<String, Object?>> wallets) =>
      Hive.box('settings').put('wallets', wallets);

  setUp(() async {
    hiveDir = await Directory.systemTemp.createTemp('web_bio');
    Hive.init(hiveDir.path);
    await Hive.openBox('settings');
    db = MemoryVaultDb();
    vault = await newVault(db);
    await vault.create('123456');
    WebVault.debugInstance = VaultStoragePlatform(vault: vault, plain: {});
    WebBiometrics.debugReset();
    WebBiometrics.debugAvailable = true;
    pinHex = _pinHex;
    WebBiometrics.debugKutePinHex = () async => pinHex;
    asserted = [];
    created = 0;
    WebBiometrics.debugAssertion = (id, input, rpId) async {
      asserted.add((id, Uint8List.fromList(input), rpId));
      // A deterministic stand-in for the authenticator's PRF.
      return (
        verified: true,
        prf: Uint8List.fromList(List.filled(32, (id.length + input[0]) & 0xff)),
      );
    };
    WebBiometrics.debugCreate = (input) async {
      created++;
      return (id: 'own-cred', prf: null, prfEnabled: true);
    };
  });

  tearDown(() async {
    WebBiometrics.debugReset();
    WebVault.debugInstance = null;
    await Hive.close();
    await hiveDir.delete(recursive: true);
  });

  group('the unlock salt', () {
    test('starts with 0xFF and is not UTF-8, so no salt string can equal it',
        () {
      final salt = WebUnlockSalt.bytes;
      expect(salt, hasLength(33));
      expect(salt.first, 0xFF);
      expect(() => utf8.decode(salt), throwsFormatException);
      // The account master salt, labels and hostile names: TextEncoder-
      // style well-formed UTF-8 never contains 0xFF.
      final samples = <String>[
        'NYOASTRTSAOYN',
        PasskeyService.newWalletLabel(name: 'Spending Wallet', createdAtMs: 1),
        PasskeyService.newWalletLabel(name: 'ÿ￿\u{10FFFF}'),
        String.fromCharCodes([0xD800, 0xDFFF, 0xFF]),
        'ÿ' * 40,
        String.fromCharCodes(salt),
      ];
      for (final s in samples) {
        final bytes = utf8.encode(s);
        expect(bytes.contains(0xFF), isFalse, reason: s);
        expect(bytes, isNot(equals(salt)));
      }
    });

    test('is fixed (a changed salt would orphan every enrolment)', () {
      expect(WebUnlockSalt.namespace, 'kute/web-vault-unlock/wallet-passkey/v1');
      expect(WebUnlockSalt.bytes, WebUnlockSalt.bytes);
    });

    test('reads the Kute home pin under its real storage key', () {
      expect(WebBiometrics.kutePinKey, PasskeyService.kute.credentialIdKey);
    });
  });

  test('a passkey wallet: one get on kutewallet.com, nothing created',
      () async {
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    await WebBiometrics.refreshWalletPasskey();
    expect(WebBiometrics.walletPasskeyReady, isTrue);
    expect(WebBiometrics.nextMode, WebBiometricMode.walletPasskey);

    expect(await WebBiometrics.enrol(), isTrue);
    expect(created, 0);
    expect(asserted, hasLength(1));
    expect(asserted.single.$1, _walletId);
    expect(asserted.single.$2, WebUnlockSalt.bytes);
    expect(asserted.single.$3, PasskeyHomes.kuteRpId);
    expect(WebBiometrics.enrolled, isTrue);
    expect(WebBiometrics.mode, WebBiometricMode.walletPasskey);
    expect(db.meta!['prf'], containsPair('mode', 'wallet_passkey'));

    vault.lock();
    expect(await WebBiometrics.verify(), WebBiometricResult.approved);
    expect(vault.isOpen, isTrue);
    expect(asserted, hasLength(2));
    expect(asserted.last.$3, PasskeyHomes.kuteRpId);
    expect(created, 0);
  });

  test('the wallet passkey leaves the browser: unlock off, the PIN opens it',
      () async {
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    await WebBiometrics.refreshWalletPasskey();
    expect(await WebBiometrics.enrol(), isTrue);

    await putWallets([]);
    vault.lock();
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(WebBiometrics.enrolled, isFalse);
    expect(db.meta!.containsKey('prf'), isFalse);
    expect(await vault.unlock('123456'), VaultUnlock.ok);
  });

  test('the wallet credential changes: unlock off at the next check',
      () async {
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    await WebBiometrics.refreshWalletPasskey();
    expect(await WebBiometrics.enrol(), isTrue);

    pinHex = 'ffee';
    await WebBiometrics.reconcile();
    expect(WebBiometrics.enrolled, isFalse);
    expect(db.meta!.containsKey('prf'), isFalse);
    vault.lock();
    expect(await vault.unlock('123456'), VaultUnlock.ok);
  });

  test('12 words only: no wallet passkey; only an explicit create enrols',
      () async {
    await putWallets([
      {'id': 'w', 'isPasskey': false},
    ]);
    await WebBiometrics.refreshWalletPasskey();
    expect(WebBiometrics.walletPasskeyReady, isFalse);
    expect(WebBiometrics.nextMode, WebBiometricMode.ownCredential);
    expect(await WebBiometrics.begin(allowCreate: false), isNull);
    expect(created, 0);
    expect(asserted, isEmpty);

    final pending = await WebBiometrics.begin();
    expect(created, 1);
    expect(pending?.mode, WebBiometricMode.ownCredential);
    expect(await WebBiometrics.commit(pending!), isTrue);
    expect(WebBiometrics.mode, WebBiometricMode.ownCredential);
    expect((db.meta!['prf'] as Map).containsKey('mode'), isFalse);
  });

  test('an old own-credential enrolment keeps working beside a passkey '
      'wallet', () async {
    final pending = await WebBiometrics.begin();
    expect(await WebBiometrics.commit(pending!), isTrue);
    // A passkey wallet arrives later: nothing migrates.
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    await WebBiometrics.reconcile();
    expect(WebBiometrics.enrolled, isTrue);
    expect(WebBiometrics.mode, WebBiometricMode.ownCredential);

    vault.lock();
    asserted.clear();
    expect(await WebBiometrics.verify(), WebBiometricResult.approved);
    expect(asserted.single.$1, 'own-cred');
    expect(asserted.single.$3, isNull);
  });

  Future<void> enrolWallet() async {
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    await WebBiometrics.refreshWalletPasskey();
    expect(await WebBiometrics.enrol(), isTrue);
  }

  test('wallet passkey: the PRF input comes from code; an edited stored '
      'input refuses without asking the passkey', () async {
    await enrolWallet();
    final prf = Map<String, Object?>.of(db.meta!['prf'] as Map<String, Object?>)
      ..['input'] = base64Encode(utf8.encode('NYOASTRTSAOYN'));
    db.meta = Map<String, Object?>.of(db.meta!)..['prf'] = prf;
    await vault.load();
    vault.lock();
    asserted.clear();
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(asserted, isEmpty);
    expect(await vault.unlock('123456'), VaultUnlock.ok);
  });

  test('a record edited to own-credential mode cannot ask the wallet '
      'passkey', () async {
    await enrolWallet();
    final prf = Map<String, Object?>.of(db.meta!['prf'] as Map<String, Object?>)
      ..remove('mode')
      ..['input'] = base64Encode(utf8.encode('NYOASTRTSAOYN'));
    db.meta = Map<String, Object?>.of(db.meta!)..['prf'] = prf;
    await vault.load();
    vault.lock();
    asserted.clear();
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(asserted, isEmpty);
  });

  test('three failed wallet-passkey checks in a row drop the enrolment; a '
      'cancel does not count', () async {
    await enrolWallet();
    WebBiometrics.debugAssertion = (id, input, rpId) async {
      asserted.add((id, input, rpId));
      return (verified: true, prf: Uint8List(32)); // wrong output
    };
    vault.lock();
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    WebBiometrics.debugAssertion =
        (id, input, rpId) async => (verified: null, prf: null);
    expect(await WebBiometrics.verify(), WebBiometricResult.cancelled);
    expect(WebBiometrics.enrolled, isTrue);
    WebBiometrics.debugAssertion =
        (id, input, rpId) async => (verified: true, prf: Uint8List(32));
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(WebBiometrics.enrolled, isFalse);
    expect(db.meta!.containsKey('prf'), isFalse);
    expect(await vault.unlock('123456'), VaultUnlock.ok);
  });

  test('a read error of the wallet pin fails this check only', () async {
    await enrolWallet();
    WebBiometrics.debugKutePinHex = () async => throw StateError('storage');
    vault.lock();
    asserted.clear();
    expect(await WebBiometrics.verify(), WebBiometricResult.failed);
    expect(asserted, isEmpty);
    pinHex = _pinHex;
    WebBiometrics.debugKutePinHex = () async => pinHex;
    expect(WebBiometrics.enrolled, isTrue);
    expect(await WebBiometrics.verify(), WebBiometricResult.approved);
  });

  test('a passkey wallet made earlier in this page load is used at once '
      '(no second passkey)', () async {
    await WebBiometrics.refreshWalletPasskey(); // no wallet yet
    expect(WebBiometrics.walletPasskeyReady, isFalse);
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    final pending = await WebBiometrics.begin();
    expect(pending?.mode, WebBiometricMode.walletPasskey);
    expect(created, 0);
    pending!.discard();
  });

  test('a passkey wallet added in this page load is noticed', () async {
    WebBiometrics.debugKuteWalletsAtBoot = 0;
    expect(WebBiometrics.kuteWalletAddedThisLoad, isFalse);
    await putWallets([
      {'id': 'w', 'isPasskey': true, 'passkeyProvider': 'kute-1'},
    ]);
    expect(WebBiometrics.kuteWalletAddedThisLoad, isTrue);
    WebBiometrics.debugKuteWalletsAtBoot = 1;
    expect(WebBiometrics.kuteWalletAddedThisLoad, isFalse);
  });
}
