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
    debugNow = null;
    debugCanEnrol = null;
    debugEnrol = null;
  }

  static DateTime _now() => (debugNow ?? DateTime.now)();

  /// A browser with a platform authenticator, no enrolled credential and
  /// an open vault to wrap.
  static bool get _canEnrol =>
      debugCanEnrol ??
      (WebBiometrics.available &&
          !WebBiometrics.enrolled &&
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

  /// Shows the sheet over [context] (the root navigator's) when [due].
  /// Resolves when it closes.
  static Future<void> showIfDue(BuildContext? context) async {
    if (context == null || !context.mounted || !due) return;
    _asked = true;
    TrackingService.track('biometric_offer_shown');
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
    // Straight from the tap: the platform check, then the wrap.
    final enrol = WebBiometricOffer.debugEnrol ?? WebBiometrics.enrol;
    var ok = false;
    try {
      ok = await enrol();
    } catch (_) {
      ok = false;
    }
    if (ok) {
      await ref.read(settingsProvider.notifier).setBiometricsEnabled(true);
      _answered = true;
      TrackingService.track('biometrics_toggled',
          params: {'enabled': true, 'source': 'unlock_offer'});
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
              l10n.passkeyChoiceTitle(method),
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
              _failed ? l10n.webBiometricOfferFailed : l10n.webBiometricOfferBody,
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
