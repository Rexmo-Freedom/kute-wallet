// lib/screens/shared/web_biometric_offer.dart
//
// THE WEB'S "UNLOCK WITH FACE ID" OFFER (founder, 30 November 2026: "on
// opening in web we should ask and unlock with biometrics, much better
// than PIN").
//
// Biometric unlock on the web (web_biometrics.dart) could only be turned
// on from Settings, so a wallet opened in a browser asked for the PIN at
// every opening unless its owner went looking for the switch. Now the
// first time an unlocked session reaches the tabs on a browser that has a
// platform authenticator and no enrolled credential, one sheet asks:
// "Unlock with Face ID", Use Face ID or Later.
//
//   * Use runs the platform check straight from the tap (Safari needs the
//     tap's user activation) and wraps the open vault's key under it, as
//     the Settings switch does. No second PIN: the sheet only shows on a
//     session whose vault is open, moments after it was opened with the
//     PIN (a session opened with biometrics is enrolled, so never asked).
//   * From then on the lock screens prompt biometrics first on entry
//     (open_pin.dart, lock_overlay.dart: unchanged) and the PIN stays the
//     fallback, with every PIN rule as it was.
//   * Later, a cancelled check, or an authenticator without PRF keep the
//     sheet away for 30 days in this browser (plain localStorage); the
//     Settings switch is always there.
//   * Once per page load, never over another sheet or page, never off the
//     web, and never in a load that showed the storage warning
//     (web_storage_warning.dart), which goes first.
//
// ONE PASSKEY (founder, 1 December 2026, after creating a passkey wallet in
// Safari: "why are we asking second time to allow unlock with fingerprint?
// ... should just unlock the pin or smth not create more passkeys"). The
// sheet used the creation screen's own title ("Unlock with Touch ID") and
// its Use created a SECOND passkey for the page's host. Now:
//   * it shows ONLY when the unlock can use the wallet's own passkey
//     (WebBiometrics.walletPasskeyReady: a Kute-home passkey wallet whose
//     credential this browser knows); Use is one sign-in with that passkey,
//     nothing is created. A browser with only 12-word wallets never sees
//     it (it could only work by creating a credential); the Settings switch
//     stays for them and says so before it saves one;
//   * never in the page load in which a passkey wallet was created or
//     restored (WebBiometrics.kuteWalletAddedThisLoad): its owner has just
//     been through the passkey sheets; it waits for a later load;
//   * its own words: "Open Kute with {method}" and "Use the same {method}
//     as your wallet in place of your PIN. No new passkey is created."

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/kute_state.dart';
import 'package:kute/platform/browser_signals.dart';
import 'package:kute/platform/plain_web_storage.dart';
import 'package:kute/platform/web_biometrics.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_mascot.dart';
import 'package:kute/screens/shared/web_moved_notice.dart';
import 'package:kute/screens/shared/web_storage_warning.dart';
import 'package:kute/services/secure/web_vault/web_vault.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

abstract final class WebBiometricOffer {
  /// How long Later (or a check that did not go through) keeps it away.
  static const Duration snooze = Duration(days: 30);

  /// Where that is remembered (plain, per browser).
  static const String storageKey = 'kute.web_biometric_offer.dismissed_at';

  /// Asked already since the page loaded.
  static bool _asked = false;

  /// Tests: the clock, and "a browser that can enrol" without one.
  @visibleForTesting
  static DateTime Function()? debugNow;
  @visibleForTesting
  static bool? debugCanEnrol;
  @visibleForTesting
  static Future<bool> Function()? debugEnrol;

  @visibleForTesting
  static void debugReset() {
    _asked = false;
    _checking = false;
    debugNow = null;
    debugCanEnrol = null;
    debugEnrol = null;
  }

  static DateTime _now() => (debugNow ?? DateTime.now)();

  /// A browser with a platform authenticator, no enrolment, an open vault
  /// to wrap, and a wallet passkey to unlock with (never a new credential),
  /// in a load that did not just create or restore that wallet.
  static bool get _canEnrol =>
      debugCanEnrol ??
      (WebBiometrics.available &&
          !WebBiometrics.enrolled &&
          WebBiometrics.walletPasskeyReady &&
          !WebBiometrics.kuteWalletAddedThisLoad &&
          (WebVault.instance?.vault.isOpen ?? false));

  static bool _snoozed() {
    final raw = PlainWebStorage.read(storageKey);
    final at = raw == null ? null : DateTime.tryParse(raw);
    return at != null && _now().difference(at) < snooze;
  }

  /// Whether the sheet should be shown now. Never in a page load that
  /// already showed the storage warning (web_storage_warning.dart): one
  /// offer sheet per load, that one first.
  static bool get due =>
      !_asked &&
      !WebStorageWarning.askedThisLoad &&
      !WebMovedNotice.askedThisLoad &&
      _canEnrol &&
      !_snoozed();

  /// What this browser's check is called: Face ID on an iPhone or iPad,
  /// Touch ID on a Mac, Windows Hello on Windows, a fingerprint elsewhere.
  static String methodName(AppLocalizations l10n, BrowserSignals? signals) {
    final agent = signals?.userAgent ?? '';
    return switch (signals?.platform) {
      BrowserPlatform.ios => l10n.biometricFaceId,
      BrowserPlatform.android => l10n.biometricFingerprint,
      _ when agent.contains('Macintosh') => l10n.biometricTouchId,
      _ when agent.contains('Windows') => 'Windows Hello',
      _ => l10n.biometricFingerprint,
    };
  }

  /// A [showIfDue] is re-reading the wallet passkey.
  static bool _checking = false;

  /// Shows the sheet over [context] (the root navigator's) when [due].
  /// Resolves when it closes.
  ///
  /// 12 WORDS ONLY, NO SHEET (founder, 2 December 2026: "touch id does not
  /// work when recovering from seed words, so just use pin, dont ask").
  /// The wallet passkey is re-read just before showing, so a browser whose
  /// passkey wallet left in this load (12-word, seed or hardware wallets
  /// only) is never asked: it uses the PIN. Nothing is remembered for that
  /// case (no snooze, not counted as asked), so the sheet can still come
  /// once a passkey wallet is on this browser.
  static Future<void> showIfDue(BuildContext? context) async {
    if (context == null || !context.mounted || !due || _checking) return;
    if (debugCanEnrol == null) {
      _checking = true;
      try {
        await WebBiometrics.refreshWalletPasskey();
      } finally {
        _checking = false;
      }
      if (!context.mounted || !due) return;
    }
    _asked = true;
    TrackingService.track('biometric_offer_shown',
        params: {'mode': WebBiometricMode.walletPasskey.analyticsValue});
    await showAppBottomSheet<void>(
      context: context,
      routeSettings: const RouteSettings(name: 'web_biometric_offer'),
      builder: (_) => const _WebBiometricOfferSheet(),
    );
  }

  static void _snoozeNow() =>
      PlainWebStorage.write(storageKey, _now().toIso8601String());
}

class _WebBiometricOfferSheet extends ConsumerStatefulWidget {
  const _WebBiometricOfferSheet();

  @override
  ConsumerState<_WebBiometricOfferSheet> createState() =>
      _WebBiometricOfferSheetState();
}

class _WebBiometricOfferSheetState
    extends ConsumerState<_WebBiometricOfferSheet> {
  bool _busy = false;
  bool _failed = false;

  /// Closed without turning it on (Later, a swipe, a failed check).
  bool _answered = false;

  Future<void> _turnOn() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    // Straight from the tap: the platform check on the wallet's own
    // passkey, then the wrap. Never a create from here.
    final enrol = WebBiometricOffer.debugEnrol ?? _enrolWithWalletPasskey;
    var ok = false;
    try {
      ok = await enrol();
    } catch (_) {
      ok = false;
    }
    if (ok) {
      await ref.read(settingsProvider.notifier).setBiometricsEnabled(true);
      _answered = true;
      TrackingService.track('biometrics_toggled', params: {
        'enabled': true,
        'source': 'unlock_offer',
        'mode': WebBiometricMode.walletPasskey.analyticsValue,
      });
      if (mounted) Navigator.of(context).maybePop();
      return;
    }
    // Cancelled, refused, or an authenticator without PRF: the PIN stays
    // the only unlock here, and the sheet says so once.
    _answered = true;
    WebBiometricOffer._snoozeNow();
    TrackingService.track('biometric_offer_dismissed',
        params: {'reason': 'check_failed'});
    if (mounted) {
      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  static Future<bool> _enrolWithWalletPasskey() async {
    final pending = await WebBiometrics.begin(allowCreate: false);
    return pending != null && await WebBiometrics.commit(pending);
  }

  void _later() {
    if (!_answered) {
      _answered = true;
      WebBiometricOffer._snoozeNow();
      TrackingService.track('biometric_offer_dismissed',
          params: {'reason': 'later'});
    }
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    // Swiped away without an answer: the same as Later.
    if (!_answered) {
      WebBiometricOffer._snoozeNow();
      TrackingService.track('biometric_offer_dismissed',
          params: {'reason': 'swiped'});
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final method = WebBiometricOffer.methodName(l10n, readBrowserSignals());
    return AppBottomSheetContainer(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: KuteMascot(state: KuteState.idle, size: 72.sp)),
            SizedBox(height: 16.h),
            Text(
              l10n.webBiometricOfferWalletTitle(method),
              key: const ValueKey('web-biometric-offer-title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                height: 1.25,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              _failed
                  ? l10n.webBiometricOfferFailed
                  : l10n.webBiometricOfferWalletBody(method),
              key: const ValueKey('web-biometric-offer-body'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _failed ? AppColors.error : c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            AppTextButton(
              key: const ValueKey('web-biometric-offer-later'),
              text: l10n.shareLater,
              onPressed: _busy ? null : _later,
            ),
            // THE BAR IS THE BUTTON (kute_bar_context.dart). After a check
            // that did not go through there is nothing left to tap but
            // Later.
            if (_failed)
              SizedBox(height: 8.h)
            else
              KuteBarContextScope(
                barContext: KuteBarContext.primary(
                  label: l10n.passkeyChoiceToggle(method),
                  onPrimary: _turnOn,
                  enabled: !_busy,
                  busy: _busy,
                  source: 'web_biometric_offer',
                  disabledLabel: null,
                ),
                child: SizedBox(height: kuteBarScrollClearance.h),
              ),
          ],
        ),
      ),
    );
  }
}
