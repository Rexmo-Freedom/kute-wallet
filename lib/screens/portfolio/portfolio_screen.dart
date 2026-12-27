// The Dollars balance opens the last Portfolio section. Inline links,
// order confirmations and notifications can open a specific section.
// Share follows the selected section and is hidden when unavailable.

import 'dart:async';

import 'package:kute/screens/portfolio/components/portfolio_pnl_chart.dart'
    show pnlShownRangeProvider, portfolioPnlVenueProvider;
import 'package:kute/screens/share/brag/brag_data.dart'
    show bragPnlAvailableProvider, bragPortfolioAvailableProvider;
import 'package:kute/screens/share/brag/brag_preview_sheet.dart'
    show showBragPnlPreviewSheet, showBragPortfolioPreviewSheet;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/screens/portfolio/investments_portfolio.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// The Portfolio, full screen (see the file header).
class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  /// The route the shell pushes it on.
  static const String route = '/portfolio';

  /// A section pill: the strip's event again, the pill staying
  /// `positions` (so `from_tab` equals `tab`) with the section as `sub`
  /// and the one it left as `from_sub`; then the section is written.
  static void pickSection(WidgetRef ref, PortfolioSection next) {
    final current = ref.read(portfolioSectionProvider);
    if (next == current) return;
    HapticFeedback.selectionClick();
    TrackingService.track('analytics_tab_selected', params: {
      'tab': 'positions',
      'from_tab': 'positions',
      'surface': 'investments',
      'sub': next.eventName,
      'from_sub': current.eventName,
    });
    ref.read(portfolioSectionProvider.notifier).state = next;
  }

  /// The bar over [section] (see the file header).
  static KuteBarContext barContext(
      BuildContext context, WidgetRef ref, PortfolioSection section) {
    final l10n = context.l10n;
    final share = switch (section) {
      PortfolioSection.activity ||
      PortfolioSection.balances =>
        ref.watch(bragPortfolioAvailableProvider)
            ? (
                l10n.bragPortfolioBarLabel,
                () => unawaited(showBragPortfolioPreviewSheet(context)),
              )
            : null,
      PortfolioSection.charts => ref.watch(bragPnlAvailableProvider)
          ? (
              l10n.bragPnlBarLabel,
              () => unawaited(showBragPnlPreviewSheet(context,
                  // The range as the hero draws it (its pill lit).
                  range: ref.read(pnlShownRangeProvider(
                      ref.read(portfolioPnlVenueProvider))),
                  // The "By product" row picked: its card alone.
                  venue: ref.read(portfolioPnlVenueProvider))),
            )
          : null,
    };
    if (share == null) {
      return const KuteBarContext.hidden();
    }
    return KuteBarContext.primary(
      label: share.$1,
      onPrimary: share.$2,
      // Never off: the card always opens.
      disabledLabel: null,
      source: 'portfolio',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final section = ref.watch(portfolioSectionProvider);
    final title = Text(
      context.l10n.walletPortfolioAction,
      style: TextStyle(
        color: c.textPrimary,
        fontSize: 20.sp,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.3,
      ),
    );
    // EXPANDED (investments_portfolio.dart, WIDE): the back button on the
    // page's left gutter (the top bar's), over the total's edge, the title
    // beside it, the page across the window.
    final PreferredSizeWidget appBar = KuteLayout.isExpanded(context)
        ? PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: SafeArea(
              bottom: false,
              child: Padding(
                key: const ValueKey('portfolio-wide-header'),
                padding:
                    const EdgeInsets.symmetric(horizontal: KuteLayout.paneGap),
                child: SizedBox(
                  height: kToolbarHeight,
                  child: Row(
                    children: [
                      const KuteBackButton(fallbackRoute: '/usd'),
                      const SizedBox(width: 12),
                      title,
                    ],
                  ),
                ),
              ),
            ),
          )
        : AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            leading: const KuteBackButton(fallbackRoute: '/usd'),
            title: title,
          );
    return Scaffold(
      backgroundColor: c.background,
      appBar: appBar,
      body: Container(
        decoration: AppDecorations.screenGradient(context),
        child: SafeArea(
          top: false,
          bottom: false,
          child: Material(
            color: Colors.transparent,
            child: KuteBarContextScope(
              barContext: barContext(context, ref, section),
              // The bar floats over the list (nothing reserves room); each
              // section ends its own scroll with the bar's clearance
              // (kuteBarScrollClearance, investments_portfolio.dart), so
              // the last row scrolls clear of the bar.
              child: InvestmentsPortfolio(
                onSection: (section) => pickSection(ref, section),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
