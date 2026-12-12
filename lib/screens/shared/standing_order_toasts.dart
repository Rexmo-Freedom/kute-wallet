// lib/screens/shared/standing_order_toasts.dart
//
// A standing order's Sal toasts (founder, 9 November 2026, on 2.2.0 (95):
// "Placing your prediction / cancel should be Sal"). ONE toast for every
// standing order (founder, 10 November 2026, on 2.2.0 (101): "we only show
// the toolbar with one please"): they all share one tag ([tag]), so the
// toast on screen changes in place as the orders move, never a second one
// stacked or arriving under a leaving one. It remembers which order it is
// about ([isAbout]); its tap is that order's.
//
//  * PLACING, once the person leaves the locked slip while its order is
//    still on its way (founder, 10 November 2026, on 2.2.0 (99): "on the
//    top when we close it we should say investment or prediction is
//    placing ... but we can swipe it away or close it"): "Placing your
//    prediction" / "Placing your investment" over the market. Sal and the
//    words only: no spinner, no clock or other "thinking" mark (founder,
//    on 2.2.0 (98)), no Cancel (an accepted order is never cancelled by
//    the person; founder, 11 November 2026, on 2.2.0 (104): "Say OK,
//    don't allow for cancel"). Sticky: it stays until the order ends, and
//    the person can swipe it up or close it with the X any time; the
//    order goes on either way. A tap opens that order's own slip again,
//    locked as it was left (the bet slip or the order ticket, green or
//    red, its journey and its haptics running, its "OK"; founder, on
//    2.2.0 (101): "we should just reuse the betslip, the red or green
//    one"), through the one way back to an order
//    (standing_order_slips.dart): there is no white journey sheet any
//    more (founder, on 2.2.0 (104): "this screen should not exist").
//    Never while the slip is on screen: opening the order's slip again
//    from anywhere (the toast, the Overview's card, the Activity row)
//    puts it away ([hideFor]; founder, 11 November 2026, on 2.2.0 (109):
//    the reopened ticket under "Placing your investment", "so
//    confusing"), and leaving the slip puts it back up. A second order
//    left while the first's placing toast is up takes its place: the
//    newest one.
//  * The END of any order, in place of whatever the toast says now, else
//    as a new one: placed (Sal nods once, the check, the one success haptic;
//    an Investing order the account already shows filled is placed too,
//    standing_orders_provider.dart `settleInvestingFromFills`), a limit
//    resting on the book (calmly, "Order placed"; Predictions and
//    Investing alike),
//    not placed (Sal shakes it off, the "!", the failure tap; a tap opens its slip
//    where the slip still shows the stop) or cancelled (information). The
//    haptic plays when the tone changes, so two results landing together
//    are felt once. Once it has gone, an order still placing puts nothing
//    back up. An order that ends with no result toast (the person acted
//    on it themselves) takes the placing toast with it, when the toast is
//    about that order ([endQuietly]).
//  * PRICE MOVED past the approval: the shell's own (standing_orders_shell
//    .dart), on the same tag, so it too takes the toast's place.
//
//  * ON A LAPTOP the placing toast waits while the order's slip is still
//    on the page ([PlacingToastHold]; founder, 7 December 2026: "just
//    have the getting prediction ready on desktop. If user closes it show
//    this"): a market page keeps its slip in place after the slip's "OK"
//    (the side panel, the column's ticket), still showing the money on
//    its way, so the toast beside it only said it twice. It comes up once
//    that panel is gone (closed, another slip in its place, the page
//    left), where the order is still on its way. A phone has no such
//    panel: its slip closes on "OK" and the toast takes over at once.
//
// Every toast draws on the root overlay (sal_toast.dart), so the slip's
// context being gone, or the shell having none, never drops one; sheets
// open from the root navigator (root_navigator.dart).

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/helpers/root_navigator.dart' show kuteRootContext;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/sal_moments.dart';
import 'package:kute/screens/shared/sal_toast.dart';
import 'package:kute/screens/shared/standing_order_slips.dart';
import 'package:kute/screens/usd/usd_account_screen.dart'
    show openInvestmentsOrders;
import 'package:kute/services/standing_orders/standing_orders_provider.dart';

/// Sal's placing toast kept back while the order's slip stays on a
/// laptop's market page (see the file header). The page owns one: the
/// slip's "OK" hands its toast over ([keep]) instead of showing it, and
/// the page lets it go when the panel does ([release]).
class PlacingToastHold {
  String? _about;
  void Function(BuildContext? at)? _show;

  /// Whether a toast is held.
  bool get holding => _show != null;

  /// Whether the held toast is the order's on [venue] for [marketKey].
  bool holds(StandingOrderVenue venue, String marketKey) =>
      _show != null && _about == StandingOrderToasts._keyFor(venue, marketKey);

  /// Holds the placing toast of the order on [venue] for [marketKey]:
  /// [show] puts it up from a context under the root navigator (null: the
  /// app's own), and shows nothing once the order is no longer on its
  /// way. A later one takes an earlier one's place.
  void keep(StandingOrderVenue venue, String marketKey,
      void Function(BuildContext? at) show) {
    _about = StandingOrderToasts._keyFor(venue, marketKey);
    _show = show;
  }

  /// The panel is gone: the held toast shows now.
  void release(BuildContext? at) {
    final show = _show;
    _show = null;
    _about = null;
    show?.call(at != null && at.mounted ? at : null);
  }

  /// [release] once this frame is over: from a dispose or a build, where
  /// nothing may be put on the overlay.
  void releaseAfterFrame() {
    if (_show == null) return;
    WidgetsBinding.instance
      ..addPostFrameCallback((_) => release(null))
      ..ensureVisualUpdate();
  }
}

abstract final class StandingOrderToasts {
  /// The one tag every standing order's toast is shown with (see the file
  /// header): the toast on screen changes in place, whichever order it
  /// is about.
  static const String tag = 'standing-order';

  /// The tag of [order]'s toast: the one tag ([tag]).
  static String tagOf(StandingOrder order) => tag;

  /// The order the toast on screen is about (venue and market); null:
  /// none said yet.
  static String? _about;

  /// Whether the toast on screen is a placing one (not yet changed into a
  /// result or the price-moved ask).
  static bool _placing = false;

  static String _keyFor(StandingOrderVenue venue, String marketKey) =>
      '${venue.name}-$marketKey';

  /// Whether the toast on screen is about the order on [venue] for
  /// [marketKey].
  static bool isAbout(StandingOrderVenue venue, String marketKey) =>
      SalToast.isShowing(tag) && _about == _keyFor(venue, marketKey);

  /// Whether the toast on screen is [order]'s placing toast.
  static bool isPlacing(StandingOrder order) {
    if (!SalToast.isShowing(tag)) _placing = false;
    return _placing && _about == _keyFor(order.venue, order.marketKey);
  }

  /// The toast is about to say something else about [order].
  static void markSaid(StandingOrder order) {
    _about = _keyFor(order.venue, order.marketKey);
    _placing = false;
  }

  /// The order on [venue] for [marketKey] has its slip on screen again
  /// (standing_order_slips.dart): its placing toast, if up, goes (founder,
  /// 11 November 2026, on 2.2.0 (109): the slip and the toast at once
  /// "so confusing"). Leaving the slip puts it back up.
  static void hideFor(StandingOrderVenue venue, String marketKey) {
    if (!_placing || !isAbout(venue, marketKey)) return;
    _placing = false;
    SalToast.dismissTag(tag);
  }

  /// [order] ended with no result toast of its own: its placing toast, if
  /// still up (and still about it), goes.
  static void endQuietly(StandingOrder order) {
    if (!isPlacing(order)) return;
    _placing = false;
    SalToast.dismissTag(tag);
  }

  /// The open order on [venue] for [marketKey], newest; null: none yet
  /// (the slip has just closed) or none any more.
  static StandingOrder? openOn(
      ProviderContainer container, StandingOrderVenue venue, String marketKey) {
    StandingOrder? found;
    for (final o in container.read(standingOrdersProvider)) {
      if (o.venue == venue && o.marketKey == marketKey && o.isOpen) found = o;
    }
    return found;
  }

  /// The placing toast (see the file header). [order] null: the slip was
  /// left the instant of the accept and the standing order has no record
  /// yet; a tap looks it up by [venue] and [marketKey]. A tap opens the
  /// slip that was left again, locked on this order
  /// ([StandingOrderSlips.reopen]: the one the slip handed over, else
  /// rebuilt from the order's record).
  static void placing(
    BuildContext? context,
    AppLocalizations l10n, {
    required StandingOrderVenue venue,
    required String marketKey,
    required String marketTitle,
    StandingOrder? order,
  }) {
    SalToast.show(
      context,
      tag: tag,
      message: venue == StandingOrderVenue.predictions
          ? l10n.standingPlacingPrediction
          : l10n.standingPlacingInvestment,
      detail: order?.marketTitle ?? marketTitle,
      // Information's look: no mark (no clock, no spinner), no haptic;
      // Sal waits while the money moves (sal_moments.dart).
      tone: SalToastTone.info,
      salMoment: SalMoment.waiting,
      sticky: true,
      closable: true,
      onTap: () => unawaited(StandingOrderSlips.reopen(context,
          id: order?.id, venue: venue, marketKey: marketKey)),
    );
    _about = _keyFor(venue, marketKey);
    _placing = true;
  }

  /// What a slip reopened on the order [id] on [venue] for [marketKey]
  /// looks past to follow exactly that one: every other order on the
  /// market (the slip's own "ended before" set). [id] null and no open
  /// order there yet (its record not written): [fallback], the set the
  /// left slip itself followed by. Null when the order has already ended:
  /// there is nothing to follow.
  static Set<String>? followSet(ProviderContainer container,
      StandingOrderVenue venue, String marketKey,
      {String? id, Set<String>? fallback}) {
    final all = container.read(standingOrdersProvider);
    final resolved = id ?? openOn(container, venue, marketKey)?.id;
    if (resolved == null) return fallback;
    final order = all.where((o) => o.id == resolved).firstOrNull;
    if (order == null || order.state.isTerminal) return null;
    return {
      for (final o in all)
        if (o.venue == venue && o.marketKey == marketKey && o.id != resolved)
          o.id,
    };
  }

  /// Tests: nothing remembered about the toast on screen.
  @visibleForTesting
  static void debugReset() {
    _about = null;
    _placing = false;
  }

  /// The order filled.
  static void placed(BuildContext? context, AppLocalizations l10n,
      StandingOrder order) {
    markSaid(order);
    SalToast.show(
      context,
      tag: tag,
      message: order.venue == StandingOrderVenue.predictions
          ? l10n.standingPredictionPlaced
          : l10n.standingOrderPlaced,
      detail: order.marketTitle,
      tone: SalToastTone.success,
      closable: false,
    );
  }

  /// A limit the venue holds on its book, nothing bought yet (a
  /// prediction's or an Investing order's; founder, 11 November 2026: the
  /// person knows what happened, calmly): "Order placed", resting on the
  /// book, the one success beat; a tap opens the Portfolio where open
  /// orders are listed.
  static void resting(BuildContext? context, AppLocalizations l10n,
      StandingOrder order) {
    markSaid(order);
    SalToast.show(
      context,
      tag: tag,
      message: l10n.ledgerOrderPlaced,
      detail: l10n.betRestingBuyNote,
      tone: SalToastTone.success,
      closable: false,
      onTap: () {
        final root = kuteRootContext(context);
        if (root == null) return;
        openInvestmentsOrders(root,
            product: order.venue == StandingOrderVenue.predictions
                ? 'predictions'
                : 'investing',
            orderKind: order.venue == StandingOrderVenue.predictions
                ? 'limit_buy'
                : 'open');
      },
    );
  }

  /// The order was not placed; a tap opens its slip where the slip still
  /// shows the stop (the failed step, where the money is, try again;
  /// [StandingOrderSlips.reopen]), else nothing.
  static void failed(BuildContext? context, AppLocalizations l10n,
      StandingOrder order) {
    markSaid(order);
    SalToast.show(
      context,
      tag: tag,
      message: order.venue == StandingOrderVenue.predictions
          ? l10n.standingPredictionFailed
          : l10n.standingOrderFailed,
      detail: order.marketTitle,
      tone: SalToastTone.failure,
      onTap: () => unawaited(StandingOrderSlips.reopen(context, id: order.id)),
    );
  }

  /// It was cancelled (the provider's own cancel; the person has no
  /// Cancel any more, founder, 11 November 2026).
  static void cancelled(BuildContext? context, AppLocalizations l10n,
      StandingOrder order) {
    markSaid(order);
    SalToast.show(
      context,
      tag: tag,
      message: order.venue == StandingOrderVenue.predictions
          ? l10n.standingPredictionCancelled
          : l10n.standingOrderCancelled,
      detail: order.marketTitle,
      tone: SalToastTone.info,
      closable: false,
    );
  }
}
