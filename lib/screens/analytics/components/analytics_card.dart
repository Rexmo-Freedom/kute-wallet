// Shared chart surface and clipping for Bitcoin and Dollars.

import 'package:flutter/material.dart';

import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/theme/kute_motion.dart';

class AnalyticsCard extends StatelessWidget {
  const AnalyticsCard({
    super.key,
    required this.height,
    required this.child,
  });

  /// Animated so a tab swap that needs more room (Fees) grows into it
  /// instead of snapping. Null: the card is as tall as its content (the
  /// Balance charts, founder 6 November 2026: "card bottom is not great,
  /// it expands too much"), growing and shrinking with it on the settle
  /// curve.
  final double? height;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final surface = PremiumGroupContainer.decorationOf(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      height: height,
      curve: Curves.easeOutQuart,
      decoration: surface,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PremiumGroupContainer.radius),
        // Under Reduce Motion it simply takes the new height (an
        // AnimatedSize of zero duration re-dirties itself mid-layout).
        child: height == null && !KuteMotion.reduce(context)
            ? AnimatedSize(
                duration: KuteMotion.settleDuration,
                curve: KuteMotion.settle,
                alignment: Alignment.topCenter,
                child: child,
              )
            : child,
      ),
    );
  }
}
