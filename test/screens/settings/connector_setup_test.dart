import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/settings/connector_setup.dart';

void main() {
  final desktop = TargetPlatformVariant.only(TargetPlatform.macOS);
  const public = 'https://backend.test:8443/mcp';
  final launches = <Uri>[];
  final copies = <String>[];

  Future<void> setup(WidgetTester tester,
      {bool clipboard = true, bool browser = true}) async {
    launches.clear();
    copies.clear();
    dotenv.loadFromString(
        envString: 'BACKEND=https://backend.test:8443/api/v1');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        if (!clipboard) throw PlatformException(code: 'denied');
        copies.add((call.arguments as Map)['text'] as String);
      }
      return null;
    });
    addTearDown(() =>
        messenger.setMockMethodCallHandler(SystemChannels.platform, null));
    await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: SingleChildScrollView(child: ConnectorSetup(open: (uri) async {
      launches.add(uri);
      return browser;
    })))));
    await tester.pumpAndSettle();
  }

  testWidgets('Claude prefills the public endpoint without touching clipboard',
      (tester) async {
    await setup(tester);
    await tester.tap(find.text('Connect with Claude'));
    await tester.pumpAndSettle();
    final uri = launches.single;
    expect(uri.origin, 'https://claude.ai');
    expect(uri.path, '/customize/connectors');
    expect(uri.queryParameters, {
      'modal': 'add-custom-connector',
      'connectorName': 'Kute',
      'connectorUrl': '$public/claude',
    });
    expect(copies, isEmpty);
    expect(find.text('Connect with Claude'), findsOneWidget);
  }, variant: desktop);

  testWidgets(
      'ChatGPT, Gemini and Grok open their setup pages with only the URL copied',
      (tester) async {
    await setup(tester);
    for (final label in ['ChatGPT', 'Gemini', 'Grok']) {
      await tester.tap(find.text('Connect with $label'));
      await tester.pumpAndSettle();
      expect(
          find.textContaining(
              'URL copied. Paste it in the server URL field in $label'),
          findsOneWidget);
    }
    expect(launches.map((u) => u.toString()), [
      'https://chatgpt.com/plugins',
      'https://gemini.google.com/apps',
      'https://grok.com/connectors',
    ]);
    expect(copies, ['$public/chatgpt', '$public/gemini', '$public/grok']);
  }, variant: desktop);

  testWidgets('a blocked clipboard keeps the URL selectable', (tester) async {
    await setup(tester, clipboard: false);
    await tester.tap(find.text('Connect with ChatGPT'));
    await tester.pumpAndSettle();
    expect(launches, hasLength(1));
    expect(find.text('URL copied'), findsNothing);
    expect(find.text('$public/chatgpt'), findsOneWidget);
  }, variant: desktop);

  testWidgets('a blocked launch keeps manual setup available', (tester) async {
    await setup(tester, browser: false);
    await tester.tap(find.text('Connect with Claude'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Couldn’t open Claude'), findsOneWidget);
    expect(find.text('$public/claude'), findsOneWidget);
    expect(copies, isEmpty);
  }, variant: desktop);

  testWidgets('phone users get computer and scan guidance instead of a launch',
      (tester) async {
    await setup(tester);
    expect(find.textContaining('Open Kute on the web'), findsOneWidget);
    expect(find.textContaining('Connect with '), findsNothing);
    expect(launches, isEmpty);
    expect(copies, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
