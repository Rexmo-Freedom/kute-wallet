import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/balance_worth.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 1);
  DateTime at(int hours) => t0.add(Duration(hours: hours));

  group('BalancePriceLine', () {
    test('a moment reads the newest sample at or before it, never one '
        'drawn between two; before them all, the oldest', () {
      final line = BalancePriceLine([
        (at: at(48), price: 300),
        (at: at(0), price: 100),
        (at: at(24), price: 200),
      ]);
      expect(line.length, 3);
      expect(line.at(at(-5)), 100);
      expect(line.at(at(0)), 100);
      expect(line.at(at(12)), 100);
      expect(line.at(at(24)), 200);
      expect(line.at(at(47)), 200);
      expect(line.at(at(48)), 300);
      expect(line.at(at(500)), 300);
    });

    test('a price that is not one is left out; none at all is zero', () {
      final line = BalancePriceLine([
        (at: at(0), price: 0),
        (at: at(1), price: double.nan),
        (at: at(2), price: -4),
        (at: at(3), price: 50),
      ]);
      expect(line.length, 1);
      expect(line.at(at(0)), 50);
      expect(BalancePriceLine(const []).isEmpty, isTrue);
      expect(BalancePriceLine(const []).at(at(0)), 0);
    });
  });

  test('balanceWorth: each point at the price then, the last at the price '
      'now', () {
    final line = BalancePriceLine([
      (at: at(0), price: 10),
      (at: at(24), price: 20),
    ]);
    expect(
        balanceWorth([2, 2, 3], [at(0), at(24), at(30)],
            priceAt: line.at, now: 25),
        [20, 40, 75]);
    expect(balanceWorth(const [], const [], priceAt: line.at, now: 25), isEmpty);
  });
}
