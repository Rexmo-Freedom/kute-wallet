/// Where a passkey wallet's credential lives: its WebAuthn Relying Party.
///
/// A passkey belongs to exactly one RP and can never move to another, and
/// a passkey wallet's seed comes out of the passkey (PRF), so the RP is
/// part of the wallet's identity. Every passkey wallet record carries a
/// provider marker (`WalletConfig.passkeyProvider`) that names its home:
///
///   * `null`         → LEGACY (pre-2.x) wallet on the Breez RP, derived
///                      through the app's own `PasskeyPrfService`
///                      (`PasskeyService.getLegacySeed`), never the SDK.
///   * `'breez-0.17'` → the Breez SDK `PasskeyClient` on Breez's shared RP
///                      `keys.breez.technology`. Every wallet created
///                      before Kute had its own RP. Stays there forever.
///   * `'kute-1'`     → the Breez SDK `PasskeyClient` on Kute's first own
///                      RP `kutewallet.com` (rpName "Kute"). Wallets made
///                      from 26 November to 2 December 2026 (the web app
///                      and dev builds). A LEGACY home now: it keeps
///                      opening its wallets forever, nothing new is ever
///                      created there, and no automatic lookup asks it.
///   * `'kute-2'`     → the Breez SDK `PasskeyClient` on Kute Money's RP
///                      `kutemoney.com` (rpName "Kute Money"). Every new
///                      passkey wallet, on iOS, Android and the web
///                      (founder, 2 December 2026: "lets use passkeys for
///                      kutemoney.com").
///
/// A marker never changes RP: `'kute-1'` keeps meaning `kutewallet.com`,
/// because the passkey of such a wallet lives there and derives its seed
/// nowhere else.
///
/// Any other marker FAILS CLOSED ([UnknownPasskeyProvider]): a wallet whose
/// home is not known must never be derived on some default RP, which would
/// produce a different (empty) wallet.
///
/// This file is the one mapping from marker to home and RP id.
library;

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;

import 'package:kute/platform/webauthn_immediate.dart';
import 'package:kute/services/web_address.dart';

/// How a web page on a given host may reach one of Kute's RPs.
enum WebPasskeyAccess {
  /// Not at all: localhost, any other host. Passkey wallets are not
  /// offered; the 12-word wallet is.
  none,

  /// The host is the RP id or under it (WebAuthn's registrable-suffix
  /// rule): every browser with passkeys can run the ceremonies.
  sameSite,

  /// The host is another site the RP lists in its
  /// `https://<rp id>/.well-known/webauthn` (Related Origin Requests):
  /// only a browser that says it supports them
  /// (`getClientCapabilities().relatedOrigins === true`) can.
  relatedOrigin,
}

/// A Relying Party the SDK's `PasskeyClient` derives wallets on.
enum PasskeyHome {
  /// Breez's shared RP, `keys.breez.technology`.
  breez,

  /// Kute's first own RP, `kutewallet.com` (marker `'kute-1'`). Legacy:
  /// opens its wallets, never creates.
  kute,

  /// Kute Money's RP, `kutemoney.com` (marker `'kute-2'`). Every new
  /// passkey wallet.
  kuteMoney;

  /// The value analytics carry (`passkey_home`): `breez`, `kute` (the
  /// `kutewallet.com` home, as always) or `kutemoney`.
  String get analyticsValue => switch (this) {
        PasskeyHome.breez => 'breez',
        PasskeyHome.kute => 'kute',
        PasskeyHome.kuteMoney => 'kutemoney',
      };

  /// One of Kute's own RPs (not Breez's shared one).
  bool get isKute => this != PasskeyHome.breez;
}

/// How a passkey wallet's seed is resolved, from its marker.
enum PasskeyRoute {
  /// Pre-2.x wallet: `PasskeyService.getLegacySeed` only.
  legacy,

  /// SDK `PasskeyClient` on [PasskeyHome.breez].
  breez,

  /// SDK `PasskeyClient` on [PasskeyHome.kute].
  kute,

  /// SDK `PasskeyClient` on [PasskeyHome.kuteMoney].
  kuteMoney;

  /// On one of Kute's own RPs: the wallet carries its own label and
  /// derives on that home's service, never on Breez's.
  bool get isKute =>
      this == PasskeyRoute.kute || this == PasskeyRoute.kuteMoney;
}

/// A wallet record carries a passkey provider marker this build does not
/// know. Thrown instead of guessing a home.
class UnknownPasskeyProvider implements Exception {
  const UnknownPasskeyProvider(this.marker);

  /// The marker as stored (a short constant, never secret).
  final String marker;

  @override
  String toString() => 'UnknownPasskeyProvider($marker)';
}

abstract final class PasskeyHomes {
  /// Marker of wallets on the Breez RP through the SDK. HISTORICAL literal
  /// (minted on SDK 0.17.1), persisted on every such wallet: never rename.
  static const String markerBreez = 'breez-0.17';

  /// Marker of wallets on Kute's first own RP (`kutewallet.com`) through
  /// the SDK. Persisted on every such wallet: never rename, never repoint.
  static const String markerKute = 'kute-1';

  /// Marker of wallets on Kute Money's RP (`kutemoney.com`) through the
  /// SDK. Persisted on every such wallet: never rename, never repoint.
  static const String markerKuteMoney = 'kute-2';

  /// Breez's shared RP (the SDK's default when no rpId is given).
  static const String breezRpId = 'keys.breez.technology';

  /// Kute's first own RP (legacy home). The old web address
  /// (app.kutewallet.com) is under it; app.kutemoney.com reaches it only as
  /// a related origin.
  static const String kuteRpId = 'kutewallet.com';

  /// The RP name the OS passkey sheets show for [kuteRpId].
  static const String kuteRpName = 'Kute';

  /// Kute Money's RP, the home of every new passkey wallet. The web app's
  /// address (app.kutemoney.com) is under it.
  static const String kuteMoneyRpId = 'kutemoney.com';

  /// The RP name the OS passkey sheets show for [kuteMoneyRpId].
  static const String kuteMoneyRpName = 'Kute Money';

  /// The home every NEW passkey wallet is created on (iOS / Android, with
  /// Breez's as the fallback only while the platform refuses this RP
  /// before any credential exists; the web has no fallback).
  static const PasskeyHome newWalletHome = PasskeyHome.kuteMoney;

  /// The route for a wallet's [marker]. Throws [UnknownPasskeyProvider]
  /// for any marker other than null, [markerBreez], [markerKute] and
  /// [markerKuteMoney].
  static PasskeyRoute routeFor(String? marker) {
    switch (marker) {
      case null:
        return PasskeyRoute.legacy;
      case markerBreez:
        return PasskeyRoute.breez;
      case markerKute:
        return PasskeyRoute.kute;
      case markerKuteMoney:
        return PasskeyRoute.kuteMoney;
      default:
        throw UnknownPasskeyProvider(marker);
    }
  }

  /// The SDK home of a wallet's [marker]. Legacy (`null`) wallets have no
  /// SDK home (they derive through `getLegacySeed`), so null throws too,
  /// as does an unknown marker.
  static PasskeyHome homeForMarker(String? marker) {
    switch (routeFor(marker)) {
      case PasskeyRoute.breez:
        return PasskeyHome.breez;
      case PasskeyRoute.kute:
        return PasskeyHome.kute;
      case PasskeyRoute.kuteMoney:
        return PasskeyHome.kuteMoney;
      case PasskeyRoute.legacy:
        throw ArgumentError.value(
            marker,
            'marker',
            'A legacy passkey wallet has no SDK home; it derives via '
                'PasskeyService.getLegacySeed.');
    }
  }

  /// The marker a wallet created or restored on [home] is stamped with.
  static String markerFor(PasskeyHome home) => switch (home) {
        PasskeyHome.breez => markerBreez,
        PasskeyHome.kute => markerKute,
        PasskeyHome.kuteMoney => markerKuteMoney,
      };

  /// The RP id of [home].
  static String rpIdFor(PasskeyHome home) => switch (home) {
        PasskeyHome.breez => breezRpId,
        PasskeyHome.kute => kuteRpId,
        PasskeyHome.kuteMoney => kuteMoneyRpId,
      };

  /// The RP name of [home]; null for Breez's (the SDK's own default).
  static String? rpNameFor(PasskeyHome home) => switch (home) {
        PasskeyHome.breez => null,
        PasskeyHome.kute => kuteRpName,
        PasskeyHome.kuteMoney => kuteMoneyRpName,
      };

  /// THE ONE ALLOWLIST of web page hosts that may use the Kute Money
  /// passkey home ([PasskeyHome.kuteMoney], the home of every new wallet),
  /// and how (founder, 2 December 2026: "lets use passkeys for
  /// kutemoney.com"). Every ceremony from any of them passes rpId
  /// [kuteMoneyRpId]; a page may use an RP only when its host is that RP
  /// id or under it (WebAuthn's registrable-suffix rule), so only hosts
  /// under kutemoney.com are listed.
  ///
  ///   * `kutemoney.com`, `app.kutemoney.com`: under the RP id.
  ///
  /// Nothing else, not even another subdomain of kutemoney.com, and not
  /// app.kutewallet.com (kutemoney.com lists no related origins): a new
  /// host is added here, on purpose, or it gets the 12-word wallet only.
  /// localhost and every other host: none, as always.
  static const Map<String, WebPasskeyAccess> webPasskeyHosts = {
    kuteMoneyRpId: WebPasskeyAccess.sameSite,
    WebAddress.kutemoneyHost: WebPasskeyAccess.sameSite,
  };

  /// The hosts that may still reach the LEGACY Kute home
  /// ([PasskeyHome.kute], RP [kuteRpId]) to open the `'kute-1'` wallets
  /// made there, and how. Never used to create; asked by no automatic
  /// lookup ("Find older wallets" only).
  ///
  ///   * `kutewallet.com`, `app.kutewallet.com`: under the RP id, as always.
  ///   * `app.kutemoney.com`: a related origin, once the website's
  ///     `https://kutewallet.com/.well-known/webauthn` lists it; works only
  ///     in a browser with Related Origin Requests.
  static const Map<String, WebPasskeyAccess> legacyKuteWebHosts = {
    kuteRpId: WebPasskeyAccess.sameSite,
    WebAddress.kutewalletHost: WebPasskeyAccess.sameSite,
    WebAddress.kutemoneyHost: WebPasskeyAccess.relatedOrigin,
  };

  /// The host allowlist of [home] (Breez's: none, its RP lists no Kute
  /// site).
  static Map<String, WebPasskeyAccess> webHostsFor(PasskeyHome home) =>
      switch (home) {
        PasskeyHome.breez => const {},
        PasskeyHome.kute => legacyKuteWebHosts,
        PasskeyHome.kuteMoney => webPasskeyHosts,
      };

  /// How a page on [host] reaches [home]'s RP (by default the home of new
  /// wallets, [webPasskeyHosts]).
  static WebPasskeyAccess webAccessFor(String host,
          {PasskeyHome home = newWalletHome}) =>
      webHostsFor(home)[host.toLowerCase()] ?? WebPasskeyAccess.none;

  /// Whether a web page on [host] is on [home]'s allowlist at all, however
  /// it reaches the RP. `localhost` and every other host answer false.
  static bool hostIsKute(String host, {PasskeyHome home = newWalletHome}) =>
      webAccessFor(host, home: home) != WebPasskeyAccess.none;

  /// Web only: the page's host is on [webPasskeyHosts] (the new-wallet
  /// home). False on native and on any other host (localhost included).
  /// Breez-home and legacy passkeys never work on the web: Breez's RP does
  /// not list Kute's website.
  static bool get webPageOnKuteHome => kIsWeb && hostIsKute(_pageHost);

  /// Web only: the page is under the new-wallet home's RP id
  /// ([WebPasskeyAccess.sameSite]), so the passkey choice can be offered
  /// without asking the browser anything.
  static bool get webPageSameSite =>
      kIsWeb && webAccessFor(_pageHost) == WebPasskeyAccess.sameSite;

  /// Web only: this page can reach [home] at all (its allowlist names the
  /// page's host). A related-origin host may still be refused by the
  /// browser: ask [webBlockReasonFor] before a ceremony is offered.
  static bool webPageReaches(PasskeyHome home) =>
      kIsWeb && hostIsKute(_pageHost, home: home);

  static String get _pageHost => WebAddress.pageHost ?? Uri.base.host;

  /// Tests: the browser's `relatedOrigins` answer.
  @visibleForTesting
  static Future<bool> Function()? debugRelatedOrigins;

  /// Why [home]'s passkeys (by default the new-wallet home's) are NOT
  /// offered on a page on [host], or null when they may be:
  /// `not_kute_host` (not on that home's allowlist) or `no_related_origins`
  /// (a related-origin host in a browser that does not say it supports
  /// them; asked only there). The analytics `reason` of
  /// `passkey_unsupported_device`.
  static Future<String?> webBlockReasonFor(String host,
      {PasskeyHome home = newWalletHome,
      Future<bool> Function()? relatedOrigins}) async {
    switch (webAccessFor(host, home: home)) {
      case WebPasskeyAccess.none:
        return 'not_kute_host';
      case WebPasskeyAccess.sameSite:
        return null;
      case WebPasskeyAccess.relatedOrigin:
        final probe =
            relatedOrigins ?? debugRelatedOrigins ?? webauthnRelatedOrigins;
        bool ok;
        try {
          ok = await probe();
        } catch (_) {
          ok = false;
        }
        return ok ? null : 'no_related_origins';
    }
  }

  /// [webBlockReasonFor] this page's host. Null on native.
  static Future<String?> webPasskeyBlockReason(
      {PasskeyHome home = newWalletHome}) async {
    if (!kIsWeb) return null;
    return webBlockReasonFor(_pageHost, home: home);
  }

  /// The homes a fresh-install passkey restore looks in, in order (founder,
  /// 2 December 2026: "keep like checking breez first and then kutemoney.
  /// breez has live users"): Breez first, then Kute Money on iOS /
  /// Android; Kute Money only on the web (Breez's RP lists no Kute site).
  /// The phones' first-open check (`PasskeyStartCheck.order`) asks in the
  /// same order. The legacy `kutewallet.com` home is never asked here.
  static List<PasskeyHome> restoreOrder({required bool web}) => web
      ? const [PasskeyHome.kuteMoney]
      : const [PasskeyHome.breez, PasskeyHome.kuteMoney];
}
