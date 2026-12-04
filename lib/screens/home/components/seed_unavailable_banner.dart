import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/wallet_scoped_bitcoin_config_provider.dart'
    show pickSpendingWallet;
import 'package:kute/screens/recovery/restore_secrets_screen.dart';
import 'package:kute/screens/shared/kute_notice_card.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Home banner for a spending wallet whose stored seed this phone cannot
/// read. It links to Restore wallets and never wipes anything.
///
/// In the same slot, on the web: a passkey wallet whose seed this browser
/// no longer holds (the plain copies purged on 1 December 2026, see
/// vault_router.dart) cannot connect without a passkey check, and a
/// browser (Safari) refuses one that no tap started. The connect stops
/// with [PasskeyCeremonyNeededException] and the home asks for that tap
/// ([_WalletOpenTapNotice]) instead of reading ₿0.
class SeedUnavailableBanner extends ConsumerStatefulWidget {
  const SeedUnavailableBanner({super.key});

  @override
  ConsumerState<SeedUnavailableBanner> createState() =>
      _SeedUnavailableBannerState();
}

class _SeedUnavailableBannerState extends ConsumerState<SeedUnavailableBanner> {
  bool _reported = false;

  @override
  Widget build(BuildContext context) {
    final error = ref.watch(breezSDKProvider.select((sdk) => sdk.error));
    if (error is PasskeyCeremonyNeededException) {
      return const _WalletOpenTapNotice();
    }
    final unavailable = ref.watch(breezSDKProvider.select(
        (sdk) => sdk is AsyncError && sdk.error is SeedUnavailableException));
    if (!unavailable) return const SizedBox.shrink();
    if (!_reported) {
      _reported = true;
      TrackingService.seedUnavailableBannerShown();
    }
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: Semantics(
        button: true,
        child: GestureDetector(
          key: const ValueKey('seed-unavailable-banner'),
          onTap: () {
            TrackingService.seedUnavailableBannerTapped();
            context.push('/restore_secrets',
                extra: RestoreSecretsReason.walletUnavailable);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: AppDecorations.card(context),
            child: Row(
              children: [
                Icon(Icons.key_off_rounded, color: c.error, size: 20.sp),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    context.l10n.seedUnavailableBanner,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  context.l10n.seedUnavailableAction,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: c.textTertiary, size: 20.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Runs the passkey check a web passkey wallet needs to connect, from the
/// person's tap, for the wallet passkey [label], on the Kute home its
/// record names (`'kute-1'`: kutewallet.com, `'kute-2'`: kutemoney.com;
/// any other marker throws, as the connect itself does). Overridden in
/// tests.
final walletOpenPasskeyCheckProvider =
    Provider<Future<void> Function(String label)>((ref) => (label) async {
          final wallet = pickSpendingWallet(ref.read(settingsProvider));
          final provider = wallet?.passkeyLabel == label
              ? wallet?.passkeyProvider
              : null;
          await PasskeyService.forMarker(provider).getWallet(label: label);
        });

/// "Confirm to open {wallet}." with one Confirm: the login flow's words in
/// the home notice card. The tap runs the passkey check (so the browser
/// allows it), which caches the seed in the vault, then connects the
/// wallet. A cancelled or failed check leaves the card for another tap.
class _WalletOpenTapNotice extends ConsumerStatefulWidget {
  const _WalletOpenTapNotice();

  @override
  ConsumerState<_WalletOpenTapNotice> createState() =>
      _WalletOpenTapNoticeState();
}

class _WalletOpenTapNoticeState extends ConsumerState<_WalletOpenTapNotice> {
  bool _reported = false;
  bool _busy = false;

  Future<void> _open(String label) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(walletOpenPasskeyCheckProvider)(label);
      TrackingService.walletOpenTapResult(result: 'connected');
      // The check filled the session cache: the connect answers from it.
      ref.invalidate(breezSDKProvider);
    } catch (e) {
      TrackingService.walletOpenTapResult(
          result: 'failed', errorCategory: TrackingService.errorReason(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wallet = pickSpendingWallet(ref.watch(settingsProvider));
    final label = wallet?.passkeyLabel;
    if (wallet == null || label == null || label.isEmpty) {
      return const SizedBox.shrink();
    }
    if (!_reported) {
      _reported = true;
      TrackingService.walletOpenTapShown();
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: KuteNoticeCard(
        key: const ValueKey('wallet-open-tap-notice'),
        onTap: () => _open(label),
        title: context.l10n.recoverConfirmWallet(wallet.name),
        subtitle: null,
        titleMaxLines: 2,
        actions: [KuteNoticeAction(label: context.l10n.confirm, busy: _busy)],
      ),
    );
  }
}
