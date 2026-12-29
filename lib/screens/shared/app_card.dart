// Flat card with optional press feedback.
import 'package:kute/theme/kute_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/theme/app_theme.dart';

class AppCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Fill override; defaults to the theme surface.
  final Color? color;

  /// Corner radius; defaults to the card baseline (18).
  final double? radius;

  /// Opt into an outline if a state needs extra emphasis.
  final bool bordered;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color,
    this.radius,
    this.bordered = false,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final r = widget.radius ?? 18.r;

    final Widget card = Container(
      padding: widget.padding,
      decoration: AppDecorations.card(
        context,
        color: widget.color,
        radius: r,
        borderColor: widget.bordered ? context.colors.borderSubtle : null,
      ),
      child: widget.child,
    );

    if (widget.onTap == null) return card;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: reduceMotion ? null : (_) => setState(() => _pressed = true),
      onTapUp: reduceMotion ? null : (_) => setState(() => _pressed = false),
      onTapCancel: reduceMotion ? null : () => setState(() => _pressed = false),
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap!();
      },
      // Down quick and plain, back on the press spring (KuteMotion).
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: reduceMotion
            ? Duration.zero
            : (_pressed ? KuteMotion.pressInDuration : KuteMotion.pressDuration),
        curve: _pressed ? Curves.easeOut : KuteMotion.press,
        child: card,
      ),
    );
  }
}
