import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/home/wallet_more.dart' show WalletMoreGlyph;
import 'package:kute/screens/home/wallet_task.dart';
import 'package:kute/screens/shared/kute_glass.dart';
import 'package:kute/theme/app_theme.dart';

/// The field always stays mounted. Both keyboard Done and the arrow request
/// the same local preview. Only a separate choice in that preview opens a flow.
class WalletComposer extends StatelessWidget {
  const WalletComposer({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onSubmit,
    required this.onClear,
    required this.onMore,
    required this.onScan,
    required this.onActivity,
    required this.hasResult,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmit;
  final VoidCallback onClear;
  final VoidCallback onMore;
  final VoidCallback onScan;
  final VoidCallback onActivity;
  final bool hasResult;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = context.colors;
    final hint = switch (t.localeName.split('_').first) {
      'en' => 'Send, receive, check a balance…',
      _ => [t.send, t.receive, t.balance].join(' · '),
    };
    final buttonStyle = IconButton.styleFrom(
      foregroundColor: c.textPrimary,
      minimumSize: const Size.square(44),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
    return KuteGlass(
      borderRadius: BorderRadius.circular(22),
      blur: 20,
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(7, 5, 7, 5),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 11),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('wallet-task-input'),
                    controller: controller,
                    focusNode: focusNode,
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
                      hintText: hint,
                      hintMaxLines: 1,
                      hintStyle:
                          TextStyle(fontSize: 16, color: c.textSecondary),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onChanged: onChanged,
                    onEditingComplete: onSubmit,
                  ),
                ),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, _) =>
                      hasResult || value.text.isNotEmpty
                          ? IconButton(
                              key: const ValueKey('wallet-task-clear'),
                              tooltip: MaterialLocalizations.of(context)
                                  .closeButtonTooltip,
                              style: buttonStyle,
                              onPressed: onClear,
                              icon: Icon(Icons.close_rounded,
                                  size: 19, color: c.textSecondary),
                            )
                          : const SizedBox(width: 8),
                ),
              ]),
            ),
            LayoutBuilder(builder: (context, box) {
              final showLabel = box.maxWidth >= 232 &&
                  MediaQuery.textScalerOf(context).scale(14) < 23;
              return Row(children: [
                IconButton(
                  key: const ValueKey('wallet-task-more'),
                  tooltip: t.polyPillMore,
                  style: buttonStyle,
                  onPressed: onMore,
                  icon: const WalletMoreGlyph(size: 17),
                ),
                if (showLabel)
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        key: const ValueKey('wallet-task-history'),
                        onPressed: onActivity,
                        style: TextButton.styleFrom(
                          minimumSize: const Size(44, 44),
                          foregroundColor: c.textPrimary,
                          padding: const EdgeInsets.symmetric(horizontal: 9),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.history_rounded, size: 20),
                        label: Text(t.activity,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500)),
                      ),
                    ),
                  )
                else
                  IconButton(
                    key: const ValueKey('wallet-task-history'),
                    tooltip: t.activity,
                    style: buttonStyle,
                    onPressed: onActivity,
                    icon: const Icon(Icons.history_rounded, size: 20),
                  ),
                if (!showLabel) const Spacer(),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, _) => value.text.trim().isEmpty
                      ? IconButton(
                          key: const ValueKey('wallet-task-scanner'),
                          tooltip: t.scan,
                          style: buttonStyle,
                          onPressed: onScan,
                          icon: const Icon(Icons.qr_code_scanner_rounded,
                              size: 21),
                        )
                      : IconButton(
                          key: const ValueKey('wallet-task-submit'),
                          tooltip: t.searchYourWallet,
                          style: buttonStyle,
                          onPressed: onSubmit,
                          padding: EdgeInsets.zero,
                          icon: DecoratedBox(
                            decoration: BoxDecoration(
                                color: c.textPrimary,
                                borderRadius: BorderRadius.circular(12)),
                            child: SizedBox.square(
                                dimension: 36,
                                child: Icon(Icons.arrow_upward_rounded,
                                    color: c.background, size: 22)),
                          ),
                        ),
                ),
              ]);
            }),
          ]),
        ),
      ),
    );
  }
}

class WalletSuggestions extends StatelessWidget {
  const WalletSuggestions(
      {super.key, required this.tasks, required this.onChoose});

  final List<WalletTask> tasks;
  final ValueChanged<WalletTask> onChoose;

  static IconData _icon(WalletTask task) => switch (task) {
        WalletTask.pay => Icons.north_east_rounded,
        WalletTask.receive => Icons.south_west_rounded,
        WalletTask.convert => Icons.swap_horiz_rounded,
        WalletTask.investments => Icons.pie_chart_outline_rounded,
        WalletTask.available ||
        WalletTask.balance =>
          Icons.account_balance_wallet_outlined,
        WalletTask.activity => Icons.history_rounded,
        WalletTask.chart => Icons.show_chart_rounded,
        WalletTask.scan => Icons.qr_code_scanner_rounded,
        WalletTask.goals => Icons.flag_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 7,
      runSpacing: 2,
      children: [
        for (final task in tasks)
          OutlinedButton.icon(
            key: ValueKey('wallet-task-${task.name}'),
            onPressed: () => onChoose(task),
            icon: Icon(_icon(task), color: c.textSecondary, size: 17),
            label: Text(
                task == WalletTask.convert
                    ? context.l10n.walletConvert
                    : task.label(context.l10n),
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            style: OutlinedButton.styleFrom(
              foregroundColor: c.textPrimary,
              minimumSize: const Size(44, 38),
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              side: BorderSide(
                  color: c.textPrimary.withValues(alpha: .14), width: .8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13)),
            ),
          ),
      ],
    );
  }
}
