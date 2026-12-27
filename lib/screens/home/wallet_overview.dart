import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/analytics_provider.dart'
    show bitcoinBalanceStepsProvider;
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceStepsProvider;
import 'package:kute/screens/analytics/components/balance_history_chart.dart'
    show BalanceChartPlotHeight;
import 'package:kute/screens/shared/standing_orders_section.dart';
import 'package:kute/screens/home/wallet_composer.dart';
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
import 'package:kute/screens/shared/bitcoin_wallet_actions.dart';
import 'package:kute/screens/shared/investment_balance_header.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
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

/// Keep one pending input and one answer. A match always describes a view.
/// Typing, submitting and selecting shortcuts never start a money flow.
class _WalletOverviewState extends ConsumerState<WalletOverview> {
  final _query = TextEditingController();
  final _focus = FocusNode();
  final _canvas = FocusNode(skipTraversal: true);
  final _composerKey = GlobalKey();
  final _scroll = ScrollController();
  bool _collapsed = false;
  late WalletVocabulary _vocabulary;
  String? _locale;
  WalletRequest? _answer;
  String? _prompt;

  ScrollController get _controller => widget.controller ?? _scroll;

  bool get _enabled =>
      mounted &&
      TickerMode.getValuesNotifier(context).value.enabled &&
      ref.read(walletOverviewEnabled) &&
      ref.read(settingsProvider).activeWalletId == widget.wallet.id;

  @override
  void initState() {
    super.initState();
    _initialView();
    _focus.addListener(_onFocus);
  }

  void _initialView() {
    _answer = widget.initialAsset == null
        ? null
        : WalletRequest(WalletTask.balance, asset: widget.initialAsset);
    _prompt = null;
  }

  @override
  void didUpdateWidget(WalletOverview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.wallet.id != oldWidget.wallet.id ||
        widget.initialAsset != oldWidget.initialAsset) {
      _query.clear();
      _focus.unfocus();
      _initialView();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_locale != context.l10n.localeName) {
      _locale = context.l10n.localeName;
      _vocabulary = WalletVocabulary(context.l10n);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _query.dispose();
    _focus.dispose();
    _canvas.dispose();
    super.dispose();
  }

  void _onFocus() => setState(() {});
  void _top() {
    final scroll = _controller;
    if (scroll.hasClients && scroll.offset > 0) scroll.jumpTo(0);
  }

  WalletRequest _contextual(WalletRequest request) {
    final asset = _answer?.asset;
    if (asset == null || request.asset != null) return request;
    return switch (request.task) {
      WalletTask.activity ||
      WalletTask.chart ||
      WalletTask.convert ||
      WalletTask.pay ||
      WalletTask.receive =>
        WalletRequest(request.task, asset: asset, dollars: request.dollars),
      _ => request,
    };
  }

  void _show(WalletRequest request, {String? prompt}) {
    if (!_enabled) return;
    _canvas.requestFocus();
    _query.clear();
    _top();
    setState(() {
      _answer = request;
      _prompt = prompt;
    });
  }

  void _choose(WalletTask task) =>
      _show(_contextual(WalletRequest(task)), prompt: task.label(context.l10n));

  void _submit() {
    final input = _query.text.trim();
    final request = _vocabulary.match(input).request;
    if (request != null) {
      _show(_contextual(request), prompt: input);
    }
  }

  void _home() {
    _canvas.requestFocus();
    _query.clear();
    _top();
    if (widget.dismissLink != null) {
      widget.dismissLink!();
      return;
    }
    setState(() {
      _answer = null;
      _prompt = null;
    });
  }

  void _back() {
    if (_query.text.isNotEmpty || _focus.hasFocus) {
      _canvas.requestFocus();
      _query.clear();
      _top();
      setState(() {});
    } else {
      _home();
    }
  }

  void _scan() {
    if (!_enabled) return;
    _focus.unfocus();
    TrackingService.quickAction('scan', source: 'home');
    bitcoinScanDockAction(context, ref, widget.wallet).onTap?.call();
  }

  void _bitcoin() => _show(
      const WalletRequest(WalletTask.balance, asset: WalletAsset.bitcoin));
  void _dollars() => _show(
      const WalletRequest(WalletTask.balance, asset: WalletAsset.dollars));
  void _activity() => _show(const WalletRequest(WalletTask.activity));
  void _portfolio() => _show(const WalletRequest(WalletTask.investments));

  @override
  Widget build(BuildContext context) {
    final active = TickerMode.valuesOf(context).enabled;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final t = context.l10n;
    final editing = _query.text.trim().isNotEmpty;
    final match = _vocabulary.match(_query.text);
    final request = editing
        ? (match.request == null ? null : _contextual(match.request!))
        : _answer;
    final idle = !editing && request == null;
    final canGoHome = !idle || _focus.hasFocus || _query.text.isNotEmpty;
    final asset = request?.asset;

    final composer = WalletComposer(
        key: _composerKey,
        controller: _query,
        focusNode: _focus,
        hasResult: !idle,
        onChanged: (_) {
          _top();
          setState(() {});
        },
        onSubmit: _submit,
        onClear: _back,
        onMore: () {
          _focus.unfocus();
          showWalletMore(context, ref);
        },
        onScan: _scan,
        onActivity: () => _choose(WalletTask.activity));

    Widget body;
    if (idle) {
      body = _Welcome(
          balances: WalletBalances(
              bitcoin: widget.bitcoin,
              dollars: const _DollarsBalance(),
              onBitcoin: _bitcoin,
              onDollars: _dollars));
    } else if (request == null) {
      body = _Matches(tasks: match.suggestions, onChoose: _choose);
    } else {
      body = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (!editing && _prompt != null)
          _Question(text: visible ? _prompt! : request.task.label(t)),
        WalletTaskPanel(
            key: const ValueKey('wallet-task-panel'),
            request: request,
            bitcoin: widget.bitcoin,
            onRequest: _show,
            onMoney: (source, action) {
              if (!_enabled) return;
              _focus.unfocus();
              _query.clear();
              setState(() {});
              _openMoneyFlow(context, ref, widget.wallet, source, action);
            },
            onScan: _scan,
            onClear: _home),
      ]);
    }

    return KuteBarContextScope(
        active: active,
        barContext: const KuteBarContext.hidden(),
        child: Material(
            color: context.colors.background,
            child: PopScope(
              canPop: !active || !canGoHome,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop && active && canGoHome) _back();
              },
              child: CallbackShortcuts(
                bindings: {
                  if (active) ...{
                    const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
                        _focus.requestFocus,
                    const SingleActivator(LogicalKeyboardKey.keyK,
                        control: true): _focus.requestFocus,
                    if (canGoHome)
                      const SingleActivator(LogicalKeyboardKey.escape): _back,
                  },
                },
                child: Focus(
                  focusNode: _canvas,
                  autofocus: active,
                  child: LayoutBuilder(builder: (context, box) {
                    final wide = box.maxWidth >= 1000;
                    final pinned = wide && !_collapsed;
                    void menu() {
                      if (wide) {
                        setState(() => _collapsed = false);
                      } else {
                        _focus.unfocus();
                        showWalletSidebar(context, ref,
                            asset: asset,
                            homeSelected: idle,
                            onHome: _home,
                            onActivity: _activity,
                            onScan: _scan,
                            onPortfolio: _portfolio,
                            onBitcoin: _bitcoin,
                            onDollars: _dollars);
                      }
                    }

                    return Row(children: [
                      if (pinned)
                        SizedBox(
                            width: 262,
                            child: WalletSidebar(
                              asset: asset,
                              homeSelected: idle,
                              onHome: _home,
                              onClose: () => setState(() => _collapsed = true),
                              onActivity: _activity,
                              onScan: _scan,
                              onPortfolio: _portfolio,
                              onBitcoin: _bitcoin,
                              onDollars: _dollars,
                            )),
                      Expanded(
                          child: SafeArea(
                        left: !pinned,
                        child: WalletFrame(
                          controller: _controller,
                          onRefresh: widget.onRefresh,
                          toolbar: _Toolbar(
                              wallet: widget.wallet,
                              needsBackup: widget.needsBackup,
                              onMenu: pinned ? null : menu,
                              onBack: widget.dismissLink,
                              onReset: canGoHome ? _home : _focus.requestFocus),
                          body: body,
                          composer: composer,
                          suggestions:
                              idle ? _Shortcuts(onChoose: _choose) : null,
                        ),
                      )),
                    ]);
                  }),
                ),
              ),
            )));
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar(
      {required this.wallet,
      required this.needsBackup,
      required this.onMenu,
      required this.onReset,
      this.onBack});
  final WalletConfig wallet;
  final bool needsBackup;
  final VoidCallback? onMenu, onBack;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: IconButtonTheme(
        data: IconButtonThemeData(
            style: IconButton.styleFrom(
                foregroundColor: c.textPrimary,
                minimumSize: const Size.square(44),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)))),
        child: Row(children: [
          if (onBack != null)
            BackButton(onPressed: onBack)
          else if (onMenu != null)
            IconButton(
                key: const ValueKey('wallet-open-sidebar'),
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                icon: const Icon(Icons.menu_rounded, size: 23),
                onPressed: onMenu),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                key: const ValueKey('wallet-choose-account'),
                style: TextButton.styleFrom(
                    foregroundColor: c.textPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: const Size(44, 44),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                onPressed: () => showWalletMoneyActions(context,
                    source: 'home_plus', walletsOnly: true),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Flexible(
                      child: Text(
                          wallet.name.isEmpty ? t.accountWallet : wallet.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -.45))),
                  const SizedBox(width: 3),
                  Icon(Icons.keyboard_arrow_down_rounded,
                      color: c.textSecondary, size: 18),
                ]),
              ),
            ),
          ),
          if (needsBackup) const SecurityActionCard(inline: true),
          const _BalanceVisibility(),
          IconButton(
              key: const ValueKey('wallet-new-task'),
              tooltip: t.home,
              icon: const Icon(Icons.edit_square, size: 21),
              onPressed: onReset),
        ]),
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
  Widget build(BuildContext context) {
    if (context.dependOnInheritedWidgetOfExactType<_CompactFigure>() != null) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(value,
            style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w500,
                letterSpacing: -.35,
                fontFeatures: const [FontFeature.tabularFigures()])),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
              color: context.colors.textSecondary, fontSize: 14, height: 1.35)),
    ]);
  }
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

/// The compact balance line reuses both live figure providers. In a response
/// the same widget expands to include its fiat or availability breakdown.
class _CompactFigure extends InheritedWidget {
  const _CompactFigure({required super.child});
  @override
  bool updateShouldNotify(_CompactFigure oldWidget) => false;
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
    final t = context.l10n;
    Widget item(WalletAsset asset, Widget figure, VoidCallback action) {
      final usd = asset == WalletAsset.dollars;
      return Semantics(
        label: usd ? t.usdAccountTab : t.bitcoin,
        button: true,
        child: InkWell(
          key: ValueKey('account-tab-${asset.name}'),
          borderRadius: BorderRadius.circular(12),
          onTap: action,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              _CurrencyMark(usd: usd),
              const SizedBox(width: 8),
              Flexible(child: figure),
            ]),
          ),
        ),
      );
    }

    return _CompactFigure(
        child: Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 5,
      children: [
        item(WalletAsset.bitcoin, bitcoin, onBitcoin),
        item(WalletAsset.dollars, dollars, onDollars),
      ],
    ));
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome({required this.balances});
  final Widget balances;

  String _heading(AppLocalizations t) =>
      switch (t.localeName.split('_').first) {
        'bg' => 'Какво следва?',
        'cs' => 'Co dál?',
        'da' => 'Hvad nu?',
        'de' => 'Was steht an?',
        'el' => 'Τι ακολουθεί;',
        'es' => '¿Qué hacemos ahora?',
        'et' => 'Mis edasi?',
        'fi' => 'Mitä seuraavaksi?',
        'fr' => 'Que voulez-vous faire ?',
        'hr' => 'Što dalje?',
        'hu' => 'Mi a következő lépés?',
        'it' => 'Cosa vuoi fare?',
        'ja' => '次は何をしますか？',
        'lt' => 'Kas toliau?',
        'lv' => 'Ko darīsim tālāk?',
        'nl' => 'Wat wil je doen?',
        'pl' => 'Co dalej?',
        'pt' => 'O que vamos fazer?',
        'ro' => 'Ce urmează?',
        'sk' => 'Čo ďalej?',
        'sl' => 'Kaj sledi?',
        'sv' => 'Vad händer nu?',
        _ => 'What’s next?',
      };

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).height < 630;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      const SeedUnavailableBanner(),
      // At fractional scale the atlas can sample an adjacent cell's edge.
      ExcludeSemantics(
        child: ClipRect(
          child: Align(
            heightFactor: .96,
            widthFactor: 1,
            child: SalSprite(
              clip: 'idle',
              size: compact ? 68 : 88,
              fallback:
                  const Icon(Icons.account_balance_wallet_outlined, size: 38),
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Semantics(
          header: true,
          child: Text(_heading(context.l10n),
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: compact ? 27 : 32,
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                  height: 1.17,
                  letterSpacing: -1))),
      const SizedBox(height: 8),
      balances,
      const DepositWaitingLine(),
      const StandingOrdersSection(),
    ]);
  }
}

class _Shortcuts extends ConsumerWidget {
  const _Shortcuts({required this.onChoose});
  final ValueChanged<WalletTask> onChoose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
    final hasBitcoin = ref.watch(balanceNotifierProvider
        .select((s) => s.sparkBitcoinbalance + s.onChainBtcBalance > 0));
    final invested = visible && !split.stale && split.investedUsd > 0;
    final funded =
        visible && (hasBitcoin || (!split.stale && split.availableUsd > 0));
    return WalletSuggestions(tasks: [
      if (funded) WalletTask.pay,
      WalletTask.receive,
      if (!funded) WalletTask.pay,
      WalletTask.convert,
      if (invested) WalletTask.investments,
    ], onChoose: onChoose);
  }
}

class _Matches extends StatelessWidget {
  const _Matches({required this.tasks, required this.onChoose});
  final List<WalletTask> tasks;
  final ValueChanged<WalletTask> onChoose;

  @override
  Widget build(BuildContext context) => Column(children: [
        if (tasks.isEmpty) ...[
          Text(context.l10n.walletTasks.retry,
              style:
                  TextStyle(color: context.colors.textSecondary, fontSize: 16),
              textAlign: TextAlign.center),
          const SizedBox(height: 14),
        ],
        WalletSuggestions(
            tasks: tasks.isEmpty
                ? const [WalletTask.pay, WalletTask.receive, WalletTask.convert]
                : tasks.take(4).toList(),
            onChoose: onChoose),
      ]);
}

class _Question extends StatelessWidget {
  const _Question({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        key: const ValueKey('wallet-question'),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        margin: const EdgeInsetsDirectional.only(start: 32, bottom: 28),
        decoration: BoxDecoration(
            color: c.textPrimary.withValues(alpha: .075),
            borderRadius: BorderRadius.circular(19)),
        child: Text(text,
            style: TextStyle(fontSize: 16, height: 1.35, color: c.textPrimary)),
      ),
    );
  }
}

/// One scrollable reading column. The composer is centered on a wide empty
/// canvas and remains within thumb reach on phones and below every response.
class WalletFrame extends StatelessWidget {
  const WalletFrame(
      {super.key,
      required this.controller,
      required this.onRefresh,
      required this.toolbar,
      required this.body,
      required this.composer,
      this.suggestions});
  final ScrollController controller;
  final Future<void> Function() onRefresh;
  final Widget toolbar, body, composer;
  final Widget? suggestions;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return LayoutBuilder(builder: (context, box) {
      final spacious = box.maxWidth >= 600 && box.maxHeight >= 550;
      final centered = suggestions != null &&
          spacious &&
          MediaQuery.viewInsetsOf(context).bottom == 0;
      final side = box.maxWidth >= 600 ? 32.0 : 14.0;
      return Column(children: [
        toolbar,
        Expanded(
            child: Center(
                child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 784),
          child: Column(children: [
            Expanded(
                child: KuteRefreshIndicator(
              onRefresh: onRefresh,
              color: c.accent,
              backgroundColor: c.surface,
              child: LayoutBuilder(builder: (context, viewport) {
                final lead = centered ? 12.0 : 18.0;
                return SingleChildScrollView(
                  controller: controller,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: viewport.maxHeight),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(side, lead, side, 16),
                      child: Column(
                        mainAxisAlignment: centered
                            ? MainAxisAlignment.center
                            : suggestions == null
                                ? MainAxisAlignment.start
                                : MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (!centered && suggestions != null)
                            const SizedBox.shrink(),
                          body,
                          if (centered) ...[
                            const SizedBox(height: 24),
                            composer,
                          ],
                          if (suggestions != null) ...[
                            Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: suggestions),
                            if (centered) const SizedBox(height: 64),
                          ]
                        ],
                      ),
                    ),
                  ),
                );
              }),
            )),
            if (!centered)
              ConstrainedBox(
                constraints: BoxConstraints(
                    maxHeight: (box.maxHeight - 80).clamp(0, 248)),
                child: SingleChildScrollView(
                  primary: false,
                  padding:
                      EdgeInsets.fromLTRB(side, 4, side, spacious ? 28 : 12),
                  child: composer,
                ),
              ),
          ]),
        ))),
      ]);
    });
  }
}
