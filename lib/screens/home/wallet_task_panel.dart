part of 'wallet_overview.dart';

IconData _taskIcon(WalletTask task) => switch (task) {
      WalletTask.pay => Icons.north_east_rounded,
      WalletTask.receive => Icons.south_west_rounded,
      WalletTask.convert => Icons.swap_horiz_rounded,
      WalletTask.investments => Icons.pie_chart_outline_rounded,
      WalletTask.available => Icons.account_balance_wallet_outlined,
      WalletTask.activity => Icons.history_rounded,
      WalletTask.balance => Icons.account_balance_wallet_outlined,
      WalletTask.chart => Icons.show_chart_rounded,
      WalletTask.scan => Icons.qr_code_scanner_rounded,
      WalletTask.goals => Icons.flag_outlined,
    };

class _TaskRow extends StatelessWidget {
  const _TaskRow(
      {super.key,
      required this.leading,
      required this.label,
      required this.onTap,
      this.detail});
  final Widget leading;
  final String label;
  final String? detail;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
            child: Row(children: [
              ConstrainedBox(
                  constraints:
                      const BoxConstraints(minHeight: 32, minWidth: 24),
                  child: Center(
                      child: IconTheme(
                          data: IconThemeData(size: 22, color: c.textSecondary),
                          child: leading))),
              const SizedBox(width: 16),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(label,
                        style: TextStyle(
                            color: c.textPrimary,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -.35,
                            fontSize: 17)),
                    if (detail != null)
                      Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(detail!,
                              style: TextStyle(
                                  color: c.textSecondary, fontSize: 14))),
                  ])),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded,
                  size: 19, color: c.textTertiary),
            ])));
  }
}

class _HomeTasks extends ConsumerWidget {
  const _HomeTasks();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final frame = context.findAncestorStateOfType<_WalletFrameState>()!;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
    final hasBitcoin = ref.watch(balanceNotifierProvider
        .select((s) => s.sparkBitcoinbalance + s.onChainBtcBalance > 0));
    final invested = visible && !split.stale && split.investedUsd > 0;
    final funded =
        visible && (hasBitcoin || (!split.stale && split.availableUsd > 0));
    final history = watchAllActivity(ref).entries.isNotEmpty;
    final tasks = [
      if (funded) WalletTask.pay,
      WalletTask.receive,
      if (!funded) WalletTask.pay,
      WalletTask.convert,
      if (invested)
        WalletTask.investments
      else if (history)
        WalletTask.activity,
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(
          height: history
              ? 14
              : (MediaQuery.sizeOf(context).height * .045).clamp(16.0, 48.0)),
      for (final task in tasks)
        _TaskRow(
            key: ValueKey('wallet-task-${task.name}'),
            leading: KuteGlass(
                borderRadius: BorderRadius.circular(11),
                child: SizedBox.square(
                    dimension: 38,
                    child: Icon(_taskIcon(task),
                        size: 20, color: context.colors.textPrimary))),
            label: task.label(context.l10n),
            onTap: () => frame.choose(task)),
      const SizedBox(height: 24),
    ]);
  }
}

class _TaskBar extends StatelessWidget {
  const _TaskBar({required this.frame, required this.wide});
  final _WalletFrameState frame;
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final t = context.l10n;
    return KuteGlass(
        borderRadius: BorderRadius.circular(16),
        child: Row(children: [
          const SizedBox(width: 14),
          Icon(Icons.search_rounded, color: c.textSecondary, size: 21),
          const SizedBox(width: 10),
          Expanded(
              child: TextField(
            key: const ValueKey('wallet-task-input'),
            controller: frame._query,
            focusNode: frame._focus,
            enableSuggestions: false,
            autocorrect: false,
            enableIMEPersonalizedLearning: false,
            smartQuotesType: SmartQuotesType.disabled,
            smartDashesType: SmartDashesType.disabled,
            inputFormatters: [LengthLimitingTextInputFormatter(128)],
            textInputAction: TextInputAction.done,
            cursorColor: c.textPrimary,
            style: TextStyle(fontSize: 16, color: c.textPrimary),
            decoration: InputDecoration(
                isDense: true,
                filled: false,
                hintText: !frame._focus.hasFocus
                    ? t.walletTasks.hint
                    : switch (t.localeName.split('_').first) {
                        'en' => r'Move $25 to Bitcoin',
                        'pt' => r'Converter 25 USD para Bitcoin',
                        _ => t.receiveBitcoin,
                      },
                hintStyle: TextStyle(fontSize: 16, color: c.textSecondary),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15)),
            onChanged: frame._edit,
          )),
          if (frame._active)
            IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: frame._close,
                icon:
                    Icon(Icons.close_rounded, size: 20, color: c.textSecondary))
          else if (wide)
            Padding(
                padding: const EdgeInsets.only(right: 18),
                child: Text(
                    Theme.of(context).platform == TargetPlatform.macOS
                        ? '⌘ K'
                        : 'Ctrl K',
                    style: TextStyle(fontSize: 13, color: c.textSecondary)))
          else
            IconButton(
                tooltip: t.scan,
                style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: frame.widget.onScan,
                icon: Icon(Icons.qr_code_scanner_rounded,
                    color: c.textPrimary, size: 22)),
        ]));
  }
}

class _TaskPanel extends ConsumerWidget {
  const _TaskPanel(
      {required this.frame, required this.match, required this.query});
  final _WalletFrameState frame;
  final WalletMatches match;
  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.l10n;
    final c = context.colors;
    final request = match.request;
    final task = request?.task;
    final asset = request?.asset ?? frame.widget.asset;
    final wallet = frame.widget.wallet!;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));

    // The shell can keep a wallet mounted offstage during a switch.
    // Always use the persistent frame's context for sheets and callbacks.
    void open(VoidCallback action) {
      if (!ref.read(walletOverviewEnabled) ||
          ref.read(settingsProvider).activeWalletId != wallet.id ||
          !TickerMode.valuesOf(context).enabled) {
        return;
      }
      frame._leave(action);
    }

    Widget heading(String label) => Padding(
        padding: const EdgeInsets.fromLTRB(6, 16, 6, 14),
        child: Semantics(
            header: true,
            child: Text(label,
                style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 25,
                    letterSpacing: -.75,
                    fontWeight: FontWeight.w600))));
    Widget option(WalletTask item, VoidCallback action, {String? title}) =>
        _TaskRow(
            key: ValueKey('wallet-option-${item.name}'),
            leading: Icon(_taskIcon(item)),
            label: title ?? item.label(t),
            onTap: action);
    String name(WalletAsset account) =>
        account == WalletAsset.dollars ? t.usdAccountTab : t.bitcoin;
    void account(WalletAsset account) => open(account == WalletAsset.dollars
        ? frame.widget.onDollars
        : frame.widget.onBitcoin);
    final accounts = asset == null ? WalletAsset.values : [asset];
    List<Widget> contents() {
      switch (task) {
        case null:
          final unmatched = query.isNotEmpty && match.suggestions.isEmpty;
          final suggestions =
              match.suggestions.isEmpty ? WalletTask.values : match.suggestions;
          return [
            if (unmatched) heading(t.walletTasks.retry),
            for (final item in suggestions)
              option(item, () => frame.choose(item)),
          ];
        case WalletTask.pay:
        case WalletTask.receive:
        case WalletTask.convert:
          return [
            heading(switch (task) {
              WalletTask.pay => t.sendFromPickerTitle,
              WalletTask.receive => t.receiveInto,
              _ => t.walletTasks.convert,
            }),
            for (final a in accounts)
              Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: KuteGlass(
                      borderRadius: BorderRadius.circular(14),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Material(
                          type: MaterialType.transparency,
                          child: _TaskRow(
                              key: ValueKey('wallet-open-${a.name}'),
                              leading:
                                  _CurrencyMark(usd: a == WalletAsset.dollars),
                              label: task == WalletTask.convert
                                  ? '${name(a)} → ${name(a == WalletAsset.dollars ? WalletAsset.bitcoin : WalletAsset.dollars)}'
                                  : name(a),
                              detail: request?.dollars == null
                                  ? null
                                  : formatDollars(request!.dollars!),
                              onTap: () => open(() => _openMoneyFlow(
                                  frame.context, ref, wallet, a, request!)))))),
            if (task == WalletTask.pay && asset != WalletAsset.dollars)
              option(WalletTask.scan, () => open(frame.widget.onScan)),
          ];
        case WalletTask.available:
        case WalletTask.investments:
          final split = InvestmentBalanceHeader.oneBalanceSplitFigures(ref);
          final invested = task == WalletTask.investments;
          return [
            heading(t.usdAccountTab),
            for (final part in [invested, !invested])
              Padding(
                  padding: const EdgeInsets.fromLTRB(6, 8, 6, 18),
                  child: WalletFigure(
                      value: !visible
                          ? '••••••'
                          : split.stale
                              ? '—'
                              : formatDollars(part
                                  ? split.investedUsd
                                  : split.availableUsd),
                      detail: part ? t.betInvested : t.available)),
            if (visible && split.stale)
              Text(t.syncing, style: TextStyle(color: c.textSecondary)),
            option(
                WalletTask.investments,
                () => open(() => UsdAccountActionBar.openPortfolioFromBalance(
                    frame.context)),
                title: t.walletPortfolioAction),
          ];
        case WalletTask.activity:
          final scope = switch (asset) {
            null => ActivityScope.all,
            WalletAsset.bitcoin => ActivityScope.bitcoin,
            WalletAsset.dollars => ActivityScope.investments,
          };
          return [
            heading(
                asset == null ? t.activity : '${name(asset)} · ${t.activity}'),
            ActivityRowStyle(
                compact: true,
                child: AllActivityPreview(
                    plainRows: true,
                    scope: scope,
                    limit: 4,
                    emptyState: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 20),
                        child: Text(t.activityNoTransactionsYet,
                            style: TextStyle(color: c.textSecondary))))),
            option(
                task,
                () => open(() => showActivityHistory(frame.context,
                    source: 'home', scope: scope)),
                title: t.seeAll),
          ];
        case WalletTask.balance:
        case WalletTask.chart:
          return [
            heading(task.label(t)),
            for (final a in accounts) ...[
              _TaskRow(
                  leading: _CurrencyMark(usd: a == WalletAsset.dollars),
                  label: name(a),
                  onTap: () => task == WalletTask.chart
                      ? open(() => _AssetTools._chart(frame.context, a))
                      : account(a)),
              if (task == WalletTask.balance)
                Padding(
                    padding: const EdgeInsets.fromLTRB(6, 2, 6, 16),
                    child: a == WalletAsset.dollars
                        ? const _DollarsBalance()
                        : frame.widget.bitcoin),
            ]
          ];
        case WalletTask.scan:
          return [option(task, () => open(frame.widget.onScan))];
        case WalletTask.goals:
          return [
            option(task, () => open(() => showWalletGoals(frame.context)))
          ];
      }
    }

    final showSummary = frame.widget.bitcoin != null &&
        frame._selected != null &&
        !frame._focus.hasFocus &&
        {WalletTask.pay, WalletTask.receive, WalletTask.convert}
            .contains(task) &&
        MediaQuery.viewInsetsOf(context).bottom == 0;
    return ListView(
        key: ValueKey((task, asset)),
        padding: const EdgeInsets.symmetric(vertical: 22),
        children: [
          if (showSummary) ...[
            WalletBalances(
                selected: asset,
                bitcoin: frame.widget.bitcoin!,
                dollars: const _DollarsBalance(),
                onBitcoin: () => open(frame.widget.onBitcoin),
                onDollars: () => open(frame.widget.onDollars)),
            const SizedBox(height: 12),
          ],
          ...contents()
        ]);
  }
}
