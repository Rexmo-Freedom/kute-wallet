// The open positions' P&L over time (models/open_pnl_history.dart): each
// position from its own entry (its fills or trades), 0 before it was
// opened, a short's sign, the sum laid on the Balance charts' grid ending
// on the sum now, the ranges clipping it and the range it opens on.

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/balance_history.dart';
import 'package:kute/models/hyperliquid_market.dart' show HlFill;
import 'package:kute/models/hyperliquid_model.dart' show HyperliquidCandle;
import 'package:kute/models/open_pnl_history.dart';
import 'package:kute/models/portfolio_performance.dart'
    show PortfolioPnlPoint, PredictionRecord;
import 'package:kute/screens/shared/charts/kute_trend_window.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show Activity;

final _now = DateTime(2026, 11, 6, 12);

DateTime _ago(Duration d) => _now.subtract(d);

HlFill _fill(String coin, Duration ago,
        {required bool buy,
        required double sz,
        required double px,
        double? start}) =>
    HlFill(
      coin: coin,
      px: px,
      sz: sz,
      side: buy ? 'B' : 'A',
      time: _ago(ago).millisecondsSinceEpoch,
      closedPnl: 0,
      fee: 0,
      feeToken: 'USDC',
      oid: ago.inMinutes,
      hash: '0x$coin${ago.inMinutes}',
      dir: '',
      cloid: null,
      startPosition: start,
    );

Activity _trade(String token, Duration ago,
        {required String side, required double size, required double price}) =>
    Activity(
      proxyWallet: '0xself',
      timestamp: _ago(ago).millisecondsSinceEpoch ~/ 1000,
      conditionId: '0xc',
      type: 'TRADE',
      size: size,
      usdcSize: size * price,
      transactionHash: '0x${ago.inMinutes}',
      price: price,
      asset: token,
      side: side,
    );

/// Hourly prices over [days] ending now: [at] gives each one's price.
List<OpenPnlPrice> _hourly(int days, double Function(DateTime) at) => [
      for (var h = days * 24; h >= 0; h--)
        (_ago(Duration(hours: h)), at(_ago(Duration(hours: h)))),
    ];

void main() {
  group('a Hyperliquid perp from its fills', () {
    test(
        'from the fill that opened it: an increase moves the average entry, '
        'a reduction keeps it, the last stretch is the position as the '
        'venue reports it', () {
      final steps = hlPerpOpenSteps(
        coin: 'BTC',
        szi: 0.15,
        entryPx: 61000,
        fills: [
          // An older position, closed: not the one held now.
          _fill('BTC', const Duration(days: 20),
              buy: true, sz: 0.1, px: 50000, start: 0),
          _fill('BTC', const Duration(days: 18),
              buy: false, sz: 0.1, px: 52000, start: 0.1),
          // Another market's fills are not this position's.
          _fill('ETH', const Duration(days: 9),
              buy: true, sz: 1, px: 3000, start: 0),
          // The open, an increase, a reduction.
          _fill('BTC', const Duration(days: 10),
              buy: true, sz: 0.1, px: 60000, start: 0),
          _fill('BTC', const Duration(days: 5),
              buy: true, sz: 0.1, px: 63000, start: 0.1),
          _fill('BTC', const Duration(days: 2),
              buy: false, sz: 0.05, px: 64000, start: 0.2),
        ],
      )!;
      expect(steps.map((s) => s.at),
          [for (final d in [10, 5, 2]) _ago(Duration(days: d))]);
      expect(steps[0].qty, 0.1);
      expect(steps[0].entry, 60000);
      expect(steps[1].qty, closeTo(0.2, 1e-12));
      expect(steps[1].entry, closeTo(61500, 1e-6));
      // The last stretch: the venue's own size and entry.
      expect(steps[2].qty, 0.15);
      expect(steps[2].entry, 61000);
    });

    test('a short: its quantity is negative, so a fall is its gain', () {
      final steps = hlPerpOpenSteps(
        coin: 'ETH',
        szi: -2,
        entryPx: 3000,
        fills: [
          _fill('ETH', const Duration(days: 3),
              buy: false, sz: 2, px: 3000, start: 0),
        ],
      )!;
      final leg = OpenPnlLeg(
          key: openPnlKeyPerp('ETH'),
          steps: steps,
          prices: [
            (_ago(const Duration(days: 2)), 2900.0),
            (_ago(const Duration(days: 1)), 3100.0),
          ]);
      expect(leg.valueAt(_ago(const Duration(days: 2))), closeTo(200, 1e-9));
      expect(leg.valueAt(_ago(const Duration(days: 1))), closeTo(-200, 1e-9));
    });

    test('a flip opens the position held now at the flipping fill', () {
      final steps = hlPerpOpenSteps(
        coin: 'SOL',
        szi: -5,
        entryPx: 150,
        fills: [
          _fill('SOL', const Duration(days: 4),
              buy: true, sz: 5, px: 140, start: 0),
          // Long 5 to short 5 in one fill.
          _fill('SOL', const Duration(days: 1),
              buy: false, sz: 10, px: 150, start: 5),
        ],
      )!;
      expect(steps.single.at, _ago(const Duration(days: 1)));
      expect(steps.single.qty, -5);
    });

    test('no fill that opened it (older than the fills kept): not charted',
        () {
      expect(
          hlPerpOpenSteps(
            coin: 'BTC',
            szi: 0.2,
            entryPx: 60000,
            fills: [
              _fill('BTC', const Duration(days: 1),
                  buy: true, sz: 0.1, px: 62000, start: 0.1),
            ],
          ),
          isNull);
      expect(
          hlPerpOpenSteps(
              coin: 'BTC', szi: 0.2, entryPx: 60000, fills: const []),
          isNull);
    });
  });

  group('a Polymarket position from its trades', () {
    test(
        'from the first buy after the holding was last empty, the average '
        'price moving on each buy; the last stretch is the Data API\'s', () {
      final steps = polyOpenSteps(
        tokenId: 'yes',
        size: 15,
        avgPrice: 0.45,
        activities: [
          _trade('yes', const Duration(days: 30),
              side: 'BUY', size: 10, price: 0.2),
          _trade('yes', const Duration(days: 25),
              side: 'SELL', size: 10, price: 0.3),
          _trade('yes', const Duration(days: 8),
              side: 'BUY', size: 10, price: 0.4),
          _trade('other', const Duration(days: 7),
              side: 'BUY', size: 99, price: 0.9),
          _trade('yes', const Duration(days: 6),
              side: 'BUY', size: 10, price: 0.6),
          _trade('yes', const Duration(days: 3),
              side: 'SELL', size: 5, price: 0.7),
        ],
      )!;
      expect(steps.map((s) => s.at),
          [for (final d in [8, 6, 3]) _ago(Duration(days: d))]);
      expect(steps[0].qty, 10);
      expect(steps[0].entry, closeTo(0.4, 1e-12));
      expect(steps[1].qty, 20);
      expect(steps[1].entry, closeTo(0.5, 1e-12));
      expect(steps[2].qty, 15);
      expect(steps[2].entry, 0.45);
    });

    test('a history that does not add up to the shares held: no steps', () {
      expect(
          polyOpenSteps(
            tokenId: 'yes',
            size: 40,
            avgPrice: 0.45,
            activities: [
              _trade('yes', const Duration(days: 2),
                  side: 'BUY', size: 10, price: 0.4),
            ],
          ),
          isNull);
    });
  });

  group('the sum', () {
    // A long BTC perp opened 20 days ago (0.1 at 60,000) and a prediction
    // bought 5 days ago (10 shares at 0.40); BTC rises 100 an hour, the
    // prediction's price 0.01 a day.
    final btc = OpenPnlLeg(
      key: openPnlKeyPerp('BTC'),
      steps: [OpenPnlStep(_ago(const Duration(days: 20)), 0.1, 60000)],
      prices: _hourly(
          30,
          (t) =>
              60000 +
              100 *
                  t
                      .difference(_ago(const Duration(days: 20)))
                      .inHours
                      .toDouble()),
    );
    final yes = OpenPnlLeg(
      key: 'pm:yes',
      steps: [OpenPnlStep(_ago(const Duration(days: 5)), 10, 0.4)],
      prices: _hourly(
          10,
          (t) =>
              0.4 +
              0.01 *
                  t.difference(_ago(const Duration(days: 5))).inHours / 24),
    );
    final legs = [btc, yes];

    test('a position opened mid-range adds nothing before its entry', () {
      final before = _ago(const Duration(days: 6));
      expect(yes.valueAt(before), 0);
      expect(openPnlValueAt(legs, before), btc.valueAt(before));
      final after = _ago(const Duration(days: 4));
      expect(yes.valueAt(after), closeTo(10 * 0.01, 1e-9));
      expect(openPnlValueAt(legs, after),
          closeTo(btc.valueAt(after) + yes.valueAt(after), 1e-9));
      // Nothing before the oldest open.
      expect(openPnlValueAt(legs, _ago(const Duration(days: 25))), 0);
    });

    test('the changes are the legs added at each moment', () {
      final changes = openPnlChanges(legs, _now);
      expect(changes.first.$1, _ago(const Duration(days: 20)));
      for (final (t, v) in changes) {
        expect(v, closeTo(openPnlValueAt(legs, t), 1e-6), reason: '$t');
      }
      expect(changes.last.$1, _now);
    });

    test(
        'the grid: from a lead-in at 0 before the oldest open, every point '
        'the sum then, the last the sum now', () {
      final series = openPnlSeries(legs, _now)!;
      expect(series.times.first.isBefore(_ago(const Duration(days: 20))),
          isTrue);
      expect(series.values.first, 0);
      expect(series.values.last, closeTo(openPnlValueAt(legs, _now), 1e-9));
      expect(series.times.last, _now);
      for (var i = 0; i < series.length; i += 97) {
        expect(series.values[i],
            closeTo(openPnlValueAt(legs, series.times[i]), 1e-6),
            reason: '${series.times[i]}');
      }
      expect(openPnlSeries(const [], _now), isNull);
    });

    test(
        'the ranges clip it, ending now; the row offers the fixed ranges '
        'shorter than the history, then ALL', () {
      final series = openPnlSeries(legs, _now)!;
      final week = kuteTrendWindow(series, series.spanFor(BalanceRange.week));
      expect(week.times.first.isBefore(_ago(const Duration(days: 7))),
          isFalse);
      expect(week.times.first.isAfter(_ago(const Duration(days: 7, hours: 1))),
          isTrue);
      expect(week.values.last, series.values.last);
      // A week's window starts where the line was then, not at 0.
      expect(week.values.first, greaterThan(0));
      final all = kuteTrendWindow(series, series.spanFor(BalanceRange.all));
      expect(all.times.first, series.times.first);
      expect(all.values.first, 0);
      // Founder, 7 November 2026: the ranges up to the first that covers
      // the history are offered, that one (it would draw ALL's window) and
      // the longer ones are not; ALL always.
      List<String> offered(int days) => [
            for (final r in openPnlRanges(_ago(Duration(days: days)), _now))
              r.label
          ];
      // 1D first (founder, 10 December 2026: "have a 1d scale horizon so
      // we can see by hour"), by the same rule.
      expect(offered(10), ['1D', '1W', 'ALL']);
      expect(offered(50), ['1D', '1W', '1M', 'ALL']);
      expect(offered(20), ['1D', '1W', 'ALL']);
      expect(offered(60), ['1D', '1W', '1M', 'ALL']);
      // No 3M (founder, 10 December 2026: "i also do not want the 3M
      // options"): between a month and a year the row stops at 1M.
      expect(offered(100), ['1D', '1W', '1M', 'ALL']);
      expect(offered(365), ['1D', '1W', '1M', 'ALL']);
      expect(offered(400), ['1D', '1W', '1M', '1Y', 'ALL']);
      // Under a week: the day and ALL; a range exactly as long as the
      // history is not offered.
      expect(offered(3), ['1D', 'ALL']);
      expect(offered(7), ['1D', 'ALL']);
      expect(offered(30), ['1D', '1W', 'ALL']);
      // Under a day, exactly a day, or nothing charted: nothing to pick
      // but ALL.
      expect(offered(1), ['ALL']);
      expect(openPnlRanges(_ago(const Duration(hours: 20)), _now),
          [BalanceRange.all]);
      expect(openPnlRanges(_ago(const Duration(hours: 25)), _now),
          [BalanceRange.day, BalanceRange.all]);
      expect(openPnlRanges(null, _now), [BalanceRange.all]);
      // A range not offered draws as ALL; one offered as itself.
      final young = openPnlRanges(_ago(const Duration(days: 10)), _now);
      expect(openPnlRangeShown(BalanceRange.year, young), BalanceRange.all);
      expect(openPnlRangeShown(BalanceRange.month, young), BalanceRange.all);
      expect(openPnlRangeShown(BalanceRange.week, young), BalanceRange.week);
      expect(openPnlRangeShown(BalanceRange.day, young), BalanceRange.day);
      expect(openPnlRangeShown(BalanceRange.all, young), BalanceRange.all);
      final hours = openPnlRanges(_ago(const Duration(hours: 20)), _now);
      expect(openPnlRangeShown(BalanceRange.day, hours), BalanceRange.all);
    });
  });

  test('candles read as prices: the first open, then each close', () {
    final open = _ago(const Duration(hours: 2));
    final prices = openPnlCandlePrices([
      HyperliquidCandle(
          openTime: open,
          closeTime: open.add(const Duration(hours: 1)),
          open: 100,
          high: 110,
          low: 90,
          close: 105,
          volume: 1),
      HyperliquidCandle(
          openTime: open.add(const Duration(hours: 1)),
          // Still running.
          closeTime: _now.add(const Duration(minutes: 30)),
          open: 105,
          high: 120,
          low: 100,
          close: 118,
          volume: 1),
    ], _now);
    expect(prices, [
      (open, 100.0),
      (open.add(const Duration(hours: 1)), 105.0),
      (_now, 118.0),
    ]);
    // A finer recent history laid over a coarse one's end.
    expect(
        openPnlMergePrices(
            [(_ago(const Duration(days: 3)), 1.0), (_ago(const Duration(days: 1)), 2.0)],
            [(_ago(const Duration(days: 2)), 3.0)]),
        [(_ago(const Duration(days: 3)), 1.0), (_ago(const Duration(days: 2)), 3.0)]);
  });

  group('the whole P&L history (the P&L and Activity heroes)', () {
    test(
        'a perp\'s whole history from its fills: the average moving on an '
        'increase, a reduction realising (price − entry) on what it closes, '
        'a flip closing one side and opening the other, every dollar fee out '
        'of the realised; flat between', () {
      HlFill fee(HlFill f, double fee) => HlFill(
          coin: f.coin,
          px: f.px,
          sz: f.sz,
          side: f.side,
          time: f.time,
          closedPnl: 0,
          fee: fee,
          feeToken: 'USDC',
          oid: f.oid,
          hash: f.hash,
          dir: f.dir,
          cloid: null,
          startPosition: f.startPosition);
      final fills = [
        // Long 1 at 100, then 1 more at 110 (average 105).
        fee(_fill('ETH', const Duration(days: 10), buy: true, sz: 1, px: 100,
            start: 0), 0.1),
        _fill('ETH', const Duration(days: 9), buy: true, sz: 1, px: 110,
            start: 1),
        // Half sold at 115: +10 realised, the average kept.
        _fill('ETH', const Duration(days: 8), buy: false, sz: 1, px: 115,
            start: 2),
        // Flipped: 3 sold at 95: the long's 1 closes (−10), short 2 at 95.
        _fill('ETH', const Duration(days: 7), buy: false, sz: 3, px: 95,
            start: 1),
        // Closed at 90: +10.
        _fill('ETH', const Duration(days: 6), buy: true, sz: 2, px: 90,
            start: -2),
      ];
      final h = hlPerpHistory(coin: 'ETH', fills: fills)!;
      expect(h.assumedEntry, isFalse);
      expect(h.steps, [
        OpenPnlStep(_ago(const Duration(days: 10)), 1, 100),
        OpenPnlStep(_ago(const Duration(days: 9)), 2, 105),
        OpenPnlStep(_ago(const Duration(days: 8)), 1, 105),
        OpenPnlStep(_ago(const Duration(days: 7)), -2, 95),
        OpenPnlStep(_ago(const Duration(days: 6)), 0, 0),
      ]);
      final realised = [for (final r in h.realised) r.$2];
      expect(realised[0], closeTo(-0.1, 1e-9));
      expect(realised[1], closeTo(-0.1, 1e-9));
      expect(realised[2], closeTo(9.9, 1e-9));
      expect(realised[3], closeTo(-0.1, 1e-9));
      expect(realised[4], closeTo(9.9, 1e-9));
      // Marked between fills, flat after: the leg at a moment.
      final leg = OpenPnlLeg(
          key: openPnlKeyPerp('ETH'),
          steps: h.steps,
          prices: _hourly(12, (_) => 100),
          realised: h.realised);
      expect(leg.valueAt(_ago(const Duration(days: 11))), 0);
      // Long 2 at 105 marked at 100: −10, the fee paid.
      expect(leg.valueAt(_ago(const Duration(days: 8, hours: 12))),
          closeTo(-10.1, 1e-9));
      // Short 2 at 95 marked at 100: −10, after −0.1 realised.
      expect(leg.valueAt(_ago(const Duration(days: 6, hours: 12))),
          closeTo(-10.1, 1e-9));
      expect(leg.valueAt(_now), closeTo(9.9, 1e-9));
    });

    test(
        'held now: the last stretch is the venue\'s own size and entry; '
        'held before the first fill read: marked from that fill\'s price', () {
      final open = hlPerpHistory(
          coin: 'BTC',
          fills: [
            _fill('BTC', const Duration(days: 3), buy: true, sz: 0.1, px: 60000,
                start: 0),
          ],
          szi: 0.1,
          entryPx: 60010)!;
      expect(open.steps.single, OpenPnlStep(_ago(const Duration(days: 3)), 0.1, 60010));
      final older = hlPerpHistory(
          coin: 'BTC',
          fills: [
            // 0.2 held before this, its entry unknown: reduced at 61,000.
            _fill('BTC', const Duration(days: 3), buy: false, sz: 0.1,
                px: 61000, start: 0.2),
          ],
          szi: 0.1,
          entryPx: 58000)!;
      expect(older.assumedEntry, isTrue);
      // Its moves from the mark on: nothing realised selling at the mark,
      // and the stretch kept on the mark, never the venue's older entry.
      expect(older.realised.single.$2, 0);
      expect(older.steps.single, OpenPnlStep(_ago(const Duration(days: 3)), 0.1, 61000));
      expect(hlPerpHistory(coin: 'SOL', fills: const []), isNull);
    });

    test('spot pairs: the venue\'s closedPnl less dollar fees, by pair', () {
      HlFill spot(String coin, Duration ago, double closed, double fee,
              String token) =>
          HlFill(
              coin: coin,
              px: 1,
              sz: 10,
              side: closed == 0 ? 'B' : 'A',
              time: _ago(ago).millisecondsSinceEpoch,
              closedPnl: closed,
              fee: fee,
              feeToken: token,
              oid: ago.inMinutes,
              hash: '0x$coin${ago.inMinutes}',
              dir: closed == 0 ? 'Buy' : 'Sell',
              cloid: null);
      final r = hlSpotRealised([
        // A buy's fee is in the token bought: not dollars.
        spot('@107', const Duration(days: 4), 0, 0.01, 'HYPE'),
        spot('@107', const Duration(days: 2), 5, 0.2, 'USDC'),
        spot('PURR/USDC', const Duration(days: 1), -1, 0.1, 'USDC'),
        // A perp fill is no spot pair's.
        _fill('BTC', const Duration(days: 1), buy: true, sz: 1, px: 1),
      ]);
      expect(r.keys.toSet(), {'@107', 'PURR/USDC'});
      expect(r['@107']!.single.$2, closeTo(4.8, 1e-9));
      expect(r['PURR/USDC']!.single.$2, closeTo(-1.1, 1e-9));
    });

    test(
        'predictions: each one\'s realised P&L as Polymarket books it, at '
        'its last event; nothing realised or no moment: none', () {
      PredictionRecord rec(String token,
              {bool open = false,
              bool redeemable = false,
              double realised = 0,
              double unrealised = 0,
              Duration? last}) =>
          PredictionRecord(
              tokenId: token,
              open: open,
              redeemable: redeemable,
              size: open ? 10 : 0,
              totalSize: 10,
              avgPrice: 0.5,
              entryCostUsd: open ? 5 : 0,
              currentPrice: 0.6,
              realizedPnlUsd: realised,
              unrealizedPnlUsd: unrealised,
              lastEventAt: last == null ? null : _ago(last));
      final legs = polyRealisedLegs([
        rec('won', realised: 3, last: const Duration(days: 2)),
        // Resolved, waiting to be claimed: its payout.
        rec('claim',
            open: true,
            redeemable: true,
            realised: -1,
            unrealised: 5,
            last: const Duration(days: 1)),
        // Open, part sold: what it realised so far.
        rec('part', open: true, realised: 0.5, last: const Duration(hours: 5)),
        rec('nothing', open: true, last: const Duration(hours: 1)),
        rec('when', realised: 2),
      ]);
      expect([for (final l in legs) l.key], [
        openPnlKeyRealised('pm:won'),
        openPnlKeyRealised('pm:claim'),
        openPnlKeyRealised('pm:part'),
      ]);
      expect([for (final l in legs) l.realised.single.$2], [3, 4, 0.5]);
      expect(legs.first.realised.single.$1, _ago(const Duration(days: 2)));
    });

    test(
        'a prediction the venue\'s last figure already counted, realised '
        'since, that its trades do NOT chart: the line counts it twice '
        'until the venue publishes again, and that is told apart', () {
      PredictionRecord rec(String token,
              {double realised = 0, Duration? first, Duration? last}) =>
          PredictionRecord(
              tokenId: token,
              open: false,
              redeemable: false,
              size: 0,
              totalSize: 100,
              avgPrice: 0.5,
              entryCostUsd: 0,
              currentPrice: 0.72,
              realizedPnlUsd: realised,
              unrealizedPnlUsd: 0,
              firstEntryAt: first == null ? null : _ago(first),
              lastEventAt: last == null ? null : _ago(last));
      // The snapshot eight hours back.
      final snapshot = _ago(const Duration(hours: 8));
      // Held then (+$20.00 in the venue's figure), sold two hours back at
      // +$22.00.
      final sold = rec('sold',
          realised: 22,
          first: const Duration(days: 10),
          last: const Duration(hours: 2));
      expect(polyRealisedOverVenue([sold], snapshot), isTrue);
      // Charted from its own trades: counted once, nothing to tell apart,
      // and no realised step of its own.
      expect(polyRealisedOverVenue([sold], snapshot, charted: {'sold'}),
          isFalse);
      expect(polyRealisedLegs([sold], except: {'sold'}), isEmpty);
      final legs = polyRealisedLegs([sold]);
      final venue = openPnlVenueLeg(
          'venue:predictions',
          [
            PortfolioPnlPoint(
                timestamp: _ago(const Duration(days: 10)), pnlUsd: 0),
            PortfolioPnlPoint(timestamp: snapshot, pnlUsd: 20),
          ],
          legs)!;
      // The limit itself: the snapshot's +$20.00 held, the +$22.00 on top.
      expect(openPnlValueAt([...legs, venue], _ago(const Duration(hours: 3))),
          closeTo(20, 1e-9));
      expect(openPnlValueAt([...legs, venue], _ago(Duration.zero)),
          closeTo(42, 1e-9));

      // Bought and sold since the snapshot: the venue never counted it.
      expect(
          polyRealisedOverVenue([
            rec('round',
                realised: 3,
                first: const Duration(hours: 3),
                last: const Duration(hours: 2)),
          ], snapshot),
          isFalse);
      // Realised before the snapshot: in the venue's figure and in the
      // legs alike.
      expect(
          polyRealisedOverVenue([
            rec('old',
                realised: 3,
                first: const Duration(days: 10),
                last: const Duration(days: 2)),
          ], snapshot),
          isFalse);
      // Nothing realised.
      expect(
          polyRealisedOverVenue([
            rec('held',
                first: const Duration(days: 10),
                last: const Duration(hours: 2)),
          ], snapshot),
          isFalse);
      // No first entry on record: taken as held at the snapshot.
      expect(
          polyRealisedOverVenue(
              [rec('unknown', realised: 3, last: const Duration(hours: 2))],
              snapshot),
          isTrue);
    });

    group('a prediction charted from its own trades', () {
      PredictionRecord rec(String token,
              {bool open = false,
              bool redeemable = false,
              double size = 0,
              double avg = 0.4,
              double price = 0,
              double realised = 0,
              Duration first = const Duration(days: 10),
              Duration last = const Duration(hours: 2)}) =>
          PredictionRecord(
              tokenId: token,
              open: open,
              redeemable: redeemable,
              size: size,
              totalSize: 100,
              avgPrice: avg,
              entryCostUsd: size * avg,
              currentPrice: price,
              realizedPnlUsd: realised,
              unrealizedPnlUsd: size * (price - avg),
              firstEntryAt: _ago(first),
              lastEventAt: _ago(last));
      Activity claim(String token, Duration ago,
              {required double size, required double paid}) =>
          Activity(
            proxyWallet: '0xself',
            timestamp: _ago(ago).millisecondsSinceEpoch ~/ 1000,
            conditionId: '0xc',
            type: 'REDEEM',
            size: size,
            usdcSize: paid,
            transactionHash: '0x${ago.inMinutes}',
            price: 0,
            asset: token,
          );
      DateTime sec(Duration ago) => DateTime.fromMillisecondsSinceEpoch(
          _ago(ago).millisecondsSinceEpoch ~/ 1000 * 1000);
      // Polymarket's figures: nothing ten days back, then one 32 hours
      // back and one 8 hours back.
      List<PortfolioPnlPoint> points(double day, double last) => [
            PortfolioPnlPoint(
                timestamp: _ago(const Duration(days: 12)), pnlUsd: 0),
            PortfolioPnlPoint(
                timestamp: _ago(const Duration(hours: 32)), pnlUsd: day),
            PortfolioPnlPoint(
                timestamp: _ago(const Duration(hours: 8)), pnlUsd: last),
          ];
      // 100 shares bought at 40 cents ten days back: 55 cents 32 hours
      // back, 60 cents from 8 hours back, 61 cents from 3 hours back.
      final prices = _hourly(
          11,
          (t) => t.isBefore(_ago(const Duration(hours: 32)))
              ? 0.5
              : t.isBefore(_ago(const Duration(hours: 8)))
                  ? 0.55
                  : t.isBefore(_ago(const Duration(hours: 3)))
                      ? 0.6
                      : 0.61);

      test(
          'sold since the venue\'s last figure (+\$20.00 then, sold at '
          '+\$22.00): its shares at each moment\'s price, then what the '
          'sale realised. Counted once at every point: no step at the sale '
          'beyond what the price moved, and the end is the P&L now',
          () {
        final record = rec('gone', realised: 22);
        final figures = points(15, 20);
        expect(polyHeldOverObservation(record, figures), isTrue);
        final h = polyTokenHistory(
            tokenId: 'gone',
            size: 0,
            avgPrice: 0.4,
            realisedUsd: 22,
            activities: [
              _trade('gone', const Duration(hours: 2),
                  side: 'SELL', size: 100, price: 0.62),
              _trade('gone', const Duration(days: 10),
                  side: 'BUY', size: 100, price: 0.4),
            ])!;
        expect(h.steps, [
          OpenPnlStep(sec(const Duration(days: 10)), 100, 0.4),
          OpenPnlStep(sec(const Duration(hours: 2)), 0, 0),
        ]);
        expect(h.realised, [(sec(const Duration(hours: 2)), 22.0)]);
        final leg = OpenPnlLeg(
            key: openPnlKeyTraded('gone'),
            steps: h.steps,
            prices: prices,
            realised: h.realised);
        expect(openPnlTradedToken(leg.key), 'gone');
        final own = [leg, ...polyRealisedLegs([record], except: {'gone'})];
        expect(own, hasLength(1));
        // The venue's own leg holds nothing of it: its figures are the
        // leg's own at both moments.
        expect(openPnlVenueLeg('venue:predictions', figures, own), isNull);
        double at(Duration ago) => openPnlValueAt(own, _ago(ago));
        expect(at(const Duration(hours: 30)), closeTo(15, 1e-9));
        expect(at(const Duration(hours: 5)), closeTo(20, 1e-9));
        expect(at(const Duration(hours: 2, minutes: 30)), closeTo(21, 1e-9));
        // The sale: the one more cent a share it fetched, nothing else.
        expect(at(const Duration(hours: 1, minutes: 59)), closeTo(22, 1e-9));
        expect(at(const Duration(hours: 1)), closeTo(22, 1e-9));
        expect(at(Duration.zero), closeTo(22, 1e-9));
        // Every moment it moved, in order: never above what it made.
        final line = openPnlChanges(own, _ago(Duration.zero));
        expect(line.map((p) => p.$2).reduce(math.max), closeTo(22, 1e-9));
      });

      test(
          'the venue\'s figure a little off the prices read (its own mark '
          'at that moment): the difference is held as the venue\'s, the '
          'prediction still once', () {
        final h = polyTokenHistory(
            tokenId: 'gone',
            size: 0,
            avgPrice: 0.4,
            realisedUsd: 22,
            activities: [
              _trade('gone', const Duration(hours: 2),
                  side: 'SELL', size: 100, price: 0.62),
              _trade('gone', const Duration(days: 10),
                  side: 'BUY', size: 100, price: 0.4),
            ])!;
        final own = [
          OpenPnlLeg(
              key: openPnlKeyTraded('gone'),
              steps: h.steps,
              prices: prices,
              realised: h.realised),
        ];
        // The venue marked it +$20.30 where the prices read say +$20.00.
        final venue =
            openPnlVenueLeg('venue:predictions', points(15, 20.3), own)!;
        expect(venue.realised.last.$2, closeTo(0.3, 1e-9));
        expect(openPnlValueAt([...own, venue], _ago(const Duration(hours: 1))),
            closeTo(22.3, 1e-9));
      });

      test(
          'claimed: the market decided at \$1.00 six hours back (after the '
          'venue\'s figure), claimed two hours back. The line moves when it '
          'was decided and not at the claim', () {
        final decided = [
          for (final p in prices)
            (p.$1, p.$1.isBefore(_ago(const Duration(hours: 6))) ? p.$2 : 1.0),
        ];
        final h = polyTokenHistory(
            tokenId: 'won',
            size: 0,
            avgPrice: 0.4,
            realisedUsd: 60,
            activities: [
              claim('won', const Duration(hours: 2), size: 100, paid: 100),
              _trade('won', const Duration(days: 10),
                  side: 'BUY', size: 100, price: 0.4),
            ])!;
        expect(h.realised, [(sec(const Duration(hours: 2)), 60.0)]);
        final own = [
          OpenPnlLeg(
              key: openPnlKeyTraded('won'),
              steps: h.steps,
              prices: decided,
              realised: h.realised),
        ];
        final venue = openPnlVenueLeg('venue:predictions', points(15, 20), own);
        expect(venue, isNull);
        double at(Duration ago) => openPnlValueAt(own, _ago(ago));
        expect(at(const Duration(hours: 7)), closeTo(20, 1e-9));
        expect(at(const Duration(hours: 5)), closeTo(60, 1e-9));
        expect(at(const Duration(hours: 2, minutes: 1)), closeTo(60, 1e-9));
        expect(at(const Duration(hours: 1)), closeTo(60, 1e-9));
        expect(at(Duration.zero), closeTo(60, 1e-9));
      });

      test(
          'decided and waiting to be claimed: its shares held to now, at '
          'the venue\'s average price, nothing realised', () {
        final h = polyTokenHistory(
            tokenId: 'won',
            size: 100,
            avgPrice: 0.4,
            realisedUsd: 0,
            activities: [
              _trade('won', const Duration(hours: 4),
                  side: 'BUY', size: 40, price: 0.7),
              _trade('won', const Duration(days: 10),
                  side: 'BUY', size: 60, price: 0.2),
            ])!;
        expect(h.realised, isEmpty);
        expect(h.steps.last, OpenPnlStep(sec(const Duration(hours: 4)), 100, 0.4));
        expect(polyStepsBeforeHolding(h.steps), isEmpty);
      });

      test(
          'a prediction held now, partly sold before the venue\'s last '
          'figure and again since: each sale realises where it happened, '
          'the rest stays held. With the holding\'s own leg the position is '
          'once in the line; its one step at the last event counted the '
          'first sale twice', () {
        final activities = [
          _trade('part', const Duration(hours: 2),
              side: 'SELL', size: 40, price: 0.61),
          _trade('part', const Duration(days: 3),
              side: 'SELL', size: 20, price: 0.5),
          _trade('part', const Duration(days: 10),
              side: 'BUY', size: 100, price: 0.4),
        ];
        // The venue's account of it now: 40 shares, +$2.00 and +$8.40
        // realised. Its figures: 80 shares at 55 and at 60 cents over the
        // +$2.00.
        final record =
            rec('part', open: true, size: 40, price: 0.61, realised: 10.4);
        final figures = points(14, 18);
        expect(polyHeldOverObservation(record, figures), isTrue);
        final h = polyTokenHistory(
            tokenId: 'part',
            size: 40,
            avgPrice: 0.4,
            realisedUsd: 10.4,
            activities: activities)!;
        expect(h.steps, [
          OpenPnlStep(sec(const Duration(days: 10)), 100, 0.4),
          OpenPnlStep(sec(const Duration(days: 3)), 80, 0.4),
          OpenPnlStep(sec(const Duration(hours: 2)), 40, 0.4),
        ]);
        expect(h.realised.first.$1, sec(const Duration(days: 3)));
        expect(h.realised.first.$2, closeTo(2, 1e-9));
        expect(h.realised.last, (sec(const Duration(hours: 2)), 10.4));
        // Never sold out: the holding is the Positions chart's leg, this
        // one carries what was realised alone.
        expect(polyStepsBeforeHolding(h.steps), isEmpty);
        final holding = OpenPnlLeg(
            key: 'pm:part',
            steps: polyOpenSteps(
                tokenId: 'part',
                size: 40,
                avgPrice: 0.4,
                activities: activities)!,
            prices: prices);
        final own = [
          holding,
          OpenPnlLeg(
              key: openPnlKeyTraded('part'),
              steps: const [],
              prices: const [],
              realised: h.realised),
        ];
        expect(openPnlVenueLeg('venue:predictions', figures, own), isNull);
        double at(Duration ago) => openPnlValueAt(own, _ago(ago));
        expect(at(const Duration(hours: 5)), closeTo(18, 1e-9));
        expect(at(const Duration(hours: 2, minutes: 30)), closeTo(18.8, 1e-9));
        // 40 shares at 61 cents (+$8.40) and the +$10.40 realised: the
        // sale itself moved nothing.
        expect(at(const Duration(hours: 1)), closeTo(18.8, 1e-9));
        expect(at(Duration.zero), closeTo(18.8, 1e-9));
        // As it was: the whole +$10.40 at the last sale, over a venue
        // figure that already held the first sale's +$2.00.
        final before = [holding, ...polyRealisedLegs([record])];
        final rest = openPnlVenueLeg('venue:predictions', figures, before)!;
        expect(
            openPnlValueAt([...before, rest], _ago(const Duration(hours: 1))),
            closeTo(20.8, 1e-9));
      });

      test(
          'sold out once and bought again: the holding before is charted '
          'here to the moment it was sold out, the one held now is not', () {
        final h = polyTokenHistory(
            tokenId: 'again',
            size: 50,
            avgPrice: 0.6,
            realisedUsd: 10,
            activities: [
              _trade('again', const Duration(hours: 1),
                  side: 'BUY', size: 50, price: 0.6),
              _trade('again', const Duration(hours: 5),
                  side: 'SELL', size: 100, price: 0.5),
              _trade('again', const Duration(days: 10),
                  side: 'BUY', size: 100, price: 0.4),
            ])!;
        expect(polyStepsBeforeHolding(h.steps), [
          OpenPnlStep(sec(const Duration(days: 10)), 100, 0.4),
          OpenPnlStep(sec(const Duration(hours: 5)), 0, 0),
        ]);
        expect(h.realised, [(sec(const Duration(hours: 5)), 10.0)]);
      });

      test(
          'never guessed: trades that do not add up to the venue\'s own '
          'account of the prediction chart nothing', () {
        PolyTokenHistory? of(List<Activity> activities,
                {double size = 0, double realised = 22}) =>
            polyTokenHistory(
                tokenId: 'gone',
                size: size,
                avgPrice: 0.4,
                realisedUsd: realised,
                activities: activities);
        final buy = _trade('gone', const Duration(days: 10),
            side: 'BUY', size: 100, price: 0.4);
        final sell = _trade('gone', const Duration(hours: 2),
            side: 'SELL', size: 100, price: 0.62);
        expect(of([sell, buy]), isNotNull);
        // No trade of it at all, or its buy older than the history kept.
        expect(of(const []), isNull);
        expect(of([sell]), isNull);
        // The sale not in the history yet: shares left the venue says are
        // gone.
        expect(of([buy]), isNull);
        // The venue realised something else than the trades say.
        expect(of([sell, buy], realised: 30), isNull);
        // A cent of rounding is the venue's.
        expect(of([sell, buy], realised: 22.004)!.realised.last.$2, 22.004);
        // A row that is neither a buy, a sale nor a claim.
        expect(
            of([
              sell,
              Activity(
                  proxyWallet: '0xself',
                  timestamp: _ago(const Duration(days: 3))
                          .millisecondsSinceEpoch ~/
                      1000,
                  conditionId: '0xc',
                  type: 'CONVERSION',
                  size: 10,
                  usdcSize: 0,
                  transactionHash: '0xconv',
                  asset: 'gone'),
              buy,
            ]),
            isNull);
      });

      test(
          'a market with fees: the dollars each trade moved, so the average '
          'price and the realised P&L are the venue\'s own (a public '
          'account\'s five minute market, 10 December 2026)', () {
        Activity row(Duration ago, String side, double size, double price,
                double usdc) =>
            Activity(
                proxyWallet: '0xself',
                timestamp: _ago(ago).millisecondsSinceEpoch ~/ 1000,
                conditionId: '0xc',
                type: 'TRADE',
                size: size,
                usdcSize: usdc,
                transactionHash: '0x${ago.inMinutes}',
                price: price,
                asset: 'fee',
                side: side);
        // Bought at 90 cents for $30.15, sold at 58 cents for $18.93; the
        // venue: average 90.44 cents, −$11.2211 realised.
        final h = polyTokenHistory(
            tokenId: 'fee',
            size: 0,
            avgPrice: 0.9044,
            realisedUsd: -11.2211,
            activities: [
              row(const Duration(hours: 2), 'SELL', 33.33, 0.58, 18.92545),
              row(const Duration(hours: 3), 'BUY', 33.33333, 0.9, 30.149987),
            ])!;
        expect(h.steps.first.entry, closeTo(0.9045, 1e-4));
        expect(h.steps.last.qty, 0);
        expect(h.realised.single.$2, -11.2211);
        // At the quoted prices it would be −$10.67: not the venue's.
        expect(
            polyTokenHistory(
                tokenId: 'fee',
                size: 0,
                avgPrice: 0.9,
                realisedUsd: -10.6656,
                activities: [
                  row(const Duration(hours: 2), 'SELL', 33.33, 0.58, 18.92545),
                  row(const Duration(hours: 3), 'BUY', 33.33333, 0.9,
                      30.149987),
                ]),
            isNull);
      });

      test(
          'which predictions: held when the venue published a figure, with '
          'an event after it', () {
        final figures = points(15, 20);
        // Bought and sold between two figures: never in one.
        expect(
            polyHeldOverObservation(
                rec('round',
                    first: const Duration(hours: 5),
                    last: const Duration(hours: 2)),
                figures),
            isFalse);
        // Sold between the two figures: the first one counted it.
        expect(
            polyHeldOverObservation(
                rec('mid', last: const Duration(hours: 20)), figures),
            isTrue);
        // No figure at all.
        expect(polyHeldOverObservation(rec('gone'), const []), isFalse);
      });
    });

    test(
        'the venue\'s own P&L under the legs: at each of its observations '
        'the line is the venue\'s figure, what the legs do not carry held to '
        'the next; with no legs, the venue\'s line', () {
      final leg = OpenPnlLeg(
          key: 'x',
          steps: const [],
          prices: const [],
          realised: [(_ago(const Duration(days: 5)), 10.0)]);
      PortfolioPnlPoint at(Duration d, double v) =>
          PortfolioPnlPoint(timestamp: _ago(d), pnlUsd: v);
      final points = [
        at(const Duration(days: 30), 0),
        at(const Duration(days: 20), 1),
        at(const Duration(days: 3), 11.5),
        at(const Duration(days: 1), 11.5),
      ];
      final venue = openPnlVenueLeg('venue:trading', points, [leg])!;
      // Leading zero left out; unchanged moves left out.
      expect(venue.realised, [
        (_ago(const Duration(days: 20)), 1.0),
        (_ago(const Duration(days: 3)), 1.5),
      ]);
      final legs = [leg, venue];
      for (final p in points.skip(1)) {
        expect(openPnlValueAt(legs, p.timestamp), closeTo(p.pnlUsd, 1e-9));
      }
      // Between observations the legs move it.
      expect(openPnlValueAt(legs, _ago(const Duration(days: 4))), 11);
      final alone = openPnlVenueLeg('venue:trading', points, const [])!;
      expect([for (final r in alone.realised) r.$2], [1, 11.5]);
      expect(openPnlVenueLeg('v', [at(const Duration(days: 2), 0)], const []),
          isNull);
    });

    test(
        'a range longer than the history is ALL: the whole line from its '
        'lead-in, never a flat stretch before it; a range inside the line '
        'is its own window', () {
      // Founder, 7 November 2026 (1Y on positions two days old: a long
      // flat line, a spike at the end): "use ALL like it was before".
      final legs = [
        OpenPnlLeg(
            key: 'a',
            steps: [OpenPnlStep(_ago(const Duration(days: 2)), 1, 10)],
            prices: _hourly(3, (_) => 12)),
      ];
      final oldest = openPnlOldest(legs, _now);
      final series = openPnlSeries(legs, _now)!;
      final all = openPnlRangeWindow(
          series: series,
          legs: legs,
          oldest: oldest,
          now: _now,
          range: BalanceRange.all);
      expect(all.times.first, series.times.first);
      expect(all.values.first, 0);
      expect(all.values.last, closeTo(2, 1e-9));
      // The lead-in alone before the oldest entry: a twelfth of the line.
      expect(
          all.times.first.isAfter(_ago(const Duration(days: 2, hours: 5))),
          isTrue);
      // Two days of history: the day is its own window, every longer
      // range is ALL's.
      for (final r in BalanceRange.values) {
        if (r == BalanceRange.day) continue;
        final w = openPnlRangeWindow(
            series: series, legs: legs, oldest: oldest, now: _now, range: r);
        expect(w.times, all.times, reason: r.label);
        expect(w.values, all.values, reason: r.label);
        expect(w.daily, all.daily, reason: r.label);
      }
      expect(openPnlRanges(oldest, _now), [BalanceRange.day, BalanceRange.all]);
      final day = openPnlRangeWindow(
          series: series,
          legs: legs,
          oldest: oldest,
          now: _now,
          range: BalanceRange.day);
      expect(day.times.first, _ago(const Duration(days: 1)));
      expect(day.times.last, _now);
      expect(day.daily, isFalse);

      // Positions twenty hours old: the day is not offered and draws ALL.
      final fresh = [
        OpenPnlLeg(
            key: 'f',
            steps: [OpenPnlStep(_ago(const Duration(hours: 20)), 1, 10)],
            prices: _hourly(1, (_) => 12)),
      ];
      final freshOldest = openPnlOldest(fresh, _now);
      final freshSeries = openPnlSeries(fresh, _now)!;
      ({List<double> values, List<DateTime> times, bool daily}) freshWindow(
              BalanceRange r) =>
          openPnlRangeWindow(
              series: freshSeries,
              legs: fresh,
              oldest: freshOldest,
              now: _now,
              range: r);
      expect(openPnlRanges(freshOldest, _now), [BalanceRange.all]);
      expect(freshWindow(BalanceRange.day).times,
          freshWindow(BalanceRange.all).times);
      expect(freshWindow(BalanceRange.day).times.first,
          freshSeries.times.first);

      // Forty days: 1W and 1M are their own windows (as the Balance
      // charts clip them), 1Y is ALL's, the whole line.
      final long = [
        OpenPnlLeg(
            key: 'b',
            steps: [OpenPnlStep(_ago(const Duration(days: 40)), 1, 10)],
            prices: _hourly(41, (t) => 10 + t.hour / 10)),
      ];
      final longOldest = openPnlOldest(long, _now);
      final longSeries = openPnlSeries(long, _now)!;
      ({List<double> values, List<DateTime> times, bool daily}) window(
              BalanceRange r) =>
          openPnlRangeWindow(
              series: longSeries,
              legs: long,
              oldest: longOldest,
              now: _now,
              range: r);
      for (final r in const [BalanceRange.week, BalanceRange.month]) {
        final clipped =
            kuteTrendWindow(longSeries, longSeries.spanFor(r));
        expect(window(r).values, clipped.values, reason: r.label);
        expect(window(r).times, clipped.times, reason: r.label);
        expect(
            window(r)
                .times
                .first
                .difference(_now.subtract(r.duration!))
                .inHours
                .abs(),
            lessThanOrEqualTo(24),
            reason: r.label);
      }
      final longAll = window(BalanceRange.all);
      expect(longAll.times.first, longSeries.times.first);
      for (final r in const [BalanceRange.year]) {
        expect(window(r).times, longAll.times, reason: r.label);
        expect(window(r).values, longAll.values, reason: r.label);
      }
      expect(openPnlRanges(longOldest, _now), [
        BalanceRange.day,
        BalanceRange.week,
        BalanceRange.month,
        BalanceRange.all,
      ]);
      // Each range offered a window of its own.
      expect(
          {
            for (final r in openPnlRanges(longOldest, _now))
              window(r).times.first
          },
          hasLength(4));
    });

    test(
        '1D: the last 24 hours at each hour\'s close, read off the marks, '
        'whatever grid the whole line is on', () {
      // Founder, 10 December 2026: "have a 1d scale horizon so we can see
      // by hour". A position held three years: the whole line's grid is a
      // day apart, which would leave a day window two points.
      DateTime hour(int h) => _ago(Duration(hours: h));
      final legs = [
        OpenPnlLeg(
          key: 'old',
          steps: [OpenPnlStep(_ago(const Duration(days: 1100)), 2, 10)],
          // The venue's marks: daily long ago, hourly over the last days
          // (openPnlCandlePlan), each hour its own price.
          prices: [
            for (var d = 1100; d > 3; d -= 1)
              (_ago(Duration(days: d)), 10 + d / 1000),
            for (var h = 72; h >= 1; h--) (hour(h), 20 + (h % 7) - h / 10),
          ],
          realised: [
            (_ago(const Duration(days: 900)), 5),
            // A close inside the day, between two hours.
            (_ago(const Duration(hours: 5, minutes: 20)), 9),
          ],
        ),
      ];
      final oldest = openPnlOldest(legs, _now);
      final whole = openPnlSeries(legs, _now)!;
      expect(whole.cellMinutes, 1440);
      // Off the whole line a day would be its last two points.
      expect(kuteTrendWindow(whole, whole.spanFor(BalanceRange.day)).values,
          hasLength(lessThanOrEqualTo(3)));

      final day = openPnlRangeWindow(
          series: whole,
          legs: legs,
          oldest: oldest,
          now: _now,
          range: BalanceRange.day);
      // _now is on the hour: where the day starts, 23 hours' closes, now.
      expect(day.times, [for (var h = 24; h >= 0; h--) hour(h)]);
      expect(day.daily, isFalse);
      for (var i = 0; i < day.times.length; i++) {
        expect(day.values[i], closeTo(openPnlValueAt(legs, day.times[i]), 1e-9),
            reason: '${day.times[i]}');
      }
      // The hours differ: a line that moves, never one value held.
      expect(day.values.toSet().length, greaterThan(20));
      // The close at 06:40 is in from the 07:00 point on.
      final before = day.values[day.times.indexOf(hour(6))];
      final after = day.values[day.times.indexOf(hour(5))];
      expect(
          after - before,
          closeTo(
              4 +
                  2 *
                      ((20 + (5 % 7) - 5 / 10) - (20 + (6 % 7) - 6 / 10)),
              1e-9));

      // Off the hour, the first point is still exactly a day back and
      // the rest close on the hour.
      final offHour = _now.add(const Duration(minutes: 7));
      final off = openPnlRangeWindow(
          series: openPnlSeries(legs, offHour)!,
          legs: legs,
          oldest: oldest,
          now: offHour,
          range: BalanceRange.day);
      expect(off.times.first, offHour.subtract(const Duration(days: 1)));
      expect(off.times.last, offHour);
      expect(off.times.length, 26);
      for (final t in off.times.sublist(1, off.times.length - 1)) {
        expect(t.minute, 0, reason: '$t');
      }
    });
  });
}
