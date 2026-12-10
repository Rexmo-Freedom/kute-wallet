import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/screens/shared/charts/kute_trend_window.dart';

/// THE PAST DAY (1D) on the Balance charts (founder, 10 December 2026:
/// "have a 1d scale horizon so we can see by hour, like the bitkey app
/// does"): the last 24 hours on a grid of their own, a point where they
/// start, one at each hour's close and the last one now, whatever grid
/// the whole history is on (balance_history.dart, "THE PAST DAY").
void main() {
  // Off the hour, so the first point and the hours' closes differ.
  final now = DateTime(2026, 12, 10, 16, 20);
  DateTime ago(Duration d) => now.subtract(d);

  /// What the chart draws on [range]: the series as the chart lays it,
  /// its window.
  ({List<double> values, List<DateTime> times}) drawn(
      BalanceHistory h, BalanceRange range) {
    final s = balanceSeries(h, now, range: range);
    return kuteTrendWindow(s, s.spanFor(range));
  }

  test('1D leads the ranges and reaches back a day', () {
    expect(BalanceRange.values.first, BalanceRange.day);
    expect(BalanceRange.day.label, '1D');
    expect(BalanceRange.day.duration, const Duration(days: 1));
    expect([for (final r in BalanceRange.values) r.label],
        ['1D', '1W', '1M', '3M', '1Y', 'ALL']);
    // Shortest first, ALL last: the range rows rely on it.
    final fixed = [
      for (final r in BalanceRange.values)
        if (r.duration != null) r.duration!
    ];
    expect(fixed, [...fixed]..sort());
    expect(BalanceRange.values.last, BalanceRange.all);
  });

  test('the bucket is an hour: the start, each hour\'s close, then now', () {
    final h = BalanceHistory(
      opening: 0,
      changes: [(ago(const Duration(days: 40)), 1000)],
      current: 1000,
    );
    final s = balanceSeries(h, now, range: BalanceRange.day);
    expect(s.cellMinutes, kBalanceDayCellMinutes);
    expect(s.cellMinutes, 60);
    expect(s.spanFor(BalanceRange.day), s.extent);
    expect(s.strideFor(s.spanFor(BalanceRange.day)), 1);
    final d = drawn(h, BalanceRange.day);
    // 16:20 yesterday, 17:00 … 16:00 (24 closes), 16:20 now.
    expect(d.times.length, 26);
    expect(d.times.first, ago(const Duration(days: 1)));
    expect(d.times.last, now);
    expect(d.times[1], DateTime(2026, 12, 9, 17));
    expect(d.times[24], DateTime(2026, 12, 10, 16));
    for (var i = 2; i <= 24; i++) {
      expect(d.times[i].difference(d.times[i - 1]), const Duration(hours: 1));
    }
  });

  test('a deposit three hours ago is a step inside the day', () {
    final deposit = ago(const Duration(hours: 3));
    final h = BalanceHistory(
      opening: 0,
      changes: [
        (ago(const Duration(days: 40)), 1000),
        (deposit, 1500),
      ],
      current: 1500,
    );
    final d = drawn(h, BalanceRange.day);
    // What was held a day ago, held until the deposit at 13:20.
    expect(d.values.first, 1000);
    for (var i = 0; i < d.times.length; i++) {
      expect(d.values[i], d.times[i].isBefore(deposit) ? 1000 : 1500,
          reason: '${d.times[i]}');
    }
    // The step is between two neighbouring hours, inside the plot.
    final rise = d.values.indexOf(1500);
    expect(d.times[rise], DateTime(2026, 12, 10, 14));
    expect(d.times[rise - 1], DateTime(2026, 12, 10, 13));
    expect(rise, inInclusiveRange(2, d.values.length - 2));
  });

  test('a deposit minutes ago rises on the last point', () {
    final h = BalanceHistory(
      opening: 0,
      changes: [
        (ago(const Duration(days: 40)), 1000),
        (ago(const Duration(minutes: 5)), 1500),
      ],
      current: 1500,
    );
    final d = drawn(h, BalanceRange.day);
    expect(d.values.last, 1500);
    expect(d.values.sublist(0, d.values.length - 1), everyElement(1000));
  });

  test('no change today: a flat line at the balance, not an empty chart', () {
    final h = BalanceHistory(
      opening: 0,
      changes: [(ago(const Duration(days: 40)), 1000)],
      current: 1000,
    );
    final d = drawn(h, BalanceRange.day);
    expect(d.values.length, 26);
    expect(d.values, everyElement(1000));
  });

  test('a balance held under an hour today is not drawn; for hours, it is',
      () {
    BalanceHistory through(Duration held) => BalanceHistory(
          opening: 0,
          changes: [
            (ago(const Duration(days: 40)), 1000),
            (ago(const Duration(hours: 6)), 9000),
            (ago(const Duration(hours: 6) - held), 1000),
          ],
          current: 1000,
        );
    expect(drawn(through(const Duration(minutes: 20)), BalanceRange.day).values,
        everyElement(1000));
    final held = drawn(through(const Duration(hours: 2)), BalanceRange.day);
    expect(held.values.where((v) => v == 9000).length, 2);
  });

  test('a history a day apart on its own grid still reads by the hour', () {
    // Three years: the whole history's grid is daily, which leaves the
    // last day one or two points.
    final deposit = ago(const Duration(hours: 5));
    final h = BalanceHistory(
      opening: 0,
      changes: [
        (ago(const Duration(days: 1100)), 1000),
        (deposit, 1250),
      ],
      current: 1250,
    );
    final whole = balanceSeries(h, now);
    expect(whole.cellMinutes, 1440);
    expect(kuteTrendWindow(whole, whole.spanFor(BalanceRange.day)).values,
        hasLength(lessThanOrEqualTo(5)));
    final d = drawn(h, BalanceRange.day);
    expect(d.times.length, 26);
    expect(d.values.first, 1000);
    expect(d.values.where((v) => v == 1250).length, 6);
    // The other ranges are untouched by asking for them by name.
    for (final r in BalanceRange.values) {
      if (r == BalanceRange.day) continue;
      final s = balanceSeries(h, now, range: r);
      expect(s.cellMinutes, whole.cellMinutes, reason: '$r');
      expect(s.values, whole.values, reason: '$r');
      expect(s.times, whole.times, reason: '$r');
    }
  });

  test('a history shorter than a day keeps its own grid: its whole line', () {
    // First money six hours ago: an hour of lead-in, then it.
    final deposit = ago(const Duration(hours: 6));
    final h =
        BalanceHistory(opening: 0, changes: [(deposit, 5.02)], current: 5.02);
    final plain = balanceSeries(h, now);
    final day = balanceSeries(h, now, range: BalanceRange.day);
    expect(day.cellMinutes, 15);
    expect(day.times, plain.times);
    expect(day.values, plain.values);
    expect(day.times.first, deposit.subtract(const Duration(hours: 1)));
    // The day is the whole short history, as every longer range is.
    expect(day.spanFor(BalanceRange.day), day.extent);
    final d = drawn(h, BalanceRange.day);
    expect(d.values.first, 0);
    expect(d.values.last, 5.02);
    expect(drawn(h, BalanceRange.week).values, d.values);
  });

  test('first money just over a day ago: nothing, then the step', () {
    final deposit = ago(const Duration(hours: 23));
    final h =
        BalanceHistory(opening: 0, changes: [(deposit, 70)], current: 70);
    // Its lead-in reaches back past a day, so the day is its own grid.
    final d = drawn(h, BalanceRange.day);
    expect(d.times.first, ago(const Duration(days: 1)));
    expect(d.values.first, 0);
    expect(d.values[1], 0);
    expect(d.values[2], 70);
    expect(d.values.last, 70);
  });

  test('nothing on record: the day is flat at the balance now', () {
    const h = BalanceHistory(opening: 0, changes: [], current: 1200);
    final d = drawn(h, BalanceRange.day);
    expect(d.times.first, ago(const Duration(days: 1)));
    expect(d.values, everyElement(1200));
  });

  test('stepGridSeries: the day of a value that goes below zero', () {
    // A profit and loss: no floor, the value a day ago as the first point.
    final s = stepGridSeries(
      first: ago(const Duration(days: 300)),
      now: now,
      opening: 0,
      changes: [
        (ago(const Duration(days: 200)), 12),
        (ago(const Duration(hours: 30)), -4),
        (ago(const Duration(hours: 2, minutes: 30)), -9),
      ],
      current: -9,
      range: BalanceRange.day,
    );
    expect(s.cellMinutes, 60);
    expect(s.times.first, ago(const Duration(days: 1)));
    expect(s.values.first, -4);
    expect(s.values.last, -9);
    expect(s.values.where((v) => v == -9).length, 4);
    // Without the range, the grid from [first].
    final whole = stepGridSeries(
      first: ago(const Duration(days: 300)),
      now: now,
      opening: 0,
      changes: [(ago(const Duration(days: 200)), 12)],
      current: 12,
    );
    expect(whole.times.first, ago(const Duration(days: 300)));
  });
}
