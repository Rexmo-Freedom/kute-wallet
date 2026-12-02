// lib/screens/shared/web_storage_warning.dart
//
// A 12-WORD WALLET IN AN APPLE BROWSER CAN BE ERASED BY THE BROWSER
// (founder, 1 December 2026: "also on safari (overall iphone right) when
// data is purged, if 12 words warn the user to add app to the homescreen
// so that we dont lose the wallet, is non passkey ofc").
//
// On the web the wallet lives in this site's browser storage. WebKit
// (Safari on a Mac, every browser on an iPhone or iPad) deletes a site's
// script-written storage (IndexedDB, localStorage, ...) after seven days
// of browser use without the person interacting with the site
// (webkit.org/tracking-prevention, "7-Day Cap on All Script-Writeable
// Storage"). A Home Screen web app is exempt and keeps its own data,
// isolated from Safari: it does NOT see the wallet made in Safari (only
// cookies are copied when it is added; webkit.org/blog/14445). A passkey
// wallet comes back from its passkey; a 12-word wallet only from its
// words. `navigator.storage.persist()` (storage_persist.dart) is granted
// on WebKit's own heuristics and only guards against eviction, not this.
//
// So, once per page load, one sheet, built like the biometric offer
// (web_biometric_offer.dart), never both in one load (this one first):
//
//   * Words NOT backed up: "Write down your 12 words", Back up opens the
//     existing backup flow for the active wallet. Later (or a swipe, or
//     Back up itself) keeps it away for 3 days in this browser.
//   * Backed up: one more sheet, "Add Kute to your Home Screen" (a Mac:
//     "Add Kute to your Dock") with the browser's own steps and the plain
//     fact that the app there opens fresh, so the person logs in there
//     with the same 12 words. Got it ends it for this browser; Later
//     keeps it away for 30 days. The browser offers no way to add it for
//     them.
//
// Who: the web only; a browser on Apple's engine (any browser on an
// iPhone or iPad, Safari on a Mac) that is not already the installed app
// (display-mode standalone / navigator.standalone); the active wallet a
// 12-word Spark or on-chain wallet (never a passkey wallet, a Ledger or
// a watch-only one). Snoozes live in plain localStorage (PlainWebStorage,
// which swallows a private window's throw). Analytics: kind, platform
// and the answer only.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/kute_state.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/browser_signals.dart';
import 'package:kute/platform/plain_web_storage.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_mascot.dart';
import 'package:kute/screens/shared/web_moved_notice.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Which sheet: write the words down, or (once they are) the Home Screen.
enum StorageWarningKind {
  backup('backup'),
  homeScreen('home_screen');

  const StorageWarningKind(this.analytics);
  final String analytics;
}

abstract final class WebStorageWarning {
  /// How long Later keeps each sheet away.
  static const Duration backupSnooze = Duration(days: 3);
  static const Duration homeScreenSnooze = Duration(days: 30);

  /// Where that is remembered (plain, per browser).
  static const String backupKey =
      'kute.web_storage_warning.backup.dismissed_at';
  static const String homeScreenKey =
      'kute.web_storage_warning.home_screen.dismissed_at';

  /// Got it on the Home Screen sheet: never again in this browser.
  static const String homeScreenDoneKey =
      'kute.web_storage_warning.home_screen.done';

  /// Asked already since the page loaded.
  static bool _asked = false;

  /// Whether a sheet was shown since the page loaded (the biometric offer
  /// then waits for the next load).
  static bool get askedThisLoad => _asked;

  /// Tests: the clock, "on the web" off it, and opening the backup flow.
  @visibleForTesting
  static DateTime Function()? debugNow;
  @visibleForTesting
  static bool? debugIsWeb;
  @visibleForTesting
  static void Function(BuildContext context, String walletId)? debugOpenBackup;

  @visibleForTesting
  static void debugReset() {
    _asked = false;
    debugNow = null;
    debugIsWeb = null;
    debugOpenBackup = null;
  }

  static DateTime _now() => (debugNow ?? DateTime.now)();

  /// The Apple browser this page runs in, for the steps and analytics:
  /// 'ios' (iPhone, iPod), 'ipados' (iPad, or an iPadOS "Mac" with touch
  /// points), 'mac' (Safari on a Mac). Null for anything else, and for
  /// the installed Home Screen / Dock app (already exempt).
  static String? applePlatform(BrowserSignals? signals) {
    if (signals == null || signals.standalone) return null;
    final ua = signals.userAgent;
    if (RegExp('iPhone|iPod').hasMatch(ua)) return 'ios';
    if (ua.contains('iPad') ||
        (ua.contains('Macintosh') && signals.maxTouchPoints > 1)) {
      return 'ipados';
    }
    // Safari on a Mac; Chrome, Edge, Firefox and Opera there run their
    // own engines and say so.
    if (ua.contains('Macintosh') &&
        ua.contains('Safari/') &&
        !RegExp('Chrome|Chromium|CriOS|FxiOS|Firefox|Edg|OPR').hasMatch(ua)) {
      return 'mac';
    }
    return null;
  }

  /// A wallet whose only way back is its 12 words.
  static bool isTwelveWordWallet(WalletConfig? wallet) =>
      wallet != null &&
      !wallet.isPasskey &&
      !wallet.isHardware &&
      (wallet.isSparkWallet || wallet.isBitcoinSoftware);

  static bool _snoozed(String key, Duration snooze) {
    final raw = PlainWebStorage.read(key);
    final at = raw == null ? null : DateTime.tryParse(raw);
    return at != null && _now().difference(at) < snooze;
  }

  /// The sheet due now for [wallet] (the active one), or null.
  static StorageWarningKind? kindFor(WalletConfig? wallet) {
    if (_asked || !(debugIsWeb ?? kIsWeb)) return null;
    // One sheet per load: the moved notice (web_moved_notice.dart) first.
    if (WebMovedNotice.askedThisLoad) return null;
    if (applePlatform(readBrowserSignals()) == null) return null;
    if (!isTwelveWordWallet(wallet)) return null;
    if (!wallet!.backedUp) {
      return _snoozed(backupKey, backupSnooze)
          ? null
          : StorageWarningKind.backup;
    }
    if (PlainWebStorage.read(homeScreenDoneKey) != null) return null;
    return _snoozed(homeScreenKey, homeScreenSnooze)
        ? null
        : StorageWarningKind.homeScreen;
  }

  /// Shows the sheet due for [wallet] over [context] (the root
  /// navigator's). Resolves when it closes (and, after Back up, once the
  /// backup flow is opened).
  static Future<void> showIfDue(
      BuildContext? context, WalletConfig? wallet) async {
    if (context == null || !context.mounted) return;
    final kind = kindFor(wallet);
    if (kind == null) return;
    _asked = true;
    final platform = applePlatform(readBrowserSignals())!;
    TrackingService.track('storage_warning_shown',
        params: {'kind': kind.analytics, 'platform': platform});
    final backup = await showAppBottomSheet<bool>(
      context: context,
      routeSettings: const RouteSettings(name: 'web_storage_warning'),
      builder: (_) => _WebStorageWarningSheet(kind: kind, platform: platform),
    );
    if (backup == true && context.mounted) {
      final open = debugOpenBackup ??
          (c, id) => GoRouter.of(c).push('/backup_wallet', extra: id);
      open(context, wallet!.id);
    }
  }

  static void _remember(String key) =>
      PlainWebStorage.write(key, _now().toIso8601String());
}

class _WebStorageWarningSheet extends StatefulWidget {
  const _WebStorageWarningSheet({required this.kind, required this.platform});

  final StorageWarningKind kind;
  final String platform;

  @override
  State<_WebStorageWarningSheet> createState() =>
      _WebStorageWarningSheetState();
}

class _WebStorageWarningSheetState extends State<_WebStorageWarningSheet> {
  /// Closed with an answer (Back up, Got it, Later); otherwise swiped.
  bool _answered = false;

  bool get _isBackup => widget.kind == StorageWarningKind.backup;

  void _answer(String action) {
    if (_answered) return;
    _answered = true;
    switch (action) {
      case 'got_it':
        WebStorageWarning._remember(WebStorageWarning.homeScreenDoneKey);
      default:
        // Later, a swipe, or Back up: away for the kind's snooze.
        WebStorageWarning._remember(_isBackup
            ? WebStorageWarning.backupKey
            : WebStorageWarning.homeScreenKey);
    }
    TrackingService.track('storage_warning_action',
        params: {'kind': widget.kind.analytics, 'action': action});
  }

  void _close(String action) {
    _answer(action);
    Navigator.of(context).maybePop(action == 'backup');
  }

  @override
  void dispose() {
    // Swiped away without an answer: the same as Later.
    if (!_answered) _answer('swiped');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final mac = widget.platform == 'mac';
    final title = _isBackup
        ? l10n.storageWarningBackupTitle
        : mac
            ? l10n.storageWarningDockTitle
            : l10n.storageWarningHomeScreenTitle;
    final body = _isBackup
        ? l10n.storageWarningBackupBody
        : mac
            ? l10n.storageWarningDockBody
            : l10n.storageWarningHomeScreenBody;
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
              title,
              key: const ValueKey('web-storage-warning-title'),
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
              body,
              key: const ValueKey('web-storage-warning-body'),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            AppTextButton(
              key: const ValueKey('web-storage-warning-later'),
              text: l10n.shareLater,
              onPressed: () => _close('later'),
            ),
            // THE BAR IS THE BUTTON (kute_bar_context.dart).
            KuteBarContextScope(
              barContext: KuteBarContext.primary(
                label: _isBackup ? l10n.backUpBannerAction : l10n.gotIt,
                onPrimary: () => _close(_isBackup ? 'backup' : 'got_it'),
                source: 'web_storage_warning',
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
