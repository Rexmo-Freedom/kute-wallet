import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/notifications/firebase.dart';
import 'package:kute/platform/platform_caps.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/scanner/scanner_sheet.dart';
import 'package:kute/screens/settings/chatgpt_plan_sheet.dart';
import 'package:kute/screens/settings/connector_setup.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/connector_inbox.dart';
import 'package:kute/services/connector/connector_invite.dart';
import 'package:kute/services/connector/connector_updates.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/theme/app_theme.dart';

/// The sheet has no transaction builder, venue client or signing action.
/// Notification payloads carry no fields to render.
class ConnectedAIs extends ConsumerStatefulWidget {
  const ConnectedAIs({super.key, this.pair, this.review});
  final String? pair;
  final String? review;
  static final showing = ValueNotifier<bool>(false);
  static Future<void> open(BuildContext context,
      {String? pair, String? review}) async {
    if (showing.value) return;
    showing.value = true;
    try {
      await showModalBottomSheet<void>(
          context: context,
          useRootNavigator: true,
          useSafeArea: true,
          isScrollControlled: true,
          constraints: const BoxConstraints(maxWidth: 520),
          showDragHandle: true,
          builder: (_) => ConnectedAIs(pair: pair, review: review));
    } finally {
      showing.value = false;
      FirebaseService.inboxWake.value++;
      if (context.mounted) {
        ProviderScope.containerOf(context, listen: false)
            .invalidate(connectorInviteProvider);
      }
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
  bool _liveUpdates = false;
  int _duration = 900;
  Set<String> _permissions = {'balances:read'};
  String get _scope =>
      connectorPermissions.keys.where(_permissions.contains).join(' ');
  bool _canNotify = false;
  String? _message;
  List<Map<String, dynamic>> _grants = [];
  Map<String, dynamic>? _request;
  DollarsSnapshot? _snapshot;
  Timer? _clock;
  bool get _active =>
      mounted && _wallet != null && connectorOwner(_container) == _wallet;
  bool get _supportsPush => FirebaseService.inboxPushAvailable;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _wallet = connectorOwner(_container);
    _api = ConnectorApi(() => _active);
    if (_wallet != null) {
      final initial = widget.pair;
      if (initial != null && _validCode(initial)) {
        _code.text = initial;
        unawaited(_run(_inspect));
      } else if (widget.review != null) {
        unawaited(_run(_showReview));
      } else {
        unawaited(_run(_reload));
      }
    }
    FirebaseService.reviewSignal.addListener(_onReview);
    FirebaseService.inboxWake.addListener(_inboxChanged);
    _clock = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!mounted) return;
      setState(() {});
      // A paired browser can finish while this sheet remains open. The
      // web wallet also has an inbox when mobile push is unavailable.
      if (_active &&
          !_busy &&
          _request == null &&
          _code.text.isEmpty &&
          _grants.any((g) =>
              _live(g['expiresAt']) &&
              (g['pending'] == true ||
                  (!_live(g['viewUntil']) &&
                      parsePermissions(g['scope'])?.contains('views:send') ==
                          true) ||
                  (g['reviewUntil'] == null &&
                      parsePermissions(g['scope'])?.contains('drafts:create') ==
                          true)))) {
        unawaited(_run(_reload));
      }
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    FirebaseService.reviewSignal.removeListener(_onReview);
    FirebaseService.inboxWake.removeListener(_inboxChanged);
    _code.dispose();
    super.dispose();
  }

  void _inboxChanged() {
    if (_active && !_busy && _request == null && _code.text.isEmpty) {
      unawaited(_run(_reload));
    }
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

  Future<void> _showReview() async {
    const unavailable =
        'This review link is unavailable. Check your connected AIs for active simulations.';
    try {
      final id = (await _api.openReview(widget.review!))['review'];
      if (!_active) return;
      await _reload();
      final index = _grants.indexWhere((g) =>
          id is String &&
          g['review'] == id &&
          _live(g['reviewUntil']) &&
          _live(g['expiresAt']));
      if (index < 0) {
        _message = unavailable;
      } else if (index > 0) {
        final matching = _grants.removeAt(index);
        _grants.insert(0, matching);
      }
    } catch (_) {
      _message = unavailable;
    }
  }

  Future<void> _reload() async {
    final reply = await _api.connections();
    final rows = (reply['connections'] as List).cast<Map<String, dynamic>>();
    _canNotify = reply['notifications'] == true;
    _grants = rows.map((row) {
      final copy = Map<String, dynamic>.of(row);
      if (!isDemoOrder(reply['demo']) ||
          parsePermissions(row['scope'])?.contains('drafts:create') != true) {
        copy.remove('review');
      }
      return copy;
    }).toList();
    // Requests first even when several assistants are linked.
    bool pending(Map<String, dynamic> g) =>
        (g['viewId'] != null && _live(g['viewUntil'])) ||
        (g['review'] != null && _live(g['reviewUntil']));
    _grants = [..._grants.where(pending), ..._grants.where((g) => !pending(g))];
  }

  String get _pair => _code.text.replaceAll(RegExp(r'\s+'), '').toUpperCase();
  bool _validCode(String code) => RegExp(r'^[A-Z2-7]{12}$').hasMatch(code);
  Future<void> _scan() async {
    final raw = await showScannerSheet(context, photos: false);
    if (!_active || raw == null) return;
    if (!_validCode(raw)) {
      _message = 'Scan the connection code shown by Kute.';
      return;
    }
    _code.text = raw;
    await _inspect();
  }

  Future<void> _inspect() async {
    if (!_validCode(_pair)) {
      _message = 'Enter the 12 characters shown in your browser.';
      return;
    }
    final row = await _api.inspect(_pair);
    _preview(row);
  }

  void _preview(Map<String, dynamic> row) {
    if (!_active) return;
    final requested = parsePermissions(row['scope']);
    if (requested == null) {
      setState(() => _message = 'Kute can’t approve these permissions.');
      return;
    }
    final updating = row.containsKey('expiresAt');
    _permissions = updating ? requested : {'balances:read'};
    _duration = 900;
    _liveUpdates =
        updating && ref.read(connectorUpdatesProvider).contains(row['id']);
    final snapshot = currentDollars(_container, _wallet!, scope: _scope);
    if (snapshot == null) {
      setState(() => _message =
          'Show balances and wait for Dollars to finish updating, then try again.');
      return;
    }
    setState(() {
      _snapshot = snapshot;
      _request = row;
      _notify = false;
      _message = null;
    });
  }

  void _select(String key, bool on) {
    final selections = {..._permissions};
    if (on) {
      selections.add(key);
    } else {
      selections.remove(key);
    }
    final snapshot =
        currentDollars(_container, _wallet!, scope: selections.join(' '));
    if (snapshot == null) {
      setState(() =>
          _message = 'Wait for balances to finish updating and try again.');
      return;
    }
    setState(() {
      _permissions = selections;
      _snapshot = snapshot;
      _message = null;
      if (!selections.contains('drafts:create') &&
          !selections.contains('views:send')) {
        _notify = false;
      }
    });
  }

  void _clear() {
    _snapshot = null;
    _request = null;
    _notify = false;
    _permissions = {'balances:read'};
    _message = null;
    _liveUpdates = false;
    _duration = 900;
    _code.clear();
  }

  Future<void> _share() async {
    final row = _request!;
    final snapshot = _snapshot!;
    final id = row['id'] as String;
    final updating = row.containsKey('expiresAt');
    final token = _notify ? await FirebaseService.reviewDeviceToken() : null;
    if (!_active || !identical(snapshot, _snapshot)) return;
    if (_notify && token == null) {
      _notify = false;
      _message = 'Notifications are unavailable. You can connect without them.';
      return;
    }
    final fresh = currentDollars(_container, _wallet!, scope: _scope);
    if (fresh == null ||
        !fresh.sameFigures(snapshot) ||
        snapshot.at.isAfter(DateTime.now()) ||
        DateTime.now().difference(snapshot.at).inSeconds > 40) {
      _snapshot = fresh;
      if (fresh == null) _request = null;
      _message =
          'The balance changed or expired. Check the latest figures before sharing.';
      return;
    }
    final publisher = ref.read(connectorUpdatesProvider.notifier);
    final until = updating
        ? DateTime.parse(row['expiresAt'] as String)
        : DateTime.now().add(Duration(seconds: _duration));
    if (!until.isAfter(DateTime.now())) {
      _clear();
      _message = 'This connection expired. Start a new connection.';
      return;
    }
    final api = ConnectorApi(() =>
        _active &&
        connectorOwner(_container, requireVisible: true) == _wallet &&
        identical(_snapshot, snapshot) &&
        until.isAfter(DateTime.now()));
    if (updating) {
      publisher.stop(id);
      await api.refresh(id, snapshot);
    } else {
      await api.approve(id, _pair, snapshot, token, durationSeconds: _duration);
      FirebaseService.inboxWake.value++;
    }
    if (!_active) return;
    if (_liveUpdates) {
      publisher.start(
          _container, _wallet, id, row['client'] as String, _scope, until);
    }
    _clear();
    _message = updating
        ? 'Figures updated.'
        : 'Approved. Return to your browser and choose Continue after approving.';
    await _reload();
  }

  Future<void> _notifyHere(String id) async {
    final token = await FirebaseService.reviewDeviceToken();
    if (token == null) {
      _message = 'Allow notifications in device settings first.';
      return;
    }
    await _api.device(id, token);
    await _reload();
    _message = 'Notifications are enabled on this device.';
  }

  bool _live(Object? at) =>
      at is String && (DateTime.tryParse(at)?.isAfter(DateTime.now()) ?? false);
  String _time(Object? at) {
    final t = DateTime.parse(at as String).toLocal();
    final clock = TimeOfDay.fromDateTime(t).format(context);
    return DateUtils.isSameDay(t, DateTime.now())
        ? clock
        : '${MaterialLocalizations.of(context).formatShortDate(t)} · $clock';
  }

  String _amount(int cents) {
    final n = cents.abs();
    final sign = cents < 0 ? '-' : '';
    final units = n ~/ 100;
    final fraction = (n % 100).toString().padLeft(2, '0');
    return '$sign' r'$' '$units.$fraction';
  }

  Widget _value(String title, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        Expanded(child: Text(title)),
        Flexible(
            child: Text(value,
                textAlign: TextAlign.end,
                style: const TextStyle(fontWeight: FontWeight.w600)))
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

  String _durationLabel(int seconds) =>
      seconds == 86400 ? '24 hours' : '15 minutes';

  List<Widget> _consent(Map<String, dynamic> row, DollarsSnapshot snapshot) {
    final updating = row.containsKey('expiresAt');
    final demo = _permissions.contains('drafts:create');
    final requested = parsePermissions(row['scope'])!;
    final options = row['durationOptions'];
    return [
      Text(updating ? 'Update ${row['client']}?' : 'Connect ${row['client']}?',
          style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 10),
      Text(updating
          ? 'Replace the saved figures. Access still ends at ${_time(row['expiresAt'])}.'
          : 'Only approve a request you started. Kute keeps the latest figures for ${_durationLabel(_duration)} or until you disconnect. This app can keep a copy.'),
      if (!updating && options is List && options.contains(86400))
        Row(children: [
          const Expanded(child: Text('Access for')),
          DropdownButton<int>(
              value: _duration,
              items: [
                for (final v in [900, 86400])
                  DropdownMenuItem(value: v, child: Text(_durationLabel(v)))
              ],
              onChanged: _busy ? null : (v) => setState(() => _duration = v!))
        ]),
      const SizedBox(height: 16),
      _value('Dollars', _amount(snapshot.total)),
      _value('Available', _amount(snapshot.available)),
      _value('Invested', _amount(snapshot.invested)),
      _value('Pending', _amount(snapshot.pending)),
      Text('Captured ${_time(snapshot.at.toIso8601String())}',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 12),
      if (!updating)
        for (final key in connectorPermissions.keys)
          if (key != 'balances:read' && requested.contains(key))
            SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(connectorPermissions[key]!),
                subtitle: Text(_descriptions[key]!),
                value: _permissions.contains(key),
                onChanged: _busy ? null : (v) => _select(key, v)),
      if (updating)
        Text(_permissions.map((k) => connectorPermissions[k]!).join(' · ')),
      if (snapshot.sections.isNotEmpty) ..._summary(snapshot.sections),
      if ((demo || _permissions.contains('views:send')) &&
          !updating &&
          row['notifications'] == true &&
          _supportsPush)
        SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: const Text('Notify me on this device'),
            subtitle:
                const Text('Show a private alert when a request is ready.'),
            value: _notify,
            onChanged: _busy ? null : (v) => setState(() => _notify = v)),
      SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: const Text('Live updates'),
          subtitle: const Text(
              'Share new figures in these categories every 30 seconds while Kute is visible. Locking the wallet or hiding balances stops updates.'),
          value: _liveUpdates,
          onChanged: _busy ? null : (v) => setState(() => _liveUpdates = v)),
      const Text('Wallet keys and account addresses stay private.'),
      _primary(
          updating
              ? 'Share updated figures'
              : demo
                  ? 'Share and allow demo'
                  : _permissions.length > 1
                      ? 'Share selected data'
                      : 'Share Dollars',
          _share),
      TextButton(
          onPressed: _busy
              ? null
              : () async {
                  setState(_clear);
                  await _run(_reload);
                },
          child: const Text('Cancel')),
    ];
  }

  static const _descriptions = {
    'history:read':
        'Up to 90 observations each for Bitcoin, Dollars cash, Hyperliquid P&L and Polymarket P&L.',
    'positions:read':
        'Up to 50 open positions per venue, including market, direction, size, leverage or outcome, and value.',
    'markets:read': 'Public catalog only. No additional wallet data.',
    'bitcoin:read': 'Current Bitcoin balance in sats.',
    'activity:read':
        'Up to 30 Bitcoin and USDB transfers, with dates, amounts, directions and confirmation status.',
    'views:send':
        'Allow a page suggestion in your inbox. Only you can open it. No payments or orders.',
    'drafts:create':
        'Allow a fictional example in the Kute inbox. It can’t place a trade or move money.'
  };
  static const _labels = {
    'bitcoinSats': 'Bitcoin history',
    'dollarsCashCents': 'Dollars cash history',
    'hyperliquidPnlCents': 'Hyperliquid P&L',
    'polymarketPnlCents': 'Polymarket P&L',
    'hyperliquid': 'Hyperliquid positions',
    'polymarket': 'Polymarket positions',
    'activity': 'Recent activity'
  };

  String _row(String key, Map row) {
    if (key == 'activity') {
      final units = row['asset'] == 'BTC'
          ? '${row['amountBaseUnits']} sats'
          : '${((row['amountBaseUnits'] as int) / 1000000).toStringAsFixed(6)} USDB';
      return '${_time(row['at'])} · ${row['direction']} $units · ${row['confirmed'] == true ? 'confirmed' : 'pending'}';
    }
    if (key == 'hyperliquid' || key == 'polymarket') {
      final side = key == 'hyperliquid'
          ? '${row['side']} · ${row['leverage']}×'
          : row['outcome'];
      return '${row['market']} · $side · ${row['quantity']} · ${_amount(row['valueCents'] as int)}';
    }
    final value = key == 'bitcoinSats'
        ? '${row['value']} sats'
        : _amount(row['value'] as int);
    return '${_time(row['at'])} · $value';
  }

  Widget _series(String key, Object? rows) {
    final label = _labels[key]!;
    if (rows is! List || rows.isEmpty) {
      return _value(label, rows == null ? 'Unavailable' : 'None');
    }
    return ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: Text('$label (${rows.length})'),
        children: [
          for (final row in rows.cast<Map>())
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(_row(key, row))))
        ]);
  }

  List<Widget> _summary(Map<String, Object?> sections) {
    final btc = sections['bitcoin'];
    return [
      const Divider(),
      if (sections.containsKey('bitcoin'))
        _value('Bitcoin',
            btc is Map ? '${btc['balanceSats']} sats' : 'Unavailable'),
      if (sections.containsKey('activity'))
        _series('activity', sections['activity']),
      for (final key in ['positions', 'history'])
        if (sections[key] case final Map data) ...[
          for (final name in _labels.keys)
            if (data.containsKey(name)) _series(name, data[name]),
          if (data['truncated'] == true) Text('Some $key entries were omitted.')
        ],
      if (sections['history'] != null)
        const Text('P&L is profit or loss, separate from cash balances.'),
    ];
  }

  static const _accessLabels = {
    'get_dollars_breakdown': 'Dollars',
    'get_bitcoin_balance': 'Bitcoin balance',
    'get_balance_history': 'Balance history',
    'get_open_positions': 'Open positions',
    'get_public_markets': 'Public markets',
    'get_wallet_actions': 'Wallet features',
    'get_wallet_activity': 'Recent activity',
    'send_wallet_view': 'Page sent to Kute',
    'send_demo_review': 'Simulated review'
  };

  // No URI or other arguments come from the assistant. Opening is a
  // separate wallet gesture and requires a fresh, single-use owner check.
  static const _pages = {
    'bitcoin': ('Bitcoin', '/home'),
    'dollars': ('Dollars', '/usd'),
    'activity': ('Activity', '/home?tab=activity'),
    'positions': ('Positions', '/usd?tab=positions'),
    'charts': ('Charts', '/usd?tab=charts'),
    'investing': ('Investing', '/usd?tab=investing'),
    'predictions': ('Predictions', '/usd?tab=predictions'),
  };

  Future<void> _takeView(Map<String, dynamic> grant,
      {required bool open}) async {
    final view = await _api.takeView(grant['viewId'] as String);
    final page = _pages[view];
    if (!_active || !mounted) return;
    if (!open ||
        page == null ||
        view != grant['viewName'] ||
        !_live(grant['viewUntil']) ||
        !_live(grant['expiresAt'])) {
      await _reload();
      if (open) _message = 'This page is no longer available.';
      return;
    }
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.go(page.$2);
  }

  List<Widget> _connection(Map<String, dynamic> g) {
    final id = g['id'] as String;
    final draft = g['review'] is String && _live(g['reviewUntil']);
    final permissions = parsePermissions(g['scope']);
    final canSendPage =
        permissions?.contains('views:send') == true && g['pending'] == false;
    final canReceiveDemo = permissions?.contains('drafts:create') == true &&
        g['pending'] == false &&
        g['reviewUntil'] == null;
    final canReceive = canSendPage || canReceiveDemo;
    final page = canSendPage && g['viewId'] is String && _live(g['viewUntil'])
        ? _pages[g['viewName']]
        : null;
    final access = g['accessLog'];
    final capturedAt = g['capturedAt'];
    final live = ref.read(connectorUpdatesProvider).contains(id);
    return [
      const Divider(height: 32),
      Text(g['client'] as String,
          style: Theme.of(context).textTheme.titleMedium),
      Text(permissions?.map((k) => connectorPermissions[k]!).join(' · ') ??
          'Unknown permissions'),
      if (g['pending'] == true)
        Text('Continue in the browser by ${_time(g['expiresAt'])}.')
      else
        Text('Expires ${_time(g['expiresAt'])}'),
      if (capturedAt is String && DateTime.tryParse(capturedAt) != null)
        Text('Last shared ${_time(capturedAt)}'),
      if (g['lastRead'] != null) Text('Last read ${_time(g['lastRead'])}'),
      if (access is List && access.isNotEmpty)
        ExpansionTile(
            title: const Text('Recent access'),
            tilePadding: EdgeInsets.zero,
            children: [
              for (final item in access.whereType<Map>().take(20))
                if (item['at'] is String &&
                    DateTime.tryParse(item['at']) != null)
                  _value(_accessLabels[item['tool']] ?? 'Wallet access',
                      _time(item['at']))
            ]),
      if (live)
        TextButton(
            onPressed: _busy
                ? null
                : () => ref.read(connectorUpdatesProvider.notifier).stop(id),
            child: const Text('Stop live updates')),
      if (page != null) ...[
        Text('Page available until ${_time(g['viewUntil'])}'),
        Wrap(children: [
          TextButton(
              onPressed:
                  _busy ? null : () => _run(() => _takeView(g, open: true)),
              child: Text('Open ${page.$1}')),
          TextButton(
              onPressed:
                  _busy ? null : () => _run(() => _takeView(g, open: false)),
              child: const Text('Dismiss page')),
        ]),
      ] else if (g['missedView'] == true)
        const Text(
            'A page expired while you were away. Ask your assistant to send it again.'),
      if (canReceive && _canNotify)
        Wrap(children: [
          if (_supportsPush)
            TextButton(
                onPressed: _busy ? null : () => _run(() => _notifyHere(id)),
                child: Text(g['pushEnabled'] == true
                    ? 'Use this device for alerts'
                    : 'Notify me on this device')),
          if (g['pushEnabled'] == true)
            TextButton(
                onPressed: _busy
                    ? null
                    : () => _run(() async {
                          await _api.device(id, '');
                          await _reload();
                          _message = 'Alerts for this connection are off.';
                        }),
                child: const Text('Turn off alerts')),
        ]),
      if (canReceive && g['pushEnabled'] == true)
        const Text(
            'Alerts go to the last device you selected. Your inbox is available on all devices.'),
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
      ],
      Wrap(alignment: WrapAlignment.spaceBetween, children: [
        if (permissions != null && g['pending'] != true)
          TextButton(
              onPressed: _busy ? null : () => _preview(g),
              child: const Text('Update figures')),
        TextButton(
            onPressed: _busy
                ? null
                : () => _run(() async {
                      ref.read(connectorUpdatesProvider.notifier).stop(id);
                      await _api.disconnect(id);
                      await _reload();
                    }),
            child: Text('Disconnect',
                style: TextStyle(color: Theme.of(context).colorScheme.error))),
      ]),
    ];
  }

  Widget _setup() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ConnectorSetup(),
          const SizedBox(height: 8),
          const Text('Enter the 12 characters shown in your browser.'),
          const SizedBox(height: 14),
          TextField(
              controller: _code,
              enabled: !_busy,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              enableSuggestions: false,
              maxLength: 16,
              decoration: InputDecoration(
                  suffixIcon: PlatformCaps.hasCamera
                      ? IconButton(
                          tooltip: 'Scan connection code',
                          icon: const Icon(Icons.qr_code_scanner),
                          onPressed: _busy ? null : () => _run(_scan))
                      : null,
                  labelText: 'Connection code',
                  counterText: '',
                  border: OutlineInputBorder()),
              onSubmitted: (_) => _run(_inspect)),
          _primary('Review access', _inspect),
        ],
      );

  @override
  Widget build(BuildContext context) {
    ref.watch(connectorUpdatesProvider);
    // Only the unlocked wallet shell starts the background watcher. A
    // standalone pairing sheet should just inspect the user's pairing link.
    if (_container.exists(connectorInboxProvider)) {
      ref.listen(connectorInboxProvider, (previous, current) {
        if (previous != null && previous.join(',') != current.join(',')) {
          _inboxChanged();
        }
      });
    }
    ref.watch(appVisibleProvider);
    ref.listen(appVisibleProvider, (previous, visible) {
      if (visible &&
          _active &&
          !_busy &&
          _request == null &&
          _code.text.isEmpty) {
        unawaited(_run(_reload));
      }
    });
    ref.listen(sessionUnlockedProvider, (_, unlocked) {
      if (!unlocked) setState(_clear);
    });
    ref.listen(settingsProvider.select((s) => s.activeWalletId), (_, id) {
      if (id != _wallet) setState(_clear);
    });
    final unlocked = ref.watch(sessionUnlockedProvider);
    final settings = ref.watch(settingsProvider);
    final visible = unlocked && settings.activeWalletId == _wallet && _active;
    final preview = _request;
    final connected = connectedUntil(_grants, DateTime.now()) != null;
    var loadingVenues = false;
    if (visible &&
        preview != null &&
        settings.balanceVisible &&
        (_permissions.contains('history:read') ||
            _permissions.contains('positions:read'))) {
      final reads = connectorVenueReadsProvider((_wallet!, _scope));
      loadingVenues = ref.watch(reads);
      ref.listen(reads, (previous, next) {
        if (previous != true ||
            next ||
            !_active ||
            _busy ||
            _request != preview) {
          return;
        }
        final snapshot = currentDollars(_container, _wallet, scope: _scope);
        if (snapshot != null) setState(() => _snapshot = snapshot);
      });
    }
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
                  if (visible)
                    Text(settings.activeWallet!.name,
                        style: Theme.of(context).textTheme.bodyMedium),
                  if (_busy || loadingVenues)
                    const LinearProgressIndicator(minHeight: 2),
                  const SizedBox(height: 12),
                  if (!visible)
                    const Text(
                        'Unlock your spending wallet to manage connections.')
                  else if (preview != null && settings.balanceVisible)
                    ..._consent(preview, _snapshot!)
                  else if (preview != null)
                    const Text('Show balances to share your Dollars.')
                  else ...[
                    if (_grants.any((g) =>
                        (g['viewId'] != null && _live(g['viewUntil'])) ||
                        (g['review'] != null && _live(g['reviewUntil']))))
                      Text('Inbox',
                          style: Theme.of(context).textTheme.titleMedium),
                    for (final g in _grants.where((g) => _live(g['expiresAt'])))
                      ..._connection(g),
                    if (_grants.any((g) => _live(g['expiresAt'])))
                      const Divider(height: 28),
                    if (localPlanEnabled)
                      ChatGPTPlanEntry(wallet: _wallet!, summary: _summary),
                    if (connected)
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text('Connect another assistant'),
                        children: [_setup()],
                      )
                    else if (!_busy ||
                        _grants.isNotEmpty ||
                        _code.text.isNotEmpty)
                      _setup(),
                  ],
                  if (visible && _message != null)
                    Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Semantics(
                            liveRegion: true, child: Text(_message!))),
                ])));
  }
}
