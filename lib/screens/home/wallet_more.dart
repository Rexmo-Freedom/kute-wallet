import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart' show WalletConfig;
import 'package:kute/platform/kute_wide_frames.dart' show KuteDialogScope;
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/shell_wallet_provider.dart';
import 'package:kute/providers/unified_search_provider.dart'
    show SearchCategory;
import 'package:kute/screens/activity/activity_history_screen.dart';
import 'package:kute/screens/analytics/components/home_analytics_widget.dart';
import 'package:kute/screens/home/shell_venue_tabs.dart';
import 'package:kute/screens/search/unified_search_screen.dart'
    show showKuteSearch;
import 'package:kute/screens/settings/settings.dart' show kReferralCapability;
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/bitcoin_wallet_actions.dart'
    show openBitcoinPurchase;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/shared/wallet_money_actions.dart';
import 'package:kute/screens/usd/usd_account_screen.dart'
    show openPortfolioScreen;
import 'package:kute/services/onramp_visibility.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/support_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// The four-dot mark used by the navigation button and the menu it opens.
class WalletMoreGlyph extends StatelessWidget {
  const WalletMoreGlyph({super.key, this.size = 20, this.color});
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: size * .39,
      height: size * .39,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color:
            color ?? IconTheme.of(context).color ?? context.colors.textPrimary,
      ),
    );
    final row = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [dot, dot]);
    return SizedBox.square(
      dimension: size,
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [row, row]),
    );
  }
}

enum _Destination {
  search,
  activity,
  addMoney,
  goals,
  portfolio,
  investing,
  predictions,
  wallets,
  referrals,
  settings,
  support
}

/// Unlike the venue owner, this must also identify a Bitcoin-only wallet
/// selected as the first (active) account after a restart.
final _walletProvider = Provider<WalletConfig?>((ref) =>
    ref.watch(shellWalletProvider) ??
    ref.watch(settingsProvider.select((s) => s.activeWallet)));

/// Pop the sheet before routing. The original context and ref belong to the
/// caller, so they survive menu dismissal. Never act on a different wallet.
Future<void> showWalletMore(BuildContext context, WidgetRef ref) async {
  final id = ref.read(_walletProvider)?.id;
  final target = await OpenOnce.run<_Destination>(
    'wallet_more',
    () => showAppBottomSheet<_Destination>(
      context: context,
      builder: (_) => const _MoreMenu(),
    ),
  );
  if (target == null || !context.mounted || !ref.context.mounted) return;
  final wallet = ref.read(_walletProvider);
  if (wallet?.id != id) return;
  final scopedId = wallet?.isSparkWallet == true ? null : id;
  switch (target) {
    case _Destination.search:
      await showKuteSearch(
        context,
        source: 'wallet_more',
        walletId: scopedId,
        initialCategory: SearchCategory.transactions,
        lockCategory: true,
        searchFirst: true,
        searchHint: context.l10n.searchYourWallet,
      );
    case _Destination.activity:
      await showActivityHistory(context,
          walletIdOverride: scopedId, source: 'wallet_more');
    case _Destination.addMoney:
      if (wallet == null) return;
      TrackingService.quickAction('purchase', source: 'wallet_more');
      await openBitcoinPurchase(context, ref, wallet);
    case _Destination.goals:
      await showWalletGoals(context);
    case _Destination.portfolio:
      openPortfolioScreen(context);
    case _Destination.investing:
      // The shell routes resolve to the right account's venue, including Ledger.
      context.go('/hyperliquid');
    case _Destination.predictions:
      context.go('/polymarket');
    case _Destination.wallets:
      showWalletMoneyActions(context, source: 'wallet_more', walletsOnly: true);
    case _Destination.referrals:
      if (ref.read(runtimeCapabilitiesProvider).allows(kReferralCapability)) {
        await context.push<void>('/affiliate');
      }
    case _Destination.settings:
      TrackingService.track('settings_opened', params: {
        'source': 'wallet_more',
        'entry_source': 'wallet_more',
      });
      await context.push<void>('/settings');
    case _Destination.support:
      TrackingService.supportOpened(source: 'wallet_more');
      await openSupportChat();
  }
}

/// Shared by the spending wallet's Bitcoin balance and the Goals shortcut.
/// Keep the existing chart, goal ladder and the wallet's privacy controls.
Future<void> showWalletGoals(BuildContext context) async {
  await OpenOnce.run<void>(
      'wallet_goals',
      () => showAppBottomSheet<void>(
            context: context,
            builder: (context) => AppBottomSheetContainer(
              maxHeight: .92,
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  AppBottomSheetHeader(
                    title: context.l10n.bitcoin,
                    compact: true,
                    trailing: const AppBottomSheetCloseButton(),
                  ),
                  const HomeAnalyticsWidget(
                    surface: 'home',
                    balanceGoals: true,
                    showPrice: false,
                    padding: EdgeInsets.zero,
                  ),
                  const KuteSheetBarSpace(),
                ]),
              ),
            ),
          ));
}

class _MoreMenu extends ConsumerWidget {
  const _MoreMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = context.colors;
    final wallet = ref.watch(_walletProvider);
    final policy = ref.watch(runtimeCapabilitiesProvider);
    final spending = wallet?.isSparkWallet == true;
    final investing = wallet != null &&
        shellShowsTradingTab(wallet, policy: policy) &&
        policy.allows('hyperliquid.browse');
    final predictions = wallet != null &&
        shellShowsPredictionsTab(wallet, policy: policy) &&
        policy.allows('polymarket.browse');

    Widget item(_Destination target, IconData icon, String label) => ListTile(
          key: ValueKey('wallet-more-${target.name}'),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14),
          minTileHeight: 52,
          minLeadingWidth: 22,
          horizontalTitleGap: 16,
          leading: Icon(icon, size: 22, color: c.textPrimary),
          title: Text(label,
              style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 16,
                  letterSpacing: -.2,
                  fontWeight: FontWeight.w500)),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          onTap: () => Navigator.pop(context, target),
        );
    final rule =
        Divider(color: c.border, height: 18, indent: 14, endIndent: 14);
    return KuteBarContextScope(
      barContext: const KuteBarContext.hidden(),
      child: AppBottomSheetContainer(
        maxHeight: .92,
        child: Material(
          type: MaterialType.transparency,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (!KuteDialogScope.inDialog(context))
              Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: AppDecorations.dragHandle(context)),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(25, 10, 10, 6),
              child: Row(children: [
                WalletMoreGlyph(size: 19, color: c.textPrimary),
                const SizedBox(width: 18),
                Expanded(
                    child: Semantics(
                        header: true,
                        child: Text(l10n.polyPillMore,
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 21,
                                letterSpacing: -.45,
                                color: c.textPrimary)))),
                const AppBottomSheetCloseButton(),
              ]),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  if (wallet != null) ...[
                    item(_Destination.search, Icons.search_rounded,
                        l10n.searchYourWallet),
                    item(_Destination.activity, Icons.history_rounded,
                        l10n.activity),
                    if (!wallet.isSigner &&
                        onrampVisible(policy, kOnrampCashApp))
                      item(_Destination.addMoney, Icons.add_rounded,
                          l10n.walletAddMoney),
                    if (spending)
                      item(_Destination.goals, Icons.flag_outlined,
                          l10n.balanceGoalsTab),
                    rule,
                  ],
                  if (spending)
                    item(
                        _Destination.portfolio,
                        Icons.pie_chart_outline_rounded,
                        l10n.walletPortfolioAction),
                  if (investing)
                    item(_Destination.investing, Icons.show_chart_rounded,
                        l10n.trading),
                  if (predictions)
                    item(_Destination.predictions, Icons.bar_chart_rounded,
                        l10n.predictions),
                  if (spending || investing || predictions) rule,
                  item(_Destination.wallets,
                      Icons.account_balance_wallet_outlined, l10n.wallets),
                  if (policy.allows(kReferralCapability))
                    item(_Destination.referrals,
                        Icons.person_add_alt_1_outlined, l10n.hubReferrals),
                  item(_Destination.settings, Icons.settings_outlined,
                      l10n.settings),
                  item(_Destination.support, Icons.support_agent_rounded,
                      l10n.support),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
