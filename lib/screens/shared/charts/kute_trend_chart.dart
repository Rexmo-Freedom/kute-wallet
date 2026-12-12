// lib/screens/shared/charts/kute_trend_chart.dart
//
// THE modern line chart (founder, 31 October 2026: "make the graph modern;
// it seems like old fintech"). The Portfolio's P&L chart, the Bitcoin
// home Balance tab and the Dollars balance chart all draw through it:
//
//   * ONE line and no chrome: the monotone curve (kuteMonotonePath), a
//     2 px round stroke in the RESULT colour of the period on screen
//     (marketUp when it ended higher than it started, marketDown lower,
//     textPrimary when flat), a vertical fill from 18% of that colour to
//     nothing. On a phone and a tablet no axes, no grid, no labels inside
//     the plot, no dotted baselines; the one reference is a 1 px dashed
//     hairline at the period's first value, in the border colour. The plot
//     bleeds edge to edge inside the page gutters, 200 tall (160 compact);
//   * A SCALE ON A LAPTOP ([KuteTrendChart.axes], founder, 10 December
//     2026, of the Portfolio, the Dollars Overview and the Bitcoin home on
//     a laptop: "maybe these graphs should have scales", "have the same
//     scale as the bitcoin"): off unless the host asks, and the hosts ask
//     on EXPANDED windows only, so a phone and a tablet are as they were.
//     It is the Investing market chart's scale at the desk (hl_charts
//     .dart): VALUES in a column of their own at the right, past the end
//     of the line (12 px, semibold, tabular, textTertiary), so no label is
//     ever over the line, its last point, the goal's tag or the scrub;
//     each at a round level (1, 2 or 5 times a power of ten apart, three
//     to five of them on a plot with the room, zero one of them when it
//     is on screen) with a 1 px hairline across the plot in the border
//     colour; DATES under the plot (12 px, textTertiary), one about every
//     170 px, each naming the point over it: the time of day when the
//     window on screen is under two days (the first with its day), the
//     month past a year, else the day.
//     A level is drawn where the chart's own scale puts its value
//     ([kuteTrendLevels] through [KuteTrendScale]); with a far goal (the
//     gap squeezed) only the line's own band is labelled, the goal keeps
//     its tag. A host hiding its figures gives no value writer: no
//     values, no hairlines, the plot at its full width, the dates alone;
//   * SCRUB: a horizontal drag (or a long press, then slide) shows a 1 px
//     hairline and an 8 px dot on the line at the nearest point and hands
//     the point to the host ([KuteTrendChart.onScrub]), which writes the
//     value and the date in ITS header; null on release, so the header
//     goes back to the latest. A selection click on each new point, at
//     most ten a second;
//   * MOTION: the first paint draws the line left to right over 600 ms on
//     the settle easing with the fill fading in behind it; another series
//     (a range picked) MORPHS the line: both resampled to 60 points and
//     tweened on the chip spring. The last point breathes (1 → 1.35, a
//     1.6 s loop) while the series is live. Reduce Motion: none of it;
//   * RANGES ([KuteChartRangeRow]): one row of small 12 sp text pills 16
//     px under the plot, the picked one the home strip's small white pill
//     (hairline, shadow) sliding on the chip spring;
//   * NO EMPTY FRAME: with no history ([KuteTrendChart.values] empty) the
//     chart draws nothing but one quiet 12 sp caption; the host keeps its
//     headline and the range row is left out;
//   * EXTRA LINES ([KuteTrendChart.lines], the P&L chart's venues): 1.5 px
//     in their own colours, no fill, under the main line, on its scale;
//   * ZERO SPLIT ([KuteTrendChart.zeroSplit], the P&L chart, founder 1
//     November 2026): the area between the line and zero tinted marketUp
//     at 8% above zero and marketDown at 8% below it (one hard-stop
//     gradient, [kuteZeroSplitGradient]) instead of the single-colour
//     fade, and a 1 px zero line in textTertiary at 30% when the series
//     crosses zero. A balance chart (never under zero) keeps the fade;
//   * BASELINE ([KuteTrendChart.baseline], the Portfolio's open positions'
//     P&L since their entry): the dashed hairline at that value instead of
//     the period's first (zero: the dashed line is the zero line, and the
//     scale always holds it);
//   * A LIVE TICK (the same points, only the last one moved) repaints the
//     line in place: no morph.
//   * GOAL ([KuteTrendChart.goal], the Bitcoin home's next milestone,
//     founder 6 November 2026): a 1 px dashed line at the goal in
//     textTertiary, its label ("Next $500") a quiet 10 sp tag over the
//     line's right end on a surface-coloured backing (founder, 7 November
//     2026: over the left end it read as one more row of a header "too
//     dense still"). THE CHART IS THE GOAL'S CHART (founder, 8 November
//     2026): the goal is always in the frame. The scale ([KuteTrendScale])
//     holds the line's own band and the gap up to the goal: to scale while
//     the gap is no taller than the band, and when the goal is farther the
//     gap is squeezed to HALF the plot ([kKuteTrendGoalGapShare]), so the
//     line never shrinks under half the plot and a tiny balance with a far
//     goal still reads (a linear scale would have flattened it onto the
//     floor, where a flat balance reads as a crash). The gap between the
//     line and the goal is tinted in the goal's colour, a quiet fade down
//     from the goal line (the gap being closed); a goal the line has
//     already touched tints only where the line is still under it. The
//     host hides the goal over hidden figures.
//
// Painters here never read Theme — the widget resolves colours once per
// build and hands them down.

import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:kute/screens/shared/charts/kute_chart_core.dart';
import 'package:kute/screens/shared/charts/kute_chart_format.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/theme/kute_motion.dart';
import 'package:kute/platform/platform_caps.dart';

/// The plot's height: the standard, and the compact (a tight card).
const double kKuteTrendPlotHeight = 200;
const double kKuteTrendPlotHeightCompact = 160;

/// The room between the plot and the range row.
const double kKuteTrendRangeGap = 16;

/// The first paint: the line drawn left to right.
const Duration kKuteTrendDrawIn = Duration(milliseconds: 600);

/// The breathing of the live dot: one full breath.
const Duration kKuteTrendBreath = Duration(milliseconds: 1600);

/// Points both series are resampled to before a morph.
const int kKuteTrendMorphSamples = 60;

/// The point under the finger: its index in [KuteTrendChart.values], its
/// value and its moment (null when the host gave no times).
@immutable
class KuteTrendPoint {
  final int index;
  final double value;
  final DateTime? time;

  const KuteTrendPoint(
      {required this.index, required this.value, required this.time});

  @override
  bool operator ==(Object other) =>
      other is KuteTrendPoint &&
      other.index == index &&
      other.value == value &&
      other.time == time;

  @override
  int get hashCode => Object.hash(index, value, time);

  @override
  String toString() => 'KuteTrendPoint($index, $value, $time)';
}

/// An extra line on the chart, in its own colour, with no fill.
@immutable
class KuteTrendLine {
  final List<double> values;
  final Color color;

  const KuteTrendLine({required this.values, required this.color});
}

/// A goal on the chart's scale: a dashed line at [value] with [label].
@immutable
class KuteTrendGoal {
  final double value;
  final String label;

  const KuteTrendGoal({required this.value, required this.label});

  @override
  bool operator ==(Object other) =>
      other is KuteTrendGoal && other.value == value && other.label == label;

  @override
  int get hashCode => Object.hash(value, label);
}

/// The most of the plot the gap up to a far goal may take (see the file
/// header): the line keeps at least the rest.
const double kKuteTrendGoalGapShare = 0.5;

/// The tint of the gap between the line and its goal, at the goal line.
const double kKuteTrendGoalGapAlpha = 0.10;

/// The plot's vertical scale: the BAND of everything drawn but the goal
/// (the values, the start, the extra lines; a flat band padded a tenth
/// each way so the line sits centred), and over it the GAP up to a goal
/// above the band. [unit] maps a value to 0 (the band's floor) .. 1 (the
/// band's top, or the goal): linear over the band, and over the gap
/// linear too, the gap taking [gapShare] of the whole: its true share
/// while that is at most [maxGapShare], else exactly [maxGapShare] (the
/// goal pulled in, the line kept readable). A goal at or under the band's
/// top adds nothing. The plot then leaves a tenth of the band-and-gap free
/// above and below (as it always did).
@immutable
class KuteTrendScale {
  const KuteTrendScale._(this.lo, this.hi, this.gap, this.gapShare);

  factory KuteTrendScale.fit(
    Iterable<double> band, {
    double? goal,
    double maxGapShare = kKuteTrendGoalGapShare,
  }) {
    double? lo, hi;
    for (final v in band) {
      if (!v.isFinite) continue;
      lo = lo == null ? v : math.min(lo, v);
      hi = hi == null ? v : math.max(hi, v);
    }
    lo ??= 0;
    hi ??= 0;
    if (hi - lo < 1e-9) {
      final pad = hi.abs() > 1e-9 ? hi.abs() * 0.1 : 1.0;
      lo -= pad;
      hi += pad;
    }
    var gap = 0.0, share = 0.0;
    if (goal != null && goal.isFinite && goal > hi) {
      gap = goal - hi;
      share = math.min(gap / (gap + (hi - lo)), maxGapShare.clamp(0.0, 1.0));
    }
    return KuteTrendScale._(lo, hi, gap, share);
  }

  /// The band's floor and top.
  final double lo, hi;

  /// How far the goal stands over the band; 0 without one.
  final double gap;

  /// The gap's share of the whole; 0 without a gap.
  final double gapShare;

  /// The gap is drawn squeezed (see the file header).
  bool get compressed => gap > 0 && gapShare < gap / (gap + (hi - lo)) - 1e-9;

  /// 0 at the band's floor, 1 at the top of the band-and-gap.
  double unit(double v) {
    final span = hi - lo;
    if (gap <= 0) return (v - lo) / span;
    if (v <= hi) return (v - lo) / span * (1 - gapShare);
    return (1 - gapShare) + (v - hi) / gap * gapShare;
  }

  /// The value [unit] puts at [u]: its inverse.
  double valueAt(double u) {
    final span = hi - lo;
    if (gap <= 0) return lo + u * span;
    final band = 1 - gapShare;
    if (u <= band) return band <= 0 ? hi : lo + u / band * span;
    return hi + (u - band) / gapShare * gap;
  }
}

/// The scale the plot draws [values] on: the band of the start, the
/// values and the extra lines, and the gap up to [goal] ([KuteTrendScale]).
/// The painter's and the value scale's one fit, so a level is never
/// written on another scale than the line's.
KuteTrendScale kuteTrendScaleOf({
  required List<double> values,
  required double startValue,
  List<KuteTrendLine> lines = const [],
  double? goal,
}) =>
    KuteTrendScale.fit(
      [startValue, ...values, for (final l in lines) ...l.values],
      goal: goal,
    );

/// Where [value] stands in a plot [height] tall, in px from its top, on
/// [scale]: 6 px kept at the top and the bottom, a tenth of the
/// band-and-gap free above and below.
double kuteTrendPlotY(KuteTrendScale scale, double value, double height) {
  const top = 6.0;
  final bottom = height - 6.0;
  return bottom - (scale.unit(value) + 0.1) / 1.2 * (bottom - top);
}

/// The scale a host asks for on a laptop ([KuteTrendChart.axes], see the
/// file header): the dates under the plot and, with [valueLabel], the
/// values in their column at the right with their hairlines.
@immutable
class KuteTrendAxes {
  const KuteTrendAxes({this.valueLabel, this.unitPerValue = 1, this.minStep});

  /// Writes a level: [value] in the chart's own unit, [step] the room
  /// between two levels in the unit written (so a whole step can drop the
  /// cents). Null (the host hides its figures): no values, no hairlines.
  final String Function(double value, double step)? valueLabel;

  /// What one of the chart's values is in the unit [valueLabel] writes: 1
  /// when they are the same, a sat's worth for a line in sats labelled in
  /// a currency. The levels are round in the unit written.
  final double unitPerValue;

  /// The finest step, in the unit written (a cent, a sat); null: any.
  final double? minStep;
}

/// The scale's text size (the Investing market chart's at the desk).
const double kKuteTrendAxisFontSize = 12;

/// The dates' row under the plot: 6 px of air, then the text.
const double kKuteTrendTimeAxisHeight = 24;

/// The room between the plot and the values' column.
const double kKuteTrendScaleLead = 8;

/// One level for about every this much of the plot's height (five at
/// most), and one date for about every this much of its width (the
/// market chart's own).
const double kKuteTrendLevelSpacing = 40;
const double kKuteTrendTimeSpacing = 170;

/// A level of the value scale: its [value] in the chart's unit, where it
/// stands in the plot ([y], px from the top) and the [step] between two
/// levels in the unit written.
typedef KuteTrendLevel = ({double value, double y, double step});

/// The value scale's levels on [scale] in a plot [height] tall, lowest
/// first: round values (1, 2 or 5 times a power of ten apart in the unit
/// written, [unitPerValue] of it to one of the chart's; never finer than
/// [minStep]), at most five and one for about every
/// [kKuteTrendLevelSpacing] of height, six rather than two. Zero is a
/// level whenever it is on screen. Each stands where [kuteTrendPlotY]
/// puts its value, and only where a label [labelHeight] tall fits whole
/// around it, so no label is ever moved off its line. A squeezed goal gap
/// ([KuteTrendScale.compressed]) is not linear with the line's band: the
/// levels stop at the band's top. Without [underZero] (nothing drawn is
/// under zero) no level is.
List<KuteTrendLevel> kuteTrendLevels(
  KuteTrendScale scale, {
  required double height,
  double unitPerValue = 1,
  double? minStep,
  bool underZero = true,
  double labelHeight = 16,
}) {
  final k = unitPerValue;
  if (!(k > 0) || !k.isFinite || !(height > labelHeight * 2 + 12)) {
    return const [];
  }
  double valueAtY(double y) =>
      scale.valueAt((height - 6.0 - y) / (height - 12.0) * 1.2 - 0.1);
  var loV = valueAtY(height - labelHeight / 2);
  var hiV = valueAtY(labelHeight / 2);
  if (scale.compressed) hiV = math.min(hiV, scale.hi);
  if (!underZero) loV = math.max(loV, 0.0);
  if (!(hiV > loV) || !loV.isFinite || !hiV.isFinite) return const [];
  final px =
      kuteTrendPlotY(scale, loV, height) - kuteTrendPlotY(scale, hiV, height);
  final most = (px / kKuteTrendLevelSpacing).floor().clamp(2, 5).toInt();
  final lo = loV * k, hi = hiV * k;
  var mag = math
      .pow(10.0, (math.log((hi - lo) / most) / math.ln10).floor())
      .toDouble();
  if (!(mag > 0) || !mag.isFinite) return const [];
  List<KuteTrendLevel> at(double step) {
    final first = (lo / step - 1e-9).ceil();
    final last = (hi / step + 1e-9).floor();
    return [
      for (var i = first; i <= last; i++)
        (
          value: i == 0 ? 0.0 : i * step / k,
          y: kuteTrendPlotY(scale, i == 0 ? 0.0 : i * step / k, height),
          step: step,
        ),
    ];
  }

  // Up the ladder until the levels on screen fit.
  List<KuteTrendLevel>? finer;
  for (var decade = 0; decade < 24; decade++) {
    for (final m in const [1.0, 2.0, 5.0]) {
      final step = mag * m;
      if (minStep != null && step < minStep * (1 - 1e-9)) continue;
      final levels = at(step);
      if (levels.length > most) {
        finer = levels;
        continue;
      }
      // One level too many reads better than one or two alone.
      if (levels.length < math.min(3, most) &&
          finer != null &&
          finer.length <= most + 1) {
        return finer;
      }
      return levels;
    }
    mag *= 10;
  }
  return const [];
}

/// The dates under a plot [width] wide whose points stand at [times],
/// spread evenly edge to edge: one about every [kKuteTrendTimeSpacing]
/// (four at least where they fit), each [x] the place of the point it
/// names. As the Investing market chart writes them at the desk: the time
/// of day when the window is under two days (the first with its day), the
/// month past a year, else the day; with more dates than days on screen,
/// the day where it changes and the time of day between.
List<({double x, String text})> kuteTrendTimeLabels(
    List<DateTime> times, double width, String? locale) {
  final n = times.length;
  if (n < 2 || !(width > 0)) return const [];
  final span = times.last.difference(times.first).abs();
  final intraday = span < const Duration(days: 2);
  final multiYear = span > const Duration(days: 365);
  final count = (width / kKuteTrendTimeSpacing)
      .floor()
      .clamp(width >= 320 ? 4 : 2, 10)
      .toInt();
  final byDay = !intraday && !multiYear && span.inHours < 24 * count;
  final out = <({double x, String text})>[];
  int? lastIndex;
  DateTime? lastDay;
  for (var i = 0; i < count; i++) {
    final index = ((i + 0.5) / count * (n - 1)).round().clamp(0, n - 1).toInt();
    if (index == lastIndex) continue;
    lastIndex = index;
    final t = times[index].toLocal();
    final day = DateTime(t.year, t.month, t.day);
    final newDay = day != lastDay;
    lastDay = day;
    final text = byDay
        ? (newDay ? DateFormat.MMMd(locale).format(t) : kuteChartClock(t, locale))
        : intraday
            ? (out.isEmpty
                ? kuteChartDayTime(t, locale)
                : kuteChartClock(t, locale))
            : multiYear
                ? DateFormat.yMMM(locale).format(t)
                : DateFormat.MMMd(locale).format(t);
    out.add((x: index / (n - 1) * width, text: text));
  }
  return out;
}

/// The tint on each side of zero under a [KuteTrendChart.zeroSplit] line.
const double kKuteZeroSplitAlpha = 0.08;

/// The zero line's opacity (of textTertiary) on a split chart.
const double kKuteZeroLineAlpha = 0.30;

/// The split fill's shader, top to bottom over the plot: [up] at [alpha]
/// down to [zeroFraction] (zero's height in the plot, 0 the top, 1 the
/// bottom), [down] at [alpha] from there; a hard stop, no fade across zero.
LinearGradient kuteZeroSplitGradient({
  required double zeroFraction,
  required Color up,
  required Color down,
  double alpha = kKuteZeroSplitAlpha,
}) {
  final z = zeroFraction.clamp(0.0, 1.0);
  return LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      up.withValues(alpha: alpha),
      up.withValues(alpha: alpha),
      down.withValues(alpha: alpha),
      down.withValues(alpha: alpha),
    ],
    stops: [0, z, z, 1],
  );
}

/// The line's colour for a period that went from [first] to [last].
Color kuteTrendResultColor(AppColorsExtension c, double first, double last) =>
    last > first
        ? AppColors.marketUp
        : last < first
            ? AppColors.marketDown
            : c.textPrimary;

class KuteTrendChart extends StatefulWidget {
  /// The series on screen, in time order, spread edge to edge. Empty: no
  /// history yet, the chart draws [emptyCaption] alone.
  final List<double> values;

  /// The moment of each point (same length as [values]); null hands the
  /// host points without a time.
  final List<DateTime>? times;

  /// Extra lines on the same scale ([KuteTrendLine]).
  final List<KuteTrendLine> lines;

  /// A dashed goal line, always in the frame ([KuteTrendGoal],
  /// [KuteTrendScale]: the gap to it squeezed to half the plot when it is
  /// far), the gap under it tinted; null draws none.
  final KuteTrendGoal? goal;

  /// The line's colour; null takes the period's result
  /// ([kuteTrendResultColor]).
  final Color? lineColor;

  /// The plot's height ([kKuteTrendPlotHeight] by default).
  final double height;

  /// The newest point is now: it breathes.
  final bool live;

  /// The P&L fill: marketUp above zero, marketDown below, and the zero
  /// line when the series crosses it (see the file header).
  final bool zeroSplit;

  /// The value the dashed hairline marks (and the scale holds); null: the
  /// period's first value.
  final double? baseline;

  /// The one caption drawn when there is no history ([values] empty).
  final String? emptyCaption;

  /// The point under the finger, null when it lifts.
  final ValueChanged<KuteTrendPoint?>? onScrub;

  /// Once per scrub gesture, on the first point the finger lands on.
  final VoidCallback? onScrubStart;

  /// The range row under the plot; null draws none. With no history the
  /// row is left out too.
  final List<String>? rangeLabels;
  final int selectedRange;
  final ValueChanged<int>? onRangeSelected;

  /// The range row's widest, aligned to the plot's left edge; null (the
  /// default): the row spans the chart's width. A wide pane keeps the
  /// pills at their phone size with it (the Portfolio on EXPANDED).
  final double? rangeMaxWidth;

  /// The laptop's scale ([KuteTrendAxes], see the file header): the dates
  /// in a row of [kKuteTrendTimeAxisHeight] under the plot (with [times]),
  /// the values in a column at the plot's right, which ends before it.
  /// Null (the default, a phone and a tablet): none, the chart as it
  /// always was.
  final KuteTrendAxes? axes;

  /// Whether the live dot breathes. Never under `flutter test` (the loop
  /// would keep every pumpAndSettle waiting); a test that wants the
  /// breath sets this true.
  @visibleForTesting
  static bool? debugBreathe;

  static final bool _inTest = PlatformOs.isFlutterTest;

  static bool get _breathes => debugBreathe ?? !_inTest;

  const KuteTrendChart({
    super.key,
    required this.values,
    this.times,
    this.lines = const [],
    this.goal,
    this.lineColor,
    this.height = kKuteTrendPlotHeight,
    this.live = true,
    this.zeroSplit = false,
    this.baseline,
    this.emptyCaption,
    this.onScrub,
    this.onScrubStart,
    this.rangeLabels,
    this.selectedRange = 0,
    this.onRangeSelected,
    this.rangeMaxWidth,
    this.axes,
  }) : assert(times == null || times.length == values.length);

  @override
  State<KuteTrendChart> createState() => _KuteTrendChartState();
}

class _KuteTrendChartState extends State<KuteTrendChart>
    with TickerProviderStateMixin {
  int? _touchIndex;
  DateTime _lastHaptic = DateTime(0);
  bool _scrubStartReported = false;
  bool _reduceMotion = false;
  bool _entranceStarted = false;

  /// The first paint: 0 → 1 across the width.
  late final AnimationController _drawIn =
      AnimationController(vsync: this, duration: kKuteTrendDrawIn);
  late final Animation<double> _drawInCurve =
      CurvedAnimation(parent: _drawIn, curve: KuteMotion.settle);

  /// Another series: the line tweens between the two, resampled.
  late final AnimationController _morph =
      AnimationController(vsync: this, duration: KuteMotion.chipDuration);
  late final Animation<double> _morphCurve =
      CurvedAnimation(parent: _morph, curve: KuteMotion.chip);
  List<double>? _morphFrom;
  List<double>? _morphTo;

  /// The live dot's breath, looping.
  late final AnimationController _breath =
      AnimationController(vsync: this, duration: kKuteTrendBreath);

  bool get _morphActive => _morphFrom != null && _morph.value < 1.0;

  @override
  void initState() {
    super.initState();
    _morph.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _morphFrom = null;
        _morphTo = null;
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = KuteMotion.reduce(context);
    if (!_entranceStarted) {
      _entranceStarted = true;
      if (_reduceMotion) {
        _drawIn.value = 1.0;
      } else {
        _drawIn.forward();
      }
    }
    _syncBreath();
  }

  @override
  void didUpdateWidget(covariant KuteTrendChart old) {
    super.didUpdateWidget(old);
    _syncBreath();
    if (_touchIndex != null && _touchIndex! >= widget.values.length) {
      _touchIndex = null;
    }
    if (kuteSameSeries(old.values, widget.values) &&
        old.values.length == widget.values.length) {
      return;
    }
    // A live tick: only the newest point moved; repainted in place (a
    // morph on its way finishes on its own).
    if (_onlyLastMoved(old.values, widget.values)) return;
    if (_reduceMotion || old.values.length < 2 || widget.values.length < 2) {
      if (_morphActive) _morph.value = 1.0;
      return;
    }
    // From where the line is now (mid-morph included) to the new series.
    final from = _morphActive
        ? kuteLerpSeries(_morphFrom!, _morphTo!, _morphCurve.value)
        : kuteResampleSeries(old.values, kKuteTrendMorphSamples);
    _morphFrom = from;
    _morphTo = kuteResampleSeries(widget.values, kKuteTrendMorphSamples);
    _morph.forward(from: 0);
  }

  void _syncBreath() {
    final breathe = widget.live &&
        !_reduceMotion &&
        widget.values.isNotEmpty &&
        KuteTrendChart._breathes;
    if (breathe && !_breath.isAnimating) {
      _breath.repeat();
    } else if (!breathe && _breath.isAnimating) {
      _breath.stop();
      _breath.value = 0;
    }
  }

  @override
  void dispose() {
    _drawIn.dispose();
    _morph.dispose();
    _breath.dispose();
    super.dispose();
  }

  // ── scrub ──────────────────────────────────────────────────────────

  void _scrubTo(double dx, double width) {
    final n = widget.values.length;
    // The points sit on the painter's width (the end dot's inset kept).
    final plotW = width - _kRightInset;
    if (n == 0 || plotW <= 0) return;
    final x = dx.clamp(0.0, plotW);
    final idx = n == 1
        ? 0
        : (x / plotW * (n - 1)).round().clamp(0, n - 1).toInt();
    if (idx == _touchIndex) return;
    if (!_scrubStartReported) {
      _scrubStartReported = true;
      widget.onScrubStart?.call();
    }
    final now = DateTime.now();
    if (now.difference(_lastHaptic).inMilliseconds > 100) {
      HapticFeedback.selectionClick();
      _lastHaptic = now;
    }
    setState(() => _touchIndex = idx);
    widget.onScrub?.call(KuteTrendPoint(
        index: idx, value: widget.values[idx], time: widget.times?[idx]));
  }

  void _endScrub() {
    _scrubStartReported = false;
    if (_touchIndex == null) return;
    setState(() => _touchIndex = null);
    widget.onScrub?.call(null);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final values = widget.values;
    final hasHistory = values.isNotEmpty;
    final lineColor = widget.lineColor ??
        (hasHistory
            ? kuteTrendResultColor(c, values.first, values.last)
            : c.textPrimary);
    final interactive = widget.onScrub != null && hasHistory;

    if (!hasHistory) {
      final caption = widget.emptyCaption;
      if (caption == null) return const SizedBox.shrink();
      return Padding(
        padding: EdgeInsets.only(top: 4.h),
        child: Text(
          caption,
          key: const ValueKey('trend-chart-empty'),
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    // The laptop's scale (see the file header): the values' column is as
    // wide as the widest level of the series on screen and its lead.
    final axes = widget.axes;
    final valueLabel = axes?.valueLabel;
    final startValue = widget.baseline ?? values.first;
    final axisStyle = TextStyle(
      fontFamily: kuteChartFontFamily,
      color: c.textTertiary,
      fontSize: kKuteTrendAxisFontSize,
      fontWeight: FontWeight.w600,
      fontFeatures: const [FontFeature.tabularFigures()],
      height: 1.25,
    );
    // The levels of what is drawn (a morph's own frame included), on the
    // painter's own scale.
    List<KuteTrendLevel> levelsOf(
        List<double> series, List<KuteTrendLine> lines) {
      if (axes == null || valueLabel == null) return const [];
      var underZero = startValue < 0;
      for (final v in series) {
        if (v < 0) underZero = true;
      }
      for (final l in lines) {
        for (final v in l.values) {
          if (v < 0) underZero = true;
        }
      }
      return kuteTrendLevels(
        kuteTrendScaleOf(
            values: series,
            startValue: startValue,
            lines: lines,
            goal: widget.goal?.value),
        height: widget.height,
        unitPerValue: axes.unitPerValue,
        minStep: axes.minStep,
        underZero: underZero,
      );
    }

    var column = 0.0;
    if (valueLabel != null) {
      for (final l in levelsOf(values, widget.lines)) {
        final tp = TextPainter(
          text: TextSpan(text: valueLabel(l.value, l.step), style: axisStyle),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        )..layout();
        column = math.max(column, tp.width);
        tp.dispose();
      }
      if (column > 0) column = (column + kKuteTrendScaleLead).ceilToDouble();
    }
    // Never most of a narrow chart.
    double columnIn(double full) => column > full * 0.4 ? 0 : column;

    final plot = LayoutBuilder(builder: (context, constraints) {
      final gutter = columnIn(constraints.maxWidth);
      final width = constraints.maxWidth - gutter;
      final ti = _touchIndex;
      final scrubbing = interactive && ti != null && ti < values.length;
      Widget canvas = AnimatedBuilder(
        animation: Listenable.merge([_drawIn, _morph, _breath]),
        builder: (context, _) {
          final morphed = _morphActive
              ? kuteLerpSeries(_morphFrom!, _morphTo!, _morphCurve.value)
              : null;
          final levels = gutter > 0
              ? levelsOf(morphed ?? values,
                  morphed == null ? widget.lines : const [])
              : const <KuteTrendLevel>[];
          final line = CustomPaint(
            size: Size(width, widget.height),
            painter: _KuteTrendPainter(
              values: morphed ?? values,
              startValue: startValue,
              lines: morphed == null ? widget.lines : const [],
              levels: [for (final l in levels) l.y],
              levelColor: c.border,
              lineColor: lineColor,
              hairlineColor: c.border,
              surfaceColor: c.surface,
              drawIn: _drawInCurve.value,
              breath: _breath.isAnimating
                  ? math.sin(_breath.value * math.pi).abs()
                  : 0,
              scrubIndex: scrubbing ? ti : null,
              scrubHairline: c.textTertiary,
              zeroSplit: widget.zeroSplit,
              // A zero baseline is the zero line already (dashed).
              zeroLine: widget.zeroSplit && widget.baseline != 0,
              zeroLineColor:
                  c.textTertiary.withValues(alpha: kKuteZeroLineAlpha),
              goal: widget.goal,
              goalColor: c.textTertiary,
              // The app's face (a painter's text has no inherited style).
              goalLabelStyle: DefaultTextStyle.of(context).style.copyWith(
                color: c.textTertiary,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          );
          if (gutter <= 0 || valueLabel == null) return line;
          // The values, each centred on its hairline, their digits ending
          // at the chart's right edge.
          const box = 20.0;
          return Row(
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              line,
              SizedBox(
                key: const ValueKey('trend-chart-scale'),
                width: gutter,
                height: widget.height,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (final l in levels)
                      Positioned(
                        top: l.y - box / 2,
                        right: 0,
                        height: box,
                        child: Center(
                          child: Text(
                            valueLabel(l.value, l.step),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                            textScaler: TextScaler.noScaling,
                            style: axisStyle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      );
      if (interactive) {
        canvas = GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (d) => _scrubTo(d.localPosition.dx, width),
          onHorizontalDragUpdate: (d) => _scrubTo(d.localPosition.dx, width),
          onHorizontalDragEnd: (_) => _endScrub(),
          onHorizontalDragCancel: _endScrub,
          onLongPressStart: (d) => _scrubTo(d.localPosition.dx, width),
          onLongPressMoveUpdate: (d) => _scrubTo(d.localPosition.dx, width),
          onLongPressEnd: (_) => _endScrub(),
          onLongPressCancel: _endScrub,
          child: canvas,
        );
      }
      return canvas;
    });

    final labels = widget.rangeLabels;
    final times = widget.times;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          key: const ValueKey('trend-chart-plot'),
          height: widget.height,
          child: RepaintBoundary(child: plot),
        ),
        if (axes != null && times != null && times.length >= 2)
          _KuteTrendTimeAxis(
            times: times,
            column: columnIn,
            locale: kuteChartLocale(context),
            color: c.textTertiary,
          ),
        if (labels != null) ...[
          SizedBox(height: kKuteTrendRangeGap.h),
          _rangeRow(KuteChartRangeRow(
            key: const ValueKey('trend-chart-ranges'),
            labels: labels,
            selectedIndex: widget.selectedRange,
            onSelected: widget.onRangeSelected ?? (_) {},
          )),
        ],
      ],
    );
  }

  /// The range row, at most [KuteTrendChart.rangeMaxWidth] wide on the
  /// plot's left edge.
  Widget _rangeRow(Widget row) {
    final max = widget.rangeMaxWidth;
    if (max == null) return row;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: max), child: row),
    );
  }
}

/// Inset on the right so the end dot (breathing) stays whole.
const double _kRightInset = 6;

/// The dates under the plot ([kuteTrendTimeLabels]), each centred under
/// the point it names and kept inside the chart; [column] is the values'
/// column for a chart that wide, which the points stop before. Time runs
/// left to right in every language.
class _KuteTrendTimeAxis extends StatelessWidget {
  const _KuteTrendTimeAxis({
    required this.times,
    required this.column,
    required this.locale,
    required this.color,
  });

  final List<DateTime> times;
  final double Function(double full) column;
  final String? locale;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: color,
      fontSize: kKuteTrendAxisFontSize,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return SizedBox(
      key: const ValueKey('trend-chart-times'),
      height: kKuteTrendTimeAxisHeight,
      child: LayoutBuilder(builder: (context, constraints) {
        final full = constraints.maxWidth;
        const labelW = 96.0;
        final maxLeft = math.max(0.0, full - labelW);
        final labels = kuteTrendTimeLabels(
            times, full - column(full) - _kRightInset, locale);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            for (final l in labels)
              Positioned(
                left: (l.x - labelW / 2).clamp(0.0, maxLeft).toDouble(),
                width: labelW,
                top: 6,
                child: Text(
                  l.text,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr,
                  textScaler: TextScaler.noScaling,
                  style: style,
                ),
              ),
          ],
        );
      }),
    );
  }
}

/// Whether [b] is [a] with only its last point moved (a live tick).
bool _onlyLastMoved(List<double> a, List<double> b) {
  if (a.length != b.length || a.length < 2) return false;
  for (var i = 0; i < a.length - 1; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

class _KuteTrendPainter extends CustomPainter {
  final List<double> values;
  final double startValue;
  final List<KuteTrendLine> lines;

  /// The value scale's levels, px from the top ([kuteTrendLevels]): a
  /// hairline across the plot at each, under everything. Empty: none.
  final List<double> levels;
  final Color levelColor;
  final Color lineColor;
  final Color hairlineColor;
  final Color surfaceColor;
  final double drawIn;
  final double breath;
  final int? scrubIndex;
  final Color scrubHairline;
  final bool zeroSplit;
  final bool zeroLine;
  final Color zeroLineColor;
  final KuteTrendGoal? goal;
  final Color goalColor;
  final TextStyle goalLabelStyle;

  const _KuteTrendPainter({
    required this.values,
    required this.startValue,
    required this.lines,
    this.levels = const [],
    this.levelColor = const Color(0x00000000),
    required this.lineColor,
    required this.hairlineColor,
    required this.surfaceColor,
    required this.drawIn,
    required this.breath,
    required this.scrubIndex,
    required this.scrubHairline,
    required this.zeroSplit,
    this.zeroLine = true,
    required this.zeroLineColor,
    required this.goal,
    required this.goalColor,
    required this.goalLabelStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final n = values.length;
    if (n == 0 || size.width <= 0 || size.height <= 0) return;
    final plotW = size.width - _kRightInset;
    // The scale ([KuteTrendScale]): the band of every value on screen, the
    // start and the extra lines, a flat band centred, and the gap up to a
    // goal over it, to scale or squeezed to half; a tenth free above and
    // below.
    final g = goal;
    final scale = kuteTrendScaleOf(
        values: values, startValue: startValue, lines: lines, goal: g?.value);
    const top = 6.0;
    double yOf(double v) => kuteTrendPlotY(scale, v, size.height);
    double xOf(int i, int count) =>
        count <= 1 ? plotW : i / (count - 1) * plotW;

    final yStart = yOf(startValue);
    var vMin = values.first, vMax = values.first;
    for (final v in values) {
      if (v < vMin) vMin = v;
      if (v > vMax) vMax = v;
    }
    final yZero = yOf(0).clamp(0.0, size.height);
    final crossesZero = zeroSplit && zeroLine && vMin < 0 && vMax > 0;

    // The value scale's levels: a hairline across the plot at each, on
    // the pixel grid, under everything; not where the start's dashed
    // line, the goal's or the zero line already stands.
    if (levels.isNotEmpty) {
      final level = Paint()
        ..color = levelColor
        ..strokeWidth = 1;
      final yGoal = g != null && g.value.isFinite ? yOf(g.value) : null;
      for (final y in levels) {
        if ((y - yStart).abs() < 1.5) continue;
        if (yGoal != null && (y - yGoal).abs() < 1.5) continue;
        if (crossesZero && (y - yZero).abs() < 1.5) continue;
        final py = y.floorToDouble() + 0.5;
        canvas.drawLine(Offset(0, py), Offset(size.width, py), level);
      }
    }

    // The reference: a dashed hairline at the period's first value.
    final hair = Paint()
      ..color = hairlineColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (var x = 0.0; x < size.width; x += 6) {
      canvas.drawLine(Offset(x, yStart),
          Offset(math.min(x + 3, size.width), yStart), hair);
    }

    // The goal: a dashed line in textTertiary, its small label as a tag
    // over the line's RIGHT end on a backing in the surface colour, above
    // the line (below it when the top has no room); it never reads as a
    // row of the header. Should that put it over the line's last point
    // (the goal just above or below it), it ends just short of the point.
    if (g != null && g.value.isFinite) {
      final yGoal = yOf(g.value);
      final dash = Paint()
        ..color = goalColor
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke;
      for (var x = 0.0; x < size.width; x += 7) {
        canvas.drawLine(
            Offset(x, yGoal), Offset(math.min(x + 4, size.width), yGoal), dash);
      }
      if (g.label.isNotEmpty) {
        final tp = TextPainter(
          text: TextSpan(text: g.label, style: goalLabelStyle),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        )..layout(maxWidth: size.width * 0.6);
        const gap = 3.0;
        final above = yGoal - gap - tp.height;
        final y = above >= 0 ? above : yGoal + gap;
        var x = size.width - tp.width;
        final last = Offset(xOf(n - 1, n), yOf(values.last));
        final tag = Rect.fromLTWH(x - 4, y - 1, tp.width + 4, tp.height + 2);
        if (tag.inflate(6).contains(last)) {
          x = math.max(0, last.dx - 12 - tp.width);
        }
        canvas.drawRect(
            Rect.fromLTWH(x - 4, y - 1, tp.width + 8, tp.height + 2),
            Paint()..color = surfaceColor);
        tp.paint(canvas, Offset(x, y));
      }
    }

    // The split chart's zero line, when the series crosses zero.
    if (crossesZero) {
      canvas.drawLine(
          Offset(0, yZero),
          Offset(size.width, yZero),
          Paint()
            ..color = zeroLineColor
            ..strokeWidth = 1);
    }

    // What has been drawn so far of the first paint.
    final reveal = Rect.fromLTWH(0, 0, size.width * drawIn, size.height);
    canvas.save();
    canvas.clipRect(reveal);

    // The extra lines, under the main one.
    for (final l in lines) {
      if (l.values.length < 2) continue;
      final pts = [
        for (var i = 0; i < l.values.length; i++)
          Offset(xOf(i, l.values.length), yOf(l.values[i]))
      ];
      canvas.drawPath(
          kuteMonotonePath(pts), kuteStrokePaint(l.color, width: 1.5));
    }

    final pts = [for (var i = 0; i < n; i++) Offset(xOf(i, n), yOf(values[i]))];
    final path = kuteMonotonePath(pts);

    // The gap to the goal: the area between the line and the goal line,
    // only where the line is still under it, tinted in the goal's colour
    // fading down from the goal (the gap being closed), in with the draw.
    if (g != null && g.value.isFinite && n >= 2) {
      final yGoal = yOf(g.value);
      var lowest = yGoal;
      for (final p in pts) {
        if (p.dy > lowest) lowest = p.dy;
      }
      if (lowest - yGoal > 1) {
        final gapFill = Path.from(path)
          ..lineTo(pts.last.dx, yGoal)
          ..lineTo(pts.first.dx, yGoal)
          ..close();
        final shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            goalColor.withValues(alpha: kKuteTrendGoalGapAlpha * drawIn),
            goalColor.withValues(alpha: 0.2 * kKuteTrendGoalGapAlpha * drawIn),
          ],
        ).createShader(Rect.fromLTWH(0, yGoal, size.width, lowest - yGoal));
        canvas.save();
        canvas.clipRect(Rect.fromLTWH(0, yGoal, size.width, size.height));
        canvas.drawPath(gapFill, Paint()..shader = shader);
        canvas.restore();
      }
    }

    // The split fill: between the line and zero, up above and down
    // below (zero off the plot: its edge), fading in with the draw.
    if (zeroSplit && n >= 2) {
      final fill = Path.from(path)
        ..lineTo(pts.last.dx, yZero)
        ..lineTo(pts.first.dx, yZero)
        ..close();
      final shader = kuteZeroSplitGradient(
        zeroFraction: yZero / size.height,
        up: AppColors.marketUp,
        down: AppColors.marketDown,
        alpha: kKuteZeroSplitAlpha * drawIn,
      ).createShader(Offset.zero & size);
      canvas.drawPath(fill, Paint()..shader = shader);
    } else if (n >= 2) {
      // The fill: 18% of the line colour fading to nothing, behind the
      // line, fading in with the draw.
      final fill = Path.from(path)
        ..lineTo(pts.last.dx, size.height)
        ..lineTo(pts.first.dx, size.height)
        ..close();
      final shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          lineColor.withValues(alpha: 0.18 * drawIn),
          lineColor.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromLTWH(0, top, size.width, size.height - top));
      canvas.drawPath(fill, Paint()..shader = shader);
    }
    canvas.drawPath(path, kuteStrokePaint(lineColor, width: 2));
    canvas.restore();

    // The last point: a dot, breathing while live.
    if (drawIn >= 1) {
      final end = pts.last;
      final r = 4 * (1 + 0.35 * breath);
      if (breath > 0) {
        canvas.drawCircle(end, r * 1.8,
            Paint()..color = lineColor.withValues(alpha: 0.12 * breath));
      }
      canvas.drawCircle(end, r, Paint()..color = lineColor);
    }

    // The scrub: a hairline and an 8 px dot on the line.
    final si = scrubIndex;
    if (si != null && si >= 0 && si < n) {
      final p = pts[si];
      canvas.drawLine(
          Offset(p.dx, 0),
          Offset(p.dx, size.height),
          Paint()
            ..color = scrubHairline
            ..strokeWidth = 1);
      canvas.drawCircle(p, 6, Paint()..color = surfaceColor);
      canvas.drawCircle(p, 4, Paint()..color = lineColor);
    }
  }

  @override
  bool shouldRepaint(covariant _KuteTrendPainter old) =>
      !identical(old.values, values) ||
      old.startValue != startValue ||
      old.lines != lines ||
      !listEquals(old.levels, levels) ||
      old.levelColor != levelColor ||
      old.lineColor != lineColor ||
      old.hairlineColor != hairlineColor ||
      old.drawIn != drawIn ||
      old.breath != breath ||
      old.scrubIndex != scrubIndex ||
      old.zeroSplit != zeroSplit ||
      old.zeroLine != zeroLine ||
      old.zeroLineColor != zeroLineColor ||
      old.goal != goal ||
      old.goalColor != goalColor ||
      old.goalLabelStyle != goalLabelStyle;
}

/// The range row under a chart: small 12 sp text pills sharing the width,
/// the picked one the home strip's small white pill (the hairline, the
/// shadow) sliding to its slot on the chip spring. Reduce Motion: it
/// jumps.
class KuteChartRangeRow extends StatelessWidget {
  const KuteChartRangeRow({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.height = 28,
  });

  final List<String> labels;
  final int selectedIndex;

  /// Called with the index tapped, the picked one included.
  final ValueChanged<int> onSelected;

  /// The row's height, in design points.
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final reduce = KuteMotion.reduce(context);
    final n = labels.length;
    if (n == 0) return const SizedBox.shrink();
    final picked = selectedIndex.clamp(0, n - 1);
    final h = height.h;
    final base = DefaultTextStyle.of(context).style;
    return SizedBox(
      height: h,
      child: LayoutBuilder(builder: (context, constraints) {
        final slot = constraints.maxWidth / n;
        return Stack(
          children: [
            AnimatedPositioned(
              duration: reduce ? Duration.zero : KuteMotion.chipDuration,
              curve: reduce ? Curves.linear : KuteMotion.chip,
              left: slot * picked,
              top: 0,
              width: slot,
              height: h,
              child: Container(
                key: const ValueKey('range-row-thumb'),
                decoration: BoxDecoration(
                  color: isLight ? Colors.white : c.surface,
                  borderRadius: BorderRadius.circular(h / 2),
                  border: Border.all(
                    color: isLight ? c.border : c.borderSubtle,
                    width: isLight ? 1.0 : 0.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isLight
                          ? Colors.black.withValues(alpha: 0.04)
                          : Colors.transparent,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                for (var i = 0; i < n; i++)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: i == picked,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onSelected(i),
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: reduce
                                ? Duration.zero
                                : const Duration(milliseconds: 150),
                            style: base.merge(TextStyle(
                              color:
                                  i == picked ? c.textPrimary : c.textTertiary,
                              fontSize: 12.sp,
                              fontWeight: i == picked
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              height: 1.0,
                            )),
                            child: Text(labels[i], maxLines: 1),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
