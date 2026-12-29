import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/screens/settings/connector_setup.dart';
import 'package:kute/theme/app_theme.dart';

void main() {
  final desktop = TargetPlatformVariant.only(TargetPlatform.macOS);
  const public = 'https://backend.test:8443/mcp';
  final launches = <Uri>[];
  final copies = <String>[];

  Future<void> setup(WidgetTester tester,
      {bool clipboard = true,
      bool browser = true,
      bool staging = false,
      String language = 'en',
      VoidCallback? onStart}) async {
    launches.clear();
    copies.clear();
    dotenv.loadFromString(
        envString: staging
            ? 'BACKEND=https://kute-staging-backend-ams-zykl3.ondigitalocean.app'
            : 'BACKEND=https://backend.test:8443/api/v1');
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
    await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(language),
        theme: ThemeData(extensions: [AppColorsExtension.light()]),
        home: Scaffold(
            body: SingleChildScrollView(
                child: ConnectorSetup(
                    onStart: onStart,
                    codeEntry: const TextField(),
                    open: (uri) async {
                      launches.add(uri);
                      return browser;
                    })))));
    await tester.pumpAndSettle();
  }

  Future<void> start(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    expect(find.text('Review request'), findsNothing);
    if (label == 'ChatGPT') {
      expect(find.text('Help'), findsNothing);
      expect(find.textContaining('Show pairing code'), findsNothing);
      await tester.tap(find.text('Copy URL and open ChatGPT'));
      await tester.pumpAndSettle();
      expect(find.text('Help'), findsOneWidget);
    } else {
      expect(find.text('Enter a code'), findsOneWidget);
    }
    expect(find.byType(TextField), findsNothing);
  }

  testWidgets(
      'ChatGPT shows instructions before launching and keeps Help secondary',
      (tester) async {
    var started = 0;
    await setup(tester, staging: true, onStart: () => started++);
    expect(
        find.byType(ListTile), findsNWidgets(ConnectorHost.available.length));
    expect(find.text('ChatGPT'), findsOneWidget);
    expect(find.text('Claude'), findsOneWidget);
    expect(find.text('Review request'), findsNothing);
    expect(find.text('Enter a code'), findsNothing);
    expect(find.textContaining('OAuth'), findsNothing);
    expect(find.textContaining('code'), findsNothing);
    expect(launches, isEmpty);
    expect(started, 0);
    await tester.tap(find.text('ChatGPT'));
    await tester.pumpAndSettle();
    expect(launches, isEmpty);
    expect(copies, isEmpty);
    expect(started, 0);
    for (final n in ['1.', '2.', '3.']) {
      expect(find.text(n), findsOneWidget);
    }
    for (final text in [
      'Add → Add custom MCP server',
      'Name',
      'Kute Staging',
      'Server URL',
      'Authentication',
      'OAuth',
      'Create as a plugin',
      'Open Kute'
    ]) {
      final label = tester.widget<Text>(find.textContaining(text));
      final span = label.textSpan! as TextSpan;
      expect(
          span.children!.whereType<TextSpan>().any(
              (s) => s.text == text && s.style?.fontWeight == FontWeight.w600),
          isTrue);
    }
    expect(find.text('Help'), findsNothing);
    expect(find.textContaining('Show pairing code'), findsNothing);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Copy URL and open ChatGPT'));
    await tester.pumpAndSettle();
    expect(started, 1);
    expect(launches.single.toString(), 'https://chatgpt.com/plugins');
    expect(copies, [
      'https://kute-staging-backend-ams-zykl3.ondigitalocean.app/mcp/chatgpt'
    ]);
    expect(find.textContaining('custom MCP server'), findsOneWidget);
    expect(find.textContaining('Show pairing code'), findsNothing);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Help'));
    await tester.pumpAndSettle();
    expect(find.textContaining('5 minutes'), findsOneWidget);
    expect(find.textContaining('Show pairing code'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    await tester.tap(find.byTooltip('Choose assistant'));
    await tester.pumpAndSettle();
    expect(find.text('ChatGPT'), findsOneWidget);
    expect(find.text('Help'), findsOneWidget);
    expect(launches, hasLength(1));
  }, variant: desktop);

  testWidgets(
      'Portuguese directions match the ChatGPT plugin form on a narrow screen',
      (tester) async {
    tester.view.physicalSize = const Size(320, 650);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await setup(tester, language: 'pt', staging: true);
    await tester.tap(find.text('ChatGPT'));
    await tester.pumpAndSettle();
    expect(launches, isEmpty);
    expect(copies, isEmpty);
    for (final text in [
      'Adicionar → Adicionar servidor MCP personalizado',
      'Nome',
      'Kute Staging',
      'URL do servidor',
      'Autenticação',
      'OAuth',
      'Criar como plugin',
      'Open Kute'
    ]) {
      expect(find.textContaining(text), findsOneWidget);
    }
    final launch = find.text('Copiar URL e abrir o ChatGPT');
    await tester.ensureVisible(launch);
    await tester.tap(launch);
    await tester.pumpAndSettle();
    expect(launches.single.toString(), 'https://chatgpt.com/plugins');
    expect(copies.single, endsWith('/mcp/chatgpt'));
    expect(find.textContaining('Show pairing code'), findsNothing);
    expect(find.byType(TextField), findsNothing);
    await tester.ensureVisible(find.text('Ajuda'));
    await tester.tap(find.text('Ajuda'));
    await tester.pumpAndSettle();
    expect(find.textContaining('página de aprovação'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: desktop);

  testWidgets('Claude prefills the public endpoint without touching clipboard',
      (tester) async {
    await setup(tester);
    await start(tester, 'Claude');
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
    expect(find.text('Claude'), findsOneWidget);
  }, variant: desktop);

  testWidgets(
      'ChatGPT, Gemini and Grok open their setup pages with only the URL copied',
      (tester) async {
    await setup(tester);
    for (final label in ['ChatGPT', 'Gemini', 'Grok']) {
      if (!ConnectorHost.available.any((h) => h.label == label)) {
        expect(find.text(label), findsNothing);
        continue;
      }
      await start(tester, label);
      expect(copies.last, '$public/${label.toLowerCase()}');
      await tester.tap(find.byTooltip('Choose assistant'));
      await tester.pumpAndSettle();
    }
    expect(launches.map((u) => u.toString()), [
      'https://chatgpt.com/plugins',
      if (ConnectorHost.available.contains(ConnectorHost.gemini))
        'https://gemini.google.com/apps',
      if (ConnectorHost.available.contains(ConnectorHost.grok))
        'https://grok.com/connectors',
    ]);
    expect(copies, [
      '$public/chatgpt',
      if (ConnectorHost.available.contains(ConnectorHost.gemini))
        '$public/gemini',
      if (ConnectorHost.available.contains(ConnectorHost.grok)) '$public/grok'
    ]);
  }, variant: desktop);

  testWidgets('a blocked clipboard keeps the URL selectable', (tester) async {
    await setup(tester, clipboard: false);
    await start(tester, 'ChatGPT');
    await tester.pumpAndSettle();
    expect(launches, hasLength(1));
    expect(find.text('URL copied'), findsNothing);
    expect(find.text('$public/chatgpt'), findsOneWidget);
  }, variant: desktop);

  testWidgets('a blocked launch keeps manual setup available', (tester) async {
    await setup(tester, browser: false);
    await start(tester, 'Claude');
    await tester.pumpAndSettle();
    expect(find.textContaining('Couldn’t open Claude'), findsOneWidget);
    expect(find.text('$public/claude'), findsOneWidget);
    expect(copies, isEmpty);
  }, variant: desktop);

  testWidgets('phone users get computer and scan guidance instead of a launch',
      (tester) async {
    await setup(tester);
    expect(find.textContaining('On a computer'), findsOneWidget);
    expect(find.textContaining('Connect with '), findsNothing);
    expect(launches, isEmpty);
    expect(copies, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
