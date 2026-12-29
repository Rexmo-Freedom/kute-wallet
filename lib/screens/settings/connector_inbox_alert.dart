import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/screens/settings/connected_ais.dart';
import 'package:kute/services/connector/connector_inbox.dart';

/// This is below the lock overlay and above the wallet pages. Only a tap can
/// bring up the authenticated inbox. Never interrupt a task with a modal.
class ConnectorInboxAlert extends ConsumerStatefulWidget {
  const ConnectorInboxAlert({super.key, required this.openInbox});
  final VoidCallback openInbox;
  @override
  ConsumerState<ConnectorInboxAlert> createState() => _AlertState();
}

class _AlertState extends ConsumerState<ConnectorInboxAlert> {
  String? _seen;
  @override
  Widget build(BuildContext context) {
    final ids = ref.watch(connectorInboxProvider);
    final key = ids.join(',');
    if (ids.isEmpty) _seen = null;
    if (ids.isEmpty || key == _seen) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Positioned(
        top: 0,
        left: 12,
        right: 12,
        child: SafeArea(
            bottom: false,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: ValueListenableBuilder<bool>(
                  valueListenable: ConnectedAIs.showing,
                  builder: (context, visible, _) => visible
                      ? const SizedBox.shrink()
                      : Material(
                          color: theme.colorScheme.surfaceContainerHigh,
                          elevation: 2,
                          borderRadius: BorderRadius.circular(16),
                          child: Row(children: [
                            const SizedBox(width: 14),
                            const Icon(Icons.notifications_none_rounded,
                                size: 21),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Semantics(
                                    liveRegion: true,
                                    child: Text(
                                        ids.length == 1
                                            ? 'New request in Kute'
                                            : '${ids.length} requests in Kute',
                                        style: theme.textTheme.titleSmall))),
                            TextButton(
                                onPressed: () {
                                  setState(() => _seen = key);
                                  widget.openInbox();
                                },
                                child: const Text('Open')),
                            IconButton(
                                tooltip: 'Hide alert',
                                onPressed: () => setState(() => _seen = key),
                                icon:
                                    const Icon(Icons.close_rounded, size: 18)),
                          ])),
                ),
              ),
            )));
  }
}
