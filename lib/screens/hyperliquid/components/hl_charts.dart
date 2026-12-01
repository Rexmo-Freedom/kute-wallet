// lib/screens/hyperliquid/components/hl_charts.dart
//
// Reusable, self-contained chart widgets for the Hyperliquid Trading tab.
// No Riverpod dependency — callers pass in the candle data (see
// hyperliquid_candles_provider.dart for the live source) so these paint
// the same whether the bars are REST-seeded history or a live-ticking WS
// feed.
//
//   * [HlCandlestickChart] — the detail-sheet chart. A modern candlestick
//     chart (founder, 31 October 2026: "it looks like old fintech"): per-bar
//     body (open→close, green up / red down, 1 px rounded corners, never
//     under 3 px wide) + a 1 px high-low wick; a window with more bars
//     than fit at that width is drawn from merged bars (hlResampleCandles)
//     so 1W never turns to noise. NO grid: the price axis is at most three
//     faint round-number labels at the right edge (hlPriceAxisLabels,
//     never under zero, never "-0"), plus the live price as a small filled
//     pill in the last bar's colour with a 1 px dashed hairline from the
//     last bar to it. Volume is a low band under the bars (40 px at
//     most, 60% of the bar colours, no baseline). A touch-scrub crosshair
//     (shared KuteChartCrosshair layer: hairline + value bubble + bottom
//     time chip, with the richer readout staying in the header row). Line mode
//     renders through the shared chart engine (monotone cubic smoothing,
//     cached gradient fill, endpoint dot + live pulse) and supports the
//     animated timeframe morph via [HlCandlestickChart.morphKey]. Handles
//     1..N candles; empty shows a placeholder. Gestures outside editing
//     mode follow TradingView: drag pans, two fingers pinch to zoom, a
//     long press (then slide) shows the crosshair, a vertical drag on the
//     left price strip (or the tag column) scales the axis.
//     Every label the chart writes beside its data (the latest price,
//     the trade lines' tags, the price scale) sits in a tag column of its
//     own at the right ([hlChartTagGutter]); the bars, the line, the
//     volume, the drawings and the indicator panes end where it starts,
//     so no label covers them and none is cut.
//   * [HlLineSparkline] — the market-CARD mini chart. A clean 1.5 px line
//     (up/down colored vs first→last close) over a faint dotted baseline
//     at its first value, no fill, min–max normalized so crypto prices far
//     from zero still read. This is what the browse cards use.
//   * [HlLiveDot] — the small green "LIVE" pip reused wherever a live WS
//     feed is on.
//
// LIVE feel: when [HlCandlestickChart.isLive] the leading candle mutates
// in place as WS frames arrive (the provider upserts by open-time), so the
// rightmost bar visibly ticks; in line mode the endpoint additionally
// eases to each new price over 250ms instead of jumping.

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show PointMode;

import 'package:flutter/foundation.dart' show kIsWeb, listEquals, setEquals;
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'
    show
        DragStartBehavior,
        GestureBinding,
        PointerDeviceKind,
        PointerPanZoomStartEvent,
        PointerPanZoomUpdateEvent,
        PointerScaleEvent,
        PointerScrollEvent,
        PointerSignalEvent,
        TapUpDetails,
        kDoubleTapSlop,
        kDoubleTapTimeout;
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// intl also exports a `TextDirection` (LTR/RTL) that shadows dart:ui's —
// hide it so the TextPainter below resolves the Flutter one.
import 'package:intl/intl.dart' hide TextDirection;

import 'package:kute/services/device_performance.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/helpers/hyperliquid_activity.dart'
    show
        HlFillEffect,
        HlFillKind,
        hlFillActionTitle,
        hlFillEffect,
        hlFillTone;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_advanced_layers.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_funding_pane.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_indicator_catalog.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_indicator_frame.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_indicator_series.dart';
import 'package:kute/models/chart_drawing.dart';
import 'package:kute/models/hl_price_line.dart';
import 'package:kute/models/hyperliquid_market.dart' show HlFill, HlMarket;
import 'package:kute/models/hyperliquid_model.dart';
import 'package:kute/screens/hyperliquid/components/hl_chart_opening.dart';
import 'package:kute/screens/hyperliquid/components/hl_drawing_placement.dart';
import 'package:kute/screens/hyperliquid/components/hl_drawing_settings_sheet.dart'
    show hlFibLevelText;
import 'package:kute/screens/hyperliquid/components/hl_drawing_tools.dart';
import 'package:kute/screens/hyperliquid/components/hl_price_lines_chart.dart';
import 'package:kute/screens/hyperliquid/components/hl_format.dart';
import 'package:kute/screens/polymarket/components/poly_chart_tags.dart'
    show kPolyTagLead, kPolyTagMaxGutterShare;
import 'package:kute/screens/shared/charts/kute_chart_autoscale.dart';
import 'package:kute/screens/shared/charts/kute_chart_core.dart';
import 'package:kute/screens/shared/charts/kute_chart_crosshair.dart';
import 'package:kute/screens/shared/charts/kute_chart_drawings.dart';
import 'package:kute/screens/shared/charts/kute_chart_format.dart';
import 'package:kute/screens/shared/charts/kute_chart_signals.dart';
import 'package:kute/screens/shared/charts/kute_chart_trade_lines.dart';
import 'package:kute/screens/shared/charts/kute_chart_indicators.dart';
import 'package:kute/theme/app_theme.dart';

// ───────────────────────────── LIVE dot ─────────────────────────────

/// Small green pip + "LIVE" caption — the shared live-feed indicator (same
/// grammar as the order book's inline LIVE badge). The pip breathes on a
/// 1600ms loop (opacity + slight scale) so it matches the Polymarket
/// chart's live affordance; the loop is decorative, so it's gated off
/// under Reduce Motion, and the AnimatedBuilder + RepaintBoundary keep
/// the per-frame work confined to the tiny pip — never the chart canvas.
class HlLiveDot extends StatefulWidget {
  final String label;
  final Color color;
  const HlLiveDot(
      {super.key, this.label = 'LIVE', this.color = AppColors.marketUp});

  @override
  State<HlLiveDot> createState() => _HlLiveDotState();
}

class _HlLiveDotState extends State<HlLiveDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    if (reduceMotion) {
      if (_pulse.isAnimating) _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _pulse,
            builder: (_, __) {
              // Triangle wave 0→1→0 for a smooth breathe, no snap at loop.
              final v = _pulse.value;
              final breathe = v < 0.5 ? v * 2 : 2 - v * 2;
              return Transform.scale(
                scale: 0.92 + breathe * 0.16,
                child: Container(
                  width: 6.w,
                  height: 6.w,
                  decoration: BoxDecoration(
                    color:
                        widget.color.withValues(alpha: 0.55 + breathe * 0.45),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(width: 4.w),
        Text(
          widget.label,
          style: TextStyle(
            color: c.textSecondary,
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────── shared geometry ───────────────────────────

/// A price-axis domain in axis space (price, or ln(price) when [log]):
/// the scale every layer of one frame maps through. The host animates it
/// between autoscale targets, or holds a manual one.
typedef HlPriceDomain = ({double lo, double hi, bool log});

/// The volume band under the bars: never taller than this.
const double kHlVolumeBandMax = 40.0;

/// The room between the price area and the volume band.
const double _hlVolumeBandGap = 6.0;

/// The volume band's height on a plot [height] tall: a low band, 16% of
/// the plot up to [kHlVolumeBandMax].
double hlVolumeBandHeight(double height) =>
    math.max(0.0, math.min(kHlVolumeBandMax, height * 0.16));

/// Height of the price area once the volume band and its gap are taken
/// off the bottom.
double _hlPriceAreaHeight(double height, bool showVolume) => showVolume
    ? math.max(1.0, height - hlVolumeBandHeight(height) - _hlVolumeBandGap)
    : height;

/// Price-area layout + y-domain for one paint/resolve pass. Both the data
/// painter and the crosshair/pulse resolvers derive their coordinates from
/// this single computation so overlays land exactly on the line/candles.
/// [domain] is the host's shown (autoscaled or manual) domain; without it
/// the domain is fitted to [candles] with the autoscale margins. A morph
/// series always fits itself, since its tween is the animation.
({double priceH, double loP, double rangeP, bool log}) _hlPriceGeometry({
  required List<HyperliquidCandle> candles,
  required bool renderAsLine,
  required bool showVolume,
  required double height,
  bool logScale = false,
  double? leadingClose,
  List<double>? morphSeries,
  HlPriceDomain? domain,
}) {
  final priceH = _hlPriceAreaHeight(height, showVolume);
  final morphing = morphSeries != null && morphSeries.isNotEmpty;
  if (candles.isEmpty && !morphing) {
    // Nothing to fit (a tape that emptied between layout and paint):
    // a unit domain keeps every mapping finite instead of asking an
    // empty list for its first bar.
    return (priceH: priceH, loP: 0.0, rangeP: 1.0, log: false);
  }
  if (domain != null && !morphing) {
    final span = domain.hi - domain.lo;
    return (
      priceH: priceH,
      loP: domain.lo,
      rangeP: span > 0 ? span : 1.0,
      log: domain.log,
    );
  }

  // Line mode spans the close series (a tighter, card-like range); candle
  // mode spans the wicks.
  double lo, hi;
  if (morphing) {
    lo = morphSeries.first;
    hi = morphSeries.first;
    for (final v in morphSeries) {
      if (v < lo) lo = v;
      if (v > hi) hi = v;
    }
  } else if (renderAsLine) {
    lo = candles.first.close;
    hi = candles.first.close;
    final n = candles.length;
    for (var i = 0; i < n; i++) {
      final v = (i == n - 1 && leadingClose != null)
          ? leadingClose
          : candles[i].close;
      if (v < lo) lo = v;
      if (v > hi) hi = v;
    }
  } else {
    lo = candles.first.low;
    hi = candles.first.high;
    for (final k in candles) {
      if (k.low < lo) lo = k.low;
      if (k.high > hi) hi = k.high;
    }
  }
  // Log price axis: fit the domain in ln space (prices are strictly
  // positive on every HL market; a non-positive lo falls back to linear
  // so the mapping can never blow up).
  final useLog = logScale && lo > 0;
  if (useLog) {
    lo = kuteLogPrice(lo);
    hi = kuteLogPrice(hi);
  }
  final fitted = kuteAutoScaleDomain(lo, hi);
  final rangeP =
      (fitted.maxY - fitted.minY) > 0 ? (fitted.maxY - fitted.minY) : 1.0;
  return (priceH: priceH, loP: fitted.minY, rangeP: rangeP, log: useLog);
}

/// The least share of the fitted scale the bars keep when the indicators
/// on the price widen it: a far-off line (a pivot two days of range away
/// on a 1m chart) leaves the view before it squashes the candles.
const double kHlFitBarsMinShare = 0.25;

/// The autoscale's fit of bars spanning [lo]..[hi] with the indicators on
/// the price spanning [indLo]..[indHi], all in axis space (price, or
/// ln(price) on a log axis): as TradingView's auto scale, the scale takes
/// everything drawn on the price in, so a band is never cut flat at the
/// plot's edge. The widening stops where the bars would keep less than
/// [kHlFitBarsMinShare] of the scale, shared between the two sides as they
/// asked for it.
({double lo, double hi}) hlFitWithIndicators(
  double lo,
  double hi,
  double? indLo,
  double? indHi,
) {
  if (indLo == null || indHi == null) return (lo: lo, hi: hi);
  var below = math.max(0.0, lo - indLo);
  var above = math.max(0.0, indHi - hi);
  final span = hi - lo;
  if (span > 0) {
    final room = span * (1 / kHlFitBarsMinShare - 1);
    final wanted = below + above;
    if (wanted > room) {
      below *= room / wanted;
      above *= room / wanted;
    }
  }
  return (lo: lo - below, hi: hi + above);
}

/// Price → domain-space value for the shared geometry: identity on a
/// linear axis, ln() on a log axis.
double _hlMapPrice(double v, bool log) => log ? kuteLogPrice(v) : v;

// ───────────────────────────── fill markers ─────────────────────────────

/// One of the user's own fills resolved to its place on the plot: the
/// fill, the bar whose time bucket holds it, the exact point it traded at
/// ([dot]) and the badge that names it ([center], [badgeHalfWidth]).
/// Fills whose badges would pile up (same side, same or adjacent bars)
/// share one badge: every member carries the same [cluster], [center] and
/// [count], and only the [lead] paints the badge and its stem. Produced
/// by [hlResolveFillMarkers] for both the data painter (drawing) and the
/// host (tap hit-testing) so the two can never disagree about where a
/// marker sits.
class HlFillMarker {
  final HlFill fill;
  final int barIndex;

  /// Centre of the badge, shared by every fill on it.
  final Offset center;

  /// The fill's own time+price point on the plot.
  final Offset dot;

  /// Half the badge's width: [hlFillMarkerRadius] for one fill, wider for
  /// a merged badge that also writes its count.
  final double badgeHalfWidth;

  /// Index of the badge this fill rides; -1 = a badge of its own.
  final int cluster;

  /// How many fills share the badge.
  final int count;

  /// Whether this fill paints the shared badge and its stem.
  final bool lead;

  HlFillMarker({
    required this.fill,
    required this.barIndex,
    required this.center,
    Offset? dot,
    this.badgeHalfWidth = hlFillMarkerRadius,
    this.cluster = -1,
    this.count = 1,
    this.lead = true,
  }) : dot = dot ?? center;

  /// The badge's bounds: a disc for one fill, a pill for several.
  Rect get badge => Rect.fromCenter(
      center: center,
      width: badgeHalfWidth * 2,
      height: hlFillMarkerRadius * 2);

  /// Whether the badge sits above its price point.
  bool get badgeAbove => center.dy < dot.dy;
}

/// Radius of the fill badge, in px: a 17px disc, the size trading apps
/// give their own buy/sell marks, readable over the line or the candles
/// at a glance. The tooltip still carries the detail.
const double hlFillMarkerRadius = 8.5;

/// Radius of the dot at the fill's exact price.
const double hlFillMarkerDotRadius = 3.0;

/// Price dot → badge centre, in px. The gap between the two carries a
/// short stem, so the exact point is never ambiguous.
const double hlFillMarkerOffset = 19.0;

/// Touch radius (px) inside which a tap on the plot picks a fill marker.
const double hlFillMarkerHitRadius = 22.0;

/// Same-side fills closer than this (px) to the first fill of a badge
/// join that badge instead of drawing one of their own.
const double hlFillMarkerMergeSpan = hlFillMarkerRadius * 2 + 4;

/// A merged badge grows by this much per count character, plus the gap
/// between its glyph and the count.
const double _hlFillCountCharW = 6.5;
const double _hlFillCountGap = 2.5;
const double _hlFillGlyphW = 9.0;
const double _hlFillGlyphH = 7.5;
const double _hlFillCountSize = 10.5;

/// Gap kept between two badges when one has to step past another.
const double _hlFillBadgeGap = 1.5;

String _hlFillCountText(int count) => count > 99 ? '99+' : '$count';

double _hlFillBadgeHalfWidth(int count) => count <= 1
    ? hlFillMarkerRadius
    : hlFillMarkerRadius +
        (_hlFillCountGap +
                _hlFillCountText(count).length * _hlFillCountCharW +
                2) /
            2;

/// Maps the user's fills onto the plotted tape. The x position is found by
/// locating the BAR whose bucket contains the fill's timestamp — never by
/// linear time→index arithmetic, which is wrong the moment the tape has
/// gaps (thin markets return only traded buckets, so bar i does NOT sit at
/// firstT + i×bucket). Fills outside the tape or with no price are
/// skipped.
///
/// Each fill gets a dot at its exact price. Its badge sits below that
/// point for a buy and above it for a sell, so an entry and an exit
/// sharing a candle at nearly the same price both stay visible; a badge
/// that would leave the price area flips to the other side, and one that
/// would touch a badge already placed steps further out. Same-side fills
/// on the same or adjacent bars share one badge with a count. Returns the
/// markers in [fills] order, or an empty list for a tape under two bars.
List<HlFillMarker> hlResolveFillMarkers({
  required List<HyperliquidCandle> candles,
  required List<HlFill> fills,
  required Size size,
  required bool renderAsLine,
  required bool showVolume,
  bool logScale = false,
  double? leadingClose,
  HlPriceDomain? domain,
}) {
  final n = candles.length;
  if (fills.isEmpty || n < 2 || size.width <= 0 || size.height <= 0) {
    return const [];
  }
  final geom = _hlPriceGeometry(
    candles: candles,
    renderAsLine: renderAsLine,
    showVolume: showVolume,
    height: size.height,
    logScale: logScale,
    leadingClose: renderAsLine ? leadingClose : null,
    domain: domain,
  );
  final priceH = geom.priceH;
  double toY(double v) =>
      priceH * (1 - (_hlMapPrice(v, geom.log) - geom.loP) / geom.rangeP);
  final slot = size.width / n;
  final firstT = candles.first.openTime.millisecondsSinceEpoch;
  final lastT = candles.last.openTime.millisecondsSinceEpoch;
  var bucketMs = candles.last.closeTime.millisecondsSinceEpoch - lastT;
  if (bucketMs <= 0) {
    bucketMs = lastT - candles[n - 2].openTime.millisecondsSinceEpoch;
  }
  if (bucketMs <= 0) bucketMs = 1;

  // ── Each fill's own point, kept inside the price area.
  const r = hlFillMarkerRadius;
  const dotMin = hlFillMarkerDotRadius + 1;
  final dotMax = math.max(dotMin, priceH - hlFillMarkerDotRadius - 1);
  final raw = <({HlFill fill, int bar, Offset dot})>[];
  for (final f in fills) {
    if (f.px <= 0 || !f.px.isFinite) continue;
    if (f.time < firstT || f.time > lastT + bucketMs) continue;
    // Binary search: the last bar whose openTime <= fill time.
    var lo = 0, hi = n - 1;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (candles[mid].openTime.millisecondsSinceEpoch <= f.time) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    final y = toY(f.px);
    raw.add((
      fill: f,
      bar: lo,
      dot: Offset(
          (lo + 0.5) * slot, y.isFinite ? y.clamp(dotMin, dotMax) : dotMax),
    ));
  }
  if (raw.isEmpty) return const [];

  // ── Badges: per side, in x order, a fill joins the open badge while it
  // sits within [hlFillMarkerMergeSpan] of that badge's first fill.
  final clusterOf = List<int>.filled(raw.length, -1);
  final clusters = <List<int>>[];
  for (final buy in const [true, false]) {
    final idx = [
      for (var i = 0; i < raw.length; i++)
        if (raw[i].fill.isBuy == buy) i
    ]..sort((a, b) {
        final c = raw[a].dot.dx.compareTo(raw[b].dot.dx);
        return c != 0 ? c : raw[a].fill.time.compareTo(raw[b].fill.time);
      });
    List<int>? open;
    var openX = 0.0;
    for (final i in idx) {
      if (open == null || raw[i].dot.dx - openX > hlFillMarkerMergeSpan) {
        open = [i];
        openX = raw[i].dot.dx;
        clusters.add(open);
      } else {
        open.add(i);
      }
      clusterOf[i] = clusters.length - 1;
    }
  }

  // ── Place each badge, left to right.
  const minC = r + 1;
  final maxC = math.max(minC, priceH - r - 1);
  final centers = List<Offset>.filled(clusters.length, Offset.zero);
  final halfW = List<double>.filled(clusters.length, r);
  final leads = List<int>.filled(clusters.length, 0);
  final order = List<int>.generate(clusters.length, (i) => i)
    ..sort((a, b) => raw[clusters[a].first]
        .dot
        .dx
        .compareTo(raw[clusters[b].first].dot.dx));
  final placed = <Rect>[];
  for (final c in order) {
    final members = clusters[c];
    final buy = raw[members.first].fill.isBuy;
    // The stem joins the member nearest the badge's side (the lowest buy,
    // the highest sell), so a badge never covers its own fills' dots.
    var lead = members.first;
    for (final i in members) {
      final dy = raw[i].dot.dy, best = raw[lead].dot.dy;
      if (buy ? dy > best : dy < best) lead = i;
    }
    leads[c] = lead;
    final d = raw[lead].dot;
    final hw = _hlFillBadgeHalfWidth(members.length);
    halfW[c] = hw;
    final cx =
        d.dx.clamp(hw + 1, math.max(hw + 1, size.width - hw - 1)).toDouble();
    // Its own side first (buys below, sells above); past an edge, or with
    // no room to step clear of a neighbour, the other side.
    double? place(bool above) {
      var cy = above ? d.dy - hlFillMarkerOffset : d.dy + hlFillMarkerOffset;
      for (var guard = 0; guard < 8; guard++) {
        if (cy < minC || cy > maxC) return null;
        final rect = Rect.fromCenter(
                center: Offset(cx, cy), width: hw * 2, height: r * 2)
            .inflate(_hlFillBadgeGap);
        Rect? hit;
        for (final p in placed) {
          if (p.overlaps(rect)) {
            hit = p;
            break;
          }
        }
        if (hit == null) return cy;
        cy = above
            ? hit.top - _hlFillBadgeGap - r
            : hit.bottom + _hlFillBadgeGap + r;
      }
      return null;
    }

    final prefer = !buy;
    final cy = place(prefer) ??
        place(!prefer) ??
        (prefer ? d.dy - hlFillMarkerOffset : d.dy + hlFillMarkerOffset)
            .clamp(minC, maxC)
            .toDouble();
    centers[c] = Offset(cx, cy);
    placed.add(
        Rect.fromCenter(center: centers[c], width: hw * 2, height: r * 2));
  }

  return [
    for (var i = 0; i < raw.length; i++)
      HlFillMarker(
        fill: raw[i].fill,
        barIndex: raw[i].bar,
        center: centers[clusterOf[i]],
        dot: raw[i].dot,
        badgeHalfWidth: halfW[clusterOf[i]],
        cluster: clusterOf[i],
        count: clusters[clusterOf[i]].length,
        lead: leads[clusterOf[i]] == i,
      ),
  ];
}

/// How far [p] is from [m]: to the nearer of its badge (a pill measures
/// to its centre line) and its price dot.
double _hlFillMarkerDistance(HlFillMarker m, Offset p) {
  final dx = (p.dx - m.center.dx).abs() -
      (m.badgeHalfWidth - hlFillMarkerRadius);
  final badge = Offset(dx > 0 ? dx : 0, p.dy - m.center.dy).distance;
  return math.min(badge, (p - m.dot).distance);
}

/// The marker nearest to [position] within [hlFillMarkerHitRadius], plus
/// every fill sharing its badge and every other fill on those bars (an
/// entry and an exit inside one candle read as one event with two
/// lines). Ordered by fill time. Empty when nothing is close enough.
List<HlFillMarker> hlHitTestFillMarkers(
  List<HlFillMarker> markers,
  Offset position,
) {
  HlFillMarker? nearest;
  var best = hlFillMarkerHitRadius;
  for (final m in markers) {
    final d = _hlFillMarkerDistance(m, position);
    if (d <= best) {
      best = d;
      nearest = m;
    }
  }
  if (nearest == null) return const [];
  final hit = nearest;
  bool sameBadge(HlFillMarker m) =>
      identical(m, hit) || (m.cluster >= 0 && m.cluster == hit.cluster);
  final bars = {
    for (final m in markers)
      if (sameBadge(m)) m.barIndex
  };
  final group = [
    for (final m in markers)
      if (sameBadge(m) || bars.contains(m.barIndex)) m
  ]..sort((a, b) => a.fill.time.compareTo(b.fill.time));
  return group;
}

/// Stable identity for a fill across host rebuilds (the fills list is
/// often re-created with equal content), so an open tooltip keeps
/// pointing at the same trade.
Object hlFillIdentity(HlFill f) =>
    f.tradeId ?? (f.time, f.px, f.side, f.sz);

final Map<(int, int), Color> _hlFillGlyphColors = {};

/// White or [background], whichever reads better on [fill]. Cached per
/// colour pair so a paint pass never recomputes luminance.
Color hlFillGlyphColor(Color fill, Color background) =>
    _hlFillGlyphColors.putIfAbsent((fill.toARGB32(), background.toARGB32()),
        () {
      double contrast(Color a, Color b) {
        final la = a.computeLuminance(), lb = b.computeLuminance();
        return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
      }

      return contrast(Colors.white, fill) >= contrast(background, fill)
          ? Colors.white
          : background;
    });

/// A fill marker's colour: its side's (a buy the up colour, a sell the
/// down colour), closing fills too; a liquidation is always the down
/// colour.
Color hlFillMarkerTone(HlFill f, {required Color up, required Color down}) {
  final kind = hlFillEffect(f).kind;
  if (kind == HlFillKind.liquidated) return down;
  if (kind == HlFillKind.closed || kind == HlFillKind.reduced) {
    return f.isBuy ? up : down;
  }
  return hlFillTone(f, up: up, down: down, neutral: down);
}

/// Paints the user's fill markers: a short stem from each badge to its
/// fill's price, a small dot at every fill's exact price, then the badges
/// on top, all over one shared background-coloured halo. A badge is a disc
/// in the fill's side colour ([hlFillMarkerTone]) with ▲ (went long) or ▼
/// (went short) inside, or a check for a fill that closed or reduced (a
/// short that buys back is closing, and a ▲ would read as the opposite),
/// ringed
/// in [halo] (the chart background) so it lifts off the line or the
/// candles; several fills on one badge make it a pill that also writes
/// the count. The count comes from the painter's TextPainter cache, so
/// nothing is laid out per frame.
void hlPaintFillMarkers(
  Canvas canvas,
  List<HlFillMarker> markers, {
  required Color up,
  required Color down,
  required Color halo,
}) {
  if (markers.isEmpty) return;
  Color tone(HlFill f) => hlFillMarkerTone(f, up: up, down: down);
  bool closing(HlFill f) {
    final k = hlFillEffect(f).kind;
    return k == HlFillKind.closed || k == HlFillKind.reduced;
  }
  const r = hlFillMarkerRadius;
  final haloLine = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 4.0
    ..strokeCap = StrokeCap.round
    ..color = halo;
  final stem = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..strokeCap = StrokeCap.round;
  final haloFill = Paint()..color = halo;
  final fill = Paint();
  final glyphEdge = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.2
    ..strokeJoin = StrokeJoin.round;

  // 0 · Every halo first, so a stem runs unbroken into its dot and badge.
  for (final m in markers) {
    if (m.lead) canvas.drawLine(m.dot, m.center, haloLine);
    canvas.drawCircle(m.dot, hlFillMarkerDotRadius + 1.5, haloFill);
  }
  for (final m in markers) {
    if (!m.lead) continue;
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            m.badge.inflate(2.0), const Radius.circular(r + 2.0)),
        haloFill);
  }
  // 1 · Stems, badge → price dot.
  for (final m in markers) {
    if (!m.lead) continue;
    canvas.drawLine(m.dot, m.center, stem..color = tone(m.fill));
  }
  // 2 · A dot at every fill's exact price.
  for (final m in markers) {
    canvas.drawCircle(m.dot, hlFillMarkerDotRadius, fill..color = tone(m.fill));
  }
  // 3 · Badges.
  for (final m in markers) {
    if (!m.lead) continue;
    final effect = hlFillEffect(m.fill);
    final buy = effect.long ?? m.fill.isBuy;
    final col = tone(m.fill);
    final glyphCol = hlFillGlyphColor(col, halo);
    canvas.drawRRect(
        RRect.fromRectAndRadius(m.badge, const Radius.circular(r)),
        fill..color = col);

    var gx = m.center.dx;
    TextPainter? countTp;
    if (m.count > 1) {
      countTp = _HlCandlePainter._cachedTp(_hlFillCountText(m.count),
          glyphCol, _hlFillCountSize, FontWeight.w800);
      final contentW = _hlFillGlyphW + _hlFillCountGap + countTp.width;
      gx = m.center.dx - contentW / 2 + _hlFillGlyphW / 2;
    }
    const hw = _hlFillGlyphW / 2, hh = _hlFillGlyphH / 2;
    final cy = m.center.dy;
    if (closing(m.fill)) {
      // A check: the position (or part of it) is done.
      canvas.drawPath(
        Path()
          ..moveTo(gx - hw, cy + 0.2)
          ..lineTo(gx - hw * 0.3, cy + hh)
          ..lineTo(gx + hw, cy - hh),
        glyphEdge
          ..color = glyphCol
          ..strokeWidth = 1.6,
      );
      glyphEdge.strokeWidth = 1.2;
      countTp?.paint(canvas,
          Offset(gx + hw + _hlFillCountGap, cy - countTp.height / 2));
      continue;
    }
    final tri = Path();
    if (buy) {
      tri
        ..moveTo(gx, cy - hh)
        ..lineTo(gx + hw, cy + hh)
        ..lineTo(gx - hw, cy + hh);
    } else {
      tri
        ..moveTo(gx, cy + hh)
        ..lineTo(gx + hw, cy - hh)
        ..lineTo(gx - hw, cy - hh);
    }
    tri.close();
    canvas.drawPath(tri, fill..color = glyphCol);
    // A thin same-colour edge rounds the glyph's corners.
    canvas.drawPath(tri, glyphEdge..color = glyphCol);
    countTp?.paint(canvas,
        Offset(gx + hw + _hlFillCountGap, cy - countTp.height / 2));
  }
}

/// 4-6 "nice" price levels inside [lo, hi] (both in real price space).
/// Linear axes use the classic 1/2/5 nice-step ladder; a log axis whose
/// window spans a wide ratio switches to 1-2-5 per decade so the levels
/// stay visually even in ln space. Returns an ascending list, possibly
/// empty on a degenerate range. The Polymarket chart labels its
/// probability scale with the same ladder.
List<double> hlNiceLevels(double lo, double hi, {bool log = false}) {
  if (!(hi > lo) || !lo.isFinite || !hi.isFinite) return const [];
  if (log && lo > 0 && hi / lo > 4) {
    final out = <double>[];
    var decade = math.pow(10.0, (math.log(lo) / math.ln10).floor()).toDouble();
    const mults = [1.0, 2.0, 5.0];
    // Bounded: at most ~12 decades of iteration for any sane price.
    var guard = 0;
    while (decade <= hi && guard < 48) {
      for (final m in mults) {
        final v = decade * m;
        if (v >= lo && v <= hi) out.add(v);
      }
      decade *= 10;
      guard++;
    }
    if (out.length > 6) {
      final stride = (out.length / 5.0).ceil();
      final thinned = <double>[
        for (var i = 0; i < out.length; i += stride) out[i]
      ];
      if (thinned.length >= 3) return thinned;
    }
    if (out.length >= 3) return out;
    // Too few decade marks in a narrow window — fall through to linear.
  }
  final rawStep = (hi - lo) / 4;
  if (rawStep <= 0 || !rawStep.isFinite) return const [];
  final mag =
      math.pow(10.0, (math.log(rawStep) / math.ln10).floor()).toDouble();
  final norm = rawStep / mag;
  final double step;
  if (norm < 1.5) {
    step = mag;
  } else if (norm < 3) {
    step = 2 * mag;
  } else if (norm < 7) {
    step = 5 * mag;
  } else {
    step = 10 * mag;
  }
  final out = <double>[];
  var v = (lo / step).ceilToDouble() * step;
  var guard = 0;
  while (v <= hi + step * 1e-6 && guard < 12) {
    out.add(v);
    v += step;
    guard++;
  }
  return out;
}

/// The y-axis price scale layer: at most three round-number labels
/// ([hlPriceAxisLabels], the asset's own decimals) in the chart's tag
/// column ([hlChartTagGutter]), right-aligned with the live price's pill,
/// 11 sp in the tertiary text colour, and NO hairlines across the plot.
/// The labels sit past the end of the data, so none covers a candle or
/// the line; one that would cover the latest price's tag, or does not
/// fit the column whole, is left out. The price geometry every other
/// layer shares is untouched, so drawings / crosshair / markers stay in
/// register. The host keeps this layer on in the reading view and in
/// Advanced mode, and fades it in on a scrub anywhere else.
///
/// In Advanced mode ([HlCandlestickChart.priceScale]) the same levels are
/// also the chart's horizontal price lines: [_HlPriceLinesPainter] (this
/// painter with [gridColor] set) paints only those hairlines across the
/// plot, under the data, and none of the labels. The tag column is
/// widened there to hold a label whole ([hlPriceScaleGutter]), so no
/// level loses its label to the column's width.
class _HlPriceScalePainter extends CustomPainter {
  final List<HyperliquidCandle> candles;
  final bool renderAsLine;
  final bool showVolume;
  final bool logScale;
  final double? leadingClose;
  final List<double>? morphSeries;
  final int? decimalCap;
  final Color labelColor;

  /// The shown (autoscaled or manual) domain; the labels follow it.
  final HlPriceDomain? domain;

  /// The tag column the labels sit in.
  final double tagGutter;

  /// The price the latest price's tag sits at (the data painter's last
  /// price line), so no label is written over that tag.
  final double? lastValue;

  /// One label for about every [labelSpacing] of the price area's height
  /// (at least three): the Advanced chart on a tall desktop window gets a
  /// real scale. Null keeps the reading view's three.
  final double? labelSpacing;

  /// The labels' size; null: the reading view's 11 sp.
  final double? labelFontSize;

  /// Set: this instance paints the levels' hairlines across the plot (the
  /// tag column left clear) in this colour, and no labels.
  final Color? gridColor;

  _HlPriceScalePainter({
    this.gridColor,
    this.labelSpacing,
    this.labelFontSize,
    required this.candles,
    required this.renderAsLine,
    required this.showVolume,
    required this.logScale,
    required this.leadingClose,
    required this.morphSeries,
    required this.decimalCap,
    required this.labelColor,
    this.domain,
    this.tagGutter = 0,
    this.lastValue,
  });

  /// Laid-out TextPainters keyed by (text, color, fontSize) — scale
  /// labels repeat heavily between frames. Bounded defensively.
  static final Map<(String, int, double), TextPainter> _tpCache = {};

  static TextPainter _tp(String text, Color color, double fontSize) {
    if (_tpCache.length > 96) _tpCache.clear();
    return _tpCache.putIfAbsent(
      (text, color.toARGB32(), fontSize),
      () => TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: kuteChartFontFamily,
            color: color,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty) return;
    final geom = _hlPriceGeometry(
      candles: candles,
      renderAsLine: renderAsLine,
      showVolume: showVolume,
      height: size.height,
      logScale: logScale,
      leadingClose: renderAsLine ? leadingClose : null,
      morphSeries: renderAsLine ? morphSeries : null,
      domain: domain,
    );
    final priceH = geom.priceH;
    if (priceH <= 0) return;
    // Domain bounds back in real price space for level picking.
    final loPrice = geom.log ? math.exp(geom.loP) : geom.loP;
    final hiPrice =
        geom.log ? math.exp(geom.loP + geom.rangeP) : geom.loP + geom.rangeP;
    final spacing = labelSpacing;
    final labels = hlPriceAxisLabels(
      loPrice,
      hiPrice,
      decimals: hlPriceDecimals(hiPrice, decimalCap: decimalCap),
      maxLabels: spacing == null
          ? 3
          : (priceH / spacing).floor().clamp(3, 12).toInt(),
    );
    if (labels.isEmpty) return;

    final fontSize = labelFontSize ?? 11.sp;
    final plotW = hlPlotWidth(size.width, tagGutter);
    final grid = gridColor;
    if (grid != null) {
      final paint = Paint()
        ..color = grid
        ..strokeWidth = 1;
      for (final l in labels) {
        final y = priceH *
            (1 - (_hlMapPrice(l.value, geom.log) - geom.loP) / geom.rangeP);
        if (y < 0 || y > priceH) continue;
        // On the pixel grid, so the hairline is one crisp pixel.
        final py = y.floorToDouble() + 0.5;
        canvas.drawLine(Offset(0, py), Offset(plotW, py), paint);
      }
      return;
    }
    // In the column, past the data, their digits ending where the live
    // price pill's do.
    final minLeft = plotW + kPolyTagLead;
    final right = size.width - 5.w;
    // The latest price's tag, where the data painter puts it: no label
    // goes over it.
    double? lastTop, lastBottom;
    final lv = lastValue;
    if (lv != null && lv.isFinite) {
      final ly = (priceH *
              (1 - (_hlMapPrice(lv, geom.log) - geom.loP) / geom.rangeP))
          .clamp(0.0, priceH);
      final h = hlPriceTagHeight();
      lastTop = (ly - h / 2).clamp(0.0, math.max(0.0, priceH - h)).toDouble();
      lastBottom = lastTop + h;
    }
    for (final l in labels) {
      final y = priceH *
          (1 - (_hlMapPrice(l.value, geom.log) - geom.loP) / geom.rangeP);
      if (y < 0 || y > priceH) continue;
      final tp = _tp(l.text, labelColor, fontSize);
      // Whole in the column, or not at all.
      final left = right - tp.width;
      if (left < minLeft - 0.5) continue;
      final ty = (y - tp.height / 2)
          .clamp(0.0, math.max(0.0, priceH - tp.height))
          .toDouble();
      if (lastTop != null &&
          ty < lastBottom! + 2 &&
          ty + tp.height > lastTop - 2) {
        continue;
      }
      tp.paint(canvas, Offset(left, ty));
    }
  }

  @override
  bool shouldRepaint(covariant _HlPriceScalePainter old) =>
      old.candles != candles ||
      old.renderAsLine != renderAsLine ||
      old.showVolume != showVolume ||
      old.logScale != logScale ||
      old.leadingClose != leadingClose ||
      !identical(old.morphSeries, morphSeries) ||
      old.decimalCap != decimalCap ||
      old.labelColor != labelColor ||
      old.gridColor != gridColor ||
      old.domain != domain ||
      old.tagGutter != tagGutter ||
      old.labelFontSize != labelFontSize ||
      old.labelSpacing != labelSpacing ||
      old.lastValue != lastValue;
}

/// The Advanced chart's horizontal price lines: [_HlPriceScalePainter]'s
/// levels as hairlines across the plot, under the data (its own type, so
/// the labels' layer is still the one [_HlPriceScalePainter] on screen).
class _HlPriceLinesPainter extends _HlPriceScalePainter {
  _HlPriceLinesPainter.of(_HlPriceScalePainter p, {required Color color})
      : super(
          gridColor: color,
          labelSpacing: p.labelSpacing,
          labelFontSize: p.labelFontSize,
          candles: p.candles,
          renderAsLine: p.renderAsLine,
          showVolume: p.showVolume,
          logScale: p.logScale,
          leadingClose: p.leadingClose,
          morphSeries: p.morphSeries,
          decimalCap: p.decimalCap,
          labelColor: p.labelColor,
          domain: p.domain,
          tagGutter: p.tagGutter,
          lastValue: p.lastValue,
        );
}

// ─────────────────────────── tag column ───────────────────────────

/// The width the data of a chart [width] wide is drawn across when it
/// keeps a tag column [gutter] wide at its right; never under a pixel.
double hlPlotWidth(double width, double gutter) =>
    math.max(1.0, width - gutter);

/// The height of the latest price's tag (its pill): text and padding.
double hlPriceTagHeight() =>
    _HlCandlePainter._cachedTp('0', Colors.white, 10.5.sp, FontWeight.w800)
        .height +
    2.5.h * 2;

/// The latest price's tag on an Investing chart: the venue-accurate
/// price ([formatHlPrice]) without the dollar sign, the way a chart's
/// price axis writes it ("131,312", "3,912.4", "0.012345"), so the tag
/// column holds it with a glyph less.
String formatHlTagPrice(double px, {int? decimalCap}) =>
    formatHlPrice(px, decimalCap: decimalCap).replaceFirst(r'$', '');

/// The price the tag column is sized for: the widest tag
/// ([formatHlTagPrice]) a price between [lo] and [hi] can write, every
/// digit a 0: the integer digits of [hi] with the most decimals any price
/// in the range is given (those of [lo]). Sized from the whole tape, not
/// the window on screen, so the column holds still while the price moves
/// or the chart pans; it changes only when the tape reaches a new power
/// of ten.
String hlPriceTagTemplate(double lo, double hi, {int? decimalCap}) {
  final top = math.max(lo, hi);
  if (!(top > 0) || !top.isFinite) return '0';
  final low = lo > 0 && lo.isFinite ? math.min(lo, hi > 0 ? hi : lo) : top;
  final decimals = hlPriceDecimals(low, decimalCap: decimalCap);
  return NumberFormat(
          decimals == 0 ? '#,##0' : '#,##0.${'0' * decimals}', 'en_US')
      .format(top)
      .replaceAll(RegExp(r'[0-9]'), '0');
}

/// The price axis's labels for [levels] ([hlNiceLevels], ascending), in
/// one format down the ladder: no dollar sign, only the decimals the
/// levels need to be told apart, thousands grouped ("80,500", "3,912.5",
/// "0.0125"). A ladder that would write more than [maxChars] characters
/// counts in thousands or millions when that is shorter ("131.5k",
/// "1.25M"), so the tag column stays narrow; a small price keeps every
/// decimal its step needs.
List<String> hlAxisLabels(List<double> levels, {int maxChars = 6}) {
  if (levels.isEmpty) return const [];
  int decimalsAt(double scale) {
    for (var d = 0; d < 8; d++) {
      final f = math.pow(10, d).toDouble();
      final exact = levels.every((v) {
        final x = v / scale * f;
        return (x - x.roundToDouble()).abs() <
            1e-6 * math.max(1.0, x.abs());
      });
      if (exact) return d;
    }
    return 8;
  }

  List<String> write(double scale, String suffix) {
    final d = decimalsAt(scale);
    final f =
        NumberFormat(d == 0 ? '#,##0' : '#,##0.${'0' * d}', 'en_US');
    return [for (final v in levels) '${f.format(v / scale)}$suffix'];
  }

  int widest(List<String> labels) =>
      labels.fold(0, (w, l) => math.max(w, l.length));

  var best = write(1, '');
  if (widest(best) <= maxChars) return best;
  final top = levels.fold(0.0, (m, v) => math.max(m, v.abs()));
  if (top >= 1e4) {
    final k = write(1e3, 'k');
    if (widest(k) < widest(best)) best = k;
  }
  if (top >= 1e6) {
    final m = write(1e6, 'M');
    if (widest(m) < widest(best)) best = m;
  }
  return best;
}

/// The price axis (both views): at most [maxLabels] round values between
/// [lo] and [hi], each written with the asset's own [decimals]
/// ([hlPriceDecimals] of the price under [decimalCap]), thousands
/// grouped, no dollar sign ("86,200", "3,912.5", "0.0125"). The values
/// climb the 1-2-5 ladder, never finer than the asset's precision, so two
/// labels never read the same; none is under zero, and zero is written
/// "0", never "-0" or "-0.00". Empty on a degenerate range, or when the
/// precision is coarser than the range.
List<({double value, String text})> hlPriceAxisLabels(
  double lo,
  double hi, {
  required int decimals,
  int maxLabels = 3,
}) {
  if (!lo.isFinite || !hi.isFinite || !(hi > lo) || maxLabels < 1) {
    return const [];
  }
  final floor = math.max(0.0, lo);
  if (!(hi > floor)) return const [];
  final d = decimals.clamp(0, 8);
  final unit = math.pow(10.0, -d).toDouble();
  var mag = math
      .pow(10.0, (math.log((hi - floor) / maxLabels) / math.ln10).floor())
      .toDouble();
  if (mag < unit) mag = unit;
  const mults = [1.0, 2.0, 5.0];
  final f = NumberFormat(d == 0 ? '#,##0' : '#,##0.${'0' * d}', 'en_US');
  // Up the ladder until the multiples in range fit the label count.
  for (var decade = 0; decade < 20; decade++) {
    for (final m in mults) {
      final step = mag * m;
      final first = (floor / step - 1e-9).ceil();
      final last = (hi / step + 1e-9).floor();
      if (last - first + 1 > maxLabels) continue;
      return [
        for (var i = first; i <= last; i++)
          () {
            final v = i == 0 ? 0.0 : i * step;
            var text = f.format(v);
            if (v == 0 && text.startsWith('-')) text = text.substring(1);
            return (value: v, text: text);
          }(),
      ];
    }
    mag *= 10;
  }
  return const [];
}

/// A candle body is never thinner than this (px) …
const double kHlMinBodyWidth = 3.0;

/// … so a bar needs this much of the plot's width (the body and a pixel
/// of air); a window with more bars than fit is drawn from merged bars.
const double kHlMinBarSlot = 4.0;

/// How many bars a plot [plotWidth] wide draws at most.
int hlMaxBars(double plotWidth) =>
    math.max(1, (plotWidth / kHlMinBarSlot).floor());

/// How many consecutive bars are merged into one so [count] bars fit in
/// [maxBars]: 1 when they already do.
int hlResampleGroup(int count, int maxBars) {
  final cap = math.max(1, maxBars);
  return count <= cap ? 1 : (count / cap).ceil();
}

/// [candles] merged in consecutive groups ([hlResampleGroup]) so no more
/// than [maxBars] remain: each merged bar opens on its first bar's open,
/// closes on its last bar's close, spans the highest high and the lowest
/// low, sums the volume, and runs from the first bar's open time to the
/// last one's close time. The list itself when it already fits.
List<HyperliquidCandle> hlResampleCandles(
    List<HyperliquidCandle> candles, int maxBars) {
  final n = candles.length;
  final group = hlResampleGroup(n, maxBars);
  if (group <= 1) return candles;
  final out = <HyperliquidCandle>[];
  for (var i = 0; i < n; i += group) {
    final end = math.min(n, i + group);
    var high = candles[i].high;
    var low = candles[i].low;
    var volume = 0.0;
    for (var j = i; j < end; j++) {
      final k = candles[j];
      if (k.high > high) high = k.high;
      if (k.low < low) low = k.low;
      volume += k.volume;
    }
    out.add(HyperliquidCandle(
      openTime: candles[i].openTime,
      closeTime: candles[end - 1].closeTime,
      open: candles[i].open,
      high: high,
      low: low,
      close: candles[end - 1].close,
      volume: volume,
    ));
  }
  return out;
}

/// An indicator pane's value (MACD, ATR, ...) as its tag column writes
/// it: four significant figures for a small value, one decimal from 100,
/// none from 1,000, then thousands and millions ("131.3k", "1.31M"), so
/// a value on a six-figure market never writes "131312.1".
String hlPaneValue(double v) {
  if (!v.isFinite) return '—';
  final a = v.abs();
  final sign = v < 0 ? '-' : '';
  if (a >= 1e6) return '$sign${(a / 1e6).toStringAsFixed(2)}M';
  if (a >= 1e4) return '$sign${(a / 1e3).toStringAsFixed(1)}k';
  if (a >= 1000) return '$sign${a.toStringAsFixed(0)}';
  if (a >= 100) return v.toStringAsFixed(1);
  return v.toStringAsPrecision(4);
}

/// The tag column an Investing chart [width] wide keeps at its right: as
/// wide as the widest tag it can write, so that tag sits whole past the
/// end of the data and covers no candle and no line. The latest price's
/// pill is sized for [priceTemplate] ([hlPriceTagTemplate]); the trade
/// lines' tags ([kuteTradeTagColumnWidth], written with [formatPrice])
/// and the market-signal levels' tags ([kuteSignalLevelColumnWidth]) may
/// widen it up to [kPolyTagMaxGutterShare] of the chart, past which they
/// write a shorter text; [entryTag] holds the painter's own "Entry" tag.
/// The lead ([kPolyTagLead]) is included.
double hlChartTagGutter({
  required double width,
  required String priceTemplate,
  bool entryTag = false,
  List<ChartTradeLine> tradeLines = const [],
  String Function(double price)? formatPrice,
  List<ChartSignalLevel> signalLevels = const [],
}) {
  var pill = _HlCandlePainter._cachedTp(
              priceTemplate, Colors.white, 10.5.sp, FontWeight.w800)
          .width +
      5.w * 2;
  if (entryTag) {
    final entry = _HlCandlePainter._cachedTp(
        'Entry', Colors.white, 10.sp, FontWeight.w700);
    pill = math.max(pill, entry.width + 5.w * 2);
  }
  var gutter = pill + kPolyTagLead;
  if (tradeLines.isNotEmpty) {
    gutter = math.max(
      gutter,
      kuteTradeTagColumnWidth(
        tradeLines,
        formatPrice: formatPrice ?? (p) => formatHlPrice(p),
        maxWidth: math.max(gutter, width * kPolyTagMaxGutterShare),
        lead: kPolyTagLead,
      ),
    );
  }
  if (signalLevels.isNotEmpty) {
    gutter = math.max(
      gutter,
      kuteSignalLevelColumnWidth(
        signalLevels,
        maxWidth: math.max(gutter, width * kPolyTagMaxGutterShare),
        lead: kPolyTagLead,
      ),
    );
  }
  return gutter;
}

/// The tag column the Advanced chart's price scale needs ([gutter], the
/// column [hlChartTagGutter] sized for the tags, at least): its widest
/// label ([priceTemplate], every digit a 0) written at [fontSize] whole
/// between the column's lead and the 5 px the labels keep from the edge,
/// as [_HlPriceScalePainter] places them. A label 0.7 px wider than the
/// price's pill would otherwise be left out at every level (a gold
/// market's "4,120.0" at the desk's 12 px), and the scale drawn empty.
double hlPriceScaleGutter({
  required double gutter,
  required String priceTemplate,
  required double fontSize,
}) {
  final label = _HlPriceScalePainter._tp(priceTemplate, Colors.white, fontSize);
  return math.max(gutter, label.width + kPolyTagLead + 5.w + 1);
}

// ─────────────────────────── candlestick chart ───────────────────────────

/// Indicator lines on the Hyperliquid chart: thinner than the data so
/// the price stays the subject.
const double kHlIndicatorStroke = 1.25;

/// The VWAP line's colour (teal, beside the shared indicator palette).
const Color kHlVwapColor = Color(0xFF14B8A6);

/// How the price series is drawn. The line family shares the line
/// painter (with, without, or with a two-tone fill); the candle family
/// shares the bar painter. Heikin Ashi transforms the candles first.
enum HlChartStyle {
  candles,
  hollow,
  bars,
  heikinAshi,
  line,
  area,
  baseline;

  bool get isLine => this == line || this == area || this == baseline;

  /// The styles the Chart sheet offers (founder, 1 November 2026: "we
  /// have too many chart styles"): Line, Candles and Area, Heikin Ashi for
  /// the Advanced chart's traders (4 November 2026), and Hollow candles
  /// and Baseline (8 November 2026), a 2 × 3 of cards. Bars still paint,
  /// for a caller that asks for it by value, but no saved layout opens on
  /// it.
  static const List<HlChartStyle> picker = [
    line,
    candles,
    area,
    heikinAshi,
    hollow,
    baseline,
  ];

  /// Area is the default everywhere a style is missing or unknown. A
  /// style the sheet does not offer (bars) opens as its closest one.
  static HlChartStyle fromName(String? name) {
    for (final v in values) {
      if (v.name == name) return v.offered;
    }
    return area;
  }

  /// This style, or the closest of [picker].
  HlChartStyle get offered => switch (this) {
        bars => candles,
        _ => this,
      };
}

/// Live candlestick chart for one market + timeframe. [candles] are
/// ascending by open-time; [isLive] toggles the LIVE pip. [timeframeLabel]
/// (e.g. '1d') labels the idle "past X%" summary. [decimalCap] bounds the
/// price-tag precision (HlMarket.pxDecimalCap). [morphKey] is the
/// timeframe identity — when it changes and fresh candles arrive, line
/// mode tweens the old series into the new one instead of hard-snapping.
/// How near (px) a placed or moved point must come to a candle's open,
/// high, low or close for the magnet to take it there.
const double kHlDrawingSnapPx = 12;

class HlCandlestickChart extends StatefulWidget {
  final List<HyperliquidCandle> candles;
  final bool isLive;
  final int? decimalCap;
  final double height;
  final String? timeframeLabel;
  final bool showVolume;

  /// When true the price area renders a clean LINE (across each candle's
  /// close) instead of candlestick bodies — same last-price line/tag,
  /// touch crosshair, and optional volume strip. Defaults to candlesticks.
  final bool renderAsLine;

  /// The user's OWN fills for this market, drawn as buy/sell markers on the
  /// price at their fill time+price so a trader sees where they got in/out:
  /// the fills history the Activity reads (hyperliquidActivityFillsProvider,
  /// closed positions included), not a read of its own. Empty → no markers
  /// (the host hands none while the Your trades layer is off).
  final List<HlFill> fills;

  /// The user's OPEN position's average entry price on this market — drawn
  /// as a muted dashed horizontal reference with an "Entry" tag in the
  /// tag column (both line and candle modes). Null/<=0 → no line.
  final double? entryPx;

  /// Side of that open position (colours the entry line: long = marketUp,
  /// short = marketDown). Ignored when [entryPx] is null.
  final bool entryIsLong;

  /// Identity of the plotted window (timeframe). A change arms the
  /// line-mode morph; null disables morphing.
  final String? morphKey;

  /// Canonical venue + market identity, distinct from the timeframe.
  /// A new market must never inherit a pointer draft or selection preview.
  final String? marketKey;

  /// The user's saved drawings for this market (trendlines, levels, rays,
  /// rectangles) — always rendered (view-only outside drawing mode).
  final List<ChartDrawing> drawings;

  /// The person's price lines on this market, dashed with a bell, painted
  /// with the drawings (hl_price_lines_chart.dart). A tap hands one over.
  final List<HlPriceLine> priceLines;
  final ValueChanged<HlPriceLine>? onPriceLineTapped;

  /// Advanced drawing mode: pan/scrub is suspended and pans/taps place,
  /// select or edit drawings instead. The host owns the toolbar + state.
  /// The Advanced chart editor on an EXPANDED window (the desk; founder,
  /// 25 November 2026: "there is much more space to make the advanced
  /// graph on desktop much better"): while [drawingMode], the volume is a
  /// pane of its own under the plot with real height instead of a thin
  /// band in it, the indicator panes are taller, the price and date axes
  /// are larger with more labels, and the dates sit under every pane.
  /// False everywhere else (phones never set it).
  final bool desk;

  final bool drawingMode;

  /// [drawingMode]'s price scale: its horizontal price lines across the
  /// plot and their labels in the tag column (the tool rail's Price scale
  /// button; HlChartLayout.priceScale). Off hides both there; the latest
  /// price's tag and the crosshair's tag stay. Outside [drawingMode] the
  /// chart is as before (no lines; a few labels in the reading view, or
  /// on a scrub).
  final bool priceScale;

  /// When true the plot takes whatever height the parent column leaves
  /// after the fixed rows (scrub label, date axis, indicator panes), so
  /// editing mode never has to guess at those rows' heights. The parent
  /// must be bounded.
  final bool fillHeight;

  /// The armed tool (drawing mode only). Null = select/edit mode.
  final ChartDrawingTool? armedTool;

  /// ARGB of the armed color choice; null = theme neutral.
  final int? armedColorValue;

  /// Currently selected drawing (handles shown, drawing mode only).
  final String? selectedDrawingId;

  /// Called once when a tap/drag finishes placing a new drawing.
  final ValueChanged<ChartDrawing>? onDrawingPlaced;

  /// Called when a tap selects (id) or deselects (null) a drawing.
  final ValueChanged<String?>? onDrawingSelected;

  /// Called ONCE at the end of a handle drag with the adjusted drawing.
  final ValueChanged<ChartDrawing>? onDrawingUpdated;

  final ValueChanged<ChartDrawingPoint>? onTextRequested;

  /// Snap placed and moved points to the candle's open/high/low/close
  /// (the close on a line) within [kHlDrawingSnapPx].
  final bool magnet;

  /// The small toolbar floated over the selected drawing (drawing mode).
  /// [duplicate] returns a copy of it nudged beside the original, in the
  /// chart's own pixels, under a new id.
  final Widget Function(ChartDrawing selected, ChartDrawing Function() duplicate)?
      drawingToolbarBuilder;

  /// Tap-tap placement: true once the first point of a two-point tool is
  /// down and the next tap places the second; false when it lands or is
  /// dropped.
  final ValueChanged<bool>? onPlacementPendingChanged;

  /// How many anchors of the drawing being placed are down (0: none), for
  /// the host's "Point k of n" hint (HlDrawingPlacement).
  final ValueChanged<int>? onPlacementPointsChanged;

  /// Active indicator keys, in the order they were switched on (the
  /// curated catalog, hl_chart_indicator_catalog.dart). 'vol' is the
  /// host's [showVolume]. Computed over the whole tape and memoized per
  /// indicator (HlIndicatorComputer); price lines are drawn in the data
  /// painter, oscillators in panes under the plot.
  final Set<String> indicators;

  /// The indicators' settings where they differ from the defaults
  /// (ChartPreferences.params).
  final Map<String, List<num>> indicatorParams;

  /// Real daily candles, in the chart's units, ascending: what Pivots read
  /// their levels from. Stable identity between real changes.
  final List<HyperliquidCandle> dailyCandles;

  /// The Funding pane's history (a perp's; null on a spot market, which
  /// never draws it) and, while that pane is on, the open time (ms) of the
  /// first bar on screen whenever it changes, so the host reads that far
  /// back (hl_chart_funding_pane.dart).
  final HlFundingFeed? funding;
  final ValueChanged<int>? onFundingWanted;

  /// Advanced: the axes' corner shows a "Log" switch that calls this
  /// (the Chart sheet's Log scale card sets the same saved setting).
  final ValueChanged<bool>? onLogScaleChanged;

  /// Log price axis: y maps ln(price) instead of price. Flows through
  /// the ONE shared geometry, so candles/line, overlays, drawings,
  /// crosshair, entry line and fill markers all stay in register.
  final bool logScale;

  /// Drawing style. [renderAsLine] is honoured for older callers; a
  /// line-family [style] also renders as a line.
  final HlChartStyle style;

  /// Baseline style's level: the open position's entry when there is one.
  /// Null: the first bar on screen's close, so the fill reads as the move
  /// across the view (and follows a pan).
  final double? baselinePrice;

  /// The user's own position and working orders on this market, drawn as
  /// tagged horizontal price lines (entry, liquidation, limits, TP/SL).
  /// Always rendered; editable lines can be dragged to a new price.
  final List<ChartTradeLine> tradeLines;

  /// Called once when an editable trade line is dropped at a new price.
  /// The host owns what that means (review, step-up, modify order).
  final void Function(String id, double price)? onTradeLineMoved;

  /// Called when a trade line's tag is tapped.
  final ValueChanged<String>? onTradeLineTapped;

  /// Optional marks about the market (Predictions odds levels, macro and
  /// funding dates, large trades, an open-interest caption). Empty by
  /// default: the chart then draws exactly what it always has.
  final ChartSignals signals;

  /// Called when a signal's tag is tapped, with its id.
  final ValueChanged<String>? onSignalTapped;

  /// The Investing screens' reading chart: the live price's pill and the
  /// axis' few labels sit in the tag column as everywhere, but the
  /// position's entry and liquidation are captions at the plot's left
  /// ("Your entry $64,000"), as the Predictions position writes its
  /// average, instead of tags. Working orders' and signal levels' tags
  /// stay in the column.
  final bool cleanView;

  /// Room the Advanced legend leaves at the plot's left (the host's
  /// tucked-rail tab sits there).
  final double legendLeftInset;

  /// The position screen's [cleanView]: the entry is held in the
  /// autoscale fit and the liquidation is left off (its tile sits under
  /// the chart).
  final bool positionView;

  const HlCandlestickChart({
    super.key,
    required this.candles,
    this.isLive = false,
    this.decimalCap,
    this.height = 240,
    this.timeframeLabel,
    this.showVolume = true,
    this.desk = false,
    this.renderAsLine = false,
    this.fills = const [],
    this.entryPx,
    this.entryIsLong = true,
    this.morphKey,
    this.marketKey,
    this.drawings = const [],
    this.priceLines = const [],
    this.onPriceLineTapped,
    this.drawingMode = false,
    this.priceScale = true,
    this.armedTool,
    this.armedColorValue,
    this.selectedDrawingId,
    this.onDrawingPlaced,
    this.onDrawingSelected,
    this.onDrawingUpdated,
    this.onTextRequested,
    this.magnet = false,
    this.drawingToolbarBuilder,
    this.onPlacementPendingChanged,
    this.onPlacementPointsChanged,
    this.indicators = const {},
    this.indicatorParams = const {},
    this.dailyCandles = const [],
    this.funding,
    this.onFundingWanted,
    this.onLogScaleChanged,
    this.logScale = false,
    this.tradeLines = const [],
    this.onTradeLineMoved,
    this.onTradeLineTapped,
    this.signals = ChartSignals.none,
    this.onSignalTapped,
    this.style = HlChartStyle.area,
    this.baselinePrice,
    this.onMoreHistoryWanted,
    this.fillHeight = false,
    this.onAutoScaleChanged,
    this.onVisibleSpanChanged,
    this.footer,
    this.summaryBelow = false,
    this.showSummary = true,
    this.cleanView = false,
    this.legendLeftInset = 0,
    this.positionView = false,
  });

  /// Shown right under the plot (and any indicator panes), above the
  /// summary row when [summaryBelow]: the host's timeframe pills, so they
  /// stay attached to the chart.
  final Widget? footer;

  /// Put the summary / scrub readout row (with the LIVE dot) under the
  /// plot and [footer] instead of above it, so the plot starts at the top.
  final bool summaryBelow;

  /// False drops the summary / scrub readout row entirely, so editing
  /// mode gives that height to the plot (the host's top bar names the
  /// market instead).
  final bool showSummary;

  /// Reports the time span on screen (first visible bar to the end of
  /// the last) whenever it changes, so the host can map a candle view
  /// onto the nearest line range.
  final ValueChanged<Duration>? onVisibleSpanChanged;

  /// Called when the price scale switches between autoscale (true) and a
  /// manual scale the user dragged on the price axis (false).
  final ValueChanged<bool>? onAutoScaleChanged;

  /// Called when a pinch zooms out past the loaded tape or a pan slides
  /// past its oldest bar, so the host can load older bars in front of
  /// it. Only the visible slice changes meanwhile; the request is
  /// best-effort and throttled here to one per 700ms.
  final VoidCallback? onMoreHistoryWanted;

  @override
  State<HlCandlestickChart> createState() => _HlCandlestickChartState();
}

class _HlCandlestickChartState extends State<HlCandlestickChart>
    with TickerProviderStateMixin {
  /// The editor on a desktop window ([HlCandlestickChart.desk]).
  bool get _deskEditor => widget.desk && widget.drawingMode;

  /// Whether the plot draws its volume band: at the desk the volume is a
  /// pane of its own instead ([_volumePane]).
  bool get _plotVolume => _plotsVolume(widget);

  static bool _plotsVolume(HlCandlestickChart chart) =>
      chart.showVolume && !(chart.desk && chart.drawingMode);

  /// A pane's height under the plot: 76 as designed; at the desk about
  /// an eighth of the window, 96 to 150.
  double _paneHeight(BuildContext context) => _deskEditor
      ? (MediaQuery.sizeOf(context).height * 0.125).clamp(96.0, 150.0)
      : 76.h;

  int? _touchIndex;

  /// The finger's height during an Advanced crosshair (the price pill
  /// follows it, TradingView style). Null outside Advanced.
  double? _touchY;

  // ── viewport (every style, every mode) ───────────────────────────
  /// How many of the loaded bars are on screen (null = the newest
  /// [_defaultViewBars]) and how many of the newest bars sit off the right
  /// edge. Set by a drag, a two-finger pinch or slide. A new interval or
  /// market starts from the default; a style change keeps the view.
  int? _viewBars;
  int _viewEndOffset = 0;
  List<HyperliquidCandle>? _tapeSource;
  int? _tapeBars;
  int _tapeOffset = 0;
  List<HyperliquidCandle>? _tapeCache;

  /// Raw pointers on the chart, for the pinch. Two of them zoom; the
  /// drawing gesture that the first one started is cancelled the moment
  /// the second lands, and every one-finger handler stays quiet until
  /// all fingers lift.
  final Map<int, Offset> _pointers = {};
  bool _pinching = false;
  double? _pinchStartDistance;
  double? _pinchStartFocalX;
  int? _pinchStartBars;
  int _pinchStartOffset = 0;
  DateTime _lastHistoryRequest = DateTime(0);

  static const int _minViewBars = 12;

  // ── mouse (web and desktop; founder, 25 November 2026: a plain drag
  // with a mouse drew a grey measuring box) ─────────────────────────
  // The pointer's kind decides: a plain mouse drag pans, the wheel or a
  // trackpad pinch zooms, hovering shows the crosshair and the price, and
  // a Shift-drag with a mouse is a quick measure that goes on release.
  // In Advanced with a tool in hand the mouse draws by desktop rules
  // (founder, 25 November 2026: "drawing tools not working properly ...
  // on web"): press, drag, release places it, or click, move, click; the
  // second point follows the pointer between the clicks; a click that
  // wobbles a pixel or two is still a click; the cursor says what a press
  // will do; Escape drops the placing in hand. Touch is as it was: every
  // branch reads the pointer's kind, never the platform.

  /// The kind of the pointer that last went down on the plot, and
  /// whether Shift was held then.
  PointerDeviceKind? _downKind;
  bool _downShift = false;

  bool get _mouseDown => _downKind == PointerDeviceKind.mouse;

  /// A quick measure (Shift-drag with a mouse) is being dragged out: the
  /// box is [_quickMeasure], dropped on release, never saved.
  bool _quickMeasuring = false;
  ChartDrawing? _quickMeasure;

  /// The mouse is over the plot, showing the crosshair.
  bool _hovering = false;

  /// The trackpad pinch's last scale (desktop: pan-zoom events).
  double _panZoomScale = 1;

  /// The armed tool: with a mouse, as with a finger, a drag with a tool
  /// in hand draws it (the Measure tool included).
  ChartDrawingTool? get _toolForPointer => widget.armedTool;

  /// Where the mouse went down and where its drag last was (plot
  /// pixels): a press that moves less than [_kMouseClickSlop] is a click.
  Offset? _mouseDownAt;
  Offset? _mouseDragAt;
  static const double _kMouseClickSlop = 4;

  /// A mouse press that moved less than [_kMouseClickSlop] before it was
  /// released (the drag recognizer took it after its 2 px slop).
  bool get _mouseClickWobble {
    final a = _mouseDownAt, b = _mouseDragAt;
    return _mouseDown &&
        a != null &&
        (b == null || (b - a).distance < _kMouseClickSlop);
  }

  /// The plot's mouse cursor (drawing mode).
  MouseCursor _cursor = MouseCursor.defer;

  /// Hit radii with a mouse: a line, a handle (a finger's are wider).
  static const double _kMouseLineTolerance = 8;
  static const double _kMouseHandleTolerance = 10;

  /// The editor's own keys on the plot (Escape drops the placing in hand
  /// before the host puts the tool down); focused by a mouse press.
  final FocusNode _plotFocus =
      FocusNode(debugLabel: 'hl-chart-plot', skipTraversal: true);

  /// The browser's context menu is off while the mouse is over the plot
  /// in the editor (a right-click there does nothing).
  bool _contextMenuOff = false;

  void _setContextMenuOff(bool off) {
    if (!kIsWeb || off == _contextMenuOff) return;
    _contextMenuOff = off;
    unawaited((off
            ? BrowserContextMenu.disableContextMenu()
            : BrowserContextMenu.enableContextMenu())
        .catchError((Object _) {}));
  }

  /// A Shift-drag with a mouse that is not placing a tool: the quick
  /// measure.
  bool get _quickMeasureGesture =>
      _mouseDown &&
      _downShift &&
      (!widget.drawingMode || widget.armedTool == null);

  void _onPlotPointerDown(PointerDownEvent e) {
    _downKind = e.kind;
    _downShift = e.kind == PointerDeviceKind.mouse &&
        HardwareKeyboard.instance.isShiftPressed;
    _mouseDownAt = e.kind == PointerDeviceKind.mouse ? e.localPosition : null;
    _mouseDragAt = null;
    if (e.kind == PointerDeviceKind.mouse && widget.drawingMode) {
      // The keys (Escape, Delete) follow the click to the plot.
      if (!_plotFocus.hasFocus) _plotFocus.requestFocus();
      _clearPlacementHover();
    }
    // A press ends the hover's crosshair: the drag that follows pans.
    if (_hovering && e.kind == PointerDeviceKind.mouse) {
      _hovering = false;
      if (_touchIndex != null) {
        setState(() {
          _touchIndex = null;
          _touchY = null;
        });
      }
    }
  }

  void _onHover(PointerHoverEvent e, Size plotSize, int dataLen) {
    if (_pinching || e.kind != PointerDeviceKind.mouse) return;
    final plotW = plotSize.width;
    if (widget.drawingMode) {
      _onEditorHover(e.localPosition, plotSize);
    } else {
      _setContextMenuOff(false);
    }
    // A tool in hand: the pointer is the tool, never the scrub.
    if (widget.drawingMode && widget.armedTool != null) return;
    _hovering = true;
    final y = e.localPosition.dy;
    if (widget.drawingMode && y != _touchY) setState(() => _touchY = y);
    _scrubAt(e.localPosition.dx, plotW, dataLen);
  }

  void _onHoverExit() {
    _setContextMenuOff(false);
    _clearPlacementHover();
    if (!_hovering) return;
    _hovering = false;
    if (_touchIndex != null || _touchY != null) {
      setState(() {
        _touchIndex = null;
        _touchY = null;
      });
    }
  }

  /// The mouse over the editor's plot: the cursor for what a press will
  /// do, and the tool in hand fed the hover (HlDrawingPlacement.hover):
  /// the anchors still to place follow the pointer between clicks, and a
  /// one-point tool previews under it.
  void _onEditorHover(Offset pos, Size plotSize) {
    _setContextMenuOff(true);
    final geom = _drawingGeometry(plotSize);
    final tool = widget.armedTool;
    final inPlot = geom != null && pos.dy <= geom.priceH;
    final cursor = _cursorAt(pos, geom, plotSize.width);
    if (geom != null &&
        tool != null &&
        tool != ChartDrawingTool.text &&
        inPlot) {
      final placement = _placementFor(tool);
      if (!placement.dragging) {
        setState(() {
          _cursor = cursor;
          placement.hover(_pointAt(geom, pos));
        });
        return;
      }
    } else {
      _clearPlacementHover();
    }
    if (cursor != _cursor) setState(() => _cursor = cursor);
  }

  /// The mouse left the plot or pressed: nothing follows it any more.
  void _clearPlacementHover() {
    final placement = _placement;
    if (placement == null) return;
    final before = (placement.preview, placement.ghost);
    placement.clearHover();
    if (before.$1 != null || before.$2 != null) setState(() {});
  }

  /// What the mouse cursor says over [pos] in the editor: the precise
  /// cross with a tool in hand, grab over empty plot (a drag pans), move
  /// over a drawing, a resize arrow over the selected drawing's handles
  /// and on the price axis.
  MouseCursor _cursorAt(Offset pos, KuteDrawingGeometry? geom, double plotW) {
    if (widget.armedTool != null) return SystemMouseCursors.precise;
    if (geom == null) return SystemMouseCursors.basic;
    if (pos.dy > geom.priceH) return SystemMouseCursors.basic;
    final selected = _selectedDrawing();
    if (selected != null && !selected.locked) {
      final handle = kuteHitTestHandle(selected, geom, pos,
          tolerance: _kMouseHandleTolerance);
      if (handle != null) return _handleCursor(selected);
    }
    final hit = kuteHitTestDrawings(widget.drawings, geom, pos,
        tolerance: _kMouseLineTolerance);
    if (hit != null) {
      final drawing = widget.drawings.firstWhere((d) => d.id == hit);
      return drawing.locked
          ? SystemMouseCursors.click
          : SystemMouseCursors.move;
    }
    if (_onAxisStrip(pos, plotW)) return SystemMouseCursors.resizeUpDown;
    return SystemMouseCursors.grab;
  }

  static MouseCursor _handleCursor(ChartDrawing drawing) {
    switch (drawing.tool) {
      case ChartDrawingTool.level:
      case ChartDrawingTool.priceLine:
      case ChartDrawingTool.horizontalRay:
        return SystemMouseCursors.resizeUpDown;
      case ChartDrawingTool.verticalLine:
        return SystemMouseCursors.resizeLeftRight;
      default:
        return SystemMouseCursors.resizeUpLeftDownRight;
    }
  }

  /// The cursor while a mouse drag is under way, else the hover's.
  MouseCursor get _plotCursor {
    if (!widget.drawingMode) return MouseCursor.defer;
    if (_mouseDown) {
      if (_panningView) return SystemMouseCursors.grabbing;
      if (_axisDragging) return SystemMouseCursors.resizeUpDown;
      if (_placement?.dragging == true || _quickMeasuring) {
        return SystemMouseCursors.precise;
      }
      if (_edited != null) {
        return _draggingBody
            ? SystemMouseCursors.move
            : _handleCursor(_edited!);
      }
    }
    return _cursor;
  }

  /// The plot's keys in the editor: Escape drops what the mouse holds (a
  /// drag in progress, then a first point waiting for its second);
  /// anything else, and Escape with nothing in hand, goes on to the
  /// editor's own keys (put the tool down, let the selection go, Delete).
  KeyEventResult _onPlotKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.escape ||
        !widget.drawingMode) {
      return KeyEventResult.ignored;
    }
    if (_quickMeasuring) {
      _endQuickMeasure();
      return KeyEventResult.handled;
    }
    if (_placement?.dragging == true || _edited != null) {
      _cancelDrawingGesture();
      return KeyEventResult.handled;
    }
    if (_placement?.active == true) {
      // The anchors already down (a click-click or a channel's clicks).
      setState(_clearPlacement);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// A mouse press released within [_kMouseClickSlop] of where it went
  /// down, which the drag recognizer took: undo what the wobble did and
  /// read it as the click it was.
  void _mouseWobbleAsTap(Size plotSize) {
    final at = _mouseDownAt!;
    if (_panningView) {
      _panningView = false;
      if (_viewEndOffset != _panStartOffset) {
        setState(() => _viewEndOffset = _panStartOffset);
      }
    }
    if (_axisDragging) {
      setState(() {
        _axisDragging = false;
        _axisStartDomain = null;
      });
    }
    if (_placement?.dragging == true ||
        _edited != null ||
        _dragGeometry != null) {
      setState(_resetDrawingInteraction);
    }
    _onDrawTapUp(
      TapUpDetails(kind: PointerDeviceKind.mouse, localPosition: at),
      plotSize,
    );
  }

  /// The wheel zooms (down: out, up: in) around the pointer; a sideways
  /// scroll (a trackpad's two fingers on the web) pans. A browser's
  /// trackpad pinch arrives as a scale signal and zooms. The page under
  /// the chart does not scroll meanwhile.
  void _onPointerSignal(PointerSignalEvent e, double plotW) {
    if (_pinching) return;
    if (e is PointerScrollEvent) {
      final d = e.scrollDelta;
      GestureBinding.instance.pointerSignalResolver.register(e, (event) {
        if (d.dx.abs() > d.dy.abs()) {
          _panByPixels(-d.dx, plotW);
        } else if (d.dy != 0) {
          _zoomBy(math.exp(-d.dy / 300), e.localPosition.dx, plotW);
        }
      });
    } else if (e is PointerScaleEvent) {
      GestureBinding.instance.pointerSignalResolver.register(e, (event) {
        _zoomBy(e.scale, e.localPosition.dx, plotW);
      });
    }
  }

  /// A desktop trackpad's pinch (its two-finger pan pans through the
  /// gesture detector, as a drag does).
  void _onPanZoomStart(PointerPanZoomStartEvent e) {
    _panZoomScale = 1;
    // Two fingers on a trackpad: never a click, never a drawing.
    _downKind = PointerDeviceKind.trackpad;
    _downShift = false;
    _mouseDownAt = null;
    _mouseDragAt = null;
  }

  void _onPanZoomUpdate(PointerPanZoomUpdateEvent e, double plotW) {
    if (e.scale <= 0) return;
    final step = e.scale / _panZoomScale;
    _panZoomScale = e.scale;
    if ((step - 1).abs() > 0.001) _zoomBy(step, e.localPosition.dx, plotW);
  }

  /// Zooms the view by [factor] (over 1: fewer bars, in) around [focalX],
  /// as a pinch does: at the live edge the newest bar stays on the right;
  /// panned back, the bar under the pointer stays under it.
  void _zoomBy(double factor, double focalX, double plotW) {
    final total = widget.candles.length;
    if (total == 0 || plotW <= 0 || !factor.isFinite || factor <= 0) return;
    final startBars = math.min(_effectiveViewBars ?? total, total);
    final minBars = math.min(_minViewBars, total);
    final bars = (startBars / factor).round().clamp(minBars, total).toInt();
    if (bars >= total && factor < 0.999) _requestMoreHistory();
    final right = _viewEndOffset > 0
        ? (1 - (focalX / plotW).clamp(0.0, 1.0))
        : 0.0;
    final maxOffset = (total - bars).clamp(0, total);
    var offset =
        (_viewEndOffset + right * (startBars - bars)).round().clamp(0, maxOffset);
    if (bars >= total) offset = 0;
    if (bars != (_viewBars ?? total) || offset != _viewEndOffset) {
      setState(() {
        _viewBars = bars;
        _viewEndOffset = offset;
      });
    }
  }

  /// Pans the view by [dx] pixels (right: back in time), as a drag does.
  void _panByPixels(double dx, double plotW) {
    final total = widget.candles.length;
    if (total == 0 || plotW <= 0) return;
    final bars = math.min(_effectiveViewBars ?? total, total);
    final slot = plotW / bars;
    final step = (dx / slot).round();
    if (step == 0) return;
    final maxOffset = (total - bars).clamp(0, total);
    final wanted = _viewEndOffset + step;
    if (wanted > maxOffset) _requestMoreHistory();
    final offset = wanted.clamp(0, maxOffset).toInt();
    if (offset != _viewEndOffset) {
      setState(() {
        _viewBars = bars;
        _viewEndOffset = offset;
      });
    }
  }

  /// The quick measure: a Shift-drag with a mouse drags out the measuring
  /// box (the Measure tool's), gone on release.
  void _onQuickMeasureDown(Offset pos, Size size) {
    final geom = _drawingGeometry(size);
    if (geom == null) return;
    final point = _pointAt(geom, pos);
    _dismissFillTip();
    setState(() {
      _quickMeasuring = true;
      _dragGeometry = geom;
      _drawingCandles = _tape;
      _dragStartPosition = pos;
      _touchIndex = null;
      _quickMeasure = ChartDrawing(
        id: 'quick-measure',
        tool: ChartDrawingTool.dateAndPriceRange,
        points: [point, point],
      );
    });
  }

  void _onQuickMeasureUpdate(Offset pos) {
    final geom = _dragGeometry;
    final draft = _quickMeasure;
    if (geom == null || draft == null) return;
    setState(() => _quickMeasure = draft.withPoint(1, _pointAt(geom, pos)));
  }

  void _endQuickMeasure() {
    if (!_quickMeasuring) return;
    setState(() {
      _quickMeasuring = false;
      _quickMeasure = null;
      _dragGeometry = null;
      _drawingCandles = null;
      _dragStartPosition = null;
    });
  }

  // ── price scale (TradingView-style autoscale) ─────────────────────
  /// Autoscale on: the scale fits the bars on screen. Off after the user
  /// drags the price axis; the Auto pill or a double tap turns it back on.
  bool _autoScale = true;
  HlPriceDomain? _manualDomain;

  /// The domain painted in the last frame (mid-animation included), so
  /// gestures map touches exactly as the user sees them.
  HlPriceDomain? _shownDomain;

  /// Bumped when the scale must jump instead of glide (another market).
  int _scaleEpoch = 0;
  final KuteAutoScaleTracker _scaleTracker = KuteAutoScaleTracker();
  final KuteRangeExtremes<HyperliquidCandle> _wickExtremes =
      KuteRangeExtremes(lowOf: (k) => k.low, highOf: (k) => k.high);
  final KuteRangeExtremes<HyperliquidCandle> _closeExtremes =
      KuteRangeExtremes(lowOf: (k) => k.close, highOf: (k) => k.close);

  /// The outlier-aware range of the bars on screen, kept per tape slice
  /// (its identity is stable across rebuilds) so a frame does not re-sort.
  List<HyperliquidCandle>? _outlierSource;
  bool _outlierLine = false;
  ({double lo, double hi})? _outlierRange;

  /// Price-axis drag (manual scale): a vertical drag on the left strip
  /// or on the tag column (where the scale's labels are) squeezes or
  /// stretches the scale.
  static const double _axisStripWidth = 48.0;
  bool _axisDragging = false;
  double _axisStartY = 0;
  HlPriceDomain? _axisStartDomain;

  /// Second tap of a double tap (restores autoscale).
  DateTime _lastTapAt = DateTime(0);
  Offset _lastTapPos = Offset.zero;

  /// One-finger pan of the viewport in editing mode: with no tool armed
  /// and no drawing under the finger, a drag scrolls the chart back and
  /// forth in time instead of doing nothing.
  bool _panningView = false;
  double _panStartX = 0;
  int _panStartOffset = 0;
  int _panBars = 0;

  /// Index in [_styledFull] of the first bar on screen.
  int _tapeStart = 0;
  int _tapeCacheStart = 0;

  /// The candles on screen: the loaded tape (styled), or the viewport's
  /// slice of it. Sliced once per (tape, range) so identity stays stable
  /// across rebuilds and the per-identity caches downstream keep working.
  List<HyperliquidCandle> get _tape {
    final source = _styledFull;
    final bars = _effectiveViewBars;
    final offset = bars == null ? 0 : _viewEndOffset;
    if (bars == null) {
      _tapeStart = 0;
      return source;
    }
    if (identical(_tapeSource, source) &&
        _tapeBars == bars &&
        _tapeOffset == offset &&
        _tapeCache != null) {
      _tapeStart = _tapeCacheStart;
      return _tapeCache!;
    }
    final total = source.length;
    final end = (total - offset).clamp(0, total);
    final start = (end - bars).clamp(0, end);
    _tapeSource = source;
    _tapeBars = bars;
    _tapeOffset = offset;
    _tapeStart = start;
    _tapeCacheStart = start;
    _tapeCache =
        start == 0 && end == total ? source : source.sublist(start, end);
    return _tapeCache!;
  }

  /// Bars on screen (pinch to zoom, drag to pan, on every chart and in
  /// every mode). Every style opens on the newest [_defaultViewBars] bars
  /// of its interval, as TradingView does; the style only changes how a
  /// bar is drawn.
  int? get _effectiveViewBars => _viewBars ?? _defaultViewBars;

  /// The newest bar is on screen (the live edge).
  bool get _atLiveEdge => _viewEndOffset == 0;

  /// Normal-mode one-finger gesture state: a drag that starts on the left
  /// price-label strip scales the axis when it goes vertical and pans
  /// when it goes sideways; anywhere else it pans.
  bool _axisCandidate = false;
  Offset _gestureStart = Offset.zero;

  static const int _defaultViewBars = 100;

  /// The visible span last reported to the host.
  Duration? _reportedSpan;

  void _onPointerDown(PointerDownEvent e) {
    _pointers[e.pointer] = e.localPosition;
    if (_pointers.length == 2) {
      final points = _pointers.values.toList();
      _cancelDrawingGesture();
      _dismissFillTip();
      // A second finger turns an order-line drag into a pinch; the line
      // goes back where it was, nothing is moved.
      _tradeDrag = null;
      _tradeDragGeom = null;
      if (!widget.drawingMode) _drawingCandles = null;
      _axisCandidate = false;
      _axisDragging = false;
      _panningView = false;
      _pinching = true;
      _pinchStartDistance = (points[0] - points[1]).distance;
      _pinchStartFocalX = (points[0].dx + points[1].dx) / 2;
      _pinchStartBars = math.min(
          _effectiveViewBars ?? widget.candles.length, widget.candles.length);
      _pinchStartOffset = _viewEndOffset;
      setState(() => _touchIndex = null);
    }
  }

  void _onPointerMove(PointerMoveEvent e, double chartWidth) {
    if (!_pointers.containsKey(e.pointer)) return;
    _pointers[e.pointer] = e.localPosition;
    if (!_pinching || _pointers.length < 2) return;
    final points = _pointers.values.take(2).toList();
    final distance = (points[0] - points[1]).distance;
    final focalX = (points[0].dx + points[1].dx) / 2;
    final startDistance = _pinchStartDistance ?? distance;
    final startBars = _pinchStartBars ?? widget.candles.length;
    if (startDistance <= 0 || startBars <= 0) return;
    final total = widget.candles.length;
    if (total == 0) return;
    // Fingers apart → fewer bars (zoom in); together → more (zoom out).
    final scale = (distance / startDistance).clamp(0.05, 20.0);
    // A tape shorter than the minimum view (a market listed minutes
    // ago) shows all of it; the bounds must never cross.
    final minBars = math.min(_minViewBars, total);
    var bars = (startBars / scale).round().clamp(minBars, total).toInt();
    // Sliding both fingers pans the window by whole bars.
    final slot = chartWidth > 0 ? chartWidth / bars : 0.0;
    final startFocal = _pinchStartFocalX ?? focalX;
    final panBars = slot > 0 ? (focalX - startFocal) / slot : 0.0;
    // A pinch at the live edge keeps the newest bar on the right edge (the
    // chart stays live). Panned back in time, the bar under the fingers
    // stays under them while the zoom changes (its share of the bars to
    // its right is kept), so the view never drifts away from it.
    final right = chartWidth > 0 && _pinchStartOffset > 0
        ? (1 - (startFocal / chartWidth).clamp(0.0, 1.0))
        : 0.0;
    final wanted =
        (_pinchStartOffset + right * (startBars - bars) + panBars).round();
    final maxOffset = (total - bars).clamp(0, total);
    // Clamped to the data: no overscroll past either end.
    var offset = wanted.clamp(0, maxOffset);
    // Zooming out with the whole tape already on screen, or sliding past
    // its oldest bar, is a request for more history; the host answers by
    // loading older bars in front of the tape.
    if (bars >= total && scale < 0.98) _requestMoreHistory();
    if (offset == maxOffset && wanted > maxOffset) {
      _requestMoreHistory();
    }
    if (bars >= total) offset = 0;
    // Kept as a count even when it spans the whole tape, so a longer
    // tape arriving from the host keeps the same bars on screen and the
    // pinch that is still in progress grows the view from there.
    if (bars != (_viewBars ?? total) || offset != _viewEndOffset) {
      setState(() {
        _viewBars = bars;
        _viewEndOffset = offset;
      });
    }
  }

  void _onPointerUp(int pointer) {
    _pointers.remove(pointer);
    if (_pointers.isEmpty && _pinching) {
      _pinching = false;
      _pinchStartDistance = null;
      _pinchStartFocalX = null;
      _pinchStartBars = null;
    }
  }

  void _resetViewport() {
    _viewBars = null;
    _viewEndOffset = 0;
    _pointers.clear();
    _pinching = false;
    _panningView = false;
  }

  /// Asks the host for a longer tape, at most once every 700ms.
  void _requestMoreHistory() {
    if (widget.onMoreHistoryWanted == null) return;
    final now = DateTime.now();
    if (now.difference(_lastHistoryRequest).inMilliseconds > 700) {
      _lastHistoryRequest = now;
      widget.onMoreHistoryWanted!.call();
    }
  }

  void _onViewPanUpdate(double x, double chartWidth) {
    final total = widget.candles.length;
    final bars = _panBars.clamp(1, total == 0 ? 1 : total);
    final slot = chartWidth > 0 ? chartWidth / bars : 0.0;
    if (slot <= 0 || total == 0) return;
    final panBars = ((x - _panStartX) / slot).round();
    final maxOffset = (total - bars).clamp(0, total);
    final offset = (_panStartOffset + panBars).clamp(0, maxOffset);
    // Dragging right with the oldest loaded bar already on screen is a
    // request for older history.
    if (offset == maxOffset &&
        panBars > 0 &&
        _panStartOffset + panBars > maxOffset) {
      _requestMoreHistory();
    }
    final current = math.min(_effectiveViewBars ?? total, total);
    if (offset != _viewEndOffset || bars != current) {
      setState(() {
        _viewBars = bars;
        _viewEndOffset = offset;
      });
    }
  }

  // ─────────────────────────── price scale ───────────────────────────

  /// The domain a frozen gesture (drawing or trade-line drag) maps
  /// through. The series holds it until the finger lifts, so live ticks
  /// never rescale the chart under a dragged handle or line.
  HlPriceDomain? get _frozenDomain {
    final g = _tradeDragGeom ?? _dragGeometry;
    if (g == null) return null;
    return (lo: g.loP, hi: g.loP + g.rangeP, log: g is KuteLogDrawingGeometry);
  }

  /// Where the price scale should sit for [visible] (the bars on screen):
  /// a frozen gesture's domain, the manual one, or the autoscale fit of
  /// the visible series and the indicators on the price
  /// ([hlFitWithIndicators]). Only the scale's range moves: the plot keeps
  /// its size. Price lines never take part in the fit.
  HlPriceDomain _scaleTarget(List<HyperliquidCandle> visible) {
    final frozen = _frozenDomain;
    if (frozen != null) return frozen;
    final manual = _manualDomain;
    if (!_autoScale && manual != null) return manual;
    final line = _asLine;
    final ext = line ? _closeExtremes : _wickExtremes;
    ext.sync(_styledFull);
    final r = ext.query(_tapeStart, _tapeStart + visible.length);
    var lo = r?.lo ?? visible.last.close;
    var hi = r?.hi ?? visible.last.close;
    // One or two bars far outside the rest of the tape (a stray print on
    // a thin market) would squash everything else into a line: fit the
    // body of the tape and let that bar clip at the plot's edge. Null for
    // an ordinary tape, which keeps the full fit above.
    if (!identical(_outlierSource, visible) || _outlierLine != line) {
      _outlierSource = visible;
      _outlierLine = line;
      _outlierRange = hlOutlierAwareRange(visible, asLine: line);
    }
    final body = _outlierRange;
    if (body != null) {
      lo = body.lo;
      hi = body.hi;
    }
    // The position view keeps the entry on the scale: its captioned line
    // has no tag to pin at an edge.
    final entry = _positionEntry;
    if (entry != null) {
      lo = math.min(lo, entry);
      hi = math.max(hi, entry);
    }
    final useLog = widget.logScale && lo > 0;
    final indHi = _visIndHi;
    final indLo = useLog ? _visIndLoPositive : _visIndLo;
    if (useLog) {
      lo = kuteLogPrice(lo);
      hi = kuteLogPrice(hi);
    }
    final fitted = hlFitWithIndicators(
      lo,
      hi,
      indLo == null ? null : (useLog ? kuteLogPrice(indLo) : indLo),
      indHi == null ? null : (useLog ? kuteLogPrice(indHi) : indHi),
    );
    final fit = _scaleTracker.fit(
      (
        visible.first.openTime.millisecondsSinceEpoch,
        visible.length,
        line,
        useLog,
        widget.style == HlChartStyle.heikinAshi,
        entry,
        // Switching one on or off refits at once, loose or tight.
        _visIndTitles,
      ),
      fitted.lo,
      fitted.hi,
    );
    return (lo: fit.minY, hi: fit.maxY, log: useLog);
  }

  /// Back to autoscale (the Auto pill or a double tap).
  void _restoreAutoScale() {
    if (_autoScale) return;
    HapticFeedback.selectionClick();
    setState(() {
      _autoScale = true;
      _manualDomain = null;
      _scaleTracker.reset();
    });
    widget.onAutoScaleChanged?.call(true);
  }

  /// Forget any manual scale without telling the host (a new market or
  /// axis kind, not a user choice). [jump] skips the glide.
  void _resetScale({bool jump = false}) {
    _autoScale = true;
    _manualDomain = null;
    _axisDragging = false;
    _axisStartDomain = null;
    _scaleTracker.reset();
    if (jump) {
      _scaleEpoch++;
      _shownDomain = null;
    }
  }

  /// True on the second tap of a double tap. Detected by hand so single
  /// taps (markers, tags, drawings) keep firing at once.
  bool _isDoubleTap(Offset pos) {
    final now = DateTime.now();
    final hit = now.difference(_lastTapAt) < kDoubleTapTimeout &&
        (pos - _lastTapPos).distance < kDoubleTapSlop;
    _lastTapAt = hit ? DateTime(0) : now;
    _lastTapPos = pos;
    return hit;
  }

  /// Vertical drag on the price axis: down squeezes the scale (more price
  /// per pixel), up stretches it, about the middle of the shown domain.
  void _onAxisDrag(double y, Size size) {
    final d0 = _axisStartDomain;
    final priceH = _hlPriceAreaHeight(size.height, _plotVolume);
    if (d0 == null || priceH <= 0) return;
    final f = math.exp((y - _axisStartY) / priceH * 1.6);
    final mid = (d0.lo + d0.hi) / 2;
    final half = (d0.hi - d0.lo) / 2 * f;
    if (!half.isFinite || half <= 0) return;
    final wasAuto = _autoScale;
    setState(() {
      _autoScale = false;
      _manualDomain = (lo: mid - half, hi: mid + half, log: d0.log);
    });
    if (wasAuto) widget.onAutoScaleChanged?.call(false);
  }

  bool get _asLine => _isLine(widget);

  /// Whether [chart] paints as a line. Compare old and new widgets with
  /// this, never the effective [_asLine] against the old widget's raw
  /// [HlCandlestickChart.renderAsLine]: with the default area style those
  /// always differ, so every parent rebuild (every live tick) read as a
  /// line/candle toggle and dropped the drawing under the finger.
  static bool _isLine(HlCandlestickChart chart) =>
      chart.renderAsLine || chart.style.isLine;

  /// Heikin Ashi bars derived once per candle-list identity.
  List<HyperliquidCandle>? _haSource;
  List<HyperliquidCandle>? _haCandles;

  /// The whole loaded tape as painted (Heikin Ashi derived over all of
  /// it, so the first visible bar does not depend on where the view
  /// starts). The viewport slices this.
  List<HyperliquidCandle> get _styledFull => _styled(widget.candles);

  /// The candles every layer paints: the real tape, or its Heikin Ashi
  /// transform, so geometry, drawings, trade lines and the crosshair all
  /// agree on one series.
  List<HyperliquidCandle> _styled(List<HyperliquidCandle> candles) {
    if (widget.style != HlChartStyle.heikinAshi) return candles;
    if (!identical(_haSource, candles)) {
      _haSource = candles;
      _haCandles = hlHeikinAshi(candles);
    }
    return _haCandles!;
  }

  DateTime _lastHaptic = DateTime(0);
  bool _reduceMotion = false;

  // ── drawing-mode interaction state ────────────────────────────────
  /// The drawing being placed, anchor by anchor, for the armed tool: the
  /// placement state machine (hl_drawing_placement.dart). Every tap and
  /// drag of a tool in hand goes through it; nothing here is per tool.
  HlDrawingPlacement? _placement;

  /// What the placement paints (its anchors so far), or null.
  ChartDrawing? get _placingPreview => _placement?.preview;

  /// Live handle-drag copy of the selected drawing — rendered instead of
  /// the original; the host is notified ONCE on pan end so Hive isn't
  /// hit per drag frame.
  ChartDrawing? _edited;
  int _dragPointIndex = -1;
  KuteDrawingGeometry? _dragGeometry;
  List<HyperliquidCandle>? _drawingCandles;
  Offset? _dragStartPosition;
  Offset _handleOffset = Offset.zero;
  ChartDrawing? _draggedOriginal;
  bool _draggingBody = false;


  /// The exact point (plot pixels, after the magnet) under the finger
  /// while a point is placed or moved: the loupe's focus.
  Offset? _loupeAt;

  /// Anchors down as last told to the host.
  int _notifiedPlaced = 0;

  /// The armed tool's placement, made on its first touch.
  HlDrawingPlacement _placementFor(ChartDrawingTool tool) {
    final current = _placement;
    if (current != null && current.tool == tool) return current;
    return _placement = HlDrawingPlacement(
      tool: tool,
      newId: _newDrawingId,
      colorValue: widget.armedColorValue,
    );
  }

  /// Drops the drawing being placed (another tool, mode or market).
  void _clearPlacement({bool deferNotify = false}) {
    _placement = null;
    _notifyPlacement(deferNotify: deferNotify);
  }

  /// Tells the host how many anchors are down when that changed (its
  /// hint: "Now tap the second point", "Point 2 of 3").
  void _notifyPlacement({bool deferNotify = false}) {
    final placement = _placement;
    // Mid-drag the hint stays as it was; the lift settles it.
    if (placement != null && placement.dragging) return;
    final placed = placement?.placed ?? 0;
    if (placed == _notifiedPlaced) return;
    final was = _notifiedPlaced > 0;
    _notifiedPlaced = placed;
    final pending = widget.onPlacementPendingChanged;
    final points = widget.onPlacementPointsChanged;
    void notify() {
      if (!mounted) return;
      if (pending != null && was != placed > 0) pending(placed > 0);
      points?.call(placed);
    }

    if (deferNotify) {
      WidgetsBinding.instance.addPostFrameCallback((_) => notify());
    } else {
      notify();
    }
  }

  /// The drawings' labels in the app's language and the chart's price
  /// format (the tag column's: [reference] is the price now).
  KuteDrawingWords _drawingWords(AppLocalizations l, double reference) {
    final pct = NumberFormat('#,##0.00');
    String price(double v) {
      if (!v.isFinite) return '—';
      if (v <= 0) return NumberFormat('#,##0').format(0);
      return formatHlPriceLike(v, reference, decimalCap: widget.decimalCap)
          .replaceFirst(r'$', '');
    }

    String duration(int ms) {
      final d = Duration(milliseconds: ms.abs());
      if (d.inDays >= 1) {
        final h = d.inHours % 24;
        final days = l.coinMapAgeShortDays(d.inDays);
        return h > 0 ? '$days ${l.coinMapAgeShortHours(h)}' : days;
      }
      if (d.inHours >= 1) {
        final m = d.inMinutes % 60;
        final hours = l.coinMapAgeShortHours(d.inHours);
        return m > 0 ? '$hours ${l.durationShortMinutes(m)}' : hours;
      }
      return l.durationShortMinutes(d.inMinutes);
    }

    return KuteDrawingWords(
      price: price,
      percent: (f) {
        if (!f.isFinite) return '—';
        final v = f * 100;
        return '${v > 0 ? '+' : v < 0 ? '−' : ''}${pct.format(v.abs())}%';
      },
      duration: duration,
      ratio: (r) => NumberFormat('0.00').format(r),
      fibLevel: hlFibLevelText,
      target: (p, c) => l.chartPositionTarget(p, c),
      stop: (p, c) => l.chartPositionStop(p, c),
      long: (p, r) => l.chartPositionLong(p, r),
      short: (p, r) => l.chartPositionShort(p, r),
      bars: (n, d) => l.chartRangeBars(n, d),
    );
  }

  /// Two chart points apart, in pixels on [geom].
  static double Function(ChartDrawingPoint, ChartDrawingPoint) _pixelsOn(
          KuteDrawingGeometry geom) =>
      (a, b) => (geom.offsetFor(a) - geom.offsetFor(b)).distance;

  // ── trade lines (position + working orders) ──────────────────────
  /// Tag rects from the last trade-lines paint, for drag hit-testing.
  final List<ChartTradeLineHit> _tradeHits = [];

  /// Tag rects from the last signals paint, for tap hit-testing.
  final List<ChartSignalHit> _signalHits = [];

  /// The line under the finger, already at the finger's price.
  ChartTradeLine? _tradeDrag;
  KuteDrawingGeometry? _tradeDragGeom;

  // ── fill-marker tooltip ──────────────────────────────────────────
  /// Identities (hlFillIdentity) of the fills whose marker was tapped;
  /// empty = no tooltip. Kept as identities, not positions, so live ticks
  /// re-anchor the card to wherever the marker moves. Auto-dismissed by
  /// [_fillTipTimer], a tap elsewhere, a scrub/pan, a pinch or a market
  /// change.
  Set<Object> _fillTip = const {};
  Timer? _fillTipTimer;
  static const Duration _fillTipLifetime = Duration(seconds: 4);

  /// The candles every plot layer paints this frame.
  List<HyperliquidCandle> get _plotCandles => _drawingCandles ?? _tape;

  List<HlFillMarker> _fillMarkers(Size size, List<HyperliquidCandle> candles) {
    if (widget.fills.isEmpty || candles.length < 2) return const [];
    return hlResolveFillMarkers(
      candles: candles,
      fills: widget.fills,
      size: size,
      renderAsLine: _asLine,
      showVolume: _plotVolume,
      logScale: widget.logScale,
      leadingClose: candles.last.close,
      domain: _shownDomain,
    );
  }

  /// A tap on the plot: opens the tooltip for the nearest fill marker
  /// within [hlFillMarkerHitRadius] (all fills on that bar together), or
  /// closes an open one when the tap lands elsewhere. Returns true when
  /// a marker was hit so the caller stops looking for other targets.
  bool _onFillMarkerTap(Offset pos, Size size) {
    final candles = _plotCandles;
    final hit = _morphActive
        ? const <HlFillMarker>[]
        : hlHitTestFillMarkers(_fillMarkers(size, candles), pos);
    if (hit.isEmpty) {
      _dismissFillTip();
      return false;
    }
    HapticFeedback.selectionClick();
    _fillTipTimer?.cancel();
    _fillTipTimer = Timer(_fillTipLifetime, _dismissFillTip);
    final tip = {for (final m in hit) hlFillIdentity(m.fill)};
    // Once per tooltip opened (a tap on the open one only keeps it up):
    // how many fills and which side, never a price, size or time.
    if (!setEquals(tip, _fillTip)) {
      final buys = hit.where((m) => m.fill.isBuy).length;
      TrackingService.track('chart_trade_marker_opened', params: {
        'fills': hit.length,
        'side': buys == hit.length
            ? 'buy'
            : buys == 0
                ? 'sell'
                : 'mixed',
      });
    }
    setState(() {
      _fillTip = tip;
      _touchIndex = null;
    });
    return true;
  }

  void _dismissFillTip() {
    _fillTipTimer?.cancel();
    _fillTipTimer = null;
    if (_fillTip.isEmpty || !mounted) return;
    setState(() => _fillTip = const {});
  }

  /// The tooltip's rows, formatted once per build (never in a paint pass):
  /// the action alone ("Closed long") over the size and time ("0.057 NVDA
  /// · 10 Nov, 15:37"), with the price "$171.41" over its value "$9.77"
  /// on the right, or, for a fill that realised a profit or loss, that
  /// result coloured in the value's place (as the Activity row shows it).
  /// One entry per fill on the tapped bar, oldest first.
  List<HlFillTooltipEntry> _fillTipEntries(AppColorsExtension c) {
    if (_fillTip.isEmpty) return const [];
    final picked = [
      for (final f in widget.fills)
        if (_fillTip.contains(hlFillIdentity(f))) f
    ]..sort((a, b) => a.time.compareTo(b.time));
    final timeFmt = DateFormat('d MMM, HH:mm');
    final l = context.l10n;
    return [
      for (final f in picked)
        () {
          final pnl = f.closedPnl;
          final realised = pnl.isFinite && pnl.abs() >= 0.005;
          return HlFillTooltipEntry(
            identity: hlFillIdentity(f),
            isBuy: f.isBuy,
            effect: hlFillEffect(f),
            color: hlFillTone(f,
                up: AppColors.marketUp,
                down: AppColors.marketDown,
                neutral: c.textSecondary),
            // In the position's own words ("Closed short"): a short that
            // buys is closing, and "Bought" would read as the opposite of
            // what it did.
            title: hlFillActionTitle(f, l),
            // The size with the display symbol ('SP500', never the wire
            // 'xyz:SP500'), then when.
            details: [
              [
                formatHlSize(f.sz),
                if (f.coin.isNotEmpty) HlMarket.baseCoin(f.coin),
              ].join(' '),
              timeFmt.format(DateTime.fromMillisecondsSinceEpoch(f.time)),
            ],
            value: formatHlPrice(f.px, decimalCap: widget.decimalCap),
            subValue: realised
                ? '${pnl > 0 ? '+' : '\u2212'}${formatHlUsd(pnl.abs())}'
                : formatHlUsd(f.px * f.sz),
            subValueColor: realised
                ? (pnl > 0 ? AppColors.marketUp : AppColors.marketDown)
                : null,
            textColor: c.textPrimary,
            detailColor: c.textSecondary,
          );
        }(),
    ];
  }

  /// Cached bar open-times for the drawings geometry, keyed on the candle
  /// list identity so live rebuilds don't re-allocate it.
  List<int>? _geomTimes;
  List<HyperliquidCandle>? _geomTimesSource;

  // ── indicators ─────────────────────────────────────────────────
  /// The active indicators over the whole tape, memoized per indicator
  /// (see HlIndicatorComputer), and the same cut to the bars on screen.
  /// The painters get stable list identities between real changes, so
  /// their identity-based shouldRepaint keeps working on every rebuild.
  final HlIndicatorComputer _indComputer = HlIndicatorComputer();
  HlIndicatorFrame _indFull = HlIndicatorFrame.empty;
  HlIndicatorFrame _indVis = HlIndicatorFrame.empty;
  Object? _indKey;
  int _indStamp = 0;
  Object? _sliceKey;
  List<KuteIndicatorOverlay> _visOverlays = const [];
  KuteIndicatorBand? _visBand;
  HlIndCloud? _visCloud;

  /// What the indicators on the price span in the window, for the fit.
  double? _visIndLo, _visIndLoPositive, _visIndHi;
  String _visIndTitles = '';
  List<HlIndLevelLabel> _visLevelLabels = const [];
  HlVolumeProfile? _visProfile;

  /// Older bars asked for so the indicators are warm at the first bar on
  /// screen: the tape length asked at, how often, and when.
  int _warmupAskedLen = -1;
  int _warmupAsks = 0;
  DateTime _warmupAskedAt = DateTime(0);

  /// Live endpoint pulse ring for line mode — same 1600ms loop as the
  /// Polymarket chart. Runs only while live + line mode + motion allowed.
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  /// Timeframe morph (line mode): old closes tween into the new window's
  /// closes over 280ms easeOutCubic once the new data lands.
  late final AnimationController _morph = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  );
  late final Animation<double> _morphCurve = CurvedAnimation(
    parent: _morph,
    curve: Curves.easeOutCubic,
  );

  List<double>? _pendingMorphFrom;
  List<double>? _morphFromRs;
  List<double>? _morphToRs;
  List<double>? _morphTargetRaw;

  bool get _morphActive => _morphFromRs != null && _morph.value < 1.0;

  @override
  void initState() {
    super.initState();
    _morph.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _morphFromRs = null;
        _morphToRs = null;
        _morphTargetRaw = null;
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.of(context).disableAnimations;
  }

  @override
  void dispose() {
    _setContextMenuOff(false);
    _plotFocus.dispose();
    _fillTipTimer?.cancel();
    _pulse.dispose();
    _morph.dispose();
    super.dispose();
  }

  /// Crosshair scrub at [dx] (outside editing mode it starts with a long
  /// press, TradingView style, so a plain drag can pan the chart).
  void _scrubAt(double dx, double chartWidth, int dataLen) {
    if (dataLen == 0 || chartWidth <= 0) return;
    // A scrub takes over the plot: the marker tooltip gets out of its way.
    _dismissFillTip();
    final x = dx.clamp(0.0, chartWidth);
    final idx = (x / chartWidth * dataLen).floor().clamp(0, dataLen - 1);
    if (idx != _touchIndex) {
      // Throttled to ~10/s — an un-throttled selectionClick per index
      // change buzzes continuously on a fast scrub across dense candles.
      final now = DateTime.now();
      if (now.difference(_lastHaptic).inMilliseconds > 100) {
        HapticFeedback.selectionClick();
        _lastHaptic = now;
      }
      setState(() => _touchIndex = idx);
    }
  }

  // ─────────────────────── normal-mode drag ───────────────────────────

  /// One finger dragging outside editing mode: an order-line tag drags
  /// that line (set up in [_onTradePanDown]); the left price strip scales
  /// the axis on a vertical drag; anything else pans the chart in time.
  void _onNormalPanStart(DragStartDetails d, Size size) {
    if (_tradeDrag != null) return;
    _dismissFillTip();
    final pos = d.localPosition;
    final priceH = _hlPriceAreaHeight(size.height, _plotVolume);
    final total = widget.candles.length;
    _gestureStart = pos;
    _axisCandidate = _onAxisStrip(pos, size.width) &&
        pos.dy <= priceH &&
        _shownDomain != null;
    _panningView = !_axisCandidate;
    _panStartX = pos.dx;
    _panStartOffset = _viewEndOffset;
    _panBars = math.min(_effectiveViewBars ?? total, total);
  }

  void _onNormalPanUpdate(DragUpdateDetails d, Size size) {
    if (_tradeDrag != null) {
      _onTradePanUpdate(d);
      return;
    }
    if (_axisCandidate) {
      final delta = d.localPosition - _gestureStart;
      _axisCandidate = false;
      if (delta.dy.abs() > delta.dx.abs()) {
        setState(() {
          _axisDragging = true;
          _axisStartY = _gestureStart.dy;
          _axisStartDomain = _shownDomain;
        });
      } else {
        _panningView = true;
      }
    }
    if (_axisDragging) {
      _onAxisDrag(d.localPosition.dy, size);
    } else if (_panningView) {
      _onViewPanUpdate(d.localPosition.dx, size.width);
    }
  }

  void _onNormalPanEnd() {
    if (_tradeDrag != null) {
      _onTradePanEnd();
      return;
    }
    _panningView = false;
    _axisCandidate = false;
    if (_axisDragging) {
      setState(() {
        _axisDragging = false;
        _axisStartDomain = null;
      });
    }
  }

  // ─────────────────────── trade-line gestures ─────────────────────────

  ChartTradeLine? _tradeLineById(String id) {
    for (final l in widget.tradeLines) {
      if (l.id == id) return l;
    }
    return null;
  }

  /// Outside drawing mode a pan normally scrubs. A pan that starts on an
  /// editable trade line's tag drags that line instead; the tape and its
  /// price mapping are frozen for the gesture like a drawing drag.
  void _onTradePanDown(DragDownDetails d, Size size) {
    if (widget.tradeLines.isEmpty || widget.onTradeLineMoved == null) return;
    final hit = kuteHitTestTradeTags(_tradeHits, d.localPosition);
    if (hit == null) return;
    final line = _tradeLineById(hit.id);
    if (line == null || !line.editable) return;
    final geom = _drawingGeometry(size);
    if (geom == null) return;
    HapticFeedback.selectionClick();
    setState(() {
      _tradeDrag = line;
      _tradeDragGeom = geom;
      _drawingCandles = _tape;
    });
  }

  void _onTradePanUpdate(DragUpdateDetails d) {
    final geom = _tradeDragGeom;
    final line = _tradeDrag;
    if (geom == null || line == null) return;
    final y = d.localPosition.dy.clamp(0.0, geom.priceH).toDouble();
    final price = geom.priceForY(y);
    if (!price.isFinite || price <= 0) return;
    setState(() => _tradeDrag = line.withPrice(price));
  }

  void _onTradePanEnd() {
    final line = _tradeDrag;
    final original = line == null ? null : _tradeLineById(line.id);
    setState(() {
      _tradeDrag = null;
      _tradeDragGeom = null;
      _drawingCandles = null;
    });
    if (line == null || original == null) return;
    if ((line.price - original.price).abs() <= original.price * 1e-6) return;
    widget.onTradeLineMoved?.call(line.id, line.price);
  }

  void _onTradeTapUp(TapUpDetails d, Size size) {
    if (_isDoubleTap(d.localPosition) && !_autoScale) {
      _restoreAutoScale();
      return;
    }
    final hit = widget.tradeLines.isEmpty
        ? null
        : kuteHitTestTradeTags(_tradeHits, d.localPosition);
    if (hit != null && widget.onTradeLineTapped != null) {
      HapticFeedback.selectionClick();
      widget.onTradeLineTapped!(hit.id);
      return;
    }
    // A market signal's tag (a Predictions level, a macro date).
    final signal = widget.signals.isEmpty || widget.onSignalTapped == null
        ? null
        : kuteHitTestSignalTags(_signalHits, d.localPosition);
    if (signal != null) {
      HapticFeedback.selectionClick();
      widget.onSignalTapped!(signal.id);
      return;
    }
    // One of the user's own fill markers: open its tooltip (or close the
    // open one when the tap lands on empty plot).
    if (_onFillMarkerTap(d.localPosition, size)) return;
    if (_onPriceLineTap(d.localPosition, size)) return;
    // A drawing tapped outside drawing mode: hand its id to the host,
    // which opens Advanced with it selected, so editing a shape never
    // starts with hunting for the mode toggle.
    if (widget.drawings.isEmpty || widget.onDrawingSelected == null) return;
    final geom = _drawingGeometry(size);
    if (geom == null || d.localPosition.dy > geom.priceH) return;
    final drawing = kuteHitTestDrawings(widget.drawings, geom, d.localPosition);
    if (drawing == null) return;
    HapticFeedback.selectionClick();
    widget.onDrawingSelected!(drawing);
  }

  /// The selected drawing's floating toolbar, placed over it on the
  /// plot; nothing while a finger moves or places a drawing.
  List<Widget> _drawingToolbar(double plotW, double height,
      double? leadingClose, List<double>? morphSeries) {
    final build = widget.drawingToolbarBuilder;
    if (!widget.drawingMode ||
        build == null ||
        _edited != null ||
        _placement?.active == true ||
        widget.armedTool != null) {
      return const [];
    }
    final selected = _selectedDrawing();
    if (selected == null) return const [];
    final geom = _drawingGeometry(Size(plotW, height),
        leadingClose: leadingClose, morphSeries: morphSeries);
    if (geom == null) return const [];
    final plot = Rect.fromLTWH(0, 0, plotW, geom.priceH);
    var anchor = kuteDrawingBounds(selected, geom);
    if (kuteDrawingHasPriceTag(selected)) {
      // A price line runs across the plot: the toolbar sits mid-plot.
      anchor = Rect.fromLTRB(0, anchor.top, plotW, anchor.bottom);
    }
    anchor = Rect.fromLTRB(
      anchor.left.clamp(plot.left, plot.right),
      anchor.top.clamp(plot.top, plot.bottom),
      anchor.right.clamp(plot.left, plot.right),
      anchor.bottom.clamp(plot.top, plot.bottom),
    );
    return [
      // Over the plot and its tag column: a toolbar of seven buttons
      // needs more than a phone's plot alone.
      Positioned(
        left: 0,
        top: 0,
        bottom: 0,
        right: 0,
        child: CustomSingleChildLayout(
          delegate: HlDrawingToolbarLayout(
              anchor: anchor, plotHeight: geom.priceH),
          child: build(selected, () => _duplicateOf(selected, geom)),
        ),
      ),
    ];
  }

  /// A copy of [drawing] nudged down and right by a few pixels, so it
  /// lands beside the original, unlocked, under a new id.
  ChartDrawing _duplicateOf(ChartDrawing drawing, KuteDrawingGeometry geom) {
    const nudge = 16.0;
    return drawing.copyWith(
      id: _newDrawingId(),
      locked: false,
      points: [
        for (final p in drawing.points)
          ChartDrawingPoint(
            timeMs: geom.timeForX(geom.xForTime(p.timeMs) + nudge),
            price: geom.priceForY(geom.yForPrice(p.price) + nudge),
          ),
      ],
    );
  }

  // ─────────────────────── drawing-mode gestures ───────────────────────

  static String _newDrawingId() =>
      DateTime.now().microsecondsSinceEpoch.toString();

  /// Chart-coordinate mapper for the drawings layer + gestures, built
  /// from the SAME price geometry the data painter uses. Null mid-morph
  /// (the morph line's x space is resampled) and on an empty tape.
  KuteDrawingGeometry? _drawingGeometry(
    Size size, {
    double? leadingClose,
    List<double>? morphSeries,
  }) {
    if (_dragGeometry != null) return _dragGeometry;
    final candles = _drawingCandles ?? _tape;
    if (candles.isEmpty) return null;
    if (morphSeries != null) return null;
    final geom = _hlPriceGeometry(
      candles: candles,
      renderAsLine: _asLine,
      showVolume: _plotVolume,
      height: size.height,
      logScale: widget.logScale,
      leadingClose: _asLine ? leadingClose : null,
      domain: _shownDomain,
    );
    if (!identical(_geomTimesSource, candles)) {
      _geomTimesSource = candles;
      _geomTimes = [for (final k in candles) k.openTime.millisecondsSinceEpoch];
    }
    final times = _geomTimes!;
    var bucketMs = candles.last.closeTime.millisecondsSinceEpoch - times.last;
    if (bucketMs <= 0 && times.length >= 2) {
      bucketMs = times.last - times[times.length - 2];
    }
    if (bucketMs <= 0) bucketMs = 60000;
    // Log axis: the price⇄y mapping goes through ln/exp so drawings
    // stored in real prices stay glued to the log-mapped data.
    if (geom.log) {
      return KuteLogDrawingGeometry(
        timesMs: times,
        width: size.width,
        priceH: geom.priceH,
        loP: geom.loP,
        rangeP: geom.rangeP,
        bucketMs: bucketMs,
      );
    }
    return KuteDrawingGeometry(
      timesMs: times,
      width: size.width,
      priceH: geom.priceH,
      loP: geom.loP,
      rangeP: geom.rangeP,
      bucketMs: bucketMs,
    );
  }

  ChartDrawingPoint _pointAt(KuteDrawingGeometry geom, Offset pos) {
    final x = pos.dx.clamp(0.0, geom.width);
    final y = pos.dy.clamp(0.0, geom.priceH > 0 ? geom.priceH : 0.0);
    final candles = _drawingCandles ?? _tape;
    if (widget.magnet && candles.isNotEmpty && geom.width > 0) {
      // The magnet: the bar under the finger, and its open, high, low or
      // close (the close alone on a line) when one is within reach.
      final index = (x / geom.width * candles.length).floor().clamp(
            0,
            candles.length - 1,
          );
      final candle = candles[index];
      double? snapped;
      var nearest = kHlDrawingSnapPx;
      for (final price in _asLine
          ? [candle.close]
          : [candle.open, candle.high, candle.low, candle.close]) {
        if (!price.isFinite || price <= 0) continue;
        final d = (geom.yForPrice(price) - y).abs();
        if (d <= nearest) {
          nearest = d;
          snapped = price;
        }
      }
      if (snapped != null) {
        return ChartDrawingPoint(
          timeMs: candle.openTime.millisecondsSinceEpoch,
          price: snapped,
        );
      }
    }
    return ChartDrawingPoint(
      timeMs: geom.timeForX(x),
      price: geom.priceForY(y),
    );
  }

  ChartDrawing? _selectedDrawing() {
    final id = widget.selectedDrawingId;
    if (id == null) return null;
    for (final d in widget.drawings) {
      if (d.id == id) return d;
    }
    return null;
  }

  /// A tap on a price line: hands it to the host. True when one was hit.
  bool _onPriceLineTap(Offset pos, Size size) {
    final onTap = widget.onPriceLineTapped;
    if (widget.priceLines.isEmpty || onTap == null) return false;
    final geom = _drawingGeometry(size);
    if (geom == null || pos.dy > geom.priceH) return false;
    final line = hlPriceLineAt(widget.priceLines, geom, pos);
    if (line == null) return false;
    HapticFeedback.selectionClick();
    onTap(line);
    return true;
  }

  /// The drawings and the price lines, as the drawings' painters take them,
  /// the same list while nothing changed (they repaint on identity).
  Object? _paintedKey;
  List<ChartDrawing> _painted = const [];
  List<ChartDrawing> _paintedDrawings(Color reached) {
    final own = _effectiveDrawings();
    if (widget.priceLines.isEmpty) return own;
    final key = (own, widget.priceLines, reached);
    if (key != _paintedKey) {
      _paintedKey = key;
      _painted = [
        ...own,
        ...hlPriceLineDrawings(widget.priceLines, reached: reached),
      ];
    }
    return _painted;
  }

  /// The drawings actually painted: mid-handle-drag, the edited copy
  /// replaces the original so the drag tracks the finger live.
  List<ChartDrawing> _effectiveDrawings() {
    final edited = _edited;
    if (edited == null) return widget.drawings;
    return [for (final d in widget.drawings) d.id == edited.id ? edited : d];
  }

  void _resetDrawingInteraction() {
    // A drag that placed nothing yet is undone; anchors already down by
    // earlier taps stay (they are the placement's, not this pointer's).
    _placement?.cancelDrag();
    _quickMeasure = null;
    _edited = null;
    _dragPointIndex = -1;
    _dragGeometry = null;
    _drawingCandles = null;
    _dragStartPosition = null;
    _handleOffset = Offset.zero;
    _draggedOriginal = null;
    _draggingBody = false;
    _loupeAt = null;
  }

  void _cancelDrawingGesture() {
    _panningView = false;
    if (_axisDragging) {
      setState(() {
        _axisDragging = false;
        _axisStartDomain = null;
      });
    }
    if (_dragGeometry == null &&
        _placement?.dragging != true &&
        _edited == null) {
      return;
    }
    setState(_resetDrawingInteraction);
  }

  void _onDrawPanDown(DragDownDetails d, Size size) {
    final geom = _drawingGeometry(size);
    if (geom == null || d.localPosition.dy > geom.priceH) return;
    // Freeze the tape and its exact price/time mapping for this pointer.
    // Live ticks must not autoscale the chart underneath a dragged handle.
    final tool = _toolForPointer;
    setState(() {
      _dragGeometry = geom;
      _drawingCandles = _tape;
      _dragStartPosition = d.localPosition;
      // Placing: the loupe shows the exact point from the first touch.
      if (tool != null && tool != ChartDrawingTool.text) {
        _loupeAt = geom.offsetFor(_pointAt(geom, d.localPosition));
      }
    });
  }

  void _onDrawTapUp(TapUpDetails d, Size size) {
    if (_isDoubleTap(d.localPosition) &&
        !_autoScale &&
        widget.armedTool == null) {
      _cancelDrawingGesture();
      _restoreAutoScale();
      return;
    }
    final geom = _drawingGeometry(size);
    final point = geom == null ? null : _pointAt(geom, d.localPosition);
    _cancelDrawingGesture();
    if (geom == null || point == null || d.localPosition.dy > geom.priceH) {
      return;
    }
    final pos = d.localPosition;
    final tool = widget.armedTool;
    if (tool == ChartDrawingTool.text) {
      widget.onTextRequested?.call(point);
      return;
    }
    if (tool != null) {
      // Placement (hl_drawing_placement.dart): each tap puts the next
      // anchor down; the last one lands the drawing.
      final placement = _placementFor(tool);
      final before = placement.placed;
      final done = placement.tap(point, distance: _pixelsOn(geom));
      if (done != null) {
        HapticFeedback.selectionClick();
        setState(_notifyPlacement);
        widget.onDrawingPlaced?.call(done);
      } else if (placement.placed != before) {
        HapticFeedback.selectionClick();
        setState(_notifyPlacement);
      }
      return;
    }
    // Select mode: a fill marker under the finger opens its tooltip
    // instead of (de)selecting drawings.
    if (_onFillMarkerTap(pos, size)) return;
    if (_onPriceLineTap(pos, size)) return;
    final hit = kuteHitTestDrawings(widget.drawings, geom, pos,
        tolerance: _mouseDown ? _kMouseLineTolerance : 12);
    if (hit != widget.selectedDrawingId) {
      if (hit != null) HapticFeedback.selectionClick();
      widget.onDrawingSelected?.call(hit);
    }
  }

  void _onDrawPanStart(DragStartDetails d, Size size) {
    _dismissFillTip();
    // A trackpad's two-finger scroll pans the chart, a tool in hand or
    // not (a press of the pad, a click, is what draws).
    if (d.kind == PointerDeviceKind.trackpad) {
      setState(() {
        _resetDrawingInteraction();
        _panningView = true;
        _panStartX = d.localPosition.dx;
        _panStartOffset = _viewEndOffset;
        _panBars = math.min(
            _effectiveViewBars ?? widget.candles.length, widget.candles.length);
      });
      return;
    }
    final geom = _dragGeometry;
    if (geom == null) return;
    // onPanStart normally arrives only after touch slop. Use the original
    // down point so short lines and small handles do not jump or miss.
    final pos = _dragStartPosition ?? d.localPosition;
    // A measuring tool under a plain mouse drag is the cursor: it pans.
    final tool = _toolForPointer;
    if (tool == ChartDrawingTool.text) return;
    if (tool != null) {
      // Placement: the next anchor (the second, from a fresh start)
      // follows the finger until it lifts.
      final point = _pointAt(geom, pos);
      setState(() {
        _placementFor(tool).dragStart(point);
        _loupeAt = geom.offsetFor(point);
      });
      return;
    }
    // A locked drawing cannot be dragged: a drag on it moves the chart.
    final movable = [
      for (final drawing in widget.drawings)
        if (!drawing.locked) drawing
    ];
    var selected = _selectedDrawing();
    if (selected != null && selected.locked) selected = null;
    final mouse = _mouseDown;
    var handle = selected == null
        ? null
        : kuteHitTestHandle(selected, geom, pos,
            tolerance: mouse ? _kMouseHandleTolerance : 28);
    if (handle == null) {
      final hit = kuteHitTestDrawings(movable, geom, pos,
          tolerance: mouse ? _kMouseLineTolerance : 12);
      if (hit == null && _onAxisStrip(pos, geom.width)) {
        // The price axis (the left strip, or the tag column with the
        // scale's labels): a vertical drag scales it by hand and turns
        // autoscale off.
        final start = _shownDomain ??
            (
              lo: geom.loP,
              hi: geom.loP + geom.rangeP,
              log: geom is KuteLogDrawingGeometry
            );
        setState(() {
          _resetDrawingInteraction();
          _axisDragging = true;
          _axisStartY = pos.dy;
          _axisStartDomain = start;
        });
        return;
      }
      if (hit == null) {
        // Empty chart under the finger: scroll the viewport. The frozen
        // tape and geometry of the drag are released so the chart moves
        // with the finger.
        setState(() {
          _resetDrawingInteraction();
          _panningView = true;
          _panStartX = pos.dx;
          _panStartOffset = _viewEndOffset;
          _panBars = math.min(_effectiveViewBars ?? widget.candles.length,
              widget.candles.length);
        });
        return;
      }
      selected = widget.drawings.firstWhere((drawing) => drawing.id == hit);
      handle = kuteHitTestHandle(selected, geom, pos,
          tolerance: mouse ? _kMouseHandleTolerance : 28);
    }
    if (selected == null) return;
    final drawing = selected;
    setState(() {
      _edited = drawing;
      _draggedOriginal = drawing;
      _dragPointIndex = handle ?? -1;
      _draggingBody = handle == null;
      _handleOffset = handle == null
          ? Offset.zero
          : geom.offsetFor(drawing.points[handle]) - pos;
      // Moving one point: the loupe follows it. Moving the whole
      // drawing needs none.
      _loupeAt = handle == null ? null : geom.offsetFor(drawing.points[handle]);
    });
    if (drawing.id != widget.selectedDrawingId) {
      widget.onDrawingSelected?.call(drawing.id);
    }
  }

  void _onDrawPanUpdate(DragUpdateDetails d, Size size) {
    if (_axisDragging) {
      _onAxisDrag(d.localPosition.dy, size);
      return;
    }
    if (_panningView) {
      _onViewPanUpdate(d.localPosition.dx, size.width);
      return;
    }
    final geom = _dragGeometry;
    if (geom == null) return;
    if (_placement?.dragging == true) {
      final point = _pointAt(geom, d.localPosition);
      setState(() {
        _placement!.dragUpdate(point);
        _loupeAt = geom.offsetFor(point);
      });
    } else if (_edited != null && _draggingBody) {
      var delta = d.localPosition - _dragStartPosition!;
      final offsets = [
        for (final point in _draggedOriginal!.points) geom.offsetFor(point),
      ];
      if (offsets.isEmpty) return;
      final left = offsets.map((p) => p.dx).reduce(math.min);
      final right = offsets.map((p) => p.dx).reduce(math.max);
      final top = offsets.map((p) => p.dy).reduce(math.min);
      final bottom = offsets.map((p) => p.dy).reduce(math.max);
      // Keep a visible shape intact at the plot edge; clamping each anchor
      // separately would squash the shape as the finger moves past the edge.
      delta = Offset(
        left >= 0 && right <= geom.width
            ? delta.dx.clamp(-left, geom.width - right)
            : delta.dx,
        top >= 0 && bottom <= geom.priceH
            ? delta.dy.clamp(-top, geom.priceH - bottom)
            : delta.dy,
      );
      setState(
        () => _edited = _draggedOriginal!.copyWith(
          points: [
            for (final offset in offsets)
              ChartDrawingPoint(
                timeMs: geom.timeForX(offset.dx + delta.dx),
                price: geom.priceForY(offset.dy + delta.dy),
              ),
          ],
        ),
      );
    } else if (_edited != null && _dragPointIndex >= 0) {
      final point = _pointAt(geom, d.localPosition + _handleOffset);
      setState(() {
        _edited = _edited!.withPoint(_dragPointIndex, point);
        _loupeAt = geom.offsetFor(point);
      });
    }
  }

  void _onDrawPanEnd(Size size) {
    if (_axisDragging) {
      setState(() {
        _axisDragging = false;
        _axisStartDomain = null;
      });
      return;
    }
    if (_panningView) {
      _panningView = false;
      return;
    }
    final placement = _placement;
    final edited = _edited;
    final geom = _dragGeometry;
    if (placement != null && placement.dragging) {
      // The lift places the anchor the finger carried (or, on the anchor
      // before it, nothing); the last one lands the drawing.
      final done = geom == null
          ? null
          : placement.dragEnd(distance: _pixelsOn(geom));
      _cancelDrawingGesture();
      setState(_notifyPlacement);
      if (done != null) {
        HapticFeedback.selectionClick();
        widget.onDrawingPlaced?.call(done);
      }
      return;
    }
    _cancelDrawingGesture();
    if (edited != null && edited.isValid) {
      widget.onDrawingUpdated?.call(edited);
    }
  }

  @override
  void didUpdateWidget(covariant HlCandlestickChart old) {
    super.didUpdateWidget(old);
    if (widget.marketKey != old.marketKey) {
      _resetDrawingInteraction();
      _clearPlacement(deferNotify: true);
      _fillTipTimer?.cancel();
      _fillTipTimer = null;
      _fillTip = const {};
      _touchIndex = null;
      _geomTimes = null;
      _geomTimesSource = null;
      _indKey = null;
      _pendingMorphFrom = null;
      _morphFromRs = null;
      _morphToRs = null;
      _morphTargetRaw = null;
      _morph.value = 1;
      _sliceKey = null;
      _resetScale(jump: true);
      _resetViewport();
      return;
    }
    if (widget.logScale != old.logScale) _resetScale(jump: true);
    if (widget.drawingMode != old.drawingMode && !widget.drawingMode) {
      _setContextMenuOff(false);
      _cursor = MouseCursor.defer;
      // Leaving editing mode keeps the view the user panned to.
      _pointers.clear();
      _pinching = false;
      _panningView = false;
    }
    if (widget.morphKey != old.morphKey) {
      // Another interval opens on its newest bars; a style change keeps
      // the view, like TradingView.
      _resetViewport();
    } else if (_viewEndOffset > 0 &&
        !identical(widget.candles, old.candles) &&
        old.candles.isNotEmpty &&
        widget.candles.isNotEmpty) {
      // Scrolled back in time: new live bars must not drag the view
      // along, so the offset from the newest bar grows with them.
      final oldLast = old.candles.last.openTime.millisecondsSinceEpoch;
      var added = 0;
      for (var i = widget.candles.length - 1;
          i >= 0 &&
              widget.candles[i].openTime.millisecondsSinceEpoch > oldLast;
          i--) {
        added++;
      }
      if (added > 0 && added < widget.candles.length) {
        _viewEndOffset += added;
      }
    }
    if (_touchIndex != null && _touchIndex! >= _tape.length) {
      _touchIndex = null;
    }
    if (widget.drawingMode != old.drawingMode ||
        widget.armedTool != old.armedTool ||
        widget.morphKey != old.morphKey ||
        _asLine != _isLine(old) ||
        widget.style != old.style ||
        widget.logScale != old.logScale ||
        // The plotted volume on both sides: at the desk the plot has none
        // while showVolume is on, and comparing it with the old widget's
        // raw showVolume read every live tick as a change and dropped the
        // drawing in hand (a mouse could never finish one there).
        _plotVolume != _plotsVolume(old) ||
        widget.magnet != old.magnet ||
        widget.height != old.height) {
      _touchIndex = null;
      _resetDrawingInteraction();
      _clearPlacement(deferNotify: true);
    }
    if (widget.drawingMode) {
      _pendingMorphFrom = null;
      _morph.value = 1;
      return;
    }
    // Toggling line ⇄ candles mid-morph: finish the morph immediately —
    // the candle painter has no morph representation.
    if (_asLine != _isLine(old) && _morphActive) {
      _morph.value = 1.0;
    }
    // Arm the timeframe morph with the outgoing window's shape. The new
    // window's data may still be loading (the host keeps the old candles
    // up meanwhile) — the tween starts when fresh candles actually land.
    // Only a chart showing its whole tape morphs: the tween runs over the
    // full series, which a zoomed or panned view does not show.
    if (widget.morphKey != null &&
        widget.morphKey != old.morphKey &&
        _effectiveViewBars == null &&
        old.candles.length >= 2) {
      _pendingMorphFrom = [for (final k in old.candles) k.close];
    }
    if (!identical(widget.candles, old.candles) && widget.candles.length >= 2) {
      final closes = [for (final k in widget.candles) k.close];
      if (_pendingMorphFrom != null) {
        if (_asLine &&
            !_reduceMotion &&
            !kuteSameSeries(_pendingMorphFrom!, closes)) {
          final n = kuteMorphSampleCount(
            _pendingMorphFrom!.length,
            closes.length,
          );
          _morphFromRs = kuteResampleSeries(_pendingMorphFrom!, n);
          _morphToRs = kuteResampleSeries(closes, n);
          _morphTargetRaw = closes;
          _morph.forward(from: 0);
        }
        _pendingMorphFrom = null;
      } else if (_morphActive &&
          _morphTargetRaw != null &&
          !kuteSameSeries(_morphTargetRaw!, closes)) {
        // Live tick mid-morph: retarget the tween instead of fighting it.
        _morphToRs = kuteResampleSeries(closes, _morphToRs!.length);
        _morphTargetRaw = closes;
      }
    }
  }

  /// Indicators are computed over the WHOLE loaded tape (so a panned
  /// view never restarts their warm-up at its left edge) and then sliced
  /// to the bars on screen; the slices are what every layer paints and
  /// what the panes autoscale to. Volume profile is the bars on screen's.
  void _syncIndicators(List<HyperliquidCandle> visible) {
    _syncFullIndicators(_styledFull);
    // A frozen gesture keeps the slices it started with, in step with
    // its frozen candles.
    if (_drawingCandles != null) return;
    _sliceIndicators(visible, _tapeStart);
    _askForWarmup();
    _askForFunding(visible);
  }

  /// (Re)build the series for the active indicators over [candles] (the
  /// full tape). A no-op unless the tape, the set or the settings changed.
  void _syncFullIndicators(List<HyperliquidCandle> candles) {
    final key = (
      candles,
      widget.indicators,
      widget.indicatorParams,
      widget.dailyCandles,
      widget.funding?.points,
    );
    if (key == _indKey) return;
    _indKey = key;
    _indFull = widget.indicators.isEmpty
        ? HlIndicatorFrame.empty
        : _indComputer.compute(
            candles,
            widget.indicators,
            widget.indicatorParams,
            up: AppColors.marketUp,
            down: AppColors.marketDown,
            daily: widget.dailyCandles,
            funding: widget.funding?.points,
          );
    _indStamp++;
  }

  /// Cut the full-tape series down to bars [start, start +
  /// visible.length). Rebuilt only when the series or the window change.
  void _sliceIndicators(List<HyperliquidCandle> visible, int start) {
    final end = start + visible.length;
    final rows = _indFull.profileRows;
    final key = (_indStamp, start, end, rows != null ? visible : null);
    if (key == _sliceKey) return;
    _sliceKey = key;
    _indVis = _indFull.slice(start, end);
    _visOverlays = _indVis.overlays(kHlIndicatorStroke);
    _visBand = _indVis.band;
    _visCloud = _indVis.cloud;
    _visLevelLabels = _indVis.levelLabels;
    final extent = _indVis.priceExtent;
    _visIndLo = extent.lo;
    _visIndLoPositive = extent.loPositive;
    _visIndHi = extent.hi;
    _visIndTitles = [for (final p in _indVis.price) p.title].join('|');
    if (rows == null) {
      _visProfile = null;
    } else {
      // The real bars' volume at their real prices, whatever the style.
      final real = widget.candles;
      final bars = identical(_styledFull, real)
          ? visible
          : real.sublist(math.min(start, real.length),
              math.min(end, real.length));
      _visProfile = hlVolumeProfile(bars, rows: rows);
    }
  }

  /// The Funding pane reads its history back to the first bar on screen.
  /// Asked again once an hour (a new settlement), on the next rebuild.
  Object? _fundingAsked;
  void _askForFunding(List<HyperliquidCandle> visible) {
    final ask = widget.onFundingWanted;
    if (ask == null || visible.isEmpty) return;
    if (!_indVis.panes.any((p) => p.key == kHlFundingKey)) return;
    final from = visible.first.openTime.millisecondsSinceEpoch;
    final asked = (from, DateTime.now().millisecondsSinceEpoch ~/ 3600000);
    if (asked == _fundingAsked) return;
    _fundingAsked = asked;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ask(from);
    });
  }

  /// A long indicator (SMA 200, MACD) needs bars before the first one on
  /// screen; ask the host for older ones until it has them, a few times
  /// per tape length at most (the venue may have nothing older).
  void _askForWarmup() {
    final want = _indFull.warmup;
    if (want <= 0 || _tapeStart >= want) return;
    if (widget.onMoreHistoryWanted == null) return;
    final len = widget.candles.length;
    if (len != _warmupAskedLen) {
      _warmupAskedLen = len;
      _warmupAsks = 0;
    }
    final now = DateTime.now();
    if (_warmupAsks >= 3 ||
        now.difference(_warmupAskedAt) < const Duration(seconds: 2)) {
      return;
    }
    _warmupAsks++;
    _warmupAskedAt = now;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _requestMoreHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final candles = _drawingCandles ?? _tape;
    _reduceMotion = MediaQuery.of(context).disableAnimations;
    _syncIndicators(candles);

    if (candles.isEmpty) {
      if (_pulse.isAnimating) _pulse.stop();
      return SizedBox(
        height: (widget.height + 34).h,
        child: Center(
          child: Text(
            context.l10n.chartNoData,
            style: TextStyle(color: c.textTertiary, fontSize: 13.sp),
          ),
        ),
      );
    }

    final ti = _touchIndex;
    final scrubbing = ti != null && ti >= 0 && ti < candles.length;

    // Price scale target for the bars on screen. The painted domain
    // glides to it (180ms) so pans, pinches and new highs never jump;
    // a manual drag, a frozen gesture or Reduce Motion apply it at once.
    final scaleTarget = _scaleTarget(candles);
    final scaleInstant =
        _reduceMotion || _axisDragging || _frozenDomain != null;

    final span = _visibleSpan(candles);
    if (span != _reportedSpan && _drawingCandles == null) {
      _reportedSpan = span;
      final report = widget.onVisibleSpanChanged;
      if (report != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _reportedSpan == span) report(span);
        });
      }
    }
    // The idle summary names the window: the host's range for a line
    // chart, the visible span for a candle chart.
    // A zoomed or panned view names its own span, not the range.
    final summaryLabel =
        (identical(candles, _styledFull) ? widget.timeframeLabel : null) ??
            _spanLabel(span);

    final first = candles.first.close;
    final last = candles.last.close;
    final changeUp = last >= first;
    final accent = changeUp ? AppColors.marketUp : AppColors.marketDown;
    final isDark = context.isDark;

    // The live-pulse loop is decorative and only meaningful behind the
    // line-mode endpoint dot — keep it off everywhere else.
    final wantPulse =
        widget.isLive && _asLine && _atLiveEdge && !_reduceMotion;
    if (wantPulse && !_pulse.isAnimating) {
      _pulse.repeat();
    } else if (!wantPulse && _pulse.isAnimating) {
      _pulse.stop();
    }

    // The scrub card is written here, never inside a paint pass: the
    // price, its change since the first bar on screen, the time and a
    // "You bought here" style hint when the bar holds one of the user's
    // own fills.
    KuteScrubCardData? scrubCard;
    if (scrubbing) {
      final close = candles[ti].close;
      final hint = _fillHintForIndex(candles, ti);
      final pct = ti == 0 || first <= 0 ? null : (close - first) / first * 100;
      scrubCard = KuteScrubCardData(
        value: formatHlPrice(close, decimalCap: widget.decimalCap),
        change: pct == null ? null : kuteSignedPercent(pct),
        changeSign: pct == null ? 0 : kutePercentDirection(pct),
        time: kuteChartCandleMoment(
            candles[ti].closeTime.toLocal(),
            candles[ti].closeTime.difference(candles[ti].openTime),
            kuteChartLocale(context)),
        details: [if (hint != null) hint],
      );
    }

    // ── Scrub / summary label row (with the LIVE dot) ─────────────────
    final summaryRow =
        SizedBox(
          height: 34.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // The scrubbed bar is written on the scrub card alone; the
              // row keeps the change over the window meanwhile.
              Expanded(
                child: (candles.length >= 2 && first > 0)
                        ? Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              // The Predictions chart's words for it,
                              // in the app's language.
                              summaryLabel == null
                                  ? formatHlPct((last - first) / first)
                                  : context.l10n.polyChartChangePast(
                                      formatHlPct((last - first) / first),
                                      summaryLabel.toLowerCase()),
                              style: TextStyle(
                                color: accent,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
              ),
              if (widget.isLive)
                Padding(
                  padding: EdgeInsets.only(top: 2.h),
                  child: const HlLiveDot(),
                ),
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showSummary && !widget.summaryBelow) ...[
          summaryRow,
          SizedBox(height: 4.h),
        ],

        // ── Chart ─────────────────────────────────────────────────────
        // AnimatedContainer so the Advanced-mode height expansion eases
        // (~250ms) instead of snapping; reduce-motion renders instantly.
        _plotBox(AnimatedContainer(
          duration: (_reduceMotion || widget.drawingMode)
              ? Duration.zero
              : const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          height: widget.fillHeight ? null : widget.height.h,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final chartSize = Size(w, constraints.maxHeight);
              // The tag column at the right: the data, the drawings and
              // every gesture's mapping end where it starts; the price
              // tags and the scale's labels sit in it.
              final gutter = _gutterFor(w);
              final plotW = hlPlotWidth(w, gutter);
              final plotSize = Size(plotW, constraints.maxHeight);
              final drawing = widget.drawingMode;
              final scrubAllowed = !drawing || widget.armedTool == null;
              // The editor's plot keys (Escape first drops what the
              // mouse holds); outside the editor it takes no focus.
              return Focus(
                focusNode: _plotFocus,
                canRequestFocus: drawing,
                onKeyEvent: _onPlotKey,
                child: Listener(
                // Flutter reports a canceled, already-accepted pan as onPanEnd.
                // Discard first at the raw pointer boundary so it cannot commit.
                onPointerCancel: (e) {
                  _onPointerUp(e.pointer);
                  if (drawing) _cancelDrawingGesture();
                },
                // Raw pointers feed the two-finger pinch; the gesture
                // detector below keeps every one-finger job.
                onPointerDown: _onPointerDown,
                onPointerMove: (e) => _onPointerMove(e, plotW),
                onPointerUp: (e) => _onPointerUp(e.pointer),
                // Mouse and trackpad (web, desktop): the wheel and a
                // pinch zoom; touch never sends these.
                onPointerSignal: (e) => _onPointerSignal(e, plotW),
                onPointerPanZoomStart: _onPanZoomStart,
                onPointerPanZoomUpdate: (e) => _onPanZoomUpdate(e, plotW),
                child: MouseRegion(
                  // Hovering a mouse shows the crosshair and the price;
                  // in the editor it also sets the cursor and previews
                  // the tool in hand.
                  cursor: _plotCursor,
                  onHover: !scrubAllowed && !drawing
                      ? null
                      : (e) => _onHover(e, plotSize, candles.length),
                  onExit: (_) => _onHoverExit(),
                  child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  dragStartBehavior: DragStartBehavior.down,
                  onPanDown: (d) {
                    if (_pinching) return;
                    // Shift-drag with a mouse: the quick measure.
                    if (_quickMeasureGesture) {
                      _onQuickMeasureDown(d.localPosition, plotSize);
                      return;
                    }
                    drawing
                        ? _onDrawPanDown(d, plotSize)
                        : _onTradePanDown(d, plotSize);
                  },
                  onTapUp: (d) {
                    if (_pinching) return;
                    if (_quickMeasuring) {
                      _endQuickMeasure();
                      return;
                    }
                    drawing
                        ? _onDrawTapUp(d, plotSize)
                        : _onTradeTapUp(d, plotSize);
                  },
                  onPanStart: (d) {
                    if (_pinching || _quickMeasuring) return;
                    drawing
                        ? _onDrawPanStart(d, plotSize)
                        : _onNormalPanStart(d, plotSize);
                  },
                  onPanUpdate: (d) {
                    if (_pinching) return;
                    if (_mouseDownAt != null) _mouseDragAt = d.localPosition;
                    if (_quickMeasuring) {
                      _onQuickMeasureUpdate(d.localPosition);
                      return;
                    }
                    drawing
                        ? _onDrawPanUpdate(d, plotSize)
                        : _onNormalPanUpdate(d, plotSize);
                  },
                  onPanEnd: (_) {
                    if (_pinching) return;
                    if (_quickMeasuring) {
                      _endQuickMeasure();
                      return;
                    }
                    // A mouse click that wobbled past the drag's 2 px
                    // slop: a click, as on a desktop.
                    if (drawing && _mouseClickWobble) {
                      _mouseWobbleAsTap(plotSize);
                      return;
                    }
                    drawing ? _onDrawPanEnd(plotSize) : _onNormalPanEnd();
                  },
                  onPanCancel: () {
                    if (_pinching) return;
                    if (_quickMeasuring) {
                      _endQuickMeasure();
                      return;
                    }
                    drawing ? _cancelDrawingGesture() : _onNormalPanEnd();
                  },
                  // Outside editing mode the crosshair is a long press
                  // (then slide), so a plain drag pans and two fingers
                  // zoom without fighting the scrub.
                  // In Advanced the same long press works while no tool
                  // is in hand (Cursor), and the finger's height sets the
                  // crosshair's price.
                  onLongPressStart: !scrubAllowed
                      ? null
                      : (d) {
                          if (_pinching) return;
                          HapticFeedback.selectionClick();
                          _touchY = d.localPosition.dy;
                          _scrubAt(d.localPosition.dx, plotW, candles.length);
                        },
                  onLongPressMoveUpdate: !scrubAllowed
                      ? null
                      : (d) {
                          if (_pinching) return;
                          final y = d.localPosition.dy;
                          if (drawing && y != _touchY) {
                            setState(() => _touchY = y);
                          }
                          _scrubAt(d.localPosition.dx, plotW, candles.length);
                        },
                  onLongPressEnd: !scrubAllowed
                      ? null
                      : (_) => setState(() {
                            _touchIndex = null;
                            _touchY = null;
                          }),
                  onLongPressCancel: !scrubAllowed
                      ? null
                      : () {
                          if (_touchIndex != null) {
                            setState(() {
                              _touchIndex = null;
                              _touchY = null;
                            });
                          }
                        },
                  // The pointer's kind and Shift, read before the gesture
                  // detector above hears the press (a child sees a pointer
                  // event first).
                  child: Listener(
                    behavior: HitTestBehavior.translucent,
                    onPointerDown: _onPlotPointerDown,
                  // The price domain glides to each new autoscale target
                  // (see scaleTarget above). Inside it, live-tick endpoint
                  // smoothing (line mode): the tween is keyed on the
                  // leading close, so each WS tick eases the endpoint to
                  // its new position over 250ms.
                  child: TweenAnimationBuilder<Offset>(
                    key: ValueKey((_scaleEpoch, scaleTarget.log)),
                    tween: Tween<Offset>(
                      begin: Offset(scaleTarget.lo, scaleTarget.hi),
                      end: Offset(scaleTarget.lo, scaleTarget.hi),
                    ),
                    duration: scaleInstant
                        ? Duration.zero
                        : const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    builder: (context, scaleValue, _) =>
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: last, end: last),
                    duration: (_reduceMotion || widget.drawingMode || !_asLine)
                        ? Duration.zero
                        : const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    builder: (context, lead, _) => AnimatedBuilder(
                      animation: _morph,
                      builder: (context, __) {
                        // The domain every layer of this frame maps
                        // through; gestures read it back.
                        final HlPriceDomain domain = (
                          lo: scaleValue.dx,
                          hi: scaleValue.dy,
                          log: scaleTarget.log,
                        );
                        _shownDomain = domain;
                        final morphing = _morphActive && _asLine;
                        final morphSeries = morphing
                            ? kuteLerpSeries(
                                _morphFromRs!,
                                _morphToRs!,
                                _morphCurve.value,
                              )
                            : null;
                        final leadingClose =
                            (_asLine && !morphing) ? lead : null;
                        // The price scale's levels: the labels in the tag
                        // column and, in Advanced, the price lines.
                        _HlPriceScalePainter scalePainter() =>
                            _HlPriceScalePainter(
                              // Advanced: a label every ~70 px (~56 at
                              // the desk, larger).
                              labelSpacing: _deskEditor
                                  ? 56
                                  : widget.drawingMode
                                      ? 70
                                      : null,
                              labelFontSize: widget.drawingMode
                                  ? _scaleLabelFontSize
                                  : null,
                              candles: candles,
                              renderAsLine: _asLine,
                              showVolume: _plotVolume,
                              logScale: widget.logScale,
                              leadingClose: leadingClose,
                              morphSeries: morphSeries,
                              decimalCap: widget.decimalCap,
                              labelColor: c.textTertiary,
                              domain: domain,
                              tagGutter: gutter,
                              lastValue: morphSeries != null &&
                                      morphSeries.isNotEmpty
                                  ? morphSeries.last
                                  : (_asLine
                                      ? (leadingClose ?? candles.last.close)
                                      : candles.last.close),
                            );
                        // Advanced with its price scale on: the scale's
                        // levels as hairlines across the plot.
                        final priceLinesShown =
                            widget.drawingMode && widget.priceScale;
                        return Stack(
                          children: [
                            // ── Price lines (Advanced, under the data).
                            if (priceLinesShown)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      key: const ValueKey(
                                          'hl-chart-price-lines-grid'),
                                      size: Size.infinite,
                                      painter: _HlPriceLinesPainter.of(
                                          scalePainter(),
                                          color: c.border),
                                    ),
                                  ),
                                ),
                              ),
                            Positioned.fill(
                              child: RepaintBoundary(
                                child: CustomPaint(
                                  painter: _HlCandlePainter(
                                    candles: candles,
                                    upColor: AppColors.marketUp,
                                    downColor: AppColors.marketDown,
                                    gridColor: c.border,
                                    labelBg:
                                        isDark ? Colors.black : Colors.white,
                                    labelFg: c.textPrimary,
                                    decimalCap: widget.decimalCap,
                                    showVolume: _plotVolume,
                                    renderAsLine: _asLine,
                                    fills: widget.fills,
                                    entryPx: widget.entryPx,
                                    entryIsLong: widget.entryIsLong,
                                    // The clean view: the entry and the
                                    // liquidation as captions.
                                    captions: _captionsFor(candles, c),
                                    captionHalo: c.background,
                                    leadingClose: leadingClose,
                                    morphSeries: morphSeries,
                                    overlays: _visOverlays,
                                    band: _visBand,
                                    cloud: _visCloud,
                                    levelLabels: _visLevelLabels,
                                    logScale: widget.logScale,
                                    style: widget.style,
                                    baselinePrice: widget.baselinePrice,
                                    domain: domain,
                                    tagGutter: gutter,
                                  ),
                                ),
                              ),
                            ),
                            // ── Volume profile: the rows in from the
                            // plot's right edge (not while a new interval
                            // morphs in).
                            if (_visProfile != null && morphSeries == null)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: plotW,
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      key: const ValueKey(
                                          'hl-chart-volume-profile'),
                                      painter: HlVolumeProfilePainter(
                                        profile: _visProfile!,
                                        lo: domain.lo,
                                        hi: domain.hi,
                                        log: domain.log,
                                        priceH: _hlPriceAreaHeight(
                                            chartSize.height,
                                            _plotVolume),
                                        plotW: plotW,
                                        up: AppColors.marketUp,
                                        down: AppColors.marketDown,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── Price scale (labels in the tag column).
                            // Always on in the reading view and in
                            // Advanced mode, where its Price scale switch
                            // (HlCandlestickChart.priceScale) can leave it
                            // out with the price lines; anywhere else it
                            // rides the crosshair's 120ms fade while the
                            // user scrubs. The shared price geometry
                            // never shifts.
                            if (!widget.drawingMode || widget.priceScale)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: AnimatedOpacity(
                                    opacity: (widget.drawingMode ||
                                            widget.cleanView ||
                                            scrubbing ||
                                            !_autoScale ||
                                            _axisDragging)
                                        ? 1.0
                                        : 0.0,
                                    duration: _reduceMotion
                                        ? Duration.zero
                                        : const Duration(milliseconds: 120),
                                    curve: Curves.easeOut,
                                    child: RepaintBoundary(
                                      child: CustomPaint(
                                        key: const ValueKey(
                                            'hl-chart-price-scale-labels'),
                                        size: Size.infinite,
                                        painter: scalePainter(),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── User drawings (trendlines/levels/rays/rects) —
                            // above the data, below the pulse + crosshair.
                            // Mounted only when there is something to show, so
                            // the common no-drawings case adds zero layers.
                            if (widget.drawings.isNotEmpty ||
                                widget.priceLines.isNotEmpty ||
                                _placement?.active == true ||
                                _placement?.ghost != null ||
                                _quickMeasure != null ||
                                _edited != null)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: plotW,
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      painter: KuteChartDrawingsPainter(
                                        // A mouse's one-point preview
                                        // paints whole (a draft of one
                                        // point is only its anchor).
                                        drawings: _placement?.ghost == null
                                            ? _paintedDrawings(c.textTertiary)
                                            : [
                                                ..._paintedDrawings(
                                                    c.textTertiary),
                                                _placement!.ghost!,
                                              ],
                                        draft:
                                            _quickMeasure ?? _placingPreview,
                                        selectedId: widget.drawingMode
                                            ? widget.selectedDrawingId
                                            : null,
                                        neutralColor: c.textSecondary,
                                        handleCore: isDark
                                            ? Colors.black
                                            : Colors.white,
                                        words: _drawingWords(context.l10n,
                                            candles.last.close),
                                        resolveGeometry: (size) =>
                                            _drawingGeometry(
                                          size,
                                          leadingClose: leadingClose,
                                          morphSeries: morphSeries,
                                        ),
                                        repaintKey: (
                                          candles.length,
                                          candles.first.openTime
                                              .millisecondsSinceEpoch,
                                          last,
                                          leadingClose,
                                          morphSeries != null,
                                          _asLine,
                                          _plotVolume,
                                          widget.logScale,
                                          isDark,
                                          domain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── The horizontal drawings' prices, in the tag
                            // column, in the live price's pill.
                            if (gutter > 0 &&
                                (widget.priceLines.isNotEmpty ||
                                    widget.drawings
                                        .any(kuteDrawingHasPriceTag)))
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      painter: KuteDrawingPriceTagsPainter(
                                        drawings:
                                            _paintedDrawings(c.textTertiary),
                                        tagColumn: gutter,
                                        tagLead: kPolyTagLead,
                                        neutralColor: c.textSecondary,
                                        fontSize: 10.5.sp,
                                        padH: 5.w,
                                        padV: 2.5.h,
                                        formatPrice: (p) => formatHlPriceLike(
                                                p, candles.last.close,
                                                decimalCap: widget.decimalCap)
                                            .replaceFirst(r'$', ''),
                                        resolveGeometry: (size) =>
                                            _drawingGeometry(
                                          Size(hlPlotWidth(size.width, gutter),
                                              size.height),
                                          leadingClose: leadingClose,
                                          morphSeries: morphSeries,
                                        ),
                                        repaintKey: (
                                          candles.length,
                                          candles.first.openTime
                                              .millisecondsSinceEpoch,
                                          last,
                                          leadingClose,
                                          morphSeries != null,
                                          _asLine,
                                          _plotVolume,
                                          widget.logScale,
                                          domain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── The price lines' bells, at the lines' left ends.
                            if (widget.priceLines.isNotEmpty)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: plotW,
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      painter: HlPriceLineBellsPainter(
                                        lines: widget.priceLines,
                                        color: c.textSecondary,
                                        reachedColor: c.textTertiary,
                                        halo: c.background,
                                        resolveGeometry: (size) =>
                                            _drawingGeometry(
                                          size,
                                          leadingClose: leadingClose,
                                          morphSeries: morphSeries,
                                        ),
                                        repaintKey: (
                                          candles.length,
                                          last,
                                          leadingClose,
                                          morphSeries != null,
                                          _plotVolume,
                                          widget.logScale,
                                          domain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── Position + working orders: tagged price
                            // lines, above drawings, below the crosshair.
                            if (_taggedLines.isNotEmpty ||
                                _tradeDrag != null)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      painter: KuteChartTradeLinesPainter(
                                        // Tags in the tag column, past
                                        // the end of the data.
                                        tagColumn: gutter,
                                        tagLead: kPolyTagLead,
                                        lines: _taggedLines,
                                        dragging: _tradeDrag,
                                        hits: _tradeHits,
                                        palette: ChartTradeLinePalette(
                                          up: AppColors.marketUp,
                                          down: AppColors.marketDown,
                                          warning: AppColors.warning,
                                          neutral: c.textSecondary,
                                          tagBackground: isDark
                                              ? Colors.black
                                              : Colors.white,
                                          tagText: isDark
                                              ? Colors.black
                                              : Colors.white,
                                        ),
                                        // One format for every tag: the
                                        // decimals of the price now.
                                        formatPrice: (p) => formatHlPriceLike(
                                            p, candles.last.close,
                                            decimalCap: widget.decimalCap),
                                        resolveGeometry: (size) =>
                                            _tradeDragGeom ??
                                            _drawingGeometry(
                                              Size(
                                                  hlPlotWidth(
                                                      size.width, gutter),
                                                  size.height),
                                              leadingClose: leadingClose,
                                              morphSeries: morphSeries,
                                            ),
                                        latestTags: (size, geom) =>
                                            _latestTags(geom, candles,
                                                leadingClose, morphSeries),
                                        repaintKey: (
                                          candles.length,
                                          candles.first.openTime
                                              .millisecondsSinceEpoch,
                                          last,
                                          leadingClose,
                                          morphSeries != null,
                                          _asLine,
                                          _plotVolume,
                                          widget.logScale,
                                          isDark,
                                          domain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── Market signals (off unless the host hands
                            // some in): quiet levels with their tags in the
                            // tag column, date lines and rings, above the
                            // trade lines. The dates' names and the caption
                            // are the band's, under the plot.
                            if (!widget.signals.isEmpty)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      painter: KuteChartSignalsPainter(
                                        signals: widget.signals,
                                        hits: _signalHits,
                                        tagColumn: gutter,
                                        tagLead: kPolyTagLead,
                                        // The latest price's tag and the
                                        // trade lines' (painted just
                                        // before) keep their places.
                                        fixedTags: (size, geom) => [
                                          for (final t in _latestTags(
                                              geom,
                                              candles,
                                              leadingClose,
                                              morphSeries))
                                            (top: t.top, height: t.height),
                                          if (_taggedLines.isNotEmpty)
                                            for (final h in _tradeHits)
                                              (
                                                top: h.rect.top,
                                                height: h.rect.height,
                                              ),
                                        ],
                                        palette: ChartSignalPalette(
                                          neutral: c.textSecondary,
                                          up: AppColors.marketUp,
                                          down: AppColors.marketDown,
                                          tagBackground: isDark
                                              ? Colors.black
                                              : Colors.white,
                                        ),
                                        resolveGeometry: (size) =>
                                            _drawingGeometry(
                                          Size(hlPlotWidth(size.width, gutter),
                                              size.height),
                                          leadingClose: leadingClose,
                                          morphSeries: morphSeries,
                                        ),
                                        repaintKey: (
                                          candles.length,
                                          candles.first.openTime
                                              .millisecondsSinceEpoch,
                                          last,
                                          leadingClose,
                                          morphSeries != null,
                                          _asLine,
                                          _plotVolume,
                                          widget.logScale,
                                          isDark,
                                          domain,
                                          _taggedLines,
                                          _tradeDrag,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            // ── Fill-marker tooltip: the tapped fill(s)
                            // as a clamped card anchored to the marker,
                            // above the trade lines and below the
                            // crosshair. Mounted only while one is open.
                            // It spans the tag column too, so the card can
                            // grow to the chart's full width before a line
                            // wraps.
                            if (_fillTip.isNotEmpty && morphSeries == null)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: w,
                                child: IgnorePointer(
                                  child: RepaintBoundary(
                                    child: CustomPaint(
                                      size: Size.infinite,
                                      painter: HlFillTooltipPainter(
                                        entries: _fillTipEntries(c),
                                        resolve: (size) => (
                                          // Markers live on the plot,
                                          // which ends where the tag
                                          // column starts.
                                          markers: [
                                            for (final m in _fillMarkers(
                                                Size(plotW, size.height),
                                                candles))
                                              if (_fillTip.contains(
                                                  hlFillIdentity(m.fill)))
                                                m
                                          ],
                                          plotBottom: _hlPriceGeometry(
                                            candles: candles,
                                            renderAsLine: _asLine,
                                            showVolume: _plotVolume,
                                            height: size.height,
                                            logScale: widget.logScale,
                                          ).priceH,
                                        ),
                                        isDark: isDark,
                                        textScaler:
                                            MediaQuery.textScalerOf(context),
                                        // A raised card: one step above
                                        // the chart in dark, white in light.
                                        surface: isDark
                                            ? c.surfaceLight
                                            : Colors.white,
                                        dividerColor: c.border,
                                        repaintKey: (
                                          _fillTip,
                                          candles.length,
                                          candles.first.openTime
                                              .millisecondsSinceEpoch,
                                          last,
                                          _asLine,
                                          _plotVolume,
                                          widget.logScale,
                                          isDark,
                                          domain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            if (_asLine && widget.isLive && _atLiveEdge)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: plotW,
                                child: RepaintBoundary(
                                  child: CustomPaint(
                                    willChange: true,
                                    painter: KutePulseDecorPainter(
                                      pulse: _pulse,
                                      dataSets: [
                                        morphSeries ??
                                            [
                                              candles.first.close,
                                              leadingClose ?? last,
                                            ],
                                      ],
                                      colors: [accent],
                                      visible: !scrubbing,
                                      resolve: (size) => _pulsePoints(
                                        size,
                                        candles,
                                        accent,
                                        leadingClose,
                                        morphSeries,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 0,
                              width: plotW,
                              child: KuteChartCrosshair(
                                resolve: !scrubbing
                                    ? null
                                    : (size) => _crosshairData(
                                          size,
                                          candles,
                                          ti,
                                          // Advanced: the axis pills say
                                          // it (below), TradingView style.
                                          widget.drawingMode
                                              ? null
                                              : scrubCard,
                                        ),
                                repaintKey: (
                                  ti,
                                  candles.length,
                                  candles.first.openTime.millisecondsSinceEpoch,
                                  last,
                                  _asLine,
                                  widget.logScale,
                                  isDark,
                                  domain,
                                ),
                                isDark: isDark,
                                hairlineColor: widget.drawingMode
                                    ? c.textTertiary
                                    : c.border,
                              ),
                            ),
                            // ── Advanced crosshair: a hairline at the
                            // finger's height, its price in a filled pill
                            // on the right edge and the bar's time in one
                            // on the bottom edge.
                            if (widget.drawingMode &&
                                scrubbing &&
                                _touchY != null)
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: CustomPaint(
                                    key: const ValueKey(
                                        'hl-chart-crosshair-pills'),
                                    painter: _HlCrosshairPillsPainter(
                                      x: (ti + 0.5) * plotW / candles.length,
                                      y: _touchY!,
                                      plotW: plotW,
                                      priceH: _hlPriceAreaHeight(
                                          chartSize.height, _plotVolume),
                                      price: (y) {
                                        final g = _drawingGeometry(
                                          Size(plotW, chartSize.height),
                                          leadingClose: leadingClose,
                                          morphSeries: morphSeries,
                                        );
                                        return g == null
                                            ? ''
                                            : formatHlTagPrice(g.priceForY(y),
                                                decimalCap: widget.decimalCap);
                                      },
                                      time: kuteChartCandleMoment(
                                          candles[ti].openTime.toLocal(),
                                          candles[ti]
                                              .closeTime
                                              .difference(candles[ti].openTime),
                                          kuteChartLocale(context)),
                                      fill: c.textPrimary,
                                      text: c.background,
                                      hairline: c.textTertiary,
                                      fontSize: 11.sp,
                                    ),
                                  ),
                                ),
                              ),
                            // ── Advanced: the legend at the plot's top
                            // left: the bar under the crosshair (else the
                            // newest) and the price indicators' values.
                            if (widget.drawingMode)
                              Positioned(
                                left: 4 + widget.legendLeftInset,
                                top: 4,
                                width: math.max(
                                    0.0, plotW - 8 - widget.legendLeftInset),
                                child: IgnorePointer(
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: HlChartLegend(
                                      candles: candles,
                                      index: scrubbing ? ti : null,
                                      price: _indVis.price,
                                      profile: _visProfile,
                                      profileTitle: hlIndTitle('vp',
                                          hlIndParams('vp',
                                              widget.indicatorParams)),
                                      formatPrice: (v) => formatHlTagPrice(v,
                                          decimalCap: widget.decimalCap),
                                    ),
                                  ),
                                ),
                              ),
                            // ── Auto: the scale was set by hand; one tap
                            // (or a double tap on the plot) fits the
                            // visible bars again.
                            if (!_autoScale)
                              Positioned(
                                left: 4,
                                top: math.max(
                                  0.0,
                                  _hlPriceAreaHeight(chartSize.height,
                                          _plotVolume) -
                                      30,
                                ),
                                child: HlAutoScalePill(
                                  onTap: _restoreAutoScale,
                                  background: isDark
                                      ? Colors.black.withValues(alpha: 0.85)
                                      : Colors.white.withValues(alpha: 0.9),
                                  border: c.border,
                                  text: c.textPrimary,
                                ),
                              ),
                            // ── Drawing: the loupe over the finger while
                            // a point is placed or moved, and the
                            // selected drawing's floating toolbar.
                            // A finger's magnifier: a mouse pointer covers
                            // nothing, so it has none.
                            if (widget.drawingMode &&
                                _loupeAt != null &&
                                !_mouseDown &&
                                _downKind != PointerDeviceKind.trackpad)
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: plotW,
                                child: IgnorePointer(
                                  child: HlDrawingLoupe(
                                    point: _loupeAt!,
                                    plot: Size(
                                        plotW,
                                        _hlPriceAreaHeight(chartSize.height,
                                            _plotVolume)),
                                  ),
                                ),
                              ),
                            ..._drawingToolbar(plotW, chartSize.height,
                                leadingClose, morphSeries),
                          ],
                        );
                      },
                    ),
                  ),
                  ),
                  ),
                ),
                ),
              ),
              );
            },
          ),
        )),
        // Editing shows where on the calendar the window sits: a few
        // dates under the plot at the bars they belong to, in a form
        // that suits the window's span.
        // The signals' dates and caption, under the plot, off the data.
        if (kuteSignalBandRows(widget.signals) > 0)
          _signalBand(c, isDark, candles),
        if (widget.drawingMode && candles.isNotEmpty && !_deskEditor)
          _dateAxis(c, candles),
        // At the desk the volume is a pane of its own.
        if (_deskEditor && widget.showVolume) _volumePane(c, candles),
        // The oscillators, one pane each, in the order switched on.
        for (final pane in _indVis.panes)
          if (pane.key == kHlFundingKey && widget.funding != null)
            HlFundingPane(
              series: pane,
              feed: widget.funding!,
              touchIndex: _touchIndex,
              gutterFor: _gutterFor,
              barMinutes: hlBarMinutes(candles),
              hairlineColor: widget.drawingMode ? c.textTertiary : c.border,
            )
          else
          _pane(
            c,
            pane.title,
            (gutter) => _HlPanePainter(
              series: [for (final l in pane.lines) (l.values, l.color)],
              histogram: pane.histogram,
              histogramUp: AppColors.marketUp,
              histogramDown: AppColors.marketDown,
              levels: pane.levels,
              fixedRange: pane.range,
              selectedIndex: _touchIndex,
              labelColor: c.textTertiary,
              hairlineColor: widget.drawingMode ? c.textTertiary : c.border,
              gutter: gutter,
            ),
          ),
        // At the desk the dates run under every pane, as on TradingView.
        if (_deskEditor && candles.isNotEmpty) _dateAxis(c, candles),
        if (widget.footer != null) widget.footer!,
        if (widget.showSummary && widget.summaryBelow) ...[
          SizedBox(height: 8.h),
          summaryRow,
        ],
      ],
    );
  }

  /// Time on screen: first visible bar's open to the last bar's close.
  static Duration _visibleSpan(List<HyperliquidCandle> candles) {
    if (candles.isEmpty) return Duration.zero;
    final lastK = candles.last;
    var bucket = lastK.closeTime.difference(lastK.openTime);
    if (bucket <= Duration.zero && candles.length >= 2) {
      bucket = lastK.openTime.difference(candles[candles.length - 2].openTime);
    }
    if (bucket < Duration.zero) bucket = Duration.zero;
    return lastK.openTime.difference(candles.first.openTime) + bucket;
  }

  /// Compact span name for the summary ("past 3d"); null under a minute.
  static String? _spanLabel(Duration span) {
    final minutes = span.inMinutes;
    if (minutes < 1) return null;
    if (minutes < 120) return '${minutes}m';
    final hours = span.inHours;
    if (hours < 48) return '${hours}h';
    final days = span.inDays;
    if (days < 60) return '${days}d';
    if (days < 730) return '${(days / 30.4).round()}mo';
    return '${(days / 365).round()}y';
  }

  /// The plot, flexed to the remaining height when [HlCandlestickChart.fillHeight].
  Widget _plotBox(Widget plot) =>
      widget.fillHeight ? Expanded(child: plot) : plot;

  // ── clean view ───────────────────────────────────────────────────
  List<ChartTradeLine>? _taggedSource;
  List<ChartTradeLine> _tagged = const [];

  /// The trade lines drawn with a tag: all of them, or on the clean view
  /// ([HlCandlestickChart.cleanView]) the working orders alone (the
  /// entry and the liquidation are the data painter's captions). Kept
  /// per source list, so the painter's identity check holds across live
  /// ticks.
  List<ChartTradeLine> get _taggedLines {
    if (!widget.cleanView) return widget.tradeLines;
    if (identical(widget.tradeLines, _taggedSource)) return _tagged;
    _taggedSource = widget.tradeLines;
    return _tagged = [
      for (final l in widget.tradeLines)
        if (l.kind != ChartTradeLineKind.entry &&
            l.kind != ChartTradeLineKind.liquidation)
          l,
    ];
  }

  /// The position's entry price on the position view, else null.
  double? get _positionEntry {
    if (!widget.positionView) return null;
    for (final l in widget.tradeLines) {
      if (l.kind == ChartTradeLineKind.entry && l.price > 0) return l.price;
    }
    return null;
  }

  /// The clean view's captioned lines: the entry ("Your entry $64,000",
  /// on a dashed line in the side's colour) and, off the position
  /// screen, the liquidation ("Liquidation $58,000", in the warning
  /// colour), each written in the tags' price format.
  List<_HlChartCaption> _captionsFor(
      List<HyperliquidCandle> candles, AppColorsExtension c) {
    if (!widget.cleanView || candles.isEmpty) return const [];
    String px(double v) => formatHlPriceLike(v, candles.last.close,
        decimalCap: widget.decimalCap);
    return [
      for (final l in widget.tradeLines)
        if (l.price > 0 && l.kind == ChartTradeLineKind.entry)
          (
            price: l.price,
            text: context.l10n.hlChartYourEntry(px(l.price)),
            textColor: c.textSecondary,
            lineColor: (l.isBuy ? AppColors.marketUp : AppColors.marketDown)
                .withValues(alpha: 0.45),
          )
        else if (l.price > 0 &&
            l.kind == ChartTradeLineKind.liquidation &&
            !widget.positionView)
          (
            price: l.price,
            text: context.l10n.hlChartLiquidationCaption(px(l.price)),
            textColor: AppColors.warning,
            lineColor: AppColors.warning.withValues(alpha: 0.55),
          ),
    ];
  }

  // ── tag column ───────────────────────────────────────────────────
  /// The lowest low and highest high of the loaded tape, kept per tape.
  List<HyperliquidCandle>? _rangeSource;
  ({double lo, double hi}) _range = (lo: 0, hi: 0);

  /// The tag column's width and the inputs it was worked out for: kept
  /// while they hold, so it never jumps as the price ticks or the chart
  /// pans (see [hlPriceTagTemplate]).
  Object? _gutterKey;
  double _gutter = 0;

  /// The tag column a chart [width] wide keeps at its right
  /// ([hlChartTagGutter]): the price tags, the trade lines' tags and the
  /// price scale's labels sit in it, and the data ends where it starts.
  double _gutterFor(double width) {
    final tape = _styledFull;
    if (!identical(_rangeSource, tape)) {
      _rangeSource = tape;
      var lo = double.infinity, hi = double.negativeInfinity;
      for (final k in tape) {
        if (k.low > 0 && k.low < lo) lo = k.low;
        if (k.high > hi) hi = k.high;
        if (k.close > hi) hi = k.close;
      }
      _range = lo.isFinite && hi.isFinite ? (lo: lo, hi: hi) : (lo: 0, hi: 0);
    }
    final template = hlPriceTagTemplate(_range.lo, _range.hi,
        decimalCap: widget.decimalCap);
    final entryTag = (widget.entryPx ?? 0) > 0;
    final reference = tape.isEmpty ? 0.0 : tape.last.close;
    // Advanced: the scale's labels are held whole too (sized a tenth
    // past the tape's high, where an autoscaled axis can label), whether
    // or not they are shown, so switching them never moves the data.
    final scaleFont = widget.drawingMode ? _scaleLabelFontSize : null;
    final scaleTemplate = scaleFont == null
        ? null
        : hlPriceTagTemplate(_range.lo, _range.hi * 1.1,
            decimalCap: widget.decimalCap);
    final key = (
      width,
      template,
      widget.tradeLines,
      widget.signals.levels,
      entryTag,
      hlPriceDecimals(reference, decimalCap: widget.decimalCap),
      scaleTemplate,
      scaleFont,
    );
    if (key == _gutterKey) return _gutter;
    _gutterKey = key;
    final gutter = hlChartTagGutter(
      width: width,
      priceTemplate: template,
      entryTag: entryTag,
      tradeLines: widget.tradeLines,
      formatPrice: (p) =>
          formatHlPriceLike(p, reference, decimalCap: widget.decimalCap),
      signalLevels: widget.signals.levels,
    );
    return _gutter = scaleTemplate == null
        ? gutter
        : hlPriceScaleGutter(
            gutter: gutter,
            priceTemplate: scaleTemplate,
            fontSize: scaleFont!,
          );
  }

  /// The price scale's label size: 12 at the desk, the reading view's
  /// 11 sp elsewhere.
  double get _scaleLabelFontSize => _deskEditor ? 12 : 11.sp;

  /// Tag rects from the last signal band paint, for tap hit-testing.
  final List<ChartSignalHit> _bandHits = [];

  /// The band under the plot with the market signals' words
  /// ([KuteChartSignalBandPainter]): the names of the dates in view
  /// under their lines, the upcoming dates' tags (tappable) at its right
  /// end, and the caption. Mapped through the plot's own time scale.
  Widget _signalBand(
      AppColorsExtension c, bool isDark, List<HyperliquidCandle> candles) {
    return SizedBox(
      height: kuteSignalBandRows(widget.signals) * kuteSignalBandRowHeight,
      width: double.infinity,
      child: LayoutBuilder(builder: (context, constraints) {
        final w = constraints.maxWidth;
        final plotW = hlPlotWidth(w, _gutterFor(w));
        final geom = _drawingGeometry(Size(plotW, 100));
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTapUp: widget.onSignalTapped == null
              ? null
              : (d) {
                  final hit = kuteHitTestSignalTags(_bandHits, d.localPosition,
                      tolerance: 4);
                  if (hit == null) return;
                  HapticFeedback.selectionClick();
                  widget.onSignalTapped!(hit.id);
                },
          child: CustomPaint(
            painter: KuteChartSignalBandPainter(
              signals: widget.signals,
              palette: ChartSignalPalette(
                neutral: c.textSecondary,
                up: AppColors.marketUp,
                down: AppColors.marketDown,
                tagBackground: isDark ? Colors.black : Colors.white,
              ),
              xForTime: (t) => geom?.xForTime(t),
              plotWidth: plotW,
              hits: _bandHits,
              repaintKey: (
                candles.length,
                candles.isEmpty
                    ? 0
                    : candles.first.openTime.millisecondsSinceEpoch,
                candles.isEmpty
                    ? 0
                    : candles.last.openTime.millisecondsSinceEpoch,
                w,
              ),
            ),
          ),
        );
      }),
    );
  }

  /// A price-axis drag starts here: the left strip, or the tag column at
  /// the right of the plot, where the scale's labels are.
  bool _onAxisStrip(Offset pos, double plotWidth) =>
      pos.dx <= _axisStripWidth || pos.dx >= plotWidth;

  /// Dates under the plot for the visible window. Four labels at fixed
  /// fractions of the width, each naming the bar under it; a window
  /// under two days shows the clock time, with the day on the first
  /// label, and a longer window shows dates.
  Widget _dateAxis(AppColorsExtension c, List<HyperliquidCandle> candles) {
    // At the desk: larger dates, one about every 170 px of the plot.
    final desk = _deskEditor;
    final axisH = desk ? 24.0 : 16.h;
    if (candles.isEmpty) return SizedBox(height: axisH);
    final span = candles.last.openTime.difference(candles.first.openTime);
    final intraday = span < const Duration(days: 2);
    final multiYear = span > const Duration(days: 365);
    final style = TextStyle(
      color: c.textTertiary,
      fontSize: desk ? 12 : 10.sp,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final locale = kuteChartLocale(context);
    return LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth;
      // The bars end where the plot's tag column starts.
      final plotW = hlPlotWidth(w, _gutterFor(w));
      final n = candles.length;
      final labels = <Widget>[];
      // A label is 80.w wide; on a chart narrower than that the label
      // simply sits at the left edge (the upper bound can never go below
      // the lower one, which num.clamp throws on).
      final labelW = 80.w;
      final maxLeft = math.max(0.0, w - labelW);
      final count = desk ? (plotW / 170).floor().clamp(4, 14) : 4;
      final fractions = desk
          ? [for (var i = 0; i < count; i++) (i + 0.5) / count]
          : const [0.08, 0.36, 0.64, 0.92];
      // At the desk, more labels than days on screen: the date where the
      // day changes, the time of day between, never one date twice.
      final byDay = desk &&
          !intraday &&
          !multiYear &&
          span.inHours < 24 * fractions.length;
      DateTime? lastDay;
      for (final fraction in fractions) {
        final index = (fraction * n).floor().clamp(0, n - 1);
        final time = candles[index].openTime.toLocal();
        final day = DateTime(time.year, time.month, time.day);
        final newDay = day != lastDay;
        lastDay = day;
        final text = byDay
            ? (newDay
                ? DateFormat.MMMd(locale).format(time)
                : kuteChartClock(time, locale))
            : intraday
            ? (fraction == fractions.first
                ? kuteChartDayTime(time, locale)
                : kuteChartClock(time, locale))
            : multiYear
                ? DateFormat.yMMM(locale).format(time)
                : DateFormat.MMMd(locale).format(time);
        // Bar centre; the label is centred on it and kept on screen.
        final x = ((index + 0.5) * plotW / n).clamp(0.0, math.max(0.0, w));
        labels.add(Positioned(
          left: (x - labelW / 2).clamp(0.0, maxLeft),
          width: labelW,
          top: 0,
          child: Text(text, textAlign: TextAlign.center, style: style),
        ));
      }
      // The axes' corner, under the price column: the log switch.
      final onLog = widget.onLogScaleChanged;
      if (onLog != null && w - plotW > 24) {
        labels.add(Positioned(
          right: 0,
          top: -1,
          width: w - plotW,
          child: Center(
            child: HlLogScaleToggle(on: widget.logScale, onChanged: onLog),
          ),
        ));
      }
      return SizedBox(
        height: axisH,
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.only(top: desk ? 6 : 0),
          child: Stack(clipBehavior: Clip.none, children: labels),
        ),
      );
    });
  }

  /// One indicator pane under the chart: a caption and a small painter,
  /// given the plot's tag column so its bars line up with the plot's.
  /// A lower pane (RSI, MACD, ...): a hairline above it, then the plot
  /// with its name and the current value of each line at its top left
  /// (the scrubbed bar's while the crosshair is up).
  Widget _pane(AppColorsExtension c, String label,
      _HlPanePainter Function(double gutter) painter,
      {String? value, Color? valueColor}) {
    final series = painter(0).series;
    const tabular = [FontFeature.tabularFigures()];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        Container(
          key: const ValueKey('hl-chart-pane-hairline'),
          height: 0.5,
          color: c.border,
        ),
        SizedBox(
          height: _paneHeight(context),
          width: double.infinity,
          child: Stack(
            children: [
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, constraints) => CustomPaint(
                      painter: painter(_gutterFor(constraints.maxWidth))),
                ),
              ),
              Positioned(
                left: 0,
                top: 3,
                child: IgnorePointer(
                  // A soft halo: the line passes under the label, never
                  // through it.
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: c.background.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Text.rich(
                    TextSpan(children: [
                      TextSpan(
                        text: label,
                        style: TextStyle(color: c.textTertiary),
                      ),
                      if (value != null)
                        TextSpan(
                          text: '  $value',
                          style: TextStyle(
                            color: valueColor ?? c.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      for (final (values, color) in series)
                        if (_valueAt(values) case final v?)
                          TextSpan(
                            text: '  ${hlPaneValue(v)}',
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                    ]),
                    key: ValueKey('hl-chart-pane-label-$label'),
                    style: TextStyle(
                      fontSize: 11.sp,
                      height: 1.2,
                      fontFeatures: tabular,
                    ),
                  ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// [values] at the scrubbed bar, else its newest finite value.
  /// The volume as a pane of its own at the desk
  /// ([HlCandlestickChart.desk]): each bar's volume in its candle's
  /// colour, autoscaled to the bars on screen, aligned with the plot's
  /// bars; its name and the scrubbed (else the latest) bar's volume at
  /// its top left, as the indicator panes have theirs.
  Widget _volumePane(AppColorsExtension c, List<HyperliquidCandle> candles) {
    final volumes = [for (final k in candles) k.volume];
    final colors = [
      for (final k in candles)
        k.close >= k.open ? AppColors.marketUp : AppColors.marketDown,
    ];
    final ti = _touchIndex;
    final at = ti != null && ti >= 0 && ti < candles.length
        ? ti
        : candles.length - 1;
    return KeyedSubtree(
      key: const ValueKey('hl-chart-volume-pane'),
      child: _pane(
        c,
        context.l10n.chartVolume,
        (gutter) => _HlPanePainter(
          series: const [],
          histogram: volumes,
          histogramColors: colors,
          fixedRange: (0, double.infinity),
          selectedIndex: _touchIndex,
          labelColor: c.textTertiary,
          hairlineColor: c.textTertiary,
          gutter: gutter,
        ),
        value: at < 0 ? null : hlLegendVolume(candles[at].volume),
        valueColor: at < 0 ? null : colors[at],
      ),
    );
  }

  double? _valueAt(List<double> values) {
    final ti = _touchIndex;
    if (ti != null && ti >= 0 && ti < values.length) {
      final v = values[ti];
      return v.isFinite ? v : null;
    }
    for (var i = values.length - 1; i >= 0; i--) {
      if (values[i].isFinite) return values[i];
    }
    return null;
  }

  List<KutePulsePoint> _pulsePoints(
    Size size,
    List<HyperliquidCandle> candles,
    Color color,
    double? leadingClose,
    List<double>? morphSeries,
  ) {
    if (candles.isEmpty) return const [];
    final geom = _hlPriceGeometry(
      candles: candles,
      renderAsLine: true,
      showVolume: _plotVolume,
      height: size.height,
      logScale: widget.logScale,
      leadingClose: leadingClose,
      morphSeries: morphSeries,
      domain: _shownDomain,
    );
    final n = morphSeries?.length ?? candles.length;
    final slot = size.width / n;
    final v = morphSeries != null
        ? morphSeries.last
        : (leadingClose ?? candles.last.close);
    final y =
        geom.priceH * (1 - (_hlMapPrice(v, geom.log) - geom.loP) / geom.rangeP);
    return [KutePulsePoint(Offset((n - 0.5) * slot, y), color)];
  }

  /// "You bought/sold here" readout hint when the scrubbed bar's time
  /// bucket contains one of the user's own fills — the same bar the
  /// painter's binary search maps that fill's marker to. Cheap: one pass
  /// over the (small, rarely-changing) fills list, only while scrubbing.
  String? _fillHintForIndex(List<HyperliquidCandle> candles, int ti) {
    final fills = widget.fills;
    if (fills.isEmpty) return null;
    final n = candles.length;
    if (n < 2) return null;
    final openMs = candles[ti].openTime.millisecondsSinceEpoch;
    int endMs;
    if (ti < n - 1) {
      endMs = candles[ti + 1].openTime.millisecondsSinceEpoch;
    } else {
      var bucketMs = candles[ti].closeTime.millisecondsSinceEpoch - openMs;
      if (bucketMs <= 0) {
        bucketMs = openMs - candles[ti - 1].openTime.millisecondsSinceEpoch;
      }
      if (bucketMs <= 0) bucketMs = 1;
      endMs = openMs + bucketMs + 1;
    }
    // In the position's words: went long, went short, closed. A bar
    // mixing them, or a spot token, only says a trade happened here.
    String? caption;
    final l10n = context.l10n;
    for (final f in fills) {
      if (f.time < openMs || f.time >= endMs) continue;
      final e = hlFillEffect(f);
      final one = switch (e.kind) {
        HlFillKind.bought => l10n.hlChartYouBought,
        HlFillKind.sold => l10n.hlChartYouSold,
        HlFillKind.closed ||
        HlFillKind.reduced ||
        HlFillKind.liquidated =>
          l10n.hlChartYouClosedHere,
        HlFillKind.opened || HlFillKind.added || HlFillKind.flipped =>
          (e.long ?? f.isBuy)
              ? l10n.hlChartYouWentLong
              : l10n.hlChartYouWentShort,
      };
      if (caption != null && caption != one) return l10n.hlChartYouTraded;
      caption = one;
    }
    return caption;
  }

  /// The live price's tag as the data painter draws it (its line and its
  /// slot at the right edge): the trade tags keep off it.
  List<KuteLatestTag> _latestTags(
    KuteDrawingGeometry geom,
    List<HyperliquidCandle> candles,
    double? leadingClose,
    List<double>? morphSeries,
  ) {
    if (candles.isEmpty || widget.cleanView) return const [];
    final lastK = candles.last;
    final value = morphSeries != null && morphSeries.isNotEmpty
        ? morphSeries.last
        : (_asLine ? (leadingClose ?? lastK.close) : lastK.close);
    final y = geom.yForPrice(value);
    if (!y.isFinite) return const [];
    final ly = y.clamp(0.0, geom.priceH).toDouble();
    final tp = _HlCandlePainter._cachedTp(
      formatHlTagPrice(lastK.close, decimalCap: widget.decimalCap),
      Colors.white,
      10.5.sp,
      FontWeight.w800,
    );
    final h = tp.height + 2.5.h * 2;
    return [
      (
        y: ly,
        top: (ly - h / 2).clamp(0.0, math.max(0.0, geom.priceH - h)).toDouble(),
        height: h,
      ),
    ];
  }

  KuteCrosshairData? _crosshairData(
    Size size,
    List<HyperliquidCandle> candles,
    int ti,
    KuteScrubCardData? card,
  ) {
    if (ti < 0 || ti >= candles.length) return null;
    final geom = _hlPriceGeometry(
      candles: candles,
      renderAsLine: _asLine,
      showVolume: _plotVolume,
      height: size.height,
      logScale: widget.logScale,
      domain: _shownDomain,
    );
    final slot = size.width / candles.length;
    final k = candles[ti];
    final up = k.close >= k.open;
    final color = up ? AppColors.marketUp : AppColors.marketDown;
    final y = geom.priceH *
        (1 - (_hlMapPrice(k.close, geom.log) - geom.loP) / geom.rangeP);
    return KuteCrosshairData(
      x: (ti + 0.5) * slot,
      dots: [
        KuteCrosshairDot(y: y.clamp(0.0, geom.priceH), color: color),
      ],
      plotBottom: geom.priceH,
      card: card,
    );
  }
}

/// The small "Auto" pill shown over the bottom left of the price area
/// while the scale is manual. Colours come from the host. Shared with the
/// Polymarket chart so both price scales restore the same way.
class HlAutoScalePill extends StatelessWidget {
  const HlAutoScalePill({
    super.key,
    required this.onTap,
    required this.background,
    required this.border,
    required this.text,
  });

  final VoidCallback onTap;
  final Color background;
  final Color border;
  final Color text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(color: border, width: 0.5),
        ),
        child: Text(
          'Auto',
          style: TextStyle(
            color: text,
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Candlestick painter: high-low wick + open→close body per candle,
/// low-alpha volume bars along the bottom, a dashed last-price line with a
/// price tag in the tag column, and the user's own fill markers. Line
/// mode renders through the shared chart engine (monotone cubic path,
/// cached gradient fill, 2.0 round-cap stroke, endpoint dot) and honours
/// [morphSeries] (timeframe tween) / [leadingClose] (live-tick endpoint
/// easing). The scrub crosshair lives in the shared KuteChartCrosshair
/// layer, so this canvas never repaints during a scrub. Prices are
/// min–max normalized across the highs/lows with a small vertical pad;
/// grid-free per the app's unified chart language.
/// A price line the clean view writes as a caption at the plot's left
/// instead of a tag ([HlCandlestickChart.cleanView]): the position's entry
/// or its liquidation.
typedef _HlChartCaption = ({
  double price,
  String text,
  Color textColor,
  Color lineColor,
});

class _HlCandlePainter extends CustomPainter {
  final List<HyperliquidCandle> candles;
  final Color upColor;
  final Color downColor;
  final Color gridColor;
  final Color labelBg;
  final Color labelFg;
  final int? decimalCap;
  final bool showVolume;
  final bool renderAsLine;
  final List<HlFill> fills;

  /// Open-position average entry price (null → no entry line) + its side.
  final double? entryPx;
  final bool entryIsLong;

  /// Line mode only: tweened leading close (live-tick smoothing). The
  /// last point of the line is drawn at this value; the price tag keeps
  /// the settled close.
  final double? leadingClose;

  /// Line mode only: the mid-morph series of an animated timeframe
  /// transition. When set, the line is drawn from these values (evenly
  /// spaced) instead of the candles; fill markers are skipped for the
  /// morph's ~280ms since their x mapping is bucket-based.
  final List<double>? morphSeries;

  /// Native indicator overlays (SMA/EMA/BB polylines, see
  /// kute_chart_indicators.dart for maths + palette) and the optional
  /// Bollinger band fill. Lists are memoized by the host, so identity
  /// comparison suffices for shouldRepaint.
  final List<KuteIndicatorOverlay> overlays;
  final KuteIndicatorBand? band;

  /// Ichimoku's cloud, under the lines, and Pivots' names, over them.
  final HlIndCloud? cloud;
  final List<HlIndLevelLabel> levelLabels;

  /// Log price axis (ln-mapped y). Flows into the shared geometry so
  /// every painted element stays in register.
  final bool logScale;

  /// Bar/line variant to paint.
  final HlChartStyle style;

  /// Baseline style's level (null: the first bar's close).
  final double? baselinePrice;

  /// The shown (autoscaled or manual) price domain.
  final HlPriceDomain? domain;

  /// The tag column at the right ([hlChartTagGutter]): the bars, the line
  /// and the volume end where it starts, and the price tags sit in it,
  /// [kPolyTagLead] past the end of the data, so no tag covers a candle.
  final double tagGutter;

  /// The clean view's captioned price lines (the entry, the liquidation):
  /// a dashed line and a small caption at the plot's left.
  final List<_HlChartCaption> captions;

  /// The chart's background: a soft halo behind a caption or a level's
  /// label that the price series runs through.
  final Color? captionHalo;

  _HlCandlePainter({
    required this.candles,
    required this.upColor,
    required this.downColor,
    required this.gridColor,
    required this.labelBg,
    required this.labelFg,
    required this.decimalCap,
    required this.showVolume,
    required this.renderAsLine,
    required this.fills,
    this.entryPx,
    this.entryIsLong = true,
    this.leadingClose,
    this.morphSeries,
    this.overlays = const [],
    this.band,
    this.cloud,
    this.levelLabels = const [],
    this.logScale = false,
    this.style = HlChartStyle.area,
    this.baselinePrice,
    this.domain,
    this.tagGutter = 0,
    this.captions = const [],
    this.captionHalo,
  });

  /// Laid-out TextPainters keyed by (text, color, fontSize) — the rail
  /// labels and last-price tag re-layout identical text on every paint
  /// otherwise (flagged: paint-time allocation). Static so the cache
  /// survives painter re-creation across frames; bounded defensively.
  static final Map<(String, int, double), TextPainter> _tpCache = {};

  static TextPainter _cachedTp(
      String text, Color color, double fontSize, FontWeight weight) {
    if (_tpCache.length > 64) _tpCache.clear();
    return _tpCache.putIfAbsent(
      (text, color.toARGB32(), fontSize),
      () => TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: kuteChartFontFamily,
            color: color,
            fontSize: fontSize,
            fontWeight: weight,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final n = candles.length;
    if (n == 0) return;
    // The data's width: up to the tag column.
    final w = hlPlotWidth(size.width, tagGutter);
    final h = size.height;
    // Where a tag [width] wide sits: in the column, just past the data
    // (never past the chart's edge); a price line runs up to its tag.
    final tagsLeft = tagGutter > 0 ? w + kPolyTagLead : size.width;
    double tagLeft(double width) =>
        math.max(0.0, math.min(tagsLeft, size.width - width));
    final lineEnd = math.min(tagsLeft, size.width);

    final geom = _hlPriceGeometry(
      candles: candles,
      renderAsLine: renderAsLine,
      showVolume: showVolume,
      height: h,
      logScale: logScale,
      leadingClose: renderAsLine ? leadingClose : null,
      morphSeries: renderAsLine ? morphSeries : null,
      domain: domain,
    );
    final priceH = geom.priceH;
    final loP = geom.loP;
    final rangeP = geom.rangeP;
    final logMap = geom.log;
    double toY(double v) =>
        priceH * (1 - (_hlMapPrice(v, logMap) - loP) / rangeP);

    final slot = w / n;
    // Bars never thinner than kHlMinBodyWidth: a window with more bars
    // than fit at that width is drawn from merged bars
    // (hlResampleCandles), each centred on the bars it stands for, so
    // every other layer keeps mapping through the window's own bar
    // index (slot).
    final group = hlResampleGroup(n, hlMaxBars(w));
    final bars = group > 1 ? hlResampleCandles(candles, hlMaxBars(w)) : candles;
    final bodyW = (slot * group * 0.62).clamp(kHlMinBodyWidth, 22.0);
    double barX(int j) {
      final first = j * group;
      final span = math.min(group, n - first);
      return (first + span / 2) * slot;
    }

    var maxVol = 0.0;
    for (final k in bars) {
      if (k.volume > maxVol) maxVol = k.volume;
    }

    // ── The clean view's captions and levels, laid out first ─────────
    // The entry and the liquidation as the Predictions position writes
    // its average: a dashed line across the plot and a small caption at
    // its left, under the line or over it on the side the price keeps
    // clear of (see _placeCaption). A line off the scale writes its
    // caption at that edge with an arrow, and draws no line.
    final taken = <Rect>[];
    final placedCaptions = <({
      _HlChartCaption cap,
      double y,
      bool off,
      TextPainter text,
      Rect rect,
      bool halo,
    })>[];
    for (final cap in captions) {
      final cy = toY(cap.price);
      final off = cy < 0 || cy > priceH;
      final tp = _cachedTp(
          off ? '${cy < 0 ? '▲' : '▼'} ${cap.text}' : cap.text,
          cap.textColor,
          11.sp,
          FontWeight.w600);
      final placed = _placeCaption(
        tp.width + 4,
        tp.height + 2,
        off ? (cy < 0 ? 0.0 : priceH) : cy,
        priceH,
        (r) =>
            taken.any((t) => t.inflate(2).overlaps(r)) ||
            _seriesNear(r, w, toY),
      );
      taken.add(placed.rect);
      placedCaptions.add((
        cap: cap,
        y: cy,
        off: off,
        text: tp,
        rect: placed.rect,
        halo: placed.halo,
      ));
    }
    // (The price axis' labels are the scale layer's, in the tag column:
    // _HlPriceScalePainter. Nothing crosses the plot.)

    // ── Volume band (both modes) ─────────────────────────────────────
    // A low band under the bars (hlVolumeBandHeight), the bars at 60% of
    // the candle colours, no baseline and no axis line.
    if (showVolume && maxVol > 0 && priceH < h) {
      const volRadius = Radius.circular(1.0);
      final volAreaH = hlVolumeBandHeight(h);
      // Autoscaled to the visible bars: maxVol spans only what is on
      // screen. Two paints for the whole band, not one per bar.
      final volUp = Paint()..color = upColor.withValues(alpha: 0.6);
      final volDown = Paint()..color = downColor.withValues(alpha: 0.6);
      for (var j = 0; j < bars.length; j++) {
        final k = bars[j];
        final vh = (k.volume / maxVol) * volAreaH;
        // Zero/near-zero buckets: nothing to show — skip the draw call.
        if (vh < 0.5) continue;
        final cx = barX(j);
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTWH(cx - bodyW / 2, h - vh, bodyW, vh),
            topLeft: volRadius,
            topRight: volRadius,
          ),
          k.close >= k.open ? volUp : volDown,
        );
      }
    }

    // A manual price scale can push the series past the price area; keep
    // it off the volume strip and the edges.
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, w, priceH));
    if (renderAsLine) {
      // ── Shared-engine line: monotone cubic across the closes ───────
      final lineUp = candles.last.close >= candles.first.close;
      final lineCol = lineUp ? upColor : downColor;

      final series = morphSeries;
      final List<Offset> pts;
      if (series != null && series.length >= 2) {
        final m = series.length;
        final slotM = w / m;
        pts = List<Offset>.generate(
          m,
          (i) => Offset((i + 0.5) * slotM, toY(series[i])),
          growable: false,
        );
      } else {
        pts = List<Offset>.generate(
          n,
          (i) => Offset(
            (i + 0.5) * slot,
            toY(i == n - 1 && leadingClose != null
                ? leadingClose!
                : candles[i].close),
          ),
          growable: false,
        );
      }
      final path = kuteMonotonePath(pts);

      final isBaseline = style == HlChartStyle.baseline;
      final level = baselinePrice;
      final baseValue = level != null && level > 0
          ? level
          : candles.first.close;
      final rawBaseY = toY(baseValue);
      final baseY = rawBaseY.clamp(0.0, priceH);
      if (isBaseline) {
        // Two-tone fill either side of the level: above it in the up
        // colour, below it in the down colour. The line takes the same
        // two colours, its end dot the side it ends on.
        final fill = Path.from(path)
          ..lineTo(pts.last.dx, baseY)
          ..lineTo(pts.first.dx, baseY)
          ..close();
        canvas.save();
        canvas.clipRect(Rect.fromLTWH(0, 0, w, baseY));
        canvas.drawPath(fill, Paint()..color = upColor.withValues(alpha: 0.16));
        canvas.drawPath(path, kuteStrokePaint(upColor));
        canvas.restore();
        canvas.save();
        canvas.clipRect(Rect.fromLTWH(0, baseY, w, priceH - baseY));
        canvas.drawPath(
            fill, Paint()..color = downColor.withValues(alpha: 0.16));
        canvas.drawPath(path, kuteStrokePaint(downColor));
        canvas.restore();
        // The level's own hairline, only while it is on the scale.
        if (rawBaseY >= 0 && rawBaseY <= priceH) {
          canvas.drawLine(
              Offset(0, baseY),
              Offset(w, baseY),
              Paint()
                ..color = gridColor
                ..strokeWidth = 1);
        }
      } else if (style != HlChartStyle.line) {
        // Subtle gradient fill under the line (shared spec, shader
        // cached), dropped to the price-area floor.
        final fill = Path.from(path)
          ..lineTo(pts.last.dx, priceH)
          ..lineTo(pts.first.dx, priceH)
          ..close();
        canvas.drawPath(
            fill, Paint()..shader = kuteFillShader(w, priceH, lineCol));
      }
      if (!isBaseline) canvas.drawPath(path, kuteStrokePaint(lineCol));

      // Endpoint dot (the live pulse rides its own decor layer).
      kuteDrawEndpointDot(
          canvas,
          pts.last,
          isBaseline
              ? (candles.last.close >= baseValue ? upColor : downColor)
              : lineCol,
          isDark: labelBg == Colors.black);
    } else {
      // ── Candlestick bodies + wicks ─────────────────────────────────
      // 1 px wicks, bodies never under kHlMinBodyWidth with 1 px rounded
      // corners, antialiased; [bars] are the window's bars, merged where
      // more would not fit (see above).
      final wickPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..isAntiAlias = true;
      final wickUp = upColor.withValues(alpha: 0.9);
      final wickDown = downColor.withValues(alpha: 0.9);
      final bodyUp = Paint()
        ..color = upColor
        ..isAntiAlias = true;
      final bodyDown = Paint()
        ..color = downColor
        ..isAntiAlias = true;
      final stem = Paint()
        ..strokeWidth = 1.0
        ..strokeCap = StrokeCap.round;
      final hollowBody = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;

      for (var j = 0; j < bars.length; j++) {
        final k = bars[j];
        final cx = barX(j);
        final rising = k.close >= k.open;
        // TradingView's Hollow candles: the colour says the close against
        // the previous close, the fill says close against open (hollow
        // when it closed above its open).
        final hollow = style == HlChartStyle.hollow;
        final up = hollow && j > 0 ? k.close >= bars[j - 1].close : rising;
        final col = up ? upColor : downColor;

        final openY = toY(k.open);
        final closeY = toY(k.close);
        if (style == HlChartStyle.bars) {
          // OHLC bar: the range as a stem, open as a left tick, close as
          // a right tick.
          stem.color = col;
          canvas.drawLine(
              Offset(cx, toY(k.high)), Offset(cx, toY(k.low)), stem);
          canvas.drawLine(
              Offset(cx - bodyW / 2, openY), Offset(cx, openY), stem);
          canvas.drawLine(
              Offset(cx, closeY), Offset(cx + bodyW / 2, closeY), stem);
          continue;
        }

        // Wick (high → low); a hollow body stays empty, so its wick stops
        // at the body's edges.
        wickPaint.color = up ? wickUp : wickDown;
        if (hollow && rising) {
          canvas.drawLine(Offset(cx, toY(k.high)), Offset(cx, closeY), wickPaint);
          canvas.drawLine(Offset(cx, openY), Offset(cx, toY(k.low)), wickPaint);
        } else {
          canvas.drawLine(
              Offset(cx, toY(k.high)), Offset(cx, toY(k.low)), wickPaint);
        }

        // Body (open → close). Floor to 2px so single-trade zero-range
        // buckets (common on thin HIP-3 markets) read as candles, not
        // stray dashes.
        final top = math.min(openY, closeY);
        final bottom = math.max(openY, closeY);
        final bodyH = math.max(bottom - top, 2.0);
        final rrect = RRect.fromRectAndRadius(
          Rect.fromLTWH(cx - bodyW / 2, top, bodyW, bodyH),
          const Radius.circular(1.0),
        );
        if (hollow && rising) {
          canvas.drawRRect(rrect, hollowBody..color = col);
        } else {
          canvas.drawRRect(rrect, up ? bodyUp : bodyDown);
        }
      }

      // The price scale layer (_HlPriceScalePainter, in the tag column)
      // carries the spatial context, in both candle and line modes.
    }
    canvas.restore();

    // ── Indicator overlays (SMA/EMA/BB) ──────────────────────────────
    // Thin polylines over the data, clipped to the price area (a BB
    // envelope can exceed the candle domain). Skipped mid-morph — the
    // morph line's x space is resampled, so bucket-aligned overlays
    // would drift for its ~280ms.
    if ((overlays.isNotEmpty || cloud != null) && morphSeries == null) {
      canvas.save();
      canvas.clipRect(Rect.fromLTWH(0, 0, w, priceH));
      // On a log axis a value at or under zero (the lower band of a wild
      // market) has no place: the line gaps there instead of diving.
      double indY(double v) => logMap && v <= 0 ? double.nan : toY(v);
      final b = band;
      if (b != null) kutePaintIndicatorBandFill(canvas, b, slot, indY);
      final ichimoku = cloud;
      if (ichimoku != null) hlPaintIchimokuCloud(canvas, ichimoku, slot, indY);
      for (final o in overlays) {
        kutePaintIndicatorLine(canvas, o, slot, indY);
      }
      // Levels' names, small and quiet, where each newest stretch starts,
      // over its line on a soft halo (as TradingView writes them); one that
      // would sit on another gives way.
      final placed = <double>[];
      final labelHalo = Paint()..color = labelBg.withValues(alpha: 0.65);
      for (final l in levelLabels) {
        if (l.value <= 0 && logMap) continue;
        final ly = toY(l.value);
        if (ly < 0 || ly > priceH) continue;
        final tp = _cachedTp(l.label, l.color, 9.5.sp, FontWeight.w600);
        final top = ly - tp.height;
        if (top < 0) continue;
        if (placed.any((p) => (p - top).abs() < tp.height)) continue;
        placed.add(top);
        final left = math.min(
            math.max(1.0, (l.start + 0.5) * slot), w - tp.width - 3);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(left - 1, top, tp.width + 2, tp.height),
              const Radius.circular(2)),
          labelHalo,
        );
        tp.paint(canvas, Offset(left, top));
      }
      canvas.restore();
    }

    // ── Average entry line (open position on this market) ────────────
    // A muted dashed horizontal reference at the position's entry price
    // with a small "Entry" tag in the column, long = up colour / short =
    // down colour — both line and candle modes. Skipped when the entry
    // sits outside the visible price window: a clamped line would lie
    // about where the price actually is. Painted before the last-price
    // tag so that tag stays on top when the two collide.
    final entry = entryPx;
    if (entry != null && entry > 0) {
      final ey = toY(entry);
      if (ey >= 0 && ey <= priceH) {
        final entryCol = entryIsLong ? upColor : downColor;
        final mutedCol = entryCol.withValues(alpha: 0.45);
        final entryPaint = Paint()
          ..color = mutedCol
          ..strokeWidth = 1.0;
        for (double x = 0; x < lineEnd; x += 9) {
          canvas.drawLine(Offset(x, ey),
              Offset(math.min(x + 4.5, lineEnd), ey), entryPaint);
        }
        // "Entry" tag: same geometry as the last-price tag but muted — a
        // background-coloured pill with a hairline in the side colour.
        final etp = _cachedTp(
          'Entry',
          entryCol.withValues(alpha: 0.9),
          10.sp,
          FontWeight.w700,
        );
        final ePadH = 5.w;
        final ePadV = 2.5.h;
        final eW = etp.width + ePadH * 2;
        final eH = etp.height + ePadV * 2;
        final eY =
            (ey - eH / 2).clamp(0.0, math.max(0.0, priceH - eH)).toDouble();
        final eLeft = tagLeft(eW);
        final eRect = RRect.fromRectAndRadius(
          Rect.fromLTWH(eLeft, eY, eW, eH),
          Radius.circular(4.r),
        );
        canvas.drawRRect(
            eRect, Paint()..color = labelBg.withValues(alpha: 0.85));
        canvas.drawRRect(
          eRect,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.0
            ..color = mutedCol,
        );
        etp.paint(canvas, Offset(eLeft + ePadH, eY + ePadV));
      }
    }

    // ── The user's own fill markers (buys ▲ / sells ▼) ───────────────
    // A dot at each fill's time+price and a ▲/▼ badge on a short stem
    // (see hlResolveFillMarkers for the mapping and hlPaintFillMarkers for
    // the look); the detail lives in the tap tooltip. Painted BEFORE the
    // last-price tag so the tag always stays on top of them, and skipped
    // mid-morph because the morph line's x space is resampled.
    if (fills.isNotEmpty && n >= 2 && morphSeries == null) {
      final markers = hlResolveFillMarkers(
        candles: candles,
        fills: fills,
        size: Size(w, h),
        renderAsLine: renderAsLine,
        showVolume: showVolume,
        logScale: logScale,
        leadingClose: leadingClose,
        domain: domain,
      );
      hlPaintFillMarkers(canvas, markers,
          up: upColor, down: downColor, halo: labelBg);
    }

    // ── The clean view's captions (laid out above) ───────────────────
    for (final c in placedCaptions) {
      if (!c.off) {
        final dash = Paint()
          ..color = c.cap.lineColor
          ..strokeWidth = 1.0;
        for (double x = 0; x < w; x += 9) {
          canvas.drawLine(
              Offset(x, c.y), Offset(math.min(x + 4.5, w), c.y), dash);
        }
      }
      _paintLabel(canvas, c.text, c.rect, c.halo);
    }

    // ── Live price: a dashed hairline from the last bar to its pill ──
    final lastK = candles.last;
    // Colour by the last candle's direction for candles, the overall line
    // direction (first→last) when rendering as a line.
    final level = baselinePrice;
    final lastUp = renderAsLine
        ? candles.last.close >=
            (style == HlChartStyle.baseline && level != null && level > 0
                ? level
                : candles.first.close)
        : lastK.close >= lastK.open;
    final lineColor = lastUp ? upColor : downColor;
    final lyValue = morphSeries != null && morphSeries!.isNotEmpty
        ? morphSeries!.last
        : (renderAsLine ? (leadingClose ?? lastK.close) : lastK.close);
    final ly = toY(lyValue).clamp(0.0, priceH);

    // 1 px dashes in the border colour, from just past the last bar (the
    // line's end dot) to the pill: a pointer, not a grid line.
    final dashPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1.0;
    final dashFrom = renderAsLine
        ? w - slot / 2 + 6
        : barX(bars.length - 1) + bodyW / 2 + 3;
    for (double x = dashFrom; x < lineEnd; x += 6) {
      canvas.drawLine(
          Offset(x, ly), Offset(math.min(x + 3, lineEnd), ly), dashPaint);
    }

    // Contrast text picked by the pill fill's luminance — the market
    // tokens are dark enough for white today, but a caller-supplied
    // light up/down color shouldn't silently ship white-on-light.
    final tagFg =
        lineColor.computeLuminance() > 0.55 ? Colors.black : Colors.white;
    final tag = _cachedTp(
      formatHlTagPrice(lastK.close, decimalCap: decimalCap),
      tagFg,
      10.5.sp,
      FontWeight.w800,
    );
    final tagPadH = 5.w;
    final tagPadV = 2.5.h;
    final tagW = tag.width + tagPadH * 2;
    final tagH = tag.height + tagPadV * 2;
    var tagY = ly - tagH / 2;
    tagY = tagY.clamp(0.0, math.max(0.0, priceH - tagH));
    final tagX = tagLeft(tagW);
    // A small filled pill (fully rounded) in the last bar's colour.
    final tagRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(tagX, tagY, tagW, tagH),
      Radius.circular(tagH / 2),
    );
    canvas.drawRRect(tagRect, Paint()..color = lineColor);
    tag.paint(canvas, Offset(tagX + tagPadH, tagY + tagPadV));

    // Crosshair on scrub lives in the shared KuteChartCrosshair layer; the
    // fill-marker tooltip in HlFillTooltipPainter.
  }

  @override
  bool shouldRepaint(covariant _HlCandlePainter old) =>
      old.candles != candles ||
      !_sameFills(old.fills, fills) ||
      old.entryPx != entryPx ||
      old.style != style ||
      old.baselinePrice != baselinePrice ||
      old.entryIsLong != entryIsLong ||
      old.leadingClose != leadingClose ||
      !_sameMorph(old.morphSeries, morphSeries) ||
      old.upColor != upColor ||
      old.downColor != downColor ||
      old.gridColor != gridColor ||
      old.labelBg != labelBg ||
      old.labelFg != labelFg ||
      old.showVolume != showVolume ||
      old.renderAsLine != renderAsLine ||
      !identical(old.overlays, overlays) ||
      !identical(old.band, band) ||
      !identical(old.cloud, cloud) ||
      !identical(old.levelLabels, levelLabels) ||
      old.logScale != logScale ||
      old.domain != domain ||
      old.tagGutter != tagGutter ||
      !listEquals(old.captions, captions) ||
      old.captionHalo != captionHalo;

  /// Whether the price series passes within [clear] of [r]: each line
  /// segment, or each candle's wick, that reaches into its stretch.
  bool _seriesNear(Rect r, double w, double Function(double) toY,
      {double clear = 2}) {
    final series = renderAsLine ? morphSeries : null;
    final resampled = series != null && series.length >= 2;
    final n = resampled ? series.length : candles.length;
    if (n == 0) return false;
    final slot = w / n;
    double valueAt(int i) => resampled
        ? series[i]
        : (renderAsLine && i == n - 1 && leadingClose != null
            ? leadingClose!
            : candles[i].close);
    final first = math.max(0, (r.left / slot - 1.5).floor());
    final last = math.min(n - 1, (r.right / slot).ceil());
    for (var i = first; i <= last; i++) {
      final double a, b;
      if (renderAsLine) {
        final xa = (i + 0.5) * slot;
        final xb = i + 1 < n ? xa + slot : xa;
        if (xb < r.left || xa > r.right) continue;
        a = toY(valueAt(i));
        b = i + 1 < n ? toY(valueAt(i + 1)) : a;
      } else {
        final cx = (i + 0.5) * slot;
        if (cx + slot / 2 < r.left || cx - slot / 2 > r.right) continue;
        a = toY(candles[i].high);
        b = toY(candles[i].low);
      }
      if (math.min(a, b) < r.bottom + clear &&
          math.max(a, b) > r.top - clear) {
        return true;
      }
    }
    return false;
  }

  /// Where a caption [width] x [height] goes at the plot's left for a
  /// line at [y]: just under it, else just over it, wherever [blocked]
  /// (the series, another caption) leaves it clear; when neither side
  /// is, under it where there is room, with a halo.
  static ({Rect rect, bool halo}) _placeCaption(double width, double height,
      double y, double priceH, bool Function(Rect r) blocked) {
    const gap = 3.0;
    final under = Rect.fromLTWH(0, y + gap, width, height);
    final over = Rect.fromLTWH(0, y - gap - height, width, height);
    final roomUnder = under.bottom <= priceH;
    final roomOver = over.top >= 0;
    if (roomUnder && !blocked(under)) return (rect: under, halo: false);
    if (roomOver && !blocked(over)) return (rect: over, halo: false);
    return (rect: roomUnder || !roomOver ? under : over, halo: true);
  }

  /// A caption or a level's label in [rect] (2 px of padding at each
  /// side), over a soft halo in [captionHalo] when [halo].
  void _paintLabel(Canvas canvas, TextPainter tp, Rect rect, bool halo) {
    final bg = captionHalo;
    if (halo && bg != null) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              rect.inflate(1), const Radius.circular(5)),
          Paint()..color = bg.withValues(alpha: 0.9));
    }
    tp.paint(canvas, Offset(rect.left + 2, rect.top + (rect.height - tp.height) / 2));
  }

  static bool _sameMorph(List<double>? a, List<double>? b) {
    if (identical(a, b)) return true;
    if (a == null || b == null) return false;
    return kuteSameSeries(a, b);
  }

  /// Cheap fills equality for shouldRepaint: identity, else same length
  /// with matching first/last timestamps. Fills change rarely (a new one
  /// appends); a host rebuilding a same-content list must not force a
  /// full canvas re-raster every live tick.
  static bool _sameFills(List<HlFill> a, List<HlFill> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    if (a.isEmpty) return true;
    for (var i = 0; i < a.length; i++) {
      if (a[i].time != b[i].time ||
          a[i].px != b[i].px ||
          a[i].side != b[i].side ||
          a[i].sz != b[i].sz ||
          a[i].tradeId != b[i].tradeId) {
        return false;
      }
    }
    return true;
  }
}

// ───────────────────────── fill-marker tooltip ──────────────────────────

/// One row of the fill tooltip, laid out like a statement line in a
/// banking app: a round side badge (an up arrow for going long, down for
/// going short, a check for closing), then [title], the action alone
/// ("Closed long"), over [details] ("0.057 NVDA" and "10 Nov, 15:37",
/// shown "0.057 NVDA · 10 Nov, 15:37" when the line fits, one under the
/// other when it does not), and on the right [value] (the fill price)
/// over [subValue] (what it was worth, or what it realised in
/// [subValueColor]). Text is formatted by the host in build, never in
/// paint.
class HlFillTooltipEntry {
  final Object identity;
  final bool isBuy;

  /// What the fill did to the position; drives the badge glyph.
  final HlFillEffect effect;
  final String title;
  final List<String> details;
  final String value;
  final String subValue;

  /// The side colour: the badge and the marker ring.
  final Color color;
  final Color textColor;
  final Color detailColor;

  /// [subValue]'s colour when it is a realised result (up or down);
  /// [detailColor] when null.
  final Color? subValueColor;

  const HlFillTooltipEntry({
    required this.identity,
    required this.isBuy,
    required this.effect,
    required this.title,
    required this.details,
    required this.value,
    required this.subValue,
    required this.color,
    required this.textColor,
    required this.detailColor,
    this.subValueColor,
  });

  /// [details] on one line.
  String get detail => details.join(' · ');
}

/// The resolved anchor frame for one canvas size: the selected markers'
/// positions and the bottom of the price area (the card never overlaps
/// the volume strip).
typedef HlFillTooltipFrame = ({List<HlFillMarker> markers, double plotBottom});

/// One laid-out tooltip row: its badge centre (null when the card has no
/// room for badges) and every text with where it is painted.
typedef HlFillTooltipRowLayout = ({
  Offset? badgeCenter,
  List<({TextPainter painter, Offset offset})> texts,
});

/// The tooltip card laid out for one canvas: its rectangle, the x where
/// the text column starts, the y of each hairline between rows, and the
/// rows. Every text is laid out whole (no line limit, no ellipsis).
typedef HlFillTooltipLayout = ({
  Rect card,
  double textLeft,
  List<double> dividers,
  List<HlFillTooltipRowLayout> rows,
});

/// The fill-marker tooltip layer: a soft ring on each selected marker plus
/// one elevated card listing the fills on that bar, one statement-style
/// row each (see [HlFillTooltipEntry]): a raised [surface], a large
/// radius and a soft shadow instead of a coloured outline, white or ink
/// text with the side carried by the badge alone. The card is as wide as
/// its rows, up to the canvas less a small inset; past that the left
/// column wraps (the size and time go one under the other first), so no
/// word is ever cut. It prefers to sit above the marker, drops below when
/// there is no room, and is clamped inside the canvas on every side.
/// Colours are passed in by the host; this painter never reads Theme.
class HlFillTooltipPainter extends CustomPainter {
  final List<HlFillTooltipEntry> entries;
  final HlFillTooltipFrame Function(Size size) resolve;
  final bool isDark;
  final Color surface;
  final Color dividerColor;
  final TextScaler textScaler;

  /// Value-compared token that changes whenever the resolved output
  /// would (selection, tape identity, theme) — drives shouldRepaint.
  final Object? repaintKey;

  HlFillTooltipPainter({
    required this.entries,
    required this.resolve,
    required this.isDark,
    required this.surface,
    required this.dividerColor,
    required this.repaintKey,
    this.textScaler = TextScaler.noScaling,
  });

  static const double _padH = 14.0;
  static const double _padV = 12.0;
  static const double _badge = 28.0;
  static const double _badgeGap = 10.0;
  static const double _columnGap = 20.0;
  static const double _lineGap = 3.0;
  static const double _rowGap = 20.0;
  static const double _gapFromMarker = 10.0;
  static const double _edgeInset = 4.0;
  static const double _radius = 14.0;
  static const double _titleSize = 13.5;
  static const double _detailSize = 11.5;

  /// Laid-out TextPainters keyed by (text, color, fontSize, weight,
  /// width cap); bounded.
  static final Map<(String, int, double, int, double), TextPainter> _tpCache =
      {};

  /// [text] laid out whole: it wraps at [maxWidth] and is never cut.
  static TextPainter _tp(String text, Color color, double fontSize,
      FontWeight weight,
      {double maxWidth = double.infinity}) {
    if (_tpCache.length > 160) _tpCache.clear();
    return _tpCache.putIfAbsent(
      (text, color.toARGB32(), fontSize, weight.value, maxWidth),
      () => TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: kuteChartFontFamily,
            color: color,
            fontSize: fontSize,
            fontWeight: weight,
            height: 1.2,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: maxWidth),
    );
  }

  /// Lays the card out for [entries] anchored to [markers] inside a
  /// [size] canvas whose price area ends at [plotBottom]. Exposed so the
  /// fitting and clamping are unit-testable without rasterising.
  static HlFillTooltipLayout layout({
    required List<HlFillTooltipEntry> entries,
    required List<HlFillMarker> markers,
    required Size size,
    required double plotBottom,
    TextScaler textScaler = TextScaler.noScaling,
  }) {
    final titleSize = textScaler.scale(_titleSize);
    final detailSize = textScaler.scale(_detailSize);
    final maxCardW = math.max(0.0, size.width - _edgeInset * 2);
    final maxTextW = math.max(1.0, maxCardW - _padH * 2);

    TextPainter title(HlFillTooltipEntry e, double w) =>
        _tp(e.title, e.textColor, titleSize, FontWeight.w600, maxWidth: w);
    TextPainter detail(HlFillTooltipEntry e, String text, double w) =>
        _tp(text, e.detailColor, detailSize, FontWeight.w500, maxWidth: w);
    TextPainter value(HlFillTooltipEntry e) =>
        _tp(e.value, e.textColor, titleSize, FontWeight.w600,
            maxWidth: maxTextW);
    TextPainter subValue(HlFillTooltipEntry e) => _tp(e.subValue,
        e.subValueColor ?? e.detailColor, detailSize, FontWeight.w500,
        maxWidth: maxTextW);

    // The columns' natural widths: every line on one line.
    var left = 0.0;
    var right = 0.0;
    for (final e in entries) {
      left = math.max(
          left,
          math.max(title(e, double.infinity).width,
              detail(e, e.detail, double.infinity).width));
      right = math.max(right, math.max(value(e).width, subValue(e).width));
    }

    // One fitting of the rows at the card's origin (shifted once the card
    // is placed), with the given spacing; with no badge the text starts
    // at the padding.
    ({
      double cardW,
      double cardH,
      double lead,
      List<HlFillTooltipRowLayout> rows,
      List<double> dividers,
    }) fit({
      required double padV,
      required double rowGap,
      required double columnGap,
      required bool badge,
    }) {
      final lead = badge ? _badge + _badgeGap : 0.0;
      final naturalW = lead + left + columnGap + right + _padH * 2;
      final cardW = math.min(naturalW, maxCardW);
      // The figures on the right always show whole; when the card is at
      // its widest the left column gives way by wrapping, never by
      // cutting.
      final leftW = naturalW <= maxCardW
          ? left
          : math.max(1.0, cardW - _padH * 2 - lead - columnGap - right);
      final rows = <HlFillTooltipRowLayout>[];
      final dividers = <double>[];
      var y = padV;
      for (var i = 0; i < entries.length; i++) {
        final e = entries[i];
        if (i > 0) dividers.add(y - rowGap / 2);
        final t = title(e, leftW);
        // One line when it fits; otherwise the size over the time.
        final oneLine = detail(e, e.detail, double.infinity);
        final d = oneLine.width <= leftW
            ? oneLine
            : detail(e, e.details.join('\n'), leftW);
        final v = value(e);
        final sv = subValue(e);
        final leftH = t.height + _lineGap + d.height;
        final rightH = v.height + _lineGap + sv.height;
        final rowH =
            math.max(badge ? _badge : 0.0, math.max(leftH, rightH));
        final ly = y + (rowH - leftH) / 2;
        final ry = y + (rowH - rightH) / 2;
        final rightEdge = cardW - _padH;
        rows.add((
          badgeCenter: badge ? Offset(_padH + _badge / 2, y + rowH / 2) : null,
          texts: [
            (painter: t, offset: Offset(_padH + lead, ly)),
            (
              painter: d,
              offset: Offset(_padH + lead, ly + t.height + _lineGap)
            ),
            (painter: v, offset: Offset(rightEdge - v.width, ry)),
            (
              painter: sv,
              offset: Offset(rightEdge - sv.width, ry + v.height + _lineGap)
            ),
          ],
        ));
        y += rowH + rowGap;
      }
      return (
        cardW: cardW,
        cardH: y - rowGap + padV,
        lead: lead,
        rows: rows,
        dividers: dividers,
      );
    }

    // The designed spacing; when the card would be taller than the chart
    // (a narrow phone, large text, several fills), tighter gaps, then no
    // badge, so the words keep the room. The words never shrink.
    final roomH = size.height - _edgeInset * 2;
    var f = fit(
        padV: _padV, rowGap: _rowGap, columnGap: _columnGap, badge: true);
    if (f.cardH > roomH) {
      f = fit(padV: 8, rowGap: 10, columnGap: 12, badge: true);
    }
    if (f.cardH > roomH) {
      f = fit(padV: 8, rowGap: 10, columnGap: 12, badge: false);
    }
    final cardW = f.cardW;
    final cardH = f.cardH;
    final lead = f.lead;
    final rows = f.rows;
    final dividers = f.dividers;

    // Within the price area when it fits there, over the volume strip
    // when it does not.
    var bottom = plotBottom.clamp(0.0, size.height).toDouble();
    if (cardH > bottom - _edgeInset * 2) bottom = size.height;

    var anchorX = size.width / 2;
    var topY = 0.0;
    var lowY = 0.0;
    if (markers.isNotEmpty) {
      anchorX = 0;
      topY = double.infinity;
      lowY = double.negativeInfinity;
      // The card clears both the badge and the price dot it points at.
      for (final m in markers) {
        anchorX += m.center.dx;
        topY = math.min(topY,
            math.min(m.badge.top, m.dot.dy - hlFillMarkerDotRadius));
        lowY = math.max(lowY,
            math.max(m.badge.bottom, m.dot.dy + hlFillMarkerDotRadius));
      }
      anchorX /= markers.length;
    }
    final x = (anchorX - cardW / 2)
        .clamp(
            _edgeInset, math.max(_edgeInset, size.width - cardW - _edgeInset))
        .toDouble();
    // Above the marker by default; below when the top would be cut off.
    var top = topY - _gapFromMarker - cardH;
    if (top < _edgeInset) top = lowY + _gapFromMarker;
    top = top
        .clamp(_edgeInset, math.max(_edgeInset, bottom - cardH - _edgeInset))
        .toDouble();
    final shift = Offset(x, top);
    return (
      card: Rect.fromLTWH(x, top, cardW, cardH),
      textLeft: x + _padH + lead,
      dividers: [for (final d in dividers) d + top],
      rows: [
        for (final r in rows)
          (
            badgeCenter:
                r.badgeCenter == null ? null : r.badgeCenter! + shift,
            texts: [
              for (final t in r.texts)
                (painter: t.painter, offset: t.offset + shift)
            ],
          ),
      ],
    );
  }

  /// The card rectangle of [layout].
  static Rect layoutCard({
    required List<HlFillTooltipEntry> entries,
    required List<HlFillMarker> markers,
    required Size size,
    required double plotBottom,
    TextScaler textScaler = TextScaler.noScaling,
  }) =>
      layout(
        entries: entries,
        markers: markers,
        size: size,
        plotBottom: plotBottom,
        textScaler: textScaler,
      ).card;

  @override
  void paint(Canvas canvas, Size size) {
    if (entries.isEmpty) return;
    final frame = resolve(size);
    final markers = frame.markers;

    // A soft ring on each selected badge (once per shared badge), so the
    // card visibly belongs to them.
    final ringed = <Offset>{};
    for (final m in markers) {
      if (!ringed.add(m.center)) continue;
      final ring = _entryColor(m, entries.first.color);
      final rrect = RRect.fromRectAndRadius(
        m.badge.inflate(4.5),
        const Radius.circular(hlFillMarkerRadius + 4.5),
      );
      canvas.drawRRect(rrect, Paint()..color = ring.withValues(alpha: 0.14));
      canvas.drawRRect(
        rrect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = ring.withValues(alpha: 0.8),
      );
    }

    final l = layout(
      entries: entries,
      markers: markers,
      size: size,
      plotBottom: frame.plotBottom,
      textScaler: textScaler,
    );
    final card = l.card;
    final rrect =
        RRect.fromRectAndRadius(card, const Radius.circular(_radius));
    // Lifted off the chart by a shadow, not an outline.
    canvas.drawShadow(Path()..addRRect(rrect), Colors.black,
        isDark ? 10 : 8, false);
    canvas.drawRRect(rrect, Paint()..color = surface);
    if (isDark) {
      // A hairline catches the edge on a dark chart, where a shadow alone
      // barely shows.
      canvas.drawRRect(
        rrect.deflate(0.25),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.5
          ..color = Colors.white.withValues(alpha: 0.08),
      );
    }

    canvas.save();
    canvas.clipRRect(rrect);
    // A hairline between rows, from where the text starts.
    final divider = Paint()
      ..color = dividerColor
      ..strokeWidth = 0.5;
    for (final y in l.dividers) {
      canvas.drawLine(Offset(l.textLeft, y),
          Offset(card.right - _padH, y), divider);
    }
    for (var i = 0; i < entries.length; i++) {
      final row = l.rows[i];
      final badge = row.badgeCenter;
      if (badge != null) _paintBadge(canvas, badge, entries[i]);
      for (final t in row.texts) {
        t.painter.paint(canvas, t.offset);
      }
    }
    canvas.restore();
  }

  /// A round badge in the position's colour: an arrow up for going
  /// long, down for going short, a check for closing or reducing. The
  /// side a buy or sell took is not the point; what it did is.
  void _paintBadge(Canvas canvas, Offset center, HlFillTooltipEntry e) {
    canvas.drawCircle(center, _badge / 2,
        Paint()..color = e.color.withValues(alpha: isDark ? 0.18 : 0.12));
    const half = 5.0;
    final kind = e.effect.kind;
    if (kind == HlFillKind.closed ||
        kind == HlFillKind.reduced ||
        kind == HlFillKind.liquidated) {
      final check = Paint()
        ..color = e.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(
        Path()
          ..moveTo(center.dx - 4.5, center.dy + 0.5)
          ..lineTo(center.dx - 1, center.dy + 4)
          ..lineTo(center.dx + 5, center.dy - 3.5),
        check,
      );
      return;
    }
    final long = e.effect.long ?? e.isBuy;
    final dir = long ? -1.0 : 1.0;
    final tip = center.translate(0, dir * half);
    final tail = center.translate(0, -dir * half);
    final arrow = Paint()
      ..color = e.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawLine(tail, tip, arrow);
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx - 4, tip.dy - dir * 4)
        ..lineTo(tip.dx, tip.dy)
        ..lineTo(tip.dx + 4, tip.dy - dir * 4),
      arrow,
    );
  }

  Color _entryColor(HlFillMarker m, Color fallback) {
    final id = hlFillIdentity(m.fill);
    for (final e in entries) {
      if (e.identity == id) return e.color;
    }
    return fallback;
  }

  @override
  bool shouldRepaint(covariant HlFillTooltipPainter old) =>
      old.repaintKey != repaintKey ||
      old.isDark != isDark ||
      old.textScaler != textScaler ||
      old.surface != surface ||
      old.dividerColor != dividerColor ||
      old.entries.length != entries.length;
}

// ───────────────────────────── line sparkline ─────────────────────────────

/// Clean line sparkline for the market CARDS — the browse lists' mini
/// chart. [closes] are ascending close prices; the stroke (1.5 px) is
/// colored up/down vs the first→last close (the cards pass one colour,
/// the sign of the change they show), drawn edge-to-edge with no fill,
/// over a faint dotted baseline at the series' FIRST value (where the
/// window opened), so above / below the start reads at a glance. Min–max
/// normalized with a small vertical pad (crypto prices sit far from zero,
/// so a zero baseline would read flat). Renders nothing until there are
/// ≥2 points so a card never jumps.
///
/// Long lists: the painting sits behind its own RepaintBoundary (the
/// card's rolling digits never re-record it), the painter builds its path
/// and dots once per size and reuses them, and an equal series does not
/// repaint.
class HlLineSparkline extends StatelessWidget {
  final List<double> closes;
  final double width;
  final double height;
  final Color? upColor;
  final Color? downColor;

  /// The line's width ([HlLineSparklinePainter.strokeWidth] by default).
  final double strokeWidth;

  /// Whether the faint dotted baseline (the first value's level) is drawn
  /// under the line. The market lists leave it out: the line alone.
  final bool baseline;

  const HlLineSparkline({
    super.key,
    required this.closes,
    this.width = 56,
    this.height = 26,
    this.upColor,
    this.downColor,
    this.strokeWidth = HlLineSparklinePainter.strokeWidth,
    this.baseline = true,
  });

  /// Build from raw candles — uses each candle's close.
  factory HlLineSparkline.fromCandles(
    List<HyperliquidCandle> candles, {
    Key? key,
    double width = 56,
    double height = 26,
    Color? upColor,
    Color? downColor,
  }) {
    return HlLineSparkline(
      key: key,
      closes: candles.map((k) => k.close).toList(growable: false),
      width: width,
      height: height,
      upColor: upColor,
      downColor: downColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _sparklineData(closes);
    return SizedBox(
      width: width.w,
      height: height.h,
      child: data.length < 2
          ? null
          : RepaintBoundary(
              child: CustomPaint(
                painter: HlLineSparklinePainter(
                  data: data,
                  upColor: upColor ?? AppColors.marketUp,
                  downColor: downColor ?? AppColors.marketDown,
                  lineWidth: strokeWidth,
                  baseline: baseline,
                ),
              ),
            ),
    );
  }
}

/// [HlLineSparkline]'s painter (public for its tests).
@visibleForTesting
class HlLineSparklinePainter extends CustomPainter {
  final List<double> data;
  final Color upColor;
  final Color downColor;

  /// The line's width, [strokeWidth] unless the widget says otherwise.
  final double lineWidth;

  /// Whether the dotted baseline is drawn under the line.
  final bool baseline;

  HlLineSparklinePainter({
    required this.data,
    required this.upColor,
    required this.downColor,
    this.lineWidth = strokeWidth,
    this.baseline = true,
  });

  /// The line's default width.
  static const strokeWidth = 1.5;

  /// The baseline: dots this wide, this far apart (centre to centre), in
  /// the line's colour at this opacity.
  static const dotSize = 1.2;
  static const dotSpacing = 3.5;
  static const baselineOpacity = 0.4;

  /// Small vertical pad so the extremes don't kiss the top/bottom edges.
  static const padFrac = 0.12;

  Color get color => data.last >= data.first ? upColor : downColor;

  // Built on first paint at a size and reused for every later paint of
  // this painter (a new series makes a new painter).
  Size? _size;
  Path? _line;
  List<Offset>? _dots;
  late final Paint _linePaint = kuteStrokePaint(color, width: lineWidth);
  late final Paint _dotPaint = Paint()
    ..color = color.withValues(alpha: baselineOpacity)
    ..style = PaintingStyle.stroke
    ..strokeWidth = dotSize
    ..strokeCap = StrokeCap.round;

  /// The y of [v] in a box [h] tall.
  double _y(double v, double min, double range, double h) {
    final norm = range > 0 ? (v - min) / range : 0.5;
    return h * (padFrac + (1 - 2 * padFrac) * (1 - norm));
  }

  /// The baseline's y at [size]: the first value's.
  @visibleForTesting
  double baselineY(Size size) {
    _layout(size);
    return _dots!.isEmpty ? 0 : _dots!.first.dy;
  }

  /// The baseline's dots at [size].
  @visibleForTesting
  List<Offset> baselineDots(Size size) {
    _layout(size);
    return _dots!;
  }

  void _layout(Size size) {
    if (_size == size && _line != null) return;
    _size = size;
    final n = data.length;
    final w = size.width;
    final h = size.height;

    var min = data.first, max = data.first;
    for (final v in data) {
      if (v < min) min = v;
      if (v > max) max = v;
    }
    final range = max - min;

    final line = Path();
    for (var i = 0; i < n; i++) {
      final x = (i / (n - 1)) * w;
      final y = _y(data[i], min, range, h);
      if (i == 0) {
        line.moveTo(x, y);
      } else {
        line.lineTo(x, y);
      }
    }
    _line = line;

    // Across the whole width, the leftover split evenly at both ends.
    final by = _y(data.first, min, range, h);
    final count = w > 0 ? (w / dotSpacing).floor() + 1 : 0;
    final start = count > 0 ? (w - (count - 1) * dotSpacing) / 2 : 0.0;
    _dots = [
      for (var i = 0; i < count; i++) Offset(start + i * dotSpacing, by),
    ];
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;
    _layout(size);
    // The baseline under the line (when wanted); the line only, no fill
    // under it.
    if (baseline) canvas.drawPoints(PointMode.points, _dots!, _dotPaint);
    canvas.drawPath(_line!, _linePaint);
  }

  @override
  bool shouldRepaint(covariant HlLineSparklinePainter old) =>
      old.upColor != upColor ||
      old.downColor != downColor ||
      old.lineWidth != lineWidth ||
      old.baseline != baseline ||
      !listEquals(old.data, data);
}

/// A small oscillator pane: one or more series, optional histogram and
/// guide levels, autoscaled to the visible values (bounded oscillators
/// such as RSI and stochastic never pad past [fixedRange]). The series
/// end where the price chart's data does, before its tag column
/// ([gutter]); the scrubbed value of the first series sits at the top of
/// that column and the guide levels' values beside their lines in it, so
/// no label covers a series.
/// The Advanced crosshair's axis readout: a hairline across the plot at
/// the finger's height, that height's price in a filled pill on the right
/// edge (in the tag column, where the live price pill sits) and the bar's
/// time in a filled pill on the bottom edge. Tabular figures, 11 sp.
class _HlCrosshairPillsPainter extends CustomPainter {
  _HlCrosshairPillsPainter({
    required this.x,
    required this.y,
    required this.plotW,
    required this.priceH,
    required this.price,
    required this.time,
    required this.fill,
    required this.text,
    required this.hairline,
    required this.fontSize,
  });

  final double x, y, plotW, priceH;

  /// The price at a height in the plot.
  final String Function(double y) price;
  final String time;
  final Color fill, text, hairline;
  final double fontSize;

  TextPainter _label(String s) => TextPainter(
        text: TextSpan(
          text: s,
          style: TextStyle(
            fontFamily: kuteChartFontFamily,
            color: text,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            height: 1.1,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    if (plotW <= 0 || priceH <= 0) return;
    final cy = y.clamp(0.0, priceH).toDouble();
    canvas.drawLine(
      Offset(0, cy),
      Offset(plotW, cy),
      Paint()
        ..color = hairline.withValues(alpha: 0.35)
        ..strokeWidth = 1.0,
    );
    const padH = 6.0, padV = 3.0;
    final fillPaint = Paint()..color = fill;

    final p = _label(price(cy));
    final pw = p.width + padH * 2, ph = p.height + padV * 2;
    final pLeft = math.max(
        0.0, math.min(plotW + kPolyTagLead, size.width - pw));
    final pTop =
        (cy - ph / 2).clamp(0.0, math.max(0.0, priceH - ph)).toDouble();
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(pLeft, pTop, pw, ph), Radius.circular(ph / 2)),
        fillPaint);
    p.paint(canvas, Offset(pLeft + padH, pTop + padV));

    final t = _label(time);
    final tw = t.width + padH * 2, th = t.height + padV * 2;
    final tLeft =
        (x - tw / 2).clamp(0.0, math.max(0.0, size.width - tw)).toDouble();
    final tTop = math.max(0.0, size.height - th);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(tLeft, tTop, tw, th), Radius.circular(th / 2)),
        fillPaint);
    t.paint(canvas, Offset(tLeft + padH, tTop + padV));
  }

  @override
  bool shouldRepaint(covariant _HlCrosshairPillsPainter old) =>
      old.x != x ||
      old.y != y ||
      old.plotW != plotW ||
      old.priceH != priceH ||
      old.time != time ||
      old.fill != fill ||
      old.text != text ||
      old.hairline != hairline ||
      old.fontSize != fontSize;
}

class _HlPanePainter extends CustomPainter {
  const _HlPanePainter({
    required this.series,
    required this.selectedIndex,
    required this.labelColor,
    this.histogram,
    this.histogramUp,
    this.histogramDown,
    this.levels = const [],
    this.fixedRange,
    this.gutter = 0,
    this.hairlineColor,
    this.histogramColors,
  });

  /// Each histogram bar's own colour (the volume pane: its candle's);
  /// null colours them by sign.
  final List<Color>? histogramColors;

  /// The crosshair's vertical line through the pane at [selectedIndex]
  /// (none when null).
  final Color? hairlineColor;

  /// The price chart's tag column, kept clear of the series here too, so
  /// the bars line up in time with the plot's.
  final double gutter;

  final List<(List<double>, Color)> series;
  final List<double>? histogram;
  final Color? histogramUp, histogramDown;
  final List<double> levels;
  final (double, double)? fixedRange;
  final int? selectedIndex;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    if ((series.isEmpty && histogram == null) || size.width <= 0) return;
    final n =
        series.isNotEmpty ? series.first.$1.length : histogram!.length;
    if (n == 0) return;
    // Autoscaled to the visible values (and the guide levels, so 30/70
    // or 20/80 stay in view); a bounded oscillator never pads past its
    // natural range.
    var lo = double.infinity;
    var hi = double.negativeInfinity;
    for (final (values, _) in series) {
      for (final v in values) {
        if (!v.isFinite) continue;
        if (v < lo) lo = v;
        if (v > hi) hi = v;
      }
    }
    for (final v in histogram ?? const <double>[]) {
      if (!v.isFinite) continue;
      if (v < lo) lo = v;
      if (v > hi) hi = v;
    }
    for (final l in levels) {
      if (l < lo) lo = l;
      if (l > hi) hi = l;
    }
    // The volume pane's bars stand on zero and leave its name room.
    if (histogramColors != null) {
      if (lo > 0) lo = 0;
      hi = lo + (hi - lo) * 1.3;
    }
    final bounds = fixedRange;
    if (!lo.isFinite || !hi.isFinite) {
      if (bounds == null) return;
      lo = bounds.$1;
      hi = bounds.$2;
    }
    if (hi <= lo) hi = lo + 1;
    final pad = (hi - lo) * 0.08;
    lo -= pad;
    hi += pad;
    if (bounds != null) {
      lo = math.max(lo, bounds.$1);
      hi = math.min(hi, bounds.$2);
    }
    double toY(double v) => size.height * (1 - (v - lo) / (hi - lo));
    final plotW = hlPlotWidth(size.width, gutter);
    final slot = plotW / n;
    // A label's left in the column: just past the series, never past the
    // pane's edge.
    double labelLeft(double width) => math.max(
        0.0,
        math.min(gutter > 0 ? plotW + kPolyTagLead : size.width - width,
            size.width - width));

    // The scrubbed value is the pane's label row's (top left).
    final guide = Paint()
      ..color = labelColor.withValues(alpha: 0.25)
      ..strokeWidth = 0.5;
    for (final level in levels) {
      final y = toY(level);
      canvas.drawLine(Offset(0, y), Offset(plotW, y), guide);
      final label = TextPainter(
        text: TextSpan(
          text: level == level.roundToDouble()
              ? level.toInt().toString()
              : level.toStringAsFixed(2),
          style: TextStyle(
            fontFamily: kuteChartFontFamily,
            color: labelColor,
            fontSize: 10,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final top = (y - label.height / 2)
          .clamp(0.0, math.max(0.0, size.height - label.height))
          .toDouble();
      label.paint(canvas, Offset(labelLeft(label.width), top));
    }

    final hist = histogram;
    if (hist != null) {
      final zero = toY(0).clamp(0.0, size.height);
      final barW = math.max(1.0, slot * 0.6);
      for (var i = 0; i < math.min(n, hist.length); i++) {
        final v = hist[i];
        if (!v.isFinite) continue;
        final y = toY(v);
        final own = histogramColors;
        final color = own != null && i < own.length
            ? own[i]
            : (v >= 0 ? histogramUp : histogramDown) ?? labelColor;
        canvas.drawRect(
            Rect.fromLTRB((i + 0.5) * slot - barW / 2, math.min(y, zero),
                (i + 0.5) * slot + barW / 2, math.max(y, zero)),
            Paint()..color = color.withValues(alpha: 0.45));
      }
    }

    // The crosshair runs on through the pane at the scrubbed bar.
    final hair = hairlineColor;
    final si = selectedIndex;
    if (hair != null && si != null && si >= 0 && si < n) {
      final x = (si + 0.5) * slot;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        Paint()
          ..color = hair.withValues(alpha: 0.6)
          ..strokeWidth = 1,
      );
    }

    for (final (values, color) in series) {
      final path = Path();
      var connected = false;
      for (var i = 0; i < math.min(n, values.length); i++) {
        final value = values[i];
        if (!value.isFinite) {
          connected = false;
          continue;
        }
        final x = (i + 0.5) * slot;
        final y = toY(value);
        if (connected) {
          path.lineTo(x, y);
        } else {
          path.moveTo(x, y);
          connected = true;
        }
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = kHlIndicatorStroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HlPanePainter old) {
    if (old.series.length != series.length) return true;
    for (var i = 0; i < series.length; i++) {
      if (!identical(old.series[i].$1, series[i].$1)) return true;
    }
    return !identical(old.histogram, histogram) ||
        selectedIndex != old.selectedIndex ||
        labelColor != old.labelColor ||
        hairlineColor != old.hairlineColor ||
        !listEquals(levels, old.levels) ||
        fixedRange != old.fixedRange ||
        gutter != old.gutter;
  }
}

/// The points [HlLineSparkline] paints for [closes] (its own thinning on
/// a low-end phone): what a level drawn over the line is placed against
/// (position_levels.dart).
List<double> hlSparklineShownData(List<double> closes) =>
    _sparklineData(closes);

/// The share of [HlLineSparkline]'s height left empty above and below the
/// line, so a level drawn over it is placed as the line is.
const double kHlSparklinePadFrac = HlLineSparklinePainter.padFrac;

/// The points a list-row sparkline paints. A low-end phone paints about
/// four dozen closes at most (a dozen rows are on screen, each repainting
/// on a live tick); other devices paint them all.
List<double> _sparklineData(List<double> closes) {
  if (!DevicePerformance.isLowEnd || closes.length <= 48) return closes;
  final step = (closes.length / 48).ceil();
  return [
    for (var i = 0; i < closes.length; i += step) closes[i],
    if ((closes.length - 1) % step != 0) closes.last,
  ];
}
