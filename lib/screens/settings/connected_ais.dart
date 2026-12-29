import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' show ClientException;
import 'package:kute/models/affiliate_model.dart' show WalletSessionUnavailable;
import 'package:kute/notifications/firebase.dart';
import 'package:kute/platform/connector_pair.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/platform/platform_caps.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/scanner/scanner_sheet.dart';
import 'package:kute/screens/settings/chatgpt_plan_sheet.dart';
import 'package:kute/screens/settings/connector_setup.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_dialog.dart' show showKuteDialog;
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
      final content = ConnectedAIs(pair: pair, review: review);
      final background = context.colors.background;
      if (kuteWindowIsWide(context)) {
        await showKuteDialog<void>(
          context: context,
          centred: true,
          color: background,
          builder: (_) => content,
        );
      } else {
        await showAppBottomSheet<void>(
          context: context,
          builder: (_) => AppBottomSheetContainer(
            maxHeight: .94,
            color: background,
            followKeyboard: true,
            child: content,
          ),
        );
      }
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
  final _progress = ConnectorProgress();
  late final ProviderContainer _container;
  late final String? _wallet;
  late final ConnectorApi _api;
  int _generation = 0;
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
    if (_wallet != null && ConnectorApi.publicEndpoint != null) {
      final initial = widget.pair;
      if (initial != null && _validCode(initial)) {
        _progress.enteringCode = true;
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
    _generation++;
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
    } on ConnectorFailure catch (error) {
      _message = error.message;
    } on WalletSessionUnavailable {
      _message = 'Wallet sign-in unavailable. Unlock your wallet and retry.';
    } on TimeoutException {
      _message = 'Kute took too long to respond. Try again.';
    } on ClientException {
      _message = 'Can’t reach the Kute server. Check your connection.';
    } catch (_) {
      _message = 'Couldn’t update assistant access. Try again.';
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
    if (ConnectorApi.publicEndpoint == null) return;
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
    if (_active) {
      ref.read(connectorUpdatesProvider.notifier).observeConnections(_grants);
    }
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
      _message = 'Enter the 12 characters from Kute’s approval page.';
      return;
    }
    final generation = _generation;
    final code = _pair;
    final row = await _api.inspect(code);
    if (!_active || generation != _generation || _pair != code) return;
    final host = _progress.host;
    if (host != null && row['client'] != host.label) {
      _message =
          'This code is for a different assistant. Check your selection.';
      return;
    }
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
    final monthly = _monthlyRequest(row);
    _permissions = updating || monthly ? requested : {'balances:read'};
    _duration = monthly ? _month : 900;
    _liveUpdates = monthly ||
        (updating && ref.read(connectorUpdatesProvider).contains(row['id']));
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
    _generation++;
    _snapshot = null;
    _request = null;
    _notify = false;
    _permissions = {'balances:read'};
    _message = null;
    _liveUpdates = false;
    _duration = 900;
    _progress.host = null;
    _progress.manual = false;
    _progress.feedback = null;
    _progress.enteringCode = false;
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
    // Ongoing read access covers changing figures in the chosen scope. A
    // one-off share must still match exactly what the user just reviewed.
    final automatic = _monthlyRequest(row) && _liveUpdates;
    if (fresh == null ||
        fresh.scope != snapshot.scope ||
        (!automatic &&
            (!fresh.sameFigures(snapshot) ||
                snapshot.at.isAfter(DateTime.now()) ||
                DateTime.now().difference(snapshot.at).inSeconds > 40))) {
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
      await api.refresh(id, snapshot);
      if (!_liveUpdates) await publisher.stop(id);
    } else {
      await api.approve(id, _pair, automatic ? fresh : snapshot, token,
          durationSeconds: _duration);
      FirebaseService.inboxWake.value++;
    }
    if (!_active) return;
    if (_liveUpdates) {
      await publisher.start(
          _container, _wallet, id, row['client'] as String, _scope, until,
          remember: !updating && _duration == _month);
      if (!_active) return;
    }
    final returned = !updating &&
        widget.pair != null &&
        widget.pair == _pair &&
        finishKutePair(_pair);
    _clear();
    _message = updating
        ? 'Figures updated.'
        : returned
            ? (_portuguese
                ? "Acesso aprovado. Volte ao ${row['client']}."
                : "Approved. Return to ${row['client']}.")
            : (_portuguese
                ? 'Acesso aprovado. Volte ao navegador para concluir.'
                : 'Approved. Return to your browser to finish.');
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
        Expanded(
          child: Text(title,
              style: TextStyle(color: context.colors.textSecondary)),
        ),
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

  static const _month = 30 * 86400;
  bool get _portuguese => Localizations.localeOf(context).languageCode == 'pt';

  bool _monthlyRequest(Map<String, dynamic> row) {
    final options = row['durationOptions'];
    final permissions = parsePermissions(row['scope']);
    return !row.containsKey('expiresAt') &&
        options is List &&
        options.contains(_month) &&
        permissions != null &&
        permissions.every((key) => key.endsWith(':read'));
  }

  String _permissionLabel(String key) {
    if (!_portuguese) return connectorPermissions[key] ?? key;
    return switch (key) {
      'balances:read' => 'Dólares',
      'bitcoin:read' => 'Saldo de Bitcoin',
      'positions:read' => 'Posições abertas',
      'history:read' => 'Histórico e resultados',
      'activity:read' => 'Atividade recente',
      'markets:read' => 'Mercados públicos',
      'views:send' => 'Páginas enviadas para a Kute',
      'drafts:create' => 'Uma ordem simulada',
      _ => key,
    };
  }

  List<Widget> _monthlyConsent(
      Map<String, dynamic> row, DollarsSnapshot snapshot) {
    final pt = _portuguese;
    final client = row['client'] as String;
    final requested = parsePermissions(row['scope'])!;
    final selected = connectorPermissions.keys
        .where(_permissions.contains)
        .map(_permissionLabel)
        .join(' · ');
    final c = context.colors;
    return [
      Text(pt ? 'Apenas leitura durante 30 dias' : 'Read-only for 30 days',
          style: TextStyle(
              color: c.textPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      Text(selected),
      const SizedBox(height: 14),
      Text(_liveUpdates
          ? (pt
              ? 'A Kute atualiza os dados enquanto estiver aberta e desbloqueada. Quando fechar, o $client pode consultar os últimos dados partilhados.'
              : 'Kute updates while open and unlocked. When closed, $client can read the last shared figures.')
          : (pt
              ? 'Partilhe apenas os dados atuais.'
              : 'Share the current figures once.')),
      const SizedBox(height: 6),
      Text(
          pt
              ? 'Pode desligar a qualquer momento. O $client pode guardar uma cópia.'
              : 'Disconnect anytime. $client may keep a copy.',
          style: TextStyle(color: c.textSecondary, fontSize: 13)),
      ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        title: Text(pt ? 'Escolher dados' : 'Choose what to share',
            style: TextStyle(color: c.textPrimary, fontSize: 15)),
        children: [
          _value(_permissionLabel('balances:read'), _amount(snapshot.total)),
          for (final key in connectorPermissions.keys)
            if (key != 'balances:read' && requested.contains(key))
              SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(_permissionLabel(key)),
                  value: _permissions.contains(key),
                  onChanged: _busy ? null : (v) => _select(key, v)),
          SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title:
                  Text(pt ? 'Atualizações automáticas' : 'Automatic updates'),
              value: _liveUpdates,
              onChanged:
                  _busy ? null : (v) => setState(() => _liveUpdates = v)),
          if (snapshot.sections.isNotEmpty) ..._summary(snapshot.sections),
        ],
      ),
      _primary(pt ? 'Ligar por 30 dias' : 'Connect for 30 days', _share),
    ];
  }

  String _durationLabel(int seconds) =>
      seconds == 86400 ? '24 hours' : '15 minutes';

  List<Widget> _consent(Map<String, dynamic> row, DollarsSnapshot snapshot) {
    final updating = row.containsKey('expiresAt');
    if (_monthlyRequest(row)) return _monthlyConsent(row, snapshot);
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
    const accessPt = {
      'get_dollars_breakdown': 'Dólares',
      'get_bitcoin_balance': 'Saldo de Bitcoin',
      'get_balance_history': 'Histórico de saldos',
      'get_open_positions': 'Posições abertas',
      'get_public_markets': 'Mercados públicos',
      'get_wallet_actions': 'Funções da carteira',
      'get_wallet_activity': 'Atividade recente',
      'send_wallet_view': 'Página enviada para a Kute',
      'send_demo_review': 'Ordem simulada',
    };
    const pagesPt = {
      'bitcoin': 'Bitcoin',
      'dollars': 'Dólares',
      'activity': 'Atividade',
      'positions': 'Posições',
      'charts': 'Gráficos',
      'investing': 'Investir',
      'predictions': 'Previsões',
    };
    final live = ref.read(connectorUpdatesProvider).contains(id);
    final pt = _portuguese;
    final c = context.colors;
    final client = g['client'] as String;
    final host =
        ConnectorHost.values.where((h) => h.label == client).firstOrNull;
    final pending = g['pending'] == true;
    final expires = DateTime.parse(g['expiresAt'] as String).toLocal();
    final until = DateUtils.isSameDay(expires, DateTime.now())
        ? _time(g['expiresAt'])
        : MaterialLocalizations.of(context).formatShortMonthDay(expires);
    final state = live
        ? (pt ? 'Atualizações ativas' : 'Live updates')
        : (pt ? 'Ligado' : 'Connected');
    final status = pending
        ? (pt
            ? 'Conclua a ligação no navegador'
            : 'Finish connecting in your browser')
        : (pt ? '$state · até $until' : '$state · until $until');
    Widget action(IconData icon, String label, VoidCallback run,
        {bool destructive = false}) {
      final color = destructive ? c.error : c.textPrimary;
      return ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        minLeadingWidth: 26,
        leading: Icon(icon, size: 20, color: color),
        title: Text(label, style: TextStyle(fontSize: 15, color: color)),
        enabled: !_busy,
        onTap: _busy ? null : run,
      );
    }

    return [
      ExpansionTile(
        key: ValueKey(id),
        tilePadding: EdgeInsets.zero,
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        leading: host != null
            ? AssistantMark(host)
            : Icon(Icons.hub_outlined, size: 26, color: c.textPrimary),
        title: Text(client,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: c.textPrimary,
                letterSpacing: -.3)),
        subtitle: Row(children: [
          Icon(Icons.circle, size: 7, color: pending ? c.warning : c.success),
          const SizedBox(width: 6),
          Expanded(
              child: Text(status,
                  style: TextStyle(fontSize: 14, color: c.textSecondary))),
        ]),
        children: [
          Text(permissions?.map(_permissionLabel).join(' · ') ??
              (pt ? 'Permissões desconhecidas' : 'Unknown permissions')),
          const SizedBox(height: 8),
          _value(pt ? 'Carteira' : 'Wallet',
              ref.read(settingsProvider).activeWallet!.name),
          _value(pt ? 'Expira' : 'Expires', _time(g['expiresAt'])),
          if (capturedAt is String && DateTime.tryParse(capturedAt) != null)
            _value(pt ? 'Última partilha' : 'Last shared', _time(capturedAt)),
          if (g['lastRead'] != null)
            _value(pt ? 'Última leitura' : 'Last read', _time(g['lastRead'])),
          if (access is List && access.isNotEmpty)
            ExpansionTile(
              title: Text(pt ? 'Acessos recentes' : 'Recent access'),
              tilePadding: EdgeInsets.zero,
              children: [
                for (final item in access.whereType<Map>().take(20))
                  if (item['at'] is String &&
                      DateTime.tryParse(item['at']) != null)
                    _value(
                        (pt ? accessPt : _accessLabels)[item['tool']] ??
                            (pt ? 'Acesso à carteira' : 'Wallet access'),
                        _time(item['at']))
              ],
            ),
          const Divider(height: 16),
          if (permissions != null && !pending)
            action(Icons.sync_rounded,
                pt ? 'Atualizar dados' : 'Update figures', () => _preview(g)),
          if (live)
            action(
                Icons.pause_rounded,
                pt ? 'Parar atualizações' : 'Stop live updates',
                () => _run(() async {
                      await ref
                          .read(connectorUpdatesProvider.notifier)
                          .stop(id);
                    })),
          if (canReceive && _canNotify) ...[
            if (_supportsPush)
              action(
                  Icons.notifications_outlined,
                  g['pushEnabled'] == true
                      ? (pt
                          ? 'Receber alertas neste dispositivo'
                          : 'Use this device for alerts')
                      : (pt
                          ? 'Ativar alertas neste dispositivo'
                          : 'Notify me on this device'),
                  () => _run(() => _notifyHere(id))),
            if (g['pushEnabled'] == true)
              action(
                  Icons.notifications_off_outlined,
                  pt ? 'Desativar alertas' : 'Turn off alerts',
                  () => _run(() async {
                        await _api.device(id, '');
                        await _reload();
                        _message = pt
                            ? 'Alertas desativados.'
                            : 'Alerts for this connection are off.';
                      })),
          ],
          if (canReceive && g['pushEnabled'] == true)
            Text(pt
                ? 'Os alertas chegam ao último dispositivo escolhido. A caixa de entrada está disponível em todos.'
                : 'Alerts go to the last device you selected. Your inbox is available on all devices.'),
          action(
              Icons.link_off_rounded,
              pt ? 'Desligar' : 'Disconnect',
              () => _run(() async {
                    await ref.read(connectorUpdatesProvider.notifier).stop(id);
                    await _api.disconnect(id);
                    await _reload();
                  }),
              destructive: true),
        ],
      ),
      // Never hide incoming items behind connection settings.
      if (page != null) ...[
        Text(pt
            ? 'Página disponível até ${_time(g['viewUntil'])}'
            : 'Page available until ${_time(g['viewUntil'])}'),
        Wrap(children: [
          TextButton(
              onPressed:
                  _busy ? null : () => _run(() => _takeView(g, open: true)),
              child: Text(pt
                  ? "Abrir ${pagesPt[g['viewName']] ?? page.$1}"
                  : 'Open ${page.$1}')),
          TextButton(
              onPressed:
                  _busy ? null : () => _run(() => _takeView(g, open: false)),
              child: Text(pt ? 'Ignorar página' : 'Dismiss page')),
        ]),
      ] else if (g['missedView'] == true)
        Text(pt
            ? 'Esta página expirou. Peça ao assistente que a envie novamente.'
            : 'A page expired while you were away. Ask your assistant to send it again.'),
      if (draft) ...[
        const SizedBox(height: 14),
        Text(
            pt
                ? 'Ordem simulada · Hyperliquid spot'
                : 'Demo order · Hyperliquid spot',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        _value(pt ? 'Comprar' : 'Buy', '0.5 DEMO_MARKET'),
        _value(pt ? 'Preço limite' : 'Limit price', '20.00 USDC'),
        _value('Total', '10.00 USDC'),
        Text(pt
            ? 'Apenas uma simulação. Nenhuma ordem será executada. Expira às ${_time(g['reviewUntil'])}.'
            : 'Simulation only. No trade will be placed. Expires ${_time(g['reviewUntil'])}.'),
        TextButton(
            onPressed: _busy
                ? null
                : () => _run(() async {
                      await _api.dismiss(g['review'] as String);
                      await _reload();
                    }),
            child: Text(pt ? 'Ignorar simulação' : 'Dismiss demo')),
      ],
    ];
  }

  Widget _setup() => ConnectorSetup(
      progress: _progress,
      onStart: () {
        setState(() => _message = null);
      },
      onBack: () {
        _generation++;
        _code.clear();
        setState(() => _message = null);
      },
      codeEntry: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
                  filled: true,
                  fillColor: context.colors.surfaceLight,
                  border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(14))),
              onSubmitted: (_) => _run(_inspect)),
          _primary('Review access', _inspect),
        ],
      ));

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
        (_permissions.contains('bitcoin:read') ||
            _permissions.contains('history:read') ||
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
    final c = context.colors;
    final theme = Theme.of(context);
    final hasEndpoint = ConnectorApi.publicEndpoint != null;
    final dialog = KuteDialogScope.inDialog(context);
    final pt = _portuguese;
    final grants = _grants.where((g) => _live(g['expiresAt'])).toList();
    final setup = visible && preview == null && grants.isEmpty;
    final monthlyClient = visible && preview != null && _monthlyRequest(preview)
        ? preview['client'] as String
        : null;
    final host =
        ConnectorHost.values.where((h) => h.label == monthlyClient).firstOrNull;
    final showSetupTitle = setup && !localPlanEnabled;
    final title = monthlyClient != null
        ? (pt ? 'Ligar ao $monthlyClient?' : 'Connect $monthlyClient?')
        : showSetupTitle
            ? (pt ? 'Ligar a sua IA' : 'Connect your AI')
            : preview != null
                ? 'Connected AIs'
                : (pt ? 'Assistentes ligados' : 'Connected assistants');
    // The route owns the safe area and keyboard insets on both form factors.
    // Override Material's default accent only here, including when expanded.
    return Theme(
      data: theme.copyWith(
        colorScheme: theme.colorScheme.copyWith(
          primary: c.textPrimary,
          onPrimary: c.background,
          surface: c.background,
          onSurface: c.textPrimary,
          onSurfaceVariant: c.textSecondary,
          outline: c.border,
          outlineVariant: c.border,
          error: c.error,
        ),
        dividerColor: c.border,
        expansionTileTheme: ExpansionTileThemeData(
          iconColor: c.textSecondary,
          collapsedIconColor: c.textSecondary,
          textColor: c.textPrimary,
          collapsedTextColor: c.textPrimary,
          shape: const Border(),
          collapsedShape: const Border(),
        ),
      ),
      // Kute's shell paints its own surface. Keep row ink above it.
      child: Material(
        type: MaterialType.transparency,
        textStyle: DefaultTextStyle.of(context).style.copyWith(
              fontSize: 15,
              height: 1.4,
              letterSpacing: -.15,
              color: c.textSecondary,
            ),
        child: SingleChildScrollView(
          padding:
              EdgeInsets.fromLTRB(22, dialog ? 22 : 12, 22, dialog ? 22 : 8),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!dialog &&
                    ModalRoute.of(context) is ModalBottomSheetRoute) ...[
                  AppDecorations.dragHandle(context),
                  const SizedBox(height: 14),
                ],
                Row(children: [
                  if (host != null) ...[
                    AssistantMark(host),
                    const SizedBox(width: 12)
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            title,
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 22,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -.65,
                            ),
                          ),
                        ),
                        if (visible &&
                            preview != null &&
                            (hasEndpoint || localPlanEnabled)) ...[
                          const SizedBox(height: 3),
                          Text(settings.activeWallet!.name,
                              style: TextStyle(
                                  color: c.textSecondary,
                                  fontSize: 14,
                                  height: 1.3)),
                        ],
                      ],
                    ),
                  ),
                  if (visible &&
                      preview == null &&
                      hasEndpoint &&
                      !connected &&
                      (!setup || _message != null))
                    IconButton(
                      tooltip:
                          pt ? 'Atualizar ligações' : 'Refresh connections',
                      onPressed: _busy ? null : () => _run(_reload),
                      icon: const Icon(Icons.refresh_rounded, size: 21),
                      color: c.textSecondary,
                    ),
                  if (dialog || ModalRoute.of(context) is ModalBottomSheetRoute)
                    const AppBottomSheetCloseButton(size: 32),
                ]),
                if (_busy || loadingVenues)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: LinearProgressIndicator(
                      minHeight: 2,
                      color: c.textPrimary,
                      backgroundColor: c.surfaceLight,
                    ),
                  ),
                SizedBox(height: preview == null ? 8 : 16),
                if (!visible)
                  Text(pt
                      ? 'Desbloqueie a carteira de gastos para gerir as ligações.'
                      : 'Unlock your spending wallet to manage connections.')
                else if (preview != null && settings.balanceVisible)
                  ..._consent(preview, _snapshot!)
                else if (preview != null)
                  Text(pt
                      ? 'Mostre os saldos para partilhar os seus dólares.'
                      : 'Show balances to share your Dollars.')
                else if (widget.pair != null && _pair.isNotEmpty)
                  _busy
                      ? const SizedBox.shrink()
                      : _primary(
                          pt ? 'Tentar novamente' : 'Try again', _inspect)
                else ...[
                  if (grants.any((g) =>
                      (g['viewId'] != null && _live(g['viewUntil'])) ||
                      (g['review'] != null && _live(g['reviewUntil']))))
                    Text(pt ? 'Caixa de entrada' : 'Inbox',
                        style: Theme.of(context).textTheme.titleMedium),
                  for (final g in grants) ...[
                    ..._connection(g),
                    const Divider(height: 12),
                  ],
                  if (localPlanEnabled)
                    ChatGPTPlanEntry(wallet: _wallet!, summary: _summary),
                  if (!hasEndpoint)
                    const ConnectorSetup()
                  else if (grants.isNotEmpty)
                    ExpansionTile(
                      key: const ValueKey('more-assistants'),
                      tilePadding: EdgeInsets.zero,
                      leading: Icon(Icons.add_rounded,
                          size: 26, color: c.textPrimary),
                      title: Text(
                          pt
                              ? 'Ligar outro assistente'
                              : 'Connect another assistant',
                          style: TextStyle(
                              fontSize: 16,
                              color: c.textPrimary,
                              letterSpacing: -.3)),
                      children: [_setup()],
                    )
                  else
                    _setup(),
                ],
                if (visible && _message != null)
                  Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child:
                          Semantics(liveRegion: true, child: Text(_message!))),
              ]),
        ),
      ),
    );
  }
}
