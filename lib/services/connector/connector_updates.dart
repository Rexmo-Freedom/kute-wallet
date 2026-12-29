import 'dart:async';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/balance_provider.dart';
import 'package:kute/providers/hyperliquid_account_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/portfolio_performance_provider.dart';
import 'package:kute/providers/transactions_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/secure_storage.dart';
import 'package:kute/services/wallet_identity_service.dart';

/// Only a monthly opt-in on this device can restart after unlock. Short-lived
/// approvals last for this session and never start from a server grant alone.
final connectorUpdatesProvider =
    StateNotifierProvider<ConnectorUpdates, Set<String>>((ref) {
  final updates = ConnectorUpdates(ref.container);
  ref.listen(sessionUnlockedProvider, (_, __) => updates.resetSession());
  ref.listen(sessionAuthProvider, (_, __) => updates.resetSession());
  ref.listen(
      settingsProvider.select((s) => (s.activeWalletId, s.balanceVisible)),
      (_, __) => updates.resetSession());
  ref.listen(viewedWalletIdProvider, (_, __) => updates.resetSession());
  ref.listen(appVisibleProvider, (_, next) => updates.setForeground(next));
  updates.setForeground(true);
  return updates;
});

class _Live {
  _Live(this.client, this.scope, this.until, this.remembered);
  final String client, scope;
  final DateTime until;
  final bool remembered;
  ProviderSubscription<bool>? venueReads;
  final _sources = <ProviderBase<Object?>, ProviderSubscription<Object?>>{};
  String? lastSent;
  DateTime? verifiedUntil;

  // Observe only sources already read by the wallet. In particular, adding
  // a listener should never initiate a new venue connection.
  void watchChanges(ProviderContainer c, void Function() changed) {
    if (!remembered) return;
    final permissions = scope.split(' ');
    for (final source in <ProviderBase<Object?>>[
      oneBalanceProvider,
      if (permissions.contains('bitcoin:read') ||
          permissions.contains('history:read'))
        walletBalanceCacheProvider,
      if (permissions.contains('activity:read') ||
          permissions.contains('history:read'))
        walletTransactionCacheProvider,
      if (permissions.contains('positions:read')) ...[
        hyperliquidAccountProvider,
        polymarketTradingProvider,
      ],
      if (permissions.contains('history:read'))
        for (final venue in PortfolioPerformanceVenue.values)
          portfolioPerformanceDisplayProvider(
              PortfolioPerformanceRequest(venue: venue)),
    ]) {
      if (c.exists(source)) {
        _sources.putIfAbsent(
            source, () => c.listen(source, (_, __) => changed()));
      }
    }
  }

  void pause() {
    for (final subscription in _sources.values) {
      subscription.close();
    }
    _sources.clear();
    lastSent = null;
    verifiedUntil = null;
    venueReads?.close();
    venueReads = null;
  }
}

/// Device-only consent receipts. Persist just opaque fingerprints and the
/// original deadline. Never persist snapshots, wallet identifiers or tokens.
class _Receipts {
  static String _digest(List<String> fields) =>
      sha256.convert(utf8.encode(jsonEncode(fields))).toString();

  static String key(String owner) => 'kute.connector.live.${_digest([
            ConnectorApi.publicEndpoint.toString(),
            owner
          ])}';

  static String id(String grant) => _digest([grant]);

  static String proof(
          String identity, String grant, String client, String scope) =>
      _digest([identity, grant, client, scope]);

  static Future<Map<String, dynamic>> read(String key) async {
    final raw = await secureStorage.read(key: key);
    if (raw == null) return {};
    final result = jsonDecode(raw) as Map<String, dynamic>;
    final now = DateTime.now().millisecondsSinceEpoch;
    result.removeWhere((_, row) =>
        row is! Map ||
        row['proof'] is! String ||
        row['until'] is! int ||
        row['until'] <= now);
    return result;
  }

  // Order edits across rapid start/stop and container replacement.
  static Future<void>? pending;
  static Future<void> edit(String key, String grant,
      {String? proof, DateTime? until}) {
    final operation = (pending ?? Future<void>.value()).then((_) async {
      final rows = await read(key);
      if (proof != null && until != null) {
        rows[id(grant)] = {
          'proof': proof,
          'until': until.millisecondsSinceEpoch
        };
      } else {
        rows.remove(id(grant));
      }
      if (rows.isEmpty) {
        await secureStorage.delete(key: key);
      } else {
        await secureStorage.write(key: key, value: jsonEncode(rows));
      }
    }).catchError((Object _) {
      // No plaintext fallback. Without a local receipt we cannot auto-resume.
    });
    pending = operation;
    return operation.whenComplete(() {
      if (identical(pending, operation)) pending = null;
    });
  }
}

class ConnectorUpdates extends StateNotifier<Set<String>> {
  ConnectorUpdates(this._container) : super(const {});
  final ProviderContainer _container;
  final _live = <String, _Live>{};
  Timer? _timer, _changes, _activation;
  String? _owner, _identity;
  int _epoch = 0;
  Completer<void>? _publishing;
  bool get _busy => _publishing != null;
  Timer? _nextWait;
  bool _waiting = false;
  int _waitFailures = 0, _cursor = 0;
  bool _rerun = false;

  bool _eligible(String owner) =>
      connectorOwner(_container, requireVisible: true) == owner &&
      (_container.read(viewedWalletIdProvider) ?? owner) == owner;

  Future<void> start(ProviderContainer c, String owner, String id,
      String client, String scope, DateTime until,
      {bool remember = false}) async {
    final identity = WalletIdentityService.pubkey;
    final permissions = parsePermissions(scope);
    final now = DateTime.now();
    if (!identical(c, _container) ||
        identity == null ||
        identity.isEmpty ||
        permissions == null ||
        !_eligible(owner) ||
        !until.isAfter(now)) {
      return;
    }
    if (_owner != owner || _identity != identity) stopAll();
    _owner = owner;
    _identity = identity;
    final monthly = remember &&
        permissions.every((s) => s.endsWith(':read')) &&
        until.isAfter(now.add(const Duration(days: 29))) &&
        !until.isAfter(now.add(const Duration(days: 30)));
    final persisted = monthly || _live[id]?.remembered == true;
    _live[id]?.pause();
    _live[id] = _Live(client, scope, until, persisted);
    state = _live.keys.toSet();
    setForeground(true, resume: false);
    if (monthly) {
      await _Receipts.edit(_Receipts.key(owner), id,
          proof: _Receipts.proof(identity, id, client, scope), until: until);
    }
  }

  void setForeground(bool visible, {bool resume = true}) {
    _epoch++;
    _nextWait?.cancel();
    _nextWait = null;
    _activation?.cancel();
    _activation = null;
    _changes?.cancel();
    _changes = null;
    _timer?.cancel();
    _timer = null;
    _rerun = false;
    for (final grant in _live.values) {
      grant.pause();
    }
    if (!visible) return;
    if (_live.isNotEmpty) {
      _schedule();
      if (connectorEnabled && _live.keys.any(_grantId.hasMatch)) {
        _checkActivation();
      }
      for (final grant in _live.values) {
        grant.watchChanges(_container, _changed);
      }
    }
    if (resume && connectorEnabled && ConnectorApi.publicEndpoint != null) {
      final epoch = _epoch;
      scheduleMicrotask(() {
        if (mounted && _epoch == epoch) unawaited(_publish(resume: true));
      });
    }
  }

  // Throttle a burst to one fresh read per five seconds. Keep the 30s
  // heartbeat independent so busy markets never starve another grant.
  void _changed() {
    _changes ??= Timer(const Duration(seconds: 5), () {
      _changes = null;
      if (_busy) {
        _changed();
      } else {
        unawaited(_publish(changesOnly: true));
      }
    });
  }

  void _schedule() {
    _timer ??= Timer.periodic(
        const Duration(seconds: 30), (_) => unawaited(_publish()));
  }

  // OAuth token exchange may finish after the approval sheet closes. Recheck
  // twice independently of that sheet, then leave retries to the heartbeat.
  void _checkActivation({bool retry = false}) {
    _activation = Timer(Duration(seconds: retry ? 7 : 3), () {
      _activation = null;
      final pending = _live.keys
          .where((id) => _grantId.hasMatch(id) && !_canWait(id))
          .toSet();
      if (pending.isEmpty) return;
      if (!retry) _checkActivation(retry: true);
      unawaited(_publish(requested: pending));
    });
  }

  /// Observe the authenticated connection list. Only locally enabled grants
  /// which completed pairing can wake the wallet. A signal always triggers a
  /// second, fresh permissions check before publishing any wallet figures.
  void observeConnections(Iterable<Map> rows) {
    final byId = {for (final row in rows) row['id']: row};
    for (final entry in _live.entries) {
      final row = byId[entry.key];
      final local = entry.value;
      local.verifiedUntil = row != null &&
              row['pending'] == false &&
              row['scope'] == local.scope &&
              row['client'] == local.client &&
              row['expiresAt'] is String
          ? DateTime.tryParse(row['expiresAt'] as String)
          : null;
    }
    _scheduleWait();
  }

  static final _grantId =
      RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$');

  bool _canWait(String id) {
    final grant = _live[id];
    final now = DateTime.now();
    return grant != null &&
        grant.until.isAfter(now) &&
        grant.verifiedUntil?.isAfter(now) == true &&
        _grantId.hasMatch(id);
  }

  void _scheduleWait([Duration delay = Duration.zero]) {
    final owner = _owner;
    if (!mounted ||
        !connectorEnabled ||
        _waiting ||
        _nextWait != null ||
        owner == null ||
        !_eligible(owner) ||
        !_live.keys.any(_canWait)) {
      return;
    }
    _nextWait = Timer(delay, () {
      _nextWait = null;
      unawaited(_waitRefresh());
    });
  }

  Future<void> _waitRefresh() async {
    final epoch = _epoch;
    final owner = _owner;
    if (owner == null || _waiting) return;
    final active = _live.keys.where(_canWait).toList();
    if (active.isEmpty) return;
    // Rotate through any excess grants without parallel long polls.
    final ids = <String>{};
    while (ids.length < active.length && ids.length < 16) {
      ids.add(active[_cursor++ % active.length]);
    }
    bool current() =>
        mounted &&
        epoch == _epoch &&
        _owner == owner &&
        _identity == WalletIdentityService.pubkey &&
        _eligible(owner);
    if (!current()) return;
    _waiting = true;
    final elapsed = Stopwatch()..start();
    var delay = const Duration(seconds: 7);
    try {
      final signals = await ConnectorApi(() => current() && ids.every(_canWait))
          .waitRefresh(ids);
      if (!current()) return;
      _waitFailures = 0;
      if (signals.isNotEmpty) {
        // The heartbeat may be in flight. Coalesce only grant IDs, never
        // snapshots, and recalculate at the point of publication.
        while (current() && _busy) {
          await _publishing!.future;
        }
        if (!current()) return;
        signals.removeWhere((id) => !_canWait(id));
        if (signals.isNotEmpty) await _publish(requested: signals);
        delay = const Duration(seconds: 1);
      } else if (elapsed.elapsed >= const Duration(seconds: 7)) {
        delay = const Duration(milliseconds: 250);
      }
    } catch (_) {
      if (current()) {
        delay = Duration(seconds: 7 << _waitFailures);
        if (_waitFailures < 3) _waitFailures++;
      }
    } finally {
      _waiting = false;
      if (mounted) _scheduleWait(delay);
    }
  }

  Future<void> stop(String id) {
    final owner = _owner ?? connectorOwner(_container);
    _epoch++;
    final previous = _live.remove(id);
    previous?.pause();
    if (_live.isEmpty) {
      stopAll();
    } else {
      state = _live.keys.toSet();
    }
    if (owner == null || previous?.remembered == false) return Future.value();
    return _Receipts.edit(_Receipts.key(owner), id);
  }

  void resetSession() {
    stopAll();
    setForeground(true);
  }

  void stopAll() {
    setForeground(false);
    _live.clear();
    _owner = null;
    _identity = null;
    if (state.isNotEmpty) state = const {};
  }

  Future<void> _publish(
      {bool resume = false,
      bool changesOnly = false,
      Set<String>? requested}) async {
    if (_busy) {
      if (resume) _rerun = true;
      return;
    }
    final c = _container;
    final owner = connectorOwner(c, requireVisible: true);
    if (owner == null || !_eligible(owner)) return;
    final epoch = _epoch;
    bool current() =>
        mounted &&
        epoch == _epoch &&
        (_identity == null || _identity == WalletIdentityService.pubkey) &&
        _eligible(owner);
    if (!current()) {
      stopAll();
      return;
    }
    final remembered = _live.values.any((g) => g.remembered);
    // Session-only grants keep their existing 30s cadence across backgrounding.
    if (resume && _live.isNotEmpty && !remembered) return;
    _publishing = Completer<void>();
    try {
      final receipts = <String, dynamic>{};
      if (remembered || _live.isEmpty) {
        await _Receipts.pending;
        if (!current()) return;
        receipts.addAll(await _Receipts.read(_Receipts.key(owner)));
        if (!current()) return;
      }
      if (_live.isEmpty && receipts.isEmpty) {
        _timer?.cancel();
        _timer = null;
        return;
      }
      _schedule(); // Transient startup and session failures retry next tick.
      final result = await ConnectorApi(current).connections();
      if (!current()) return;
      final identity = WalletIdentityService.pubkey;
      if (identity == null || identity.isEmpty) return;
      final grants = {
        for (final row in (result['connections'] as List).cast<Map>())
          row['id']: row
      };
      for (final row in grants.values) {
        final id = row['id'], client = row['client'], scope = row['scope'];
        if (id is! String ||
            client is! String ||
            scope is! String ||
            _live.containsKey(id) ||
            row['pending'] != false ||
            parsePermissions(scope)?.every((s) => s.endsWith(':read')) !=
                true) {
          continue;
        }
        final receipt = receipts[_Receipts.id(id)];
        if (receipt == null ||
            receipt['proof'] != _Receipts.proof(identity, id, client, scope)) {
          continue;
        }
        _owner = owner;
        _identity = identity;
        _live[id] = _Live(client, scope,
            DateTime.fromMillisecondsSinceEpoch(receipt['until'] as int), true);
      }
      if (_live.isEmpty) {
        if (grants.values.every((g) => g['pending'] != true)) stopAll();
        return;
      }
      if (state.length != _live.length) state = _live.keys.toSet();
      observeConnections(grants.values);
      for (final entry in _live.entries.toList()) {
        if (!current()) return;
        final id = entry.key;
        final local = entry.value;
        if (requested != null && !requested.contains(id)) continue;
        if (changesOnly && !local.remembered) continue;
        final row = grants[id];
        final until = DateTime.tryParse(row?['expiresAt'] as String? ?? '');
        if (row == null ||
            row['client'] != local.client ||
            row['scope'] != local.scope ||
            until == null ||
            !until.isAfter(DateTime.now()) ||
            !local.until.isAfter(DateTime.now()) ||
            (local.remembered &&
                receipts[_Receipts.id(id)]?['proof'] !=
                    _Receipts.proof(identity, id, local.client, local.scope))) {
          await stop(id);
          continue;
        }
        if (row['pending'] != false) continue;
        local.venueReads ??= c
            .listen(connectorVenueReadsProvider((owner, local.scope)),
                (previous, next) {
          if (previous == true &&
              !next &&
              local.remembered &&
              mounted &&
              identical(_live[id], local)) {
            _changed();
          }
        });
        local.watchChanges(c, _changed);
        if (local.venueReads!.read()) continue;
        final snapshot = currentDollars(c, owner, scope: local.scope);
        if (snapshot == null) continue;
        final fingerprint = local.remembered
            ? sha256
                .convert(utf8
                    .encode(jsonEncode([snapshot.figures, snapshot.sections])))
                .toString()
            : null;
        if (changesOnly && local.lastSent == fingerprint) continue;
        bool active() =>
            current() &&
            identical(_live[id], local) &&
            until.isAfter(DateTime.now()) &&
            local.until.isAfter(DateTime.now());
        if (active()) {
          await ConnectorApi(active).refresh(id, snapshot);
          if (active()) local.lastSent = fingerprint;
        }
      }
    } catch (_) {
      // No queued snapshots. A transient failure leaves the last shared
      // figures to expire; the next tick starts by checking grants again.
    } finally {
      _publishing!.complete();
      _publishing = null;
      if (mounted && _rerun) {
        _rerun = false;
        unawaited(_publish(resume: true));
      }
    }
  }

  @override
  void dispose() {
    _epoch++;
    _nextWait?.cancel();
    _nextWait = null;
    _activation?.cancel();
    _changes?.cancel();
    _timer?.cancel();
    for (final grant in _live.values) {
      grant.pause();
    }
    _live.clear();
    super.dispose();
  }
}
