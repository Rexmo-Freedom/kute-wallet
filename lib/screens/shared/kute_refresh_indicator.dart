// lib/screens/shared/kute_refresh_indicator.dart
//
// PULL-TO-REFRESH THAT A MOUSE AND A TRACKPAD CAN DO.
//
// Flutter's [RefreshIndicator] only starts from a drag (a finger on the
// list): a mouse wheel or a trackpad scrolls a list with pointer signals,
// which never overscroll, so on a laptop (the web app in a browser or
// installed) no page could be refreshed at all (founder, 7 December 2026:
// "on the downloaded apps, no pulldown to refresh or anything. we must fix
// this").
//
// [KuteRefreshIndicator] is the app's [RefreshIndicator], unchanged for a
// finger, that also refreshes when the wheel or the trackpad is scrolled
// UP while the list is already at its top: the same spinner, the same
// [KuteRefreshIndicator.onRefresh]. No new control on the page.
//
// How the wheel is read ([KuteWheelRefresh]): an upward scroll that moves
// no list under it means the list is at its top, and counts toward
// [kKuteWheelRefreshDistance]; a gesture (signals closer together than
// [kKuteWheelGestureGap]) in which any list moved never refreshes, so a
// trackpad's momentum arriving at the top from the middle of a list does
// nothing. One gesture refreshes once.

import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// How far the wheel or the trackpad is scrolled up, with the list at its
/// top, to refresh: about three notches of a mouse wheel, a firm swipe on
/// a trackpad.
const double kKuteWheelRefreshDistance = 240;

/// Wheel signals closer together than this are one gesture.
const Duration kKuteWheelGestureGap = Duration(milliseconds: 400);

/// The app's pull-to-refresh: [RefreshIndicator] for a finger, and the
/// wheel or trackpad scrolled up at the list's top ([KuteWheelRefresh]).
class KuteRefreshIndicator extends StatefulWidget {
  const KuteRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color,
    this.backgroundColor,
    this.edgeOffset = 0.0,
    this.notificationPredicate = defaultScrollNotificationPredicate,
  });

  final RefreshCallback onRefresh;
  final Widget child;
  final Color? color;
  final Color? backgroundColor;
  final double edgeOffset;

  /// Which scroll's drag pulls the spinner ([RefreshIndicator]'s own). The
  /// wheel does not ask it: it refreshes when nothing under it moved.
  final ScrollNotificationPredicate notificationPredicate;

  @override
  State<KuteRefreshIndicator> createState() => KuteRefreshIndicatorState();
}

class KuteRefreshIndicatorState extends State<KuteRefreshIndicator> {
  final _indicator = GlobalKey<RefreshIndicatorState>();

  /// Shows the spinner and refreshes, as a pull does. While a refresh is
  /// running it joins it.
  Future<void> show() =>
      _indicator.currentState?.show() ?? Future<void>.value();

  @override
  Widget build(BuildContext context) => KuteWheelRefresh(
        onRefresh: show,
        child: RefreshIndicator(
          key: _indicator,
          onRefresh: widget.onRefresh,
          color: widget.color,
          backgroundColor: widget.backgroundColor,
          edgeOffset: widget.edgeOffset,
          notificationPredicate: widget.notificationPredicate,
          child: widget.child,
        ),
      );
}

/// Calls [onRefresh] when the wheel or the trackpad is scrolled up over
/// [child] by [kKuteWheelRefreshDistance] while no list in it moves (they
/// are at their top). For a column beside a list that has the indicator.
class KuteWheelRefresh extends StatefulWidget {
  const KuteWheelRefresh(
      {super.key, required this.onRefresh, required this.child});

  final VoidCallback onRefresh;
  final Widget child;

  @override
  State<KuteWheelRefresh> createState() => _KuteWheelRefreshState();
}

class _KuteWheelRefreshState extends State<KuteWheelRefresh> {
  /// How far this gesture has scrolled up with nothing moving.
  double _pulled = 0;

  /// This gesture moved a list, scrolled down, or already refreshed: it
  /// does nothing more.
  bool _spent = false;

  /// A list moved since the signal in hand.
  bool _moved = false;

  /// Ends the gesture [kKuteWheelGestureGap] after its last signal.
  Timer? _gestureEnd;

  @override
  void dispose() {
    _gestureEnd?.cancel();
    super.dispose();
  }

  void _onSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    _gestureEnd?.cancel();
    _gestureEnd = Timer(kKuteWheelGestureGap, () {
      _pulled = 0;
      _spent = false;
    });
    final delta = event.scrollDelta;
    // Sideways (a carousel under the pointer): not a pull.
    if (delta.dx.abs() > delta.dy.abs()) return;
    if (delta.dy >= 0) {
      if (delta.dy > 0) _spent = true;
      return;
    }
    if (_spent) return;
    // The list scrolls after every listener has seen the signal (the
    // pointer signal resolver), and tells of it at once: by the microtask
    // it has moved, or it is at its top.
    _moved = false;
    scheduleMicrotask(() {
      if (!mounted || _spent) return;
      if (_moved) {
        _spent = true;
        return;
      }
      _pulled -= delta.dy;
      if (_pulled >= kKuteWheelRefreshDistance) {
        _spent = true;
        widget.onRefresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) => Listener(
        // Anywhere over the child, its empty room too (an empty list).
        behavior: HitTestBehavior.translucent,
        onPointerSignal: _onSignal,
        child: NotificationListener<ScrollUpdateNotification>(
          onNotification: (_) {
            _moved = true;
            return false;
          },
          child: widget.child,
        ),
      );
}
