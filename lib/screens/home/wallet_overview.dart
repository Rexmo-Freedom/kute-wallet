import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/shell_wallet_provider.dart';
import 'package:kute/screens/activity/activity_history_screen.dart';
import 'package:kute/screens/home/components/seed_unavailable_banner.dart';
import 'package:kute/screens/home/components/wallet_cards.dart';
import 'package:kute/screens/home/home_wallet_switcher.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/bitcoin_wallet_actions.dart';
import 'package:kute/screens/shared/investment_balance_header.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_refresh_indicator.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/screens/shared/no_activity_state.dart';
import 'package:kute/screens/shared/transactions_builder.dart';
import 'package:kute/screens/shared/wallet_money_actions.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Only the spending account owns the combined balance and market routes.
final walletOverviewEnabled = Provider<bool>((ref) =>
    ref.watch(shellWalletProvider) == null &&
    ref.watch(
        settingsProvider.select((s) => s.activeWallet?.isSparkWallet == true)));

class WalletOverview extends ConsumerWidget {
  const WalletOverview(
      {super.key,
      required this.wallet,
      required this.bitcoin,
      required this.controller,
      required this.needsBackup,
      required this.onRefresh});

  final ScrollController controller;
  final WalletConfig wallet;
  final Widget bitcoin;
  final bool needsBackup;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final c = context.colors;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    void activity() =>
        showActivityHistory(context, source: 'home', scope: ActivityScope.all);
    void more() => showWalletMore(context, ref);
    void scan() {
      TrackingService.quickAction('scan', source: 'home');
      bitcoinScanDockAction(context, ref, wallet).onTap?.call();
    }

    void dollars() {
      TrackingService.homeActionTapped('usd');
      openInvestmentsOnDefaultTab(ref);
      context.go(investmentsTabLocation(InvestmentsTab.activity));
    }

    return KuteBarContextScope(
      active: TickerMode.valuesOf(context).enabled,
      barContext: const KuteBarContext.hidden(),
      child: Material(
        color: c.background,
        child: SafeArea(
          child: WalletFrame(
            onHome: () {
              if (controller.hasClients) {
                controller.animateTo(0,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut);
              }
            },
            onScan: scan,
            onMore: more,
            onActivity: activity,
            onDollars: dollars,
            reminder:
                needsBackup ? const SecurityActionCard(inline: true) : null,
            header: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                      child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: c.textPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: const Size(44, 48)),
                    onPressed: () => showWalletMoneyActions(context,
                        source: 'home_plus', walletsOnly: true),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Flexible(
                          child: Text(
                              wallet.name.isEmpty
                                  ? t.accountWallet
                                  : wallet.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -.5))),
                      const SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down_rounded,
                          color: c.textSecondary, size: 21),
                    ]),
                  )),
                  IconButton(
                      tooltip: t.balance,
                      color: c.textPrimary,
                      icon: Icon(
                          visible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 22),
                      onPressed: () => cycleBalancePrivacyTracked(ref,
                          surface: 'home_hero')),
                ]),
            body: KuteRefreshIndicator(
              onRefresh: onRefresh,
              color: c.accent,
              backgroundColor: c.surface,
              child: CustomScrollView(
                controller: controller,
                key: PageStorageKey('wallet-overview-${wallet.id}'),
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                slivers: [
                  SliverPadding(
                      padding: const EdgeInsets.only(top: 22),
                      sliver: SliverList.list(children: [
                        const SeedUnavailableBanner(),
                        WalletBalances(
                            bitcoin: bitcoin,
                            dollars: const _DollarsBalance(),
                            onBitcoin: () => showWalletGoals(context),
                            onDollars: dollars),
                        const SizedBox(height: 16),
                        WalletActions(
                          send: () => _chooseAsset(context, ref, 'send'),
                          receive: () => _chooseAsset(context, ref, 'receive'),
                          convert: () {
                            TrackingService.quickAction('swap', source: 'home');
                            UsdAccountActionBar.swap(context);
                          },
                        ),
                        const SizedBox(height: 20),
                        const DepositWaitingLine(),
                      ])),
                  _RecentActivity(onOpen: activity),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _chooseAsset(
      BuildContext context, WidgetRef ref, String id) async {
    final t = context.l10n;
    final dollars = await showAppBottomSheet<bool>(
      context: context,
      builder: (ctx) => KuteBarContextScope(
        barContext: const KuteBarContext.hidden(),
        child: AppBottomSheetContainer(
          child: Material(
              type: MaterialType.transparency,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AppBottomSheetHeader(
                    title: id == 'send' ? t.send : t.receive,
                    compact: true,
                    trailing: const AppBottomSheetCloseButton()),
                for (final usd in [false, true])
                  ListTile(
                    leading: _CurrencyMark(usd: usd),
                    title: Text(usd ? t.usdAccountTab : t.bitcoin),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pop(ctx, usd),
                  ),
                const SizedBox(height: 20),
              ])),
        ),
      ),
    );
    if (dollars == null ||
        !context.mounted ||
        !ref.read(walletOverviewEnabled) ||
        ref.read(settingsProvider).activeWalletId != wallet.id) {
      return;
    }
    final actions = dollars
        ? UsdAccountActionBar.moneyActions(context)
        : bitcoinWalletDockActions(context, ref, wallet);
    final action = actions.firstWhere((a) => a.trackingId == id);
    TrackingService.quickAction(id,
        source: dollars ? kUsdSurfaceSource : 'home');
    action.onTap?.call();
  }
}

class _RecentActivity extends ConsumerWidget {
  const _RecentActivity({required this.onOpen});
  final VoidCallback onOpen;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final items = watchAllActivity(ref, scope: ActivityScope.all);
    final emptyHeight =
        (MediaQuery.sizeOf(context).height * .38).clamp(170.0, 440.0);
    return SliverToBoxAdapter(
        child: Column(children: [
      if (items.entries.isNotEmpty)
        Row(children: [
          Expanded(
              child: Text(context.l10n.activity,
                  style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600))),
          TextButton(
              onPressed: onOpen,
              child: Text(context.l10n.seeAll,
                  style: TextStyle(color: c.textSecondary))),
        ]),
      ActivityRowStyle(
          compact: true,
          child: AllActivityPreview(
              scope: ActivityScope.all,
              plainRows: true,
              emptyState: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: emptyHeight),
                  child: const NoActivityState(
                      compact: true,
                      salSize: 106,
                      titleSize: 16,
                      titleWeight: FontWeight.w500,
                      padding: EdgeInsets.symmetric(vertical: 22))))),
    ]));
  }
}

class _DollarsBalance extends ConsumerWidget {
  const _DollarsBalance();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = InvestmentBalanceHeader.oneBalanceFigure(ref);
    final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final lines = InvestmentBalanceHeader.inFlightLines(
        context, ref.watch(oneBalanceProvider), formatDollars);
    final t = context.l10n;
    return WalletFigure(
        value: total.text,
        detail: !visible
            ? '••••••'
            : total.stale
                ? t.syncing
                : [
                    '${t.available} ${formatDollars(split.availableUsd)}',
                    if (split.investedUsd > 0)
                      '${t.betInvested} ${formatDollars(split.investedUsd)}',
                    ...lines
                  ].join(' · '));
  }
}

class WalletFigure extends StatelessWidget {
  const WalletFigure({super.key, required this.value, required this.detail});
  final String value;
  final String detail;
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value,
                style: TextStyle(
                    color: context.colors.textPrimary,
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.25,
                    height: 1.18,
                    fontFeatures: const [FontFeature.tabularFigures()]))),
        const SizedBox(height: 5),
        Text(detail,
            style: TextStyle(
                color: context.colors.textSecondary,
                fontSize: 14,
                height: 1.35)),
      ]);
}

class _CurrencyMark extends StatelessWidget {
  const _CurrencyMark({required this.usd});
  final bool usd;
  @override
  Widget build(BuildContext context) => CircleAvatar(
      radius: 12,
      backgroundColor: usd ? const Color(0xff16865e) : const Color(0xfff7931a),
      child: Icon(
          usd ? Icons.attach_money_rounded : Icons.currency_bitcoin_rounded,
          color: Colors.white,
          size: 18));
}

class WalletBalances extends StatelessWidget {
  const WalletBalances(
      {super.key,
      required this.bitcoin,
      required this.dollars,
      required this.onBitcoin,
      required this.onDollars});
  final Widget bitcoin, dollars;
  final VoidCallback onBitcoin, onDollars;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    Widget item(bool usd) => InkWell(
        onTap: usd ? onDollars : onBitcoin,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                _CurrencyMark(usd: usd),
                const SizedBox(width: 7),
                Flexible(
                    child: Text(
                        usd ? context.l10n.usdAccountTab : context.l10n.bitcoin,
                        style: TextStyle(
                            color: c.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w500))),
                Icon(Icons.chevron_right_rounded,
                    color: c.textTertiary, size: 18),
              ]),
              const SizedBox(height: 13),
              usd ? dollars : bitcoin,
            ])));
    return LayoutBuilder(builder: (context, box) {
      if (box.maxWidth < 300 ||
          MediaQuery.textScalerOf(context).scale(16) > 21) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [item(false), item(true)]);
      }
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: item(false)),
        const SizedBox(width: 12),
        Expanded(child: item(true))
      ]);
    });
  }
}

/// The same content column survives rotation and split view. A wide window
/// moves navigation into a collapsible rail without shrinking the balance.
class WalletFrame extends StatefulWidget {
  const WalletFrame(
      {super.key,
      required this.header,
      required this.body,
      this.reminder,
      required this.onHome,
      required this.onScan,
      required this.onMore,
      required this.onActivity,
      required this.onDollars});
  final Widget header, body;
  final Widget? reminder;
  final VoidCallback onHome, onScan, onMore, onActivity, onDollars;
  @override
  State<WalletFrame> createState() => _WalletFrameState();
}

class _WalletFrameState extends State<WalletFrame> {
  bool collapsed = false;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = context.l10n;
    return LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= 900;
      final rail = wide && (box.maxWidth < 1080 || collapsed);
      final inset = box.maxWidth >= 600 ? 32.0 : 20.0;
      Widget navItem(String label, Widget icon, VoidCallback action,
          {bool active = false}) {
        final selected = active && wide
            ? c.textPrimary.withValues(alpha: .06)
            : Colors.transparent;
        final mark = IconTheme(
            data: IconThemeData(color: c.textPrimary, size: 22), child: icon);
        if (rail || !wide) {
          return Semantics(
              selected: active,
              child: IconButton(
                  tooltip: label,
                  style: IconButton.styleFrom(
                      backgroundColor: selected,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      minimumSize: Size(wide ? 48 : 68, 48)),
                  onPressed: action,
                  icon: mark));
        }
        return Padding(
            padding: const EdgeInsets.only(bottom: 3),
            child: ListTile(
                selected: active,
                selectedTileColor: selected,
                selectedColor: c.textPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                minTileHeight: 48,
                minLeadingWidth: 34,
                horizontalTitleGap: 14,
                leading: SizedBox(width: 34, child: Center(child: mark)),
                title: Text(label,
                    style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 15,
                        fontWeight:
                            active ? FontWeight.w600 : FontWeight.w400)),
                onTap: action));
      }

      final home = navItem(
          t.home,
          const SalSprite(
            clip: 'idle',
            size: 34,
            fallback: Icon(Icons.home_outlined),
          ),
          widget.onHome,
          active: true);
      final scan = navItem(
          t.scan, const Icon(Icons.qr_code_scanner_rounded), widget.onScan);
      final more = navItem(
          t.polyPillMore, const WalletMoreGlyph(size: 19), widget.onMore);
      return Row(children: [
        if (wide)
          SizedBox(
              width: rail ? 78 : 234,
              child: Material(
                  color: c.textPrimary.withValues(alpha: .035),
                  child: ListView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      children: [
                        home,
                        navItem(
                            t.usdAccountTab,
                            const Icon(Icons.attach_money_rounded),
                            widget.onDollars),
                        navItem(t.activity, const Icon(Icons.history_rounded),
                            widget.onActivity),
                        scan,
                        more,
                      ]))),
        Expanded(
            child: Column(children: [
          Padding(
              padding:
                  EdgeInsets.fromLTRB(wide ? 14 : inset - 8, 6, inset - 8, 4),
              child: Row(children: [
                if (box.maxWidth >= 1080)
                  IconButton(
                      tooltip: MaterialLocalizations.of(context)
                          .openAppDrawerTooltip,
                      onPressed: () => setState(() => collapsed = !collapsed),
                      icon: Icon(Icons.view_sidebar_outlined,
                          size: 22, color: c.textSecondary)),
                Expanded(child: widget.header),
              ])),
          Expanded(
              child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 744),
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: inset),
                          child: widget.body)))),
          if (MediaQuery.viewInsetsOf(context).bottom == 0) ...[
            if (widget.reminder != null)
              Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: widget.reminder!),
            if (!wide)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 390),
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, bottom: 10),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        home,
                        scan,
                        more,
                      ]),
                ),
              ),
          ],
        ])),
      ]);
    });
  }
}
