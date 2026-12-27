// lib/helpers/passkey_account_name.dart
//
// What to call the thing holding the user's passkey, on this platform.
//
// A passkey is not kept by Kute. On iOS it lives in iCloud Keychain,
// which belongs to the Apple account; on Android it goes to Google
// Password Manager, which is built into Play Services and is the
// default credential provider on every certified device. Naming the
// account is the difference between a person knowing where to look and
// being told to keep access to "your device's passkey provider", which
// names nothing they have ever seen.
//
// Android since 14 lets another installed provider take the passkey
// instead, and nothing here can detect or force that. Google is the
// default and covers the great majority, which is the deliberate call:
// say the common case plainly rather than say something vague that is
// technically true for everyone and useful to no one.


import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/browser_agent.dart';
import 'package:kute/platform/platform_caps.dart';

/// Who keeps the passkey here: Apple (iCloud Keychain / Apple Passwords),
/// Google (Google Password Manager) or, in a browser that is neither,
/// nobody the app can name.
enum PasskeyKeeper { apple, google, other }

/// The phones: iOS is Apple, Android is Google, as before. The web follows
/// the browser and its system, since the page's platform says nothing
/// about who stores the passkey: Chrome (any system but iOS) and Android
/// save to Google Password Manager; Safari, and every browser on an
/// iPhone or iPad (they all use the system's passkeys), save to Apple's;
/// anything else (Firefox or Edge off Apple systems) is [other].
PasskeyKeeper passkeyKeeper(
    {bool? web, String? userAgent, bool? ios}) {
  if (!(web ?? kIsWeb)) {
    return (ios ?? PlatformOs.isIOS) ? PasskeyKeeper.apple : PasskeyKeeper.google;
  }
  final ua = (userAgent ?? browserUserAgent() ?? '').toLowerCase();
  final appleMobile = ua.contains('iphone') ||
      ua.contains('ipad') ||
      ua.contains('ipod');
  if (appleMobile) return PasskeyKeeper.apple;
  if (ua.contains('android')) return PasskeyKeeper.google;
  final edge = ua.contains('edg/');
  final chrome = !edge &&
      (ua.contains('chrome/') || ua.contains('chromium/') || ua.contains('crios/'));
  if (chrome) return PasskeyKeeper.google;
  final mac = ua.contains('macintosh') || ua.contains('mac os x');
  // Edge on a Mac also says "Safari/" in its user agent; it is not Safari.
  if (mac && !edge && ua.contains('safari/')) return PasskeyKeeper.apple;
  return PasskeyKeeper.other;
}

/// "Apple account" or "Google account", already localized. The phones
/// only: the web's copy names no account ([passkeyChoiceFooterText],
/// [restoreUsePasskeyText]).
String passkeyAccountName(BuildContext context) =>
    passkeyKeeper() == PasskeyKeeper.apple
        ? context.l10n.passkeyChoiceAppleAccount
        : context.l10n.passkeyChoiceGoogleAccount;

/// "Works with Apple Passwords" / "Works with Google Password Manager",
/// or null where the keeper cannot be named.
/// The phones keep the line as it was (the framework's target platform).
///
/// The web (founder, 2 December 2026, on Chrome on a Mac being told "Works
/// with Google Password Manager": "isn't it stored in my mac?"): only where
/// the browser saves passkeys exactly as the phone it runs on does, so the
/// line is as true as it is in the app: any browser on an iPhone or iPad
/// and Safari on a Mac (Apple Passwords), any browser on Android (Google
/// Password Manager). Chrome, Edge and Firefox on a computer may save the
/// passkey in Google Password Manager, Apple Passwords, another manager or
/// only in that browser, and the page cannot tell which: no line there.
String? passkeyWorksWith(BuildContext context,
    {bool? web, String? userAgent}) {
  final PasskeyKeeper keeper;
  if (web ?? kIsWeb) {
    final ua = (userAgent ?? browserUserAgent() ?? '').toLowerCase();
    final known = passkeyKeeper(web: true, userAgent: ua);
    // Google is named only on Android; Apple only on an Apple system's
    // own store (iPhone / iPad browsers, Safari on a Mac).
    keeper = known == PasskeyKeeper.apple ||
            (known == PasskeyKeeper.google && ua.contains('android'))
        ? known
        : PasskeyKeeper.other;
  } else {
    keeper = defaultTargetPlatform == TargetPlatform.iOS
        ? PasskeyKeeper.apple
        : PasskeyKeeper.google;
  }
  return switch (keeper) {
    PasskeyKeeper.apple => context.l10n.passkeyChoiceWorksWithApple,
    PasskeyKeeper.google => context.l10n.passkeyChoiceWorksWithGoogle,
    PasskeyKeeper.other => null,
  };
}

/// The passkey screen's footer (passkey_choice.dart). The phones name the
/// account that keeps the passkey ([passkeyAccountName]) and a new phone,
/// both true there. The web names neither: a browser on a computer may
/// save the passkey in any password manager or only in itself, and the
/// person may be on a computer, not a phone.
String passkeyChoiceFooterText(BuildContext context, {bool? web}) =>
    (web ?? kIsWeb)
        ? context.l10n.passkeyChoiceFooterWeb
        : context.l10n.passkeyChoiceFooter(passkeyAccountName(context));

/// The restore screen's passkey button (restore_secrets_screen.dart): the
/// account on the phones, the passkey itself on the web (same reason as
/// [passkeyChoiceFooterText]).
String restoreUsePasskeyText(BuildContext context, {bool? web}) =>
    (web ?? kIsWeb)
        ? context.l10n.restoreUsePasskeyWeb
        : context.l10n.restoreUsePasskey(passkeyAccountName(context));

/// The restore screen's passkey failure, worded as [restoreUsePasskeyText].
String restorePasskeyFailedText(BuildContext context, {bool? web}) =>
    (web ?? kIsWeb)
        ? context.l10n.restorePasskeyFailedWeb
        : context.l10n.restorePasskeyFailed(passkeyAccountName(context));

/// Web: the system's own name for the unlock method where the app has one
/// (Face ID on an iPhone or iPad, Touch ID on a Mac), else null.
String? webBiometricMethodName(BuildContext context, {String? userAgent}) {
  if (!kIsWeb && userAgent == null) return null;
  final ua = (userAgent ?? browserUserAgent() ?? '').toLowerCase();
  if (ua.contains('iphone') || ua.contains('ipad') || ua.contains('ipod')) {
    return context.l10n.biometricFaceId;
  }
  if (ua.contains('macintosh') || ua.contains('mac os x')) {
    return context.l10n.biometricTouchId;
  }
  return null;
}

/// The device's own name for the way it unlocks a passkey, the one term
/// the creation screen (passkey_choice.dart) and the login screen
/// (recover_choice.dart) say: Face ID or Touch ID on an Apple browser
/// ([webBiometricMethodName]) or iPhone, fingerprint or face unlock on
/// Android ([hasFace] / [hasFingerprint] from local_auth; unknown: Face
/// ID on iOS, fingerprint elsewhere). Never "biometrics" or "passkey".
String unlockMethodName(BuildContext context,
    {bool hasFace = false, bool hasFingerprint = false}) {
  final l10n = context.l10n;
  final web = webBiometricMethodName(context);
  if (web != null) return web;
  if (PlatformOs.isIOS) {
    return hasFace || !hasFingerprint
        ? l10n.biometricFaceId
        : l10n.biometricTouchId;
  }
  return hasFace && !hasFingerprint
      ? l10n.biometricFaceUnlock
      : l10n.biometricFingerprint;
}
