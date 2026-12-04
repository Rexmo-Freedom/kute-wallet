// lib/services/hyperliquid/hl_exposure_rule.dart
//
// WHAT THE APP OFFERS ([HlLeverageLimits]): 1x isolated while leverage is
// locked; up to the market's own maximum, isolated or cross (cross where
// the market allows it), while the backend allows Advanced
// (RuntimeCapabilitiesService.hlLeverageLimitsFor, the one place that
// decides). An order on a market whose position is already held OUTSIDE
// that offer (above the offered leverage, or in cross while cross is not
// offered: opened elsewhere, or before the offer was withdrawn) trades at
// that position's own setting: an add, or the part of a flip past the
// position, would be new exposure the app does not offer.
//
// So the one rule every order that can open or add perp exposure answers
// to, before anything is funded or signed:
//
// * spot, or an order sent reduce-only: never new exposure. A reduce-only
//   order on a market positively known to hold nothing on its closing
//   side (flat, or a position on the order's own side) has nothing to
//   reduce: the venue refuses it, so it is refused here first, in plain
//   words. A position that cannot be read never stops an exit;
// * a perp whose position on that dex is not positively known (the account
//   not read yet, the read failed, a dex the account read does not cover):
//   refused, never treated as "no position";
// * no position, or one within the offer: allowed;
// * a position outside the offer: only an order on its closing side no
//   larger than the position, and that goes out reduce-only. An add or a
//   flip is refused.
//
// The limits are an explicit parameter: this file reads no policy itself.
//
// Close, reduce, protect, trailing stops and add margin are exits and never
// come here. The order slip shows the refusal inline (button disabled,
// before Face ID); the trading notifier, the queued-order auto-fire and the
// Ledger order path refuse with [HlExposureRefusedException] before any
// money moves or anything is signed.

import 'dart:math' as math;

import 'package:kute/constants/hyperliquid_constants.dart' show kHlLockedLeverage;
import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/models/hyperliquid_market.dart';

/// How old the positions an opening order is judged on may be. "Known
/// flat" from a poll 5-15 s ago can miss a position opened elsewhere since,
/// so before an order that can open or add perp exposure is funded, or a
/// leverage write is made, a dex whose positions were read longer ago than
/// this is read once more (one `clearinghouseState` for that dex, inside
/// the order's own "preparing" spinner). A read within it costs nothing.
/// The same bound caches that one read, so taps in a row on a builder dex
/// outside the account read do not read it each time.
const Duration kHlPositionsFreshFor = Duration(seconds: 3);

/// The position held on one market, as far as it is known.
class HlHeldPosition {
  const HlHeldPosition.unknown()
      : known = false,
        position = null;

  const HlHeldPosition.flat()
      : known = true,
        position = null;

  const HlHeldPosition.of(HlPerpPosition this.position) : known = true;

  /// The positions on [market]'s dex were read: whatever they hold.
  factory HlHeldPosition.fromPositions(
      HlMarket market, Iterable<HlPerpPosition> positions) {
    for (final p in positions) {
      // Positions carry the wire coin ('xyz:TSLA').
      if (p.coin == market.wireCoin && p.szi != 0) return HlHeldPosition.of(p);
    }
    return const HlHeldPosition.flat();
  }

  /// [snapshot] is the account as read (null: not read). It knows
  /// [market]'s position only when it read that market's dex
  /// ([HlAccountSnapshot.positionDexes]).
  factory HlHeldPosition.fromSnapshot(
      HlMarket market, HlAccountSnapshot? snapshot) {
    if (market.isSpot) return const HlHeldPosition.flat();
    if (snapshot == null || !snapshot.positionDexes.contains(market.dex)) {
      return const HlHeldPosition.unknown();
    }
    return HlHeldPosition.fromPositions(market, snapshot.positions);
  }

  final bool known;

  /// The open position (non-zero size), or null when flat or unknown.
  final HlPerpPosition? position;

  /// The positions to pass to the leverage write: none when flat.
  List<HlPerpPosition> get positions => [if (position != null) position!];
}

/// The leverage and margin mode the app offers on one perp market. Built
/// only by RuntimeCapabilitiesService.hlLeverageLimitsFor (or [locked]).
class HlLeverageLimits {
  const HlLeverageLimits({
    required this.maxLeverage,
    required this.crossAllowed,
  });

  /// Leverage locked: 1x isolated.
  static const locked =
      HlLeverageLimits(maxLeverage: kHlLockedLeverage, crossAllowed: false);

  /// The most leverage an order may carry (at least 1).
  final int maxLeverage;

  /// Whether an order may use cross ("shared balance") margin.
  final bool crossAllowed;

  /// Whether anything above 1x isolated is on offer.
  bool get unlocked => maxLeverage > kHlLockedLeverage || crossAllowed;

  /// Whether [leverage] in [isCross] mode is within the offer.
  bool allows(int leverage, {required bool isCross}) =>
      leverage >= 1 && leverage <= maxLeverage && (!isCross || crossAllowed);

  @override
  bool operator ==(Object other) =>
      other is HlLeverageLimits &&
      other.maxLeverage == maxLeverage &&
      other.crossAllowed == crossAllowed;

  @override
  int get hashCode => Object.hash(maxLeverage, crossAllowed);

  @override
  String toString() =>
      'HlLeverageLimits(${maxLeverage}x, cross: $crossAllowed)';
}

/// A position above 1x or in cross margin (whether or not it is offered).
bool hlPositionIsLeveraged(HlPerpPosition p) =>
    p.isCross || p.leverageValue > kHlLockedLeverage;

/// A position the app would not open under [limits]: above the offered
/// leverage, or cross margin while cross is not offered.
bool hlPositionOutsideOffer(HlPerpPosition p, HlLeverageLimits limits) =>
    !limits.allows(p.leverageValue, isCross: p.isCross);

enum HlExposureVerdict {
  /// Goes out as asked.
  allowed,

  /// Allowed only reduce-only on the wire (it cannot add exposure).
  reduceOnly,

  /// Not sent.
  refused,
}

enum HlExposureRefusal {
  /// The position on this market could not be read.
  positionUnknown,

  /// The position uses more leverage than the app offers, and the order
  /// would add to it or flip it.
  leveragedPosition,

  /// The position uses cross margin while the app does not offer it, and
  /// the order would add to it or flip it.
  crossPosition,

  /// The position uses more leverage than the market's offered maximum
  /// (leverage unlocked), and the order would add to it or flip it.
  aboveOffer,

  /// The position is within the offer but above 1x or in cross, and the
  /// order would flip it: the new side would inherit that setting. Close
  /// first.
  flipLeveraged,

  /// A closing-side order on a position above 1x or in cross goes out
  /// reduce-only, and this one carries a TP/SL bracket (an open's), which
  /// a reduce-only order cannot.
  reductionWithBracket,

  /// Moving a resting order on the closing side of a position above 1x or
  /// in cross that is not reduce-only (a move keeps its flags): it could
  /// open the other side once the position is gone.
  moveNotReduceOnly,

  /// A reduce-only order, and nothing held on its closing side.
  nothingToReduce,
}

class HlExposureCheck {
  const HlExposureCheck._(this.verdict, {this.refusal, this.position});

  const HlExposureCheck.allowed({HlPerpPosition? position})
      : this._(HlExposureVerdict.allowed, position: position);

  /// [refusal]: why an order that is NOT sent reduce-only is refused
  /// (the position's own reason; [HlExposureRefusal.leveragedPosition]
  /// when none is given).
  const HlExposureCheck.reduceOnly(HlPerpPosition? position,
      {HlExposureRefusal? refusal})
      : this._(HlExposureVerdict.reduceOnly,
            position: position, refusal: refusal);

  const HlExposureCheck.refused(HlExposureRefusal refusal,
      {HlPerpPosition? position})
      : this._(HlExposureVerdict.refused,
            refusal: refusal, position: position);

  final HlExposureVerdict verdict;
  final HlExposureRefusal? refusal;

  /// The position the order was judged against, when one is held.
  final HlPerpPosition? position;

  bool get isRefused => verdict == HlExposureVerdict.refused;
  bool get mustReduceOnly => verdict == HlExposureVerdict.reduceOnly;

  /// Whether an order sent with [sentReduceOnly] passes: an order the rule
  /// allows only reduce-only and that is not sent so does not.
  bool allows({required bool sentReduceOnly}) =>
      verdict == HlExposureVerdict.allowed ||
      (verdict == HlExposureVerdict.reduceOnly && sentReduceOnly);

  /// The refusal for an order sent with [sentReduceOnly], or null when it
  /// passes.
  HlExposureRefusal? refusalFor({required bool sentReduceOnly}) {
    if (allows(sentReduceOnly: sentReduceOnly)) return null;
    return refusal ?? HlExposureRefusal.leveragedPosition;
  }

  /// Throws [HlExposureRefusedException] unless an order sent with
  /// [sentReduceOnly] passes.
  void ensureAllows({required bool sentReduceOnly}) {
    final r = refusalFor(sentReduceOnly: sentReduceOnly);
    if (r != null) throw HlExposureRefusedException(r);
  }
}

/// THE rule (see the header): an order of [size] coins on the [isBuy] side
/// of [market], against what is [held] there, under [limits] (what the app
/// offers on [market] now). [reduceOnly] is an order the caller already
/// sends reduce-only; with [needsPositionToReduce] it is refused when
/// [held] positively has nothing on its closing side.
HlExposureCheck hlExposureCheck({
  required HlMarket market,
  required HlHeldPosition held,
  required bool isBuy,
  required double size,
  required HlLeverageLimits limits,
  bool reduceOnly = false,
  bool needsPositionToReduce = false,
}) {
  if (market.isSpot) return const HlExposureCheck.allowed();
  if (reduceOnly) {
    // [needsPositionToReduce] (a ticket's limit, scale or TWAP): nothing
    // on the closing side, positively, and the venue would refuse it (on
    // an account it has never seen, with "User or API Wallet does not
    // exist"). Unknown is not flat: an exit is never stopped by a read.
    // A stop attached to an order that has just filled is not asked: the
    // read may not show its position yet.
    final pos = held.position;
    if (needsPositionToReduce &&
        held.known &&
        (pos == null || pos.szi == 0 || pos.isLong == isBuy)) {
      return HlExposureCheck.refused(HlExposureRefusal.nothingToReduce,
          position: pos);
    }
    return HlExposureCheck.reduceOnly(pos);
  }
  if (!held.known) {
    return const HlExposureCheck.refused(HlExposureRefusal.positionUnknown);
  }
  final pos = held.position;
  if (pos == null || pos.szi == 0) return const HlExposureCheck.allowed();
  // On the closing side: up to the position (one size step of rounding
  // either way is still the close the slip names), never past it.
  final step = math.pow(10, -market.szDecimals).toDouble();
  final withinPosition = size > 0 && size <= pos.szi.abs() + step + 1e-12;
  if (!hlPositionOutsideOffer(pos, limits)) {
    // 1x isolated: as asked, adds and flips alike.
    if (!hlPositionIsLeveraged(pos)) {
      return HlExposureCheck.allowed(position: pos);
    }
    // Within the offer above 1x or in cross: an add trades at the
    // position's own setting (never rewritten). An order on the closing
    // side goes out REDUCE-ONLY on the wire, as it always did: a resting
    // one that fills after a stop, a liquidation or a close removed the
    // position must not open the other side at that setting. It cannot
    // carry a TP/SL bracket then ([HlExposureRefusal.reductionWithBracket]).
    // A flip is refused: close first.
    if (pos.isLong == isBuy) return HlExposureCheck.allowed(position: pos);
    if (withinPosition) {
      return HlExposureCheck.reduceOnly(pos,
          refusal: HlExposureRefusal.reductionWithBracket);
    }
    return HlExposureCheck.refused(HlExposureRefusal.flipLeveraged,
        position: pos);
  }
  final refusal = pos.isCross && !limits.crossAllowed
      ? HlExposureRefusal.crossPosition
      : limits.unlocked
          ? HlExposureRefusal.aboveOffer
          : HlExposureRefusal.leveragedPosition;
  if (pos.isLong == isBuy) {
    return HlExposureCheck.refused(refusal, position: pos);
  }
  if (withinPosition) return HlExposureCheck.reduceOnly(pos, refusal: refusal);
  return HlExposureCheck.refused(refusal, position: pos);
}

/// The rule for MOVING resting [order] on [market] (the chart drag, the
/// venue's modify): a move keeps the order's reduce-only flag, and dragged
/// across the price it fills at once at the position's own setting. So an
/// order that is neither reduce-only nor a position's TP/SL is judged as
/// a new order of its remaining size against [held] under [limits]; null
/// when it may move. Spot and exits always may.
HlExposureRefusal? hlMoveExposureRefusal(
    HlMarket market, HlOpenOrder order, HlHeldPosition held,
    {required HlLeverageLimits limits}) {
  if (market.isSpot || order.reduceOnly || order.isPositionTpsl) return null;
  final refusal = hlExposureCheck(
          market: market,
          held: held,
          isBuy: order.isBuy,
          size: order.sz,
          limits: limits)
      .refusalFor(sentReduceOnly: false);
  // A move keeps the order's flags: a closing-side order that is not
  // reduce-only cannot become one by moving, whatever brackets it has.
  return refusal == HlExposureRefusal.reductionWithBracket
      ? HlExposureRefusal.moveNotReduceOnly
      : refusal;
}

/// Whether moving [order] asks [hlMoveExposureRefusal] at all (so needs
/// the position).
bool hlMoveNeedsExposureCheck(HlMarket market, HlOpenOrder order) =>
    !market.isSpot && !order.reduceOnly && !order.isPositionTpsl;

/// An order refused by [hlExposureCheck], before anything was funded or
/// signed.
class HlExposureRefusedException implements Exception {
  const HlExposureRefusedException(this.refusal);
  final HlExposureRefusal refusal;

  String messageIn(AppLocalizations l10n) => hlExposureRefusalText(l10n, refusal);

  @override
  String toString() => switch (refusal) {
        HlExposureRefusal.positionUnknown =>
          'Could not read the position on this market',
        HlExposureRefusal.leveragedPosition =>
          'This position uses leverage: it can only be reduced or closed',
        HlExposureRefusal.crossPosition =>
          'This position uses cross margin: it can only be reduced or closed',
        HlExposureRefusal.aboveOffer =>
          'This position uses more leverage than is offered here: it can '
              'only be reduced or closed',
        HlExposureRefusal.flipLeveraged =>
          'This position uses leverage or cross margin: close it before '
              'opening the other side',
        HlExposureRefusal.reductionWithBracket =>
          'An order that reduces this position goes out reduce-only and '
              'cannot carry a take profit or stop loss',
        HlExposureRefusal.moveNotReduceOnly =>
          'This order is not reduce-only, so it cannot be moved while the '
              'position uses leverage or cross margin',
        HlExposureRefusal.nothingToReduce =>
          'Reduce-only order with no position on its closing side',
      };
}

/// The inline sentence for [refusal].
String hlExposureRefusalText(AppLocalizations l10n, HlExposureRefusal refusal) =>
    switch (refusal) {
      HlExposureRefusal.positionUnknown => l10n.hlExpoPositionUnknown,
      HlExposureRefusal.leveragedPosition => l10n.hlExpoLeveragedPosition,
      HlExposureRefusal.crossPosition => l10n.hlExpoCrossPosition,
      HlExposureRefusal.aboveOffer => l10n.hlExpoAboveOffer,
      HlExposureRefusal.flipLeveraged => l10n.hlExpoCloseFirst,
      HlExposureRefusal.reductionWithBracket =>
        l10n.hlExpoReductionNoBracket,
      HlExposureRefusal.moveNotReduceOnly => l10n.hlExpoMoveNotReduceOnly,
      HlExposureRefusal.nothingToReduce => l10n.hlExpoNothingToReduce,
    };

/// Why an order's leverage or margin mode was refused against the setting
/// already in force on its market (leverage on Hyperliquid is per market,
/// not per order).
enum HlLeverageSettingRefusal {
  /// A position is open on the market: an add or a flip trades at the
  /// position's own leverage and mode, never rewritten, and the order asked
  /// for another.
  position,

  /// The market has resting opening orders: a leverage write would change
  /// how they fill, so the order must use the market's current setting.
  restingOrders,

  /// The market's current setting could not be read.
  unreadable,

  /// The order was sized under a setting (a held position's, or resting
  /// orders') that is no longer in force: the position or the orders are
  /// gone. Never written fresh at the inherited leverage.
  settingGone,
}

/// Where an order's leverage and margin mode came from when the ticket
/// could not choose them: a held position's own setting, or the setting
/// resting opening orders fixed on the market. The order requires it to
/// still be in force when it is placed.
enum HlSettingSource { position, restingOrders }

/// The market's setting, as an order must match it. [leverage] and
/// [isCross] are the setting in force (null when unreadable).
class HlLeverageSettingException implements Exception {
  const HlLeverageSettingException(this.refusal,
      {this.leverage, this.isCross});

  final HlLeverageSettingRefusal refusal;
  final int? leverage;
  final bool? isCross;

  String messageIn(AppLocalizations l10n) {
    final setting = leverage == null
        ? ''
        : hlLeverageSettingLabel(l10n, leverage!, isCross: isCross ?? false);
    return switch (refusal) {
      HlLeverageSettingRefusal.position => l10n.hlLeverageSetByPosition(setting),
      HlLeverageSettingRefusal.restingOrders =>
        l10n.hlLeverageSetByOrders(setting),
      HlLeverageSettingRefusal.unreadable => l10n.hlLeverageSettingUnreadable,
      HlLeverageSettingRefusal.settingGone => l10n.hlLeverageSettingGone,
    };
  }

  @override
  String toString() => switch (refusal) {
        HlLeverageSettingRefusal.position =>
          'The open position on this market uses ${leverage}x '
              '${isCross == true ? 'cross' : 'isolated'}: the order must match',
        HlLeverageSettingRefusal.restingOrders =>
          'Open orders on this market use ${leverage}x '
              '${isCross == true ? 'cross' : 'isolated'}: the order must match',
        HlLeverageSettingRefusal.unreadable =>
          "Could not read this market's leverage setting",
        HlLeverageSettingRefusal.settingGone =>
          'The position or orders this order was sized for are gone',
      };
}

/// "5× · Separate balance": a leverage setting in the app's own words.
String hlLeverageSettingLabel(AppLocalizations l10n, int leverage,
        {required bool isCross}) =>
    '$leverage× · ${isCross ? l10n.investingCrossMargin : l10n.investingIsolatedMargin}';

/// An opening order refused AFTER its money moved into the Investing
/// account (a leverage or position check at the write, which a never-funded
/// account cannot take first). Nothing was placed; the money stays in the
/// Investing balance. The screen says both, after the refusal's own words.
class HlRefusedAfterFunding implements Exception {
  const HlRefusedAfterFunding(this.cause);
  final Object cause;

  @override
  String toString() => '$cause (no order was placed; the money is in '
      'the Investing balance)';
}
