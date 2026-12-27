// Shared account-picker bottom sheet.
//
// One widget, one UX, every action screen.
//
// Usage:
//
//   final picked = await AccountPickerSheet.show(
//     context,
//     title: 'Send from',
//     // Restrict to accounts that can sign tx (Send / Move flows).
//     filter: (a) => a.capabilities.canSend,
//     selectedAccountId: currentAccount.id,
//   );
//   if (picked != null) setState(() => _account = picked);
//
// Returns the picked `Account`, or `null` if the user dismissed
// without selecting. Sheets share the look/feel of
// `home_wallet_switcher.dart`'s `WalletSwitcherSheet` so the user
// never has to relearn the layout.

import 'package:kute/screens/shared/app_bottom_sheet.dart'
    show
        AppBottomSheetHeader,
        AppBottomSheetListTile,
        KuteSheetBarFit,
        showKuteModalSheet;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/account.dart';
import 'package:kute/providers/accounts_provider.dart';
import 'package:kute/screens/shared/wallet_icon.dart';
import 'package:kute/theme/app_theme.dart';

class AccountPickerSheet extends ConsumerWidget {
  final String title;
  final bool Function(Account) filter;
  final String? selectedAccountId;

  const AccountPickerSheet({
    super.key,
    required this.title,
    required this.filter,
    this.selectedAccountId,
  });

  /// Open the picker. Returns the picked Account, or null on dismiss.
  static Future<Account?> show(
    BuildContext context, {
    required String title,
    bool Function(Account)? filter,
    String? selectedAccountId,
  }) {
    return showKuteModalSheet<Account>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      // Content-sized: a short list hides the floating bar while it is up,
      // a long one keeps it (KuteSheetBarFit, the app's short-sheet rule).
      builder: (_) => KuteSheetBarFit(
        child: AccountPickerSheet(
          title: title,
          filter: filter ?? ((_) => true),
          selectedAccountId: selectedAccountId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final accounts = ref.watch(accountsListProvider).where(filter).toList();

    // Group by type for clarity. Order mirrors the home pager
    // (Spending → Hardware → Watch-only → Tracked → Signer).
    final spending = accounts
        .where((a) => a is BtcSpendingAccount || a is UsdcSpendingAccount)
        .toList();
    final hardware = accounts
        .where((a) => a is BtcColdAccount && a.kind == ColdAccountKind.hardware)
        .toList();
    final watchOnly = accounts
        .where(
            (a) => a is BtcColdAccount && a.kind == ColdAccountKind.watchOnly)
        .toList();
    final tracked = accounts
        .where((a) => a is BtcColdAccount && a.kind == ColdAccountKind.tracked)
        .toList();
    final signer = accounts
        .where((a) => a is BtcColdAccount && a.kind == ColdAccountKind.signer)
        .toList();

    final software = accounts
        .where((a) => a is BtcColdAccount && a.kind == ColdAccountKind.software)
        .toList();
    final sections = <_Section>[
      if (spending.isNotEmpty) _Section(context.l10n.spending, spending),
      if (hardware.isNotEmpty)
        _Section(context.l10n.accountHardwareWallets, hardware),
      if (watchOnly.isNotEmpty)
        _Section(context.l10n.accountWatchOnly, watchOnly),
      if (software.isNotEmpty) _Section('Bitcoin wallets', software),
      if (tracked.isNotEmpty) _Section(context.l10n.activityTracked, tracked),
      if (signer.isNotEmpty)
        _Section(context.l10n.activitySignerDevices, signer),
    ];

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: AppDecorations.bottomSheet(context),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBottomSheetHeader(
                title: title, compact: true, titleIsHeader: true),
            if (sections.isEmpty)
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                child: Text(
                  context.l10n.activityNoAccountsMatchAction,
                  style: TextStyle(
                    color: c.textSecondary,
                    fontSize: 15.sp,
                  ),
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.only(bottom: 24.h),
                  itemCount: sections.length,
                  itemBuilder: (_, i) => _SectionView(
                    section: sections[i],
                    selectedId: selectedAccountId,
                    onPick: (a) {
                      HapticFeedback.selectionClick();
                      Navigator.of(context).pop(a);
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Section {
  final String title;
  final List<Account> items;
  const _Section(this.title, this.items);
}

class _SectionView extends StatelessWidget {
  final _Section section;
  final String? selectedId;
  final ValueChanged<Account> onPick;

  const _SectionView({
    required this.section,
    required this.selectedId,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12, 20.w, 4),
          child: Text(
            section.title,
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        for (final account in section.items)
          _AccountRow(
            account: account,
            selected: account.id == selectedId,
            onTap: () => onPick(account),
          ),
      ],
    );
  }
}

class _AccountRow extends StatelessWidget {
  final Account account;
  final bool selected;
  final VoidCallback onTap;

  const _AccountRow({
    required this.account,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // Resolve the wallet's brand SVG (Ledger / Jade /
    // Passport / SeedSigner / Keystone / Kute-dog spending) so each
    // row shows the actual device, not a generic Bitcoin icon.
    // Bare SVG, no tinted disc — the icon IS the identity here.
    final w = account.wallet;
    final visual = w != null
        ? WalletVisual.fromWallet(
            walletType: w.walletType,
            isHardware: w.isHardware,
            isWatchOnly: w.isWatchOnly,
            isSigner: w.isSigner,
            isDark: Theme.of(context).brightness == Brightness.dark,
          )
        : null;
    Widget leadingIcon;
    if (visual?.svgAsset != null) {
      leadingIcon = BrandMark(
        asset: visual!.svgAsset!,
        size: 28.sp,
        tint: visual.color == Colors.white ||
                visual.color == const Color(0xFF333333)
            ? c.textPrimary
            : null,
      );
    } else if (visual != null) {
      // Walletype without a brand SVG (krux, generic) — fallback
      // to the visual's IconData at the same 28.sp size.
      leadingIcon = Icon(
        visual.icon,
        size: 28.sp,
        color: visual.color == Colors.white ? c.textPrimary : visual.color,
      );
    } else {
      // Non-wallet account (rare in practice) — keep the legacy
      // path so we don't lose a leading slot.
      leadingIcon = SvgPicture.asset(
        account.iconAsset,
        width: 28.sp,
        height: 28.sp,
      );
    }
    return AppBottomSheetListTile(
      leading:
          SizedBox.square(dimension: 32, child: Center(child: leadingIcon)),
      title: account.name,
      subtitle: account.subtitle,
      isSelected: selected,
      onTap: onTap,
    );
  }
}
