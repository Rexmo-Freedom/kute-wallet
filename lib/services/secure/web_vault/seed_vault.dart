// lib/services/secure/web_vault/seed_vault.dart
//
// THE WEB SEED VAULT. Web only; iOS and Android never construct it.
//
// What it protects against:
//   * Reading browser storage. localStorage and sessionStorage hold no
//     secret at all, and IndexedDB holds only ciphertext. A script or
//     extension that can read storage but not run code in this page, a
//     backup or sync of site data, or a dump of localStorage gets nothing
//     usable.
//   * Guessing the PIN anywhere but in this browser. The key that wraps the
//     vault key is derived (PBKDF2-SHA-256, N iterations, N stored in the
//     record, about a second per derivation in a laptop browser) FROM a
//     non-extractable device secret, with the PIN only in the salt. No
//     script can export that secret, so every PIN guess must run as a full
//     derivation inside this browser's WebCrypto: a script that reaches the
//     locked page can still try, but only at that speed, in the victim's
//     tab, where 10^6 guesses take days. Nothing it can copy out of the
//     page lets it guess elsewhere.
//   * Another script reading localStorage while the app is locked. The old
//     layout kept the AES key right beside the ciphertext; now nothing in
//     storage decrypts anything without the PIN (or a WebAuthn PRF key).
//   * The locked app. The vault key exists in memory only between a
//     verified PIN (or PRF biometric) and the next lock, auto-lock, wipe or
//     tab close. The PIN is verified by the AES-GCM tag, so there is no
//     fast PIN hash on disk either.
//
// What it CANNOT protect against (do not over-trust it):
//   * A COPIED BROWSER PROFILE. Non-extractable is an API rule, not
//     encryption at rest: the browser writes the device secret's bytes into
//     the profile folder. With the profile (forensic tooling, malware with
//     file access, a backup), an attacker can run the derivation offline
//     and a 6-digit PIN falls on a GPU (10^6 guesses). Only a longer PIN or
//     password, or a PRF passkey, fixes that. ACCEPTED RISK (founder, 27
//     November 2026, told this plainly; reverses the 24 November rule that
//     laptop browsers lock with a password): every new web vault, laptop
//     browsers included, is made with the 6-digit PIN. A vault already
//     made with a password ([VaultSecretKind.password], 24 to 27 November
//     2026) keeps it until its owner changes it (unlock_secret.dart).
//   * A malicious script or extension running inside this page WHILE the
//     wallet is unlocked: it can call the same code the app calls and read
//     the phrase, or sign with keys already in memory.
//   * A script running inside this page while LOCKED can still guess the
//     PIN in place, one slow derivation per guess. The wrong-PIN counter
//     and wipe are enforced by the app, not by cryptography.
//   * A compromised device, OS or browser, a keylogger, or someone who
//     watches the PIN being typed.
//   * Secrets held by other components after unlock (the Lightning SDK,
//     signers) stay in their memory until the tab closes.
//
// Layout (IndexedDB, database `kute_vault`), format v2:
//   meta     one record: salt, iterations, vault id, the vault key K wrapped
//            as Enc_pin(K), where the pin key is
//            PBKDF2(deviceSecret, salt = SHA-256(vaultSalt || PIN), N);
//            a check value Enc_K(known text); and optionally
//            Enc_device(Enc_prf(K)) for biometric unlock, whose `mode`
//            says which passkey's PRF output wraps it (absent: this
//            browser's own unlock credential, every record before 1
//            December 2026; `wallet_passkey`: the Kute passkey wallet's own
//            passkey, with its own HKDF info string, [VaultPrfMode]). `kind` names
//            the secret the record was made with, `pin` or `password`
//            (absent: `pin`, every record before passwords), so a vault
//            always asks for the kind it was made with. The password
//            takes the PIN's place in the derivation unchanged, after
//            Unicode NFKC ([normalizeVaultSecret]); a PIN is ASCII digits,
//            which NFKC leaves as they are, so old records still open.
//            (v1 records wrapped K as Enc_device(Enc_PBKDF2(PIN)(K)); they
//            are rewrapped as v2 on their first successful PIN unlock.)
//   entries  one record per secret key: Enc_K(value), AAD binds the vault
//            id and the key name so records cannot be swapped.
//   device   two CryptoKey objects: the PBKDF2 device secret (`secret`)
//            and an AES-GCM device key (`key`, the PRF path and v1).
//   plain    ordinary (non-secret) values, unencrypted.
// The v1 outer device-key layer is dropped for the PIN path: the device
// secret is now inside the derivation itself, and both keys live in the
// same IndexedDB, so a second layer would add no cost to any attacker.
// Every encryption uses AES-GCM-256 with a fresh random 12-byte IV.

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:unorm_dart/unorm_dart.dart' as unorm;

/// Wrong key or tampered data (AES-GCM tag mismatch).
class VaultTagError implements Exception {
  const VaultTagError();
  @override
  String toString() => 'VaultTagError';
}

/// A secret was written or read while the vault is locked.
class VaultLockedException implements Exception {
  const VaultLockedException();
  @override
  String toString() => 'Wallet locked. Please unlock first.';
}

/// The vault exists but cannot be opened at all (device key missing,
/// storage failure, corrupt record). Never a wrong PIN.
class VaultUnavailableException implements Exception {
  const VaultUnavailableException(this.reason);
  final String reason;
  @override
  String toString() => 'VaultUnavailableException($reason)';
}

/// The WebCrypto operations the vault needs. Keys are opaque handles: on
/// the web they are non-extractable `CryptoKey` objects.
abstract class VaultCrypto {
  Uint8List randomBytes(int length);

  /// A new AES-GCM-256 key, `extractable: false`.
  Future<Object> newDeviceKey();

  /// v1: PBKDF2-SHA-256 of [pin] into a non-extractable AES-GCM-256 key.
  Future<Object> pinKey(String pin, Uint8List salt, int iterations);

  /// 32 random bytes imported as a non-extractable PBKDF2 base key; the
  /// bytes are wiped right after the import.
  Future<Object> newDeviceSecret();

  /// v2: PBKDF2-SHA-256 with [deviceSecret] as the password and
  /// SHA-256([vaultSalt] || [pin]) as the salt, into a non-extractable
  /// AES-GCM-256 key. The PIN never becomes key material on its own.
  Future<Object> devicePinKey(
      Object deviceSecret, String pin, Uint8List vaultSalt, int iterations);

  /// HKDF-SHA-256 of [ikm] into a non-extractable AES-GCM-256 key.
  Future<Object> hkdfKey(Uint8List ikm, Uint8List salt, Uint8List info);

  /// [raw] imported as a non-extractable AES-GCM-256 key.
  Future<Object> rawKey(Uint8List raw);

  Future<Uint8List> seal(
      Object key, Uint8List iv, Uint8List plain, Uint8List aad);

  /// Throws [VaultTagError] when the tag does not verify.
  Future<Uint8List> open(
      Object key, Uint8List iv, Uint8List sealed, Uint8List aad);
}

/// The vault's persistence (IndexedDB on the web).
abstract class VaultDb {
  Future<Map<String, Object?>?> readMeta();
  Future<void> writeMeta(Map<String, Object?> meta);
  Future<void> deleteMeta();
  Future<Object?> readDeviceKey();
  Future<void> writeDeviceKey(Object key);
  Future<Object?> readDeviceSecret();
  Future<void> writeDeviceSecret(Object secret);
  Future<Map<String, Map<String, Object?>>> readEntries();
  Future<void> writeEntry(String name, Map<String, Object?> entry);
  Future<void> deleteEntry(String name);
  Future<Map<String, String>> readPlain();
  Future<void> writePlain(String name, String value);
  Future<void> deletePlain(String name);

  /// Every store, the device key included.
  Future<void> clear();
}

enum VaultUnlock { ok, wrongPin, unavailable }

/// The secret a vault is locked with: the 6-digit PIN, or a typed
/// password (vaults made with one from 24 to 27 November 2026; every new
/// vault takes the PIN since, unlock_secret.dart).
enum VaultSecretKind {
  pin,
  password;

  /// The kind a typed [secret] is: six ASCII digits are a PIN (the pad
  /// types nothing else), anything else a password.
  static VaultSecretKind of(String secret) =>
      RegExp(r'^[0-9]{6}$').hasMatch(secret) ? pin : password;

  static VaultSecretKind parse(Object? value) =>
      value == 'password' ? password : pin;
}

/// The form a secret takes before it is hashed into the salt: Unicode
/// NFKC, so the same typed password (composed or decomposed accents,
/// full-width forms, ligatures) always derives the same key. Six ASCII
/// digits come out unchanged. Never logged.
String normalizeVaultSecret(String secret) => unorm.nfkc(secret);

/// Which credential's PRF output wraps the vault key for biometric unlock.
enum VaultPrfMode {
  /// This browser's own unlock credential on the page's host (the only
  /// mode before 1 December 2026; a record without `mode`).
  ownCredential,

  /// A Kute passkey wallet's own passkey on its home's RP (`kutemoney.com`
  /// or `kutewallet.com`), asked with the dedicated unlock salt
  /// (web_biometrics.dart).
  walletPasskey;

  /// The record's `mode` value; null for [ownCredential], so the old
  /// format is written exactly as before.
  String? get stored => this == walletPasskey ? 'wallet_passkey' : null;

  static VaultPrfMode parse(Object? value) =>
      value == 'wallet_passkey' ? walletPasskey : ownCredential;
}

/// The biometric (WebAuthn PRF) enrolment of this vault.
@immutable
class VaultPrf {
  const VaultPrf(this.credentialId, this.salt,
      [this.mode = VaultPrfMode.ownCredential]);
  final String credentialId;

  /// The PRF input sent to the authenticator.
  final Uint8List salt;

  final VaultPrfMode mode;
}

class SeedVault {
  SeedVault({
    required this.crypto,
    required this.db,
    this.iterations = defaultIterations,
  });

  /// PBKDF2 iterations for the v2 device-bound derivation. Measured in
  /// Chrome on an Apple M3 Pro: about 0.55 s per derivation (3,000,000 took
  /// 0.22 s); a slower laptop or a phone browser takes longer. Each PIN
  /// guess costs one such derivation inside this browser. Stored in each
  /// record, so it can be raised later (test/web/web_vault_browser_test.dart
  /// prints the timing).
  static const int defaultIterations = 8000000;
  static const int formatVersion = 2;
  static const String _checkText = 'kute-vault-check-v1';
  static final Uint8List _prfInfo =
      Uint8List.fromList(utf8.encode('kute web vault prf wrap v1'));

  /// The HKDF info for [VaultPrfMode.walletPasskey]: a key derived from
  /// the wallet passkey's PRF output can never equal one derived for the
  /// own-credential mode, even from the same bytes.
  static final Uint8List _walletPrfInfo = Uint8List.fromList(
      utf8.encode('kute web vault prf wrap wallet-passkey v1'));

  static Uint8List _infoFor(VaultPrfMode mode) =>
      mode == VaultPrfMode.walletPasskey ? _walletPrfInfo : _prfInfo;

  /// The AEAD purposes of a PRF wrap: the mode is bound into the
  /// associated data, so a record whose `mode` was edited does not open.
  /// The own-credential purposes are the ones every older record used.
  static String _prfPurpose(VaultPrfMode mode) =>
      mode == VaultPrfMode.walletPasskey ? 'prf-wallet' : 'prf';
  static String _prfDevPurpose(VaultPrfMode mode) =>
      mode == VaultPrfMode.walletPasskey ? 'prfdev-wallet' : 'prfdev';

  final VaultCrypto crypto;
  final VaultDb db;
  final int iterations;

  Map<String, Object?>? _meta;
  final Map<String, Map<String, Object?>> _entries = {};
  bool _loaded = false;

  Uint8List? _kRaw;
  Object? _kKey;
  Completer<bool> _openSignal = Completer<bool>();

  /// Reads the vault's records. Safe to call again (reload).
  Future<void> load() async {
    _meta = await db.readMeta();
    _entries
      ..clear()
      ..addAll(await db.readEntries());
    _loaded = true;
  }

  void _requireLoaded() {
    if (!_loaded) throw StateError('SeedVault.load() was not called');
  }

  bool get exists {
    _requireLoaded();
    return _meta != null;
  }

  bool get isOpen => _kKey != null;

  /// The kind of secret this vault was made with (or last changed to).
  /// Null without a vault.
  VaultSecretKind? get secretKind =>
      _meta == null ? null : VaultSecretKind.parse(_meta!['kind']);

  String? get _vid => _meta?['vid'] as String?;

  /// Names of the secrets stored in the current vault. Key names are not
  /// secret, so this works while locked.
  Iterable<String> get names =>
      _entries.entries.where((e) => e.value['vid'] == _vid).map((e) => e.key);

  bool has(String name) => _vid != null && _entries[name]?['vid'] == _vid;

  /// Completes with true once the vault is open, or false when it is wiped
  /// first. Waiting callers never see a secret before the PIN.
  Future<bool> whenOpen() => isOpen ? Future.value(true) : _openSignal.future;

  VaultPrf? get prf {
    final p = _meta?['prf'];
    if (p is! Map) return null;
    return VaultPrf(
        p['cred'] as String, _b(p['salt']), VaultPrfMode.parse(p['mode']));
  }

  // ── Create, unlock, lock ──────────────────────────────────────────────

  /// Starts a new vault for [pin] (a PIN or a password, see [kind]) and
  /// opens it. An older vault's entries stay on disk under their old vault
  /// id (unreadable without it, never deleted here); its meta is replaced.
  Future<void> create(String pin,
      {VaultSecretKind kind = VaultSecretKind.pin}) async {
    _requireLoaded();
    final secret = await _deviceSecret(create: true);
    final k = crypto.randomBytes(32);
    final vid = _hex(crypto.randomBytes(16));
    final salt = crypto.randomBytes(16);
    final meta = <String, Object?>{
      'v': formatVersion,
      'vid': vid,
      'salt': _s(salt),
      'iter': iterations,
      'kind': kind.name,
    };
    await _wrapUnderPinV2(meta, secret, k, pin, salt, iterations);
    final kKey = await crypto.rawKey(k);
    final checkIv = crypto.randomBytes(12);
    meta['checkIv'] = _s(checkIv);
    meta['check'] = _s(await crypto.seal(kKey, checkIv,
        Uint8List.fromList(utf8.encode(_checkText)), _aad('check', vid)));
    await db.writeMeta(meta);
    _meta = meta;
    _setOpen(k, kKey);
  }

  /// Tests only: a v1 record (format of the first web vault build) for
  /// [pin], opened, so the v1 to v2 migration can be exercised.
  @visibleForTesting
  Future<void> debugCreateV1(String pin, {int iterations = 1000}) async {
    _requireLoaded();
    final device = await _deviceKey(create: true);
    final k = crypto.randomBytes(32);
    final vid = _hex(crypto.randomBytes(16));
    final salt = crypto.randomBytes(16);
    final pinKey = await crypto.pinKey(pin, salt, iterations);
    final pinIv = crypto.randomBytes(12);
    final inner = await crypto.seal(pinKey, pinIv, k, _aad('pin', vid));
    final devIv = crypto.randomBytes(12);
    final kKey = await crypto.rawKey(k);
    final checkIv = crypto.randomBytes(12);
    final meta = <String, Object?>{
      'v': 1,
      'vid': vid,
      'salt': _s(salt),
      'iter': iterations,
      'pinIv': _s(pinIv),
      'devIv': _s(devIv),
      'wrapped': _s(await crypto.seal(device, devIv, inner, _aad('dev', vid))),
      'checkIv': _s(checkIv),
      'check': _s(await crypto.seal(kKey, checkIv,
          Uint8List.fromList(utf8.encode(_checkText)), _aad('check', vid))),
    };
    await db.writeMeta(meta);
    _meta = meta;
    _setOpen(k, kKey);
  }

  /// Verifies [pin] by opening the vault key; the AES-GCM tag is the check.
  /// A v1 record that opens is rewrapped as v2 (verified, then replaced in
  /// one write); a failed rewrap keeps v1 and is retried next unlock.
  Future<VaultUnlock> unlock(String pin) async {
    _requireLoaded();
    final meta = _meta;
    if (meta == null) return VaultUnlock.unavailable;
    if ((meta['v'] as num?)?.toInt() == 1) return _unlockV1(meta, pin);
    final Object secret;
    try {
      secret = await _deviceSecret(create: false);
    } catch (_) {
      // No device secret: nothing a PIN can fix.
      return VaultUnlock.unavailable;
    }
    final Uint8List k;
    try {
      final pinKey = await crypto.devicePinKey(secret,
          normalizeVaultSecret(pin), _b(meta['salt']),
          (meta['iter'] as num).toInt());
      k = await crypto.open(pinKey, _b(meta['pinIv']), _b(meta['wrapped']),
          _aad('pin2', meta['vid'] as String));
    } on VaultTagError {
      return VaultUnlock.wrongPin;
    } catch (_) {
      return VaultUnlock.unavailable;
    }
    return await _openWith(k) ? VaultUnlock.ok : VaultUnlock.unavailable;
  }

  Future<VaultUnlock> _unlockV1(Map<String, Object?> meta, String pin) async {
    final Object device;
    final Uint8List inner;
    try {
      device = await _deviceKey(create: false);
      inner = await crypto.open(device, _b(meta['devIv']), _b(meta['wrapped']),
          _aad('dev', meta['vid'] as String));
    } catch (_) {
      return VaultUnlock.unavailable;
    }
    final Uint8List k;
    try {
      final pinKey = await crypto.pinKey(
          pin, _b(meta['salt']), (meta['iter'] as num).toInt());
      k = await crypto.open(pinKey, _b(meta['pinIv']), inner,
          _aad('pin', meta['vid'] as String));
    } on VaultTagError {
      return VaultUnlock.wrongPin;
    } catch (_) {
      return VaultUnlock.unavailable;
    }
    if (!await _openWith(k)) return VaultUnlock.unavailable;
    try {
      await _rewrapV2(pin);
    } catch (_) {
      // Still v1 and still open; the next unlock tries again.
    }
    return VaultUnlock.ok;
  }

  /// Rewraps the open vault's key as v2 under [pin], verifies the new
  /// record opens to the same key, then replaces the record in one write.
  Future<void> _rewrapV2(String pin) async {
    final k = _kRaw;
    final meta = _meta;
    if (k == null || meta == null) throw const VaultLockedException();
    final secret = await _deviceSecret(create: true);
    final next = Map<String, Object?>.of(meta)
      ..remove('devIv')
      ..['v'] = formatVersion;
    final salt = crypto.randomBytes(16);
    next['salt'] = _s(salt);
    next['iter'] = iterations;
    await _wrapUnderPinV2(next, secret, k, pin, salt, iterations);
    final check = await crypto.open(
        await crypto.devicePinKey(
            secret, normalizeVaultSecret(pin), salt, iterations),
        _b(next['pinIv']),
        _b(next['wrapped']),
        _aad('pin2', next['vid'] as String));
    if (!listEquals(check, k)) throw StateError('v2 rewrap did not verify');
    await db.writeMeta(next);
    _meta = next;
  }

  /// The record's format version (1 or 2), or null without a vault.
  int? get formatVersionOnDisk => (_meta?['v'] as num?)?.toInt();

  /// Opens the vault with a WebAuthn PRF output for [credentialId]. False
  /// when there is no enrolment for it or the key does not verify.
  Future<bool> unlockWithPrf(String credentialId, Uint8List prfOutput) async {
    _requireLoaded();
    final meta = _meta;
    final p = meta?['prf'];
    if (meta == null || p is! Map || p['cred'] != credentialId) return false;
    try {
      final vid = meta['vid'] as String;
      final mode = VaultPrfMode.parse(p['mode']);
      final device = await _deviceKey(create: false);
      final inner = await crypto.open(
          device, _b(p['devIv']), _b(p['wrapped']), _aad(_prfDevPurpose(mode), vid));
      final prfKey =
          await crypto.hkdfKey(prfOutput, _b(p['salt']), _infoFor(mode));
      final k = await crypto.open(
          prfKey, _b(p['iv']), inner, _aad(_prfPurpose(mode), vid));
      return await _openWith(k);
    } catch (_) {
      return false;
    }
  }

  Future<bool> _openWith(Uint8List k) async {
    final meta = _meta!;
    try {
      final kKey = await crypto.rawKey(k);
      final check = await crypto.open(kKey, _b(meta['checkIv']),
          _b(meta['check']), _aad('check', meta['vid'] as String));
      if (utf8.decode(check) != _checkText) return false;
      _setOpen(k, kKey);
      return true;
    } catch (_) {
      k.fillRange(0, k.length, 0);
      return false;
    }
  }

  void _setOpen(Uint8List k, Object kKey) {
    if (_kRaw != null && !identical(_kRaw, k)) {
      _kRaw!.fillRange(0, _kRaw!.length, 0);
    }
    _kRaw = k;
    _kKey = kKey;
    if (!_openSignal.isCompleted) _openSignal.complete(true);
  }

  /// Drops the vault key from memory. Readers wait for the next unlock.
  void lock() {
    final raw = _kRaw;
    if (raw != null) raw.fillRange(0, raw.length, 0);
    _kRaw = null;
    _kKey = null;
    if (_openSignal.isCompleted) _openSignal = Completer<bool>();
  }

  // ── PIN change and biometrics ─────────────────────────────────────────

  /// Re-wraps the open vault's key under [newPin] with a fresh salt. One
  /// record write: the vault matches either the old PIN or the new one,
  /// never neither. [kind] marks what [newPin] is (a password vault
  /// changed to a PIN becomes a PIN vault); null keeps the record's kind.
  Future<void> changePin(String newPin, {VaultSecretKind? kind}) async {
    final k = _kRaw;
    final meta = _meta;
    if (k == null || meta == null) throw const VaultLockedException();
    final secret = await _deviceSecret(create: true);
    final next = Map<String, Object?>.of(meta)
      ..remove('devIv')
      ..['v'] = formatVersion;
    final salt = crypto.randomBytes(16);
    next['salt'] = _s(salt);
    next['iter'] = iterations;
    next['kind'] = (kind ?? VaultSecretKind.parse(meta['kind'])).name;
    await _wrapUnderPinV2(next, secret, k, newPin, salt, iterations);
    await db.writeMeta(next);
    _meta = next;
  }

  /// Wraps the open vault's key under a key derived from a WebAuthn PRF
  /// output, so a biometric check can open the vault without the PIN.
  /// [mode] names the credential (and picks the HKDF info); the PIN wrap
  /// is untouched, so the PIN always opens the vault.
  Future<void> enrolPrf(
      String credentialId, Uint8List prfSalt, Uint8List prfOutput,
      {VaultPrfMode mode = VaultPrfMode.ownCredential}) async {
    final k = _kRaw;
    final meta = _meta;
    if (k == null || meta == null) throw const VaultLockedException();
    final vid = meta['vid'] as String;
    final device = await _deviceKey(create: true);
    final hkdfSalt = crypto.randomBytes(32);
    final prfKey = await crypto.hkdfKey(prfOutput, hkdfSalt, _infoFor(mode));
    final iv = crypto.randomBytes(12);
    final inner = await crypto.seal(prfKey, iv, k, _aad(_prfPurpose(mode), vid));
    final devIv = crypto.randomBytes(12);
    final wrapped =
        await crypto.seal(device, devIv, inner, _aad(_prfDevPurpose(mode), vid));
    final next = Map<String, Object?>.of(meta)
      ..['prf'] = <String, Object?>{
        'cred': credentialId,
        'input': _s(prfSalt),
        'salt': _s(hkdfSalt),
        'iv': _s(iv),
        'devIv': _s(devIv),
        'wrapped': _s(wrapped),
        if (mode.stored != null) 'mode': mode.stored,
      };
    await db.writeMeta(next);
    _meta = next;
  }

  /// The PRF input for [credentialId], or null when not enrolled.
  Uint8List? prfInputFor(String credentialId) {
    final p = _meta?['prf'];
    if (p is! Map || p['cred'] != credentialId) return null;
    return _b(p['input']);
  }

  /// The mode of the current enrolment, or null when none.
  VaultPrfMode? get prfMode {
    final p = _meta?['prf'];
    return p is Map ? VaultPrfMode.parse(p['mode']) : null;
  }

  Future<void> removePrf() async {
    final meta = _meta;
    if (meta == null || !meta.containsKey('prf')) return;
    final next = Map<String, Object?>.of(meta)..remove('prf');
    await db.writeMeta(next);
    _meta = next;
  }

  // ── Entries ───────────────────────────────────────────────────────────

  Future<String?> read(String name) async {
    final kKey = _kKey;
    if (kKey == null) throw const VaultLockedException();
    final entry = _entries[name];
    if (entry == null || entry['vid'] != _vid) return null;
    final plain = await crypto.open(
        kKey, _b(entry['iv']), _b(entry['ct']), _aad('entry', _vid!, name));
    return utf8.decode(plain);
  }

  Future<void> write(String name, String value) async {
    final kKey = _kKey;
    if (kKey == null || _vid == null) throw const VaultLockedException();
    final iv = crypto.randomBytes(12);
    final ct = await crypto.seal(kKey, iv,
        Uint8List.fromList(utf8.encode(value)), _aad('entry', _vid!, name));
    final entry = <String, Object?>{'vid': _vid, 'iv': _s(iv), 'ct': _s(ct)};
    await db.writeEntry(name, entry);
    _entries[name] = entry;
  }

  /// Works while locked: deleting needs no key.
  Future<void> delete(String name) async {
    _entries.remove(name);
    await db.deleteEntry(name);
  }

  /// Deletes every record and the device key, and locks. Waiting readers
  /// resume with "wiped".
  Future<void> wipe() async {
    lock();
    final signal = _openSignal;
    _entries.clear();
    _meta = null;
    try {
      await db.clear();
    } finally {
      if (!signal.isCompleted) signal.complete(false);
      _openSignal = Completer<bool>();
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────

  Future<void> _wrapUnderPinV2(Map<String, Object?> meta, Object secret,
      Uint8List k, String pin, Uint8List salt, int iter) async {
    final vid = meta['vid'] as String;
    final pinKey =
        await crypto.devicePinKey(secret, normalizeVaultSecret(pin), salt, iter);
    final pinIv = crypto.randomBytes(12);
    meta['pinIv'] = _s(pinIv);
    meta['wrapped'] = _s(await crypto.seal(pinKey, pinIv, k, _aad('pin2', vid)));
  }

  Future<Object> _deviceSecret({required bool create}) async {
    final existing = await db.readDeviceSecret();
    if (existing != null) return existing;
    if (!create) throw const VaultUnavailableException('device secret missing');
    final secret = await crypto.newDeviceSecret();
    await db.writeDeviceSecret(secret);
    return secret;
  }

  Future<Object> _deviceKey({required bool create}) async {
    final existing = await db.readDeviceKey();
    if (existing != null) return existing;
    if (!create) throw const VaultUnavailableException('device key missing');
    final key = await crypto.newDeviceKey();
    await db.writeDeviceKey(key);
    return key;
  }

  static Uint8List _aad(String purpose, String vid, [String? name]) =>
      Uint8List.fromList(
          utf8.encode('kute.vault.v1|$purpose|$vid${name == null ? '' : '|$name'}'));

  static String _s(Uint8List bytes) => base64Encode(bytes);
  static Uint8List _b(Object? value) => base64Decode(value as String);
  static String _hex(Uint8List bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}
