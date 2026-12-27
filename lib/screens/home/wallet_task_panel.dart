part of 'wallet_overview.dart';

/// One wallet response in the conversation. These views read the same
/// providers as the original account screens. Only an explicit tap may
/// hand a request to the wallet's native transaction flow.
class WalletTaskPanel extends ConsumerWidget {
  const WalletTaskPanel({
    super.key,
    required this.request,
    required this.bitcoin,
    required this.onRequest,
    required this.onMoney,
    required this.onScan,
    required this.onClear,
  });

  final WalletRequest request;
  final Widget bitcoin;
  final ValueChanged<WalletRequest> onRequest;
  final void Function(WalletAsset, WalletRequest) onMoney;
  final VoidCallback onScan;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final task = request.task;
    final asset = request.asset;
    final accounts = asset == null ? WalletAsset.values : [asset];
    final amount = request.dollars;
    final detail = amount == null
        ? null
        : ref.watch(settingsProvider.select((s) => s.balanceVisible))
            ? formatDollars(amount)
            : '••••••';
    String name(WalletAsset a) =>
        a == WalletAsset.bitcoin ? t.bitcoin : t.usdAccountTab;
    Widget figure(WalletAsset a) =>
        a == WalletAsset.bitcoin ? bitcoin : const _DollarsBalance();
    final title = switch (task) {
      WalletTask.pay => t.sendFromPickerTitle,
      WalletTask.receive => t.receiveInto,
      WalletTask.goals => t.bitcoin,
      WalletTask.scan => t.send,
      WalletTask.investments || WalletTask.available => t.usdAccountTab,
      WalletTask.activity =>
        asset == null ? t.activity : '${name(asset)} · ${t.activity}',
      WalletTask.balance ||
      WalletTask.chart =>
        asset == null ? task.label(t) : name(asset),
      _ => task.label(t),
    };

    Widget accountChoice(WalletAsset a, {bool money = false}) {
      final usd = a == WalletAsset.dollars;
      final other = usd ? WalletAsset.bitcoin : WalletAsset.dollars;
      return _ResponseLink(
        key: ValueKey('wallet-open-${a.name}'),
        leading: _CurrencyMark(usd: usd),
        label: task == WalletTask.convert
            ? '${name(a)} → ${name(other)}'
            : name(a),
        detail: detail,
        onTap: money
            ? () => onMoney(a, request)
            : () => onRequest(WalletRequest(task, asset: a)),
      );
    }

    final scan = _ResponseLink(
        key: const ValueKey('wallet-option-scan'),
        leading: const Icon(Icons.qr_code_scanner_rounded),
        label: t.scan,
        onTap: onScan);

    List<Widget> answer() {
      switch (task) {
        case WalletTask.pay:
        case WalletTask.receive:
        case WalletTask.convert:
          return [
            for (final a in accounts) accountChoice(a, money: true),
            if (task == WalletTask.pay && asset != WalletAsset.dollars) scan,
          ];
        case WalletTask.available:
        case WalletTask.investments:
          return [
            _DollarsSplit(investedFirst: task == WalletTask.investments),
            const _AccountLink(asset: WalletAsset.dollars),
            const DollarsActivityTab(inline: true),
          ];
        case WalletTask.activity:
          return [_WalletTimeline(asset: asset)];
        case WalletTask.chart:
        case WalletTask.balance:
          if (asset == null) {
            return [
              for (final a in accounts) ...[
                accountChoice(a),
                if (task == WalletTask.balance) ...[
                  figure(a),
                  const SizedBox(height: 14),
                ],
              ],
            ];
          }
          final usd = asset == WalletAsset.dollars;
          void open(WalletTask action) =>
              onMoney(asset, WalletRequest(action, asset: asset));
          return [
            figure(asset),
            _AccountGraph(asset: asset, requested: task == WalletTask.chart),
            const SizedBox(height: 20),
            WalletActions(
              send: () => open(WalletTask.pay),
              receive: () => open(WalletTask.receive),
              convert: () => open(WalletTask.convert),
            ),
            const SizedBox(height: 10),
            _AccountLink(asset: asset),
            if (usd)
              const DollarsActivityTab(inline: true)
            else
              const DepositWaitingLine(),
            const SizedBox(height: 12),
            _WalletTimeline(
              asset: asset,
              onExpand: () =>
                  onRequest(WalletRequest(WalletTask.activity, asset: asset)),
            ),
          ];
        case WalletTask.goals:
          return [
            bitcoin,
            const _AccountLink(asset: WalletAsset.bitcoin),
          ];
        case WalletTask.scan:
          return [scan];
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [
          Tooltip(
            message: t.home,
            child: InkWell(
              onTap: onClear,
              borderRadius: BorderRadius.circular(10),
              child: const SizedBox.square(
                dimension: 44,
                child: Center(
                  child: SalSprite(
                    clip: 'idle',
                    size: 32,
                    fallback: Icon(Icons.home_outlined, size: 21),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title,
                  style: TextStyle(
                    color: context.colors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -.35,
                    height: 1.28,
                  )),
            ),
          ),
          if (asset != null &&
              (task == WalletTask.balance || task == WalletTask.chart))
            IconButton(
              key: const ValueKey('wallet-chart-toggle'),
              tooltip: task == WalletTask.balance ? t.charts : t.balance,
              style: IconButton.styleFrom(
                foregroundColor: context.colors.textSecondary,
                minimumSize: const Size.square(44),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => onRequest(WalletRequest(
                  task == WalletTask.balance
                      ? WalletTask.chart
                      : WalletTask.balance,
                  asset: asset)),
              icon: Icon(
                  task == WalletTask.balance
                      ? Icons.show_chart_rounded
                      : Icons.unfold_less_rounded,
                  size: 21),
            ),
        ]),
        const SizedBox(height: 12),
        ...answer(),
      ],
    );
  }
}

/// No plot is invented for an empty account. Explicit chart requests
/// still get an answer. The Dollars series is the spending ledger only.
class _AccountGraph extends ConsumerWidget {
  const _AccountGraph({required this.asset, required this.requested});
  final WalletAsset asset;
  final bool requested;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usd = asset == WalletAsset.dollars;
    final t = context.l10n;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final history = usd
        ? ref.watch(usdBalanceStepsProvider)
        : ref.watch(bitcoinBalanceStepsProvider);
    final empty = history.changes.isEmpty && history.opening <= 0;
    if (empty && !requested) return const SizedBox.shrink();
    final muted = TextStyle(
        color: context.colors.textSecondary, fontSize: 14, height: 1.4);
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (usd) ...[
            Text('${t.walletsSpendingAccountSection} · ${t.ledgerHlCash}',
                style: muted),
            const SizedBox(height: 4),
          ],
          if (empty)
            Text('${t.balanceNoHistoryTitle}. ${t.balanceNoHistorySub}',
                style: muted)
          else
            BalanceChartPlotHeight(
              height: requested ? 220 : 132,
              compactHeader: true,
              scale: requested && visible,
              child: usd
                  ? const UsdBalanceChart(framed: false)
                  : BitcoinBalanceHistory(
                      btcFormat: ref
                          .watch(settingsProvider.select((s) => s.btcFormat))),
            ),
        ],
      ),
    );
  }
}

class _DollarsSplit extends ConsumerWidget {
  const _DollarsSplit({required this.investedFirst});
  final bool investedFirst;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final t = context.l10n;
    final lines = visible && !split.stale
        ? InvestmentBalanceHeader.inFlightLines(
            context, ref.watch(oneBalanceProvider), formatDollars)
        : const <String>[];
    String value(bool invested) {
      if (!visible) return '••••••';
      if (split.stale) return '—';
      return formatDollars(invested ? split.investedUsd : split.availableUsd);
    }

    String label(bool invested) => invested ? t.betInvested : t.available;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WalletFigure(value: value(investedFirst), detail: label(investedFirst)),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          children: [
            Text(label(!investedFirst),
                style: TextStyle(
                    fontSize: 16, color: context.colors.textSecondary)),
            Text(value(!investedFirst),
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: context.colors.textPrimary)),
          ],
        ),
        for (final line in [if (visible && split.stale) t.syncing, ...lines])
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(line,
                style: TextStyle(
                    color: context.colors.textSecondary,
                    fontSize: 14,
                    height: 1.4)),
          ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _WalletTimeline extends StatelessWidget {
  const _WalletTimeline({required this.asset, this.onExpand});
  final WalletAsset? asset;
  final VoidCallback? onExpand;

  @override
  Widget build(BuildContext context) {
    final scope = switch (asset) {
      null => ActivityScope.all,
      WalletAsset.bitcoin => ActivityScope.bitcoin,
      WalletAsset.dollars => ActivityScope.investments,
    };
    final c = context.colors;
    final t = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (onExpand != null) ...[
          Divider(height: 1, color: c.borderSubtle),
          _ResponseLink(label: t.activity, onTap: onExpand!),
        ],
        ActivityRowStyle(
          compact: true,
          child: AllActivityPreview(
            scope: scope,
            plainRows: true,
            includeStandingOrders:
                onExpand == null || scope != ActivityScope.investments,
            limit: onExpand == null ? kHomeActivityPreviewRows : 4,
            emptyState: Text(t.activityNoTransactionsYet,
                style: TextStyle(
                    color: c.textSecondary, height: 1.4, fontSize: 15)),
          ),
        ),
        if (onExpand == null)
          _ResponseLink(
            label: t.seeAll,
            onTap: () =>
                showActivityHistory(context, source: 'home', scope: scope),
          ),
      ],
    );
  }
}

class _AccountLink extends StatelessWidget {
  const _AccountLink({required this.asset});
  final WalletAsset asset;

  @override
  Widget build(BuildContext context) {
    final usd = asset == WalletAsset.dollars;
    return _ResponseLink(
      key: const ValueKey('wallet-account-details'),
      leading:
          Icon(usd ? Icons.pie_chart_outline_rounded : Icons.flag_outlined),
      label: usd
          ? context.l10n.walletPortfolioAction
          : context.l10n.balanceGoalsHeading,
      onTap: () => usd
          ? UsdAccountActionBar.openPortfolioFromBalance(context)
          : showWalletGoals(context),
    );
  }
}

class _ResponseLink extends StatelessWidget {
  const _ResponseLink(
      {super.key,
      this.leading,
      required this.label,
      this.detail,
      required this.onTap});
  final Widget? leading;
  final String label;
  final String? detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(children: [
            if (leading != null) ...[
              IconTheme(
                  data: IconThemeData(size: 21, color: c.textSecondary),
                  child: leading!),
              const SizedBox(width: 12),
            ],
            Expanded(
                child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 16,
                        height: 1.35,
                        fontWeight: FontWeight.w500)),
                if (detail != null)
                  Text(detail!,
                      style: TextStyle(color: c.textSecondary, fontSize: 15)),
              ],
            )),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: c.textTertiary, size: 20),
          ]),
        ),
      ),
    );
  }
}
