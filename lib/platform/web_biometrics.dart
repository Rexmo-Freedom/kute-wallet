/// Biometric unlock on web: the browser's platform authenticator (Touch ID,
/// Face ID, Windows Hello, an Android fingerprint) through WebAuthn, used
/// wherever the phones use `local_auth`.
///
/// A key, not just a gate: enrolment asks the authenticator for the
/// WebAuthn PRF extension and wraps the seed vault's key under a key
/// derived (HKDF) from the PRF output (`SeedVault.enrolPrf`). A biometric
/// unlock is approved only when the PRF output opens the vault, so it
/// cannot bypass the PIN without a key. An authenticator without PRF
/// cannot be enrolled: the Kute PIN is then the only unlock. Every PIN rule
/// (attempt counter, lockout, wipe, step-up fallback) is unchanged, and a
/// cancelled or failed check falls back to the PIN. Nothing is sent to a
/// server. The PIN wrap is never touched here: the PIN always opens the
/// vault, whatever happens to a passkey.
///
/// ONE PASSKEY (founder, 1 December 2026, after making a passkey wallet in
/// Safari and being asked again to "unlock with fingerprint": "should just
/// unlock the pin or smth not create more passkeys"). Two modes
/// ([WebBiometricMode]), recorded in the vault's PRF record (`mode`):
///   * WALLET PASSKEY, whenever this browser holds a Kute-home passkey
///     wallet whose credential id is pinned: a `kute-2` wallet
///     (`passkey_kute2_credential_id`, Kute Money's RP `kutemoney.com`),
///     else a `kute-1` wallet (`passkey_kute1_credential_id`, the legacy RP
///     `kutewallet.com`). Enrolment and every unlock are ONE WebAuthn `get`
///     on the RP of THAT wallet's own home (never a fixed RP id),
///     `allowCredentials` = that credential only, user verification
///     required, PRF `eval.first` = [WebUnlockSalt.bytes]. No credential is
///     ever created for it. An enrolment on either home's credential stays
///     valid while a wallet of that home is in this browser.
///   * OWN CREDENTIAL, the only mode before: a credential created for the
///     page's own host (web_biometrics_web.dart). Kept for browsers
///     enrolled that way (no migration, no prompt) and for browsers with
///     only 12-word wallets, from the Settings switch only.
///
/// DOMAIN SEPARATION, the whole safety of the wallet-passkey mode: the same
/// passkey's PRF also derives the wallet's seed. The SDK's web provider
/// (web/breez_sdk_spark/passkey-prf-provider/index.js, `_deriveSeed`,
/// `_tryDualSaltAssertion`, `_registerCredential`) turns every salt, a
/// Dart / JS STRING (the account master salt "NYOASTRTSAOYN" and the
/// wallet label `name · epochMs`), into its PRF input with
/// `new TextEncoder().encode(salt)`, raw, in `eval.first` or
/// `eval.second`. TextEncoder always emits well-formed UTF-8 (a lone
/// surrogate becomes U+FFFD), and the byte 0xFF never occurs in well-formed
/// UTF-8. [WebUnlockSalt.bytes] starts with 0xFF, so it differs from the
/// PRF input of EVERY possible salt, now or later, whatever a person types
/// as a wallet name. The browser then hashes each input with the WebAuthn
/// PRF prefix (SHA-256("WebAuthn PRF" || 0x00 || input)) before the
/// authenticator's HMAC, so distinct inputs give independent outputs: the
/// unlock output can neither equal nor reveal any seed output (short of a
/// SHA-256 collision or breaking HMAC). On top, the vault key is derived
/// with HKDF under its own info string for this mode
/// (seed_vault.dart `_walletPrfInfo`). The PRF output and every key stay
/// in memory only: never logged, tracked or stored.
///
/// When the wallet passkey that carries the unlock leaves this browser (no
/// wallet of its home left) or its pinned credential id changes, the
/// enrolment is dropped ([forget], at boot or at the next check) and the
/// PIN is the way in, as it always is.
///
/// TWO ADDRESSES (founder, 2 December 2026: the web app is also served at
/// app.kutemoney.com). An enrolment belongs to the page's ORIGIN: the
/// credential id (Hive) and the PRF-wrapped key (the vault) live in that
/// origin's storage, which a browser never shows another origin. So
/// app.kutemoney.com starts with no enrolment at all, whatever was set up
/// on app.kutewallet.com: there is nothing to carry over and nothing that
/// could fail there. The person sets a PIN there (a new wallet or a
/// restore) and may turn biometric unlock on again; an own credential is
/// then created for app.kutemoney.com (the page's own host, which needs no
/// related origins), and a passkey wallet's own passkey is asked on its
/// home's RP id: `kutemoney.com` for a `kute-2` wallet (same site there),
/// `kutewallet.com` for a `kute-1` wallet, which on app.kutemoney.com works
/// only in a browser with related origins
/// (PasskeyHomes.legacyKuteWebHosts). Should a check fail anyway (the
/// browser refuses the RP id with a SecurityError), [verify] reports
/// `failed` and the PIN is asked, as for any failed check.
///
/// The credential id is stored in the Hive `settings` box beside
/// `biometricsEnabled`; the PRF input, the mode and the wrapped key live in
/// the vault record. On native every member answers "not here" and the app
/// keeps using `local_auth`.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/foundation.dart'
    show debugPrint, kIsWeb, visibleForTesting;
import 'package:hive_ce/hive.dart';

import 'package:kute/services/passkey_home.dart';
import 'package:kute/services/secure/web_vault/seed_vault.dart'
    show VaultPrfMode;
import 'package:kute/services/secure/web_vault/web_vault.dart';

import 'web_biometrics_native.dart'
    if (dart.library.js_interop) 'web_biometrics_web.dart' as impl;

/// How a web biometric check ended.
enum WebBiometricResult { approved, cancelled, failed }

/// Which passkey unlocks the vault (see the file header).
enum WebBiometricMode {
  walletPasskey,
  ownCredential;

  /// The analytics value (never a credential id or key).
  String get analyticsValue =>
      this == walletPasskey ? 'wallet_passkey' : 'own_credential';

  VaultPrfMode get vaultMode => this == walletPasskey
      ? VaultPrfMode.walletPasskey
      : VaultPrfMode.ownCredential;
}

/// The PRF input of the wallet-passkey unlock (see the file header for why
/// it can never collide with a wallet salt).
abstract final class WebUnlockSalt {
  /// The namespaced constant hashed into the salt.
  static const String namespace = 'kute/web-vault-unlock/wallet-passkey/v1';

  /// 0xFF (never a byte of well-formed UTF-8), then SHA-256([namespace]).
  static final Uint8List bytes = Uint8List.fromList(
      [0xFF, ...sha256.convert(utf8.encode(namespace)).bytes]);
}

abstract final class WebBiometrics {
  static const String _box = 'settings';
  static const String _key = 'webBiometricCredentialId';

  /// The legacy Kute home's pin (PasskeyHomeService `credentialIdKey`): an
  /// ordinary key on the web, readable while the vault is locked
  /// (vault_keys.dart, `passkey_*`). Hex.
  @visibleForTesting
  static const String kutePinKey = 'passkey_kute1_credential_id';

  /// Kute Money's home pin, as [kutePinKey].
  @visibleForTesting
  static const String kuteMoneyPinKey = 'passkey_kute2_credential_id';

  /// The Kute homes a wallet passkey may live on, in the order one is
  /// chosen for a NEW enrolment.
  static const List<PasskeyHome> _walletHomes = [
    PasskeyHome.kuteMoney,
    PasskeyHome.kute,
  ];

  /// The pin key of [home] (a Kute home).
  @visibleForTesting
  static String pinKeyFor(PasskeyHome home) =>
      home == PasskeyHome.kuteMoney ? kuteMoneyPinKey : kutePinKey;

  static bool _available = false;
  static String? _credentialId;

  /// Each Kute home's wallet passkey credential id (base64url), when this
  /// browser holds a passkey wallet of that home and its pin. Refreshed at
  /// boot and before every wallet-passkey check.
  static Map<PasskeyHome, String> _walletCredentials = const {};

  /// The wallet passkey a NEW enrolment uses: Kute Money's, else the
  /// legacy home's.
  static String? get _walletCredential {
    for (final home in _walletHomes) {
      final id = _walletCredentials[home];
      if (id != null) return id;
    }
    return null;
  }

  /// The Kute home whose wallet passkey is [id], or null.
  static PasskeyHome? _homeOfWalletCredential(String? id) {
    if (id == null) return null;
    for (final home in _walletHomes) {
      if (_walletCredentials[home] == id) return home;
    }
    return null;
  }

  /// Kute-home passkey wallets on this browser when the page loaded.
  static int _kuteWalletsAtBoot = 0;

  /// Tests: the authenticator, each home's wallet pin and the two
  /// ceremonies.
  @visibleForTesting
  static bool? debugAvailable;
  @visibleForTesting
  static Future<String?> Function(PasskeyHome home)? debugKutePinHex;
  @visibleForTesting
  static Future<({bool? verified, Uint8List? prf})> Function(
      String id, Uint8List input, String? rpId)? debugAssertion;
  @visibleForTesting
  static Future<({String id, Uint8List? prf, bool prfEnabled})?> Function(
      Uint8List input)? debugCreate;

  @visibleForTesting
  static void debugReset() {
    _available = false;
    _credentialId = null;
    _walletCredentials = const {};
    _kuteWalletsAtBoot = 0;
    debugAvailable = null;
    debugKutePinHex = null;
    debugAssertion = null;
    debugCreate = null;
  }

  /// A secure context with a user-verifying platform authenticator, as
  /// checked by [prime]. Always false on native.
  static bool get available => debugAvailable ?? _available;

  /// The mode of this browser's enrolment, or null when none.
  static WebBiometricMode? get mode {
    final m = WebVault.instance?.vault.prfMode;
    if (m == null) return null;
    return m == VaultPrfMode.walletPasskey
        ? WebBiometricMode.walletPasskey
        : WebBiometricMode.ownCredential;
  }

  /// A PRF credential was enrolled on this browser and the vault holds its
  /// wrapped key: the web counterpart of "biometrics enrolled". An older
  /// credential without PRF is not enrolled; the PIN is asked instead. A
  /// wallet-passkey enrolment counts only while that wallet passkey is
  /// still this browser's.
  static bool get enrolled {
    final id = _credentialId;
    if (!available || id == null) return false;
    if (WebVault.instance?.vault.prfInputFor(id) == null) return false;
    return mode != WebBiometricMode.walletPasskey ||
        _homeOfWalletCredential(id) != null;
  }

  /// Whether enrolment can use a wallet's own passkey (no credential
  /// created): a Kute-home passkey wallet with a known credential here.
  /// Checked against the wallets on this browser NOW, not only at the last
  /// [refreshWalletPasskey]: a passkey wallet removed since then (a browser
  /// left with 12-word wallets only) no longer counts, so the unlock offer
  /// is never shown for a passkey that is gone (founder, 2 December 2026,
  /// after a 12-word restore in Chrome: "touch id does not work when
  /// recovering from seed words, so just use pin, dont ask").
  static bool get walletPasskeyReady => _walletHomes.any(
      (home) => _walletCredentials[home] != null && _kuteWalletCount(home) > 0);

  /// The mode the next [begin] enrols in.
  static WebBiometricMode get nextMode => walletPasskeyReady
      ? WebBiometricMode.walletPasskey
      : WebBiometricMode.ownCredential;

  /// Boot: checks the authenticator once, loads the stored credential id
  /// and the wallet passkey, and drops a wallet-passkey enrolment whose
  /// passkey is no longer this browser's. No-op on native.
  static Future<void> prime() async {
    if (!kIsWeb) return;
    try {
      _available = await impl.platformAuthenticatorAvailable()
          .timeout(const Duration(seconds: 3), onTimeout: () => false);
      final box = await Hive.openBox(_box);
      final stored = box.get(_key);
      _credentialId = stored is String && stored.isNotEmpty ? stored : null;
    } catch (_) {
      _available = false;
    }
    _kuteWalletsAtBoot = _kuteWalletCount();
    await reconcile();
  }

  /// Re-reads the wallet passkey and turns a stale wallet-passkey
  /// enrolment off (the PIN stays the way in). Safe to call any time. A
  /// read that FAILED changes nothing (a transient storage error must not
  /// switch biometrics off); false then.
  static Future<bool> reconcile() async {
    if (!await refreshWalletPasskey()) return false;
    if (_credentialId != null &&
        mode == WebBiometricMode.walletPasskey &&
        _homeOfWalletCredential(_credentialId) == null) {
      await forget();
    }
    return true;
  }

  /// Loads [_walletCredentials]: each Kute home's pinned credential, only
  /// while a passkey wallet of that home (`kute-2`, `kute-1`) is on this
  /// browser. False, with [_walletCredentials] left as it was, when a read
  /// threw. Call it before choosing a mode ([nextMode], [begin]): a wallet
  /// made earlier in this page load must be seen, or a second passkey
  /// would be created.
  static Future<bool> refreshWalletPasskey() async {
    final next = <PasskeyHome, String>{};
    try {
      for (final home in _walletHomes) {
        if (_kuteWalletCount(home) == 0) continue;
        final hex = await (debugKutePinHex ??
            (PasskeyHome h) async => WebVault.instance
                ?.read(key: pinKeyFor(h), options: const {}))(home);
        if (hex != null && hex.isNotEmpty && hex.length.isEven) {
          next[home] = encodeCredentialId(_hexToBytes(hex));
        }
      }
    } catch (_) {
      return false;
    }
    _walletCredentials = Map.unmodifiable(next);
    return true;
  }

  /// Passkey wallets of [home] on this browser; every Kute home's when
  /// null.
  static int _kuteWalletCount([PasskeyHome? home]) {
    if (!Hive.isBoxOpen(_box)) return 0;
    final raw = Hive.box(_box).get('wallets');
    if (raw is! List) return 0;
    final markers = home == null
        ? {PasskeyHomes.markerKute, PasskeyHomes.markerKuteMoney}
        : {PasskeyHomes.markerFor(home)};
    return raw
        .where((w) =>
            w is Map &&
            w['isPasskey'] == true &&
            markers.contains(w['passkeyProvider']))
        .length;
  }

  /// A Kute-home passkey wallet was created or restored since the page
  /// loaded: its owner has just been through the passkey sheets, so the
  /// unlock offer waits for a later load.
  static bool get kuteWalletAddedThisLoad =>
      _kuteWalletCount() > _kuteWalletsAtBoot;

  @visibleForTesting
  static set debugKuteWalletsAtBoot(int value) => _kuteWalletsAtBoot = value;

  /// Base64url without padding, the form the WebAuthn layer uses.
  @visibleForTesting
  static String encodeCredentialId(Uint8List bytes) =>
      base64Url.encode(bytes).replaceAll('=', '');

  static Uint8List _hexToBytes(String hex) {
    final out = Uint8List(hex.length ~/ 2);
    for (var i = 0; i < out.length; i++) {
      out[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
    }
    return out;
  }

  static Future<({bool? verified, Uint8List? prf})> _assert(
          String id, Uint8List input, String? rpId) =>
      debugAssertion != null
          ? debugAssertion!(id, input, rpId)
          : impl.getPlatformAssertion(id, input, rpId: rpId);

  /// Turns it on: [begin] then [commit]. Needs an unlocked vault. False
  /// when unavailable, cancelled, refused or without PRF; nothing is
  /// stored then.
  static Future<bool> enrol() async {
    final pending = await begin();
    return pending != null && await commit(pending);
  }

  /// The platform-check half of [enrol], storing nothing. Call it straight
  /// from the user's tap: Safari runs a WebAuthn ceremony only while the
  /// page still has the tap's user activation, which is long gone after a
  /// PIN step-up (the PIN's own key derivation takes seconds).
  ///
  /// In [nextMode]: with a wallet passkey, ONE `get` on it (no create);
  /// otherwise this browser's own credential is CREATED (the user passes
  /// the platform check once, twice when the browser returns PRF only on
  /// an assertion). [allowCreate] false refuses the second (null). Null
  /// when unavailable, cancelled, refused or without PRF.
  static Future<WebBiometricEnrolment?> begin({bool allowCreate = true}) async {
    final web = WebVault.instance;
    if (!available || web == null || !web.vault.isOpen) return null;
    // A wallet made earlier in this page load counts (no second passkey).
    // The read is in-memory (the plain store), so the tap's activation
    // survives it.
    await refreshWalletPasskey();
    final walletId = _walletCredential;
    final walletHome = _homeOfWalletCredential(walletId);
    if (walletId != null && walletHome != null) {
      final input = Uint8List.fromList(WebUnlockSalt.bytes);
      // The RP of the wallet's own home: kutemoney.com or kutewallet.com.
      final assertion =
          await _assert(walletId, input, PasskeyHomes.rpIdFor(walletHome));
      final output = assertion.verified == true ? assertion.prf : null;
      if (output == null) return null;
      return WebBiometricEnrolment._(
          walletId, input, output, WebBiometricMode.walletPasskey);
    }
    if (!allowCreate) return null;
    final input = web.vault.crypto.randomBytes(32);
    final created = await (debugCreate ?? impl.createPlatformCredential)(input);
    if (created == null) return null;
    var output = created.prf;
    if (output == null && created.prfEnabled) {
      final assertion = await _assert(created.id, input, null);
      if (assertion.verified == true) output = assertion.prf;
    }
    if (output == null) {
      debugPrint('Web biometrics: no PRF from this authenticator; the PIN '
          'stays the only unlock.');
      return null;
    }
    return WebBiometricEnrolment._(
        created.id, input, output, WebBiometricMode.ownCredential);
  }

  /// The storing half of [enrol], once the change is approved: wraps the
  /// open vault's key under [pending]'s PRF output in its mode and keeps
  /// the credential id. Always clears [pending]'s secret.
  static Future<bool> commit(WebBiometricEnrolment pending) async {
    final web = WebVault.instance;
    try {
      if (web == null || !web.vault.isOpen || pending._output.isEmpty) {
        return false;
      }
      await web.vault.enrolPrf(pending.id, pending._input, pending._output,
          mode: pending.mode.vaultMode);
      final box = await Hive.openBox(_box);
      await box.put(_key, pending.id);
      await box.delete(_failuresKey);
    } catch (_) {
      return false;
    } finally {
      pending.discard();
    }
    _credentialId = pending.id;
    return true;
  }

  /// One platform check against the stored credential, evaluating PRF.
  /// Approved only when the browser returned a user-verified assertion for
  /// it AND its PRF output opened the vault (a step-up re-opens the same
  /// key, so it proves the same thing). A wallet-passkey enrolment whose
  /// passkey left this browser is dropped first ([reconcile]): failed,
  /// and the PIN is asked.
  ///
  /// WALLET PASSKEY: the PRF input is ALWAYS [WebUnlockSalt.bytes], from
  /// code: a stored input that differs (an edited vault record could
  /// otherwise make the wallet passkey evaluate a seed salt) refuses, to
  /// the PIN. After [walletFailureLimit] failed (not cancelled) checks in a
  /// row (the passkey was deleted from the authenticator, say) the
  /// enrolment is dropped, so the lock screen stops raising a sheet that
  /// cannot succeed. A wallet-passkey read that throws fails this check
  /// only. OWN CREDENTIAL: refused when its id is the wallet passkey's.
  static Future<WebBiometricResult> verify() async {
    final walletMode = mode == WebBiometricMode.walletPasskey;
    if (walletMode && !await reconcile()) return WebBiometricResult.failed;
    final id = _credentialId;
    final web = WebVault.instance;
    final stored = id == null ? null : web?.vault.prfInputFor(id);
    if (!available || id == null || web == null || stored == null) {
      return WebBiometricResult.failed;
    }
    final Uint8List input;
    final walletHome = _homeOfWalletCredential(id);
    if (walletMode) {
      if (!_sameBytes(stored, WebUnlockSalt.bytes) || walletHome == null) {
        return WebBiometricResult.failed;
      }
      input = Uint8List.fromList(WebUnlockSalt.bytes);
    } else {
      if (walletHome != null) return WebBiometricResult.failed;
      input = stored;
    }
    // Wallet passkey: the RP of the home its credential belongs to, never
    // a fixed RP id. Own credential: the page's own host.
    final rpId = walletMode ? PasskeyHomes.rpIdFor(walletHome!) : null;
    final assertion = await _assert(id, input, rpId);
    if (assertion.verified == null) return WebBiometricResult.cancelled;
    final output = assertion.prf;
    WebBiometricResult result;
    if (assertion.verified != true || output == null) {
      result = WebBiometricResult.failed;
    } else {
      try {
        result = await web.vault.unlockWithPrf(id, output)
            ? WebBiometricResult.approved
            : WebBiometricResult.failed;
      } finally {
        output.fillRange(0, output.length, 0);
      }
    }
    if (walletMode) await _countWalletResult(result);
    return result;
  }

  /// Failed wallet-passkey checks in a row before the enrolment is dropped.
  static const int walletFailureLimit = 3;
  static const String _failuresKey = 'webBiometricWalletFailures';

  /// Counts failed wallet-passkey checks in a row (kept across page loads:
  /// a deleted passkey fails once per load), resets on approval, and
  /// forgets the enrolment at [walletFailureLimit].
  static Future<void> _countWalletResult(WebBiometricResult result) async {
    try {
      final box = await Hive.openBox(_box);
      if (result == WebBiometricResult.approved) {
        await box.delete(_failuresKey);
        return;
      }
      final raw = box.get(_failuresKey);
      final failures = (raw is int ? raw : 0) + 1;
      if (failures >= walletFailureLimit) {
        await forget();
      } else {
        await box.put(_failuresKey, failures);
      }
    } catch (_) {/* the PIN is asked either way */}
  }

  static bool _sameBytes(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Biometric unlock turned off: drops the stored credential id and the
  /// vault's PRF-wrapped key. A credential stays in the browser's
  /// authenticator, unused (the wallet passkey keeps its wallet).
  static Future<void> forget() async {
    _credentialId = null;
    try {
      await WebVault.instance?.vault.removePrf();
    } catch (_) {}
    try {
      final box = await Hive.openBox(_box);
      await box.delete(_key);
      await box.delete(_failuresKey);
    } catch (_) {}
  }
}

/// A check run by [WebBiometrics.begin] and not yet stored: the credential
/// id, its PRF input, the mode and, in memory only, its PRF output.
class WebBiometricEnrolment {
  WebBiometricEnrolment._(this.id, this._input, this._output, this.mode);

  final String id;
  final Uint8List _input;
  Uint8List _output;
  final WebBiometricMode mode;

  /// Drops the PRF output (zeroed). A created credential stays in the
  /// browser's authenticator, unused, as after [WebBiometrics.forget].
  void discard() {
    _output.fillRange(0, _output.length, 0);
    _output = Uint8List(0);
  }
}
