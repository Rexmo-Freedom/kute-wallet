// lib/screens/portfolio/components/position_rows.dart
//
// Dollars money: every figure here reads in dollars, whatever the Settings
// currency; only Bitcoin's conversion follows Settings
// (polymarket_amount_formatter.dart).
//
// The Portfolio's open positions as plain list rows (founder request,
// October 2026: "those cards are not fintech like"; layout "option B"),
// the way a brokerage app lists holdings, with no card, border or fill:
//
//   * leading, the real picture in a [kPortfolioRowImage] circle: a
//     Predictions market's image (the held team's crest when the event
//     names one) clipped round, an Investing market's coin logo through
//     [HlCoinIcon] (HIP-3 tickers such as xyz:NVDA included);
//   * a 5-minute crypto window's title is its own name ("BTC up or down ·
//     7:20–7:25", round_window_label.dart), which window it is being the
//     point: the card's buttons roll to the next one partway through;
//   * the title, short by construction ([polyPositionRowNames]): the held
//     outcome's own name in a many-outcome event ("Lula da Silva", "Harry
//     Kane"), a named side ("Verstappen"), the event's title when short,
//     else the market's question without "Will … ?"; the asset's name
//     ("Bitcoin", "Nvidia"). Two lines at most, never one cut short;
//   * under it one line: the event and the side held ("Brazil
//     Presidential Election · Yes"; the state in place of the side where
//     there is one: "… · Settled", "… · Selling…", the awaiting-result
//     caption), or "Long · 0.0125 BTC" (the entry price is on the position
//     screen); above 1x the leverage after the side, "Long · 5x · 0.0125
//     BTC", in every shape that writes the line (LEVERAGE AND PROTECTION
//     below);
//   * a Predictions row that is still open adds a thin bar, the held
//     side's live chance ([PortfolioChanceBar]);
//   * on the right what it is worth now (15 w600) with the P&L under it
//     in money and as a % (12, a caret, up or down: "▲ $0.61 · 5.4%"; on
//     a square or the full-width card the money 15 over its % 12,
//     [kPortfolioCornerAmountSize];
//     founder, 6 November 2026: "on each open position say how much I am
//     actually winning in dollars"); a P&L under a cent reads "$0.00 ·
//     0.0%" quietly, never a red minus ([portfolioPnlPill]).
//
// The Portfolio's one row language ([kPortfolioRowPadV] and the styles
// under it, founder 1 November 2026): the picture 32, the title 15 w500,
// the line 13, the figure 15 w600 with its change 12; the P&L venue rows
// are drawn the same. The Portfolio screen lists them in SOFT CARDS
// (founder, 1 November 2026: one style with the home Activity list; flat
// rows on the page were dropped): [PortfolioCardList], the Activity day
// card's surface, radius and inset hairline, each row inset 16 at the
// sides and 13 above and below (the home Activity's compact rows). The
// figure column at the end takes what it needs, at most 45% of the row
// (the Activity rows' rule), and scales down past that: never cut at the
// card's edge, at 375 pt and at large text alike.
//
// THE PORTFOLIO SCREEN'S POSITIONS (founder, 8 November 2026, of the rows
// in the Positions pill: "shouldnt these be also squarish like we show
// when we have investments"): the same row widgets as the Dollars Activity
// tab's SQUARES ([PortfolioPositionSquares], [PortfolioRowLayout.square]),
// two by two under their venue's heading, an odd last one full width
// (the no-orphan rule; since 1 December 2026 the lone card, see THE LONE
// CARD below). The same
// figures as every other shape and as the brag card (hlLivePnl on the
// margin, the shares at the live price). Asked with
// [PortfolioPositionSquares.holdings], they read what they hold whatever
// its length. The Dollars Overview's are these very cards, asked the same
// way (founder, 11 November 2026, on 2.2.0 (106): the Overview card must
// be THE SAME card as the Portfolio's, "we should have this little bar on
// the bottom on the overview"; until then they kept the list row's line,
// the event before the side, and no bar):
//   * the line under the name starts with the side, then the state, and
//     the event last ([PortfolioPositionRow.squareLine],
//     [polyPositionSquareLine]: "Yes · Settled · Brazil Presidential
//     Election"), so wrapping or not the side is never what goes;
//   * the name and that line wrap to the lines they need and the squares
//     of a row grow together (kute_action_cards.dart: "never cut");
//   * an open prediction shows the Predictions list row's chance bar
//     ([PortfolioChanceBar], founder 8 November 2026) under that line, above
//     the value on a square, under the name on the full-width card, where
//     there is a real chance and an entry price and nothing in place of the
//     side ([PortfolioPositionRow.holdingChance]): none settled, selling,
//     awaiting its result or on its way, none on a combo or on Investing.
//     It follows the row's own live price;
//   * a prediction whose cost is not known (PolymarketPosition.costKnown:
//     just filled, listed before its entry is priced, with no fill of its
//     own to say) writes no P&L in any shape, never its whole value as a
//     profit, and counts for none in the open P&L (portfolioOpenPnl);
//   * with balances hidden the value and the P&L are masked ("••••••",
//     "••%", no colour) and the line says nothing of the money or the size
//     ([PortfolioPositionRow.hiddenSquareLine]); the bar stays, the market's
//     own chance, without its entry tick, which would give the masked % away.
// THE LONE CARD (founder, 1 December 2026, with screenshots of the Dollars
// Overview and the Portfolio screen each showing ONE open position: "Single
// cards are a bit bland and not good. can you fix please?"): a position
// ALONE there (exactly one row given to [PortfolioPositionSquares] as
// holdings) is no longer the compact wide card but the lone card
// ([PortfolioRowLayout.lone], [kPortfolioLoneLineHeight]): the desk card's
// header (the picture, the name over the side-first line, the value over
// "▲ $0.20 · 1.0%"), the market's own line across the card (the desk
// card's sparkline or week line; a crypto round in play its own live
// price against the dashed target with the round card's countdown pill;
// no series, no row), an open prediction's chance bar across the card
// under it. Same surface, radius, press spring, tap and event; masked the
// same way with balances hidden, the market line kept. Squares, desk cards
// and list rows are unchanged. Second note, the same day, on three
// positions: "what about 3 cards, the 3rd one is bad also": the odd last
// card under two squares is the lone card too (10 under the squares, as
// before); with holdings the compact wide card ([PortfolioRowLayout.wide])
// is no longer drawn, kept only for a caller without holdings (none in the
// app today).
// THE LONG NAME (founder, 8 December 2026, with a screenshot of the "Open
// positions" column on a laptop, one 398 px desk card of "Tesla and SpaceX
// merger officially announced by December 31, 2027" whose name stood six
// lines tall, three words a line, in the column the market's line and the
// figures left it: "when the text is big please make the card look better
// this is awful this text like this"). Nothing is cut (10 November 2026),
// so the name is given room instead. On the lone and desk cards
// ([kPortfolioCardTextLines]):
//   * the name and the line under it stand at most two lines tall beside
//     the figures. One that would need more there (measured as it will be
//     drawn, at the card's own width and the phone's text size, never by
//     its length) is written across the card, from the picture to the
//     card's edge, and the rest of the header sits under it;
//   * a long name: the picture and the name on top; under the name the
//     line ("Yes") level with the value, a desk card's chance bar and facts
//     under the line, its market line and the figures where they were. The
//     lone card's line, bar and facts follow across the card as before;
//   * a long line under the name (an event's whole name after the side):
//     it goes across too, under the name; the bar and the facts, the
//     market's line and the figures are the row under it;
//   * a text written across breaks into lines of about the same length,
//     never a last word alone.
//   A card whose texts fit (every short name) is drawn exactly as before.
//   The same styles, picture, bar, line and figures either way, the same
//   masking with balances hidden; a waiting order's card and a standing
//   order's row are these cards and follow the same rule. Squares and list
//   rows are unchanged.
// LEVERAGE AND PROTECTION (founder, 1 December 2026: "how does when
// leverage is enabled the open bet [look]? how is when it is a stop limit
// set ... we have to design the open predictions and hyperliquid"). The
// position's own facts, never advice, never a nudge either way:
//   * above 1x the line under the name says the leverage after the side
//     ([hlPositionLine], hlLeverageFigure: "5x", "3.5x"), lone, desk,
//     square and list alike; masked balances keep it (no money in it). At
//     1x nothing changes anywhere;
//   * the lone and desk cards, above 1x ([HlPositionFacts]): the
//     liquidation price as a dashed level on the market's line when within
//     the line's range extended by at most a third (position_levels.dart;
//     the line is never squashed), then the chance bar's own bar filled
//     with the room left between the entry and the liquidation
//     ([HlLiquidationBar], [hlLiquidationRoom]) and one quiet line,
//     "Liquidation $58,200 · 12% away", the position screen's Liquidation
//     tile's own price, distance and colour (neutral until the price
//     closes in, hl_liquidation_distance.dart). The price is the venue's
//     (hlLiquidationPrice), cross included; a leveraged cross position
//     the venue gives none for writes "Depends on the other positions
//     sharing this balance" and draws no level or bar;
//   * a square above 1x: the liquidation bar where a prediction's chance
//     bar goes ([PortfolioPositionRow.squareBar]); no extra line;
//   * the lone and desk cards, any leverage: the resting stop loss and take
//     profit (the spending account's protective orders) as dashed levels
//     under the same rule and as chips under the line ("Stop $58,000",
//     "Take profit $70,000", HlMetaChip); a trailing stop has no fixed
//     price and is not drawn. Squares: nothing more.
//   Predictions positions carry no app-side sell rule (standing orders only
//   place; "Protect it" there is a resting limit sell at the venue), so a
//   prediction's card is unchanged; its resting sell is a waiting-order
//   card (waiting_order_cards.dart).
// The rows drawn the older way: the Investing list's own row
// ([PortfolioRowLayout.market]), and the P&L tab's closed positions
// ([PortfolioClosedRow], [PortfolioRowLayout.position]: the name with its
// side chip, HlMetaChip, the day under it, the result at the end; a tap
// opens its receipt, portfolio_closed_receipt.dart).
// Every row is its own widget watching only what it needs, so a price
// tick repaints one row. Taps open the same screens the cards opened,
// with the same `open_investments_position_tapped` event.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:kute/screens/polymarket/components/market_card.dart'
    show polyThumbShown;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/portfolio_performance.dart' show PredictionRecord;
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/models/polymarket_model.dart' show PolymarketEvent;
import 'package:kute/providers/hyperliquid_live_prices_provider.dart';
import 'package:kute/providers/hyperliquid_trading_provider.dart'
    show hyperliquidTradingProvider;
import 'package:kute/providers/hyperliquid_sparkline_provider.dart'
    show hyperliquidSparklineProvider;
import 'package:kute/providers/hyperliquid_markets_provider.dart'
    show hyperliquidAccountMarketProvider, hyperliquidSpotMarketsProvider;
import 'package:kute/providers/placing_polymarket_bet_provider.dart';
import 'package:kute/providers/polymarket_browse_provider.dart'
    show PolymarketPosition;
import 'package:kute/providers/polymarket_card_spark_provider.dart'
    show polyCardSparkProvider;
import 'package:kute/providers/polymarket_live_prices_provider.dart';
import 'package:kute/providers/polymarket_provider.dart'
    show BtcPriceSnapshot, cryptoRoundProvider;
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/screens/home/components/btc_predict_chart.dart'
    show BtcPredictChart, kBtcPredictChartWindow;
import 'package:kute/screens/hyperliquid/components/hl_charts.dart'
    show HlLineSparkline;
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart';
import 'package:kute/screens/hyperliquid/components/hl_format.dart';
import 'package:kute/screens/home/components/action_pill.dart'
    show greenColor, redColor;
import 'package:kute/screens/hyperliquid/components/hl_isolated_margin.dart';
import 'package:kute/screens/hyperliquid/components/hl_liquidation_distance.dart'
    show
        HlLiquidationText,
        hlLiqDistanceColor,
        hlLiquidationDistance,
        hlLiquidationPrice,
        hlPositionMark;
import 'package:kute/screens/hyperliquid/components/hl_protect_rules.dart'
    show hlProtectiveOrdersFor;
import 'package:kute/screens/portfolio/components/position_levels.dart';
import 'package:kute/screens/hyperliquid/components/hl_market_card.dart'
    show HlListRow;
import 'package:kute/screens/hyperliquid/components/hl_position_detail_sheet.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/polymarket/components/round_window_label.dart';
import 'package:kute/screens/polymarket/components/combo_detail_sheet.dart';
import 'package:kute/screens/polymarket/components/crypto_round_card.dart'
    show CryptoCardOnScreen, CryptoRoundCountdownPill, cryptoRoundClockText;
import 'package:kute/screens/polymarket/components/game_time.dart'
    show polyMinuteTickProvider;
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/market_card.dart'
    show PolyCardThumbnail, polyCardWeekLine;
import 'package:kute/screens/polymarket/components/poly_chart_tags.dart'
    show polyChartOutcomeName;
import 'package:kute/screens/polymarket/components/position_awaiting.dart';
import 'package:kute/screens/polymarket/components/position_detail_sheet.dart'
    show PositionDetailSheet, polyPositionEnd;
import 'package:kute/screens/portfolio/poly_position_events.dart'
    show polyPositionEventProvider;
import 'package:kute/screens/shared/all_activity.dart'
    show ActivitySquareGrid;
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/screens/shared/kute_side_panel.dart' show SlipHeldLine;
import 'package:kute/screens/shared/kute_motion.dart'
    show KutePressable, RollingFigure;
import 'package:kute/screens/shared/kute_skeleton.dart'
    show KuteSkeleton, SkeletonBar;
import 'package:kute/screens/shared/market_groups.dart' show marketGroupDivider;
import 'package:kute/screens/shared/transactions_builder.dart'
    show kActivitySquareHeight;
import 'package:kute/services/polymarket/combos/combo_models.dart';
import 'package:kute/services/polymarket/crypto_round.dart'
    show PolyCryptoRound, polyCryptoRoundOf, polyRoundTicker;
import 'package:kute/services/polymarket/market_display_title.dart';
import 'package:kute/services/polymarket/poly_card_spark_store.dart'
    show polyCardSparkValues;
import 'package:kute/services/hyperliquid/hl_sparkline_cache.dart'
    show hlSparklineWithLivePrice;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// A row's picture (a circle) and the gap after it.
const double kPortfolioRowImage = 32;
const double kPortfolioRowGap = 12;

/// THE PORTFOLIO'S ONE ROW LANGUAGE (founder, 1 November 2026: "the vibes
/// are different" between Portfolio and P&L Charts): a position row here
/// and a P&L venue row (portfolio_pnl_chart.dart, PnlVenueRow) are drawn
/// the same: the picture at [kPortfolioRowImage], the title 15 w500, the
/// line under it 13 in textSecondary, the figure 15 w600 at the end with
/// its change 12 under it. Off a card, [kPortfolioRowPadV] above and below
/// each row; in a [PortfolioCardList], [kPortfolioCardRowPadV] and
/// [kPortfolioCardInset] with a hairline between rows.
const double kPortfolioRowPadV = 7;

/// A row's padding inside a [PortfolioCardList]: the home Activity list's
/// compact rows (transactions_builder.dart: 16 at the sides, 13 above and
/// below).
const double kPortfolioCardInset = 16;
const double kPortfolioCardRowPadV = 13;

/// The most of a row its figure column at the end may take before it
/// scales down (the Activity rows' rule, TransactionRowContent).
const double kPortfolioRowFiguresShare = 0.45;

/// A row's title: 15 w500.
TextStyle portfolioRowTitleStyle(BuildContext context) => TextStyle(
      color: context.colors.textPrimary,
      fontSize: 15.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.2,
      height: 1.25,
    );

/// The line under a row's title: 13 in textSecondary.
TextStyle portfolioRowSubStyle(BuildContext context) => TextStyle(
      color: context.colors.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.1,
      height: 1.3,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

/// A row's figure at the end: 15 w600, tabular.
TextStyle portfolioRowFigureStyle(BuildContext context, {Color? color}) =>
    TextStyle(
      color: color ?? context.colors.textPrimary,
      fontSize: 15.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      height: 1.25,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

/// The change under a row's figure: 12, in its colour.
TextStyle portfolioRowChangeStyle(Color color) => TextStyle(
      color: color,
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.1,
      height: 1.3,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

/// The insets of every [PortfolioPositionRow] (and P&L venue row) below
/// it: none at the sides and [kPortfolioRowPadV] above and below where the
/// rows sit on the page, the card's row padding where a
/// [PortfolioCardList] draws them. The inset is inside each row's ink, so
/// a press still reaches the card's edges.
class PortfolioRowInset extends InheritedWidget {
  const PortfolioRowInset(
      {super.key,
      required this.horizontal,
      this.vertical,
      required super.child});

  /// Logical pixels, already scaled.
  final double horizontal;

  /// Logical pixels, already scaled; null: [kPortfolioRowPadV].
  final double? vertical;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PortfolioRowInset>()
          ?.horizontal ??
      0;

  /// The padding above and below a row.
  static double verticalOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PortfolioRowInset>()
          ?.vertical ??
      kPortfolioRowPadV.h;

  @override
  bool updateShouldNotify(PortfolioRowInset oldWidget) =>
      horizontal != oldWidget.horizontal || vertical != oldWidget.vertical;
}

/// The Portfolio's soft card list (founder, 1 November 2026: one style
/// with the home Activity list): the Activity day card's surface, radius,
/// border and soft shadow ([PremiumGroupContainer.decorationOf]), its rows
/// inside it at [kPortfolioCardInset] / [kPortfolioCardRowPadV] with the
/// inset hairline between them, starting where a row's text does
/// ([marketGroupDivider]), the rows' press ink clipped to the corners.
/// [after] (a fold row, a skeleton) follows the rows, past the same
/// hairline when [afterHairline].
class PortfolioCardList extends StatelessWidget {
  const PortfolioCardList(
      {super.key,
      required this.rows,
      this.after,
      this.afterHairline = true,
      this.hairlines = true,
      this.indent});

  final List<Widget> rows;
  final Widget? after;
  final bool afterHairline;

  /// Where the hairline starts, logical pixels; null: [hairlineIndent],
  /// the rows' text (rows with no picture start theirs at the inset).
  final double? indent;

  /// The inset hairline between rows; false for the Investing list's
  /// rows ([PortfolioRowLayout.market]), which draw none.
  final bool hairlines;

  /// Where the hairline starts, from the card's edge: the rows' text.
  static double hairlineIndent() =>
      (kPortfolioCardInset + kPortfolioRowImage + kPortfolioRowGap).w;

  @override
  Widget build(BuildContext context) {
    final indent = this.indent ?? hairlineIndent();
    return DecoratedBox(
      decoration: PremiumGroupContainer.decorationOf(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PremiumGroupContainer.radius),
        child: PortfolioRowInset(
          horizontal: kPortfolioCardInset.w,
          vertical: kPortfolioCardRowPadV.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0 && hairlines) marketGroupDivider(context, indent),
                rows[i],
              ],
              if (after case final a?) ...[
                if (rows.isNotEmpty && afterHairline && hairlines)
                  marketGroupDivider(context, indent),
                a,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A standing order placing into the position under it (the Dollars
/// Overview's ONE card, founder 10 November 2026: "show the actual one,
/// with placing and when it's placed, we just show placed";
/// dollars_activity_tab.dart): the listed position's own row
/// ([PolyPositionRow], [HlPositionRow], [HlSpotRow]) says [status] where
/// its state goes ("Yes · Placing", "Long · Order placed"), and [onTap],
/// when given, takes the row's tap (the order's money journey, where it
/// can still be cancelled) in place of the position's. A row selling says
/// so first. Nothing above: the row as it is.
class PortfolioRowStatusScope extends InheritedWidget {
  const PortfolioRowStatusScope(
      {super.key, required this.status, this.onTap, required super.child});

  final String status;
  final VoidCallback? onTap;

  static PortfolioRowStatusScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PortfolioRowStatusScope>();

  @override
  bool updateShouldNotify(PortfolioRowStatusScope old) =>
      old.status != status || old.onTap != onTap;
}

/// How a [PortfolioPositionRow] is drawn (see the file header): the
/// Portfolio's own row ([list]), the Investing list's row ([market]), a
/// big square ([square]), the full-width compact card an odd last
/// square becomes without holdings ([wide], [PortfolioPositionSquares]),
/// or the Portfolio
/// screen's Positions row ([position]: the name and its side chip, a
/// quiet note under it where there is one, the value over the P&L since
/// it was opened, "+$1.20 (+8.0%)").
///
/// [lone]: every full-width card of the Portfolio screen's Positions and
/// the Dollars Overview, a position alone or the odd last one (see
/// [PortfolioPositionSquares], founder 1 December 2026).
enum PortfolioRowLayout { list, market, square, wide, position, desk, lone }

/// The [PortfolioRowLayout] of the position rows under it; none above:
/// [PortfolioRowLayout.list].
class PortfolioRowLayoutScope extends InheritedWidget {
  const PortfolioRowLayoutScope(
      {super.key,
      required this.layout,
      this.holdings = false,
      this.squareInnerWidth,
      required super.child});

  final PortfolioRowLayout layout;

  /// The room inside a square, its padding off: what its chance bar runs
  /// across. Handed down because a holdings square sits in an
  /// IntrinsicHeight (ActivitySquareGrid.equalHeights), where it cannot ask
  /// with a LayoutBuilder. Null: no square under it knows.
  final double? squareInnerWidth;

  /// The squares of the Portfolio screen's Positions
  /// ([PortfolioPositionSquares.holdings]).
  final bool holdings;

  /// Whether the rows under it are the Portfolio screen's holdings.
  static bool holdingsOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<PortfolioRowLayoutScope>()
          ?.holdings ??
      false;

  /// [squareInnerWidth] of the scope above.
  static double? squareInnerWidthOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<PortfolioRowLayoutScope>()
      ?.squareInnerWidth;

  static PortfolioRowLayout of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<PortfolioRowLayoutScope>()
          ?.layout ??
      PortfolioRowLayout.list;

  @override
  bool updateShouldNotify(PortfolioRowLayoutScope old) =>
      old.layout != layout ||
      old.holdings != holdings ||
      old.squareInnerWidth != squareInnerWidth;
}

/// How many of [positions] open positions the Portfolio screen draws as
/// squares: full rows of two only, two for two or three, four from four
/// (the rest are their venue's rows); a single position is the one
/// full-width lone card ([PortfolioPositionSquares]: never a lone half
/// square). Pure for the tests.
int portfolioSquareCount(int positions) => positions >= 4
    ? 4
    : positions >= 2
        ? 2
        : positions == 1
            ? 1
            : 0;

/// The square's logo (the Latest square's icon size) and inner padding.
const double kPortfolioSquareIcon = 40;
const double _kSquarePad = 14;

/// The gap between squares, each way (ActivitySquareGrid's), and over the
/// full-width card under them.
const double kPortfolioSquareGap = 10;

/// THE NO-ORPHAN RULE (founder, 6 November 2026, on three open positions
/// on the Dollars Activity tab, the third a half square alone on its row:
/// "should the 3rd one be rectangular and not with this disposition?"):
/// [rows] (the positions' own rows, biggest first) as squares two by two
/// (ActivitySquareGrid, [PortfolioRowLayout.square]), and an odd last one
/// as one full-width card under them
/// ([PortfolioRowLayout.wide]: the logo, the name over the side held, the
/// value, the P&L in money over its %), never a lone half square. The
/// Dollars Activity tab's squares (up to four) and the Portfolio screen's
/// Positions (every position of a venue) both draw through it, both as
/// [holdings]. There every full-width card, a position alone or the odd
/// last one under the squares, is the lone card ([PortfolioRowLayout.lone],
/// founder 1 December 2026: "Single cards are a bit bland", then "what
/// about 3 cards, the 3rd one is bad also"): the desk card's header with
/// the market's own line under it at the card's width. The compact wide
/// card stays only for callers without [holdings] (none in the app).
class PortfolioPositionSquares extends StatelessWidget {
  const PortfolioPositionSquares(
      {super.key, required this.rows, this.holdings = false});

  final List<Widget> rows;

  /// The Portfolio screen's Positions and the Dollars Overview's (see the
  /// file header): the side first, an open prediction's chance bar, the
  /// figures masked with balances hidden. False: the list row's line and
  /// no bar, reading no setting (no caller in the app since the Overview
  /// asked for the Portfolio's cards, 11 November 2026). Either way
  /// nothing is cut (founder, 10 November 2026, on 2.2.0 (99): "on the
  /// overview the text is cut"): the name and the line under it wrap to
  /// the lines they need, a row of squares as tall as its tallest.
  final bool holdings;

  @override
  Widget build(BuildContext context) {
    // Holdings: every full-width card is the lone card (founder, 1
    // December 2026, second note), one alone or the odd last one.
    final full = holdings ? PortfolioRowLayout.lone : PortfolioRowLayout.wide;
    if (holdings && rows.length == 1) {
      return PortfolioRowLayoutScope(
        layout: full,
        holdings: true,
        child: rows.single,
      );
    }
    final paired = rows.length - rows.length % 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (paired > 0)
          LayoutBuilder(
            builder: (context, box) => PortfolioRowLayoutScope(
              layout: PortfolioRowLayout.square,
              holdings: holdings,
              // ActivitySquareGrid's half, its padding off.
              squareInnerWidth: (box.maxWidth - kPortfolioSquareGap.w) / 2 -
                  _kSquarePad.w * 2,
              child: ActivitySquareGrid(
                  equalHeights: true, children: rows.sublist(0, paired)),
            ),
          ),
        if (rows.length.isOdd) ...[
          if (paired > 0) SizedBox(height: kPortfolioSquareGap.w),
          PortfolioRowLayoutScope(
            layout: full,
            holdings: holdings,
            child: rows.last,
          ),
        ],
      ],
    );
  }
}

/// The Dollars Overview's squares on EXPANDED (usd_account_screen.dart,
/// round two): [rows] as holdings squares side by side in ONE row, each
/// [columnWidth] wide (a column of the page's grid), [gap] apart, all as
/// tall as the tallest; the row as wide as it needs, for its caller to
/// centre. One alone is the wide card, two columns wide (the no-orphan
/// rule kept).
class PortfolioPositionSquareRow extends StatelessWidget {
  const PortfolioPositionSquareRow(
      {super.key,
      required this.rows,
      required this.columnWidth,
      required this.gap});

  final List<Widget> rows;
  final double columnWidth;
  final double gap;

  @override
  Widget build(BuildContext context) {
    if (rows.length == 1) {
      return SizedBox(
        width: columnWidth * 2 + gap,
        child: PortfolioRowLayoutScope(
          layout: PortfolioRowLayout.wide,
          holdings: true,
          child: rows.single,
        ),
      );
    }
    return PortfolioRowLayoutScope(
      layout: PortfolioRowLayout.square,
      holdings: true,
      squareInnerWidth: columnWidth - _kSquarePad.w * 2,
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) SizedBox(width: gap),
              SizedBox(width: columnWidth, child: rows[i]),
            ],
          ],
        ),
      ),
    );
  }
}

/// Two squares' shimmer while a venue is first read with nothing listed:
/// the squares' own size, so nothing moves when they land.
class PortfolioSquaresSkeleton extends StatelessWidget {
  const PortfolioSquaresSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final height = portfolioSquareHeight(context);
    Widget square() => KuteSkeleton(
          child: SkeletonBar(double.infinity, height,
              radius: PremiumGroupContainer.radius),
        );
    return Row(
      children: [
        Expanded(child: square()),
        SizedBox(width: kPortfolioSquareGap.w),
        Expanded(child: square()),
      ],
    );
  }
}

/// A P&L as the Investing rows write a change: "▲ 4.0%" / "▼ 4.0%" in the
/// up / down colour, "0.0%" quietly when flat ([portfolioPnlPill]'s
/// figure, its sign turned into the arrow). With its [amount] in money
/// (unsigned, "$0.61"), the money first: "▲ $0.61 · 4.0%", "$0.00 · 0.0%"
/// quietly when flat.
({String text, Color color}) portfolioArrowPnl(
    BuildContext context, ({String text, PortfolioPnlTone tone}) pnl,
    {String? amount}) {
  final percent = pnl.text.replaceFirst(RegExp(r'^[+\u2212-]'), '');
  final shown = amount == null ? percent : '$amount · $percent';
  return switch (pnl.tone) {
    PortfolioPnlTone.up => (text: '▲ $shown', color: greenColor),
    PortfolioPnlTone.down => (text: '▼ $shown', color: redColor),
    PortfolioPnlTone.flat => (
        text: shown,
        color: context.colors.textSecondary
      ),
  };
}

/// The P&L in a square's corner: the money with its arrow over the %
/// ("▲ $0.61" over "5.4%"), both in the result's colour; without [amount],
/// the % alone with its arrow, as before.
typedef PortfolioCornerPnl = ({String? amount, String percent, Color color});

/// [pnl] as a square's corner writes it ([PortfolioCornerPnl]).
PortfolioCornerPnl portfolioCornerPnl(
    BuildContext context, ({String text, PortfolioPnlTone tone}) pnl,
    {String? amount}) {
  final arrow = portfolioArrowPnl(context, pnl);
  if (amount == null) {
    return (amount: null, percent: arrow.text, color: arrow.color);
  }
  final lead = switch (pnl.tone) {
    PortfolioPnlTone.up => '▲ ',
    PortfolioPnlTone.down => '▼ ',
    PortfolioPnlTone.flat => '',
  };
  return (
    amount: '$lead$amount',
    percent: pnl.text.replaceFirst(RegExp(r'^[+\u2212-]'), ''),
    color: arrow.color,
  );
}

/// The size of the P&L in money in a square's or the full-width card's
/// corner: 15, the rows' figure size, a step up from the corner's 13
/// (founder, 10 November 2026, on 2.2.0 (101): "the amount I am winning
/// should be a bit bigger"); its % stays 12 under it, the value stays the
/// biggest figure.
const double kPortfolioCornerAmountSize = 15;

/// [corner] (the corner's own style, in the P&L's colour) at
/// [kPortfolioCornerAmountSize]: the P&L in money.
TextStyle portfolioCornerAmountStyle(TextStyle corner) => corner.copyWith(
    fontSize: kPortfolioCornerAmountSize.sp, letterSpacing: -0.2);

/// A position square's height: [kActivitySquareHeight], or its content at
/// the viewer's text size when that is taller (no overflow at an
/// accessibility size).
double portfolioSquareHeight(BuildContext context) {
  final scaler = MediaQuery.textScalerOf(context);
  // The top row: the logo, or the corner's two lines (the P&L in money
  // over its %) when they are taller at the viewer's text size.
  final corner = scaler.scale(kPortfolioCornerAmountSize.sp) * 1.2 +
      1.h +
      scaler.scale(12.sp) * 1.3;
  final top = corner > kPortfolioSquareIcon.w ? corner : kPortfolioSquareIcon.w;
  final content = _kSquarePad.w * 2 +
      top +
      10.w +
      scaler.scale(13.sp) * 1.25 +
      2.h +
      scaler.scale(12.sp) * 1.3 +
      4.h +
      scaler.scale(22.sp) * 1.2 +
      // A pixel of slack for rounding.
      2;
  final least = kActivitySquareHeight.w;
  return content > least ? content : least;
}

/// How a P&L reads: a gain, a loss, or nothing worth a colour.
enum PortfolioPnlTone { up, down, flat }

/// The P&L pill under a row's value: "+4.0%", "−4.0%", or "0.0%" (flat,
/// no sign) when the P&L is under a cent or its % rounds to nothing.
/// Null when there is no % to write. Pure for the tests.
({String text, PortfolioPnlTone tone})? portfolioPnlPill(double pnl,
    {double? percent}) {
  if (percent == null || !percent.isFinite) return null;
  if (!pnl.isFinite || pnl.abs() < 0.005 || percent.abs() < 0.05) {
    return (text: '0.0%', tone: PortfolioPnlTone.flat);
  }
  final up = pnl > 0;
  return (
    text: '${up ? '+' : '−'}${percent.abs().toStringAsFixed(1)}%',
    tone: up ? PortfolioPnlTone.up : PortfolioPnlTone.down,
  );
}

/// A Predictions row's words: its [title], the [context] the secondary
/// line starts with ('' for none) and whether the title already is the
/// side held ([titleIsSide], "Verstappen"), so the line does not repeat
/// it.
typedef PolyRowNames = ({String title, String context, bool titleIsSide});

/// The longest a title may be to count as short (the event's title, a
/// named side).
const int kPolyRowShortTitle = 28;

/// Sides that say nothing alone ("Up" of "Bitcoin Up or Down"): never a
/// title.
const Set<String> _kPlainSides = {
  'yes', 'no', 'up', 'down', 'over', 'under', 'odd', 'even', //
  'higher', 'lower', 'above', 'below',
};

String _capitalised(String t) =>
    t.isEmpty ? t : '${t[0].toUpperCase()}${t.substring(1)}';

/// Words after a question's "Will" that leave no sentence once it goes
/// ("Will it rain tomorrow?" never reads "It rain tomorrow").
const Set<String> _kPronouns = {
  'it', 'there', 'this', 'that', 'these', 'those', 'we', 'you', 'they', //
  'he', 'she', 'i', 'anyone', 'someone', 'anybody', 'somebody',
};

/// [text] (a market question, an event title) shortened for a row: no
/// leading "Will " or trailing "?" (a question whose "Will" a pronoun
/// follows stays whole: "Will it rain tomorrow?"), no trailing "(…)"
/// aside, cut at
/// " - " ("Bitcoin Up or Down - October 25, 9AM ET") or after a "Who
/// will finish higher: …" lead of three words or more, an ISO date
/// written by [date] ("2026-10-25" -> "Oct 25").
String polyRowShortText(String text, {String Function(DateTime)? date}) {
  var t = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  final words = t.toLowerCase().split(' ');
  if (words.length > 1 &&
      words.first == 'will' &&
      _kPronouns.contains(words[1])) {
    return t;
  }
  if (t.endsWith('?')) t = t.substring(0, t.length - 1).trimRight();
  if (t.length > 5 && t.toLowerCase().startsWith('will ')) {
    t = _capitalised(t.substring(5));
  }
  final aside = t.replaceFirst(RegExp(r'\s*\([^()]*\)$'), '');
  if (aside.isNotEmpty) t = aside;
  final dash = t.indexOf(' - ');
  if (dash >= 6) t = t.substring(0, dash);
  final colon = t.indexOf(': ');
  if (colon > 0 && t.substring(0, colon).split(' ').length >= 3) {
    t = t.substring(0, colon);
  }
  if (date != null) {
    t = t.replaceAllMapped(RegExp(r'\b\d{4}-\d{2}-\d{2}\b'), (m) {
      final d = DateTime.tryParse(m[0]!);
      return d == null ? m[0]! : date(d);
    });
  }
  return t;
}

/// The held market's own name in a many-outcome [event] (Polymarket's
/// `groupItemTitle`: "Lula da Silva", "Real Madrid"); null when the
/// market is not one of its sub-markets or carries no name of its own
/// (a question-shaped label falls back to the question).
String? _subMarketName(
    PolymarketEvent event, String question, String? marketId, String? tokenId) {
  for (final o in [...event.outcomes, ...event.hiddenOutcomes]) {
    if (o.noTokenId == null) continue;
    final match = (marketId != null &&
            marketId.isNotEmpty &&
            o.conditionId == marketId) ||
        (tokenId != null && (o.tokenId == tokenId || o.noTokenId == tokenId));
    if (!match) continue;
    var name = o.name.trim();
    if (name.isEmpty || name == question.trim()) return null;
    final aside = name.replaceFirst(RegExp(r'\s*\([^()]*\)$'), '');
    if (aside.isNotEmpty) name = aside;
    return name;
  }
  return null;
}

/// A sub-market's own name that says nothing without its question: a
/// date ("December 31, 2026", "June"), a number or a range ("100-119",
/// "↑ 110,000"). A row is never titled by one alone (founder, 7 November
/// 2026, a page titled only "December 31, 2026"); a person's or a team's
/// name is ("Lula da Silva", over the event's name).
bool _bareItemTitle(String name) {
  final n = name.trim().toLowerCase();
  if (RegExp(r'\d').hasMatch(n)) return true;
  return RegExp(r'^(?:january|february|march|april|may|june|july|august|'
          r'september|october|november|december|jan|feb|mar|apr|jun|jul|'
          r'aug|sept?|oct|nov|dec)\.?$')
      .hasMatch(n);
}

/// What a "Will X win the 2026 Ballon d'Or?" question asks after its
/// candidate [named], for a row with no event yet: "Win 2026 Ballon
/// d'Or", "Win Oct 25".
String _questionRest(
    String question, String named, String Function(DateTime)? date) {
  final short = polyRowShortText(question, date: date);
  final at = short.indexOf(named);
  if (at < 0) return '';
  final words = short
      .substring(at + named.length)
      .trim()
      .split(' ')
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.length > 1 && {'the', 'on', 'in'}.contains(words[1])) {
    words.removeAt(1);
  }
  return _capitalised(words.join(' '));
}

/// A Predictions row's title and context (see the file header), from the
/// market's [question], the [side] held and its [event] when loaded.
/// [date] writes an ISO date found in a title. [windowName] is a 5-minute
/// window's own name ("BTC up or down · 7:20–7:25",
/// [polyRoundWindowNameOf]): it is the title, or a row would read "Bitcoin
/// Up or Down" for every window. Pure for the tests.
PolyRowNames polyPositionRowNames({
  required String question,
  required String side,
  String? marketId,
  String? tokenId,
  PolymarketEvent? event,
  String Function(DateTime)? date,
  String? windowName,
}) {
  if (windowName != null) {
    return (title: windowName, context: '', titleIsSide: false);
  }
  final held = side.trim();
  // The event's name, its blank ("by...?") taken out.
  final eventName = event == null
      ? ''
      : polyRowShortText(polyMarketDisplayTitle(event.title), date: date);
  final candidate =
      event == null ? null : _subMarketName(event, question, marketId, tokenId);
  if (candidate != null && !_bareItemTitle(candidate)) {
    return (title: candidate, context: eventName, titleIsSide: false);
  }
  // One market of a grouped event (a deadline of "… by...?", the one it
  // has left open): the event's name alone never says which, so the row
  // is titled by the market's own question.
  final grouped = event != null &&
      (candidate != null ||
          event.marketQuestion != null ||
          polyTitleHasPlaceholder(event.title));
  final binary = held.toLowerCase() == 'yes' || held.toLowerCase() == 'no';
  if (!binary &&
      held.isNotEmpty &&
      held.length <= kPolyRowShortTitle &&
      !_kPlainSides.contains(held.toLowerCase())) {
    return (
      title: held,
      context: eventName.isNotEmpty
          ? eventName
          : polyRowShortText(question, date: date),
      titleIsSide: true,
    );
  }
  if (!grouped &&
      eventName.isNotEmpty &&
      eventName.length <= kPolyRowShortTitle) {
    return (title: eventName, context: '', titleIsSide: false);
  }
  if (event == null) {
    final named = polyChartOutcomeName(question);
    if (named.isNotEmpty &&
        named != question.trim() &&
        named.length <= kPolyRowShortTitle) {
      return (
        title: named,
        context: _questionRest(question, named, date),
        titleIsSide: false,
      );
    }
  }
  final title = polyRowShortText(question, date: date);
  return (
    title: title,
    // The event's name says nothing the grouped market's question does not.
    context: grouped &&
            title.toLowerCase().contains(eventName.toLowerCase())
        ? ''
        : eventName,
    titleIsSide: false,
  );
}

/// The secondary line of a Predictions row: "{context} · {side}", the
/// [status] in place of the side where there is one, the context left out
/// where it reads as the title.
String polyPositionRowLine(PolyRowNames names, String side, {String? status}) {
  final ctx = names.context.isNotEmpty &&
          names.context.toLowerCase() != names.title.toLowerCase()
      ? names.context
      : '';
  final parts = [
    if (ctx.isNotEmpty) ctx else if (!names.titleIsSide && status != null) side,
    if (status != null) status else if (!names.titleIsSide) side,
  ];
  return parts.isEmpty ? (status ?? side) : parts.join(' · ');
}

/// The line under a Predictions square's name on the Portfolio screen's
/// Positions ([PortfolioPositionRow.squareLine]): what is held first, so
/// it is the last thing a narrow square could lose: the side (none where
/// the title already is it, [polyPositionRowChip]), the [status] where
/// there is one, then the event where it is not the title ("Yes ·
/// Sunderland AFC vs. Chelsea FC", "No · Settled"). Pure for the tests.
String polyPositionSquareLine(PolyRowNames names, String side,
    {String? status}) {
  final ctx = names.context.isNotEmpty &&
          names.context.toLowerCase() != names.title.toLowerCase()
      ? names.context
      : '';
  final parts = [
    if (polyPositionRowChip(names, side) case final chip?) chip,
    if (status != null) status,
    if (ctx.isNotEmpty) ctx,
  ];
  return parts.isEmpty ? side.trim() : parts.join(' · ');
}

/// The quiet note under a Predictions row's name on the Portfolio
/// screen's Positions ([PortfolioRowLayout.position], whose side chip
/// says the side): the event where it is not the title, then the
/// [status] where there is one ("Brazil Presidential Election",
/// "Settled"); null with neither.
String? polyPositionRowNote(PolyRowNames names, {String? status}) {
  final ctx = names.context.isNotEmpty &&
          names.context.toLowerCase() != names.title.toLowerCase()
      ? names.context
      : '';
  final parts = [if (ctx.isNotEmpty) ctx, if (status != null) status];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// The side chip of a Predictions row ([PortfolioRowLayout.position]):
/// the side held ("Yes", "No", an outcome's name), none where the title
/// already is the side ("Verstappen").
String? polyPositionRowChip(PolyRowNames names, String side) {
  final held = side.trim();
  if (names.titleIsSide || held.isEmpty) return null;
  if (held.toLowerCase() == names.title.trim().toLowerCase()) return null;
  return held;
}

/// A Predictions position's name where nothing goes under it (the
/// Investing list's row): the title with the side held after
/// it ("Lakers · No", "Bitcoin Up or Down · Up"), the title alone when it
/// is the side ("Verstappen") or the side is a plain Yes. [question] is
/// the market's question for a position whose event is not read: a name
/// cut from it ("Bitcoin" of "Will Bitcoin reach \$150,000 in 2026?", its
/// rest on the line the Investing row does not have) reads as the whole
/// short question instead ("Bitcoin reach \$150,000 in 2026").
String polyPositionListName(PolyRowNames names, String side,
    {String? question, String Function(DateTime)? date}) {
  final held = side.trim();
  final title = question != null &&
          names.context.isNotEmpty &&
          !names.titleIsSide
      ? polyRowShortText(question, date: date)
      : names.title;
  if (names.titleIsSide ||
      held.isEmpty ||
      held.toLowerCase() == 'yes' ||
      held.toLowerCase() == title.trim().toLowerCase()) {
    return title;
  }
  return '$title · $held';
}

/// [rows] with a hairline between each, starting where the text does.
List<Widget> portfolioRowsWithHairlines(
    BuildContext context, List<Widget> rows) {
  final c = context.colors;
  return [
    for (var i = 0; i < rows.length; i++) ...[
      if (i > 0)
        Divider(
          color: context.isDark ? c.border : c.borderSubtle,
          height: 1,
          thickness: 0.5,
          indent: kPortfolioRowImage.w + kPortfolioRowGap.w,
        ),
      rows[i],
    ],
  ];
}

/// The quiet count above the rows ("3 positions").
class PortfolioPositionsCount extends StatelessWidget {
  const PortfolioPositionsCount({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: 4.h),
        child: Text(
          context.l10n.portfolioPositionsCount(count),
          key: const ValueKey('portfolio-positions-count'),
          style: TextStyle(
            color: context.colors.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.1,
          ),
        ),
      );
}

/// The room a row keeps for its value and pill when it sizes its chance
/// bar, so every bar in the list is as long as the others whatever the
/// figures beside it.
const double kPortfolioRowValueRoom = 96;

/// The held side's chance as a thin bar: 3 pt, rounded, [width] long, the
/// accent over the border colour, with a small upright tick at [entry],
/// the price the position was bought at (where it sits): fill past the
/// tick is the way to a gain.
class PortfolioChanceBar extends StatelessWidget {
  const PortfolioChanceBar(
      {super.key,
      required this.chance,
      required this.width,
      this.entry,
      this.color});

  /// 0 to 1.
  final double chance;
  final double width;

  /// The average price paid, 0 to 1; null draws no tick.
  final double? entry;

  /// The fill's colour; null: the accent (the chance bar's own). The
  /// liquidation bar turns it as the position screen's Liquidation tile
  /// turns its distance (hlLiqDistanceColor).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final fill = chance.isFinite ? chance.clamp(0.0, 1.0) : 0.0;
    final at = entry;
    return SizedBox(
      width: width,
      height: 9,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.centerStart,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(1.5),
            child: SizedBox(
              height: 3,
              width: width,
              child: ColoredBox(
                color: c.border,
                child: FractionallySizedBox(
                  widthFactor: fill,
                  alignment: AlignmentDirectional.centerStart,
                  heightFactor: 1,
                  child: ColoredBox(color: color ?? c.accent),
                ),
              ),
            ),
          ),
          if (at != null && at.isFinite && at > 0 && at < 1)
            PositionedDirectional(
              key: const ValueKey('portfolio-row-entry-tick'),
              start: (width * at - 1).clamp(0.0, width - 2),
              top: 0,
              child: Container(
                width: 2,
                height: 9,
                decoration: BoxDecoration(
                  color: c.textPrimary,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The P&L % pill: the up or down colour on its own light tint, the quiet
/// text on the neutral surface when flat.
class PortfolioPnlPill extends StatelessWidget {
  const PortfolioPnlPill(
      {super.key, required this.text, required this.tone, this.amount});

  final String text;
  final PortfolioPnlTone tone;

  /// The P&L in money, unsigned ("$0.61"), written before the %: "▲ $0.61
  /// · 5.4%". Null: the % alone.
  final String? amount;

  /// The pill's ground and text colours for [tone].
  static ({Color background, Color foreground}) colorsFor(
      BuildContext context, PortfolioPnlTone tone) {
    final c = context.colors;
    final tint = context.isDark ? 0.18 : 0.12;
    return switch (tone) {
      PortfolioPnlTone.up => (
          background: AppColors.marketUp.withValues(alpha: tint),
          foreground: AppColors.marketUp,
        ),
      PortfolioPnlTone.down => (
          background: AppColors.marketDown.withValues(alpha: tint),
          foreground: AppColors.marketDown,
        ),
      PortfolioPnlTone.flat => (
          background: c.surfaceLight,
          foreground: c.textSecondary,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = colorsFor(context, tone);
    // Plain figure, brokerage style: a small caret for the direction and
    // the unsigned money and %, in the up/down colour; flat reads "$0.00 ·
    // 0.0%" quietly.
    final shown = text.replaceFirst(RegExp(r'^[+\u2212-]'), '');
    final style = portfolioRowChangeStyle(colors.foreground);
    final amount = this.amount;
    return Row(
      key: const ValueKey('portfolio-row-pnl-pill'),
      mainAxisSize: MainAxisSize.min,
      children: [
        if (tone != PortfolioPnlTone.flat) ...[
          CustomPaint(
            size: Size(7.w, 5.h),
            painter: _CaretPainter(
                up: tone == PortfolioPnlTone.up, color: colors.foreground),
          ),
          SizedBox(width: 4.w),
        ],
        if (amount != null) ...[
          RollingFigure(
            key: const ValueKey('portfolio-row-pnl-usd'),
            text: amount,
            style: style,
          ),
          Text(' · ', style: style),
        ],
        RollingFigure(
          key: const ValueKey('portfolio-row-pnl'),
          text: shown,
          style: style,
        ),
      ],
    );
  }
}

/// The small solid triangle before a P&L figure: up or down.
class _CaretPainter extends CustomPainter {
  const _CaretPainter({required this.up, required this.color});

  final bool up;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = up
        ? (Path()
          ..moveTo(0, size.height)
          ..lineTo(size.width / 2, 0)
          ..lineTo(size.width, size.height))
        : (Path()
          ..moveTo(0, 0)
          ..lineTo(size.width / 2, size.height)
          ..lineTo(size.width, 0));
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_CaretPainter old) => old.up != up || old.color != color;
}

/// One position as a list row (see the file header): its picture, title
/// and secondary line ([chance] adds the chance bar under it), its value
/// with the P&L pill under it ([pnl] null writes none; [detail] a quiet
/// word in its place, "Est. value").
class PortfolioPositionRow extends StatelessWidget {
  const PortfolioPositionRow({
    super.key,
    this.leading,
    required this.title,
    required this.subtitle,
    required this.value,
    this.chance,
    this.entry,
    this.holdingChance,
    this.pnl,
    this.pnlAmount,
    this.detail,
    this.onTap,
    this.listName,
    this.chip,
    this.note,
    this.valueColor,
    this.squareLine,
    this.hiddenSquareLine,
    this.spark,
    this.loneLine,
    this.facts,
    this.squareBar,
  });

  /// What else the lone and desk cards say of the position under its line
  /// ([width] logical pixels across): a leveraged position's liquidation
  /// bar and line, its stop and take profit chips (founder, 1 December
  /// 2026; [HlPositionRow]). Built only there. Null: nothing.
  final Widget Function(double width)? facts;

  /// The bar a square draws where a prediction's chance bar goes when
  /// there is no chance to show ([holdingChance] null): a leveraged
  /// position's liquidation bar. Null: none.
  final Widget Function(double width)? squareBar;

  /// The market's own line on the lone card ([PortfolioRowLayout.lone]),
  /// across [width] logical pixels with its gap above it, or nothing at
  /// all while there is no series (the card closes up): built only there,
  /// so no other shape asks for a series. Null: none.
  final Widget Function(double width)? loneLine;

  /// The market's own small line for the desk card
  /// ([PortfolioRowLayout.desk]), [width] by [height] logical pixels:
  /// built only there, so no other shape asks for a series. Null: none.
  final Widget Function(double width, double height)? spark;

  /// The line under the name on the Portfolio screen's Positions
  /// ([PortfolioPositionSquares.holdings]), where [subtitle] would lose
  /// the side; null: [subtitle].
  final String? squareLine;

  /// That line with balances hidden, where it holds a size or a sum; null:
  /// the same line.
  final String? hiddenSquareLine;

  /// The value's colour on the Positions layout (a closed position's
  /// result in its colour); null: the text colour.
  final Color? valueColor;

  final Widget? leading;
  final String title;

  /// The side held, as a small chip after the name on the Portfolio
  /// screen's Positions ([PortfolioRowLayout.position]): "Long", "Short",
  /// "Yes", "No"; null: none.
  final String? chip;

  /// The quiet line under the name there (the event, a state); null:
  /// none, the name alone.
  final String? note;

  /// The name the Investing list's row ([PortfolioRowLayout.market])
  /// writes, which has no line under it to say the side held (a
  /// Predictions row's "Lakers · No"); null: [title].
  final String? listName;
  final String subtitle;
  final String value;
  final double? chance;

  /// The price the held side was bought at (0 to 1): a tick on the chance
  /// bar.
  final double? entry;

  /// The chance bar on the Portfolio screen's Positions
  /// ([PortfolioPositionSquares.holdings]), which is stricter than the
  /// list row's [chance]: null while anything stands in place of the side.
  /// Null: no bar there.
  final double? holdingChance;
  final ({String text, PortfolioPnlTone tone})? pnl;

  /// [pnl] in money, unsigned ("$0.61"): written before its % in every
  /// shape (founder, 6 November 2026: "on each open position say how much
  /// I am actually winning in dollars"). Null: the % alone.
  final String? pnlAmount;
  final String? detail;
  final VoidCallback? onTap;

  /// This row as a square or the full-width card on the Portfolio screen's
  /// Positions (see the file header): whole, and masked with balances
  /// hidden. The one place these shapes read the setting, so the rows
  /// elsewhere go on needing no provider above them.
  Widget _holding(
          {required bool square, bool desk = false, bool lone = false}) =>
      Consumer(
        builder: (context, ref, _) {
          final visible =
              ref.watch(settingsProvider.select((s) => s.balanceVisible));
          final under = pnl;
          final PortfolioCornerPnl? change = under == null
              ? null
              : visible
                  ? portfolioCornerPnl(context, under, amount: pnlAmount)
                  : (
                      amount: pnlAmount == null ? null : _kHiddenFigure,
                      percent: '••%',
                      color: context.colors.textSecondary,
                    );
          final line = visible
              ? squareLine ?? subtitle
              : hiddenSquareLine ?? squareLine ?? subtitle;
          final shown = visible ? value : _kHiddenFigure;
          final held = holdingChance;
          // The market's own chance, shown hidden too; the entry tick against
          // it would give the masked % away.
          Widget bar(double width) => PortfolioChanceBar(
              key: const ValueKey('portfolio-row-chance'),
              chance: held!,
              entry: visible ? entry : null,
              width: width);
          final inner = PortfolioRowLayoutScope.squareInnerWidthOf(context);
          if (lone) {
            return _PositionLone(
              leading: leading,
              name: title,
              subtitle: line,
              value: shown,
              change: change,
              detail: detail,
              onTap: onTap,
              bar: held == null ? null : bar,
              line: loneLine,
              facts: facts,
            );
          }
          if (desk) {
            return _PositionDesk(
              leading: leading,
              name: title,
              subtitle: line,
              value: shown,
              change: change,
              detail: detail,
              onTap: onTap,
              bar: held == null ? null : bar,
              spark: spark,
              facts: facts,
            );
          }
          return square
              ? _PositionSquare(
                  leading: leading,
                  name: title,
                  subtitle: line,
                  value: shown,
                  change: change,
                  detail: detail,
                  onTap: onTap,
                  whole: true,
                  bar: inner == null
                      ? null
                      : held != null
                          ? bar(inner)
                          : squareBar?.call(inner),
                )
              : _PositionWide(
                  leading: leading,
                  name: title,
                  subtitle: line,
                  value: shown,
                  change: change,
                  detail: detail,
                  onTap: onTap,
                  whole: true,
                  bar: held == null ? null : bar,
                );
        },
      );

  @override
  Widget build(BuildContext context) {
    final secondary = portfolioRowSubStyle(context);
    final under = pnl;
    final chance = this.chance;
    switch (PortfolioRowLayoutScope.of(context)) {
      case PortfolioRowLayout.market:
        final change = under == null
            ? null
            : portfolioArrowPnl(context, under, amount: pnlAmount);
        return HlListRow(
          inGroup: true,
          leading: leading == null
              ? null
              : SizedBox.square(
                  dimension: kPortfolioRowImage.w, child: leading),
          name: listName ?? title,
          nameKey: const ValueKey('portfolio-row-title'),
          figure: value,
          figureKey: const ValueKey('portfolio-row-value'),
          change: change?.text ?? detail,
          changeColor: change?.color,
          changeKey: ValueKey(
              change != null ? 'portfolio-row-pnl' : 'portfolio-row-detail'),
          onTap: onTap,
        );
      case PortfolioRowLayout.desk:
        return _holding(square: false, desk: true);
      case PortfolioRowLayout.square
          when PortfolioRowLayoutScope.holdingsOf(context):
        return _holding(square: true);
      case PortfolioRowLayout.wide
          when PortfolioRowLayoutScope.holdingsOf(context):
        return _holding(square: false);
      case PortfolioRowLayout.lone
          when PortfolioRowLayoutScope.holdingsOf(context):
        return _holding(square: false, lone: true);
      case PortfolioRowLayout.square:
        // The line under the name says the side held: the title alone.
        // Whole, as the Portfolio's: nothing cut ([PortfolioPositionSquares]).
        return _PositionSquare(
          leading: leading,
          name: title,
          subtitle: subtitle,
          value: value,
          change: under == null
              ? null
              : portfolioCornerPnl(context, under, amount: pnlAmount),
          detail: detail,
          onTap: onTap,
          whole: true,
        );
      case PortfolioRowLayout.wide || PortfolioRowLayout.lone:
        return _PositionWide(
          leading: leading,
          name: title,
          subtitle: subtitle,
          value: value,
          change: under == null
              ? null
              : portfolioCornerPnl(context, under, amount: pnlAmount),
          detail: detail,
          onTap: onTap,
          whole: true,
        );
      case PortfolioRowLayout.position:
        return _PositionLine(
          leading: leading,
          name: title,
          chip: chip,
          note: note,
          value: value,
          valueColor: valueColor,
          pnl: under,
          pnlAmount: pnlAmount,
          detail: detail,
          onTap: onTap,
        );
      case PortfolioRowLayout.list:
        break;
    }
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: PortfolioRowInset.of(context),
              vertical: PortfolioRowInset.verticalOf(context)),
          child: LayoutBuilder(builder: (context, box) {
            // 80% of the text column a typical value leaves.
            final barWidth = 0.8 *
                (box.maxWidth -
                        kPortfolioRowImage.w -
                        kPortfolioRowGap.w -
                        12.w -
                        kPortfolioRowValueRoom.w)
                    .clamp(0.0, double.infinity);
            return Row(
              children: [
                if (leading != null) ...[
                  SizedBox.square(
                      dimension: kPortfolioRowImage.w, child: leading),
                  SizedBox(width: kPortfolioRowGap.w),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Short by construction; a long name takes a second
                      // line rather than being cut on the first.
                      Text(title,
                          key: const ValueKey('portfolio-row-title'),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: portfolioRowTitleStyle(context)),
                      SizedBox(height: 2.h),
                      Text(subtitle,
                          key: const ValueKey('portfolio-row-subtitle'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: secondary),
                      if (chance != null) ...[
                        SizedBox(height: 7.h),
                        // Under the title, from where it starts; never
                        // longer than the text column a wide figure
                        // leaves.
                        LayoutBuilder(
                          builder: (context, column) => PortfolioChanceBar(
                              key: const ValueKey('portfolio-row-chance'),
                              chance: chance,
                              entry: entry,
                              width: barWidth.clamp(0.0, column.maxWidth)),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                // The figures take what they need, at most
                // kPortfolioRowFiguresShare of the row, each scaled down
                // past that, never cut at the card's edge.
                ConstrainedBox(
                  key: const ValueKey('portfolio-row-figures'),
                  constraints: BoxConstraints(
                      maxWidth: box.maxWidth * kPortfolioRowFiguresShare),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _figureFit(RollingFigure(
                        key: const ValueKey('portfolio-row-value'),
                        text: value,
                        style: portfolioRowFigureStyle(context),
                      )),
                      if (under != null) ...[
                        SizedBox(height: 2.h),
                        _figureFit(PortfolioPnlPill(
                            text: under.text,
                            tone: under.tone,
                            amount: pnlAmount)),
                      ] else if (detail case final word?) ...[
                        SizedBox(height: 4.h),
                        _figureFit(Text(word, maxLines: 1, style: secondary)),
                      ],
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

/// What balances hidden write in place of a sum.
const String _kHiddenFigure = '••••••';

/// "+$1.20 (+8.0%)": a P&L as the Positions rows write it, the money
/// signed and its percent after it; "$0.00 (0.0%)" when flat. [amount] is
/// the money unsigned; without it the percent alone.
String portfolioSignedPnl(
    ({String text, PortfolioPnlTone tone}) pnl, String? amount) {
  final sign = switch (pnl.tone) {
    PortfolioPnlTone.up => '+',
    PortfolioPnlTone.down => '−',
    PortfolioPnlTone.flat => '',
  };
  return amount == null ? pnl.text : '$sign$amount (${pnl.text})';
}

/// One position on the Portfolio screen's Positions
/// ([PortfolioRowLayout.position]): the picture, the name with its side
/// chip after it (HlMetaChip, the app's neutral chip; the name takes two
/// lines rather than being cut), the [note] quiet under it where there is
/// one; at the end the value (15 w600, rolling) over the P&L since it was
/// opened in its colour ([portfolioSignedPnl]), or the quiet [detail].
/// No leverage, no mark price, no return on equity: the position screen
/// has the rest. The row's padding is [PortfolioRowInset]'s, inside its
/// ink.
class _PositionLine extends StatelessWidget {
  const _PositionLine({
    this.leading,
    required this.name,
    required this.chip,
    required this.note,
    required this.value,
    required this.pnl,
    required this.pnlAmount,
    required this.detail,
    required this.onTap,
    this.valueColor,
  });

  final Widget? leading;
  final String name;
  final String? chip;
  final String? note;
  final String value;
  final Color? valueColor;
  final ({String text, PortfolioPnlTone tone})? pnl;
  final String? pnlAmount;
  final String? detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final secondary = portfolioRowSubStyle(context);
    final under = pnl;
    final chip = this.chip;
    final note = this.note;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: PortfolioRowInset.of(context),
              vertical: PortfolioRowInset.verticalOf(context)),
          child: LayoutBuilder(
            builder: (context, box) => Row(
              children: [
                if (leading != null) ...[
                  SizedBox.square(
                      dimension: kPortfolioRowImage.w, child: leading),
                  SizedBox(width: kPortfolioRowGap.w),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(text: name),
                          if (chip != null)
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Padding(
                                padding:
                                    EdgeInsetsDirectional.only(start: 6.w),
                                child: HlMetaChip(
                                    key: const ValueKey('portfolio-row-chip'),
                                    text: chip),
                              ),
                            ),
                        ]),
                        key: const ValueKey('portfolio-row-title'),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: portfolioRowTitleStyle(context),
                      ),
                      if (note != null) ...[
                        SizedBox(height: 2.h),
                        Text(note,
                            key: const ValueKey('portfolio-row-subtitle'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: secondary),
                      ],
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                // The figures take what they need, at most
                // kPortfolioRowFiguresShare of the row, each scaled down
                // past that, never cut at the card's edge.
                ConstrainedBox(
                  key: const ValueKey('portfolio-row-figures'),
                  constraints: BoxConstraints(
                      maxWidth: box.maxWidth * kPortfolioRowFiguresShare),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _figureFit(RollingFigure(
                        key: const ValueKey('portfolio-row-value'),
                        text: value,
                        style: portfolioRowFigureStyle(context,
                            color: valueColor),
                      )),
                      if (under != null) ...[
                        SizedBox(height: 2.h),
                        _figureFit(RollingFigure(
                          key: const ValueKey('portfolio-row-pnl'),
                          text: portfolioSignedPnl(under, pnlAmount),
                          style: portfolioRowChangeStyle(
                              PortfolioPnlPill.colorsFor(context, under.tone)
                                  .foreground),
                        )),
                      ] else if (detail case final word?) ...[
                        SizedBox(height: 2.h),
                        _figureFit(Text(word,
                            key: const ValueKey('portfolio-row-detail'),
                            maxLines: 1,
                            style: secondary)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A figure at a row's end: its own width, scaled down (never cut) when
/// the figure column is narrower.
Widget _figureFit(Widget figure) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerEnd,
      child: figure,
    );

/// One position as a big square (see the file header; drawn as the
/// Investing grid's HlMovingNowCard and the home's Latest squares): the
/// grouped card's ground, 14 padding, [portfolioSquareHeight] tall; the
/// logo ([kPortfolioSquareIcon]) top-left, the P&L ([change]: in money
/// over its %, or the quiet [detail]) top-right, then the name and the
/// line under it quiet over the value at 22 sp. The whole square taps through to the position
/// on the press spring. [whole] (the Portfolio screen's Positions): the
/// name and the line wrap to the lines they need, the square at least that
/// tall and as tall as its row gives it (ActivitySquareGrid.equalHeights),
/// and [bar], the chance bar, between the line and the value.
class _PositionSquare extends StatelessWidget {
  const _PositionSquare({
    this.leading,
    required this.name,
    required this.subtitle,
    required this.value,
    required this.change,
    required this.detail,
    required this.onTap,
    this.whole = false,
    this.bar,
  });

  final bool whole;
  final Widget? bar;

  final Widget? leading;
  final String name;
  final String subtitle;
  final String value;
  final PortfolioCornerPnl? change;
  final String? detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final decoration = PremiumGroupContainer.decorationOf(context);
    final radius = decoration.borderRadius as BorderRadius?;
    final bar = this.bar;
    final quiet = TextStyle(
      color: c.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.1,
      height: 1.25,
    );
    final change = this.change;
    final corner = change?.percent ?? detail;
    final icon = kPortfolioSquareIcon.w;
    final cornerStyle = quiet.copyWith(
      color: change?.color ?? c.textSecondary,
      fontWeight: FontWeight.w600,
      height: 1.2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final amount = change?.amount;
    // Whole: as tall as its words (at least the square's height), a
    // height of its own wherever it stands, and stretched to its row's
    // tallest inside the grid's IntrinsicHeight (a tight height passes
    // through).
    final card = KutePressable(
      enabled: onTap != null,
      child: Container(
        key: const ValueKey('portfolio-square'),
        height: whole ? null : portfolioSquareHeight(context),
        constraints: whole
            ? BoxConstraints(minHeight: portfolioSquareHeight(context))
            : null,
        decoration: decoration,
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.all(_kSquarePad.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The row's picture, drawn at the square's size
                      // (web: none when there is no logo; the name
                      // closes up).
                      if (leading != null) ...[
                        SizedBox.square(
                          dimension: icon,
                          child: FittedBox(child: leading),
                        ),
                        SizedBox(width: 8.w),
                      ],
                      if (corner != null)
                        Expanded(
                          child: Align(
                            alignment: Alignment.topRight,
                            // The money over its %, right-aligned; a wide
                            // figure scales down rather than run into the
                            // logo.
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.topRight,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (amount != null) ...[
                                    RollingFigure(
                                      key: const ValueKey(
                                          'portfolio-row-pnl-usd'),
                                      text: amount,
                                      style: portfolioCornerAmountStyle(
                                          cornerStyle),
                                    ),
                                    SizedBox(height: 1.h),
                                  ],
                                  RollingFigure(
                                    key: ValueKey(change != null
                                        ? 'portfolio-row-pnl'
                                        : 'portfolio-row-detail'),
                                    text: corner,
                                    style: amount == null
                                        ? cornerStyle
                                        : cornerStyle.copyWith(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            height: 1.3),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const Spacer(),
                  if (whole) SizedBox(height: 10.w),
                  Text(name,
                      key: const ValueKey('portfolio-row-title'),
                      maxLines: whole ? null : 1,
                      overflow: whole ? null : TextOverflow.ellipsis,
                      style: quiet),
                  SizedBox(height: 2.h),
                  Text(subtitle,
                      key: const ValueKey('portfolio-row-subtitle'),
                      maxLines: whole ? null : 1,
                      overflow: whole ? null : TextOverflow.ellipsis,
                      style: quiet.copyWith(
                          color: c.textTertiary,
                          fontSize: 12.sp,
                          height: 1.3)),
                  if (bar != null) ...[SizedBox(height: 7.h), bar],
                  SizedBox(height: 4.h),
                  // A value too wide for the square shrinks rather than
                  // overflow it.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: RollingFigure(
                      key: const ValueKey('portfolio-row-value'),
                      text: value,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.6,
                        height: 1.2,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return whole ? IntrinsicHeight(child: card) : card;
  }
}

/// One position as the full-width compact card an odd last square becomes
/// without holdings ([PortfolioPositionSquares], the no-orphan rule; with
/// holdings it is the lone card since 1 December 2026): the square's ground
/// and padding, one row: the logo ([kPortfolioSquareIcon]) on the left,
/// the name over the side held quiet, then the value, and at the end the
/// P&L as the square's corner writes it (the money over its %, or the
/// quiet [detail]) in its colour. Its own content's height, never taller
/// than it needs; the whole card taps through on the press spring.
/// [whole] (the Portfolio screen's Positions): the name and the line wrap
/// to the lines they need, and [bar] draws the chance bar under them, as
/// long as the Predictions list row's.
class _PositionWide extends StatelessWidget {
  const _PositionWide({
    this.leading,
    required this.name,
    required this.subtitle,
    required this.value,
    required this.change,
    required this.detail,
    required this.onTap,
    this.whole = false,
    this.bar,
  });

  final bool whole;
  final Widget Function(double width)? bar;

  final Widget? leading;
  final String name;
  final String subtitle;
  final String value;
  final PortfolioCornerPnl? change;
  final String? detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final decoration = PremiumGroupContainer.decorationOf(context);
    final radius = decoration.borderRadius as BorderRadius?;
    final bar = this.bar;
    final change = this.change;
    final corner = change?.percent ?? detail;
    final amount = change?.amount;
    final cornerStyle = TextStyle(
      color: change?.color ?? c.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
      height: 1.2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return KutePressable(
      enabled: onTap != null,
      child: Container(
        key: const ValueKey('portfolio-wide'),
        decoration: decoration,
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.all(_kSquarePad.w),
              child: LayoutBuilder(builder: (context, box) {
                return Row(
                  children: [
                    // The row's picture, drawn at the square's size
                    // (web: none when there is no logo).
                    if (leading != null) ...[
                      SizedBox.square(
                        dimension: kPortfolioSquareIcon.w,
                        child: FittedBox(child: leading),
                      ),
                      SizedBox(width: kPortfolioRowGap.w),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(name,
                              key: const ValueKey('portfolio-row-title'),
                              maxLines: whole ? null : 1,
                              overflow: whole ? null : TextOverflow.ellipsis,
                              style: portfolioRowTitleStyle(context)),
                          SizedBox(height: 2.h),
                          Text(subtitle,
                              key: const ValueKey('portfolio-row-subtitle'),
                              maxLines: whole ? null : 1,
                              overflow: whole ? null : TextOverflow.ellipsis,
                              style: portfolioRowSubStyle(context)),
                          if (bar != null) ...[
                            SizedBox(height: 7.h),
                            LayoutBuilder(
                              builder: (context, column) {
                                // The list row's length: 80% of the text
                                // column a typical value leaves.
                                final width = 0.8 *
                                    (box.maxWidth -
                                            kPortfolioSquareIcon.w -
                                            kPortfolioRowGap.w -
                                            12.w -
                                            kPortfolioRowValueRoom.w)
                                        .clamp(0.0, double.infinity);
                                return bar(width.clamp(0.0, column.maxWidth));
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // The figures take what they need, at most
                    // kPortfolioRowFiguresShare of the card, scaled down
                    // past that, never cut at its edge.
                    ConstrainedBox(
                      constraints: BoxConstraints(
                          maxWidth: box.maxWidth * kPortfolioRowFiguresShare),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            RollingFigure(
                              key: const ValueKey('portfolio-row-value'),
                              text: value,
                              style: TextStyle(
                                color: c.textPrimary,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.4,
                                height: 1.2,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                            if (corner != null) ...[
                              SizedBox(width: 12.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (amount != null) ...[
                                    RollingFigure(
                                      key: const ValueKey(
                                          'portfolio-row-pnl-usd'),
                                      text: amount,
                                      style: portfolioCornerAmountStyle(
                                          cornerStyle),
                                    ),
                                    SizedBox(height: 1.h),
                                  ],
                                  RollingFigure(
                                    key: ValueKey(change != null
                                        ? 'portfolio-row-pnl'
                                        : 'portfolio-row-detail'),
                                    text: corner,
                                    style: amount == null
                                        ? cornerStyle
                                        : cornerStyle.copyWith(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            height: 1.3),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// THE DESK CARDS (founder, 25 November 2026, of the Overview on a laptop:
/// "this must be better cards"): on EXPANDED the open positions, on the
/// Overview and in the "Open positions" column of Investing and
/// Predictions alike, are one card per line ([PortfolioRowLayout.desk]):
/// the logo, the name over the line under it ("Short · 0.065 NVDA", an
/// open prediction's chance bar under it), the market's own small line
/// ([PortfolioPositionRow.spark]: the Investing cards' sparkline, the
/// Predictions cards' week line; none without data), then the value over
/// its P&L in money and %, in the result's colour. At least
/// [kPortfolioDeskCardHeight] tall, so one card alone reads as meant; the
/// row's own tap, its hover and the pointer. Masked as the holdings are.
/// A name or a line too long for its column is written across the card
/// over the rest (THE LONG NAME, [kPortfolioCardTextLines]).
const double kPortfolioDeskCardHeight = 104;

/// The gap between two desk cards.
const double kPortfolioDeskCardGap = 10;

/// The desk card's market line, and the least room inside a card that
/// still shows it.
const Size _kDeskSpark = Size(64, 30);
const double _kDeskSparkMinWidth = 340;

/// [rows] as desk cards, one per line ([PortfolioRowLayout.desk]).
class PortfolioPositionDeskCards extends StatelessWidget {
  const PortfolioPositionDeskCards({super.key, required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => PortfolioRowLayoutScope(
        layout: PortfolioRowLayout.desk,
        holdings: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: kPortfolioDeskCardGap),
              rows[i],
            ],
          ],
        ),
      );
}

/// Two desk cards' shimmer while the positions are first read.
class PortfolioDeskCardsSkeleton extends StatelessWidget {
  const PortfolioDeskCardsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    Widget card() => KuteSkeleton(
          child: SkeletonBar(double.infinity, kPortfolioDeskCardHeight,
              radius: PremiumGroupContainer.radius),
        );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card(),
        const SizedBox(height: kPortfolioDeskCardGap),
        card(),
      ],
    );
  }
}

/// One desk card (see [kPortfolioDeskCardHeight]).
class _PositionDesk extends StatelessWidget {
  const _PositionDesk({
    this.leading,
    required this.name,
    required this.subtitle,
    required this.value,
    required this.change,
    required this.detail,
    required this.onTap,
    this.bar,
    this.spark,
    this.facts,
  });

  final Widget? leading;
  final String name;
  final String subtitle;
  final String value;
  final PortfolioCornerPnl? change;
  final String? detail;
  final VoidCallback? onTap;
  final Widget Function(double width)? bar;
  final Widget Function(double width, double height)? spark;
  final Widget Function(double width)? facts;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final decoration = PremiumGroupContainer.decorationOf(context);
    final radius = decoration.borderRadius as BorderRadius?;
    final bar = this.bar;
    final spark = this.spark;
    final change = this.change;
    final corner = change?.percent ?? detail;
    final amount = change?.amount;
    final cornerStyle = TextStyle(
      color: change?.color ?? c.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
      height: 1.25,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final valueStyle = _cardValueStyle(context);
    return MouseRegion(
      cursor:
          onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: KutePressable(
        enabled: onTap != null,
        child: Container(
          key: const ValueKey('portfolio-desk'),
          decoration: decoration,
          child: Material(
            color: Colors.transparent,
            borderRadius: radius,
            child: InkWell(
              onTap: onTap,
              borderRadius: radius,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    minHeight: kPortfolioDeskCardHeight.h),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 18.w, vertical: 16.h),
                  child: LayoutBuilder(builder: (context, box) {
                    final withSpark =
                        spark != null && box.maxWidth >= _kDeskSparkMinWidth;
                    final under = amount == null || corner == null
                        ? corner
                        : '$amount · $corner';
                    final picture = leading == null
                        ? null
                        : SizedBox.square(
                            dimension: kPortfolioSquareIcon.w,
                            child: FittedBox(child: leading),
                          );
                    final marketLine = withSpark
                        ? ExcludeSemantics(
                            child: spark(_kDeskSpark.width, _kDeskSpark.height),
                          )
                        : null;
                    Widget barOf(BuildContext context, BoxConstraints column) =>
                        bar!(math.min(column.maxWidth, 160.w));
                    final figures = ConstrainedBox(
                      constraints: BoxConstraints(
                          maxWidth: box.maxWidth * kPortfolioLoneFiguresShare),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            RollingFigure(
                              key: const ValueKey('portfolio-row-value'),
                              text: value,
                              style: valueStyle,
                            ),
                            if (under != null) ...[
                              SizedBox(height: 4.h),
                              RollingFigure(
                                key: ValueKey(change != null
                                    ? 'portfolio-row-pnl'
                                    : 'portfolio-row-detail'),
                                text: under,
                                style: cornerStyle,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                    // THE LONG NAME: a name or a line that would stand more
                    // than two lines tall in the column the line and the
                    // figures leave is written across the card over them.
                    final pictureRoom =
                        picture == null ? 0.0 : kPortfolioSquareIcon.w + 12.w;
                    final across = _cardTextsAcross(context,
                        name: name,
                        line: subtitle,
                        column: box.maxWidth -
                            pictureRoom -
                            (withSpark ? 12.w + _kDeskSpark.width.w : 0) -
                            14.w -
                            _cardFiguresWidth(context,
                                value: value,
                                valueStyle: valueStyle,
                                under: under,
                                underStyle: cornerStyle,
                                most: box.maxWidth *
                                    kPortfolioLoneFiguresShare));
                    if (across.name) {
                      return _CardTextsAcross(
                        picture: picture,
                        name: name,
                        line: subtitle,
                        lineAcross: across.line,
                        width: box.maxWidth - pictureRoom,
                        under: [
                          if (bar != null) LayoutBuilder(builder: barOf),
                          if (facts case final facts?)
                            LayoutBuilder(
                              builder: (context, column) =>
                                  facts(column.maxWidth),
                            ),
                        ],
                        spark: marketLine,
                        figuresGap: 14.w,
                        figures: figures,
                      );
                    }
                    return Row(
                      children: [
                        if (picture != null) ...[
                          picture,
                          SizedBox(width: 12.w),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Whole, as the holdings: nothing cut.
                              Text(name,
                                  key: const ValueKey('portfolio-row-title'),
                                  style: _cardNameStyle(context)),
                              SizedBox(height: 3.h),
                              Text(subtitle,
                                  key: const ValueKey(
                                      'portfolio-row-subtitle'),
                                  style: portfolioRowSubStyle(context)),
                              if (bar != null) ...[
                                SizedBox(height: 8.h),
                                LayoutBuilder(builder: barOf),
                              ],
                              if (facts case final facts?) ...[
                                SizedBox(height: 8.h),
                                LayoutBuilder(
                                  builder: (context, column) =>
                                      facts(column.maxWidth),
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (marketLine != null) ...[
                          SizedBox(width: 12.w),
                          marketLine,
                        ],
                        SizedBox(width: 14.w),
                        figures,
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// An Investing market's line for the desk card: the browse cards' own
/// sparkline ([hyperliquidSparklineProvider], ending on [live] where it is
/// known), coloured by its own move; nothing until the series lands.
Widget _hlDeskSpark(String? wire, double? live, double width, double height,
    {List<double> levels = const []}) {
  if (wire == null || wire.isEmpty) return SizedBox(width: width, height: height);
  return Consumer(builder: (context, ref, _) {
    final series = ref.watch(hyperliquidSparklineProvider(wire));
    final closes = series == null
        ? const <double>[]
        : hlSparklineWithLivePrice(series.closes, live ?? 0);
    // Dashed levels (a liquidation, a stop, a take profit, a waiting
    // order's price) within the range rule (position_levels.dart).
    if (levels.isNotEmpty && closes.length >= 2) {
      return PortfolioLevelsLine(
          closes: closes, levels: levels, width: width.w, height: height);
    }
    return HlLineSparkline(
      closes: closes,
      width: width,
      height: height,
      baseline: false,
    );
  });
}

/// THE LONE CARD (founder, 1 December 2026, of the Dollars Overview and
/// the Portfolio screen each with ONE open position: "Single cards are a
/// bit bland and not good"; then, of three: "the 3rd one is bad also"):
/// every full-width card of [PortfolioPositionSquares.holdings], a
/// position alone or the odd last one under the squares, is drawn
/// on the same card surface, radius, press spring and tap as the other
/// shapes, top to bottom:
///   * the desk card's header: the picture at [kPortfolioSquareIcon], the
///     name (15 w600, whole) over the line under it (13, whole), at the
///     end the value (17 w700) over the P&L as the desk card writes it
///     ("▲ $0.20 · 1.0%", or the quiet detail word); the figures take at
///     most [kPortfolioLoneFiguresShare] of the card and scale down past
///     that, never cut;
///   * the market's own line across the card's inner width,
///     [kPortfolioLoneLineHeight] tall, 12 under the header
///     ([PortfolioPositionRow.loneLine]): an Investing market's sparkline
///     (the desk card's), a prediction's week line (the desk card's), a
///     crypto round in play its own live price against the dashed target
///     (the Predictions round card's chart, [BtcPredictChart]) with the
///     time left in that card's countdown pill beside it; no series, no
///     row (the card closes up, never an empty box or a spinner);
///   * an open prediction's chance bar ([PortfolioChanceBar]) across the
///     inner width under that.
/// With balances hidden the figures are masked as the holdings' are and
/// the bar has no entry tick; the market's line stays (market data).
/// A name or a line too long beside the figures is written across the
/// card over them (THE LONG NAME, [kPortfolioCardTextLines]).
const double kPortfolioLoneLineHeight = 56;

/// The most of the lone card's header its figures take before they scale
/// down (the desk card's share).
const double kPortfolioLoneFiguresShare = 0.36;

/// One lone card (see [kPortfolioLoneLineHeight]).
class _PositionLone extends StatelessWidget {
  const _PositionLone({
    this.leading,
    required this.name,
    required this.subtitle,
    required this.value,
    required this.change,
    required this.detail,
    required this.onTap,
    this.bar,
    this.line,
    this.facts,
  });

  final Widget? leading;
  final String name;
  final String subtitle;
  final String value;
  final PortfolioCornerPnl? change;
  final String? detail;
  final VoidCallback? onTap;
  final Widget Function(double width)? bar;
  final Widget Function(double width)? line;
  final Widget Function(double width)? facts;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final decoration = PremiumGroupContainer.decorationOf(context);
    final radius = decoration.borderRadius as BorderRadius?;
    final bar = this.bar;
    final line = this.line;
    final change = this.change;
    final corner = change?.percent ?? detail;
    final amount = change?.amount;
    final cornerStyle = TextStyle(
      color: change?.color ?? c.textSecondary,
      fontSize: 13.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
      height: 1.25,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final valueStyle = _cardValueStyle(context);
    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: KutePressable(
        enabled: onTap != null,
        child: Container(
          key: const ValueKey('portfolio-lone'),
          decoration: decoration,
          child: Material(
            color: Colors.transparent,
            borderRadius: radius,
            child: InkWell(
              onTap: onTap,
              borderRadius: radius,
              child: Padding(
                padding: EdgeInsets.all(_kSquarePad.w),
                child: LayoutBuilder(builder: (context, box) {
                  final under = amount == null || corner == null
                      ? corner
                      : '$amount · $corner';
                  final picture = leading == null
                      ? null
                      : SizedBox.square(
                          dimension: kPortfolioSquareIcon.w,
                          child: FittedBox(child: leading),
                        );
                  final figures = ConstrainedBox(
                    key: const ValueKey('portfolio-row-figures'),
                    constraints: BoxConstraints(
                        maxWidth: box.maxWidth * kPortfolioLoneFiguresShare),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RollingFigure(
                            key: const ValueKey('portfolio-row-value'),
                            text: value,
                            style: valueStyle,
                          ),
                          if (under != null) ...[
                            SizedBox(height: 4.h),
                            RollingFigure(
                              key: ValueKey(change != null
                                  ? 'portfolio-row-pnl'
                                  : 'portfolio-row-detail'),
                              text: under,
                              style: cornerStyle,
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                  // THE LONG NAME: a name or a line that would stand more
                  // than two lines tall beside the figures is written
                  // across the card over them.
                  final pictureRoom = picture == null
                      ? 0.0
                      : kPortfolioSquareIcon.w + kPortfolioRowGap.w;
                  final across = _cardTextsAcross(context,
                      name: name,
                      line: subtitle,
                      column: box.maxWidth -
                          pictureRoom -
                          12.w -
                          _cardFiguresWidth(context,
                              value: value,
                              valueStyle: valueStyle,
                              under: under,
                              underStyle: cornerStyle,
                              most:
                                  box.maxWidth * kPortfolioLoneFiguresShare));
                  final header = across.name
                      ? _CardTextsAcross(
                          picture: picture,
                          name: name,
                          line: subtitle,
                          lineAcross: across.line,
                          width: box.maxWidth - pictureRoom,
                          figuresGap: 12.w,
                          figures: figures,
                        )
                      : Row(
                          children: [
                            if (picture != null) ...[
                              picture,
                              SizedBox(width: kPortfolioRowGap.w),
                            ],
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Whole, as the holdings: nothing cut.
                                  Text(name,
                                      key: const ValueKey(
                                          'portfolio-row-title'),
                                      style: _cardNameStyle(context)),
                                  SizedBox(height: 3.h),
                                  Text(subtitle,
                                      key: const ValueKey(
                                          'portfolio-row-subtitle'),
                                      style: portfolioRowSubStyle(context)),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            figures,
                          ],
                        );
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      header,
                      if (line != null) line(box.maxWidth),
                      if (bar != null) ...[
                        SizedBox(height: 12.h),
                        bar(box.maxWidth),
                      ],
                      if (facts case final facts?) ...[
                        SizedBox(height: 12.h),
                        facts(box.maxWidth),
                      ],
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// THE LONG NAME (founder, 8 December 2026, of the "Open positions" column
/// on a laptop, a 398 px desk card of "Tesla and SpaceX merger officially
/// announced by December 31, 2027" whose name stood six lines tall, three
/// words a line, in the column the market's line and the figures left it:
/// "when the text is big please make the card look better this is awful
/// this text like this"). Nothing is cut (10 November 2026), so the name is
/// given room: on the lone and desk cards the name and the line under it
/// stand at most [kPortfolioCardTextLines] lines tall beside the figures.
/// One that would need more there ([_cardTextsAcross], measured as it will
/// be drawn, never by its length) is written across the card instead, from
/// the picture to the card's edge, and the rest of the header sits under
/// it as it was ([_CardTextsAcross]):
///   * a long name: the picture and the name on top, then the line under
///     the name (a desk card's chance bar and facts under that), the desk
///     card's market line and the figures, in the places they had;
///   * a long line under the name (an event's whole name after the side):
///     the line goes across too, under the name, and what is left (the bar
///     and the facts, the market's line, the figures) is the row under it.
/// A text written across breaks into lines of about the same length, never
/// a last word alone ([_cardBalancedWidth]). A card whose texts fit is
/// drawn exactly as before; the same styles, picture, bar, line and
/// figures either way, masked the same with balances hidden.
const int kPortfolioCardTextLines = 2;

/// The lone and desk cards' name: the row title at w600.
TextStyle _cardNameStyle(BuildContext context) =>
    portfolioRowTitleStyle(context).copyWith(fontWeight: FontWeight.w600);

/// The lone and desk cards' value: 17 w700, tabular.
TextStyle _cardValueStyle(BuildContext context) => TextStyle(
      color: context.colors.textPrimary,
      fontSize: 17.sp,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      height: 1.2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

/// [text] as a Text under [context] lays it out at [style]: the ambient
/// style, text size and language. The caller disposes it.
TextPainter _cardTextPainter(
    BuildContext context, String text, TextStyle style) {
  var effective = DefaultTextStyle.of(context).style.merge(style);
  if (MediaQuery.boldTextOf(context)) {
    effective = effective.merge(const TextStyle(fontWeight: FontWeight.bold));
  }
  return TextPainter(
    text: TextSpan(text: text, style: effective),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    locale: Localizations.maybeLocaleOf(context),
    textHeightBehavior: DefaultTextHeightBehavior.maybeOf(context),
  );
}

/// The lines [text] stands tall at [style] across [width] logical pixels.
int _cardTextLines(
    BuildContext context, String text, TextStyle style, double width) {
  if (text.isEmpty) return 0;
  final painter = _cardTextPainter(context, text, style)
    ..layout(maxWidth: math.max(0.0, width));
  final lines = painter.computeLineMetrics().length;
  painter.dispose();
  return lines;
}

/// How wide a lone or desk card's figures are drawn: the wider of [value]
/// and what is [under] it, at most [most] (past that they scale down).
double _cardFiguresWidth(BuildContext context,
    {required String value,
    required TextStyle valueStyle,
    required String? under,
    required TextStyle underStyle,
    required double most}) {
  var width = 0.0;
  for (final (text, style) in [
    (value, valueStyle),
    if (under != null) (under, underStyle),
  ]) {
    final painter = _cardTextPainter(context, text, style)..layout();
    width = math.max(width, painter.width);
    painter.dispose();
  }
  return math.min(width, most);
}

/// Which of a lone or desk card's texts are written across the card (THE
/// LONG NAME): the [line] under the name when it would stand more than
/// [kPortfolioCardTextLines] lines tall in a [column] that wide, the [name]
/// when it would, or when the line under it goes across (the name is over
/// it).
({bool name, bool line}) _cardTextsAcross(BuildContext context,
    {required String name, required String line, required double column}) {
  final long = _cardTextLines(
          context, line, portfolioRowSubStyle(context), column) >
      kPortfolioCardTextLines;
  return (
    name: long ||
        _cardTextLines(context, name, _cardNameStyle(context), column) >
            kPortfolioCardTextLines,
    line: long,
  );
}

/// The narrowest [text] can be written at [style] and still stand as few
/// lines tall as it does across [width]: its lines then end about
/// together, no last word alone on its own.
double _cardBalancedWidth(
    BuildContext context, String text, TextStyle style, double width) {
  if (text.isEmpty || width <= 0) return math.max(0.0, width);
  final painter = _cardTextPainter(context, text, style)
    ..layout(maxWidth: width);
  final lines = painter.computeLineMetrics().length;
  var most = width;
  if (lines > 1) {
    painter.layout();
    var least = math.min(width, painter.width / lines);
    while (most - least > 1) {
      final mid = (least + most) / 2;
      painter.layout(maxWidth: mid);
      if (painter.computeLineMetrics().length > lines) {
        least = mid;
      } else {
        most = mid;
      }
    }
  }
  painter.dispose();
  return math.min(width, most.ceilToDouble());
}

/// A lone or desk card's header with its name written across the card
/// (THE LONG NAME): the [picture] beside the [name], which runs to the
/// card's edge ([width] logical pixels), the [line] under it; then one row
/// under the name: what goes [under] the line (a desk card's chance bar and
/// facts), the desk card's market line ([spark]) and the [figures], each
/// where the header has it. [lineAcross]: the line is long too and is
/// written across with the name, the row under them the rest.
class _CardTextsAcross extends StatelessWidget {
  const _CardTextsAcross({
    required this.picture,
    required this.name,
    required this.line,
    required this.lineAcross,
    required this.width,
    this.under = const [],
    this.spark,
    required this.figuresGap,
    required this.figures,
  });

  final Widget? picture;
  final String name;
  final String line;
  final bool lineAcross;

  /// What the texts have across the card, logical pixels.
  final double width;
  final List<Widget> under;
  final Widget? spark;
  final double figuresGap;
  final Widget figures;

  @override
  Widget build(BuildContext context) {
    final nameStyle = _cardNameStyle(context);
    final lineStyle = portfolioRowSubStyle(context);
    final picture = this.picture;
    final spark = this.spark;
    Widget across(String text, TextStyle style, Key key) => ConstrainedBox(
          constraints: BoxConstraints(
              maxWidth: _cardBalancedWidth(context, text, style, width)),
          child: Text(text, key: key, style: style),
        );
    // At the middle of a card taller than it (the desk card's least height).
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        key: const ValueKey('portfolio-card-across'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (picture != null) ...[
            picture,
            SizedBox(width: kPortfolioRowGap.w),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Whole, as the holdings: nothing cut.
                across(name, nameStyle, const ValueKey('portfolio-row-title')),
                if (lineAcross) ...[
                  SizedBox(height: 3.h),
                  across(line, lineStyle,
                      const ValueKey('portfolio-row-subtitle')),
                ],
                SizedBox(height: lineAcross ? 8.h : 4.h),
                Row(
                  // The line starts level with the value; a bar alone
                  // stands at the figures' middle.
                  crossAxisAlignment: lineAcross
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // On the value's baseline.
                          if (!lineAcross)
                            Padding(
                              padding: EdgeInsets.only(top: 3.h),
                              child: Text(line,
                                  key: const ValueKey(
                                      'portfolio-row-subtitle'),
                                  style: lineStyle),
                            ),
                          for (final (i, block) in under.indexed) ...[
                            if (i > 0 || !lineAcross) SizedBox(height: 8.h),
                            block,
                          ],
                        ],
                      ),
                    ),
                    if (spark != null) ...[
                      SizedBox(width: 12.w),
                      Padding(
                        padding:
                            EdgeInsets.only(top: lineAcross ? 0 : 5.h),
                        child: spark,
                      ),
                    ],
                    SizedBox(width: figuresGap),
                    figures,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The lone card's line row: [chart] under a 12 gap, read by no screen
/// reader (the figures above say it).
Widget _loneLineRow(Widget chart) => Padding(
      key: const ValueKey('portfolio-lone-line'),
      padding: EdgeInsetsDirectional.only(top: 12.h),
      child: ExcludeSemantics(child: chart),
    );

/// An Investing market's line on the lone card: the desk card's sparkline
/// ([_hlDeskSpark]) across [width] logical pixels; nothing until the
/// series lands, nothing without one.
Widget _hlLoneLine(String? wire, double? live, double width,
    {List<double> levels = const []}) {
  if (wire == null || wire.isEmpty) return const SizedBox.shrink();
  return Consumer(builder: (context, ref, _) {
    final series = ref.watch(hyperliquidSparklineProvider(wire));
    if (series == null || series.closes.length < 2) {
      return const SizedBox.shrink();
    }
    // HlLineSparkline takes design units.
    return _loneLineRow(_hlDeskSpark(
        wire, live, width / 1.w, kPortfolioLoneLineHeight,
        levels: levels));
  });
}

/// The lone card's Investing line for another card of its family (a
/// waiting order, waiting_order_cards.dart): [_hlLoneLine], dashed
/// [levels] on it.
Widget portfolioHlLoneLine(String? wire, double? live, double width,
        {List<double> levels = const []}) =>
    _hlLoneLine(wire, live, width, levels: levels);

/// The desk card's Investing line for another card of its family:
/// [_hlDeskSpark], dashed [levels] on it.
Widget portfolioHlDeskSpark(
        String? wire, double? live, double width, double height,
        {List<double> levels = const []}) =>
    _hlDeskSpark(wire, live, width, height, levels: levels);

/// A Predictions picture in a row's circle ([_polyImage]).
Widget? portfolioPolyImage(String title, String? imageUrl) =>
    _polyImage(title, imageUrl);

/// An Investing logo in a row's circle ([_hlImage]).
Widget? portfolioHlImage(
        {required String coin,
        String? wireCoin,
        String? iconUrl,
        String? category}) =>
    _hlImage(
        coin: coin, wireCoin: wireCoin, iconUrl: iconUrl, category: category);

/// A prediction's line on the lone card: a crypto round in play its own
/// live price against its target with the time left ([_RoundLoneLine]),
/// else the desk card's week line of the held outcome ([polyCardWeekLine]);
/// nothing without a series.
class _PolyLoneLine extends ConsumerWidget {
  const _PolyLoneLine(
      {required this.position, required this.live, required this.width});

  final PolymarketPosition position;
  final double live;
  final double width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = position;
    final round =
        polyCryptoRoundOf(p.eventSlug ?? '', endDate: polyPositionEnd(p));
    final weekLine = _PolyWeekLoneLine(
        token: p.tokenId!, live: live, width: width);
    if (round != null &&
        const {5, 15, 60, 240}.contains(round.window.inMinutes) &&
        round.inPlayAt(DateTime.now())) {
      return CryptoCardOnScreen(
        child: _RoundLoneLine(round: round, width: width, after: weekLine),
      );
    }
    return weekLine;
  }
}

/// The held outcome's week line ([polyCardWeekLine], the desk card's)
/// across [width]; nothing while it has fewer than two points.
class _PolyWeekLoneLine extends ConsumerWidget {
  const _PolyWeekLoneLine(
      {required this.token, required this.live, required this.width});

  final String token;
  final double live;
  final double width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points =
        ref.watch(polyCardSparkProvider((tokenId: token, interval: '1w')));
    if (polyCardSparkValues(points, live: live).length < 2) {
      return const SizedBox.shrink();
    }
    return _loneLineRow(polyCardWeekLine(
        token: token,
        live: live,
        color: context.colors.textPrimary,
        width: width / 1.w,
        height: kPortfolioLoneLineHeight));
  }
}

/// A crypto round in play on the lone card: the Predictions round card's
/// own chart ([BtcPredictChart], the live price against the dashed
/// target, its time labels clipped away as the compact card does) at
/// [kPortfolioLoneLineHeight], the time left in that card's countdown
/// pill ([CryptoRoundCountdownPill]) beside it. Nothing until the series
/// lands; [after] (the held outcome's own line) once the round has ended.
class _RoundLoneLine extends ConsumerWidget {
  const _RoundLoneLine(
      {required this.round, required this.width, required this.after});

  final PolyCryptoRound round;
  final double width;
  final Widget after;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    if (!round.inPlayAt(now)) return after;
    final minutes = round.window.inMinutes;
    final state = ref
        .watch(cryptoRoundProvider(
            (asset: polyRoundTicker(round.asset), minutes: minutes)))
        .valueOrNull;
    final history = state?.priceHistory ?? const <BtcPriceSnapshot>[];
    if (history.length < 2) return const SizedBox.shrink();
    // The target only once the feed's round is this one.
    final shown = state?.event?.windowStartTime;
    final beat = shown != null && shown.isAtSameMomentAs(round.start)
        ? state?.priceToBeat
        : null;
    final height = kPortfolioLoneLineHeight.h;
    return _loneLineRow(Row(
      children: [
        Expanded(
          child: SizedBox(
            height: height,
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.topCenter,
                minHeight: 0,
                maxHeight: height + 18,
                child: BtcPredictChart(
                  height: height + 18,
                  externalHistory: history,
                  externalPriceToBeat: beat,
                  roundStart: round.start,
                  maxWindow: minutes > 5
                      ? Duration(minutes: minutes)
                      : kBtcPredictChartWindow,
                  showLiveIndicator: false,
                  showHeader: false,
                  showTargetBadge: false,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        CryptoRoundCountdownPill(
          key: const ValueKey('portfolio-lone-countdown'),
          countdown: cryptoRoundClockText(
              round.end.difference(now).inSeconds, minutes),
        ),
      ],
    ));
  }
}

/// A Predictions picture: the market's image in the row's circle.
/// Web: only a picture a backend image route draws ([polyThumbShown]);
/// else none, and the name closes up.
Widget? _polyImage(String title, String? imageUrl, {String category = ''}) =>
    !polyThumbShown(imageUrl) ? null : ClipOval(
      key: const ValueKey('portfolio-row-image-circle'),
      child: PolyCardThumbnail(
        title: title,
        imageUrl: imageUrl,
        category: category,
        size: kPortfolioRowImage.w,
        radius: kPortfolioRowImage.w / 2,
      ),
    );

/// Writes an ISO date found in a market's title in the app's language
/// ("Oct 25").
String Function(DateTime) _rowDate(BuildContext context) {
  final locale = Localizations.localeOf(context).toString();
  return (d) => DateFormat.MMMd(locale).format(d);
}

/// A held Polymarket position's row title ([polyPositionRowNames], an
/// ISO date written in the app's language), its [event] when loaded: the
/// name the Portfolio screen's ring gives its slice too.
String polyPositionRowTitle(
        BuildContext context, PolymarketPosition p, PolymarketEvent? event) =>
    polyPositionRowNames(
      question: p.marketQuestion,
      side: p.outcome,
      marketId: p.marketId,
      tokenId: p.tokenId,
      event: event,
      date: _rowDate(context),
      windowName: polyRoundWindowNameOf(context, p.eventSlug),
    ).title;

/// One held Polymarket position. Its value and its chance bar follow the
/// held outcome's live price; a sale on its way, a resolved market or a
/// market waiting for its result says so in place of the side. Tap: the
/// open-position screen, as the card did.
class PolyPositionRow extends ConsumerWidget {
  const PolyPositionRow({super.key, required this.position});

  final PolymarketPosition position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final p = position;
    final live = ref.watch(
        livePriceProvider.select((s) => s.live ? s.prices[p.tokenId] : null));
    final price = p.isResolved ? p.currentPrice : live ?? p.currentPrice;
    final value = p.size * price;
    // No cost known (a just-filled position listed before its entry is
    // priced, PolymarketPosition.costKnown): no P&L, never the whole value
    // as a profit.
    final costKnown = p.costKnown;
    final pnl = (price - p.avgPrice) * p.size;
    final pnlPercent = costKnown ? (price / p.avgPrice - 1) * 100 : 0.0;
    final selling = p.tokenId != null &&
        ref.watch(polymarketTradingProvider.select((s) =>
            s.valueOrNull?.pendingSaleTokens.contains(p.tokenId) ?? false));

    final slug = p.eventSlug;
    final event = slug == null || slug.isEmpty
        ? null
        : ref.watch(polyPositionEventProvider(slug));
    final isGame = event != null &&
        !event.isSyntheticBinary &&
        (event.gameId != null || event.metadataGameId != null);

    // The state, where the position has one, in place of the side: a
    // standing order placing into it says so ([PortfolioRowStatusScope]).
    final standing = PortfolioRowStatusScope.maybeOf(context);
    String? status;
    if (selling) {
      status = l10n.betSellingEllipsis;
    } else if (standing != null) {
      status = standing.status;
    } else if (p.isResolved) {
      // A win is claimed automatically: it reads "Settled" like any
      // closed position.
      status = l10n.activitySettled;
    } else {
      final end = polyPositionEnd(p);
      final shortRound = polyIsShortRound(slug);
      if (shortRound && end != null) {
        final left = end.difference(DateTime.now());
        if (left > Duration.zero && left < const Duration(hours: 1)) {
          ref.watch(polyMinuteTickProvider);
        }
        if (left > Duration.zero && left <= const Duration(minutes: 1)) {
          ref.watch(polyAwaitingTickProvider);
        }
      }
      if (polyMarketHasEnded(
          eventSlug: slug, end: end, event: event, isGame: isGame)) {
        final cid = p.marketId;
        final settleAt = cid.isEmpty
            ? null
            : ref.watch(polyExpectedSettlementProvider(cid)).valueOrNull;
        if (settleAt != null) ref.watch(polyMinuteTickProvider);
        final roundEnd = polyShortRoundEnd(slug);
        if (polyShortRoundEstimating(roundEnd, DateTime.now())) {
          ref.watch(polyAwaitingTickProvider);
        }
        status = polyAwaitingText(
            l10n, polyAwaitingResultFor(p.size > 0 ? value / p.size : null),
            shortRound: shortRound, settleAt: settleAt, roundEnd: roundEnd);
      }
    }
    final names = polyPositionRowNames(
      question: p.marketQuestion,
      side: p.outcome,
      marketId: p.marketId,
      tokenId: p.tokenId,
      event: event,
      date: _rowDate(context),
      windowName: polyRoundWindowNameOf(context, slug),
    );

    // Crest first: a sports market carries the league's generic ball as
    // its image; the held team's crest is in the event's teams. A bare
    // Yes / No is never matched against a name.
    final teams = event?.teams ?? const [];
    final side = p.outcome.trim().toLowerCase();
    final image = (side == 'yes' || side == 'no'
            ? null
            : PolymarketEvent.logoFromTeams(teams, p.outcome)) ??
        PolymarketEvent.logoForText(teams, p.marketQuestion) ??
        p.marketImage;

    String money(double usd) => formatDollars(usd);
    return LiveTokenScope(
      tokens: [if (!p.isResolved && p.tokenId != null) p.tokenId!],
      keepAlive: true,
      child: PortfolioPositionRow(
        leading: _polyImage(p.marketQuestion, image,
            category: event?.category ?? ''),
        title: names.title,
        listName: polyPositionListName(names, p.outcome,
            question: event == null ? p.marketQuestion : null,
            date: _rowDate(context)),
        subtitle: polyPositionRowLine(names, p.outcome, status: status),
        squareLine: polyPositionSquareLine(names, p.outcome, status: status),
        chip: polyPositionRowChip(names, p.outcome),
        note: polyPositionRowNote(names, status: status),
        // The lone card's line: a round in play's own chart, else the
        // held outcome's week line.
        loneLine: p.isResolved || p.tokenId == null || p.tokenId!.isEmpty
            ? null
            : (w) => _PolyLoneLine(position: p, live: price, width: w),
        // The Predictions cards' week line of the held outcome.
        spark: p.isResolved || p.tokenId == null || p.tokenId!.isEmpty
            ? null
            : (w, h) => polyCardWeekLine(
                token: p.tokenId!,
                live: price,
                color: context.colors.textPrimary,
                width: w,
                height: h),
        value: money(value),
        chance: p.isResolved ? null : price,
        entry: p.isResolved || !costKnown ? null : p.avgPrice,
        holdingChance: status == null && price > 0 && costKnown
            ? price
            : null,
        pnl: costKnown ? portfolioPnlPill(pnl, percent: pnlPercent) : null,
        pnlAmount: costKnown ? money(pnl.abs()) : null,
        onTap: standing?.onTap ??
            () {
              HapticFeedback.selectionClick();
              TrackingService.track('open_investments_position_tapped',
                  params: {'product': 'predictions'});
              PositionDetailSheet.show(context, position: p);
            },
      ),
    );
  }
}

/// A held combo (parlay): "Combo · N legs", its stake or its outcome,
/// its value (an estimate while open, labelled so; what it made or lost
/// once settled). Tap: the combo's sheet, as the card did.
class ComboPositionRow extends StatelessWidget {
  const ComboPositionRow({super.key, required this.position});

  final ComboPosition position;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = position;
    final settled = p.settledPayoutUsd;
    final lost = p.isLost;
    final value = lost ? 0.0 : (settled ?? p.estimatedValueUsd);
    final pnl = value - p.stakeUsd;
    final firstImage =
        p.legs.map((l) => l.imageUrl).whereType<String>().firstOrNull;
    final title = l10n.comboLegsLabel(p.legsTotal);
    return PortfolioPositionRow(
      leading: _polyImage(title, firstImage),
      title: title,
      subtitle: lost
          ? l10n.comboLegLost
          : settled != null
              ? l10n.activitySettled
              : '${l10n.comboStake} ${formatDollars(p.stakeUsd)}',
      hiddenSquareLine: lost
          ? l10n.comboLegLost
          : settled != null
              ? l10n.activitySettled
              : '${l10n.comboStake} $_kHiddenFigure',
      note: lost
          ? l10n.comboLegLost
          : settled != null
              ? l10n.activitySettled
              : '${l10n.comboStake} ${formatDollars(p.stakeUsd)}',
      value: formatDollars(value),
      pnl: lost || settled != null
          ? portfolioPnlPill(pnl,
              percent: p.stakeUsd > 0 ? pnl / p.stakeUsd * 100 : null)
          : null,
      pnlAmount: formatDollars(pnl.abs()),
      detail: l10n.comboEstimatedValue,
      onTap: () {
        HapticFeedback.selectionClick();
        TrackingService.track('open_investments_position_tapped',
            params: {'product': 'predictions', 'kind': 'combo'});
        ComboDetailSheet.show(context, conditionId: p.conditionId);
      },
    );
  }
}

/// A bet on its way to the book: its stake as the number, its step in
/// place of the facts. No tap, as before, unless [onTap] (a standing
/// order's card on the Dollars Overview opens its money journey).
class PlacingBetRow extends ConsumerWidget {
  const PlacingBetRow(
      {super.key, required this.bet, this.showStep = true, this.onTap});

  final PlacingBet bet;

  /// False: no step in place of the facts, the row reads as the listed
  /// position does (a filled standing order's card on the Dollars
  /// Overview, until the venue lists it).
  final bool showStep;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final p = bet;
    final step = p.status == PlacingBetStatus.failed
        ? l10n.openInvestPlacementFailed
        : showStep
            ? p.stepLabel ?? l10n.openInvestUpdatingPosition
            : null;
    final names = polyPositionRowNames(
        question: p.marketQuestion,
        side: p.outcomeName,
        date: _rowDate(context),
        windowName: polyRoundWindowNameOf(context, p.eventSlug));
    return PortfolioPositionRow(
      leading: _polyImage(p.marketQuestion, p.marketImage),
      title: names.title,
      listName: polyPositionListName(names, p.outcomeName,
          question: p.marketQuestion, date: _rowDate(context)),
      subtitle: polyPositionRowLine(names, p.outcomeName, status: step),
      squareLine: polyPositionSquareLine(names, p.outcomeName, status: step),
      chip: polyPositionRowChip(names, p.outcomeName),
      note: polyPositionRowNote(names, status: step),
      value: formatDollars(p.amount),
      onTap: onTap,
    );
  }
}

/// An Investing logo, round, at the row's size; web: none when the build
/// shipped no logo for it ([hlLogoShown]).
Widget? _hlImage(
        {required String coin,
        String? wireCoin,
        String? iconUrl,
        String? category}) =>
    !hlLogoShown(coin, wireCoin, iconUrl, category) ? null : ClipOval(
      child: HlCoinIcon(
        coin: coin,
        wireCoin: wireCoin,
        iconUrl: iconUrl,
        category: category,
        size: kPortfolioRowImage.w,
      ),
    );

/// The ticker without its dex ("xyz:NVDA" → "NVDA").
String _ticker(String coin) => coin.contains(':') ? coin.split(':').last : coin;

/// One open Hyperliquid perp: its logo and name, "Long · 0.0125 BTC"
/// ("Long · 5x · 0.0125 BTC" above 1x, [hlPositionLine]; the entry price
/// is on the position screen), what closing it now gives back
/// ([hlCloseValue]) with its return on the margin in the pill, at the live
/// mid. On the lone and desk cards (founder, 1 December 2026) a leveraged
/// position adds its liquidation ([HlPositionFacts]: the dashed level on
/// the market's line within the range rule, the bar of how far the price
/// is from it, "Liquidation $58,200 · 12% away"); any position its stop and
/// take profit (dashed levels and chips). A square above 1x draws the
/// liquidation bar where a prediction's chance bar goes. Tap: the position
/// details, as the card did.
class HlPositionRow extends ConsumerWidget {
  const HlPositionRow({super.key, required this.position});

  final HlPerpPosition position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final p = position;
    final mid = ref.watch(hyperliquidLiveMidProvider(p.coin));
    final pnl = hlLivePnl(p, liveMid: mid);
    final margin = hlPositionMargin(p);
    final roe = margin > 0 ? pnl / margin : p.returnOnEquity;
    final descriptor = ref.watch(hyperliquidAccountMarketProvider(p.coin));
    final coin = descriptor?.coin ?? p.coin;
    String money(double usd) => formatDollars(usd);
    final side = p.isLong ? l10n.longLabel : l10n.shortLabel;
    // Above 1x the line says it after the side (founder, 1 December 2026).
    final leverage = hlLeverageFigure(p.leverageValue);
    // A standing order placing into it says so in place of the size.
    final standing = PortfolioRowStatusScope.maybeOf(context);
    // Only this position's stop and take profit prices are watched (a
    // record compared by value), never the whole trading state: a read
    // that changes neither rebuilds no card. The trading state is not
    // started from here (it is alive wherever a position is listed).
    final protection = ref.exists(hyperliquidTradingProvider)
        ? ref.watch(hyperliquidTradingProvider.select((s) =>
            hlProtectionPricesOf(
                s.valueOrNull?.openOrders ?? const <HlOpenOrder>[], p.coin)))
        : (stop: null, take: null);
    final facts = hlPositionFactsOf(
        p, mid, protection, descriptor?.pxDecimalCap);
    final wire = descriptor?.wireCoin ?? p.coin;
    return PortfolioPositionRow(
      leading: _hlImage(
          coin: coin,
          wireCoin: wire,
          iconUrl: descriptor?.iconUrl,
          category: descriptor?.category),
      title: hlFriendlyName(p.coin) ??
          hlFriendlyName(coin) ??
          descriptor?.unitAssetName ??
          coin,
      subtitle: standing != null
          ? '$side · ${standing.status}'
          : hlPositionLine(side, leverage,
              '${formatHlSize(p.szi.abs())} ${_ticker(coin)}'),
      // Balances hidden: the side (and its leverage), no size.
      hiddenSquareLine: standing != null
          ? '$side · ${standing.status}'
          : hlPositionLine(side, leverage, null),
      chip: side,
      spark: (w, h) => _hlDeskSpark(wire, mid, w, h, levels: facts.levels),
      loneLine: (w) => _hlLoneLine(wire, mid, w, levels: facts.levels),
      facts: facts.isEmpty
          ? null
          : (w) => HlPositionFacts(facts: facts, width: w),
      squareBar: facts.distance == null
          ? null
          : (w) => HlLiquidationBar(facts: facts, width: w),
      value: money(hlCloseValue(p, liveMid: mid)),
      pnl: portfolioPnlPill(pnl, percent: roe * 100),
      pnlAmount: money(pnl.abs()),
      onTap: standing?.onTap ??
          () {
            HapticFeedback.selectionClick();
            TrackingService.track('open_investments_position_tapped',
                params: {'product': 'trading'});
            HlPositionDetailSheet.show(context,
                position: p, market: descriptor);
          },
    );
  }
}

/// The line under an Investing position's name: "Long · 0.0125 BTC", the
/// [leverage] after the side when there is one ("Long · 5x · 0.0125 BTC",
/// [hlLeverageFigure]), [size] left out with balances hidden ("Long ·
/// 5x"). Pure for the tests.
String hlPositionLine(String side, String? leverage, String? size) =>
    [side, if (leverage != null) leverage, if (size != null) size].join(' · ');

/// What the lone and desk cards say of an Investing position under its
/// line ([hlPositionFactsOf]).
class HlPositionFactsData {
  const HlPositionFactsData({
    required this.leveraged,
    required this.liquidation,
    required this.mark,
    required this.entry,
    required this.shared,
    required this.stop,
    required this.take,
    required this.decimalCap,
  });

  /// Above 1x: the liquidation is said.
  final bool leveraged;

  /// The venue's liquidation price, the position screen's tile's
  /// ([hlLiquidationPrice]); null when it reports none.
  final double? liquidation;
  final double mark;
  final double entry;

  /// A leveraged cross position whose liquidation the venue does not
  /// give: "Depends on the other positions sharing this balance", no bar
  /// and no level.
  final bool shared;

  /// The resting stop loss's and take profit's trigger prices (the
  /// spending account's protective orders, [hlProtectiveOrdersFor]).
  final double? stop;
  final double? take;
  final int? decimalCap;

  /// How far the price is from the liquidation (the tile's distance), or
  /// null when it is not said.
  double? get distance => leveraged
      ? hlLiquidationDistance(mark: mark, liq: liquidation)
      : null;

  /// The dashed levels on the market's line: the liquidation (above 1x),
  /// the stop, the take profit.
  List<double> get levels => [
        if (distance != null) liquidation!,
        if (stop != null) stop!,
        if (take != null) take!,
      ];

  bool get isEmpty =>
      distance == null && !shared && stop == null && take == null;
}

/// The trigger prices of [coin]'s resting stop loss and take profit among
/// [orders] (the first of each, trailing stops left out). Pure for the
/// tests.
({double? stop, double? take}) hlProtectionPricesOf(
    List<HlOpenOrder> orders, String coin) {
  double? priceOf(HlOpenOrder o) {
    final px = o.triggerPx ?? o.limitPx;
    return px > 0 ? px : null;
  }

  double? stop, take;
  for (final o in hlProtectiveOrdersFor(orders, coin)) {
    if (o.isTrailingStop) continue;
    if (o.tpsl == 'sl') stop ??= priceOf(o);
    if (o.tpsl == 'tp') take ??= priceOf(o);
  }
  return (stop: stop, take: take);
}

/// [p]'s facts for the cards (see [HlPositionFactsData]), at the live
/// [mid], with its resting stop and take profit ([protection],
/// [hlProtectionPricesOf]). Pure for the tests.
HlPositionFactsData hlPositionFactsOf(HlPerpPosition p, double? mid,
    ({double? stop, double? take}) protection, int? decimalCap) {
  final leveraged = p.leverageValue > 1;
  final liq = hlLiquidationPrice(p);
  return HlPositionFactsData(
    leveraged: leveraged,
    liquidation: liq,
    mark: hlPositionMark(p, liveMid: mid),
    entry: p.entryPx,
    shared: leveraged && liq == null && p.isCross,
    stop: protection.stop,
    take: protection.take,
    decimalCap: decimalCap,
  );
}

/// How much of the room between the entry and the liquidation is left at
/// the price now: 1 at the entry or better, 0 at the liquidation. Pure for
/// the tests.
double hlLiquidationRoom(
    {required double mark, required double entry, required double liq}) {
  final whole = (entry - liq).abs();
  if (!(whole > 0) || !mark.isFinite) return 0;
  return ((mark - liq).abs() / whole).clamp(0.0, 1.0);
}

/// The liquidation bar: the chance bar's own style ([PortfolioChanceBar]),
/// filled with the room left before the liquidation
/// ([hlLiquidationRoom]), in the accent until the price closes in, then
/// in the colour the position screen's Liquidation tile gives its distance
/// (hlLiqDistanceColor).
class HlLiquidationBar extends StatelessWidget {
  const HlLiquidationBar(
      {super.key, required this.facts, required this.width});

  final HlPositionFactsData facts;
  final double width;

  @override
  Widget build(BuildContext context) => PortfolioChanceBar(
        key: const ValueKey('portfolio-row-liquidation-bar'),
        chance: hlLiquidationRoom(
            mark: facts.mark, entry: facts.entry, liq: facts.liquidation!),
        width: width,
        color: hlLiqDistanceColor(facts.distance!, context.colors),
      );
}

/// Under the lone or desk card's line ([width] across): above 1x the
/// liquidation bar and "Liquidation $58,200 · 12% away" (the tile's price,
/// distance and colour), or a cross position's shared-balance words; then
/// the stop and take profit as chips ("Stop $58,000", "Take profit
/// $70,000"). The position's own facts only, never advice.
class HlPositionFacts extends StatelessWidget {
  const HlPositionFacts({super.key, required this.facts, required this.width});

  final HlPositionFactsData facts;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = portfolioRowSubStyle(context);
    final f = facts;
    String px(double v) => formatHlPrice(v, decimalCap: f.decimalCap);
    return Column(
      key: const ValueKey('portfolio-row-facts'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (f.distance != null) ...[
          HlLiquidationBar(facts: f, width: width),
          SizedBox(height: 6.h),
          HlLiquidationText(
            key: const ValueKey('portfolio-row-liquidation'),
            liquidation: f.liquidation,
            mark: f.mark,
            label: l10n.hlLiquidation,
            decimalCap: f.decimalCap,
            style: style,
          ),
        ] else if (f.shared)
          Text(l10n.slipLiqDependsOnShared,
              key: const ValueKey('portfolio-row-liquidation-shared'),
              style: style),
        if (f.stop != null || f.take != null) ...[
          if (f.distance != null || f.shared) SizedBox(height: 8.h),
          Wrap(
            spacing: 6.w,
            runSpacing: 6.h,
            children: [
              if (f.stop case final stop?)
                HlMetaChip(
                    key: const ValueKey('portfolio-row-stop-chip'),
                    text: l10n.positionCardStopChip(px(stop))),
              if (f.take case final take?)
                HlMetaChip(
                    key: const ValueKey('portfolio-row-take-chip'),
                    text: l10n.positionCardTakeProfitChip(px(take))),
            ],
          ),
        ],
      ],
    );
  }
}

/// A spot holding: its logo and name, "0.5 HYPE · Spot", its value at the
/// mid with the P&L against what the venue records as paid (none for a
/// holding with no cost on record). Tap: the market, as the card did.
class HlSpotRow extends ConsumerWidget {
  const HlSpotRow({super.key, required this.balance});

  final HlSpotBalance balance;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final markets = ref.watch(hyperliquidSpotMarketsProvider).valueOrNull ??
        const <HlMarket>[];
    final market = markets.where((m) => m.coin == balance.coin).firstOrNull;
    final value = market != null && market.midPx > 0
        ? balance.total * market.midPx
        : null;
    final cost = balance.costBasis;
    final pnl = cost != null && value != null ? value - cost : null;
    String money(double usd) => formatDollars(usd);
    // A standing order placing into it says so in place of the size.
    final standing = PortfolioRowStatusScope.maybeOf(context);
    return PortfolioPositionRow(
      leading: _hlImage(
          coin: balance.coin,
          wireCoin: market?.wireCoin,
          iconUrl: market?.iconUrl,
          category: market?.category),
      title:
          hlFriendlyName(balance.coin) ?? market?.unitAssetName ?? balance.coin,
      subtitle: standing != null
          ? '${l10n.investingSpot} · ${standing.status}'
          : '${formatHlSize(balance.total)} ${balance.coin} · '
              '${l10n.investingSpot}',
      hiddenSquareLine: standing != null
          ? '${l10n.investingSpot} · ${standing.status}'
          : l10n.investingSpot,
      spark: (w, h) => _hlDeskSpark(market?.wireCoin, market?.midPx, w, h),
      loneLine: (w) => _hlLoneLine(market?.wireCoin, market?.midPx, w),
      value: value == null ? '—' : money(value),
      pnl: pnl == null
          ? null
          : portfolioPnlPill(pnl,
              percent: cost != null && cost > 0 ? pnl / cost * 100 : null),
      pnlAmount: pnl == null ? null : money(pnl.abs()),
      onTap: standing?.onTap ??
          (market == null
              ? null
              : () {
                  TrackingService.track('open_investments_position_tapped',
                      params: {'product': 'trading', 'kind': 'spot'});
                  HlMarketDetailSheet.show(context, market: market);
                }),
    );
  }
}

/// A closed position on the Portfolio screen's P&L ("Closed positions"):
/// a prediction decided ([prediction]: closed, or resolved and waiting to
/// be claimed) or an Investing position closed, reduced or sold ([fill],
/// its order's last fill; [long] the side it closed, null for a holding
/// sold), drawn as a Positions row ([PortfolioRowLayout.position]): the
/// picture, the name and its side chip, the day it closed under it, and
/// its result ([resultUsd], what closing it realised net of the fees in
/// dollars) signed in its colour at the end. Masked with balances hidden.
/// [onTap] opens its receipt (portfolio_closed_receipt.dart), pressing as
/// the Positions squares do; null: nowhere to go, and no press state.
class PortfolioClosedRow extends ConsumerWidget {
  const PortfolioClosedRow({
    super.key,
    required this.at,
    required this.resultUsd,
    this.prediction,
    this.fill,
    this.long,
    this.onTap,
  }) : assert((prediction == null) != (fill == null));

  final DateTime at;
  final double resultUsd;
  final PredictionRecord? prediction;
  final HlFill? fill;
  final bool? long;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = context.colors;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    final usd = resultUsd.abs() < 0.005 ? 0.0 : resultUsd;
    final value = !visible
        ? '••••••'
        : '${usd > 0 ? '+' : usd < 0 ? '−' : ''}'
            '${formatDollars(usd.abs())}';
    final color = !visible || usd == 0
        ? c.textPrimary
        : usd > 0
            ? AppColors.marketUp
            : AppColors.marketDown;
    final day = _rowDate(context)(at.toLocal());
    final Widget? leading;
    final String title;
    final String? chip;
    final p = prediction;
    final f = fill;
    if (p != null) {
      final names = polyPositionRowNames(
        question: p.title,
        side: p.outcome,
        marketId: p.conditionId,
        tokenId: p.tokenId,
        date: _rowDate(context),
      );
      leading = _polyImage(p.title, p.icon.isEmpty ? null : p.icon);
      // A record without its question: the side held, else the venue.
      title = names.title.trim().isNotEmpty
          ? names.title
          : p.outcome.trim().isNotEmpty
              ? p.outcome
              : l10n.predictions;
      chip = polyPositionRowChip(names, p.outcome);
    } else {
      final market = ref.watch(hyperliquidAccountMarketProvider(f!.coin));
      final coin = market?.coin ?? f.coin;
      leading = _hlImage(
          coin: coin,
          wireCoin: market?.wireCoin ?? f.coin,
          iconUrl: market?.iconUrl,
          category: market?.category);
      final symbol = hlBaseCoin(coin);
      title = hlFriendlyName(symbol) ??
          hlFriendlyName(coin) ??
          market?.unitAssetName ??
          symbol;
      chip = switch (long) {
        true => l10n.longLabel,
        false => l10n.shortLabel,
        null => null,
      };
    }
    return KutePressable(
      enabled: onTap != null,
      child: PortfolioRowLayoutScope(
        layout: PortfolioRowLayout.position,
        child: PortfolioPositionRow(
          leading: leading,
          title: title,
          subtitle: day,
          chip: chip,
          note: day,
          value: value,
          valueColor: color,
          onTap: onTap,
        ),
      ),
    );
  }
}

// ── The held line of a ticket in the side panel ─────────────────────────

/// What the person holds on a Predictions market, in one line over the
/// slip's button in the side panel ([SlipHeldLine]): "You hold Warriors ·
/// $4.96" at the live price, the amount masked with balances hidden. Tap:
/// the open-position screen, as the row.
class PolyPositionHeldLine extends ConsumerWidget {
  const PolyPositionHeldLine({super.key, required this.position});

  final PolymarketPosition position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = position;
    final live = ref.watch(
        livePriceProvider.select((s) => s.live ? s.prices[p.tokenId] : null));
    final price = p.isResolved ? p.currentPrice : live ?? p.currentPrice;
    final visible =
        ref.watch(settingsProvider.select((s) => s.balanceVisible));
    return SlipHeldLine(
      text: '${context.l10n.chartYouHold} ${p.outcome} · '
          '${visible ? formatDollars(p.size * price) : _kHiddenFigure}',
      onTap: () {
        HapticFeedback.selectionClick();
        TrackingService.track('open_investments_position_tapped',
            params: {'product': 'predictions'});
        PositionDetailSheet.show(context, position: p);
      },
    );
  }
}

/// What the person holds on an Investing market, in one line over the
/// ticket's button in the side panel ([SlipHeldLine]): the row's own line
/// and its value ("Long · 2x · 12.5 ANT · $18.38"), the size and the value
/// left out with balances hidden. Tap: the open-position screen, as the
/// row.
class HlPositionHeldLine extends ConsumerWidget {
  const HlPositionHeldLine({super.key, required this.position});

  final HlPerpPosition position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final p = position;
    final mid = ref.watch(hyperliquidLiveMidProvider(p.coin));
    final descriptor = ref.watch(hyperliquidAccountMarketProvider(p.coin));
    final coin = descriptor?.coin ?? p.coin;
    final side = p.isLong ? l10n.longLabel : l10n.shortLabel;
    final leverage = hlLeverageFigure(p.leverageValue);
    final visible =
        ref.watch(settingsProvider.select((s) => s.balanceVisible));
    return SlipHeldLine(
      text: visible
          ? '${hlPositionLine(side, leverage, '${formatHlSize(p.szi.abs())} ${_ticker(coin)}')}'
              ' · ${formatDollars(hlCloseValue(p, liveMid: mid))}'
          : hlPositionLine(side, leverage, null),
      onTap: () {
        HapticFeedback.selectionClick();
        TrackingService.track('open_investments_position_tapped',
            params: {'product': 'trading'});
        HlPositionDetailSheet.show(context, position: p, market: descriptor);
      },
    );
  }
}

/// A spot holding on its own market, in one line over the ticket's button
/// in the side panel ([SlipHeldLine]): "You hold 0.5 HYPE ($12.30)."
/// Nothing with balances hidden or before the market's price is read. It
/// only reads: its row opens this very market.
class HlSpotHeldLine extends ConsumerWidget {
  const HlSpotHeldLine({super.key, required this.balance});

  final HlSpotBalance balance;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final markets = ref.watch(hyperliquidSpotMarketsProvider).valueOrNull ??
        const <HlMarket>[];
    final market = markets.where((m) => m.coin == balance.coin).firstOrNull;
    final visible =
        ref.watch(settingsProvider.select((s) => s.balanceVisible));
    if (!visible || market == null || market.midPx <= 0) {
      return const SizedBox.shrink();
    }
    return SlipHeldLine(
      text: context.l10n.slipYouHold(formatHlSize(balance.total), balance.coin,
          formatDollars(balance.total * market.midPx)),
    );
  }
}
