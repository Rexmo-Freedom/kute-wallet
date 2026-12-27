import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/wallet_identity_service.dart';

/// Live sharing is a local, opt-in action for one unlocked session. Never
/// restore it from an assistant grant after a lock or on a second device.
final connectorUpdatesProvider =
    StateNotifierProvider<ConnectorUpdates, Set<String>>((ref) {
  final updates = ConnectorUpdates();
  ref.listen(sessionUnlockedProvider, (_, next) {
    if (!next) updates.stopAll();
  });
  ref.listen(sessionAuthProvider, (prev, next) {
    if (prev != next) updates.stopAll();
  });
  ref.listen(
      settingsProvider.select((s) => (s.activeWalletId, s.balanceVisible)),
      (_, __) => updates.stopAll());
  ref.listen(viewedWalletIdProvider, (_, __) => updates.stopAll());
  ref.listen(appVisibleProvider, (_, next) {
    updates.setForeground(next);
  });
  return updates;
});

class _Live {
  _Live(this.client, this.scope, this.until);
  final String client, scope;
  final DateTime until;
  ProviderSubscription<bool>? venueReads;
  void pause() {
    venueReads?.close();
    venueReads = null;
  }
}

class ConnectorUpdates extends StateNotifier<Set<String>> {
  ConnectorUpdates() : super(const {});
  final _live = <String, _Live>{};
  Timer? _timer;
  ProviderContainer? _container;
  String? _owner, _identity;
  int _epoch = 0;
  bool _busy = false;

  void start(ProviderContainer c, String owner, String id, String client,
      String scope, DateTime until) {
    final identity = WalletIdentityService.pubkey;
    if (identity == null ||
        identity.isEmpty ||
        parsePermissions(scope) == null ||
        connectorOwner(c, requireVisible: true) != owner ||
        !until.isAfter(DateTime.now())) {
      return;
    }
    if (_owner != owner || _identity != identity) stopAll();
    _owner = owner;
    _identity = identity;
    _container = c;
    _live[id]?.pause();
    _live[id] = _Live(client, scope, until);
    state = _live.keys.toSet();
    setForeground(true);
  }

  void setForeground(bool visible) {
    _epoch++;
    _timer?.cancel();
    _timer = null;
    for (final grant in _live.values) {
      grant.pause();
    }
    if (visible && _live.isNotEmpty) {
      _timer = Timer.periodic(
          const Duration(seconds: 30), (_) => unawaited(_publish()));
    }
  }

  void stop(String id) {
    final previous = _live.remove(id);
    if (previous == null) return;
    previous.pause();
    if (_live.isEmpty) {
      stopAll();
      return;
    }
    state = _live.keys.toSet();
  }

  void stopAll() {
    setForeground(false);
    _live.clear();
    _owner = null;
    _identity = null;
    _container = null;
    if (state.isNotEmpty) state = const {};
  }

  Future<void> _publish() async {
    final c = _container;
    final owner = _owner;
    final epoch = _epoch;
    if (c == null || owner == null || _busy) return;
    bool current() =>
        mounted &&
        epoch == _epoch &&
        _identity == WalletIdentityService.pubkey &&
        connectorOwner(c, requireVisible: true) == owner;
    if (!current()) {
      stopAll();
      return;
    }
    for (final entry in _live.entries.toList()) {
      if (!entry.value.until.isAfter(DateTime.now())) stop(entry.key);
    }
    if (_live.isEmpty) return;
    _busy = true;
    try {
      final result = await ConnectorApi(current).connections();
      if (!current()) return;
      final grants = {
        for (final row in (result['connections'] as List).cast<Map>())
          row['id']: row
      };
      for (final entry in _live.entries.toList()) {
        if (!current()) return;
        final id = entry.key;
        final local = entry.value;
        final row = grants[id];
        final until = DateTime.tryParse(row?['expiresAt'] as String? ?? '');
        if (row == null ||
            row['client'] != local.client ||
            row['scope'] != local.scope ||
            until == null ||
            !until.isAfter(DateTime.now())) {
          stop(id);
          continue;
        }
        if (row['pending'] == true) continue;
        local.venueReads ??= c.listen(
            connectorVenueReadsProvider((owner, local.scope)), (_, __) {});
        if (local.venueReads!.read()) continue;
        final snapshot = currentDollars(c, owner, scope: local.scope);
        if (snapshot == null) continue;
        // The request may re-authenticate. Re-check this individual
        // approval, foreground state and expiry immediately before sending.
        bool active() =>
            current() &&
            identical(_live[id], local) &&
            until.isAfter(DateTime.now()) &&
            local.until.isAfter(DateTime.now());
        if (active()) await ConnectorApi(active).refresh(id, snapshot);
      }
    } catch (_) {
      // No queued snapshots. A transient failure leaves the last shared
      // figures to expire; the next tick starts by checking grants again.
    } finally {
      _busy = false;
    }
  }

  @override
  void dispose() {
    _epoch++;
    _timer?.cancel();
    for (final grant in _live.values) {
      grant.pause();
    }
    _live.clear();
    _container = null;
    super.dispose();
  }
}
