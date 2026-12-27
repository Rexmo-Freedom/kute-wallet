import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/refresh_everything_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/shell_wallet_provider.dart';
import 'package:kute/providers/wallet_backup_provider.dart';
import 'package:kute/screens/activity/activity_history_screen.dart';
import 'package:kute/screens/analytics/components/home_analytics_widget.dart'
    show BitcoinBalanceHistory;
import 'package:kute/screens/home/components/seed_unavailable_banner.dart';
import 'package:kute/screens/home/components/wallet_cards.dart';
import 'package:kute/screens/home/home_wallet_switcher.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/home/wallet_task.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/bitcoin_wallet_actions.dart';
import 'package:kute/screens/shared/investment_balance_header.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_glass.dart';
import 'package:kute/screens/shared/kute_refresh_indicator.dart';
import 'package:kute/screens/shared/money_movement_sheet.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/transactions_builder.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/screens/shared/wallet_money_actions.dart';
import 'package:kute/screens/usd/components/dollars_activity_tab.dart';
import 'package:kute/screens/usd/components/usd_balance_chart.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

export 'package:kute/screens/home/wallet_task.dart' show WalletAsset;

part 'wallet_task_panel.dart';

/// Only the spending account owns the combined balance and market routes.
final walletOverviewEnabled = Provider<bool>((ref) =>
    ref.watch(shellWalletProvider) == null &&
    ref.watch(
        settingsProvider.select((s) => s.activeWallet?.isSparkWallet == true)));

const bitcoinAccountLocation = '/home?asset=bitcoin';

/// Keep the shell's navigation and the account it frames in sync.
final walletDollarsEnabled = Provider<bool>((ref) {
  if (!ref.watch(walletOverviewEnabled)) return false;
  final tab = ref.watch(investmentsTabProvider);
  return tab == InvestmentsTab.activity || tab == InvestmentsTab.positions;
});

class WalletOverview extends ConsumerStatefulWidget {
  const WalletOverview(
      {super.key,
      required this.wallet,
      required this.bitcoin,
      this.controller,
      this.initialAsset,
      this.dismissLink,
      required this.needsBackup,
      required this.onRefresh});

  final ScrollController? controller;
  final WalletAsset? initialAsset;
  final VoidCallback? dismissLink;
  final WalletConfig wallet;
  final Widget bitcoin;
  final bool needsBackup;
  final Future<void> Function() onRefresh;

  @override
  ConsumerState<WalletOverview> createState() => _WalletOverviewState();
}

/// There is one wallet. A balance is a filter on the actions and timeline,
/// never a link to a second copy of this view.
class _WalletOverviewState extends ConsumerState<WalletOverview> {
  late WalletAsset? _asset = widget.initialAsset;
  void _select(WalletAsset? asset) {
    if (asset == null && widget.dismissLink != null) {
      widget.dismissLink!();
      return;
    }
    setState(() => _asset = asset);
    final controller = widget.controller;
    if (controller != null && controller.hasClients && controller.offset > 0) {
      if (MediaQuery.disableAnimationsOf(context)) {
        controller.jumpTo(0);
      } else {
        controller.animateTo(0,
            duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final wallet = widget.wallet;
    final asset = _asset;
    final scope = switch (asset) {
      WalletAsset.dollars => ActivityScope.investments,
      WalletAsset.bitcoin => ActivityScope.bitcoin,
      null => ActivityScope.all,
    };
    final t = context.l10n;
    final c = context.colors;
    void activity() =>
        showActivityHistory(context, source: 'home', scope: scope);
    void more() => showWalletMore(context, ref);
    void scan() {
      TrackingService.quickAction('scan', source: 'home');
      bitcoinScanDockAction(context, ref, wallet).onTap?.call();
    }

    void toggle(WalletAsset value) => _select(value == asset ? null : value);

    final balances = WalletBalances(
        selected: asset,
        bitcoin: widget.bitcoin,
        dollars: const _DollarsBalance(),
        onBitcoin: () => toggle(WalletAsset.bitcoin),
        onDollars: () => toggle(WalletAsset.dollars));
    return KuteBarContextScope(
      active: TickerMode.valuesOf(context).enabled,
      barContext: const KuteBarContext.hidden(),
      child: Material(
        color: c.background,
        child: SafeArea(
          child: WalletFrame(
            wallet: wallet,
            bitcoin: widget.bitcoin,
            asset: asset,
            onHome: () => _select(null),
            onScan: scan,
            onMore: more,
            onActivity: activity,
            onBitcoin: () => _select(WalletAsset.bitcoin),
            onDollars: () => _select(WalletAsset.dollars),
            reminder: widget.needsBackup
                ? const SecurityActionCard(inline: true)
                : null,
            header: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (widget.dismissLink != null)
                    BackButton(onPressed: widget.dismissLink),
                  Expanded(
                      child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TextButton(
                            style: TextButton.styleFrom(
                                foregroundColor: c.textPrimary,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                minimumSize: const Size(44, 48)),
                            onPressed: () => showWalletMoneyActions(context,
                                source: 'home_plus', walletsOnly: true),
                            child:
                                Row(mainAxisSize: MainAxisSize.min, children: [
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
                          ))),
                  const _BalanceVisibility(),
                ]),
            body: KuteRefreshIndicator(
              onRefresh: widget.onRefresh,
              color: c.accent,
              backgroundColor: c.surface,
              child: CustomScrollView(
                controller: widget.controller,
                key: PageStorageKey('wallet-overview-${wallet.id}'),
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                slivers: [
                  SliverPadding(
                      padding: const EdgeInsets.only(top: 22),
                      sliver: SliverList.list(children: [
                        const SeedUnavailableBanner(),
                        balances,
                        if (asset == null) ...[
                          const DepositWaitingLine(),
                          const _HomeTasks(),
                        ] else
                          _AssetTools(asset: asset, wallet: wallet),
                      ])),
                  _RecentActivity(scope: scope, onOpen: activity),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BalanceVisibility extends ConsumerWidget {
  const _BalanceVisibility();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    return IconButton(
      tooltip: context.l10n.balance,
      color: context.colors.textPrimary,
      icon: Icon(
          visible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 22),
      onPressed: () => cycleBalancePrivacyTracked(ref, surface: 'home_hero'),
    );
  }
}

/// Existing links from receipts and the market browsers start the same
/// overview with the linked currency expanded.
class WalletAccountPage extends ConsumerWidget {
  const WalletAccountPage.bitcoin({super.key, required this.balance})
      : asset = WalletAsset.bitcoin;
  const WalletAccountPage.dollars({super.key, required this.balance})
      : asset = WalletAsset.dollars;
  final Widget balance;
  final WalletAsset asset;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(settingsProvider.select((s) => s.activeWallet));
    if (wallet == null || !ref.watch(walletOverviewEnabled)) {
      return const SizedBox.shrink();
    }
    final usd = asset == WalletAsset.dollars;
    return WalletOverview(
      key: ValueKey((wallet.id, asset)),
      wallet: wallet,
      initialAsset: asset,
      needsBackup: ref.watch(pendingSpendingWalletBackupProvider) != null,
      bitcoin: balance,
      dismissLink: () {
        if (usd) {
          TrackingService.screenView('tab_home');
          TrackingService.track('shell_tab_changed',
              params: {'from_tab': 'usd', 'to_tab': 'home', 'method': 'tap'});
        }
        context.go('/home');
      },
      onRefresh: () => usd
          ? ref.read(refreshEverythingProvider)(RefreshTrigger(
              kUsdSurfaceSource,
              tab: InvestmentsTab.activity.key))
          : ref.read(refreshEverythingProvider).home(),
    );
  }
}

/// Shortcuts and the expanded account always use the same wallet-scoped
/// entry points, including the native review and confirmation screens.
void _openMoneyFlow(BuildContext context, WidgetRef ref, WalletConfig wallet,
    WalletAsset source, WalletRequest request) {
  if (!ref.read(walletOverviewEnabled) ||
      ref.read(settingsProvider).activeWalletId != wallet.id) {
    return;
  }
  final usd = source == WalletAsset.dollars;
  final id = switch (request.task) {
    WalletTask.convert => 'swap',
    WalletTask.pay => 'send',
    WalletTask.receive => 'receive',
    _ => null,
  };
  if (id == null) return;
  TrackingService.quickAction(id, source: usd ? kUsdSurfaceSource : 'home');
  if (request.task == WalletTask.convert) {
    showOwnMoneyMove(context,
        from: usd ? MoneyMovementAccount.dollars : MoneyMovementAccount.bitcoin,
        entrySource: kUsdHomeSwapSource,
        initialTargetUsd: request.dollars);
    return;
  }
  final actions = usd
      ? UsdAccountActionBar.moneyActions(context)
      : bitcoinWalletDockActions(context, ref, wallet);
  actions.firstWhere((a) => a.trackingId == id).onTap?.call();
}

class _AssetTools extends ConsumerWidget {
  const _AssetTools({required this.asset, required this.wallet});
  final WalletAsset asset;
  final WalletConfig wallet;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final c = context.colors;
    final usd = asset == WalletAsset.dollars;
    void run(WalletTask task) =>
        _openMoneyFlow(context, ref, wallet, asset, WalletRequest(task));
    return Column(children: [
      const SizedBox(height: 14),
      WalletActions(
          send: () => run(WalletTask.pay),
          receive: () => run(WalletTask.receive),
          convert: () => run(WalletTask.convert)),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(
            child: ListTile(
          key: const ValueKey('wallet-account-details'),
          contentPadding: const EdgeInsets.symmetric(horizontal: 6),
          minLeadingWidth: 22,
          horizontalTitleGap: 12,
          leading: Icon(
              usd ? Icons.pie_chart_outline_rounded : Icons.flag_outlined,
              color: c.textSecondary,
              size: 21),
          title: Text(usd ? t.walletPortfolioAction : t.balanceGoalsHeading,
              style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)),
          trailing: Icon(Icons.chevron_right_rounded,
              color: c.textTertiary, size: 20),
          onTap: () => usd
              ? UsdAccountActionBar.openPortfolioFromBalance(context)
              : showWalletGoals(context),
        )),
        IconButton(
            tooltip: t.charts,
            onPressed: () => _chart(context, asset),
            icon: Icon(Icons.show_chart_rounded, color: c.textSecondary))
      ]),
      Divider(height: 1, color: c.borderSubtle),
      if (usd)
        const DollarsActivityTab(inline: true)
      else
        const DepositWaitingLine(),
      const SizedBox(height: 12),
    ]);
  }

  static void _chart(BuildContext context, WalletAsset asset) {
    final usd = asset == WalletAsset.dollars;
    showAppBottomSheet<void>(
      context: context,
      builder: (context) => AppBottomSheetContainer(
        maxHeight: .92,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            AppBottomSheetHeader(
              // The Dollars series is cash on the spending account only.
              title: usd
                  ? '${context.l10n.usdAccountTab} · ${context.l10n.ledgerHlCash}'
                  : context.l10n.bitcoin,
              compact: true,
              trailing: const AppBottomSheetCloseButton(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: usd
                  ? const UsdBalanceChart(framed: false)
                  : Consumer(
                      builder: (_, ref, __) => BitcoinBalanceHistory(
                          btcFormat: ref.watch(
                              settingsProvider.select((s) => s.btcFormat)))),
            ),
          ]),
        ),
      ),
    );
  }
}

class _RecentActivity extends ConsumerWidget {
  const _RecentActivity({required this.onOpen, this.scope = ActivityScope.all});
  final VoidCallback onOpen;
  final ActivityScope scope;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final items = watchAllActivity(ref, scope: scope);
    return SliverToBoxAdapter(
        child: Column(children: [
      if (items.entries.isNotEmpty)
        ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(children: [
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
            ])),
      ActivityRowStyle(
          compact: true,
          child: AllActivityPreview(
              scope: scope,
              includeStandingOrders: scope != ActivityScope.investments,
              plainRows: true,
              emptyState: const SizedBox(height: 16))),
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
        SizedBox(
            height: MediaQuery.textScalerOf(context).scale(36) * 1.18,
            child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(value,
                    style: TextStyle(
                        color: context.colors.textPrimary,
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1.25,
                        height: 1.18,
                        fontFeatures: const [FontFeature.tabularFigures()])))),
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
      this.selected,
      required this.bitcoin,
      required this.dollars,
      required this.onBitcoin,
      required this.onDollars});
  final Widget bitcoin, dollars;
  final WalletAsset? selected;
  final VoidCallback onBitcoin, onDollars;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    Widget item(bool usd, {bool stacked = false}) {
      final current = usd ? WalletAsset.dollars : WalletAsset.bitcoin;
      final open = selected == current;
      return Semantics(
          expanded: open,
          child: InkWell(
              key: ValueKey('account-tab-${current.name}'),
              onTap: usd ? onDollars : onBitcoin,
              borderRadius: BorderRadius.circular(18),
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          _CurrencyMark(usd: usd),
                          const SizedBox(width: 7),
                          Flexible(
                              child: Text(
                                  usd
                                      ? context.l10n.usdAccountTab
                                      : context.l10n.bitcoin,
                                  style: TextStyle(
                                      color: c.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500))),
                          Icon(
                              open
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: open ? c.textPrimary : c.textSecondary,
                              size: 18),
                        ]),
                        const SizedBox(height: 13),
                        usd ? dollars : bitcoin,
                        if (stacked) const SizedBox(height: 8),
                        if (stacked)
                          ColoredBox(
                              color: open ? c.textPrimary : c.borderSubtle,
                              child: const SizedBox(
                                  height: 2, width: double.infinity)),
                      ]))));
    }

    return LayoutBuilder(builder: (context, box) {
      if (box.maxWidth < 300 ||
          MediaQuery.textScalerOf(context).scale(16) > 21) {
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [item(false, stacked: true), item(true, stacked: true)]);
      }
      return Column(children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: item(false)),
          const SizedBox(width: 12),
          Expanded(child: item(true))
        ]),
        Row(children: [
          for (final asset in WalletAsset.values) ...[
            if (asset == WalletAsset.dollars) const SizedBox(width: 12),
            Expanded(
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ColoredBox(
                        color:
                            selected == asset ? c.textPrimary : c.borderSubtle,
                        child: const SizedBox(height: 2)))),
          ],
        ]),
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
      required this.onBitcoin,
      required this.onDollars,
      this.wallet,
      this.bitcoin,
      this.asset});

  final WalletConfig? wallet;
  final Widget? bitcoin;
  final WalletAsset? asset;
  final VoidCallback onBitcoin;
  final Widget header, body;
  final Widget? reminder;
  final VoidCallback onHome, onScan, onMore, onActivity, onDollars;
  @override
  State<WalletFrame> createState() => _WalletFrameState();
}

class _WalletFrameState extends State<WalletFrame> {
  final _query = TextEditingController();
  final _focus = FocusNode();
  WalletTask? _selected;
  late WalletVocabulary _vocabulary;
  String? _locale;

  bool get _active =>
      widget.wallet != null &&
      (_focus.hasFocus || _query.text.isNotEmpty || _selected != null);

  @override
  void initState() {
    super.initState();
    _focus.addListener(_focusChanged);
  }

  void _edit(String _) => setState(() => _selected = null);

  void _focusChanged() => setState(() {});

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = context.l10n.localeName;
    if (_locale != locale) {
      _vocabulary = WalletVocabulary(context.l10n);
      _locale = locale;
    }
  }

  @override
  void dispose() {
    _query.dispose();
    _focus.dispose();
    super.dispose();
  }

  void choose(WalletTask task) {
    _focus.unfocus();
    final label = task.label(context.l10n);
    _query.value = TextEditingValue(
        text: label,
        selection: TextSelection(baseOffset: 0, extentOffset: label.length));
    setState(() => _selected = task);
  }

  void _close() {
    _focus.unfocus();
    _query.clear();
    setState(() => _selected = null);
  }

  void _leave(VoidCallback action) {
    if (_active) _close();
    action();
  }

  bool collapsed = false;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = context.l10n;
    final enabled = widget.wallet != null;
    final active = _active;
    final editing = active && (_selected == null || _focus.hasFocus);
    final match = _selected == null
        ? _vocabulary.match(_query.text)
        : (
            request: WalletRequest(_selected!),
            suggestions: const <WalletTask>[]
          );
    final frame = LayoutBuilder(builder: (context, box) {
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
                      minimumSize: Size(wide || enabled ? 48 : 68, 48)),
                  onPressed: () => _leave(action),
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
                onTap: () => _leave(action)));
      }

      final home = navItem(
          t.home,
          const SalSprite(
            clip: 'idle',
            size: 34,
            fallback: Icon(Icons.home_outlined),
          ),
          widget.onHome,
          active: widget.asset == null);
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
                            t.bitcoin,
                            const Icon(Icons.currency_bitcoin_rounded),
                            widget.onBitcoin,
                            active: widget.asset == WalletAsset.bitcoin),
                        navItem(
                            t.usdAccountTab,
                            const Icon(Icons.attach_money_rounded),
                            widget.onDollars,
                            active: widget.asset == WalletAsset.dollars),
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
                if (editing)
                  Expanded(
                      child: Row(children: [
                    BackButton(color: c.textPrimary, onPressed: _close),
                    Expanded(
                        child: Text(
                            widget.wallet!.name.isEmpty
                                ? t.accountWallet
                                : widget.wallet!.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -.5,
                                color: c.textPrimary))),
                    const _BalanceVisibility(),
                  ]))
                else
                  Expanded(child: widget.header),
              ])),
          Expanded(
              child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 744),
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: inset),
                          child: active
                              ? _TaskPanel(
                                  frame: this,
                                  match: match,
                                  query: _query.text.trim())
                              : widget.body)))),
          if (!editing && MediaQuery.viewInsetsOf(context).bottom == 0) ...[
            if (widget.reminder != null)
              Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: widget.reminder!),
            if (!wide && !enabled)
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
          if (enabled)
            ConstrainedBox(
                key: const ValueKey('wallet-command-dock'),
                constraints: const BoxConstraints(maxWidth: 744),
                child: Padding(
                    padding: EdgeInsets.fromLTRB(
                        wide ? inset : 8, 8, wide ? inset : 8, wide ? 24 : 10),
                    child: Row(children: [
                      SizedBox(child: !wide && !editing ? home : null),
                      Expanded(child: _TaskBar(frame: this, wide: wide)),
                      SizedBox(child: !wide && !editing ? more : null),
                    ]))),
        ])),
      ]);
    });
    if (!enabled) return frame;
    final intercept = active || widget.asset != null;
    void back() => active ? _close() : widget.onHome();
    return CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
              _focus.requestFocus,
          const SingleActivator(LogicalKeyboardKey.keyK, control: true):
              _focus.requestFocus,
          if (intercept) const SingleActivator(LogicalKeyboardKey.escape): back,
        },
        child: PopScope(
            canPop: !intercept,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && intercept) back();
            },
            child: Focus(
                autofocus: TickerMode.valuesOf(context).enabled,
                skipTraversal: true,
                child: frame)));
  }
}
