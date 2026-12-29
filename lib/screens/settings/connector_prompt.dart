import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The lock screen learns only that a handoff is waiting.
final connectorPairPendingProvider = StateProvider<bool>((ref) => false);

/// The PIN and wallet routes can change in different frames. A startup
/// modal can also cover the wallet without changing GoRouter's location.
/// Recheck after the actual root route changes, even for pageless dialogs.
class ConnectorPrompt extends NavigatorObserver {
  ConnectorPrompt({
    required this.pending,
    required this.ready,
    required this.open,
  });

  final bool Function() pending;
  final bool Function() ready;
  final void Function(BuildContext) open;
  bool _queued = false;

  @override
  void didChangeTop(Route<dynamic> topRoute, Route<dynamic>? previousTopRoute) {
    schedule();
  }

  void schedule() {
    if (_queued || !pending()) return;
    _queued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _queued = false;
      final root = navigator;
      if (!pending() || root == null || !root.mounted || root.canPop()) return;
      if (ready()) open(root.context);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }
}
