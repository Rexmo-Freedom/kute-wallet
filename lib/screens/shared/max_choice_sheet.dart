// The Max chip's choice on a buy ticket (founder, 1 December 2026: "when
// clicking max a bottom modal sheet should say max amount in dollars or
// all wallet max"). Two rows, each with its exact dollar figure:
//
//  * Dollars: the largest order all the money already in dollars funds
//    with no Bitcoin swapped: the venue's own cash, the wallet's Dollars
//    and the other venue's reachable cash, every fee and the cost of
//    moving it counted;
//  * Dollars and Bitcoin: that plus the Bitcoin that can really be
//    swapped, the whole wallet. What Max fills when there is nothing to
//    choose, and what the ticket's "Available" line reads.
//
// Founder, 8 December 2026 (the slip read "Available $20.15" while the
// rows read "Dollars $5.81" and "Dollars and Bitcoin $18.88", with 233
// sats of Bitcoin): the venues are plumbing, so the Dollars row counts the
// other venue's cash too (it used to stop at the wallet's Dollars, and the
// second row's difference was Investing cash, not Bitcoin); Bitcoin too
// small to swap counts for nothing and opens no sheet
// (`swappableBitcoinLandingUsd`); and Available is the figure Max writes.
// Both rows are one rule on two reaches (`slipMaxWithReachUsd`).
//
// Every figure is an order Confirm funds as it stands, so two more things
// count for nothing: Dollars under the dollar a move on into a venue
// takes, when no Bitcoin is swapped to join them (`slipDollarsReachUsd`),
// and on the Investing ticket any amount its Confirm would turn away for
// the funding engine's buffer on what the Predictions cash brings. Each
// ticket reads the route's cost once as it opens (a read, nothing moves),
// so the line and Max stand on the same estimate and do not shift when
// the figure is written.
//
// The sheet writes the figure into the ticket, on the path Max always
// took, and the ticket remembers a "Dollars" pick: while that figure (or
// less) stands in the field, the order's funding takes no Bitcoin leg at
// Confirm (`decideOrderSources`, `useBitcoin: false`), the other venue's
// cash covering what Dollars lack. Nothing is funded, swapped or placed
// until the order is confirmed. No sheet when there is nothing to choose
// ([maxChoiceOffered]).

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/services/funding/venue_shortfall.dart';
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

/// Whether Max opens the choice: there is Bitcoin the order could really
/// swap ([bitcoinUsd] above zero, the tickets pass
/// `orderBitcoinLandingKnownUsdProvider`, zero under the Bitcoin leg's
/// minimum; or null while it is unknown) and the two figures differ by at
/// least a cent (or one is still loading). A Dollars figure under
/// [minimumUsd] leaves nothing to choose either: Max then fills the whole
/// wallet directly, as it always did. Pure.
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
