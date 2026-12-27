// lib/screens/shared/kute_dialog.dart
//
// SHEETS ARE SIDE PANELS ON A LAPTOP (founder, 25 November 2026, of round
// one's sheets in the middle of the screen: "these cards in the middle
// borrow from touch, but how can we make it better?"; 24 November 2026,
// of the top bar's Receive: "these ones should open to the side like on
// fullscreen mode"; and, 9 December 2026, of every other sheet still
// coming up in the middle of the window, his desktop rules: "every form
// opens as a right side panel", "never a centred floating card";
// kute_wide_frames.dart, EVERY SHEET AT THE SIDE). On EXPANDED only; a
// phone and MEDIUM keep their bottom sheets as they were.
//
//   * A sheet is THE SIDE PANEL ([KuteDialogRoute], [showKuteDialog],
//     [KuteDialogCard]), whatever opened it (the Financial hub, a picker,
//     a menu, a receipt, a settings sheet): attached to the window's
//     right edge from its top to its bottom, `kuteSidePanelWidth` wide,
//     on the sheet's surface (or the colour the sheet paints itself,
//     [KuteDialogSurfaceMark]), rounded only where it meets the page,
//     sliding in from the right over a light dim that leaves the page
//     readable. No drag handle (AppDecorations.dragHandle draws nothing
//     inside one). The sheet's content starts at the panel's top and has
//     the panel's whole height; a short sheet leaves the rest of the
//     panel plain under it. Escape, a click outside and the close X close
//     it (the content's own X when it draws one, [KuteDialogCloseMark];
//     else the panel's, at its top right). A sheet opened from a panel
//     stacks as a second panel over it, with no second dim; Escape closes
//     the top one only (the key goes to the focused route, and a route's
//     focus scope keeps the focus inside).
//   * ITS PRIMARY BUTTON IS INSIDE IT. On a phone a sheet's Continue /
//     Send / Done is the floating bar (kute_bar_context.dart,
//     KuteBarContext.primary); round one had that bar hanging detached
//     under the card. Here the panel's foot ([KuteDialogFoot]) reads the
//     bar contexts bound to ITS route and draws the same
//     [KuteBarPrimaryButton] (and the round Sal button beside it, or a
//     trade row) pinned at the panel's bottom, the way the in-place slips
//     do (slip_chrome.dart, PolySlipInPlace). The floating bar stays away
//     while any panel is up ([kuteDialogsOpen]); the room a surface kept
//     for the bar over its last rows is dropped inside one
//     (KuteBarContextScope, kuteSheetBarClearance).
//   * The money flows (Swap, Send, Receive, Purchase, Add money), a
//     ticket's Advanced page (kute_form_panel_route.dart), the result
//     sheet (kute_success_overlay.dart) and a detail sheet
//     (kute_page_route.dart) are the same side panel (deposit_sheet.dart,
//     money_movement_sheet.dart, send_sheet.dart, receive_sheet.dart).
//   * A REAL ALERT STAYS SMALL AND CENTRED ([KuteDialogRoute.centred];
//     custom_alert_dialog.dart, showKuteAlert: a yes / no, a small form):
//     the search panel's shape (kute_wide_frames.dart, THE PANEL),
//     top-anchored at a tenth of the window's height, centred,
//     `KuteLayout.sheetMaxWidth` wide, rounded all round, its height
//     hugging its content, over the darker dim, fading and rising in. It
//     is never a side panel, even over one.
//
// The lock overlay, the privacy cover and the toasts sit over the root
// navigator (app_widget.dart), so they stay above every panel.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/platform/web_image.dart' show WebPanelCover;
import 'package:kute/screens/home/components/kute_bar_trade_row.dart';
import 'package:kute/screens/home/components/kute_shell_bar.dart'
    show KuteBarPrimaryButton, openKuteBarSheet;
import 'package:kute/screens/shared/kute_back_button.dart' show KuteCloseButton;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_side_panel.dart'
    show kuteSidePanelDecoration;
import 'package:kute/theme/app_theme.dart';
import 'package:kute/theme/kute_motion.dart';
import 'package:kute/theme/kute_overlay_surface.dart';

/// The air under a dialog's in-place primary button (founder, round two:
/// "the button in the end give it more space").
const double kuteDialogFootBottom = 24;

/// Opens [builder] as a side panel on the root navigator (see the file
/// header); [centred]: as an alert's small centred panel. For EXPANDED;
/// showKuteModalSheet and showKuteAlert call it there.
Future<T?> showKuteDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? color,
  bool dismissible = true,
  bool centred = false,
  RouteSettings? settings,
}) {
  return Navigator.of(context, rootNavigator: true).push<T>(KuteDialogRoute<T>(
    builder: builder,
    color: color,
    dismissible: dismissible,
    centred: centred,
    settings: settings,
  ));
}

/// The route behind [showKuteDialog] (see the file header). Counted by the
/// bar as a sheet over the tabs ([KuteBarSheetRoute]).
class KuteDialogRoute<T> extends PopupRoute<T> implements KuteBarSheetRoute {
  KuteDialogRoute({
    required this.builder,
    this.color,
    this.dismissible = true,
    this.centred = false,
    super.settings,
  }) {
    // Decided as it opens, before its own panel counts itself.
    stacked = side && KuteSideFlow.anyOpen;
  }

  final WidgetBuilder builder;

  /// The panel's surface; the sheet surface when null.
  final Color? color;

  /// Escape, a click outside and the X close it.
  final bool dismissible;

  /// A real alert: the small centred panel, never the side panel (see
  /// the file header).
  final bool centred;

  /// At the window's right edge, full height ([KuteDialogCard]): every
  /// sheet but an alert.
  bool get side => !centred;

  /// A side panel over a side panel: no second dim.
  late final bool stacked;

  static bool get _reduceMotion => WidgetsBinding
      .instance.platformDispatcher.accessibilityFeatures.disableAnimations;

  @override
  bool get barrierDismissible => dismissible;

  @override
  Color? get barrierColor => side
      ? (stacked ? Colors.transparent : kuteSidePanelBarrier)
      : kutePanelBarrier;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration =>
      _reduceMotion ? KuteMotion.reducedDuration : KuteMotion.settleDuration;

  @override
  Duration get reverseTransitionDuration =>
      _reduceMotion ? KuteMotion.reducedDuration : KuteMotion.sheetOutDuration;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation) =>
      KuteDialogCard(
        route: this,
        color: color,
        centred: centred,
        onDismiss: dismissible ? () => navigator?.maybePop() : null,
        child: Builder(builder: builder),
      );

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    final reduce = KuteMotion.reduce(context);
    final curved = CurvedAnimation(
      parent: animation,
      curve: reduce ? Curves.linear : KuteMotion.settle,
      reverseCurve: reduce ? Curves.linear : KuteMotion.sheetOut,
    );
    if (reduce) return FadeTransition(opacity: curved, child: child);
    // A side panel slides in from the right by itself (KuteDialogCard).
    if (side) return child;
    // An alert: the search panel's own way in and out.
    return kutePanelTransition(curved, child);
  }
}

/// The panel (see the file header): the side panel at the window's right
/// edge, full height, sliding in from the right, on the panel's surface
/// (or the colour the content paints itself), the content in a
/// [KuteDialogScope] with the panel's room as its MediaQuery, the bar's
/// primary pinned in its foot, and the X when the content draws none.
/// [centred]: an alert's small panel instead, top-anchored and centred as
/// the search panel is, a little lower for each alert already under it,
/// its height easing on the sheet spring as the content changes.
/// [onDismiss] null: nothing closes it but the content itself. Used by
/// [KuteDialogRoute], the send sheet's route (send_sheet.dart), the
/// result sheet (kute_success_overlay.dart) and a detail sheet's route
/// (kute_page_route.dart).
class KuteDialogCard extends StatefulWidget {
  const KuteDialogCard({
    super.key,
    required this.route,
    required this.child,
    this.color,
    this.centred = false,
    this.onDismiss,
  });

  final Route<dynamic> route;
  final Widget child;
  final Color? color;

  /// An alert's small centred panel ([KuteDialogRoute.centred]).
  final bool centred;
  final VoidCallback? onDismiss;

  /// How much lower an alert over an alert stands.
  static const double stackStep = 20;

  @override
  State<KuteDialogCard> createState() => _KuteDialogCardState();
}

class _KuteDialogCardState extends State<KuteDialogCard> {
  final ValueNotifier<int> _closeMarks = ValueNotifier<int>(0);

  /// The centred panels (alerts) that are up.
  static int _centredUp = 0;

  /// How many alerts were up under this one when it opened.
  int _depth = 0;

  /// The content has had a frame to show its own X.
  bool _settled = false;

  /// At the window's right edge, full height: every panel but an alert
  /// (kute_wide_frames.dart, EVERY SHEET AT THE SIDE).
  late final bool _side = !widget.centred;

  @override
  void initState() {
    super.initState();
    // Counted at once: a step opened in this very frame opens over this
    // one with no second dim. It stops counting as its route starts
    // closing (not when the closing slide ends): a panel opened after
    // that brings its own dim (KuteSideFlow.closing).
    if (_side) {
      KuteSideFlow.opened();
      _counted = true;
      final route = widget.route;
      if (route is ModalRoute<dynamic>) {
        _routeAnimation = route.animation?..addStatusListener(_onRouteStatus);
      }
    } else {
      _depth = _centredUp;
      _centredUp++;
    }
    // After the frame: the floating bar listens and rebuilds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      kuteDialogsOpen.value = kuteDialogsOpen.value + 1;
      if (mounted) setState(() => _settled = true);
    });
  }

  /// This side panel is counted as up ([KuteSideFlow.opened]).
  bool _counted = false;
  Animation<double>? _routeAnimation;

  void _onRouteStatus(AnimationStatus status) {
    if (status == AnimationStatus.reverse ||
        status == AnimationStatus.dismissed) {
      _uncount();
    }
  }

  void _uncount() {
    if (!_counted) return;
    _counted = false;
    _routeAnimation?.removeStatusListener(_onRouteStatus);
    KuteSideFlow.closing();
  }

  @override
  void dispose() {
    _uncount();
    if (!_side) _centredUp = math.max(0, _centredUp - 1);
    _routeAnimation?.removeStatusListener(_onRouteStatus);
    _slide?.dispose();
    // [_surface] is not disposed either, as [_closeMarks] (a mark may
    // report after this frame).
    // After the frame: the floating bar listens and rebuilds.
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => kuteDialogsOpen.value = math.max(0, kuteDialogsOpen.value - 1));
    // [_closeMarks] is not disposed: the content's close marks let go of
    // it after this frame (KuteDialogCloseMark), and it holds nothing.
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.escape) {
      return KeyEventResult.ignored;
    }
    // The top panel only: the key reaches the focused route's tree.
    if (!widget.route.isCurrent) return KeyEventResult.ignored;
    final dismiss = widget.onDismiss;
    if (dismiss == null) return KeyEventResult.ignored;
    dismiss();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    if (_side) return _buildSide(context);
    return _buildCentred(context);
  }

  /// An alert's build (see [KuteDialogCard.centred]).
  Widget _buildCentred(BuildContext context) {
    final mq = MediaQuery.of(context);
    final window = mq.size;
    final keyboard = mq.viewInsets.bottom;
    final width = math.min(window.width - 32, KuteLayout.sheetMaxWidth);
    // The search panel's place (kute_wide_frames.dart, THE PANEL), a step
    // lower for each alert under this one.
    final top =
        kutePanelTop(window) + math.min(_depth, 3) * KuteDialogCard.stackStep;
    final tallest = kutePanelTallest(window, keyboard: keyboard, top: top);

    final content = MediaQuery(
      // The panel is the content's screen: its width, its room, no system
      // insets (the panel itself stands clear of them).
      data: mq.copyWith(
        size: Size(width, tallest),
        padding: EdgeInsets.zero,
        viewPadding: EdgeInsets.zero,
        viewInsets: EdgeInsets.zero,
      ),
      child: KuteDialogScope(
        route: widget.route,
        closeMarks: _closeMarks,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: widget.child),
            KuteDialogFoot(route: widget.route),
          ],
        ),
      ),
    );

    final decoration = kutePanelDecoration(context);
    final color = widget.color;
    // The web: the page's `<img>` pictures under this panel step aside
    // (WebPanels, platform/web_image.dart).
    final surface = WebPanelCover(
        child: Container(
      key: const ValueKey('kute-dialog-card'),
      width: width,
      constraints: BoxConstraints(maxHeight: tallest),
      clipBehavior: Clip.antiAlias,
      decoration: color == null ? decoration : decoration.copyWith(color: color),
      child: Stack(
        children: [
          content,
          // The panel's own X, only when the content shows none: where
          // the search panel draws its close.
          if (widget.onDismiss != null)
            Positioned(
              top: 14,
              right: 14,
              child: ValueListenableBuilder<int>(
                valueListenable: _closeMarks,
                builder: (context, marks, _) => _settled && marks <= 0
                    ? KuteCloseButton(
                        key: const ValueKey('kute-dialog-close'),
                        onPressed: widget.onDismiss)
                    : const SizedBox.shrink(),
              ),
            ),
        ],
      ),
    ));
    // Under Reduce Motion it changes height at once (an AnimatedSize of no
    // duration re-dirties itself in its own layout).
    final panel = KuteMotion.reduce(context)
        ? surface
        : AnimatedSize(
            duration: KuteMotion.sheetInDuration,
            curve: KuteMotion.sheetIn,
            alignment: Alignment.topCenter,
            child: surface,
          );

    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      // Above the navigator's Material: the theme's text, never the error
      // style.
      child: KuteOverlaySurface(
        child: Padding(
          padding: EdgeInsets.only(top: top),
          child: Align(alignment: Alignment.topCenter, child: panel),
        ),
      ),
    );
  }

  /// The side panel's slide in from the right, on the route's animation.
  CurvedAnimation? _slide;

  /// The colour the content paints itself, for the side panel to wear
  /// (KuteDialogSurfaceMark).
  final ValueNotifier<Color?> _surface = ValueNotifier<Color?>(null);

  /// The side panel's build (see [_side]).
  Widget _buildSide(BuildContext context) {
    final mq = MediaQuery.of(context);
    final window = mq.size;
    final keyboard = mq.viewInsets.bottom;
    final width = math.min(window.width, kuteSidePanelWidth);
    final height = math.max(0.0, window.height - keyboard);

    final content = MediaQuery(
      // The panel is the content's screen: its width, the window's
      // height, no system insets.
      data: mq.copyWith(
        size: Size(width, height),
        padding: EdgeInsets.zero,
        viewPadding: EdgeInsets.zero,
        viewInsets: EdgeInsets.zero,
      ),
      child: KuteDialogScope(
        route: widget.route,
        closeMarks: _closeMarks,
        surface: _surface,
        child: Column(
          children: [
            // Content at the top, the primary pinned at the foot.
            Expanded(child: widget.child),
            KuteDialogFoot(route: widget.route),
          ],
        ),
      ),
    );

    // The market side panel's surface (kute_side_panel.dart): the panel's
    // colour, rounded only where it meets the page.
    final base = widget.color ?? kutePanelDecoration(context).color!;
    final panel = ValueListenableBuilder<Color?>(
      valueListenable: _surface,
      builder: (context, painted, child) => Container(
        key: const ValueKey('kute-dialog-card'),
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: kuteSidePanelDecoration(painted ?? base),
        child: child,
      ),
      child: Stack(
        children: [
          content,
          if (widget.onDismiss != null)
            Positioned(
              top: 14,
              right: 14,
              child: ValueListenableBuilder<int>(
                valueListenable: _closeMarks,
                builder: (context, marks, _) => _settled && marks <= 0
                    ? KuteCloseButton(
                        key: const ValueKey('kute-dialog-close'),
                        onPressed: widget.onDismiss)
                    : const SizedBox.shrink(),
              ),
            ),
        ],
      ),
    );

    // In from the right on the route's own animation.
    final route = widget.route;
    final animation = route is TransitionRoute ? route.animation : null;
    final Widget moving = animation == null || KuteMotion.reduce(context)
        ? WebPanelCover(child: panel)
        : SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                .animate(_slide ??= CurvedAnimation(
              parent: animation,
              curve: KuteMotion.settle,
              reverseCurve: KuteMotion.sheetOut,
            )),
            // The web: the page's pictures under it step aside.
            child: WebPanelCover(child: panel),
          );

    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: KuteOverlaySurface(
        child: Align(alignment: Alignment.topRight, child: moving),
      ),
    );
  }
}

/// The dialog's foot: the bar's primary button (and the round Sal button
/// beside it) or a trade row, from the bar contexts bound to [route], as
/// the floating bar would draw them (kute_shell_bar.dart). Nothing when
/// the content declares none.
class KuteDialogFoot extends ConsumerWidget {
  const KuteDialogFoot(
      {super.key, required this.route, this.width, this.padding});

  /// The route whose bar contexts it draws (null: the contexts bound to
  /// no route, an overlay's).
  final Route<dynamic>? route;

  /// The primary button's width, exactly (a form's field width,
  /// [KuteInPlaceFoot]); null: the button's own.
  final double? width;

  /// Around the button; null: the panel's foot padding.
  final EdgeInsets? padding;

  List<KuteBarContext> _mine(List<KuteBarContext> stack) => [
        for (final c in stack)
          if (c.route == route) c
      ];

  /// [ctx] drawn exactly [width] wide.
  static KuteBarContext _atWidth(KuteBarContext ctx, double width) =>
      KuteBarContext.primary(
        label: ctx.label,
        onPrimary: ctx.onPrimary,
        enabled: ctx.enabled,
        busy: ctx.busy,
        tapWhileBusy: ctx.tapWhileBusy,
        busyLabel: ctx.busyLabel,
        disabledLabel: ctx.disabledLabel,
        style: ctx.style,
        clip: ctx.clip,
        pairedWidth: width,
        category: ctx.category,
        searchHint: ctx.searchHint,
        source: ctx.source,
        route: ctx.route,
        share: ctx.share,
      );

  void _share(KuteBarShare share, BuildContext shareContext) {
    final direct = share.brag ??
        share.send ??
        share.open ??
        share.barContext?.directAction;
    if (direct != null) {
      HapticFeedback.lightImpact();
      direct();
      return;
    }
    final ctx = share.barContext;
    if (ctx != null) unawaited(openKuteBarSheet(ctx, source: shareContext));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stack = ref.watch(kuteBarContextProvider);
    final top = kuteBarTop(_mine(stack));
    Widget foot = const SizedBox(width: double.infinity);
    if (top != null && !top.hidden && top.isPrimary) {
      final width = this.width;
      foot = Padding(
        key: const ValueKey('kute-dialog-primary'),
        padding: padding ??
            const EdgeInsets.fromLTRB(16, 8, 16, kuteDialogFootBottom),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: KuteBarPrimaryButton(
                barContext: width == null ? top : _atWidth(top, width),
                onAsk: () => unawaited(openKuteBarSheet(
                    kuteBarAskContext(ref.read(kuteBarContextProvider), top))),
                // The live context, as the floating bar taps it: a page
                // that just enabled its action may not have redrawn yet.
                onPrimaryTap: () {
                  final live =
                      kuteBarTop(_mine(ref.read(kuteBarContextProvider)));
                  if (live == null || !live.isPrimary || !live.actionable) {
                    return;
                  }
                  HapticFeedback.lightImpact();
                  live.onPrimary!();
                },
              ),
            ),
            KuteBarShareSlot(
              share: top.share,
              onTap: (shareContext) {
                final share = top.share;
                if (share != null) _share(share, shareContext);
              },
            ),
          ],
        ),
      );
    } else if (top != null && !top.hidden && top.isTrade) {
      foot = Padding(
        key: const ValueKey('kute-dialog-trade'),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, kuteDialogFootBottom),
        child: KuteBarTradeRow(
          barContext: top,
          onShare: (shareContext) {
            final share = top.share;
            if (share != null) _share(share, shareContext);
          },
        ),
      );
    }
    if (KuteMotion.reduce(context)) return foot;
    return AnimatedSize(
      duration: KuteMotion.settleDuration,
      curve: KuteMotion.settle,
      alignment: Alignment.topCenter,
      child: foot,
    );
  }
}

/// A money flow's route (Swap, Purchase, Add money; wide_design_2.md, C):
/// on EXPANDED the side panel ([KuteDialogRoute]) over the dimmed page it
/// was opened from, its keypad at its phone size and its primary pinned
/// in the panel's foot; elsewhere the full-screen page it has always
/// been, in a centred column from MEDIUM up ([KuteFormColumn]). The flow
/// closes itself (its X, its result); a click outside or Escape closes
/// the panel through the flow's own PopScope.
Route<T> kuteMoneyFlowRoute<T>(BuildContext context,
    {required WidgetBuilder builder}) {
  if (kuteWindowIsExpanded(context)) {
    return KuteDialogRoute<T>(
      builder: builder,
      color: context.colors.background,
    );
  }
  return MaterialPageRoute<T>(
    fullscreenDialog: true,
    builder: (ctx) => KuteFormColumn(child: builder(ctx)),
  );
}

/// A page's bar drawn IN PLACE on EXPANDED (round three: a split screen's
/// form half, kute_split_screen.dart): [child] over the panel's foot
/// ([KuteDialogFoot]), which draws the primary button (or the trade row)
/// of the bar contexts bound to [child]'s route, under the form, the way
/// a panel draws its own. Inside it a sheet draws no handle and the room
/// a surface kept for the floating bar is dropped ([KuteDialogScope]);
/// while its route is on top the floating bar leaves its contexts alone
/// ([kuteInPlaceRoutes], kute_shell_bar.dart), so the button is never
/// detached at the bottom middle of the window. Off EXPANDED it is
/// [child] as it was.
class KuteInPlaceBar extends StatefulWidget {
  const KuteInPlaceBar({super.key, required this.child});

  final Widget child;

  @override
  State<KuteInPlaceBar> createState() => _KuteInPlaceBarState();
}

class _KuteInPlaceBarState extends State<KuteInPlaceBar> {
  final ValueNotifier<int> _closeMarks = ValueNotifier<int>(0);
  final _KuteInPlaceFootMarks _footMarks = _KuteInPlaceFootMarks();
  Route<dynamic>? _route;
  bool _registered = false;

  void _register(Route<dynamic>? route, bool on) {
    final next = on ? route : null;
    if (identical(next, _registered ? _route : null)) return;
    final old = _registered ? _route : null;
    _route = route;
    _registered = next != null;
    // After the frame: the floating bar listens and rebuilds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final set = {...kuteInPlaceRoutes.value};
      if (old != null) set.remove(old);
      if (next != null) set.add(next);
      kuteInPlaceRoutes.value = set;
    });
  }

  @override
  void dispose() {
    _register(_route, false);
    _footMarks.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    final expanded = kuteWindowIsExpanded(context);
    _register(route, expanded);
    if (!expanded) return widget.child;
    return KuteDialogScope(
      route: route,
      closeMarks: _closeMarks,
      child: _KuteInPlaceFootHost(
        marks: _footMarks,
        child: Column(
          children: [
            Expanded(child: widget.child),
            // Built after the form: a form that draws the foot itself
            // ([KuteInPlaceFoot]) has counted itself by now.
            ListenableBuilder(
              listenable: _footMarks,
              builder: (context, _) => _footMarks.count > 0
                  ? const SizedBox(width: double.infinity)
                  : KuteDialogFoot(route: route),
            ),
          ],
        ),
      ),
    );
  }
}

/// How many [KuteInPlaceFoot]s a [KuteInPlaceBar]'s form draws now.
class _KuteInPlaceFootMarks extends ChangeNotifier {
  int count = 0;

  /// [count] moves at once (a sibling built later in this frame reads
  /// it); listeners hear of it after the frame (no rebuild mid-build).
  void bump(int by) {
    count += by;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_disposed) return;
      notifyListeners();
    });
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class _KuteInPlaceFootHost extends InheritedWidget {
  const _KuteInPlaceFootHost({required this.marks, required super.child});

  final _KuteInPlaceFootMarks marks;

  @override
  bool updateShouldNotify(_KuteInPlaceFootHost old) => old.marks != marks;
}

/// A FORM'S PRIMARY UNDER ITS FIELD (the laptop browser's password pages,
/// kute_pin_scaffold.dart): inside a [KuteInPlaceBar] the in-place foot
/// ([KuteDialogFoot]: the primary of the bar contexts bound to the form's
/// route) is drawn HERE, [width] wide, instead of at the foot of the
/// form's half; the [KuteInPlaceBar] draws none while this is mounted.
/// Outside one (a phone, MEDIUM: the floating bar draws the primary) it
/// draws nothing.
class KuteInPlaceFoot extends StatefulWidget {
  const KuteInPlaceFoot({super.key, required this.width});

  final double width;

  @override
  State<KuteInPlaceFoot> createState() => _KuteInPlaceFootState();
}

class _KuteInPlaceFootState extends State<KuteInPlaceFoot> {
  _KuteInPlaceFootMarks? _marks;

  void _set(_KuteInPlaceFootMarks? next) {
    if (identical(next, _marks)) return;
    _marks?.bump(-1);
    _marks = next;
    next?.bump(1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _set(context
        .dependOnInheritedWidgetOfExactType<_KuteInPlaceFootHost>()
        ?.marks);
  }

  @override
  void dispose() {
    final old = _marks;
    _marks = null;
    if (old != null && !old._disposed) old.bump(-1);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_marks == null) return const SizedBox.shrink();
    return KuteDialogFoot(
      route: KuteDialogScope.peek(context)?.route,
      width: widget.width,
      padding: EdgeInsets.zero,
    );
  }
}
