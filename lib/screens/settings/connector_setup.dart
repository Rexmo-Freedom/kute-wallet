import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

enum ConnectorHost {
  claude('Claude', 'claude', 'Add Kute in Claude, then choose Connect.'),
  chatGPT('ChatGPT', 'chatgpt',
      'In Plugins, choose Add → Add custom MCP server. Name it Kute, paste the URL and choose OAuth. Create it, then choose Connect.'),
  gemini('Gemini', 'gemini',
      'In Connected Apps, add Kute as a custom app with the copied URL and OAuth.'),
  grok('Grok', 'grok',
      'Choose New Connector → Custom. Add Kute with the copied URL and OAuth.');

  const ConnectorHost(this.label, this.asset, this.hint);
  final String label, asset, hint;

  // Match this build to the assistant callbacks enabled by its issuer.
  static final configured = const String.fromEnvironment('KUTE_MCP_ASSISTANTS',
          defaultValue: 'claude,chatgpt,gemini,grok')
      .split(',')
      .map((name) => name.trim().toLowerCase())
      .toSet();
  static final available = values
      .where((host) => configured.contains(host.asset))
      .toList(growable: false);

  String get logo => 'lib/assets/ai/$asset.svg';

  // Never use the current page URL. It might contain a one-time pairing code.
  Uri setupUri(Uri endpoint) => switch (this) {
        claude => Uri.https('claude.ai', '/customize/connectors', {
            'modal': 'add-custom-connector',
            'connectorName': 'Kute',
            'connectorUrl': endpoint.toString(),
          }),
        chatGPT => Uri.https('chatgpt.com', '/plugins'),
        gemini => Uri.https('gemini.google.com', '/apps'),
        grok => Uri.https('grok.com', '/connectors'),
      };
}

Future<bool> _openBrowser(Uri uri) => launchUrl(uri,
    mode: LaunchMode.externalApplication, webOnlyWindowName: '_blank');

// Keep the selected step when the wallet hides its content in the background.
// No code, wallet identity or other private data belongs here.
class ConnectorProgress {
  ConnectorHost? host;
  bool launched = false;
  bool enteringCode = false;
  bool manual = false;
  String? feedback;
}

class ConnectorSetup extends StatefulWidget {
  const ConnectorSetup(
      {super.key,
      this.open = _openBrowser,
      this.progress,
      this.codeEntry,
      this.onStart,
      this.onBack});
  final Future<bool> Function(Uri) open;
  final ConnectorProgress? progress;
  final Widget? codeEntry;
  final VoidCallback? onStart;
  final VoidCallback? onBack;

  @override
  State<ConnectorSetup> createState() => _ConnectorSetupState();
}

class _ConnectorSetupState extends State<ConnectorSetup> {
  late final _step = widget.progress ?? ConnectorProgress();
  bool _opening = false;
  bool get _pt => Localizations.localeOf(context).languageCode == 'pt';

  void _select(ConnectorHost? host, {bool code = false}) {
    setState(() {
      if (_step.host != host) {
        _step.launched = false;
        _step.feedback = null;
        _step.manual = false;
      }
      _step.host = host;
      _step.enteringCode = code;
    });
  }

  Future<bool> _copy(Uri endpoint) async {
    try {
      await Clipboard.setData(ClipboardData(text: endpoint.toString()));
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _launch(ConnectorHost host, Uri resource) async {
    if (_opening) return;
    final pt = _pt;
    // Opening the assistant must stay inside the original user gesture.
    widget.onStart?.call();
    setState(() {
      _opening = true;
      _step.host = host;
      _step.launched = true;
      _step.enteringCode = false;
      _step.feedback = null;
      _step.manual = false;
    });
    final copy = host == ConnectorHost.claude ? null : _copy(resource);
    bool opened;
    try {
      opened = await widget.open(host.setupUri(resource));
    } catch (_) {
      opened = false;
    }
    final copied = await copy;
    if (_step.host != host) return;
    _opening = false;
    _step.manual = !opened || copied == false;
    if (!opened) {
      _step.feedback = pt
          ? 'Não foi possível abrir ${host.label}. Adicione a Kute manualmente.'
          : 'Couldn’t open ${host.label}. Add Kute manually.';
    } else if (copied == false) {
      _step.feedback = pt
          ? 'Selecione o URL abaixo para o copiar.'
          : 'Select the URL below to copy it.';
    } else if (copied == true) {
      _step.feedback = pt ? 'URL copiado' : 'URL copied';
    }
    if (mounted) setState(() {});
  }

  Widget _address(Uri endpoint) => Row(children: [
        Expanded(
            child: SelectableText(endpoint.toString(),
                style: TextStyle(
                    fontSize: 13, color: context.colors.textSecondary))),
        IconButton(
          tooltip: _pt ? 'Copiar URL do conector' : 'Copy connector URL',
          onPressed: () async {
            final copied = await _copy(endpoint);
            if (mounted) {
              setState(() => _step.feedback = copied
                  ? (_pt ? 'URL copiado' : 'URL copied')
                  : (_pt
                      ? 'Selecione o URL para o copiar manualmente.'
                      : 'Select the URL to copy it manually.'));
            }
          },
          icon: const Icon(Icons.copy_rounded, size: 19),
        ),
      ]);

  Widget _choice(ConnectorHost host, Uri endpoint) => ListTile(
        contentPadding: EdgeInsets.zero,
        minLeadingWidth: 26,
        horizontalTitleGap: 14,
        leading: AssistantMark(host),
        title: Text(host.label,
            style: TextStyle(
                color: context.colors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: -.3)),
        trailing: Icon(
            host == ConnectorHost.chatGPT
                ? Icons.chevron_right_rounded
                : Icons.north_east_rounded,
            size: 18,
            color: context.colors.textSecondary),
        onTap: () => host == ConnectorHost.chatGPT
            ? _select(host)
            : _launch(
                host, endpoint.replace(path: '${endpoint.path}/${host.asset}')),
      );

  Widget _chatGPT(Uri resource, bool staging) {
    final pt = _pt;
    final c = context.colors;
    final name = staging ? 'Kute Staging' : 'Kute';
    final action = staging ? 'Open Kute' : 'Kute on the web';
    final textStyle =
        TextStyle(fontSize: 15, height: 1.4, color: c.textSecondary);
    final bold = TextStyle(fontWeight: FontWeight.w600, color: c.textPrimary);
    // Alternate ordinary text with the exact field and menu labels.
    Widget step(int number, List<String> parts) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$number.', style: textStyle.merge(bold)),
          const SizedBox(width: 10),
          Expanded(
              child: Text.rich(
                  TextSpan(children: [
                    for (var i = 0; i < parts.length; i++)
                      TextSpan(text: parts[i], style: i.isOdd ? bold : null),
                  ]),
                  style: textStyle)),
        ]));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      step(
          1,
          pt
              ? [
                  'No canto superior direito de Plugins, escolha ',
                  'Adicionar → Adicionar servidor MCP personalizado',
                  '.'
                ]
              : [
                  'In the top right of Plugins, choose ',
                  'Add → Add custom MCP server',
                  '.'
                ]),
      step(
          2,
          pt
              ? [
                  'Em ',
                  'Nome',
                  ', escreva ',
                  name,
                  '. Cole o endereço copiado em ',
                  'URL do servidor',
                  '. Em ',
                  'Autenticação',
                  ', escolha ',
                  'OAuth',
                  '.'
                ]
              : [
                  'Enter ',
                  name,
                  ' in ',
                  'Name',
                  '. Paste the copied URL into ',
                  'Server URL',
                  '. Set ',
                  'Authentication',
                  ' to ',
                  'OAuth',
                  '.'
                ]),
      step(
          3,
          pt
              ? [
                  'Se concordar com o aviso, marque a caixa e escolha ',
                  'Criar como plugin',
                  '. Instale e ligue o plugin. Na página da Kute, escolha ',
                  action,
                  '.'
                ]
              : [
                  'If you agree with the warning, check the box and choose ',
                  'Create as a plugin',
                  '. Install and connect the plugin. On Kute’s approval page, choose ',
                  action,
                  '.'
                ]),
      if (_step.manual) ...[
        Semantics(liveRegion: true, child: Text(_step.feedback!)),
        _address(resource),
      ],
      FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: context.ctaFill,
          foregroundColor: context.ctaOnColor,
          minimumSize: const Size.fromHeight(48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        onPressed:
            _opening ? null : () => _launch(ConnectorHost.chatGPT, resource),
        child: Text(
            pt ? 'Copiar URL e abrir o ChatGPT' : 'Copy URL and open ChatGPT',
            textAlign: TextAlign.center),
      ),
      if (_step.launched)
        TextButton(
          onPressed: () {
            widget.onBack?.call();
            _select(ConnectorHost.chatGPT, code: true);
          },
          child: Text(pt ? 'Ajuda' : 'Help',
              style: TextStyle(fontSize: 14, color: c.textSecondary)),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final endpoint = ConnectorApi.publicEndpoint;
    final c = context.colors;
    if (endpoint == null) {
      return const Text('Pairing is unavailable in this version of Kute.');
    }
    final mobile = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
    final host = _step.host;
    if (!mobile && host == null && !_step.enteringCode) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final option in ConnectorHost.available) _choice(option, endpoint),
      ]);
    }
    final resource = host == null
        ? endpoint
        : endpoint.replace(path: '${endpoint.path}/${host.asset}');
    final showCode = mobile || _step.enteringCode;
    final staging =
        endpoint.host == 'kute-staging-backend-ams-zykl3.ondigitalocean.app';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (!mobile)
        Row(children: [
          IconButton(
              tooltip: _pt ? 'Escolher assistente' : 'Choose assistant',
              onPressed: _opening
                  ? null
                  : () {
                      widget.onBack?.call();
                      if (showCode && host != null) {
                        _select(host);
                        widget.onStart?.call();
                      } else {
                        _select(null);
                      }
                    },
              icon: const Icon(Icons.arrow_back_rounded, size: 20)),
          if (host != null) ...[AssistantMark(host), const SizedBox(width: 10)],
          Expanded(
              child: Text(host?.label ?? 'Enter code',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: c.textPrimary))),
        ]),
      if (!showCode && host != null) ...[
        const SizedBox(height: 8),
        if (host == ConnectorHost.chatGPT)
          _chatGPT(resource, staging)
        else ...[
          if (_step.feedback != null && _step.manual)
            Semantics(liveRegion: true, child: Text(_step.feedback!))
          else
            Text(host == ConnectorHost.claude
                ? (staging
                    ? 'In Claude, choose Connect, then Open Kute.'
                    : host.hint)
                : host.hint),
          if (_step.manual) _address(resource),
          TextButton(
              onPressed: () {
                widget.onBack?.call();
                _select(host, code: true);
              },
              child: const Text('Enter a code')),
        ],
      ],
      if (showCode && !mobile && host == ConnectorHost.chatGPT) ...[
        const SizedBox(height: 8),
        Text(_pt
            ? 'Ao ligar o plugin no ChatGPT, abre-se a página de aprovação da Kute. ${staging ? 'Escolha “Show pairing code” nessa página para ver o código.' : 'O código aparece nessa página.'} Introduza os 12 caracteres aqui em 5 minutos. Não partilhe o código no chat.'
            : 'When you connect the plugin in ChatGPT, Kute opens an approval page. ${staging ? 'Choose “Show pairing code” on that page to see the code.' : 'The code appears on that page.'} Enter the 12 characters here within 5 minutes. Keep the code out of chat.'),
        const SizedBox(height: 14),
        if (widget.codeEntry != null) widget.codeEntry!,
        _address(resource),
      ] else if (showCode) ...[
        if (_step.feedback != null)
          Semantics(liveRegion: true, child: Text(_step.feedback!)),
        if (_step.manual) _address(resource),
        if (!mobile) const SizedBox(height: 8),
        Text([
          if (mobile) 'On a computer, choose Connect in your assistant.',
          staging
              ? 'On Kute’s approval page, choose Show pairing code to see the code.'
              : 'Use the code on Kute’s approval page.',
          'Enter the 12 characters here within 5 minutes.',
        ].join(' ')),
        const SizedBox(height: 14),
        if (widget.codeEntry != null) widget.codeEntry!,
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: const Text('Where’s my code?', style: TextStyle(fontSize: 14)),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(host?.hint ??
                'Add Kute as an MCP server in your assistant and choose OAuth.'),
            if (!_step.manual) _address(resource),
            const Text(
                'Choose Connect to open Kute’s approval page. Keep the code out of chat.'),
          ],
        ),
      ]
    ]);
  }
}

/// Use the actual provider glyphs without app buttons behind them. Only the
/// two black wordmarks need an alternate ink on charcoal.
class AssistantMark extends StatelessWidget {
  const AssistantMark(this.host, {super.key});

  final ConnectorHost host;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
        host.logo,
        width: 26,
        height: 26,
        excludeFromSemantics: true,
        colorFilter: host == ConnectorHost.chatGPT || host == ConnectorHost.grok
            ? ColorFilter.mode(context.colors.textPrimary, BlendMode.srcIn)
            : null,
      );
}
