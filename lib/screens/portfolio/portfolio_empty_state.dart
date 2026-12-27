// Shared empty states for the Portfolio tabs and sections. Positions also
// offers a direct path to the investment markets.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/home/components/kute_dock_host.dart'
    show KuteDockClearance;
import 'package:kute/screens/shared/kute_pill_tabs.dart' show KutePill;
import 'package:kute/screens/shared/no_activity_state.dart';
import 'package:kute/services/tracking_service.dart';

/// A short, tab-specific headline and Sal centred clear of the dock.
class PortfolioEmptyState extends StatelessWidget {
  const PortfolioEmptyState(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => KuteDockClearance(
        child: Center(
          child: SingleChildScrollView(
            child: NoActivityState(
              scene: SalIdleScene.positions, title: title, cycles: 3),
          ),
        ),
      );
}

/// Sal's size in a Portfolio section's empty state, in design units.
const double kPortfolioSectionEmptySal = 96;

/// The room between the section's top (right under the pinned strip) and
/// Sal, in design units; every section's first title or square starts
/// there too. Positions reaches it as its list's 4 top inset plus the
/// overview's 18 gap (components/balances_overview.dart); Activity and P&L
/// pad by it directly (portfolio_activity.dart, investments_portfolio.dart).
const double kPortfolioSectionEmptyTop = 22;

/// The host adds [kPortfolioSectionEmptyTop] under the pinned strip.
class PortfolioSectionEmpty extends StatelessWidget {
  const PortfolioSectionEmpty({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => NoActivityState(
        scene: SalIdleScene.positions,
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        title: title,
        cycles: 3,
        salSize: kPortfolioSectionEmptySal,
        compact: true,
        titleSize: 16,
        titleWeight: FontWeight.w600,
      );
}

/// Under Positions' empty state: "Browse Investing →", the app's link
/// pill (the Activity's See all), centred; a tap opens the Investing
/// markets (`/hyperliquid`, the Investments tab on Investing) and sends
/// `portfolio_browse_investing_tapped`.
class PortfolioBrowseInvesting extends StatelessWidget {
  const PortfolioBrowseInvesting({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: KutePill(
          key: const ValueKey('portfolio-browse-investing'),
          label: context.l10n.portfolioBrowseInvesting,
          icon: Icons.arrow_forward_rounded,
          selected: true,
          link: true,
          flat: true,
          onTap: () {
            HapticFeedback.selectionClick();
            TrackingService.track('portfolio_browse_investing_tapped');
            context.go('/hyperliquid');
          },
        ),
      );
}
