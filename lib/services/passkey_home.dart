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
///   * `'kute-1'`     → the Breez SDK `PasskeyClient` on Kute's own RP
///                      `kutewallet.com` (rpName "Kute"). New wallets.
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

/// How a web page on a given host may reach Kute's RP (`kutewallet.com`).
enum WebPasskeyAccess {
  /// Not at all: localhost, any other host. Passkey wallets are not
  /// offered; the 12-word wallet is.
  none,

  /// The host is the RP id or under it (WebAuthn's registrable-suffix
  /// rule): every browser with passkeys can run the ceremonies.
  sameSite,

  /// The host is another site the RP lists in
  /// `https://kutewallet.com/.well-known/webauthn` (Related Origin
  /// Requests): only a browser that says it supports them
  /// (`getClientCapabilities().relatedOrigins === true`) can.
  relatedOrigin,
}

/// A Relying Party the SDK's `PasskeyClient` derives wallets on.
enum PasskeyHome {
  /// Breez's shared RP, `keys.breez.technology`.
  breez,

  /// Kute's own RP, `kutewallet.com`.
  kute;

  /// The value analytics carry (`passkey_home`): `breez` or `kute`.
  String get analyticsValue => name;
}

/// How a passkey wallet's seed is resolved, from its marker.
enum PasskeyRoute {
  /// Pre-2.x wallet: `PasskeyService.getLegacySeed` only.
  legacy,

  /// SDK `PasskeyClient` on [PasskeyHome.breez].
  breez,

  /// SDK `PasskeyClient` on [PasskeyHome.kute].
  kute,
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

  /// Marker of wallets on Kute's own RP through the SDK. Persisted on every
  /// such wallet: never rename.
  static const String markerKute = 'kute-1';

  /// Breez's shared RP (the SDK's default when no rpId is given).
  static const String breezRpId = 'keys.breez.technology';

  /// Kute's own RP. The web app lives on a subdomain of it
  /// (app.kutewallet.com) and on a related origin (app.kutemoney.com).
  static const String kuteRpId = 'kutewallet.com';

  /// The RP name the OS passkey sheets show for Kute's RP.
  static const String kuteRpName = 'Kute';

  /// The route for a wallet's [marker]. Throws [UnknownPasskeyProvider]
  /// for any marker other than null, [markerBreez] and [markerKute].
  static PasskeyRoute routeFor(String? marker) {
    switch (marker) {
      case null:
        return PasskeyRoute.legacy;
      case markerBreez:
        return PasskeyRoute.breez;
      case markerKute:
        return PasskeyRoute.kute;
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
      };

  /// The RP id of [home].
  static String rpIdFor(PasskeyHome home) => switch (home) {
        PasskeyHome.breez => breezRpId,
        PasskeyHome.kute => kuteRpId,
      };

  /// THE ONE ALLOWLIST of web page hosts that may use the Kute passkey
  /// home, and how (founder, 2 December 2026: the web app is also served
  /// at app.kutemoney.com; passkeys stay on the RP `kutewallet.com`). Every
  /// ceremony from any of them still passes rpId [kuteRpId].
  ///
  ///   * `kutewallet.com`, `app.kutewallet.com`: under the RP id, as always.
  ///   * `app.kutemoney.com`: a related origin, listed by the website's
  ///     `https://kutewallet.com/.well-known/webauthn`; works only in a
  ///     browser with Related Origin Requests.
  ///
  /// Nothing else, not even another subdomain of kutewallet.com: a new
  /// host is added here, on purpose, or it gets the 12-word wallet only.
  static const Map<String, WebPasskeyAccess> webPasskeyHosts = {
    kuteRpId: WebPasskeyAccess.sameSite,
    WebAddress.kutewalletHost: WebPasskeyAccess.sameSite,
    WebAddress.kutemoneyHost: WebPasskeyAccess.relatedOrigin,
  };

  /// How a page on [host] reaches Kute's RP ([webPasskeyHosts]).
  static WebPasskeyAccess webAccessFor(String host) =>
      webPasskeyHosts[host.toLowerCase()] ?? WebPasskeyAccess.none;

  /// Whether a web page on [host] is on the allowlist at all
  /// ([webPasskeyHosts]), however it reaches the RP. `localhost` and every
  /// other host answer false.
  static bool hostIsKute(String host) =>
      webAccessFor(host) != WebPasskeyAccess.none;

  /// Web only: the page's host is on [webPasskeyHosts]. False on native
  /// and on any other host (localhost included). Breez-home and legacy
  /// passkeys never work on the web: Breez's RP does not list Kute's
  /// website. On a related-origin host the browser must ALSO support
  /// related origins: ask [webPasskeyBlockReason] before offering.
  static bool get webPageOnKuteHome => kIsWeb && hostIsKute(_pageHost);

  /// Web only: the page is under the RP id ([WebPasskeyAccess.sameSite]),
  /// so the passkey choice can be offered without asking the browser
  /// anything (app.kutewallet.com: exactly as before).
  static bool get webPageSameSite =>
      kIsWeb && webAccessFor(_pageHost) == WebPasskeyAccess.sameSite;

  static String get _pageHost => WebAddress.pageHost ?? Uri.base.host;

  /// Tests: the browser's `relatedOrigins` answer.
  @visibleForTesting
  static Future<bool> Function()? debugRelatedOrigins;

  /// Why passkeys are NOT offered on a page on [host], or null when they
  /// may be: `not_kute_host` (not on [webPasskeyHosts]) or
  /// `no_related_origins` (a related-origin host in a browser that does
  /// not say it supports them; asked only there). The analytics `reason`
  /// of `passkey_unsupported_device`.
  static Future<String?> webBlockReasonFor(String host,
      {Future<bool> Function()? relatedOrigins}) async {
    switch (webAccessFor(host)) {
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
  static Future<String?> webPasskeyBlockReason() async {
    if (!kIsWeb) return null;
    return webBlockReasonFor(_pageHost);
  }

  /// The homes a fresh-install passkey restore looks in, in order: Breez
  /// first, then Kute on iOS / Android; Kute only on the web.
  static List<PasskeyHome> restoreOrder({required bool web}) => web
      ? const [PasskeyHome.kute]
      : const [PasskeyHome.breez, PasskeyHome.kute];
}
