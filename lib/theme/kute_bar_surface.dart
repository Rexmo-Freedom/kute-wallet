// Filled actions keep a contrasting label when they float over content.
// Navigation buttons use the page foreground directly. Trade and alert
// surfaces can opt in to a hairline and shadow.

import 'package:flutter/material.dart';
import 'package:kute/theme/app_theme.dart';

abstract final class KuteBarSurface {
  static const BorderRadius radius = BorderRadius.all(Radius.circular(10));

  /// Whether the bar wears the dark look: in light mode.
  static bool dark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light;

  /// The fill: the primary button's, the theme's textPrimary (#1D2024).
  static Color fill(BuildContext context) => context.colors.textPrimary;

  /// The words and glyphs of the action, and of the pill's first line.
  static const Color ink = Color(0xFFFFFFFF);

  /// A hint's second line: quieter than [ink], still well above AA.
  static const Color quietInk = Color(0xB8FFFFFF);

  /// The disabled primary's words: plainly off, still AA on the fill.
  static const Color disabledInk = Color(0x99FFFFFF);

  /// The hairline that keeps the dark bar apart from dark content.
  static const Color edge = Color(0x33FFFFFF);

  /// The hairline's width (the light pill's, so every width that counts
  /// it stays as it was).
  static const double edgeWidth = 1.0;

  /// The one drop shadow of every bar surface: [visible] in light mode,
  /// the same blur and offset transparent otherwise (see the file header).
  static BoxShadow shadow({required bool visible}) => BoxShadow(
        color: visible ? const Color(0x2E000000) : Colors.transparent,
        blurRadius: 12,
        offset: const Offset(0, 3),
      );

  // ── Dark mode's own look ─────────────────────────────────────────────

  /// The white pill of dark mode (the Sal pill, the Sal toast).
  static const Color whiteFill = Color(0xFFFFFFFF);

  /// Its words: the light theme's near-black ink.
  static const Color inkOnWhite = Color(0xFF1D2024);

  /// Its quieter second line.
  static const Color quietInkOnWhite = Color(0xFF6B7280);

  /// Sal's side in every Sal pill (the bar's, the toast's).
  static const double salSize = 38;
}
