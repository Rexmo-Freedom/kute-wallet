// lib/services/web_address.dart
//
// THE WEB APP'S ADDRESS (founder, 2 December 2026): the product is Kute
// Money, and the web app, today at https://app.kutewallet.com, is ALSO
// served at https://app.kutemoney.com; later the old address moves people
// to the new one, "without breaking anything".
//
// This file is the one place that knows:
//   * the two hosts the web app is served from ([kutewalletHost],
//     [kutemoneyHost]);
//   * THE SWITCH ([kKuteMoneyIsHome]): which of them every link the app
//     writes for people to open names (share links, invite links, the
//     moved notice's link). ON since 2 December 2026 (app.kutemoney.com
//     is live and is the web app's home): every generated link says
//     app.kutemoney.com AND the moved notice shows on the old host
//     (screens/shared/web_moved_notice.dart). Turning it off again moves
//     links back to app.kutewallet.com; nothing else changes.
//
// Links of BOTH hosts parse the same way, whatever the switch says, and
// forever: every share link ever sent says app.kutewallet.com
// ([isAppLink], services/share_target.dart).
//
// What this file does NOT decide: where passkeys work. New passkey wallets
// live on Kute Money's Relying Party `kutemoney.com` (founder, 2 December
// 2026: "lets use passkeys for kutemoney.com"); the wallets made before on
// `kutewallet.com` keep that RP. Which page hosts may run each home's
// ceremonies, and how, is PasskeyHomes.webPasskeyHosts and
// PasskeyHomes.legacyKuteWebHosts (services/passkey_home.dart), built from
// the host names here. The backend stays at backend.kutewallet.com.

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;

/// THE SWITCH. false: every link the app writes says app.kutewallet.com
/// and no moved notice is shown. true (since 2 December 2026): every link
/// says app.kutemoney.com, and a browser holding a wallet on
/// app.kutewallet.com is told, once per page load, that Kute Money has
/// moved (the app itself never redirects).
const bool kKuteMoneyIsHome = true;

abstract final class WebAddress {
  /// The web app's first host (same site with the legacy passkey RP
  /// `kutewallet.com`; new passkey wallets cannot be made there).
  static const String kutewalletHost = 'app.kutewallet.com';

  /// The web app's home (same site with Kute Money's passkey RP
  /// `kutemoney.com`; the legacy RP needs related origins there).
  static const String kutemoneyHost = 'app.kutemoney.com';

  /// Every host the web app is served from; links on any of them parse.
  static const List<String> appHosts = [kutewalletHost, kutemoneyHost];

  /// Tests: the switch, and the page's host.
  @visibleForTesting
  static bool? debugKuteMoneyIsHome;
  @visibleForTesting
  static String? debugPageHost;

  @visibleForTesting
  static void debugReset() {
    debugKuteMoneyIsHome = null;
    debugPageHost = null;
  }

  /// [kKuteMoneyIsHome] (or the tests' value).
  static bool get kuteMoneyIsHome => debugKuteMoneyIsHome ?? kKuteMoneyIsHome;

  /// The host every link the app writes names, by [kuteMoneyIsHome].
  static String publicHostFor({required bool kuteMoneyIsHome}) =>
      kuteMoneyIsHome ? kutemoneyHost : kutewalletHost;

  /// The host every link the app writes names.
  static String get publicHost =>
      publicHostFor(kuteMoneyIsHome: kuteMoneyIsHome);

  /// `https://<publicHost>`.
  static String get publicOrigin => 'https://$publicHost';

  /// `https://<publicHost>/#`, the base of every hash-route link.
  static String get hashBase => '$publicOrigin/#';

  /// Whether [host] is one the web app is served from.
  static bool isAppHost(String host) => appHosts.contains(host.toLowerCase());

  /// The hash route of [link] (the part after `#`) when it is a link to
  /// the web app on ANY of its hosts (`https://<app host>/#...`), else
  /// null. Old app.kutewallet.com links parse forever.
  static String? hashRouteOf(String link) {
    final Uri uri;
    try {
      uri = Uri.parse(link.trim());
    } catch (_) {
      return null;
    }
    if (uri.scheme != 'https' || !isAppHost(uri.host)) return null;
    if (uri.hasPort && uri.port != 443) return null;
    if (uri.path.isNotEmpty && uri.path != '/') return null;
    if (!uri.hasFragment) return null;
    return uri.fragment;
  }

  /// Whether [link] is a web app link on any of its hosts.
  static bool isAppLink(String link) => hashRouteOf(link) != null;

  /// The host of the page this web build is running on (lower case), or
  /// null off the web.
  static String? get pageHost {
    final debug = debugPageHost;
    if (debug != null) return debug.toLowerCase();
    if (!kIsWeb) return null;
    return Uri.base.host.toLowerCase();
  }

  /// The page is the OLD address while the switch is on: the moved notice
  /// may be shown here. False with the switch off, on the new host, on any
  /// other host and off the web.
  static bool get onRetiredHost =>
      kuteMoneyIsHome && pageHost == kutewalletHost;
}
