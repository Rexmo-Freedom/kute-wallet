import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/notifications/firebase.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';

/// An opaque list of pending requests, for this unlocked wallet only. A
/// notification never carries a destination or proves a request still exists.
final connectorInboxProvider =
    StateNotifierProvider.autoDispose<ConnectorInbox, List<String>>((ref) {
  if (!connectorEnabled ||
      ConnectorApi.publicEndpoint == null ||
      !ref.watch(sessionUnlockedProvider) ||
      !ref.watch(appVisibleProvider)) {
    return ConnectorInbox();
  }
  ref.watch(sessionAuthProvider);
  ref.watch(settingsProvider.select((value) => value.activeWalletId));
  final viewed = ref.watch(viewedWalletIdProvider);
  final container = ref.container;
  final owner = connectorOwner(container);
  if (owner == null || (viewed != null && viewed != owner)) {
    return ConnectorInbox();
  }
  var disposed = false;
  ref.onDispose(() => disposed = true);
  final api = ConnectorApi(() =>
      !disposed &&
      connectorOwner(container) == owner &&
      (container.read(viewedWalletIdProvider) ?? owner) == owner);
  final inbox = ConnectorInbox(api.inbox);
  FirebaseService.inboxWake.addListener(inbox.wake);
  ref.onDispose(() => FirebaseService.inboxWake.removeListener(inbox.wake));
  return inbox;
});

typedef InboxRead = Future<Map<String, dynamic>> Function(List<String>? known);

class ConnectorInbox extends StateNotifier<List<String>> {
  ConnectorInbox([this._read]) : super(const []) {
    if (_read != null) _schedule(Duration.zero);
  }

  final InboxRead? _read;
  Timer? _timer, _expiry;
  int _generation = 0, _failures = 0;
  bool _refresh = true;
  final _until = <String, DateTime>{};

  void _schedule(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, _check);
  }

  void wake() {
    if (!mounted || _read == null) return;
    _refresh = true;
    _failures = 0;
    // An online event can supersede an old wait. Ignore its late result.
    _generation++;
    _schedule(const Duration(milliseconds: 180));
  }

  void _prune() {
    _expiry?.cancel();
    final now = DateTime.now();
    _until.removeWhere((_, v) => !v.isAfter(now));
    final ids = _until.keys.toList(growable: false);
    if (state.join(',') != ids.join(',')) state = ids;
    if (_until.isNotEmpty) {
      final end = _until.values.reduce((a, b) => a.isBefore(b) ? a : b);
      _expiry = Timer(end.difference(now), _prune);
    }
  }

  Future<void> _check() async {
    final version = ++_generation;
    try {
      final data = await _read!(_refresh ? null : state);
      if (!mounted || version != _generation) return;
      final active = data['active'] == true;
      final fresh = <String, DateTime>{};
      for (final item in (data['items'] as List).whereType<Map>()) {
        final id = item['id'], end = item['until'];
        if (id is! String || id.isEmpty || end is! String) continue;
        final expires = DateTime.tryParse(end);
        if (active && expires != null) fresh[id] = expires;
      }
      _failures = 0;
      _refresh = !active;
      _until
        ..clear()
        ..addAll(fresh);
      _prune();
      _schedule(active
          ? const Duration(milliseconds: 300)
          : const Duration(seconds: 45));
    } catch (_) {
      if (!mounted || version != _generation) return;
      _refresh = true;
      // Keep local expiry running through an outage. Never persist responses.
      if (_failures < 5) _failures++;
      _schedule(Duration(seconds: 1 << _failures));
    }
  }

  @override
  void dispose() {
    _generation++;
    _timer?.cancel();
    _expiry?.cancel();
    _until.clear();
    super.dispose();
  }
}
