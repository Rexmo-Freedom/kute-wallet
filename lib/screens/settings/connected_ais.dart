import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb, mapEquals;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/notifications/firebase.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/theme/app_theme.dart';

/// The sheet has no transaction builder, venue client or signing action.
/// Notification payloads carry no fields to render.
class ConnectedAIs extends ConsumerStatefulWidget {
  const ConnectedAIs({super.key});
  static bool _visible = false;
  static Future<void> open(BuildContext context) async {
    if (_visible) return;
    _visible = true;
    try {
      await showModalBottomSheet<void>(
          context: context,
          useRootNavigator: true,
          useSafeArea: true,
          isScrollControlled: true,
          constraints: const BoxConstraints(maxWidth: 520),
          showDragHandle: true,
          builder: (_) => const ConnectedAIs());
    } finally {
      _visible = false;
    }
  }

  @override
  ConsumerState<ConnectedAIs> createState() => _ConnectedAIsState();
}

class _ConnectedAIsState extends ConsumerState<ConnectedAIs> {
  final _code = TextEditingController();
  late final ProviderContainer _container;
  late final String? _wallet;
  late final ConnectorApi _api;
  bool _busy = false;
  bool _notify = false;
  bool _canNotify = false;
  String? _message;
  List<Map<String, dynamic>> _grants = [];
  Map<String, dynamic>? _request;
  DollarsSnapshot? _snapshot;
  Timer? _clock;
  bool get _active =>
      mounted && _wallet != null && connectorOwner(_container) == _wallet;
  bool get _mobile => !kIsWeb && FirebaseService.pushAvailable;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _wallet = connectorOwner(_container);
    _api = ConnectorApi(() => _active);
    if (_wallet != null) {
      unawaited(_run(_reload));
    }
    FirebaseService.reviewSignal.addListener(_onReview);
    _clock = Timer.periodic(const Duration(seconds: 10), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    FirebaseService.reviewSignal.removeListener(_onReview);
    _code.dispose();
    super.dispose();
  }

  void _onReview() {
    if (!FirebaseService.reviewSignal.value ||
        !_active ||
        _busy ||
        _request != null) {
      return;
    }
    FirebaseService.reviewSignal.value = false;
    unawaited(_run(_reload));
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy || !_active) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await action();
    } catch (_) {
      _message =
          'Couldn’t contact Kute. Check the connection or request a new code.';
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _reload() async {
    final reply = await _api.connections();
    final rows = (reply['connections'] as List).cast<Map<String, dynamic>>();
    _canNotify = reply['notifications'] == true && _mobile;
    _grants = rows.map((row) {
      final copy = Map<String, dynamic>.of(row);
      if (!isDemoOrder(reply['demo']) ||
          row['scope'] != 'balances:read drafts:create') {
        copy.remove('review');
      }
      return copy;
    }).toList();
  }

  String get _pair => _code.text.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  Future<void> _inspect() async {
    if (!RegExp(r'^[A-Z2-7]{12}$').hasMatch(_pair)) {
      _message = 'Enter the 12 characters shown in your browser.';
      return;
    }
    final row = await _api.inspect(_pair);
    if (!const ['balances:read', 'balances:read drafts:create']
        .contains(row['scope'])) {
      _message = 'This permission is unavailable.';
      return;
    }
    _preview(row);
  }

  void _preview(Map<String, dynamic> row) {
    if (!_active) return;
    final snapshot = currentDollars(_container, _wallet!);
    if (snapshot == null) {
      _message =
          'Show balances and wait for Dollars to finish updating, then try again.';
      return;
    }
    setState(() {
      _snapshot = snapshot;
      _request = row;
      _notify = false;
      _message = null;
    });
  }

  void _clear() {
    _snapshot = null;
    _request = null;
    _notify = false;
    _code.clear();
  }

  Future<void> _share() async {
    final row = _request!;
    final snapshot = _snapshot!;
    final id = row['id'] as String;
    final updating = row.containsKey('expiresAt');
    final token = _notify ? await FirebaseService.reviewDeviceToken() : null;
    if (!_active) return;
    if (_notify && token == null) {
      _notify = false;
      _message = 'Notifications are unavailable. You can connect without them.';
      return;
    }
    final fresh = currentDollars(_container, _wallet!);
    if (fresh == null ||
        !mapEquals(fresh.figures, snapshot.figures) ||
        DateTime.now().difference(snapshot.at).inSeconds > 40) {
      _snapshot = fresh;
      if (fresh == null) _request = null;
      _message =
          'The balance changed or expired. Check the latest figures before sharing.';
      return;
    }
    if (updating) {
      await _api.refresh(id, snapshot);
    } else {
      await _api.approve(id, _pair, snapshot, token);
    }
    if (!_active) return;
    _clear();
    _message = updating
        ? 'Dollars updated.'
        : 'Approved. Return to your browser and select Continue.';
    await _reload();
  }

  Future<void> _notifyHere(String id) async {
    final token = await FirebaseService.reviewDeviceToken();
    if (token == null) {
      _message = 'Allow notifications in device settings first.';
      return;
    }
    await _api.device(id, token);
    _message = 'Demo notifications will arrive on this device.';
  }

  bool _live(Object? at) =>
      at is String && (DateTime.tryParse(at)?.isAfter(DateTime.now()) ?? false);
  String _time(Object? at) =>
      TimeOfDay.fromDateTime(DateTime.parse(at as String).toLocal())
          .format(context);
  String _amount(int cents) => '\$${(cents / 100).toStringAsFixed(2)}';
  Widget _value(String title, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        Expanded(child: Text(title)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600))
      ]));
  Widget _primary(String label, Future<void> Function() fn) => Padding(
      padding: const EdgeInsets.only(top: 16),
      child: FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: context.ctaFill,
              foregroundColor: context.ctaOnColor,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14))),
          onPressed: _busy ? null : () => _run(fn),
          child: Text(label)));

  List<Widget> _consent(Map<String, dynamic> row, DollarsSnapshot snapshot) {
    final updating = row.containsKey('expiresAt');
    final demo = row['scope'] == 'balances:read drafts:create';
    return [
      Text(updating ? 'Update ${row['client']}?' : 'Connect ${row['client']}?',
          style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 10),
      Text(updating
          ? 'Replace the saved figures. Access still ends at ${_time(row['expiresAt'])}.'
          : 'Only approve a request you started. This app can read the figures below for 15 minutes. It can keep a copy.'),
      const SizedBox(height: 16),
      _value('Dollars', _amount(snapshot.total)),
      _value('Available', _amount(snapshot.available)),
      _value('Invested', _amount(snapshot.invested)),
      _value('Pending', _amount(snapshot.pending)),
      const SizedBox(height: 12),
      const Text(
          'You choose when to update these figures. Wallet keys and transaction history stay private.'),
      if (demo && !updating) ...[
        const SizedBox(height: 10),
        const Text(
            'Also allow one simulated order for review. It can’t move money.'),
        if (row['notifications'] == true && _mobile)
          SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Notify this device'),
              value: _notify,
              onChanged:
                  _busy ? null : (value) => setState(() => _notify = value)),
      ],
      _primary(
          updating
              ? 'Share updated figures'
              : demo
                  ? 'Share and allow demo'
                  : 'Share Dollars',
          _share),
      TextButton(
          onPressed: _busy ? null : () => setState(_clear),
          child: const Text('Cancel')),
    ];
  }

  List<Widget> _connection(Map<String, dynamic> g) {
    final id = g['id'] as String;
    final draft = g['review'] is String && _live(g['reviewUntil']);
    return [
      const Divider(height: 32),
      Text(g['client'] as String,
          style: Theme.of(context).textTheme.titleMedium),
      if (g['pending'] == true)
        Text(
            'Continue in the browser by ${_time(g['expiresAt'])} to start 15 minutes of access.')
      else
        Text('Dollars · Expires ${_time(g['expiresAt'])}'),
      if (g['lastRead'] != null) Text('Last read ${_time(g['lastRead'])}'),
      if (draft) ...[
        const SizedBox(height: 14),
        const Text('Demo order · Hyperliquid spot',
            style: TextStyle(fontWeight: FontWeight.w600)),
        _value('Buy', '0.5 DEMO_MARKET'),
        _value('Limit price', '20.00 USDC'),
        _value('Total', '10.00 USDC'),
        Text(
            'Simulation only. No trade will be placed. Expires ${_time(g['reviewUntil'])}.'),
        TextButton(
            onPressed: _busy
                ? null
                : () => _run(() async {
                      await _api.dismiss(g['review'] as String);
                      await _reload();
                    }),
            child: const Text('Dismiss demo')),
      ] else if (g['scope'] == 'balances:read drafts:create' &&
          _canNotify &&
          g['reviewUntil'] == null)
        TextButton(
            onPressed: _busy ? null : () => _run(() => _notifyHere(id)),
            child: const Text('Notify this device for the demo')),
      Wrap(alignment: WrapAlignment.spaceBetween, children: [
        TextButton(
            onPressed: _busy ? null : () => _preview(g),
            child: const Text('Update figures')),
        TextButton(
            onPressed: _busy
                ? null
                : () => _run(() async {
                      await _api.disconnect(id);
                      await _reload();
                    }),
            child: Text('Disconnect',
                style: TextStyle(color: Theme.of(context).colorScheme.error))),
      ]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = ref.watch(sessionUnlockedProvider);
    final settings = ref.watch(settingsProvider);
    final visible = unlocked && settings.activeWalletId == _wallet && _active;
    final preview = _request;
    return SafeArea(
        child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
                24, 0, 24, 20 + MediaQuery.viewInsetsOf(context).bottom),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Expanded(
                        child: Text('Connected AIs',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w600))),
                    if (visible && preview == null)
                      IconButton(
                          tooltip: 'Refresh connections',
                          onPressed: _busy ? null : () => _run(_reload),
                          icon: const Icon(Icons.refresh_rounded))
                  ]),
                  if (_busy) const LinearProgressIndicator(minHeight: 2),
                  const SizedBox(height: 12),
                  if (!visible)
                    const Text(
                        'Unlock your spending wallet to manage connections.')
                  else if (preview != null && settings.balanceVisible)
                    ..._consent(preview, _snapshot!)
                  else if (preview != null)
                    const Text('Show balances to share your Dollars.')
                  else ...[
                    for (final g in _grants.where((g) => _live(g['expiresAt'])))
                      ..._connection(g),
                    if (_grants.isNotEmpty) const Divider(height: 28),
                    const Text(
                        'Enter the code from the browser where you started connecting to Kute.'),
                    const SizedBox(height: 14),
                    TextField(
                        controller: _code,
                        enabled: !_busy,
                        textCapitalization: TextCapitalization.characters,
                        autocorrect: false,
                        enableSuggestions: false,
                        maxLength: 16,
                        decoration: const InputDecoration(
                            labelText: 'Connection code',
                            counterText: '',
                            border: OutlineInputBorder()),
                        onSubmitted: (_) => _run(_inspect)),
                    _primary('Review access', _inspect),
                  ],
                  if (visible && _message != null)
                    Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Semantics(
                            liveRegion: true, child: Text(_message!))),
                ])));
  }
}
