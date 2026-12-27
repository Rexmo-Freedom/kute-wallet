import 'package:flutter/material.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/screens/shared/kute_glass.dart';

/// The same three money actions on the wallet and the Dollars account.
class WalletActions extends StatelessWidget {
  const WalletActions({
    super.key,
    required this.send,
    required this.receive,
    required this.convert,
  });
  final VoidCallback send, receive, convert;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final c = context.colors;
    final actions = [
      (Icons.north_east_rounded, t.send, send),
      (Icons.south_west_rounded, t.receive, receive),
      (Icons.swap_horiz_rounded, t.walletConvert, convert),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      final stacked = constraints.maxWidth < 268 ||
          MediaQuery.textScalerOf(context).scale(14) > 19;
      final buttons = [
        for (final (icon, label, action) in actions)
          TextButton(
            onPressed: action,
            style: TextButton.styleFrom(
              foregroundColor: c.textPrimary,
              minimumSize: const Size(44, 48),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 19, color: c.textPrimary),
              const SizedBox(width: 6),
              Flexible(
                  child: Text(label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -.25))),
            ]),
          ),
      ];
      return KuteGlass(
        borderRadius: BorderRadius.circular(13),
        padding: const EdgeInsets.all(3),
        child: Material(
          type: MaterialType.transparency,
          child: stacked
              ? Column(children: buttons)
              : Row(children: [
                  for (final button in buttons) ...[
                    if (button != buttons.first)
                      SizedBox(
                          height: 18,
                          width: 1,
                          child: ColoredBox(color: c.borderSubtle)),
                    Expanded(child: button),
                  ],
                ]),
        ),
      );
    });
  }
}
