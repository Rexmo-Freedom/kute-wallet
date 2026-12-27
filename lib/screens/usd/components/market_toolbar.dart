import 'package:flutter/material.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/stale_shimmer.dart';
import 'package:kute/theme/app_theme.dart';

/// Both venues use the same balance, category picker and section switcher.
/// The account controls stay on Overview.
class MarketHeading extends StatelessWidget {
  const MarketHeading({
    super.key,
    required this.figure,
    required this.category,
    required this.onPortfolio,
    required this.onCategory,
  });

  final ({String text, bool stale}) figure;
  final String? category;
  final VoidCallback onPortfolio;
  final VoidCallback onCategory;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Flexible(
          child: TextButton(
            key: const ValueKey('market-portfolio'),
            onPressed: onPortfolio,
            style: TextButton.styleFrom(
              foregroundColor: colors.textPrimary,
              alignment: AlignmentDirectional.centerStart,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.walletPortfolioAction,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    )),
                StaleShimmer(
                    stale: figure.stale,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(figure.text,
                          style: TextStyle(
                            color: figure.stale
                                ? colors.textSecondary
                                : colors.textPrimary,
                            fontSize: 26,
                            letterSpacing: -.7,
                            fontWeight: FontWeight.w600,
                          )),
                    )),
              ],
            ),
          ),
        ),
        if (category != null)
          Flexible(
              child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              key: const ValueKey('market-category'),
              onPressed: onCategory,
              style: TextButton.styleFrom(
                foregroundColor: colors.textPrimary,
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Flexible(
                    child: Text(category!,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 14))),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
              ]),
            ),
          )),
      ]),
    );
  }
}

/// One thin active rule remains visible when the heading scrolls away.
class MarketTabs extends StatelessWidget {
  const MarketTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onTap,
    this.onExpand,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onExpand;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(
                  color: c.textPrimary.withValues(alpha: .12), width: .7))),
      child: Row(children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: Semantics(
              selected: i == selectedIndex,
              child: DecoratedBox(
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                  width: 2,
                  color:
                      i == selectedIndex ? c.textPrimary : Colors.transparent,
                ))),
                child: TextButton(
                  key: ValueKey('market-tab-$i'),
                  onPressed: () => onTap(i),
                  style: TextButton.styleFrom(
                    minimumSize: const Size(44, 46),
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    foregroundColor:
                        i == selectedIndex ? c.textPrimary : c.textSecondary,
                  ),
                  child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(labels[i],
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: i == selectedIndex
                                  ? FontWeight.w600
                                  : FontWeight.w500))),
                ),
              ),
            ),
          ),
        if (onExpand != null)
          IconButton(
              onPressed: onExpand,
              tooltip: MaterialLocalizations.of(context).showMenuTooltip,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 20)),
      ]),
    );
  }
}
