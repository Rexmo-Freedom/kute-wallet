// lib/screens/shared/web_moved_notice.dart
//
// KUTE MONEY HAS MOVED (founder, 2 December 2026): the web app is also
// served at app.kutemoney.com and, once the switch is on
// (services/web_address.dart, kKuteMoneyIsHome), that is its address.
//
// A wallet on the web lives in its SITE'S browser storage (the vault in
// IndexedDB, the Hive boxes, localStorage), and a browser keeps one site's
// storage away from another's: a person who opens app.kutemoney.com starts
// there with no wallet, even with one at app.kutewallet.com. Nothing here
// copies a secret between the two (never built, on purpose). Instead, on
// the OLD host only, with the switch on, a browser that holds a wallet is
// told once per page load, in one sheet built like the storage warning
// (web_storage_warning.dart), what to do:
//
//   * a 12-word wallet here (any one): "Write down your 12 words, then log
//     in there with them". While one is not backed up, the primary action
//     is Back up (the existing backup screen); once all are, it opens the
//     new address.
//   * passkey wallets only: "Log in there with {method}" (Face ID, Touch
//     ID, Windows Hello, a fingerprint: web_biometric_offer.dart's names),
//     the primary action opens the new address. Shown only when the new
//     address's restore finds every one of them: Kute Money (`kute-2`)
//     wallets. A `kute-1` wallet lives on the legacy RP kutewallet.com,
//     which the new address's restore never asks by itself (passkey
//     home rules, passkey_home.dart), so its owner is better off staying
//     here and is not told to go.
//
// Later or a swipe closes it for this page load. The sheet is the first of
// the web's once-per-load sheets: in a load that shows it, neither the
// storage warning nor the biometric offer is shown. Nothing ever redirects
// a browser that holds a wallet.
//
// Analytics: `web_moved_notice_shown {wallet: passkey|phrase, backed_up}`
// (`backed_up` on `phrase` only: every 12-word wallet here is backed up)
// and `web_moved_notice_action {action: open|backup|later|swiped}`.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/kute_state.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/browser_signals.dart';
import 'package:kute/platform/open_external.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_mascot.dart';
import 'package:kute/screens/shared/web_biometric_offer.dart';
import 'package:kute/screens/shared/web_storage_warning.dart';
import 'package:kute/services/passkey_home.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/services/web_address.dart';
import 'package:kute/theme/app_theme.dart';

/// Which wallet the browser holds, for the copy and analytics.
enum MovedWalletKind {
  passkey('passkey'),
  phrase('phrase');

  const MovedWalletKind(this.analytics);
  final String analytics;
}

/// What the sheet says for a browser's wallets: the kind, whether every
/// 12-word wallet is backed up, and the one to back up first when not.
@immutable
class MovedNoticePlan {
  const MovedNoticePlan(
      {required this.kind, required this.backedUp, this.backupWalletId});

  final MovedWalletKind kind;
  final bool backedUp;
  final String? backupWalletId;
}

abstract final class WebMovedNotice {
  /// Asked already since the page loaded.
  static bool _asked = false;

  /// Whether the sheet was shown since the page loaded (the storage
  /// warning and the biometric offer then wait for the next load).
  static bool get askedThisLoad => _asked;

  /// Tests: "on the web", the browser's related-origins answer, opening the
  /// backup flow and opening the new address.
  @visibleForTesting
  static bool? debugIsWeb;
  @visibleForTesting
  static Future<bool> Function()? debugRelatedOrigins;
  @visibleForTesting
  static void Function(BuildContext context, String walletId)? debugOpenBackup;
  @visibleForTesting
  static Future<bool> Function(Uri uri)? debugOpenAddress;

  @visibleForTesting
  static void debugReset() {
    _asked = false;
    debugIsWeb = null;
    debugRelatedOrigins = null;
    debugOpenBackup = null;
    debugOpenAddress = null;
  }

  /// The plan for [wallets] (every wallet in this browser), or null when
  /// none of them is a 12-word or passkey wallet.
  static MovedNoticePlan? planFor(List<WalletConfig> wallets,
      {WalletConfig? active}) {
    final phrase = wallets.where(WebStorageWarning.isTwelveWordWallet).toList();
    if (phrase.isNotEmpty) {
      final notBackedUp = phrase.where((w) => !w.backedUp).toList();
      final first = notBackedUp.isEmpty
          ? null
          : (notBackedUp.any((w) => w.id == active?.id)
              ? active!
              : notBackedUp.first);
      return MovedNoticePlan(
          kind: MovedWalletKind.phrase,
          backedUp: first == null,
          backupWalletId: first?.id);
    }
    if (wallets.any((w) => w.isPasskey)) {
      return const MovedNoticePlan(
          kind: MovedWalletKind.passkey, backedUp: true);
    }
    return null;
  }

  /// Whether the sheet may be due now (the switch is on, this is the old
  /// host on the web, not asked yet this load, and the browser holds a
  /// wallet to tell about). The passkey case is confirmed by [showIfDue].
  static bool mayBeDue(List<WalletConfig> wallets) =>
      !_asked &&
      (debugIsWeb ?? kIsWeb) &&
      WebAddress.onRetiredHost &&
      planFor(wallets) != null;

  /// Shows the sheet over [context] (the root navigator's) when due.
  /// True when it was shown (it resolves once it closes and, after Back
  /// up, once the backup flow is opened); false when not due, among
  /// others for passkey wallets in a browser without related origins.
  static Future<bool> showIfDue(BuildContext? context,
      List<WalletConfig> wallets, {WalletConfig? active}) async {
    if (context == null || !context.mounted || !mayBeDue(wallets)) {
      return false;
    }
    final plan = planFor(wallets, active: active)!;
    if (plan.kind == MovedWalletKind.passkey) {
      // Only wallets the new address restores by itself: Kute Money's.
      final restorable = wallets
          .where((w) => w.isPasskey)
          .every((w) => w.passkeyProvider == PasskeyHomes.markerKuteMoney);
      if (!restorable) return false;
      final reason = await PasskeyHomes.webBlockReasonFor(
          WebAddress.kutemoneyHost,
          relatedOrigins: debugRelatedOrigins);
      if (reason != null) return false;
    }
    if (_asked || !context.mounted) return false;
    _asked = true;
    TrackingService.track('web_moved_notice_shown', params: {
      'wallet': plan.kind.analytics,
      if (plan.kind == MovedWalletKind.phrase) 'backed_up': plan.backedUp,
    });
    final method = WebBiometricOffer.methodName(
        context.l10n, readBrowserSignals());
    final action = await showAppBottomSheet<String>(
      context: context,
      routeSettings: const RouteSettings(name: 'web_moved_notice'),
      builder: (_) => _WebMovedNoticeSheet(plan: plan, method: method),
    );
    if (action == 'backup' && context.mounted) {
      final open = debugOpenBackup ??
          (c, id) => GoRouter.of(c).push('/backup_wallet', extra: id);
      open(context, plan.backupWalletId!);
    } else if (action == 'open') {
      await (debugOpenAddress ?? openExternally)(
          Uri.parse('${WebAddress.publicOrigin}/'));
    }
    return true;
  }
}

class _WebMovedNoticeSheet extends StatefulWidget {
  const _WebMovedNoticeSheet({required this.plan, required this.method});

  final MovedNoticePlan plan;
  final String method;

  @override
  State<_WebMovedNoticeSheet> createState() => _WebMovedNoticeSheetState();
}

class _WebMovedNoticeSheetState extends State<_WebMovedNoticeSheet> {
  /// Closed with an answer (open, Back up, Later); otherwise swiped.
  bool _answered = false;

  bool get _backup =>
      widget.plan.kind == MovedWalletKind.phrase && !widget.plan.backedUp;

  void _close(String action) {
    if (!_answered) {
      _answered = true;
      TrackingService.track('web_moved_notice_action',
          params: {'action': action});
    }
    Navigator.of(context).maybePop(action);
  }

  @override
  void dispose() {
    if (!_answered) {
      TrackingService.track('web_moved_notice_action',
          params: {'action': 'swiped'});
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final address = WebAddress.publicHost;
    final body = widget.plan.kind == MovedWalletKind.passkey
        ? l10n.webMovedBodyPasskey(address, widget.method)
        : l10n.webMovedBodyPhrase(address);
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
              l10n.webMovedTitle,
              key: const ValueKey('web-moved-title'),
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
              key: const ValueKey('web-moved-body'),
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
              key: const ValueKey('web-moved-later'),
              text: l10n.shareLater,
              onPressed: () => _close('later'),
            ),
            // THE BAR IS THE BUTTON (kute_bar_context.dart).
            KuteBarContextScope(
              barContext: KuteBarContext.primary(
                label: _backup
                    ? l10n.backUpBannerAction
                    : l10n.webMovedOpen(address),
                onPrimary: () => _close(_backup ? 'backup' : 'open'),
                source: 'web_moved_notice',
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
