// The Max chip's choice on a buy ticket (founder, 1 December 2026: "when
// clicking max a bottom modal sheet should say max amount in dollars or
// all wallet max"). Two rows, each with its exact dollar figure:
//
//  * Dollars: the largest order the money already in dollars funds with
//    no Bitcoin swapped (the venue's own cash, then the wallet's Dollars,
//    every fee and reserve counted on the route's worst believed price);
//  * Dollars and Bitcoin: the whole wallet, what Max filled before.
//
// The sheet only writes the figure into the ticket, on the path Max
// always took. Nothing is funded, swapped or placed until the order is
// confirmed. No sheet when there is nothing to choose
// ([maxChoiceOffered]).

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/screens/shared/slip_shortfall.dart';
import 'package:kute/services/funding/venue_shortfall.dart';
import 'package:kute/services/one_balance/bet_funding_plan.dart';
import 'package:kute/services/one_balance/order_funding.dart';
import 'package:kute/services/one_balance/predictions_venue_funder.dart';
import 'package:kute/services/one_balance/venue_funder.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Which figure the person picked.
enum MaxChoice { dollars, wallet }

/// The two figures the sheet offers. Null: still being worked out (the
/// row shows the app's loading bar and cannot be tapped).
@immutable
class MaxChoiceAmounts {
  const MaxChoiceAmounts({required this.dollarsUsd, required this.walletUsd});

  final double? dollarsUsd;
  final double? walletUsd;

  @override
  bool operator ==(Object other) =>
      other is MaxChoiceAmounts &&
      other.dollarsUsd == dollarsUsd &&
      other.walletUsd == walletUsd;

  @override
  int get hashCode => Object.hash(dollarsUsd, walletUsd);
}

int _cents(double usd) => (usd * 100 + 1e-6).floor();

/// Whether Max opens the choice: there is Bitcoin the order could use
/// ([bitcoinUsd] above zero, or null while it is unknown) and the two
/// figures differ by at least a cent (or one is still loading). A Dollars
/// figure under [minimumUsd] leaves nothing to choose either: Max then
/// fills the whole wallet directly, as it always did. Pure.
bool maxChoiceOffered({
  required double? bitcoinUsd,
  required double? dollarsUsd,
  required double? walletUsd,
  double minimumUsd = 0.01,
}) {
  if (bitcoinUsd != null && !(bitcoinUsd > 0)) return false;
  if (dollarsUsd != null && dollarsUsd + 1e-9 < minimumUsd) return false;
  if (walletUsd != null && walletUsd + 1e-9 < minimumUsd) return false;
  if (dollarsUsd == null || walletUsd == null) return true;
  return _cents(walletUsd) > _cents(dollarsUsd);
}

/// The most a Predictions move of the venue cash a bet needs
/// ([requiredUsd] with [readyUsd] there) can cost from Dollars, for every
/// estimate the funding can read: [planBetFunding] at the largest fee
/// share any estimate is believed at ([ShortfallRules.maxRouteFee]; a
/// higher one falls back to [ShortfallRules.fallbackRouteFee]) and the
/// route's fixed minimum. Zero when the venue's cash covers it. Pure.
double predictionsDollarsFundBoundUsd({
  required double requiredUsd,
  required double readyUsd,
}) =>
    planBetFunding(
      requiredUsd: requiredUsd,
      readyUsd: readyUsd,
      routeFee: ShortfallRules.maxRouteFee,
      minUsd: kPredictionsMinMoveUsd,
    ).fundUsd;

/// The most an Investing move for [shortfallUsd] can send from Dollars
/// when the route's whole cost is at most [flatCostUsd] plus
/// [ShortfallRules.maxRouteFee] of what is sent (the quote guard refuses
/// more): the engine's target ([OrderFundingEngine.targetUsd]) plus the
/// flat cost, grossed up by that share, to the cent above, never under
/// the rail's [minMoveUsd]. `HyperliquidVenueFunder.sizeFunding` never
/// sends more for such a route, its top-ups included. Zero when nothing
/// is short. Pure.
double investingDollarsFundBoundUsd({
  required double shortfallUsd,
  required double flatCostUsd,
  double minMoveUsd = 0,
}) {
  if (!shortfallUsd.isFinite || shortfallUsd <= 1e-6) return 0;
  final target = OrderFundingEngine.targetUsd(shortfallUsd: shortfallUsd);
  final flat = flatCostUsd.isFinite && flatCostUsd > 0 ? flatCostUsd : 0.0;
  final bound = ((target + flat) / (1 - ShortfallRules.maxRouteFee) * 100 -
              1e-9)
          .ceilToDouble() /
      100;
  final min = minMoveUsd.isFinite && minMoveUsd > 0
      ? (minMoveUsd * 100 - 1e-9).ceilToDouble() / 100
      : 0.0;
  return bound > min ? bound : min;
}

/// The Dollars → Investing route as one estimate prices it: a flat part
/// and a proportional share, split the way
/// `HyperliquidVenueFunder.fundUsdFor` splits a quote (the quote's own
/// fixed cost, the rest proportional up to the quote guard's 4%, anything
/// past that flat). What Max sizes the move on, so the figure it writes is
/// one the Confirm's own sizing funds while the route prices the same.
@immutable
class RouteCostModel {
  const RouteCostModel(
      {required this.flatUsd, required this.rate, this.minUsd = 0});

  /// [quote] priced for a move of [askedUsd]. Null when it says nothing
  /// usable.
  static RouteCostModel? fromQuote(VenueMoveQuote quote,
      {required double askedUsd}) {
    if (!askedUsd.isFinite || askedUsd <= 0) return null;
    final declared =
        quote.feeUsd.isFinite && quote.feeUsd > 0 ? quote.feeUsd : 0.0;
    final implied = quote.arrivingUsd.isFinite && quote.arrivingUsd > 0
        ? askedUsd - quote.arrivingUsd
        : 0.0;
    final whole = declared > implied ? declared : implied;
    if (!whole.isFinite || whole < 0) return null;
    var flat = quote.fixedCostUsd.isFinite && quote.fixedCostUsd > 0
        ? (quote.fixedCostUsd < whole ? quote.fixedCostUsd : whole)
        : 0.0;
    var proportional = whole - flat;
    final cap = askedUsd * ShortfallRules.maxRouteFee;
    if (proportional > cap) {
      flat += proportional - cap;
      proportional = cap;
    }
    final min = quote.minUsd.isFinite && quote.minUsd > 0 ? quote.minUsd : 0.0;
    return RouteCostModel(
        flatUsd: flat, rate: proportional / askedUsd, minUsd: min);
  }

  final double flatUsd;
  final double rate;
  final double minUsd;

  /// The route's whole cost on a move of [usd].
  double costAt(double usd) => flatUsd + rate * usd;

  /// What to send so that [targetUsd] lands, to the cent above, never
  /// under the rail's minimum.
  double fundFor(double targetUsd) {
    if (!targetUsd.isFinite || targetUsd <= 0) return 0;
    final fund =
        (((targetUsd + flatUsd) / (1 - rate)) * 100 - 1e-9).ceilToDouble() /
            100;
    return fund > minUsd ? fund : (minUsd * 100 - 1e-9).ceilToDouble() / 100;
  }
}

/// The Dollars row's figure: the largest amount, to the cent, in
/// `[0, upperUsd]` whose move ([fundBoundFor]: zero when the venue's cash
/// covers it, null when it cannot be bounded) fits in [dollarsUsd] with
/// [kSlipMaxMoveHeadroom] to spare, and never less than [venueMaxUsd]
/// (what the venue's cash alone funds, no move at all). Every amount up
/// to it is funded from Dollars alone: the funding swaps Bitcoin only
/// when Dollars are short of the move (`decideOrderSources`). Pure.
double dollarsOnlyMaxUsd({
  required double venueMaxUsd,
  required double upperUsd,
  required double dollarsUsd,
  required double? Function(double amountUsd) fundBoundFor,
}) {
  final venue = venueMaxUsd.isFinite && venueMaxUsd > 0 ? venueMaxUsd : 0.0;
  final dollars = dollarsUsd.isFinite && dollarsUsd > 0 ? dollarsUsd : 0.0;
  final funded = slipMaxFundableUsd(
    upperUsd: upperUsd,
    fits: (amount) {
      final bound = fundBoundFor(amount);
      if (bound == null) return false;
      if (bound <= 0) return true;
      return bound * (1 + kSlipMaxMoveHeadroom) <= dollars + 1e-9;
    },
  );
  return funded > venue ? funded : venue;
}

/// Test seam: stands in for the sheet, answering what the person picked
/// (null: dismissed).
@visibleForTesting
Future<MaxChoice?> Function(MaxChoiceAmounts amounts)? debugPickMaxChoice;

/// Opens the choice over the ticket. [amounts] follows the ticket's own
/// figures while the sheet is up (a Bitcoin value still loading appears
/// when it is known). [onChosen] gets the pick and its exact figure, read
/// at the tap. [venue] is the analytics name ('predictions' or
/// 'investing'). Sends `max_choice_shown`, then `max_choice_selected` or
/// `max_choice_dismissed`.
Future<void> showMaxChoiceSheet(
  BuildContext context, {
  required String venue,
  required ValueListenable<MaxChoiceAmounts> amounts,
  required String Function(double usd) money,
  required void Function(MaxChoice choice, double usd) onChosen,
  double minimumUsd = 0.01,
}) async {
  final opened = amounts.value;
  TrackingService.track('max_choice_shown', params: {
    'venue': venue,
    'wallet_kind': 'hot',
    ...TrackingService.exactUsd('dollars_usd', opened.dollarsUsd),
    ...TrackingService.exactUsd('wallet_usd', opened.walletUsd),
    'wallet_loading': opened.walletUsd == null,
  });
  MaxChoice? picked;
  final seam = debugPickMaxChoice;
  if (seam != null) {
    picked = await seam(opened);
  } else {
    picked = await showAppBottomSheet<MaxChoice>(
      context: context,
      builder: (sheetContext) => _MaxChoiceSheet(
          amounts: amounts, money: money, minimumUsd: minimumUsd),
    );
  }
  final now = amounts.value;
  final usd = switch (picked) {
    MaxChoice.dollars => now.dollarsUsd,
    MaxChoice.wallet => now.walletUsd,
    null => null,
  };
  if (picked == null || usd == null || usd + 1e-9 < minimumUsd) {
    TrackingService.track('max_choice_dismissed',
        params: {'venue': venue, 'wallet_kind': 'hot'});
    return;
  }
  TrackingService.track('max_choice_selected', params: {
    'venue': venue,
    'wallet_kind': 'hot',
    'choice': picked.name,
    ...TrackingService.exactUsd('amount_usd', usd),
  });
  onChosen(picked, usd);
}

class _MaxChoiceSheet extends StatelessWidget {
  const _MaxChoiceSheet(
      {required this.amounts, required this.money, required this.minimumUsd});

  final ValueListenable<MaxChoiceAmounts> amounts;
  final String Function(double usd) money;

  /// A row whose figure falls under it is left out (never a $0.00 row
  /// that cannot be placed).
  final double minimumUsd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppBottomSheetContainer(
      child: ValueListenableBuilder<MaxChoiceAmounts>(
        valueListenable: amounts,
        builder: (context, figures, _) {
          Widget row(MaxChoice choice, String title, double? usd,
                  {String? subtitle}) =>
              AppBottomSheetListTile(
                key: ValueKey('max-choice-${choice.name}'),
                title: title,
                subtitle: subtitle,
                trailing: usd == null
                    ? SkeletonBar(64.w, 16.h)
                    : _Amount(money(usd)),
                onTap: usd == null
                    ? null
                    : () {
                        HapticFeedback.selectionClick();
                        Navigator.of(context).pop(choice);
                      },
              );
          bool shows(double? usd) => usd == null || usd + 1e-9 >= minimumUsd;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBottomSheetHeader(title: l10n.amountUseMaximum),
              if (shows(figures.dollarsUsd))
                row(MaxChoice.dollars, l10n.maxChoiceDollars,
                    figures.dollarsUsd),
              if (shows(figures.walletUsd))
                row(MaxChoice.wallet, l10n.maxChoiceWallet,
                    figures.walletUsd,
                    subtitle: l10n.maxChoiceWalletNote),
              SizedBox(height: 8.h),
              AppBottomSheetTextButton(
                text: l10n.cancel,
                onPressed: () => Navigator.of(context).pop(),
              ),
              SizedBox(height: 8.h),
              const KuteSheetBarSpace(),
            ],
          );
        },
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: context.colors.textPrimary,
        fontSize: 17.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
