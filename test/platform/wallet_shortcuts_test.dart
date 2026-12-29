import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/platform/wallet_shortcuts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('kute/shortcuts');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  test('only read destinations open after unlock', () async {
    final shortcuts = WalletShortcuts(() {})..attach();
    addTearDown(shortcuts.detach);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final queue = ['bitcoin', 'dollars', 'pay', 'https://example.test/'];
    final routes = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'take');
      expect(call.arguments, isNull);
      return queue.removeAt(0);
    });
    await shortcuts.take(() => false, routes.add);
    expect(queue.length, 4);
    while (queue.isNotEmpty) {
      await shortcuts.take(() => true, routes.add);
    }
    expect(routes, ['/home', '/usd']);
  });

  test('lock during native request cancels navigation', () async {
    final shortcuts = WalletShortcuts(() {})..attach();
    addTearDown(shortcuts.detach);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final value = Completer<String>();
    messenger.setMockMethodCallHandler(channel, (call) => value.future);
    final routes = <String>[];
    var unlocked = true;
    final pending = shortcuts.take(() => unlocked, routes.add);
    unlocked = false;
    value.complete('dollars');
    await pending;
    expect(routes, isEmpty);
  });
}
