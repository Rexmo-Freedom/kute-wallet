import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/advisor/advisor_input_guard.dart';
import 'package:kute/services/connector/chatgpt_plan.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:url_launcher/url_launcher.dart';

/// This public client is only for the local, open-source desktop distribution.
/// Hosted sites and iOS/Android need their own approved redirect arrangement.
bool get localPlanEnabled =>
    const bool.fromEnvironment('KUTE_CHATGPT_PLAN') &&
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows);

class ChatGPTPlanEntry extends StatelessWidget {
  const ChatGPTPlanEntry(
      {super.key, required this.wallet, required this.summary});
  final String wallet;
  final List<Widget> Function(Map<String, Object?>) summary;
  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.chat_bubble_outline_rounded),
        title: const Text('Ask ChatGPT inside Kute'),
        subtitle: const Text('Use your ChatGPT plan for this session'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => showModalBottomSheet<void>(
            context: context,
            useRootNavigator: true,
            isScrollControlled: true,
            useSafeArea: true,
            showDragHandle: true,
            constraints: const BoxConstraints(maxWidth: 520),
            builder: (_) => _PlanSheet(wallet: wallet, summary: summary)),
      );
}

class _PlanSheet extends ConsumerStatefulWidget {
  const _PlanSheet({required this.wallet, required this.summary});
  final String wallet;
  final List<Widget> Function(Map<String, Object?>) summary;
  @override
  ConsumerState<_PlanSheet> createState() => _PlanSheetState();
}

class _PlanSheetState extends ConsumerState<_PlanSheet> {
  final _question = TextEditingController();
  final _sections = <SnapshotSection>{};
  late final ProviderContainer _container;
  late ChatGPTPlanSession _session;
  bool _busy = false, _ended = false, _welcome = false;
  String? _message, _answer, _prompt;
  Map<String, Object?>? _preview;
  static const _names = {
    SnapshotSection.dollars: 'Dollars',
    SnapshotSection.bitcoin: 'Bitcoin',
    SnapshotSection.positions: 'Positions',
    SnapshotSection.history: 'History',
    SnapshotSection.activity: 'Activity',
  };

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _session = ChatGPTPlanSession(widget.wallet);
  }

  @override
  void dispose() {
    _ended = true;
    _question.dispose();
    unawaited(_session.close());
    super.dispose();
  }

  void _stop() {
    if (_ended) return;
    _ended = true;
    _preview = null;
    _answer = _prompt = null;
    _question.clear();
    unawaited(_session.close());
    if (mounted) setState(() {});
  }

  bool get _active =>
      mounted &&
      !_ended &&
      connectorOwner(_container) == widget.wallet &&
      (_container.read(viewedWalletIdProvider) ?? widget.wallet) ==
          widget.wallet;

  Future<void> _run(Future<void> Function() fn) async {
    if (!_active || _busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await fn();
    } on PlanAccessDenied {
      _message = 'ChatGPT plan access was not granted.';
    } on PlanLimit {
      _message =
          'ChatGPT usage is unavailable. Check your plan and usage limits.';
    } catch (_) {
      _message =
          'Couldn’t complete the ChatGPT request. Check your connection and plan access.';
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _connect({bool another = false}) async {
    if (!_session.signedIn && _session.label.isNotEmpty) {
      await _signOut();
      if (!_active || _message != null) return;
    }
    await _session.signIn(another: another);
    _welcome = _session.firstUse;
  }

  void _reset() {
    _preview = null;
    _prompt = _answer = null;
  }

  Map<String, Object?>? _capture() {
    if (!_active) return null;
    if (_sections.isEmpty) return {};
    return localWalletSnapshot(_container, widget.wallet, _sections);
  }

  Future<void> _review() async {
    final prompt = _question.text.trim();
    if (prompt.isEmpty) return;
    if (!await AdvisorInputGuard.isSafe(prompt) ||
        RegExp(r'\b[xyztuv]pub[1-9A-HJ-NP-Za-km-z]{24,}', caseSensitive: false)
            .hasMatch(prompt)) {
      _message = AdvisorInputGuard.message;
      return;
    }
    final data = _capture();
    if (data == null || _sections.any((s) => data[s.name] == null)) {
      _message =
          'Show balances and refresh the selected pages in Kute, or remove unavailable items.';
      return;
    }
    _preview = data;
    _prompt = prompt;
  }

  Future<void> _send() async {
    final approved = _preview!;
    final prompt = _prompt!;
    bool current() {
      if (!_active || !identical(approved, _preview)) return false;
      final latest = _capture();
      if (latest == null) return false;
      if (_sections.isEmpty) return true;
      if (DateTime.now()
              .difference(DateTime.parse(approved['capturedAt'] as String))
              .inSeconds >
          40) {
        return false;
      }
      latest['capturedAt'] = approved['capturedAt'];
      return jsonEncode(latest) == jsonEncode(approved);
    }

    if (!current()) {
      _reset();
      _message = 'The figures changed or expired. Review them again.';
      return;
    }
    final reply =
        await _session.answer(prompt, approved, stillApproved: current);
    if (current()) {
      _answer = reply;
      _preview = null;
    }
  }

  Future<void> _signOut() async {
    final revoked = await _session.close();
    if (!mounted || _ended) return;
    _session = ChatGPTPlanSession(widget.wallet);
    _reset();
    _question.clear();
    _sections.clear();
    if (!revoked) {
      _message =
          'Signed out here. Check ChatGPT settings to confirm access was revoked.';
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(appVisibleProvider);
    ref.listen(sessionAuthProvider, (_, __) => _stop());
    ref.listen(sessionUnlockedProvider, (_, ok) {
      if (!ok) _stop();
    });
    ref.listen(
        settingsProvider.select((s) => s.activeWalletId), (_, __) => _stop());
    ref.listen(viewedWalletIdProvider, (_, __) => _stop());
    ref.listen(settingsProvider.select((s) => s.balanceVisible), (_, visible) {
      if (!visible) _stop();
    });
    if (!_active) {
      return const SafeArea(
          child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Return to your unlocked wallet.')));
    }
    final style = Theme.of(context).textTheme;
    final data = _preview;
    final dollars = data?['dollars'];
    return SafeArea(
        child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ask ChatGPT', style: style.headlineSmall),
            const SizedBox(height: 12),
            if (_busy) const LinearProgressIndicator(),
            if (!_session.signedIn) ...[
              const Text(
                  'Use your eligible ChatGPT plan or credits in Kute. You decide what to share for each question. This session ends when you close this sheet or lock Kute.'),
              const SizedBox(height: 16),
              FilledButton.icon(
                  onPressed: _busy ? null : () => _run(_connect),
                  icon: SvgPicture.asset('lib/assets/ai/chatgpt.svg',
                      width: 19,
                      height: 19,
                      colorFilter: ColorFilter.mode(
                          Theme.of(context).colorScheme.onPrimary,
                          BlendMode.srcIn)),
                  label: const Text('Continue with ChatGPT')),
              TextButton(
                  onPressed:
                      _busy ? null : () => _run(() => _connect(another: true)),
                  child: const Text('Use another account')),
            ] else if (_welcome) ...[
              const Text(
                  'You’re using your ChatGPT plan. You can manage usage and limits in ChatGPT settings.'),
              FilledButton(
                  onPressed: () => setState(() => _welcome = false),
                  child: const Text('Got it')),
            ] else ...[
              Text(_session.label, style: style.bodyMedium),
              const SizedBox(height: 12),
              if (_prompt == null) ...[
                TextField(
                    controller: _question,
                    enabled: !_busy,
                    maxLength: 500,
                    minLines: 2,
                    maxLines: 5,
                    autocorrect: false,
                    enableSuggestions: false,
                    decoration: const InputDecoration(
                        labelText: 'Your question',
                        hintText: 'How much of my balance is available?',
                        border: OutlineInputBorder())),
                const Text('Include with this question'),
                Wrap(spacing: 6, children: [
                  for (final s in _names.keys)
                    FilterChip(
                        label: Text(_names[s]!),
                        selected: _sections.contains(s),
                        onSelected: _busy
                            ? null
                            : (on) => setState(() {
                                  if (on) {
                                    _sections.add(s);
                                  } else {
                                    _sections.remove(s);
                                  }
                                }))
                ]),
                const Text(
                    'Keep keys, codes and wallet addresses out of your question.'),
                const SizedBox(height: 12),
                FilledButton(
                    onPressed: _busy ? null : () => _run(_review),
                    child: const Text('Review question')),
              ] else ...[
                Text(_prompt!, style: style.titleMedium),
                if (data != null) ...[
                  const SizedBox(height: 10),
                  Text(data.isEmpty
                      ? 'Only your question will go to OpenAI.'
                      : 'These figures and your question will go to OpenAI.'),
                  if (dollars is Map)
                    for (final key in [
                      'total',
                      'available',
                      'invested',
                      'pending'
                    ])
                      Text(
                          '${key[0].toUpperCase()}${key.substring(1)} · USD ${(dollars['${key}Cents'] / 100).toStringAsFixed(2)}'),
                  if (data.keys.any((k) => !const {
                        'version',
                        'source',
                        'capturedAt',
                        'dollars'
                      }.contains(k)))
                    ...widget.summary(data),
                  const SizedBox(height: 12),
                  FilledButton(
                      onPressed: _busy ? null : () => _run(_send),
                      child: const Text('Send to ChatGPT')),
                ],
                if (_answer != null) ...[
                  const Divider(height: 24),
                  SelectableText(_answer!),
                  const SizedBox(height: 12),
                  const Text(
                      'Check figures in Kute. ChatGPT can’t move money or place orders here.'),
                ],
                TextButton(
                    onPressed: _busy
                        ? null
                        : () => setState(() {
                              if (_answer != null) {
                                _question.clear();
                                _sections.clear();
                              }
                              _reset();
                            }),
                    child: Text(
                        _answer == null ? 'Edit question' : 'New question')),
              ],
            ],
            if (_message != null)
              Semantics(liveRegion: true, child: Text(_message!)),
            Wrap(children: [
              TextButton(
                  onPressed: () => launchUrl(
                      Uri.https('chatgpt.com', '/settings/usage'),
                      mode: LaunchMode.externalApplication),
                  child: const Text('Manage usage')),
              if (_session.signedIn)
                TextButton(
                    onPressed: _busy ? null : () => _run(_signOut),
                    child: const Text('Sign out')),
            ]),
          ]),
    ));
  }
}
