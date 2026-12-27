// The crosshair's date on a candle chart: a daily or weekly candle shows
// its day WITH the year and no time of day (founder, 1 December 2026: a
// weekly candle of 2019 read "Oct 10 01:00").

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/charts/kute_chart_format.dart';

void main() {
  final now = DateTime(2026, 12, 1);

  test('a weekly candle: the day and the year, no time', () {
    expect(
      kuteChartCandleMoment(
          DateTime(2019, 10, 10, 1), const Duration(days: 7), null,
          now: now),
      'Oct 10, 2019',
    );
  });

  test('a daily candle of this year still shows its year', () {
    expect(
      kuteChartCandleMoment(
          DateTime(2026, 3, 4), const Duration(hours: 24), null,
          now: now),
      'Mar 4, 2026',
    );
  });

  test('an hourly candle of this year: the day and the time', () {
    expect(
      kuteChartCandleMoment(
          DateTime(2026, 11, 30, 14, 30), const Duration(hours: 1), null,
          now: now),
      'Nov 30 14:30',
    );
  });

  test('an hourly candle of another year adds the year', () {
    expect(
      kuteChartCandleMoment(
          DateTime(2025, 10, 10, 14, 30), const Duration(hours: 4), null,
          now: now),
      contains('2025'),
    );
  });
}
