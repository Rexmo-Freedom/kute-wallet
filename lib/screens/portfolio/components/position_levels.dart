// lib/screens/portfolio/components/position_levels.dart
//
// Dashed price levels over a card's market line (founder, 1 December 2026:
// "how does when leverage is enabled the open bet [look]? how is when it is
// a stop limit set ... we have to design the open predictions and
// hyperliquid"). The lone card, the desk card and the waiting-order cards
// draw the market's own line ([HlLineSparkline], the cards' sparkline);
// over it, a thin dashed line at each level that matters to what is held
// or waiting: a leveraged position's liquidation price, its stop and its
// take profit, a waiting order's price.
//
// THE RANGE RULE: a level is drawn only where it lies within the line's
// own plotted range extended by at most a third of that range above or
// below ([kPortfolioLevelReach]). The line is NEVER squashed to make room:
// it keeps its own scale, and the box grows by just the room a level past
// the line's padding needs (at most about a seventh of its height). A
// level further out is not drawn at all (its figure is in words under the
// line). A flat series (no range) draws no level.
//
// Colour: the quiet tertiary text colour, the sparkline's dotted baseline
// look made a dash. Nothing new.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/screens/hyperliquid/components/hl_charts.dart'
    show HlLineSparkline, hlSparklineShownData, kHlSparklinePadFrac;
import 'package:kute/theme/app_theme.dart';

/// How far past the line's own range a level may lie and still be drawn:
/// a third of that range, above or below.
const double kPortfolioLevelReach = 1 / 3;

/// The y of each of [levels] in a box [height] tall where the line of
/// [data] is painted (the sparkline's own mapping, its padding
/// kept), or null where the level lies beyond [kPortfolioLevelReach] of
/// the line's range (or the line has no range). A y may be negative or
/// past [height]: the level sits in the room above or below. Pure for the
/// tests.
List<double?> portfolioLevelYs(
    List<double> data, List<double> levels, double height) {
  if (data.length < 2) return [for (final _ in levels) null];
  var min = data.first, max = data.first;
  for (final v in data) {
    if (v < min) min = v;
    if (v > max) max = v;
  }
  final range = max - min;
  const pad = kHlSparklinePadFrac;
  return [
    for (final level in levels)
      if (!(range > 0) ||
          !level.isFinite ||
          level < min - range * kPortfolioLevelReach ||
          level > max + range * kPortfolioLevelReach)
        null
      else
        height * (pad + (1 - 2 * pad) * (1 - (level - min) / range)),
  ];
}

/// The market's line ([HlLineSparkline]: [closes] across [width] logical
/// pixels, [height] design units tall, coloured by its move or [color])
/// with a dashed line at each of [levels] within the range rule (see the
/// file header). The box grows only by the room a level past the line's
/// padding needs.
class PortfolioLevelsLine extends StatelessWidget {
  const PortfolioLevelsLine({
    super.key,
    required this.closes,
    required this.levels,
    required this.width,
    required this.height,
    this.color,
  });

  final List<double> closes;
  final List<double> levels;

  /// Logical pixels.
  final double width;

  /// Design units (the sparkline scales them).
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final h = height.h;
    final data = hlSparklineShownData(closes);
    final ys = [
      for (final y in portfolioLevelYs(data, levels, h))
        if (y != null) y,
    ];
    var top = 0.0, bottom = 0.0;
    for (final y in ys) {
      if (y < 1) top = top > 1 - y ? top : 1 - y;
      if (y > h - 1) bottom = bottom > y - h + 1 ? bottom : y - h + 1;
    }
    final line = HlLineSparkline(
      closes: closes,
      width: width / 1.w,
      height: height,
      upColor: color,
      downColor: color,
      baseline: false,
    );
    if (ys.isEmpty) return line;
    return SizedBox(
      width: width,
      height: h + top + bottom,
      child: Stack(
        children: [
          Positioned(left: 0, top: top, child: line),
          Positioned.fill(
            child: CustomPaint(
              key: const ValueKey('portfolio-levels'),
              painter: PortfolioLevelsPainter(
                ys: [for (final y in ys) y + top],
                color: context.colors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dashed horizontal lines at [ys] across the box (public for the tests).
class PortfolioLevelsPainter extends CustomPainter {
  const PortfolioLevelsPainter({required this.ys, required this.color});

  final List<double> ys;
  final Color color;

  static const double dash = 4;
  static const double gap = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (final y in ys) {
      for (var x = 0.0; x < size.width; x += dash + gap) {
        final end = x + dash > size.width ? size.width : x + dash;
        canvas.drawLine(Offset(x, y), Offset(end, y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(PortfolioLevelsPainter old) =>
      old.color != color || !_same(old.ys, ys);

  static bool _same(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
