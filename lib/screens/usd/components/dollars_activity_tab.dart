// lib/screens/usd/components/dollars_activity_tab.dart
//
// Dollars money: every figure here reads in dollars, whatever the Settings
// currency; only Bitcoin's conversion follows Settings
// (polymarket_amount_formatter.dart).
//
// THE DOLLARS OVERVIEW TAB. The file and its classes keep the name
// "activity", as do the `?tab=activity` link and the `activity` analytics
// value (InvestmentsTab.activity); the pill reads Overview (founder, 8
// November 2026), and `?tab=overview` opens it too. The first pill of the
// Dollars switch, Overview · Investing · Predictions, and the one the page
// opens on (usd_account_screen.dart). It began as the Activity screen
// (founder, 4 November 2026: "It must have all the open bets and such … It
// must have the P&L below the 4 squares with the highest predictions and
// Hyperliquid bets."). Top down, in the Bitcoin home's language
// (all_activity.dart) and the Portfolio's (position_rows.dart), nothing new:
//
//   * OPEN POSITIONS: the biggest open positions at both venues together,
//     biggest first ([dollarsOverviewSlots], the Portfolio's own
//     ranking, portfolioOpenRanked), at most [kDollarsActivitySquares], as
//     the Portfolio's squares (PortfolioRowLayout.square: the logo, the P&L
//     % in colour, the name and the value large), two by two in the home's
//     "Latest" grid (ActivitySquareGrid); an odd last one, one alone
//     included, is one full-width card under them, never a lone half
//     square (PortfolioPositionSquares, the no-orphan rule; founder, 6
//     November 2026), as on the Portfolio; since 1 December 2026 that card
//     is the lone card with the market's own line (position_rows.dart). THE SAME CARDS as the
//     Portfolio's Positions (PortfolioPositionSquares.holdings; founder, 11
//     November 2026, on 2.2.0 (106), of a prediction whose Portfolio card
//     read "Yes · Fed Decision in December" over its chance bar and whose
//     Overview card read "Fed Decision in December · Yes" with no bar:
//     "here on the predictions remember we should have this little bar on
//     the bottom on the overview"): the side first on the line under the
//     name, an open prediction's chance bar under it (above the value on a
//     square, under the line on the full-width card), the same P&L, and
//     the figures masked with balances hidden. Nothing on them is cut
//     (founder, 10 November 2026, on 2.2.0 (99): "on the overview the
//     text is cut"): the name and the line under it wrap as the
//     Portfolio's do, the squares of a row as tall as the tallest. Each
//     square IS the position's
//     own row (portfolioVenueLists), so a tap opens the position exactly
//     as the Portfolio's row does. Still reading with nothing listed: the
//     squares' skeletons (PortfolioSquaresSkeleton). Nothing open: nothing
//     here;
//   * OPEN P&L under the squares ([DollarsPnlStrip]; founder, 6 November
//     2026: the card is the open positions' P&L): what the positions open
//     now made or lost so far (the Portfolio's Positions rows' P&L added,
//     and its P&L tab's "On open positions" over ALL, at the live prices)
//     in one soft card, compact, over the open positions' P&L since each
//     was opened (the open P&L engine's series, its last point that
//     figure; the split fill, the dashed line at zero, no scrub, no range
//     row). A tap opens the Portfolio on Positions. Nothing open: no card.
//     ONE SWITCH ON IT (founder, 8 December 2026, on the open profits
//     line alone saying little while a position is new or flat: "Do it
//     then"): on a phone and a tablet the card's name is the app's switch
//     (DollarsChartSwitch, the laptop's chart card's own, one pick for
//     both, kept for the session and never stored, as the Portfolio's
//     section), "Balance" | "Open profits". It opens on Open profits, the
//     card it always was. Balance is the Dollars balance now over its
//     line on the range the Dollars balance chart is on (the past month
//     to start), at the same plot height, still: no period picker on the
//     compact card (the Portfolio's own is one tap away). No balance
//     history: no switch, the card as before. Still no card with nothing
//     open. Balances hidden: the figure is dots on either side.
//     A prediction whose cost is not known yet (just filled, listed before
//     its entry is priced: PolymarketPosition.costKnown) writes no P&L on
//     its card and counts for none in the figure or on the line, never its
//     whole value as a profit (founder, 11 November 2026, on 2.2.0 (106):
//     "Open profits +$14.85" over a $14.85 prediction down $0.14); alone,
//     no card.
//
// WAITING ORDERS (founder, 1 December 2026): under the open positions, an
// order resting at a venue that is not a position's protection is a card
// of the lone card's family (waiting_order_cards.dart), under its own small
// "Waiting" heading in this page's heading style: at most
// [kDollarsWaitingCards], biggest first, then "View orders" (the Portfolio
// on P&L charts, where every resting order is listed) when more remain. The
// desk cards' shape on EXPANDED (the column and the stacked hero). Waiting
// orders alone count as something held (no Sal, no "Start investing"
// bar); the "Open positions" heading only over positions. Not on a market
// page's column. A tap opens the order screen (waiting_order_sheet.dart).
//
// IN PROGRESS FIRST (founder, 9 November 2026: "On the Overview we must
// show exactly there what bets or investments are in progress of being
// implemented, as soon as they touch"): a standing order (a prediction or
// an Investing order accepted, its money on its way) leads the squares
// the moment it is accepted. It counts toward the four, in-progress
// first, newest first ([dollarsOverviewSlots]); a tap opens the order's
// own slip again, locked as it was left: the bet slip or the order
// ticket, green or red by its side, its journey and haptics running, its
// "OK" (founder, 11 November 2026, on 2.2.0 (104): "this screen should
// not exist, it should be the same one as this one. Say OK, don't allow
// for cancel"; standing_order_slips.dart). No white journey sheet, no
// Cancel. Once placed the card is the position's own row, whose tap
// opens the position.
//
// ONE CARD, FROM THE ACCEPT TO THE POSITION (founder, 10 November 2026, on
// 2.2.0 (98): "After the investment is placed, the old one stays there for
// a bit, until it eventually leaves. This can't be, show the actual one,
// with placing and when it's placed, we just show placed"). The order
// holds ONE slot, keyed by the position it places into
// ([dollarsStandingSlotId]: the row key the venue lists it under, by the
// coin the account holds it by, StandingOrder.positionCoin: a builder
// dex's stock perp lists as "hl-xyz:NVDA", never the displayed "NVDA";
// founder, 10 November 2026, on 2.2.0 (101): a Nvidia short showed its
// "Order placed" card and the listed position at once), and that slot is
// always drawn by the position's own row widget (PortfolioPositionRow):
//
//   * on its way: "Placing" ("Needs your approval" when the price moved),
//     in the position row's look built from the order's figures
//     (StandingOrderRow: the market, the side, the stake), or, where the
//     position is already listed (an order adding to it, or the venue
//     listing it before the order's answer is in), the listed row itself
//     saying Placing (PortfolioRowStatusScope). Never a second card;
//   * filled: the same slot is the position's own card at once, as the
//     Portfolio lists it, with no word of its own (founder, 11 November
//     2026, on 2.2.0 (103): "don't say prediction placed or order placed,
//     after it is placed, show the same card as in the portfolio"): from
//     the fill's own figures (StandingOrder.placedUsd, filledSize) until
//     the venue lists it, never a placing card after the fill;
//   * listed: the slot is the listed position, in place (the same key, the
//     same slot, nothing jumps), its own line;
//   * never behind the Portfolio (founder, 11 November 2026, on 2.2.0
//     (109): "Overview should be the same as Portfolio"): an Investing
//     order the account already shows placed (its own fill after its
//     accept, standingHlPlacedBy) is the position's plain card at once,
//     whatever its record still says, and that evidence settles the order
//     itself (StandingOrdersNotifier.settleInvestingFromFills: Sal's
//     "Order placed", its slip closes).
//
// A FILLED ORDER ENDS ONCE (founder, 10 November 2026: sold, the Overview
// still showed "Prediction placed"). The moment its position is being sold
// or was sold (a prediction's token, an Investing perp closing or closed by
// a fill, [dollarsHlCloses]) or its result is in (a settled prediction),
// the order has ended ([dollarsEndedOrders]): its own card never returns
// and a sold or closed position brings nothing back. Until then, within
// its card hold, its slot stays whatever a read says (founder, 1 December
// 2026: "after placing prediction or hyperliquid bet, when it is still
// thinking it shows up and disappears constantly"): the listed position
// where a read lists it, the order's own card from the fill's figures where
// a lagging read leaves it out, never nothing. The tab rebuilds itself when
// the next hold ends ([dollarsNextHoldEnd]), so nothing outlives its hold.
// Cancelled, the order goes (Sal says so, standing_order_toasts.dart).
//
// NOT PLACED, THE CARD STAYS (founder, 8 December 2026, of a prediction he
// confirmed whose funding failed with nothing moved; its ticket said
// "Could not place prediction" over "Try again" and the Overview showed
// nothing: "tried to place and it failed. it should show in the overview
// the failed prediction"). Until then a failed order's card went with it.
// Now a prediction or an Investing order that could not be placed keeps
// its card, in the slot it held while placing, the same card with only
// the word changed: "Could not place prediction" / "Order not placed" in
// place of "Placing" ([standingOrderFailedLine], existing strings, the
// plain status style: no colour, badge or banner). Where its position is
// already listed (the order was adding to it) the listed card stays the
// card and says it (PortfolioRowStatusScope), as it said Placing.
//
//   * ONE TRUTH WITH THE TICKET: the card is there exactly while the
//     order's ticket would still say it could not be placed
//     (StandingOrderSlips.stopsShown: the funded order's stop on that
//     market, the record the bet slip and the order ticket draw their
//     notice and their "Try again" from). So it leaves when the person
//     tries again (that try's Placing card takes the slot), when another
//     order on the market is accepted, when the ticket's own time for the
//     notice is up (FundedOrdersNotifier.stopStepsFor), and never later
//     than a day after (StandingOrderSlips.failedShownFor); after a
//     restart it is there if the ticket still says so, gone otherwise. The
//     tab rebuilds itself when that time ends ([dollarsNextHoldEnd]). An
//     order the person cancelled, or one placed after all, shows nothing
//     ([dollarsFailedOrders]);
//   * WHAT IT SAYS comes from the order's own record, kept failed
//     (standing_orders_provider.dart): the market, its picture, the side,
//     the stake. A stop with no order on record (one from before this, or
//     cut short by the app closing before it was queued) draws the card
//     from what the ticket recorded of it (its short name, side and stake,
//     [dollarsStopOrder]) and opens nothing;
//   * A TAP opens the order's ticket again on that market, on its notice
//     and its "Try again" (StandingOrderSlips.reopenFailed); nothing is
//     retried or moved by the card, only by that button under its own
//     Confirm;
//   * it counts as something held for the empty state (no "No open
//     positions", no "Start investing" while one is shown) and toward the
//     four, and as a position nowhere else: not in the Open profits card,
//     the totals or the Portfolio. A market page's column leaves out its
//     own market's, as it does its position ([DollarsActivityTab.exclude]).
//     Sal's toast for a failure is as it was.
// A perp closed in full leaves the squares the moment the close fills, not
// on the next account read (hlPositionsAfterCloses,
// hyperliquid_trading_provider.dart; founder, 10 November 2026, on 2.2.0
// (101): "after selling an investment ... it still shows up in the
// Overview for some seconds").

// Nothing else (founder, 8 November 2026: "on the overview we just show the
// open positions and the P&L graph, up to 4 open positions"). The market map
// that stood under them for a day is off the app (hl_market_map.dart is
// still there, unplaced).
//
// The newest actions no longer list here (the "Latest" card, gone 8
// November 2026): the full activity is the Portfolio's, which the bar opens.
//
// ON A LAPTOP ONLY, both of the above are reversed (founder, 8 December
// 2026, of one enormous Open profits chart beside one position card: "on
// desktop we can for sure make the overview more interesting right?", then
// "do it now"): where the Overview splits ([dollarsOverviewDesk]) it is a
// dashboard (dollars_overview_desk.dart): figures, one chart card at a
// sane height (Balance or Open profits), "Moving now" and "Trending
// predictions" side by side on the left, and in the column at the right
// the open positions as they were, then "Latest" (the newest actions,
// [DollarsActivityTab.latest]) with its "See all". Nothing held: the same
// dashboard, with "No open positions" and its "Start investing" in the
// column. A phone, MEDIUM and the stacked Overview of a narrow EXPANDED
// window keep the two decisions above, untouched.
//
// NOTHING OPEN: the app's empty state, Sal over "No open positions" (founder,
// 8 November 2026: "when nothing on overview show Sal"). Not on a market
// page's column whose own position is open and the only one: that position
// is the row above the list, so the list draws nothing (founder, 7 December
// 2026; DollarsActivityTab.exclude).
//
// ONE EDGE FOR EVERY BLOCK (founder, 5 November 2026: "different size
// here"): the squares and the P&L card stand on the page's 16 gutters; the
// heading sits 12 inside that edge, as the Bitcoin home's "Latest" and
// "Earlier" do.
//
// The bar on this tab is "See full portfolio and activity", which pushes
// the Portfolio screen (usd_account_screen.dart), so there is no See all
// here, and the Overview pill always reads Overview (founder, 5 November
// 2026: "it's on the bottom button").
//
// Analytics: nothing new. A square's tap sends the Portfolio row's own
// `open_investments_position_tapped`. A card on its way or not placed
// sends none of its own (the ticket it opens sends its own, as ever).

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/helpers/formatters/polymarket_amount_formatter.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart' show HlFill;
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart'
    show
        kuteBrowseListInset,
        kuteBrowsePagePadding,
        kuteDeskNavFrom,
        kuteDeskNavGap,
        kuteDeskNavMinWidth,
        kuteDeskNavWidthFor,
        kuteWindowIsExpanded,
        kuteWindowWidth;
import 'package:kute/screens/home/components/kute_bottom_action_bar.dart'
    show KuteTopBarActions;
import 'package:kute/providers/hyperliquid_trading_provider.dart'
    show hyperliquidDisplayTradingProvider;
import 'package:kute/providers/open_pnl_history_provider.dart'
    show
        OpenPnlChartStatus,
        openPnlChartStatusProvider,
        openPnlHistoryProvider,
        openPnlShownRangeProvider,
        openPnlWindowProvider;
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/home/components/kute_dock_host.dart'
    show kuteDockScrollClearance;
import 'package:kute/screens/portfolio/components/balances_overview.dart'
    show BalancesCategory, BalancesVenueList, kBalancesCentUsd;
import 'package:kute/screens/portfolio/components/portfolio_pnl_chart.dart'
    show pnlResultColor;
import 'package:kute/screens/portfolio/components/position_rows.dart'
    show
        PortfolioDeskCardsSkeleton,
        PortfolioPositionDeskCards,
        PortfolioPositionSquares,
        PortfolioRowStatusScope,
        PortfolioSquaresSkeleton;
import 'package:kute/screens/portfolio/components/waiting_order_cards.dart'
    show WaitingOrdersSection, watchWaitingOrders;
import 'package:kute/screens/portfolio/investments_portfolio.dart'
    show PortfolioSection;
import 'package:kute/screens/portfolio/open_investments_screen.dart'
    show
        dollarsOpenPnl,
        openPnlPercent,
        portfolioOpenPnl,
        portfolioOpenRanked,
        portfolioVenueLists;
import 'package:kute/screens/portfolio/portfolio_filters.dart'
    show portfolioVenuesProvider;
import 'package:kute/screens/shared/no_activity_state.dart';
import 'package:kute/screens/shared/animations/premium_group_container.dart';
import 'package:kute/screens/shared/charts/kute_chart_format.dart'
    show kuteChangeSign, kuteSignedPercent;
import 'package:kute/screens/shared/charts/kute_trend_chart.dart';
import 'package:kute/screens/shared/kute_motion.dart' show KutePressable;
import 'package:kute/screens/shared/kute_skeleton.dart';
import 'package:kute/screens/shared/rolling_number_text.dart';
import 'package:kute/screens/shared/standing_order_slips.dart'
    show StandingOrderSlips;
import 'package:kute/screens/shared/standing_orders_section.dart'
    show StandingOrderRow, standingOrderFailedLine, standingOrderStageLine;
import 'package:kute/services/one_balance/funded_orders.dart'
    show FundedOrderRecord, FundedOrdersNotifier, fundedOrdersProvider;
import 'package:kute/services/one_balance/one_balance_state.dart'
    show OneBalanceVenue;
import 'package:kute/services/standing_orders/standing_orders_provider.dart';
import 'package:kute/screens/usd/components/dollars_overview_desk.dart'
    show
        DollarsChartSwitch,
        DollarsDeskChart,
        DollarsDeskLatest,
        DollarsOverviewDesk,
        dollarsBalanceLine,
        dollarsChartShown,
        dollarsDeskChartProvider,
        dollarsOverviewDesk;
import 'package:kute/screens/usd/usd_account_screen.dart'
    show
        UsdAccountActionBar,
        dollarsOverviewEmptyProvider,
        dollarsOverviewHoldsProvider,
        openInvestmentsPortfolio;
import 'package:kute/theme/app_theme.dart';

/// The open positions drawn as squares, at most.
const int kDollarsActivitySquares = 4;

/// The waiting orders drawn under them, at most (founder, 1 December 2026).
const int kDollarsWaitingCards = 2;

/// The compact P&L line's height, design units.
const double kDollarsPnlPlotHeight = 64;

/// How long a filled standing order's position holds the card's slot on
/// the Overview, from the fill ([dollarsPinnedRanked]).
const Duration kDollarsFilledHold = Duration(minutes: 5);

/// How long a filled standing order holds its slot, from the fill: the
/// listed position where a read lists it, else its own card (a read that
/// lags never empties it); it ends sooner the moment the position is sold
/// or its result is in (see the file header).
const Duration kDollarsFilledCardHold = Duration(seconds: 90);

/// The Overview's clock (a test's own).
final dollarsOverviewClockProvider =
    Provider<DateTime Function()>((ref) => DateTime.now);

/// The ids a standing order's position lists under (open_investments_
/// screen.dart's row keys): the prediction's token, the perp under the
/// coin the account holds it by ([StandingOrder.positionCoin]: a builder
/// dex's perp is "hl-xyz:NVDA", never the displayed "hl-NVDA"), or the
/// spot holding of the coin.
List<String> dollarsStandingPositionIds(StandingOrder order) =>
    order.venue == StandingOrderVenue.predictions
        ? ['poly-${order.marketKey}']
        : [
            'hl-${order.positionCoin ?? order.marketKey}',
            'hl-spot-${order.marketKey}',
          ];

/// Whether the row key [id] is the position [order] places into: one of
/// its ids ([dollarsStandingPositionIds]), or, for an Investing perp order
/// kept before [StandingOrder.positionCoin] was (it knows the displayed
/// coin only), a builder dex's perp of that coin ("hl-xyz:NVDA" for
/// "NVDA"). Pure for the tests.
bool dollarsStandingPlacesInto(StandingOrder order, String id) {
  if (dollarsStandingPositionIds(order).contains(id)) return true;
  if (order.venue != StandingOrderVenue.investing ||
      order.positionCoin != null ||
      order.marketKind == 'spot' ||
      !id.startsWith('hl-') ||
      id.startsWith('hl-spot-')) {
    return false;
  }
  final coin = id.substring(3);
  final colon = coin.indexOf(':');
  return colon > 0 && coin.substring(colon + 1) == order.marketKey;
}

/// The slot a standing order holds on the Overview: the row key its
/// position lists under ([dollarsStandingPlacesInto]), the listed one
/// where one is ([listed]), so an order never draws its own card beside
/// its listed position; else the one it will list under (a spot holding
/// for a spot order, the perp otherwise). Pure for the tests.
String dollarsStandingSlotId(StandingOrder order, Set<String> listed) {
  final ids = dollarsStandingPositionIds(order);
  for (final id in ids) {
    if (listed.contains(id)) return id;
  }
  for (final id in listed) {
    if (dollarsStandingPlacesInto(order, id)) return id;
  }
  return order.venue == StandingOrderVenue.investing &&
          order.marketKind == 'spot'
      ? ids.last
      : ids.first;
}

/// Whether [order]'s position is being sold ([selling], row keys) or was
/// sold after the order was accepted ([soldAt], row key to the latest
/// sale).
bool _dollarsStandingSold(StandingOrder order, Set<String> selling,
        Map<String, DateTime> soldAt) =>
    selling.any((id) => dollarsStandingPlacesInto(order, id)) ||
    soldAt.entries.any((e) =>
        e.value.isAfter(order.createdAt) &&
        dollarsStandingPlacesInto(order, e.key));

/// One square of the Overview: the position row key it shows, and the
/// standing order placing into it, or the one that could not be placed
/// ([StandingOrderState.failed]), if any (see the file header).
typedef DollarsOverviewSlot = ({String id, StandingOrder? order});

/// What the id of an order drawn from its stop alone starts with
/// ([dollarsStopOrder]): it is on no record, so its card opens nothing.
const String kDollarsStopOrderId = 'stop:';

/// The order a stop is of, from what the ticket recorded of it alone
/// ([stop]'s label: the market's short name, the side in the ticket's
/// word, the stake), for a card with no order on record to draw from (see
/// the file header). Never placed, never kept: only drawn.
StandingOrder dollarsStopOrder(FundedOrderRecord stop) => StandingOrder(
      id: '$kDollarsStopOrderId${stop.id}',
      walletId: '',
      venue: stop.label.venue == OneBalanceVenue.predictions
          ? StandingOrderVenue.predictions
          : StandingOrderVenue.investing,
      marketKey: stop.label.marketKey,
      marketTitle: stop.label.market,
      sideLabel: stop.label.side,
      isBuy: true,
      size: 0,
      approvedPrice: 0,
      amountUsd: stop.label.orderUsd,
      orderKind: 'market',
      state: StandingOrderState.failed,
      createdAt: stop.createdAt,
      updatedAt: stop.updatedAt,
    );

/// The orders that could not be placed and whose ticket still says so
/// ([stops]: StandingOrderSlips.stopsShown, one per venue and market),
/// each as the order to draw its card from (see the file header). The
/// stop's own order is the newest on its market that changed since the
/// stop's funding began: failed, it is the card; still on its way, its
/// Placing card is; placed after all, or cancelled by the person,
/// nothing. No order since then on record: the stop's own facts
/// ([dollarsStopOrder]). Pure for the tests.
List<StandingOrder> dollarsFailedOrders(
    List<StandingOrder> all, List<FundedOrderRecord> stops) {
  final failed = <StandingOrder>[];
  for (final stop in stops) {
    final venue = stop.label.venue == OneBalanceVenue.predictions
        ? StandingOrderVenue.predictions
        : StandingOrderVenue.investing;
    StandingOrder? own;
    for (final o in all) {
      if (o.venue == venue &&
          o.marketKey == stop.label.marketKey &&
          !o.updatedAt.isBefore(stop.createdAt)) {
        own = o;
      }
    }
    if (own == null) {
      failed.add(dollarsStopOrder(stop));
    } else if (own.state == StandingOrderState.failed) {
      failed.add(own);
    }
  }
  return failed;
}

/// The Overview's slots in order (see the file header): first the
/// standing orders, newest first, one slot per position: every open one
/// on a venue shown, one filled within [kDollarsFilledCardHold] that
/// has not [ended], whether a read lists its position now or not (a read
/// that lags never takes its card away), and one that could not be
/// placed while its ticket says so ([failed], [dollarsFailedOrders]: in
/// the slot it held while placing; a newer order on its market takes it);
/// then the positions of [ranked] in [dollarsPinnedRanked]'s order, each
/// once. Not cut to the four: a slot whose row is not there is skipped by
/// the tab. Pure for the tests.
List<DollarsOverviewSlot> dollarsOverviewSlots(
  List<String> ranked,
  List<StandingOrder> all, {
  required Set<String> listed,
  required DateTime now,
  Set<String> ended = const {},
  List<StandingOrder> failed = const [],
  bool predictions = true,
  bool investing = true,
}) {
  final slots = <DollarsOverviewSlot>[];
  final taken = <String>{};
  // The failed ones on no record (drawn from their stop) stand among the
  // rest where their time puts them.
  final failedIds = {for (final f in failed) f.id};
  var orders = all;
  for (final f in failed) {
    if (all.any((o) => o.id == f.id)) continue;
    if (identical(orders, all)) orders = [...all];
    final at = orders.indexWhere((o) => o.createdAt.isAfter(f.createdAt));
    orders.insert(at < 0 ? orders.length : at, f);
  }
  for (final o in orders.reversed) {
    if (!(o.venue == StandingOrderVenue.predictions
        ? predictions
        : investing)) {
      continue;
    }
    final id = dollarsStandingSlotId(o, listed);
    if (taken.contains(id)) continue;
    final placed = o.state == StandingOrderState.filled &&
        now.difference(o.updatedAt) < kDollarsFilledCardHold &&
        !ended.contains(o.id);
    if (!o.isOpen && !placed && !failedIds.contains(o.id)) continue;
    taken.add(id);
    slots.add((id: id, order: o));
  }
  for (final id in dollarsPinnedRanked(ranked, all, now: now)) {
    if (taken.add(id)) slots.add((id: id, order: null));
  }
  return slots;
}

/// The ids of the filled orders of [all] whose position is being sold
/// ([selling], position ids), was sold after the order was accepted
/// ([soldAt], position id to the latest sale) or has its result in
/// ([settled], position ids): they never say placed again, listed or not.
/// Pure for the tests.
List<String> dollarsEndedOrders(
  List<StandingOrder> all, {
  Set<String> selling = const {},
  Map<String, DateTime> soldAt = const {},
  Set<String> settled = const {},
}) =>
    [
      for (final o in all)
        if (o.state == StandingOrderState.filled &&
            (_dollarsStandingSold(o, selling, soldAt) ||
                settled.any((id) => dollarsStandingPlacesInto(o, id))))
          o.id,
    ];

/// The perps closed by [fills] (a close or a liquidation), by row key
/// ("hl-" and the fill's coin, dex-qualified on a builder dex as the row
/// is), to the latest such fill: a filled order into one of them was
/// sold ([dollarsEndedOrders]). Pure for the tests.
Map<String, DateTime> dollarsHlCloses(List<HlFill> fills) {
  final out = <String, DateTime>{};
  for (final f in fills) {
    if (!f.liquidated && !f.dir.trim().startsWith('Close')) continue;
    final id = 'hl-${f.coin}';
    final at = DateTime.fromMillisecondsSinceEpoch(f.time, isUtc: true);
    final was = out[id];
    if (was == null || at.isAfter(was)) out[id] = at;
  }
  return out;
}

/// When the Overview next changes on its own: the earliest end, after
/// [now], of a filled order's card hold ([kDollarsFilledCardHold]) or slot
/// hold ([kDollarsFilledHold]), or of the time a ticket still says an
/// order could not be placed ([stops], StandingOrderSlips.stopsShown: the
/// instant after its last, when its card leaves); null when none is
/// running. Pure for the tests.
DateTime? dollarsNextHoldEnd(List<StandingOrder> all,
    {required DateTime now, List<FundedOrderRecord> stops = const []}) {
  DateTime? next;
  void end(DateTime at) {
    if (at.isAfter(now) && (next == null || at.isBefore(next!))) next = at;
  }

  for (final o in all) {
    if (o.state != StandingOrderState.filled) continue;
    for (final hold in const [kDollarsFilledCardHold, kDollarsFilledHold]) {
      end(o.updatedAt.add(hold));
    }
  }
  for (final stop in stops) {
    end(stop.updatedAt
        .add(FundedOrdersNotifier.stopStepsFor)
        .add(const Duration(milliseconds: 1)));
  }
  return next;
}

/// The ranked ids with the positions of standing orders filled within
/// [kDollarsFilledHold] first (newest first), in the slot their card had;
/// the rest in [ranked]'s order. Pure for the tests.
List<String> dollarsPinnedRanked(List<String> ranked, List<StandingOrder> all,
    {required DateTime now}) {
  final pinned = <String>[];
  for (final o in all.reversed) {
    if (o.state != StandingOrderState.filled ||
        now.difference(o.updatedAt) >= kDollarsFilledHold) {
      continue;
    }
    for (final id in ranked) {
      if (dollarsStandingPlacesInto(o, id) && !pinned.contains(id)) {
        pinned.add(id);
      }
    }
  }
  return [
    ...pinned,
    for (final id in ranked)
      if (!pinned.contains(id)) id
  ];
}

/// THE OVERVIEW ON A LAPTOP (founder, 25 November 2026: "Open activity I
/// still don't like", "this must be better cards"): two columns, what you
/// look at on the left, what you hold on the right. The Open profits card
/// is the hero, the content's left side from its first line down to the
/// floating bar (at least [kDollarsOverviewHeroMinHeight] tall), its line
/// filling the card; the open positions are the "Open positions" column
/// Investing and Predictions show at the content's right (same width,
/// same place, the same desk cards), so nothing jumps between the three.
/// Where the hero would be narrower than [kDollarsOverviewHeroMinWidth]
/// beside the column (a 900 to 921 window) the hero stands
/// [kDollarsOverviewStackedHeroHeight] tall over the positions instead.
const double kDollarsOverviewHeroMinWidth = 420;
const double kDollarsOverviewHeroMinHeight = 360;
const double kDollarsOverviewStackedHeroHeight = 380;

/// Whether the Overview on a window [window] wide is the hero beside the
/// positions column (see [kDollarsOverviewHeroMinWidth]): always with the
/// left navigation, else when the hero keeps its least width. Pure for
/// the tests.
bool dollarsOverviewSplits(double window) {
  if (window >= kuteDeskNavMinWidth) return true;
  final hero = window -
      // A browser's navigation from where EXPANDED starts.
      (window >= kuteDeskNavFrom
          ? kuteDeskNavWidthFor(window) + kuteDeskNavGap * 2 + 1
          : 0) -
      kuteBrowsePagePadding * 2 -
      KuteLayout.paneWidth -
      KuteLayout.paneGap -
      kuteBrowseListInset * 2;
  return hero >= kDollarsOverviewHeroMinWidth;
}

/// The Overview pill's page (see the file header). One scroll, the nested
/// scroll's inner list, so the Dollars header collapses over it as over the
/// venues' lists.
///
/// [inPane]: the Dollars page's right column on EXPANDED, under Investing
/// and Predictions (usd_account_screen.dart): the same blocks as a plain
/// column, no scroll of its own and no room for the dock under it (the
/// pane holds both). It tells [onHeld] whether it holds anything (open
/// positions, or their loading): with nothing, the page draws no column.
///
/// [wide]: the Overview pill on EXPANDED, the left pane (founder, 24 and
/// 25 November 2026: "Overview is open positions"; round two's grid): the
/// same cards on the pane's grid (market_groups.dart, marketSquaresPerRow),
/// up to four in one row when four fit at a phone square's width, else two
/// by two as on a phone, the Open profits card across the grid under them;
/// nothing open, the phone's Sal centred in the pane close under the pills.
class DollarsActivityTab extends ConsumerStatefulWidget {
  const DollarsActivityTab(
      {super.key,
      this.inPane = false,
      this.wide = false,
      this.onHeld,
      this.pnl = true,
      this.latest = false,
      this.startInvesting = true,
      this.exclude = const {}});

  /// Positions left out by id (`hl-BTC`, a builder dex's `hl-xyz:NVDA`,
  /// `hl-spot-HYPE`, `poly-<token>`: the rows' own keys,
  /// open_investments_screen.dart): a market page's column, whose own
  /// position card is above the list (founder, 7 December 2026, of a
  /// position listed there twice: "do not show it twice. Just show the
  /// ammoutn we have please"). An order placing into a left-out position
  /// draws no card either. When a left-out position is open and nothing
  /// else is, the list draws nothing: no heading, and no "No open
  /// positions" under the page's own position.
  final Set<String> exclude;

  /// The empty state's "Start investing" (the Dollars page's Overview).
  /// A market page that lists the positions under its chart leaves it out.
  final bool startInvesting;

  final bool inPane;
  final bool wide;

  /// [inPane] only: whether the column carries the Open profits card
  /// under the positions; not beside the Overview's hero, which is it.
  final bool pnl;

  /// [inPane] only: "Latest" under the positions, the newest actions with
  /// their "See all" ([DollarsDeskLatest]): the Overview's own column on a
  /// laptop (founder, 8 December 2026; see the file header).
  final bool latest;

  /// [inPane] only: whether the column holds anything, after each change.
  final ValueChanged<bool>? onHeld;

  /// The Open profits line's height on the [wide] pane, design units.
  static const double widePlotHeight = 180;

  /// Nothing open on the [wide] pane: the room between the pills and
  /// Sal, design units.
  static const double wideEmptyTop = 40;

  @override
  ConsumerState<DollarsActivityTab> createState() => _DollarsActivityTabState();
}

class _DollarsActivityTabState extends ConsumerState<DollarsActivityTab> {
  /// What [DollarsActivityTab.onHeld] was last told.
  bool? _toldHeld;
  bool? _toldEmpty;

  /// What [dollarsOverviewHoldsProvider] was last told (null is an answer
  /// of its own: not known yet), and whether it was told at all.
  bool? _toldHolds;
  bool _toldHoldsOnce = false;

  /// Rebuilds the tab when the next hold ends ([dollarsNextHoldEnd]).
  Timer? _holdTimer;
  DateTime? _holdTimerAt;

  void _rebuildAt(DateTime? at, DateTime now) {
    if (at == _holdTimerAt) return;
    _holdTimer?.cancel();
    _holdTimer = null;
    _holdTimerAt = at;
    if (at == null) return;
    _holdTimer = Timer(at.difference(now), () {
      _holdTimerAt = null;
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  /// The Overview on EXPANDED (see [dollarsOverviewSplits]).
  Widget _wideOverview(BuildContext context,
      {required List<Widget> squares,
      required bool loading,
      required Widget? empty,
      Widget? waiting}) {
    // The dashboard (founder, 8 December 2026; see the file header): the
    // positions, or their empty state, are the column at the right.
    if (dollarsOverviewDesk(kuteWindowWidth(context))) {
      return const DollarsOverviewDesk();
    }
    final clearance = SizedBox(height: 24.h + kuteDockScrollClearance(context));
    const physics =
        AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics());
    if (empty != null) {
      // Nothing open: the phone's Sal centred in the pane, close under the
      // pills (never floating in the middle of an empty pane), still
      // pulling to refresh.
      return CustomScrollView(
        key: const ValueKey('dollars-activity-list'),
        physics: physics,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: DollarsActivityTab.wideEmptyTop),
              child: Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: KuteLayout.paneWidth),
                  child: empty,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: clearance),
        ],
      );
    }
    // The hero's top on the positions column's first line (its 8 and
    // the heading's 14) beside the left navigation; under the pills (900
    // to 1099) the pills' row is above it already. Its foot above the
    // floating bar.
    final top = kuteWindowWidth(context) >= kuteDeskNavFrom
        ? 8.h + 14.h
        : 0.0;
    final foot = kuteDockScrollClearance(context) + 8.h;
    if (dollarsOverviewSplits(kuteWindowWidth(context))) {
      return LayoutBuilder(
        builder: (context, box) => CustomScrollView(
          key: const ValueKey('dollars-activity-list'),
          physics: physics,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, top, 16.w, foot),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  key: const ValueKey('dollars-overview-hero'),
                  height: math.max(kDollarsOverviewHeroMinHeight,
                      box.maxHeight - top - foot),
                  child: const DollarsPnlStrip(fill: true),
                ),
              ),
            ),
          ],
        ),
      );
    }
    // Too narrow for the two: the hero at a fixed height over the
    // positions, one desk card per line.
    return CustomScrollView(
      key: const ValueKey('dollars-activity-list'),
      physics: physics,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, top, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  key: ValueKey('dollars-overview-hero'),
                  height: kDollarsOverviewStackedHeroHeight,
                  child: DollarsPnlStrip(fill: true),
                ),
                SizedBox(height: 10.h),
                // Only over positions (or their loading), never over
                // waiting orders alone.
                if (squares.isNotEmpty || loading || waiting == null)
                  _Heading(context.l10n.accountOpenPositions,
                      key: const ValueKey(
                          'dollars-activity-positions-heading')),
                if (squares.isNotEmpty)
                  PortfolioPositionDeskCards(
                      key: const ValueKey('dollars-activity-squares'),
                      rows: squares)
                else if (waiting == null || loading)
                  const PortfolioDeskCardsSkeleton(
                      key: ValueKey('dollars-activity-loading')),
                if (waiting != null) waiting,
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: clearance),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    final l10n = context.l10n;
    final venues = ref.watch(portfolioVenuesProvider);
    final open = venues.any
        ? portfolioOpenRanked(ref, venues)
        : const <String>[];
    final ranked = widget.exclude.isEmpty
        ? open
        : [
            for (final id in open)
              if (!widget.exclude.contains(id)) id
          ];
    final lists = venues.any
        ? portfolioVenueLists(context, ref, venues)
        : const <BalancesCategory, BalancesVenueList>{};
    // In progress first (see the file header).
    final all = ref.watch(standingOrdersProvider);
    final now = ref.watch(dollarsOverviewClockProvider)();
    final rows = <String, Widget>{
      for (final list in lists.values)
        for (final row in list.rows)
          if (row.key case ValueKey<String>(:final value)) value: row,
    };
    final listed = rows.keys.toSet();
    // A market page's column whose own position, shown above the list, is
    // open (ranked, or listed under a cent): with nothing else open the
    // list is nothing at all (see [DollarsActivityTab.exclude]).
    final leftOut = widget.exclude.isNotEmpty &&
        (open.any(widget.exclude.contains) ||
            listed.any(widget.exclude.contains));
    // A filled order ends once: its position is being sold or was sold,
    // or its result is in (see the file header).
    var ended = const <String>{};
    if (all.any((o) => o.state == StandingOrderState.filled)) {
      final (selling, sales) = venues.predictions
          ? ref.watch(polymarketTradingProvider.select((s) => (
                s.valueOrNull?.pendingSaleTokens,
                s.valueOrNull?.confirmedSales,
              )))
          : (null, null);
      final soldAt = <String, DateTime>{};
      for (final sale in sales ?? const []) {
        final id = 'poly-${sale.tokenId}';
        final at = soldAt[id];
        if (at == null || sale.at.isAfter(at)) soldAt[id] = sale.at;
      }
      final sellingIds = {
        for (final t in selling ?? const <String>{}) 'poly-$t'
      };
      // Investing's the same way: a perp closing, or closed by a fill
      // after the accept.
      if (venues.trading) {
        final (closing, fills) =
            ref.watch(hyperliquidDisplayTradingProvider.select((s) => (
                  s.valueOrNull?.pendingCloseCoins,
                  s.valueOrNull?.recentFills,
                )));
        sellingIds.addAll(
            {for (final coin in closing ?? const <String>{}) 'hl-$coin'});
        dollarsHlCloses(fills ?? const []).forEach((id, at) {
          final was = soldAt[id];
          if (was == null || at.isAfter(was)) soldAt[id] = at;
        });
      }
      // A settled prediction lists among its venue's results
      // ("poly-r-" and its token), never as open.
      final settled = {
        for (final list in lists.values)
          for (final row in list.settled)
            if (row.key case ValueKey<String>(:final value)
                when value.startsWith('poly-r-'))
              'poly-${value.substring('poly-r-'.length)}',
      };
      ended = dollarsEndedOrders(all,
              selling: sellingIds, soldAt: soldAt, settled: settled)
          .toSet();
    }
    // An Investing order the account already shows placed (a fill of its
    // own after its accept, standingHlPlacedBy) is placed here at once,
    // as the Portfolio shows it (founder, 11 November 2026, on 2.2.0
    // (109): "it updates instantly in the Portfolio but not on the
    // Overview"): its slot is the position's plain card, no "Placing".
    // The same evidence settles the order itself (Sal's "Order placed",
    // its slip closes), so nothing here can go stale on its own.
    var placedNow = const <String>{};
    if (venues.trading &&
        all.any((o) => o.isOpen && o.venue == StandingOrderVenue.investing)) {
      final fills = ref.watch(hyperliquidDisplayTradingProvider
              .select((s) => s.valueOrNull?.recentFills)) ??
          const <HlFill>[];
      final standing = ref.read(standingOrdersProvider.notifier);
      placedNow = {
        for (final o in all)
          if (standing.placedInAccount(o, fills)) o.id,
      };
      // Settled once: by the Overview pill's own page, which is always
      // mounted, never again by the right pane's copy on EXPANDED.
      if (placedNow.isNotEmpty && !widget.inPane) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) standing.settleInvestingFromFills(fills);
        });
      }
    }
    // Not placed, the card stays while its ticket says so (see the file
    // header): the tickets' own stops, read the way they read them.
    final stops = venues.any
        ? StandingOrderSlips.stopsShown(ref.watch(fundedOrdersProvider), now)
        : const <FundedOrderRecord>[];
    _rebuildAt(dollarsNextHoldEnd(all, now: now, stops: stops), now);
    final slots = venues.any
        ? dollarsOverviewSlots(ranked, all,
            listed: listed,
            now: now,
            ended: ended,
            failed: dollarsFailedOrders(all, stops),
            predictions: venues.predictions,
            investing: venues.trading)
        : const <DollarsOverviewSlot>[];
    // One card per slot (see the file header): the listed row, saying
    // the order's word while one places into it; else the order in the
    // position row's look, under the position's own key.
    final squares = <Widget>[];
    for (final slot in slots) {
      if (squares.length == kDollarsActivitySquares) break;
      // Left out by the page, an order placing into it included.
      if (widget.exclude.contains(slot.id)) continue;
      final order = slot.order;
      final row = rows[slot.id];
      if (order == null) {
        if (row != null) squares.add(row);
        continue;
      }
      // Not placed: the same card, the word changed; a tap opens its
      // ticket again on that (see the file header). One drawn from its
      // stop alone is on no record: nothing to open.
      if (order.state == StandingOrderState.failed) {
        // Left out by the page under whichever key its market's position
        // lists by (one drawn from its stop knows the displayed coin only).
        if (widget.exclude
            .any((id) => dollarsStandingPlacesInto(order, id))) {
          continue;
        }
        final onRecord = !order.id.startsWith(kDollarsStopOrderId);
        final VoidCallback? again = onRecord
            ? () => unawaited(StandingOrderSlips.reopenFailed(context, order))
            : null;
        final word = standingOrderFailedLine(l10n, order.venue);
        squares.add(row != null
            ? PortfolioRowStatusScope(status: word, onTap: again, child: row)
            : StandingOrderRow(
                key: ValueKey(slot.id),
                order: order,
                status: word,
                sideWord: onRecord ? null : order.sideLabel,
                onTap: again));
        continue;
      }
      // On its way, a tap opens its own slip again, locked (see the
      // file header); placed, nothing of the order's own.
      final placed = placedNow.contains(order.id);
      final VoidCallback? reopen = order.isOpen && !placed
          ? () => unawaited(StandingOrderSlips.reopen(context, id: order.id))
          : null;
      // Filled: no word of its own, the card is the position's as the
      // Portfolio lists it (founder, 11 November 2026).
      final status = placed ? null : standingOrderStageLine(l10n, order);
      squares.add(row != null
          ? status == null
              ? row
              : PortfolioRowStatusScope(
                  status: status, onTap: reopen, child: row)
          : StandingOrderRow(
              key: ValueKey(slot.id),
              order: order,
              status: status,
              onTap: reopen));
    }
    final loading = squares.isEmpty && lists.values.any((list) => list.loading);
    // WAITING ORDERS (founder, 1 December 2026; see the file header):
    // under the open positions, at most two, biggest first. Not on a
    // market page's column (it lists that market's own).
    final waitingShown = widget.exclude.isEmpty && venues.any;
    final waiting = waitingShown &&
        watchWaitingOrders(ref,
                investing: venues.trading, predictions: venues.predictions)
            .isNotEmpty;
    final held = squares.isNotEmpty || loading || waiting;
    Widget waitingSection({required bool desk}) => WaitingOrdersSection(
          key: const ValueKey('dollars-activity-waiting'),
          investing: venues.trading,
          predictions: venues.predictions,
          surface: 'overview',
          limit: kDollarsWaitingCards,
          desk: desk,
          heading: (label) => _Heading(label,
              key: const ValueKey('dollars-activity-waiting-heading')),
          // The existing way into the full orders list: the Portfolio on
          // P&L charts, where every resting order is listed.
          onSeeAll: () =>
              openInvestmentsPortfolio(context, PortfolioSection.charts),
        );
    // The Overview page's own copy tells the bar (dollarsOverviewEmpty).
    if (widget.startInvesting && !widget.inPane && _toldEmpty != !held) {
      _toldEmpty = !held;
      final empty = !held;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(dollarsOverviewEmptyProvider.notifier).state = empty;
        }
      });
    }
    // ...and where the page opens (dollarsOverviewHolds): "nothing open"
    // only once every venue's first full read has landed, so a slow
    // positions read never sends someone who holds bets to Investing. A
    // venue that cannot be read (a locked session, a failed start) stays
    // unknown, and the page stays on Overview.
    if (widget.startInvesting && !widget.inPane) {
      final bool? holds;
      if (squares.isNotEmpty || waiting) {
        holds = true;
      } else {
        final predictionsKnown = !venues.predictions ||
            ref.watch(polymarketTradingProvider.select((s) {
              final state = s.valueOrNull;
              return state != null && state.balanceKnown && !state.refreshing;
            }));
        final investingKnown = !venues.trading ||
            ref.watch(hyperliquidDisplayTradingProvider
                .select((s) => s.hasValue && !s.isLoading));
        holds = !loading && predictionsKnown && investingKnown ? false : null;
      }
      if (_toldHolds != holds || !_toldHoldsOnce) {
        _toldHolds = holds;
        _toldHoldsOnce = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            ref.read(dollarsOverviewHoldsProvider.notifier).state = holds;
          }
        });
      }
    }

    final blocks = <Widget>[
      if (squares.isNotEmpty || loading)
        _Heading(l10n.accountOpenPositions,
            key: const ValueKey('dollars-activity-positions-heading')),
      if (squares.isNotEmpty)
        // Two by two, an odd last one (one alone included) the
        // full-width lone card with the market's own line (founder, 1
        // December 2026): never a lone half square (the no-orphan rule).
        // The Portfolio's own cards (holdings): the side first on
        // the line, the chance bar under it, masked with balances
        // hidden (see the file header).
        PortfolioPositionSquares(
            key: const ValueKey('dollars-activity-squares'),
            holdings: true,
            rows: squares)
      else if (loading)
        const PortfolioSquaresSkeleton(
            key: ValueKey('dollars-activity-loading')),
      if (waiting) waitingSection(desk: false),
      const DollarsPnlStrip(switchable: true),
    ];
    // Nothing open: Sal (see the file header).
    final empty = held
        ? null
        : Padding(
            key: const ValueKey('dollars-activity-empty'),
            padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                NoActivityState(
                  scene: SalIdleScene.positions,
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  title: l10n.portfolioNoOpenPositions,
                  cycles: 3,
                  salSize: 140,
                  titleSize: 22,
                  titleWeight: FontWeight.w600,
                  subtitleSize: 15,
                  subtitleColor: context.colors.textSecondary,
                ),
                // With nothing open the page leads to Investing (founder,
                // 26 and 27 November 2026): on a phone the bar is "Start
                // investing" (UsdAccountActionBar.barContext); on a
                // laptop, whose bar is the search, the top bar's pill,
                // centred, content width.
                if (widget.startInvesting &&
                    kuteWindowIsExpanded(context)) ...[
                  SizedBox(height: 16.h),
                  Center(
                    child: KuteTopBarActions(
                      key: const ValueKey('dollars-start-investing-wide'),
                      actions: [
                        UsdAccountActionBar.startInvestingAction(context)
                      ],
                      source: UsdAccountActionBar.startInvestingSource,
                    ),
                  ),
                ],
              ],
            ),
          );

    if (widget.wide) {
      return _wideOverview(context,
          squares: squares,
          loading: loading,
          empty: empty,
          waiting: waiting ? waitingSection(desk: true) : null);
    }

    if (widget.inPane) {
      // On EXPANDED (the only place the column is drawn) the desk cards,
      // one per line (PortfolioPositionDeskCards).
      final paneBlocks = <Widget>[
        if (squares.isNotEmpty || loading)
          _Heading(l10n.accountOpenPositions,
              key: const ValueKey('dollars-activity-positions-heading')),
        if (squares.isNotEmpty)
          PortfolioPositionDeskCards(
              key: const ValueKey('dollars-activity-squares'), rows: squares)
        else if (loading)
          const PortfolioDeskCardsSkeleton(
              key: ValueKey('dollars-activity-loading')),
        if (waiting) waitingSection(desk: true),
        if (widget.pnl) const DollarsPnlStrip(),
      ];
      final onHeld = widget.onHeld;
      if (onHeld != null && _toldHeld != held) {
        _toldHeld = held;
        // After the frame: the page rebuilds on it.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) onHeld(held);
        });
      }
      return Column(
        key: const ValueKey('dollars-activity-pane'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: paneBlocks,
            ),
          ),
          // "No open positions" only where none is: not under a market
          // page's own position.
          if (empty != null && !leftOut) empty,
          // The Overview's own column on a laptop: the newest actions.
          if (widget.latest)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const DollarsDeskLatest(),
            ),
        ],
      );
    }

    return CustomScrollView(
      key: const ValueKey('dollars-activity-list'),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: SliverList(delegate: SliverChildListDelegate(blocks)),
        ),
        if (empty != null) SliverToBoxAdapter(child: empty),
        // The last block clear of the dock and the bar over it.
        SliverToBoxAdapter(
          child: SizedBox(height: 24.h + kuteDockScrollClearance(context)),
        ),
      ],
    );
  }
}

/// A section's title over its block, in the home Activity's heading style
/// ("Latest", all_activity.dart), on the page's 16 gutter plus the cards'
/// 12 inset: every heading on one line, 12 inside the blocks' one edge.
class _Heading extends StatelessWidget {
  const _Heading(this.label, {super.key, this.trailing});

  final String label;

  /// At the row's end, on the title's line (the dashboard's "See all ›",
  /// [DollarsOverviewHeading]); the title keeps its place.
  final Widget? trailing;

  /// Inside the blocks' edge: the cards' own 12.
  static const double inset = 12;

  @override
  Widget build(BuildContext context) {
    // Wraps rather than cut (founder: no cut text on the Overview).
    final title = Text(
      label,
      style: TextStyle(
        color: context.colors.textSecondary,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
    );
    final trailing = this.trailing;
    if (trailing == null) {
      return Padding(
        padding: EdgeInsets.fromLTRB(inset.w, 14.h, inset.w, 8.h),
        child: title,
      );
    }
    // The link carries 4 above and below its word: the row gives them
    // back, so the title stands where a plain heading's does.
    return Padding(
      padding: EdgeInsets.fromLTRB(inset.w, 14.h - 4, inset.w, 8.h - 4),
      child: Row(
        children: [Expanded(child: title), trailing],
      ),
    );
  }
}

/// The Overview's heading ([_Heading]) for the dashboard's blocks on a
/// laptop (dollars_overview_desk.dart): the same title on the same edge,
/// its "See all ›" ([trailing]) at the row's end.
class DollarsOverviewHeading extends StatelessWidget {
  const DollarsOverviewHeading(this.label, {super.key, this.trailing});

  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => _Heading(label, trailing: trailing);
}

/// The OPEN P&L under the squares (see the file header; founder, 6
/// November 2026: the card is the open positions' P&L, "Open P&L"): what
/// the positions open now made or lost so far at both venues, at the live
/// prices (portfolioOpenPnl: the Portfolio's Positions rows' P&L added, its
/// P&L tab's "On open positions" over ALL), signed and rolling in its
/// result colour, over the open positions' P&L since each was opened (the
/// open P&L engine's series,
/// [openPnlWindowProvider] on its range [openPnlShownRangeProvider], its
/// last point the figure with the positions it cannot chart left out) with
/// the split fill and the dashed line at zero, short and still. A tap opens
/// the Portfolio on Positions, where those positions are. Nothing open: no
/// card.
/// The history on its way: the card's skeleton; nothing it can chart: the
/// figure alone.
class DollarsPnlStrip extends ConsumerWidget {
  const DollarsPnlStrip(
      {super.key,
      this.plotHeight = kDollarsPnlPlotHeight,
      this.fill = false,
      this.switchable = false});

  /// The phone's and the tablet's Overview card (see the file header,
  /// 8 December 2026): its name is the "Balance" | "Open profits" switch
  /// where there is a balance history to draw. Never the hero.
  final bool switchable;

  /// The Overview's hero on EXPANDED ([dollarsOverviewSplits]): the card
  /// takes the height it is given, the figure with its % beside it, the
  /// line filling the rest (its stroke and dot their own size); with the
  /// figure not known yet, the card's skeleton at that height.
  final bool fill;

  /// The line's height, design units: the phone's [kDollarsPnlPlotHeight];
  /// taller in the Overview's own pane on EXPANDED, which has the room.
  final double plotHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The page's one open P&L, the figure under the balance too.
    final open = dollarsOpenPnl(ref);
    if (open == null) {
      return fill
          ? const _PnlStripSkeleton(
              key: ValueKey('dollars-pnl-loading'), plotHeight: 0, fill: true)
          : const SizedBox.shrink();
    }
    final venues = ref.watch(portfolioVenuesProvider);
    final status = ref.watch(openPnlChartStatusProvider);
    if (fill && status == OpenPnlChartStatus.loading) {
      return const _PnlStripSkeleton(
          key: ValueKey('dollars-pnl-loading'), plotHeight: 0, fill: true);
    }
    if (status == OpenPnlChartStatus.loading) {
      return _PnlStripSkeleton(
          key: const ValueKey('dollars-pnl-loading'), plotHeight: plotHeight);
    }

    final c = context.colors;
    final l10n = context.l10n;
    final visible = ref.watch(settingsProvider.select((s) => s.balanceVisible));
    // Under a cent is no move.
    final usd = open.usd.abs() < kBalancesCentUsd ? 0.0 : open.usd;
    // The switch (see the file header): Open profits until the person
    // picks Balance.
    final balance = switchable && !fill ? dollarsBalanceLine(ref) : null;
    final offered = [
      if (balance != null) DollarsDeskChart.balance,
      DollarsDeskChart.openProfits,
    ];
    final shown = balance == null
        ? DollarsDeskChart.openProfits
        : dollarsChartShown(ref.watch(dollarsDeskChartProvider), offered,
            opening: DollarsDeskChart.openProfits);
    final onBalance = balance != null && shown == DollarsDeskChart.balance;
    final color =
        !visible || onBalance ? c.textPrimary : pnlResultColor(c, usd);
    final figure = !visible
        ? '••••••'
        : onBalance
            ? formatDollars(balance.now)
            : '${kuteChangeSign(usd)}${formatDollars(usd.abs())}';

    // The open P&L engine's line on its range, its last point the open
    // P&L of what it charts; on Balance, the Dollars balance line.
    List<double>? values;
    List<DateTime>? times;
    if (onBalance) {
      if (balance.values.isNotEmpty) {
        values = balance.values;
        times = balance.times;
      }
    } else if (status == OpenPnlChartStatus.chart) {
      final window = ref
          .watch(openPnlWindowProvider(ref.watch(openPnlShownRangeProvider)));
      if (window != null && window.values.isNotEmpty) {
        final leftOut = ref.watch(openPnlHistoryProvider
                .select((read) => read.valueOrNull?.leftOut)) ??
            const <String>{};
        values = [...window.values];
        values[values.length - 1] =
            portfolioOpenPnl(ref, venues, leaveOut: leftOut)?.usd ??
                values.last;
        times = window.times;
      }
    }

    // The hero's % beside the figure, where the cost is known.
    final percent = fill && visible && usd != 0 ? openPnlPercent(open) : null;
    final figureText = RollingNumberText(
      key: ValueKey(onBalance ? 'dollars-balance-figure' : 'dollars-pnl-figure'),
      text: figure,
      style: TextStyle(
        color: color,
        // The hero with no line to draw: the figure is the card.
        fontSize: (fill ? (values == null ? 48 : 34) : 24).sp,
        fontWeight: FontWeight.w700,
        letterSpacing: fill ? -0.8 : -0.5,
        height: 1.1,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
    Widget chart(double height) => IgnorePointer(
          child: onBalance
              // The Dollars balance chart's own line, still.
              ? KuteTrendChart(
                  key: const ValueKey('dollars-balance-chart'),
                  values: values!,
                  times: times,
                  live: false,
                  height: height,
                )
              : KuteTrendChart(
                  key: const ValueKey('dollars-pnl-chart'),
                  values: values!,
                  times: times,
                  // The figure's own colour, as on Positions.
                  lineColor:
                      !visible ? c.textPrimary : pnlResultColor(c, values.last),
                  zeroSplit: true,
                  baseline: 0,
                  live: false,
                  height: height,
                ),
        );
    final switched = offered.length > 1;
    final label = Row(
      children: [
        if (switched)
          // At most a phone's width of pills; all the row's on a narrow
          // phone, never past the chevron.
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: DollarsChartSwitch(
                  key: const ValueKey('dollars-pnl-switch'),
                  offered: offered,
                  shown: shown),
            ),
          )
        else
          Expanded(
            child: Text(
              l10n.portfolioStatOpenPnl,
              key: const ValueKey('dollars-pnl-label'),
              style: TextStyle(
                color: c.textSecondary,
                fontSize: (fill ? 15 : 13).sp,
                fontWeight: fill ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        Icon(Icons.chevron_right_rounded,
            size: (fill ? 22 : 18).sp, color: c.textTertiary),
      ],
    );
    final Widget figureRow = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        figureText,
        if (percent != null) ...[
          SizedBox(width: 10.w),
          Text(
            kuteSignedPercent(percent),
            key: const ValueKey('dollars-pnl-percent'),
            style: TextStyle(
              color: color,
              fontSize: (values == null ? 22 : 17).sp,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
              fontFeatures: const [
                FontFeature.tabularFigures()
              ],
            ),
          ),
        ],
      ],
    );
    final Widget body = fill
        ? Padding(
            padding: EdgeInsets.fromLTRB(24.w, 22.h, 24.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                label,
                SizedBox(height: 6.h),
                if (values != null) ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: figureRow,
                    ),
                  ),
                  // The line in the room left, clear of the figure and of
                  // the card's foot (its end dot inside the padding).
                  SizedBox(height: 24.h),
                  Expanded(
                    child: LayoutBuilder(
                        builder: (context, box) => chart(box.maxHeight)),
                  ),
                ] else
                  // Nothing it can chart: the figure alone, the card's
                  // centre.
                  Expanded(
                    child: Center(
                      child: FittedBox(
                          fit: BoxFit.scaleDown, child: figureRow),
                    ),
                  ),
              ],
            ),
          )
        : Padding(
            // The switch is taller than the name it replaces: the card
            // gives it its top margin's room, and stays about as tall.
            padding:
                EdgeInsets.fromLTRB(16.w, (switched ? 8 : 14).h, 16.w, 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                label,
                SizedBox(height: (switched ? 2 : 4).h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: figureText,
                  ),
                ),
                if (values != null) ...[
                  SizedBox(height: 10.h),
                  // Still, no scrub: the card is one tap to Positions.
                  chart(plotHeight.h),
                ],
              ],
            ),
          );

    return Padding(
      padding: EdgeInsets.only(top: fill ? 0 : 12.h),
      child: Semantics(
        button: true,
        label: '${DollarsChartSwitch.nameOf(l10n, shown)} $figure',
        // The switch's pills stay reachable.
        excludeSemantics: !switched,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: KutePressable(
            child: GestureDetector(
              key: const ValueKey('dollars-pnl-strip'),
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                openInvestmentsPortfolio(context, PortfolioSection.balances);
              },
              child: DecoratedBox(
                decoration: PremiumGroupContainer.decorationOf(context),
                child: body,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The P&L card's shape while its read is on its way.
class _PnlStripSkeleton extends StatelessWidget {
  const _PnlStripSkeleton(
      {super.key, required this.plotHeight, this.fill = false});

  final double plotHeight;

  /// The hero's: the height it is given.
  final bool fill;

  @override
  Widget build(BuildContext context) => fill
      ? KuteSkeleton(
          child: SkeletonBar(double.infinity, double.infinity,
              radius: PremiumGroupContainer.radius))
      : Padding(
        padding: EdgeInsets.only(top: 12.h),
        child: KuteSkeleton(
          child: SkeletonBar(
              double.infinity, (14 + 18 + 4 + 28 + 10 + plotHeight + 12).h,
              radius: PremiumGroupContainer.radius),
        ),
      );
}
