// lib/models/balance_worth.dart
//
// WHAT A BALANCE WAS WORTH, MOMENT BY MOMENT (founder, 10 December 2026,
// of the Bitcoin home's Balance chart, a flat line of sats over a scale:
// "the chart should display the euro value right? going up and down with
// the valuations"). A Balance chart of bitcoin is drawn in the display
// currency: each point of the line is the bitcoin held then at the price
// then, and its last point the bitcoin held now at the price now, so the
// line moves with the price while nothing is sent or received.
//
// [BalancePriceLine] is the price over time, from whatever samples the
// app already holds (coingecko_provider.dart: a year of daily prices, the
// past day every few minutes, the past week's four hour candles, the
// price now). A moment reads the newest sample at or before it: a price
// that was really published, never one drawn between two. A moment older
// than every sample reads the oldest (the feed keeps one year: a balance
// held before that is written at the first price known, the only one
// there is).

/// One price of the charted unit, at a moment.
typedef BalancePriceSample = ({DateTime at, double price});

/// A price over time, read at the newest sample at or before a moment.
class BalancePriceLine {
  BalancePriceLine(Iterable<BalancePriceSample> samples)
      : _samples = [
          for (final s in samples)
            if (s.price.isFinite && s.price > 0) s,
        ]..sort((a, b) => a.at.compareTo(b.at));

  final List<BalancePriceSample> _samples;

  /// No price at all: nothing can be valued.
  bool get isEmpty => _samples.isEmpty;

  /// How many samples it reads from.
  int get length => _samples.length;

  /// The price at [moment]: the newest sample at or before it, the oldest
  /// for a moment before them all. Zero with no sample.
  double at(DateTime moment) {
    if (_samples.isEmpty) return 0;
    var lo = 0;
    var hi = _samples.length - 1;
    if (moment.isBefore(_samples.first.at)) return _samples.first.price;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (_samples[mid].at.isAfter(moment)) {
        hi = mid - 1;
      } else {
        lo = mid;
      }
    }
    return _samples[lo].price;
  }
}

/// [values] (a balance at each of [times]) as what it was worth then:
/// each by the price of one unit at its moment, the last by [now] (the
/// price the rest of the screen shows).
List<double> balanceWorth(
  List<double> values,
  List<DateTime> times, {
  required double Function(DateTime moment) priceAt,
  required double now,
}) =>
    [
      for (var i = 0; i < values.length; i++)
        values[i] * (i == values.length - 1 ? now : priceAt(times[i])),
    ];
