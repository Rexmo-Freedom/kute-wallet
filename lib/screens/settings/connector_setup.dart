import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:url_launcher/url_launcher.dart';

enum ConnectorHost {
  claude('Claude', 'claude', 'Kute’s name and URL are filled in for you.'),
  chatGPT('ChatGPT', 'chatgpt',
      'Copies the URL. In Plugins, choose + → Add custom MCP server.'),
  gemini('Gemini', 'gemini',
      'Copies the URL. In Connected Apps, choose Add a custom app if available.'),
  grok('Grok', 'grok', 'Copies the URL. Choose New Connector → Custom.');

  const ConnectorHost(this.label, this.asset, this.hint);
  final String label, asset, hint;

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

/// Starts setup in the assistant. Only Kute's public endpoint leaves the
/// app. The separate pairing and consent screens own all wallet access.
class ConnectorSetup extends StatefulWidget {
  const ConnectorSetup({super.key, this.open = _openBrowser});
  final Future<bool> Function(Uri) open;

  @override
  State<ConnectorSetup> createState() => _ConnectorSetupState();
}

class _ConnectorSetupState extends State<ConnectorSetup> {
  String? _feedback;
  bool _opening = false;
  Uri? _manual;

  Future<bool> _copy(Uri endpoint) async {
    try {
      await Clipboard.setData(ClipboardData(text: endpoint.toString()));
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _launch(ConnectorHost host, Uri endpoint) async {
    if (_opening) return;
    setState(() {
      _opening = true;
      _feedback = null;
      _manual = null;
    });
    // Both calls must start in the original user gesture for browser
    // clipboard and popup permissions. Claude needs no clipboard access.
    final resource = endpoint.replace(path: '${endpoint.path}/${host.asset}');
    final copy = host == ConnectorHost.claude ? null : _copy(resource);
    final target = host.setupUri(resource);
    bool opened;
    try {
      opened = await widget.open(target);
    } catch (_) {
      opened = false;
    }
    final copied = await copy;
    if (!mounted) return;
    setState(() {
      _opening = false;
      _manual = !opened || copied == false ? resource : null;
      _feedback = !opened
          ? 'Couldn’t open ${host.label}. Go to ${target.host}${target.path} and add Kute manually.'
          : copied == false
              ? 'Copy the URL below and paste it in ${host.label}.'
              : copied == true
                  ? 'URL copied. Paste it in the server URL field in ${host.label} and choose OAuth.'
                  : 'Confirm the connector in Claude, then review access in Kute.';
    });
  }

  Widget _address(Uri endpoint) => Row(children: [
        Expanded(child: SelectableText(endpoint.toString())),
        IconButton(
          tooltip: 'Copy connector URL',
          onPressed: () async {
            final copied = await _copy(endpoint);
            if (mounted) {
              setState(() => _feedback = copied
                  ? 'URL copied'
                  : 'Select the URL to copy it manually.');
            }
          },
          icon: const Icon(Icons.copy_rounded, size: 20),
        ),
      ]);

  @override
  Widget build(BuildContext context) {
    final endpoint = ConnectorApi.publicEndpoint;
    if (endpoint == null) {
      return const Text('This build has no secure connector URL.');
    }
    final mobile = defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (mobile)
        const Text(
            'Open Kute on the web from a computer and choose “Connect your own AI”. You can scan the QR code here.')
      else ...[
        const Text(
            'Ask about your wallet in your assistant. You choose what it can read. No API key needed.'),
        const SizedBox(height: 8),
        for (final host in ConnectorHost.values)
          ListTile(
            contentPadding: EdgeInsets.zero,
            horizontalTitleGap: 12,
            minLeadingWidth: 32,
            leading: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(9)),
              child: SvgPicture.asset(host.logo, width: 20, height: 20),
            ),
            title: Text('Connect with ${host.label}',
                style: theme.textTheme.titleSmall),
            subtitle: Text(host.hint, style: theme.textTheme.bodySmall),
            trailing: const Icon(Icons.north_east_rounded, size: 18),
            onTap: _opening ? null : () => _launch(host, endpoint),
          ),
      ],
      if (_feedback != null)
        Semantics(liveRegion: true, child: Text(_feedback!)),
      if (_manual != null) _address(_manual!),
      ExpansionTile(
        title: const Text('Connect by URL'),
        tilePadding: EdgeInsets.zero,
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        childrenPadding: const EdgeInsets.only(bottom: 14),
        children: [
          const Text(
              '1. In your assistant, add a remote MCP connector named Kute. Paste this URL and choose OAuth. Only assistants registered with Kute can connect.'),
          _address(endpoint),
          const SizedBox(height: 8),
          const Text(
              '2. On the Kute page, open the web wallet or use the code here within 5 minutes.'),
          const SizedBox(height: 12),
          const Text(
              '3. Review the assistant, wallet, permissions and expiry. Return to the browser and select “Continue after approving”.'),
          const SizedBox(height: 12),
          const Text(
              'Only Dollars is selected by default. Access lasts 15 minutes unless you choose 24 hours. Use Disconnect here to stop access. The assistant may keep previous answers.'),
          const SizedBox(height: 12),
          const Text(
              'No API key is needed. Keep your code, PIN and recovery phrase out of chat. Assistants cannot trade or move money.'),
        ],
      ),
    ]);
  }
}
