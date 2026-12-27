import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'package:kute/services/device_performance.dart';
import 'package:kute/theme/app_theme.dart';

/// The shared material for buttons, toolbars and the wallet action field.
class KuteGlass extends StatelessWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;

  /// Stronger color for a primary action. Neutral controls use the theme.
  final Color? tint;
  final double blur;

  /// Use just the tinted surface and rim on groups of adjacent controls.
  /// A PIN pad sits on a solid background and needs no per-key backdrop.
  final bool surfaceOnly;

  const KuteGlass({
    super.key,
    required this.child,
    required this.borderRadius,
    this.padding,
    this.tint,
    this.blur = 24,
    this.surfaceOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final content =
        padding != null ? Padding(padding: padding!, child: child) : child;
    final base = tint ?? c.surface;

    if (MediaQuery.highContrastOf(context)) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: base.withValues(alpha: 1),
          borderRadius: borderRadius,
          border: Border.all(color: c.textSecondary),
        ),
        child: content,
      );
    }

    final quality = DevicePerformance.isLowEnd
        ? GlassQuality.minimal
        : theme.platform == TargetPlatform.iOS
            ? GlassQuality.premium
            : GlassQuality.standard;

    // Keep the text area of a colored action close to the color its label
    // contrast was chosen against. Let more light through at the edges.
    final body = tint == null
        ? Color.lerp(c.surface, c.textPrimary, .08)!
            .withValues(alpha: surfaceOnly ? .60 : .42)
        : base.withValues(alpha: .89 * base.a);
    final light = base.computeLuminance() > .5;
    final highlight = Color.lerp(body, Colors.white, light ? .7 : .22)!;
    final shade = Color.lerp(body, Colors.black, light ? .055 : .10)!;

    // A subtle inner reflection keeps glass visible even over a uniform
    // background or with the shader-free renderer. No outer glow or lift.
    final surface = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [highlight, body, body, shade, highlight],
          stops: const [0, .13, .72, .96, 1],
        ),
        borderRadius: borderRadius,
        border: Border.all(
          color: light ? const Color(0x1C000000) : const Color(0x32FFFFFF),
          width: .8,
        ),
      ),
      child: content,
    );
    if (surfaceOnly) return surface;

    return AdaptiveGlass(
      quality: quality,
      allowElevation: false,
      shape: LiquidRoundedRectangle(borderRadius: borderRadius.topLeft.x),
      settings: LiquidGlassSettings(
        blur: (blur * .5).clamp(6.0, 16.0),
        glassColor: base.withValues(alpha: dark ? .45 : .55),
        thickness: 10,
        lightIntensity: .34,
        glowIntensity: 0,
        shadow: const [],
      ),
      child: surface,
    );
  }
}
