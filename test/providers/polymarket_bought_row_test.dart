// A prediction just bought, through the real trading notifier and the
// positions providers, with the Data API's lagging reads played by hand.
//
// Founder report (1 December 2026): "after placing prediction or
// hyperliquid bet, when it is still thinking it shows up and disappears
// constantly". The Data API's reads do not move forward together after a
// buy (one read lists the new holding, the next leaves it out or lists it
// at its size before the buy, the next lists it again), and refreshes run
// side by side after a fill (now, 3, 6 and 10 s, beside the poll), so an
// older read could land after a newer one. Each read replaced the list:
// the row came and went on every poll, on the Overview, the Portfolio and
// the Predictions tab, and the balance jumped with it.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show polymarketActivePositionsProvider;
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/services/polymarket/pending_fills.dart';
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show Position;

const _wallet = '0x00000000000000000000000000000000000000aa';
const _yes = 'rain-yes';

class _Pm extends PolymarketTradingNotifier {
  _Pm(this._state);

  final PolymarketTradingState _state;

  @override
  Future<PolymarketTradingState> build() async => _state;
}

Position _row(double size,
        {String asset = _yes, double price = .52, bool redeemable = false}) =>
    Position(
      proxyWallet: _wallet,
      asset: asset,
      conditionId: '0xc0nd-$asset',
      size: size,
      avgPrice: .52,
      initialValue: size * .52,
      currentValue: size * price,
      cashPnl: size * (price - .52),
      percentPnl: (price / .52 - 1) * 100,
      totalBought: size,
      realizedPnl: 0,
      percentRealizedPnl: 0,
      curPrice: price,
      redeemable: redeemable,
      title: 'Will it rain tomorrow?',
      slug: 'rain',
      eventSlug: 'rain-tomorrow',
      outcome: 'Yes',
      outcomeIndex: 0,
      oppositeOutcome: 'No',
      oppositeAsset: 'rain-no',
    );

PolymarketTradingState _state(List<Position> positions, {double cash = 20}) =>
    PolymarketTradingState(
      isAuthenticated: true,
      usdcBalance: cash,
      balanceKnown: true,
      openPositions: positions,
      walletAddress: '0x00000000000000000000000000000000000000ee',
      proxyWalletAddress: _wallet,
    );

ProviderContainer _container(List<Position> positions) => ProviderContainer(
      overrides: [
        polymarketTradingProvider.overrideWith(() => _Pm(_state(positions))),
      ],
    );

PolymarketTradingNotifier _notifier(ProviderContainer c) =>
    c.read(polymarketTradingProvider.notifier);

List<double> _sizes(ProviderContainer c) => [
      for (final p in c.read(polymarketActivePositionsProvider))
        if (p.tokenId == _yes) p.size
    ];

void main() {
  group('through the notifier', () {
    test(
        'bought, then reads that list it, leave it out, list it again: the '
        'row is listed from the first read that shows it, every read after',
        () async {
      final c = _container(const []);
      addTearDown(c.dispose);
      await c.read(polymarketTradingProvider.future);
      c.listen(polymarketActivePositionsProvider, (_, __) {});

      _notifier(c).notePendingFill(
          key: 'order-1', tokenId: _yes, shares: 19.23, costUsd: 10);
      // Not listed yet: nothing is made up for it.
      _notifier(c).debugApplyPositionsRead(const []);
      expect(_sizes(c), isEmpty);

      final seen = <List<double>>[];
      for (final read in [
        [_row(19.23)],
        <Position>[],
        [_row(19.23, price: .53)],
        <Position>[],
        <Position>[],
        [_row(19.23, price: .54)],
      ]) {
        _notifier(c).debugApplyPositionsRead(read);
        seen.add(_sizes(c));
      }
      expect(seen, List.filled(6, [19.23]),
          reason: 'one row, steady, from the first read that lists it');
      // The newest row a read listed in full stands in, its price too.
      _notifier(c).debugApplyPositionsRead(const []);
      expect(c.read(polymarketActivePositionsProvider).single.currentPrice,
          .54);
    });

    test(
        'a top-up: a read that lists the shares from before the buy does not '
        'take the new ones away', () async {
      final c = _container([_row(10)]);
      addTearDown(c.dispose);
      await c.read(polymarketTradingProvider.future);
      c.listen(polymarketActivePositionsProvider, (_, __) {});

      _notifier(c).notePendingFill(
          key: 'order-2', tokenId: _yes, shares: 9.23, costUsd: 4.8);
      _notifier(c).debugApplyPositionsRead([_row(10)]);
      expect(_sizes(c), [10], reason: 'the buy not listed yet');
      _notifier(c).debugApplyPositionsRead([_row(19.23)]);
      _notifier(c).debugApplyPositionsRead([_row(10)]);
      expect(_sizes(c), [19.23]);
      _notifier(c).debugApplyPositionsRead(const []);
      expect(_sizes(c), [19.23]);
    });

    test('sold: the bought row stands in for nothing, the sale goes for good',
        () async {
      final c = _container(const []);
      addTearDown(c.dispose);
      await c.read(polymarketTradingProvider.future);
      c.listen(polymarketActivePositionsProvider, (_, __) {});

      _notifier(c).notePendingFill(
          key: 'order-3', tokenId: _yes, shares: 19.23, costUsd: 10);
      _notifier(c).debugApplyPositionsRead([_row(19.23)]);
      expect(_sizes(c), [19.23]);

      // Being sold: the row going is the sale's evidence, never held.
      _notifier(c).markPositionSelling(_yes);
      _notifier(c).debugApplyPositionsRead(const []);
      expect(_sizes(c), isEmpty);
      _notifier(c).clearPositionSelling(_yes);
      _notifier(c).markSoldOptimistically(
          tokenId: _yes, sharesSold: 19.23, heldShares: 19.23, proceedsUsd: 9);
      for (final read in [
        [_row(19.23)],
        <Position>[],
      ]) {
        _notifier(c).debugApplyPositionsRead(read);
        expect(_sizes(c), isEmpty);
      }
    });

    test('settled: a read listing its result ends the hold', () async {
      final c = _container(const []);
      addTearDown(c.dispose);
      await c.read(polymarketTradingProvider.future);
      c.listen(polymarketActivePositionsProvider, (_, __) {});

      _notifier(c).notePendingFill(
          key: 'order-4', tokenId: _yes, shares: 19.23, costUsd: 10);
      _notifier(c).debugApplyPositionsRead([_row(19.23)]);
      _notifier(c).debugApplyPositionsRead(
          [_row(19.23, price: 1, redeemable: true)]);
      _notifier(c).debugApplyPositionsRead(const []);
      expect(
          c.read(polymarketTradingProvider).requireValue.openPositions,
          isEmpty);
    });

    test('a position nobody bought here is never held', () async {
      final c = _container([_row(5, asset: 'other')]);
      addTearDown(c.dispose);
      await c.read(polymarketTradingProvider.future);
      _notifier(c).debugApplyPositionsRead([_row(5, asset: 'other')]);
      _notifier(c).debugApplyPositionsRead(const []);
      expect(c.read(polymarketTradingProvider).requireValue.openPositions,
          isEmpty);
    });
  });

  group('pure', () {
    final at = DateTime(2026, 12, 1, 12);
    PolymarketPendingFill fill({DateTime? when}) => newPendingFill(
        key: 'k',
        tokenId: _yes,
        shares: 19.23,
        costUsd: 10,
        listedShares: 0,
        stateCashUsd: 20,
        pending: const [],
        now: when ?? at)!;

    test('kept from the first read that lists it, held until the hold ends',
        () {
      var held = noteBoughtRows(const {}, const [], [fill()], at);
      expect(held, isEmpty, reason: 'nothing listed, nothing kept');
      held = noteBoughtRows(held, [_row(19.23)], [fill()], at);
      expect(applyBoughtRows(const [], held).single.size, 19.23);
      // The fill left (indexed and settled): the row is still kept.
      final later = at.add(const Duration(seconds: 30));
      held = noteBoughtRows(held, const [], const [], later);
      expect(applyBoughtRows(const [], held), hasLength(1));
      // Past the hold, the read's word.
      final past = at.add(kBoughtRowHold);
      held = noteBoughtRows(held, const [], const [], past);
      expect(held, isEmpty);
      expect(applyBoughtRows(const [], held), isEmpty);
    });

    test('a read listing it in full is taken as it is', () {
      final held = noteBoughtRows(const {}, [_row(19.23)], [fill()], at);
      final read = [_row(19.23, price: .6), _row(3, asset: 'b')];
      expect(identical(applyBoughtRows(read, held), read), isTrue);
    });
  });

  group('a read sent before the one shown lands after it', () {
    final live = _state([_row(19.23)], cash: 10);
    final older = _state(const [], cash: 20).copyWith(totalPnl: 0);

    test('stale: positions and cash stay as shown', () {
      final merged =
          mergePolymarketRefresh(live: live, read: older, stale: true)!;
      expect(merged.openPositions.single.size, 19.23);
      expect(merged.usdcBalance, 10);
    });

    test('not stale: the read is taken as before', () {
      final merged = mergePolymarketRefresh(live: live, read: older)!;
      expect(merged.openPositions, isEmpty);
      expect(merged.usdcBalance, 20);
    });
  });
}
