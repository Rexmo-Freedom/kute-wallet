// lib/services/polymarket/pending_fills.dart
//
// A Predictions buy the venue just matched, between the match and the two
// reads that catch up with it. Pure rules, no I/O (the binding lives in
// `PolymarketTradingNotifier`):
//
//   * the POSITION: the Data API lists a new holding seconds to a minute
//     after the match. Until it does, the fill's shares count at the fill
//     price, so the Investments total never drops to "cash only" while
//     the position is on its way (founder, 2026-10-13: "$3.55 in
//     Predictions, placed a bet, and the total went to $6.65");
//   * the CASH: the CLOB matches off chain and settles on Polygon a few
//     seconds later, and the balance read is cached. Until a read shows
//     the spend, the fill's cost is taken off it, so the spent cash stops
//     counting as Available the moment the bet fills, and is never counted
//     next to the position it bought.
//
// A fill leaves once both reads have caught up, or after
// [kPendingFillTtl] whatever they say (a read that never shows it must
// not hold a phantom for good).

import 'package:flutter/foundation.dart' show immutable;
import 'package:polybrainz_polymarket/polybrainz_polymarket.dart'
    show Position;

/// Longest a fill is carried for reads that have not caught up.
const Duration kPendingFillTtl = Duration(minutes: 5);

/// Shares within this of the expected size count as indexed (the API
/// rounds sizes).
const double _kSharesTolerance = 0.01;

/// Cash within this of the expected balance counts as settled.
const double _kCashToleranceUsd = 0.01;

@immutable
class PolymarketPendingFill {
  const PolymarketPendingFill({
    required this.key,
    required this.tokenId,
    required this.shares,
    required this.price,
    required this.costUsd,
    required this.expectedShares,
    required this.cashBeforeUsd,
    required this.at,
    this.indexed = false,
    this.cashSettled = false,
  });

  /// The order id (or the token and time when the venue echoed none).
  final String key;

  /// The outcome token bought (`Position.asset`).
  final String tokenId;

  /// Shares the positions read does not show yet.
  final double shares;

  /// The fill price, pUSD per share.
  final double price;

  /// What the fill spent (pUSD), the fill's own figure: what comes off
  /// the cash until a read shows it.
  final double costUsd;

  /// The token's size the positions read shows once this fill is in it.
  final double expectedShares;

  /// The venue's cash before the fill, net of the earlier fills: what a
  /// read shows once those have settled and this one has not. A read at
  /// or under this less [costUsd] shows the spend.
  final double cashBeforeUsd;

  final DateTime at;

  /// The positions read lists the shares.
  final bool indexed;

  /// A cash read shows the spend.
  final bool cashSettled;

  /// What the header adds for it: the shares at the fill price while the
  /// positions read lacks them.
  double get valueUsd {
    if (indexed || !(shares > 0) || !price.isFinite || price <= 0) return 0;
    return shares * price;
  }

  PolymarketPendingFill copyWith({
    double? shares,
    double? expectedShares,
    bool? indexed,
    bool? cashSettled,
  }) =>
      PolymarketPendingFill(
        key: key,
        tokenId: tokenId,
        shares: shares ?? this.shares,
        price: price,
        costUsd: costUsd,
        expectedShares: expectedShares ?? this.expectedShares,
        cashBeforeUsd: cashBeforeUsd,
        at: at,
        indexed: indexed ?? this.indexed,
        cashSettled: cashSettled ?? this.cashSettled,
      );

  @override
  bool operator ==(Object other) =>
      other is PolymarketPendingFill &&
      other.key == key &&
      other.tokenId == tokenId &&
      other.shares == shares &&
      other.price == price &&
      other.costUsd == costUsd &&
      other.expectedShares == expectedShares &&
      other.cashBeforeUsd == cashBeforeUsd &&
      other.at == at &&
      other.indexed == indexed &&
      other.cashSettled == cashSettled;

  @override
  int get hashCode => Object.hash(key, tokenId, shares, price, costUsd,
      expectedShares, cashBeforeUsd, at, indexed, cashSettled);

  @override
  String toString() => 'PolymarketPendingFill($tokenId, $shares sh, '
      '\$$costUsd, indexed: $indexed, cashSettled: $cashSettled)';
}

/// A new fill of [shares] of [tokenId] for [costUsd], given the token's
/// size the positions read shows now ([listedShares]), the fills already
/// pending, and the venue's cash as the state holds it ([stateCashUsd],
/// already net of the pending fills' unsettled costs). Null when the fill
/// says nothing usable.
PolymarketPendingFill? newPendingFill({
  required String key,
  required String tokenId,
  required double shares,
  required double costUsd,
  required double listedShares,
  required double stateCashUsd,
  required List<PolymarketPendingFill> pending,
  required DateTime now,
}) {
  if (tokenId.isEmpty ||
      !shares.isFinite ||
      shares <= 0 ||
      !costUsd.isFinite ||
      costUsd <= 0) {
    return null;
  }
  var expected = listedShares.isFinite && listedShares > 0 ? listedShares : 0.0;
  for (final f in pending) {
    if (f.tokenId == tokenId && !f.indexed) expected += f.shares;
  }
  final cash = stateCashUsd.isFinite && stateCashUsd > 0 ? stateCashUsd : 0.0;
  return PolymarketPendingFill(
    key: key,
    tokenId: tokenId,
    shares: shares,
    price: costUsd / shares,
    costUsd: costUsd,
    expectedShares: expected + shares,
    cashBeforeUsd: cash,
    at: now,
  );
}

/// The fills against a fresh positions read: a fill is indexed once the
/// token's listed size reaches what it expects; one the read shows only
/// part of keeps the rest. Fills both reads have caught up with, and
/// fills older than [kPendingFillTtl], leave.
List<PolymarketPendingFill> reconcilePendingFills(
  List<PolymarketPendingFill> fills,
  Map<String, double> listedShares,
  DateTime now,
) {
  final out = <PolymarketPendingFill>[];
  for (final f in fills) {
    if (now.difference(f.at) > kPendingFillTtl) continue;
    var next = f;
    if (!f.indexed) {
      final listed = listedShares[f.tokenId] ?? 0;
      final missing = f.expectedShares - listed;
      if (missing <= _kSharesTolerance) {
        next = f.copyWith(indexed: true);
      } else if (missing < f.shares) {
        next = f.copyWith(shares: missing);
      }
    }
    if (next.indexed && next.cashSettled) continue;
    out.add(next);
  }
  return out;
}

/// A raw cash read net of the fills it does not show yet: a fill whose
/// spend the read shows is settled from then on; the others' costs come
/// off. Returns the net cash and the fills with their flags.
(double, List<PolymarketPendingFill>) netCashOfPendingFills(
  double rawCashUsd,
  List<PolymarketPendingFill> fills,
) {
  final raw = rawCashUsd.isFinite && rawCashUsd > 0 ? rawCashUsd : 0.0;
  var net = raw;
  final out = <PolymarketPendingFill>[];
  // The fills in the order they happened: each one's spend shows once the
  // read is at or under its own "before" figure less what it cost.
  final ordered = [...fills]..sort((a, b) => a.at.compareTo(b.at));
  for (final f in ordered) {
    if (f.cashSettled) {
      out.add(f);
      continue;
    }
    if (raw <= f.cashBeforeUsd - f.costUsd + _kCashToleranceUsd) {
      out.add(f.copyWith(cashSettled: true));
      continue;
    }
    net -= f.costUsd;
    out.add(f);
  }
  return (net > 0 ? net : 0.0, out);
}

/// What the header adds for [fills]: the shares no positions read lists.
double pendingFillsValueUsd(Iterable<PolymarketPendingFill> fills) {
  var sum = 0.0;
  for (final f in fills) {
    sum += f.valueUsd;
  }
  return sum;
}

/// [fills] after [soldShares] of [tokenId] were sold out of shares no
/// positions read listed yet (a sale larger than the listed holding): the
/// newest unlisted fills give them up first. Their value leaves the header
/// at once (a sold share is never counted at its fill price); their cost
/// stays off the cash until a cash read shows it. A fill with nothing left
/// counts no value.
List<PolymarketPendingFill> pendingFillsAfterSale(
  List<PolymarketPendingFill> fills,
  String tokenId,
  double soldShares,
) {
  if (fills.isEmpty || !soldShares.isFinite || soldShares <= 0) return fills;
  final out = [...fills];
  final newestFirst = [for (var i = 0; i < out.length; i++) i]
    ..sort((a, b) => out[b].at.compareTo(out[a].at));
  var left = soldShares;
  var changed = false;
  for (final i in newestFirst) {
    if (left <= 0) break;
    final f = out[i];
    if (f.tokenId != tokenId || f.indexed || !(f.shares > 0)) continue;
    final take = f.shares < left ? f.shares : left;
    left -= take;
    changed = true;
    final rest = f.shares - take;
    final expected = f.expectedShares - take;
    out[i] = rest <= _kSharesTolerance
        ? f.copyWith(
            shares: 0, expectedShares: expected > 0 ? expected : 0, indexed: true)
        : f.copyWith(shares: rest, expectedShares: expected > 0 ? expected : 0);
  }
  return changed ? List.unmodifiable(out) : fills;
}

/// Shares of [tokenId] among [fills] that no positions read lists yet.
double unlistedPendingShares(
    Iterable<PolymarketPendingFill> fills, String tokenId) {
  var sum = 0.0;
  for (final f in fills) {
    if (f.tokenId == tokenId && !f.indexed && f.shares > 0) sum += f.shares;
  }
  return sum;
}

// ── The bought row ──────────────────────────────────────────────────────
//
// The Data API's reads do not move forward together after a buy any more
// than after a sale (confirmed_sales.dart): one read lists the new holding,
// the next leaves it out (or lists it at its size before the buy), the one
// after lists it again. Each read replaced the list, so the prediction's
// row appeared and disappeared on every poll while its bet was still being
// confirmed (founder, 1 December 2026: "after placing prediction or
// hyperliquid bet, when it is still thinking it shows up and disappears
// constantly"), on the Overview, the Portfolio and the Predictions tab, and
// the balance and the open P&L jumped with it. The fill's own value no
// longer stood in for it: a fill is indexed for good on the first read
// that lists it.
//
// So the row a read lists for a token bought this session is kept
// ([noteBoughtRows]) and stands in for it on a later read that leaves it
// out or lists fewer shares ([applyBoughtRows]), for [kBoughtRowHold] from
// the buy. Only a row the venue itself listed is ever kept: nothing is
// shown that no read showed. A sale (being sold or sold), a claim and a
// settled result end it (the notifier drops the row then).

/// How long a bought row stands in for reads that leave it out, from the
/// buy: as long as the buy's fill is carried ([kPendingFillTtl]).
const Duration kBoughtRowHold = kPendingFillTtl;

/// A row a positions read listed for a token bought this session.
@immutable
class PolymarketBoughtRow {
  const PolymarketBoughtRow({required this.row, required this.boughtAt});

  /// The row as the latest read that listed it in full gave it.
  final Position row;

  /// The latest buy of the token.
  final DateTime boughtAt;
}

/// The bought rows after the positions read [read]: each token bought
/// ([fills], the buys still carried) that the read lists is kept as the
/// read gives it; a kept row is taken again from a read that lists at
/// least its shares, and stays as it was when the read lists fewer or
/// none. A row leaves [kBoughtRowHold] after its buy, or when a read
/// lists its token settled (redeemable): a result is never held open.
/// Pure.
Map<String, PolymarketBoughtRow> noteBoughtRows(
  Map<String, PolymarketBoughtRow> held,
  List<Position> read,
  List<PolymarketPendingFill> fills,
  DateTime now,
) {
  final listed = <String, Position>{};
  final settled = <String>{};
  for (final p in read) {
    if (p.redeemable) settled.add(p.asset);
    if (p.asset.isEmpty || !p.size.isFinite || p.size <= 0) continue;
    listed.putIfAbsent(p.asset, () => p);
  }
  final out = <String, PolymarketBoughtRow>{};
  held.forEach((token, kept) {
    if (now.difference(kept.boughtAt) >= kBoughtRowHold) return;
    if (settled.contains(token)) return;
    final row = listed[token];
    out[token] = row != null && row.size >= kept.row.size - _kSharesTolerance
        ? PolymarketBoughtRow(row: row, boughtAt: kept.boughtAt)
        : kept;
  });
  for (final f in fills) {
    if (now.difference(f.at) >= kBoughtRowHold) continue;
    if (settled.contains(f.tokenId)) continue;
    final kept = out[f.tokenId];
    final boughtAt =
        kept == null || f.at.isAfter(kept.boughtAt) ? f.at : kept.boughtAt;
    final row = listed[f.tokenId];
    if (kept != null) {
      out[f.tokenId] = PolymarketBoughtRow(row: kept.row, boughtAt: boughtAt);
    } else if (row != null) {
      out[f.tokenId] = PolymarketBoughtRow(row: row, boughtAt: boughtAt);
    }
  }
  return out;
}

/// [read] with the [held] bought rows standing in where it leaves a token
/// out or lists fewer of its shares; a row the read lists in full is left
/// as it is. Pure.
List<Position> applyBoughtRows(
  List<Position> read,
  Map<String, PolymarketBoughtRow> held,
) {
  if (held.isEmpty) return read;
  final out = [...read];
  var changed = false;
  held.forEach((token, kept) {
    final i = out.indexWhere((p) => p.asset == token);
    if (i < 0) {
      out.add(kept.row);
      changed = true;
    } else if (out[i].size.isFinite &&
        out[i].size < kept.row.size - _kSharesTolerance) {
      out[i] = kept.row;
      changed = true;
    }
  });
  return changed ? out : read;
}
