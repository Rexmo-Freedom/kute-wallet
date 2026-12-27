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
import 'package:kute/screens/home/wallet_task.dart' show WalletAsset;
import 'package:kute/screens/shared/kute_wordmark.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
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
  home(Icons.home_outlined),
  search(Icons.search_rounded),
  activity(Icons.history_rounded),
  scan(Icons.qr_code_scanner_rounded),
  bitcoin(Icons.currency_bitcoin_rounded),
  dollars(Icons.attach_money_rounded),
  addMoney(Icons.add_rounded),
  goals(Icons.flag_outlined),
  portfolio(Icons.pie_chart_outline_rounded),
  investing(Icons.show_chart_rounded),
  predictions(Icons.bar_chart_rounded),
  wallets(Icons.account_balance_wallet_outlined),
  referrals(Icons.person_add_alt_1_outlined),
  settings(Icons.settings_outlined),
  support(Icons.help_outline_rounded);

  const _Destination(this.icon);
  final IconData icon;

  String label(AppLocalizations t) => switch (this) {
        home => t.home,
        search => t.searchYourWallet,
        activity => t.activity,
        scan => t.scan,
        bitcoin => t.bitcoin,
        dollars => t.usdAccountTab,
        addMoney => t.walletAddMoney,
        goals => t.balanceGoalsTab,
        portfolio => t.walletPortfolioAction,
        investing => t.trading,
        predictions => t.predictions,
        wallets => t.wallets,
        referrals => t.hubReferrals,
        settings => t.settings,
        support => t.support,
      };
}

/// Routes are scoped to the wallet displayed in the shell, including when a
/// Bitcoin-only wallet is selected as the first account after a restart.
final _walletProvider = Provider<WalletConfig?>((ref) =>
    ref.watch(shellWalletProvider) ??
    ref.watch(settingsProvider.select((s) => s.activeWallet)));

/// A single policy for the drawer, the pinned sidebar and the tools menu.
/// Rechecked on selection in case policy changed while a menu was open.
final _available = Provider<Set<_Destination>>((ref) {
  final wallet = ref.watch(_walletProvider);
  final policy = ref.watch(runtimeCapabilitiesProvider);
  return {
    _Destination.home,
    if (wallet != null) ...[
      _Destination.search,
      _Destination.activity,
      if (wallet.isSparkWallet) ...[
        _Destination.scan,
        _Destination.bitcoin,
        _Destination.dollars,
        _Destination.goals,
        _Destination.portfolio,
      ],
      if (!wallet.isSigner && onrampVisible(policy, kOnrampCashApp))
        _Destination.addMoney,
      if (shellShowsTradingTab(wallet, policy: policy) &&
          policy.allows('hyperliquid.browse'))
        _Destination.investing,
      if (shellShowsPredictionsTab(wallet, policy: policy) &&
          policy.allows('polymarket.browse'))
        _Destination.predictions,
    ],
    if (policy.allows(kReferralCapability)) _Destination.referrals,
    _Destination.wallets,
    _Destination.settings,
    _Destination.support,
  };
});

/// Keep navigation in the wallet's original context after a drawer or sheet
/// closes. A selection made before a wallet switch must never carry over.
Future<void> _open(
    BuildContext context, WidgetRef ref, String? id, _Destination? target,
    {Map<_Destination, VoidCallback> actions = const {}}) async {
  if (target == null || !context.mounted || !ref.context.mounted) return;
  final wallet = ref.read(_walletProvider);
  if (wallet?.id != id || !ref.read(_available).contains(target)) return;
  final action = actions[target];
  if (action != null) {
    action();
    return;
  }
  final scopedId = wallet?.isSparkWallet == true ? null : id;
  switch (target) {
    case _Destination.home:
    case _Destination.bitcoin:
    case _Destination.dollars:
    case _Destination.scan:
      return; // Local destinations are supplied by the wallet frame.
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

/// The Goals shortcut on Bitcoin and in the four-dot menu.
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

/// Four dots in the wallet composer. Keep this menu short by leaving out
/// navigation already available directly in the frame.
Future<void> showWalletMore(BuildContext context, WidgetRef ref) async {
  final id = ref.read(_walletProvider)?.id;
  final target = await OpenOnce.run<_Destination>(
    'wallet_more',
    () => showAppBottomSheet<_Destination>(
      context: context,
      builder: (_) => const _MoreMenu(),
    ),
  );
  if (!context.mounted) return;
  await _open(context, ref, id, target);
}

/// Sliding version of the desktop sidebar. Return a destination to the
/// caller so no widget in the dismissing route starts a second navigation.
Future<void> showWalletSidebar(
  BuildContext context,
  WidgetRef ref, {
  required VoidCallback onHome,
  required VoidCallback onActivity,
  required VoidCallback onScan,
  required VoidCallback onPortfolio,
  required VoidCallback onBitcoin,
  required VoidCallback onDollars,
  WalletAsset? asset,
  bool homeSelected = false,
}) async {
  final id = ref.read(_walletProvider)?.id;
  final reduced = MediaQuery.disableAnimationsOf(context);
  final target = await OpenOnce.run<_Destination>(
      'wallet_sidebar',
      () => showGeneralDialog<_Destination>(
            context: context,
            barrierDismissible: true,
            barrierLabel:
                MaterialLocalizations.of(context).modalBarrierDismissLabel,
            barrierColor: Colors.black.withValues(alpha: .28),
            transitionDuration:
                reduced ? Duration.zero : const Duration(milliseconds: 230),
            transitionBuilder: (context, animation, _, child) =>
                SlideTransition(
                    position:
                        Tween(begin: const Offset(-1, 0), end: Offset.zero)
                            .chain(CurveTween(curve: Curves.easeOutCubic))
                            .animate(animation),
                    textDirection: Directionality.of(context),
                    child: child),
            pageBuilder: (context, _, __) {
              final navigator = Navigator.of(context);
              return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SizedBox(
                      width: (MediaQuery.sizeOf(context).width * .85)
                          .clamp(0.0, 320.0),
                      child: KuteBarContextScope(
                          barContext: const KuteBarContext.hidden(),
                          child: _SidebarContent(
                              asset: asset,
                              homeSelected: homeSelected,
                              onClose: () => navigator.pop(),
                              onSelect: (target) => navigator.pop(target)))));
            },
          ));
  if (!context.mounted) return;
  await _open(context, ref, id, target, actions: {
    _Destination.home: onHome,
    _Destination.activity: onActivity,
    _Destination.scan: onScan,
    _Destination.portfolio: onPortfolio,
    _Destination.bitcoin: onBitcoin,
    _Destination.dollars: onDollars,
  });
}

class WalletSidebar extends ConsumerWidget {
  const WalletSidebar(
      {super.key,
      required this.onHome,
      required this.onClose,
      required this.onActivity,
      required this.onScan,
      required this.onPortfolio,
      required this.onBitcoin,
      required this.onDollars,
      this.asset,
      this.homeSelected = false});

  final VoidCallback onHome,
      onClose,
      onActivity,
      onScan,
      onPortfolio,
      onBitcoin,
      onDollars;
  final WalletAsset? asset;
  final bool homeSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(_walletProvider.select((w) => w?.id));
    return _SidebarContent(
      asset: asset,
      homeSelected: homeSelected,
      onClose: onClose,
      onSelect: (target) => _open(context, ref, id, target, actions: {
        _Destination.home: onHome,
        _Destination.activity: onActivity,
        _Destination.scan: onScan,
        _Destination.portfolio: onPortfolio,
        _Destination.bitcoin: onBitcoin,
        _Destination.dollars: onDollars,
      }),
    );
  }
}

class _SidebarContent extends ConsumerWidget {
  const _SidebarContent(
      {required this.asset,
      required this.homeSelected,
      required this.onClose,
      required this.onSelect});
  final WalletAsset? asset;
  final bool homeSelected;
  final VoidCallback onClose;
  final ValueChanged<_Destination> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final t = context.l10n;
    final available = ref.watch(_available);
    final current = switch (asset) {
      WalletAsset.bitcoin => _Destination.bitcoin,
      WalletAsset.dollars => _Destination.dollars,
      null => homeSelected ? _Destination.home : null,
    };
    List<Widget> group(List<_Destination> items, {String? title}) {
      final shown = items.where(available.contains);
      if (shown.isEmpty) return const [];
      return [
        if (title != null)
          Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 21, 12, 6),
              child: Semantics(
                  header: true,
                  child: Text(title,
                      style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)))),
        for (final target in shown)
          _NavItem(
              key: ValueKey('wallet-sidebar-${target.name}'),
              target: target,
              selected: current == target,
              onSelect: onSelect),
      ];
    }

    final footer = [
      Divider(color: c.borderSubtle, height: 17, indent: 12, endIndent: 12),
      ...group(const [
        _Destination.wallets,
        _Destination.settings,
        _Destination.support
      ]),
    ];
    return Material(
        color: Color.alphaBlend(
            c.textPrimary.withValues(alpha: .032), c.background),
        child: SafeArea(child: LayoutBuilder(builder: (context, box) {
          // Keep account controls reachable at high zoom or in landscape.
          final pinFooter = box.maxHeight >= 500 &&
              MediaQuery.textScalerOf(context).scale(15) <= 21;
          return Padding(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
              child: Column(children: [
                Row(children: [
                  const SizedBox(width: 8),
                  const SalSprite(
                      clip: 'idle',
                      size: 34,
                      paused: true,
                      fallback: Icon(Icons.account_balance_wallet_outlined)),
                  const SizedBox(width: 8),
                  const Flexible(
                      child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: KuteWordmark(size: 22))),
                  const Spacer(),
                  IconButton(
                      key: const ValueKey('wallet-sidebar-close'),
                      tooltip:
                          MaterialLocalizations.of(context).closeButtonTooltip,
                      onPressed: onClose,
                      icon: Icon(Icons.view_sidebar_outlined,
                          size: 21, color: c.textSecondary)),
                ]),
                const SizedBox(height: 8),
                Expanded(
                    child: SingleChildScrollView(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                      ...group(const [
                        _Destination.home,
                        _Destination.search,
                        _Destination.activity,
                        _Destination.scan
                      ]),
                      ...group(const [
                        _Destination.bitcoin,
                        _Destination.dollars,
                        _Destination.portfolio,
                        _Destination.addMoney,
                        _Destination.goals
                      ], title: t.accountWallet),
                      ...group(const [
                        _Destination.investing,
                        _Destination.predictions
                      ], title: t.categoryGroupMarkets),
                      if (available.contains(_Destination.referrals)) ...[
                        const SizedBox(height: 12),
                        ...group(const [_Destination.referrals]),
                      ],
                      if (!pinFooter) ...footer,
                    ]))),
                if (pinFooter) ...footer,
              ]));
        })));
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem(
      {super.key,
      required this.target,
      required this.onSelect,
      this.selected = false,
      this.sheet = false});
  final _Destination target;
  final ValueChanged<_Destination> onSelect;
  final bool selected, sheet;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final radius = BorderRadius.circular(11);
    return Semantics(
        selected: selected,
        button: true,
        child: Ink(
            decoration: BoxDecoration(
                borderRadius: radius,
                color: selected
                    ? c.textPrimary.withValues(alpha: .075)
                    : Colors.transparent),
            child: InkWell(
                borderRadius: radius,
                hoverColor: c.textPrimary.withValues(alpha: .045),
                onTap: () => onSelect(target),
                child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: sheet ? 50 : 44),
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: Row(children: [
                          Icon(target.icon,
                              size: sheet ? 22 : 20, color: c.textPrimary),
                          SizedBox(width: sheet ? 16 : 12),
                          Expanded(
                              child: Text(target.label(context.l10n),
                                  style: TextStyle(
                                      color: c.textPrimary,
                                      fontSize: sheet ? 16 : 15,
                                      letterSpacing: -.2,
                                      fontWeight: selected
                                          ? FontWeight.w600
                                          : FontWeight.w400))),
                        ]))))));
  }
}

class _MoreMenu extends ConsumerWidget {
  const _MoreMenu();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final available = ref.watch(_available);
    final groups = [
      const [
        _Destination.search,
        _Destination.activity,
        _Destination.addMoney,
        _Destination.goals
      ],
      const [
        _Destination.portfolio,
        _Destination.investing,
        _Destination.predictions
      ],
      const [
        _Destination.wallets,
        _Destination.referrals,
        _Destination.settings,
        _Destination.support
      ],
    ].map((g) => g.where(available.contains)).where((g) => g.isNotEmpty);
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
                      padding:
                          const EdgeInsetsDirectional.fromSTEB(23, 8, 10, 6),
                      child: Row(children: [
                        const WalletMoreGlyph(size: 18),
                        const SizedBox(width: 16),
                        Expanded(
                            child: Semantics(
                                header: true,
                                child: Text(context.l10n.polyPillMore,
                                    style: TextStyle(
                                        color: c.textPrimary,
                                        fontSize: 19,
                                        letterSpacing: -.4,
                                        fontWeight: FontWeight.w600)))),
                        const AppBottomSheetCloseButton(),
                      ])),
                  Flexible(
                      child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                            for (final (i, group) in groups.indexed) ...[
                              if (i > 0)
                                Divider(
                                    color: c.borderSubtle,
                                    height: 16,
                                    indent: 12,
                                    endIndent: 12),
                              for (final target in group)
                                _NavItem(
                                    key: ValueKey('wallet-more-${target.name}'),
                                    target: target,
                                    sheet: true,
                                    onSelect: (target) =>
                                        Navigator.pop(context, target)),
                            ],
                          ]))),
                ]))));
  }
}
