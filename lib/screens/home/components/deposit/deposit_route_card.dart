// Shared route rows for Convert, Move, deposits and withdrawals.
// The parent sheet owns eligibility, balances and all callbacks.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/theme/app_theme.dart';

/// One end of a move: the pool or wallet the money leaves, or the one
/// it lands in.
class MoveRouteEndpoint {
  const MoveRouteEndpoint({
    required this.name,
    required this.asset,
    this.assetTint,
    this.iconData,
    this.iconColor,
    this.origin,
    this.available,
    this.onAvailableTap,
    this.detail,
    this.detailIsError = false,
    this.onTap,
  });

  /// Pool or wallet name shown on the first line ("Bitcoin",
  /// "Investing", "Predictions", a savings wallet's own name).
  final String name;

  /// Brand SVG for the mark. Ignored when [iconData] is set.
  final String asset;

  /// `ColorFilter.srcIn` tint for [asset] — hardware brand marks ship
  /// with a single-color fill that vanishes on light surfaces.
  final Color? assetTint;

  /// Glyph fallback for wallets with no brand SVG (tracked address,
  /// watch-only, generic hardware).
  final IconData? iconData;
  final Color? iconColor;

  /// Which account the money sits in: "Spending", "Savings", a Ledger's
  /// name. Null when there is only one account it could be.
  final String? origin;

  /// What this end has to move ("$124.50"), shown on the right of the
  /// row over the word "available". Null draws nothing there.
  final String? available;

  /// Tapping the available balance fills the maximum. Only the balance
  /// itself carries it, so the rest of the row still opens the picker.
  final VoidCallback? onAvailableTap;

  /// A state on the line under the name, after the origin: an
  /// over-typed amount, a balance that is loading or unavailable.
  final String? detail;

  /// Renders [detail] in the error color.
  final bool detailIsError;

  /// Null makes the row inert — a pinned endpoint shows no chevron.
  final VoidCallback? onTap;
}

/// A pinned route can omit one endpoint or disallow reversal.
class MoveRouteCard extends StatelessWidget {
  const MoveRouteCard({
    super.key,
    this.from,
    this.to,
    this.onSwap,
    this.hideSwap = false,
  }) : assert(from != null || to != null, 'a route needs at least one end');

  /// True draws no flip button at all (a pinned route that never flips),
  /// rather than the quiet disabled one a busy sheet shows.
  final bool hideSwap;

  /// Null renders the To row alone.
  final MoveRouteEndpoint? from;

  /// Null renders the From row alone.
  final MoveRouteEndpoint? to;

  /// Null disables the flip (both ends pinned, or the sheet is busy).
  final VoidCallback? onSwap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final reversible = from != null && to != null && !hideSwap;
    return Row(children: [
      Expanded(
          child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (from != null)
            _MoveRouteRow(
                key: const ValueKey('money-movement-from'),
                label: context.l10n.from,
                endpoint: from!),
          if (from != null && to != null)
            Divider(
                indent: 52.w, height: 1, thickness: .5, color: c.borderSubtle),
          if (to != null)
            _MoveRouteRow(
                key: const ValueKey('money-movement-to'),
                label: context.l10n.to,
                endpoint: to!),
        ],
      )),
      if (reversible)
        IconButton(
          key: const ValueKey('money-movement-swap'),
          onPressed: onSwap,
          tooltip: context.l10n.swap,
          style: IconButton.styleFrom(
            foregroundColor: c.textPrimary,
            minimumSize: const Size.square(48),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          icon: const Icon(Icons.swap_vert_rounded, size: 23),
        ),
    ]);
  }
}

class _MoveRouteRow extends StatelessWidget {
  const _MoveRouteRow({
    required this.label,
    required this.endpoint,
    super.key,
  });

  final String label;
  final MoveRouteEndpoint endpoint;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final origin = endpoint.origin;
    final detail = endpoint.detail;
    final available = endpoint.available;
    final body = Padding(
      padding: EdgeInsets.fromLTRB(6.w, 9.h, 6.w, 9.h),
      child: Row(
        children: [
          SizedBox(
            width: 34.sp,
            height: 34.sp,
            child: Center(
              child: endpoint.iconData != null
                  ? Container(
                      width: 32.sp,
                      height: 32.sp,
                      decoration: BoxDecoration(
                        color: (endpoint.iconColor ?? c.textPrimary)
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(endpoint.iconData,
                          color: endpoint.iconColor ?? c.textPrimary,
                          size: 18.sp),
                    )
                  : SvgPicture.asset(
                      endpoint.asset,
                      width: 32.sp,
                      height: 32.sp,
                      colorFilter: endpoint.assetTint != null
                          ? ColorFilter.mode(
                              endpoint.assetTint!, BlendMode.srcIn)
                          : null,
                    ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: c.textTertiary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        endpoint.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                    if (endpoint.onTap != null)
                      Icon(Icons.keyboard_arrow_down_rounded,
                          color: c.textTertiary, size: 18.sp),
                  ],
                ),
                if (origin == null && detail != null) ...[
                  SizedBox(height: 2.h),
                  Text(detail,
                      style: TextStyle(
                        color: endpoint.detailIsError
                            ? AppColors.error
                            : c.textSecondary,
                        fontSize: 13.sp,
                      )),
                ] else if (origin != null) ...[
                  SizedBox(height: 2.h),
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(text: origin),
                      if (detail != null) const TextSpan(text: ' · '),
                      if (detail != null)
                        TextSpan(
                          text: detail,
                          style: TextStyle(
                            color: endpoint.detailIsError
                                ? AppColors.error
                                : c.textSecondary,
                          ),
                        ),
                    ]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: c.textTertiary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.1,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (available != null) ...[
            SizedBox(width: 10.w),
            _AvailableBalance(value: available, onTap: endpoint.onAvailableTap),
          ],
        ],
      ),
    );
    if (endpoint.onTap == null) {
      return body;
    }
    return Material(
      color: Colors.transparent,
      child: InkWell(onTap: endpoint.onTap, child: body),
    );
  }
}

/// The balance on the right of a route row: the figure over the word
/// "available", in the row's own name and caption styles.
class _AvailableBalance extends StatelessWidget {
  const _AvailableBalance({required this.value, required this.onTap});

  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          context.l10n.moveAvailableCaption,
          maxLines: 1,
          style: TextStyle(
            color: c.textTertiary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
    if (onTap == null) {
      return column;
    }
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: column,
        ),
      ),
    );
  }
}
