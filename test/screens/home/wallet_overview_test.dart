import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/screens/shared/sal_sprite.dart';

const _btc = '0.01234567 BTC';
const _usd = r'$12,450.00';
const _bodyKey = ValueKey('wallet-test-body');

/// Exercise the production layout independently of wallet sync and trading
/// services. Only the data and the actions behind each control are fixtures.
Future<List<String>> _show(WidgetTester tester, Size size,
    {double scale = 1, bool dark = false, String language = 'en'}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  final taps = <String>[];
  await tester.pumpWidget(ScreenUtilInit(
    designSize: KuteLayout.designSizeFor(size),
    builder: (_, __) => MaterialApp(
      theme: ThemeData(
        fontFamily: 'Inter',
        brightness: dark ? Brightness.dark : Brightness.light,
        extensions: [
          dark ? AppColorsExtension.dark() : AppColorsExtension.light()
        ],
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(language),
      home: Builder(
          builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: Scaffold(
                  body: SafeArea(
                    child: WalletFrame(
                      header:
                          const SizedBox(height: 48, child: Text('Personal')),
                      onHome: () => taps.add('home'),
                      onMore: () => taps.add('more'),
                      onScan: () => taps.add('scan'),
                      onActivity: () => taps.add('activity'),
                      onBitcoin: () => taps.add('bitcoinNav'),
                      onDollars: () => taps.add('dollarsNav'),
                      body: ListView(
                        key: _bodyKey,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        children: [
                          WalletBalances(
                            bitcoin: const WalletFigure(
                                value: _btc, detail: '£456.23'),
                            dollars: const WalletFigure(
                                value: _usd,
                                detail: r'Available $8,200 · Invested $4,250'),
                            onBitcoin: () => taps.add('bitcoin'),
                            onDollars: () => taps.add('dollars'),
                          ),
                          const SizedBox(height: 24),
                          WalletActions(
                            send: () => taps.add('send'),
                            receive: () => taps.add('receive'),
                            convert: () => taps.add('convert'),
                          ),
                          const SizedBox(height: 1000),
                        ],
                      ),
                    ),
                  ),
                ),
              )),
    ),
  ));
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
  return taps;
}

void main() {
  setUpAll(() async {
    final font = FontLoader('Inter');
    for (final weight in ['Regular', 'SemiBold', 'Bold']) {
      font.addFont(rootBundle.load('lib/assets/fonts/Inter-$weight.ttf'));
    }
    await font.load();
  });

  for (final size in const [
    Size(320, 568),
    Size(402, 874),
    Size(430, 932),
    Size(599, 820),
    Size(600, 820),
    Size(820, 1180)
  ]) {
    testWidgets('Wallet balances and persistent three-button dock at $size',
        (tester) async {
      final taps = await _show(tester, size, dark: size.width >= 430);
      final btc = tester.getRect(find.text('Bitcoin'));
      final usd = tester.getRect(find.text('Dollars'));
      if (size.width == 320) {
        expect(usd.top, greaterThan(btc.bottom));
      } else {
        expect(usd.top, closeTo(btc.top, 1));
        expect(usd.left, greaterThan(btc.right));
      }
      final body = tester.getRect(find.byKey(_bodyKey));
      final dock = tester.getRect(find.byTooltip('Scan'));
      expect(dock.top, greaterThanOrEqualTo(body.bottom));
      final left = tester.getRect(find.byTooltip('Home')).left;
      final right = tester.getRect(find.byTooltip('More')).right;
      expect((left + right) / 2, closeTo(size.width / 2, 1));
      expect(dock.left, greaterThan(left));
      expect(dock.right, lessThan(right));
      expect(find.byType(WalletMoreGlyph), findsOneWidget);
      expect(find.byType(SalSprite), findsOneWidget);
      expect(
          find.descendant(
              of: find.byType(WalletActions),
              matching: find.byType(CircleAvatar)),
          findsNothing);
      for (final label in [_btc, _usd, 'Send', 'Receive', 'Convert']) {
        final target = find.text(label);
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
      }
      await tester.drag(find.byKey(_bodyKey), const Offset(0, -240));
      await tester.pumpAndSettle();
      expect(tester.getRect(find.byTooltip('Scan')), dock);
      for (final label in ['Home', 'Scan', 'More']) {
        await tester.tap(find.byTooltip(label));
      }
      await tester.pumpAndSettle();
      expect(taps, [
        'bitcoin',
        'dollars',
        'send',
        'receive',
        'convert',
        'home',
        'scan',
        'more'
      ]);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
      'Large text in Portuguese stacks balances and keeps actions reachable',
      (tester) async {
    final taps =
        await _show(tester, const Size(390, 844), scale: 1.8, language: 'pt');
    expect(tester.getTopLeft(find.text(_usd)).dy,
        greaterThan(tester.getBottomLeft(find.text(_btc)).dy));
    final buttons = find.descendant(
        of: find.byType(WalletActions), matching: find.byType(TextButton));
    expect(buttons, findsNWidgets(3));
    for (var i = 0; i < 3; i++) {
      await tester.ensureVisible(buttons.at(i));
      await tester.pumpAndSettle();
      await tester.tap(buttons.at(i));
    }
    await tester.tap(find.byTooltip('Mais'));
    await tester.pumpAndSettle();
    expect(taps, ['send', 'receive', 'convert', 'more']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Rotating an iPad changes navigation while keeping both balances',
      (tester) async {
    final taps = await _show(tester, const Size(820, 1180));
    await tester.tap(find.byTooltip('Scan'));
    tester.view.physicalSize = const Size(1180, 820);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Scan'), findsNothing);
    expect(find.text(_btc), findsOneWidget);
    expect(find.text(_usd), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, 'Activity'));
    tester.view.physicalSize = const Size(820, 1180);
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNothing);
    await tester.tap(find.byTooltip('More'));
    expect(taps, ['scan', 'activity', 'more']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Landscape tablet uses a left rail with shortcuts',
      (tester) async {
    final taps = await _show(tester, const Size(1024, 768));
    final body = tester.getRect(find.byKey(_bodyKey));
    for (final label in [
      'Home',
      'Bitcoin',
      'Dollars',
      'Activity',
      'Scan',
      'More'
    ]) {
      final target = find.byTooltip(label);
      expect(tester.getRect(target).right, lessThan(body.left));
      await tester.tap(target);
    }
    expect(
        taps, ['home', 'bitcoinNav', 'dollarsNav', 'activity', 'scan', 'more']);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Desktop sidebar collapses and expands without stretching balances',
      (tester) async {
    final taps = await _show(tester, const Size(1440, 900), dark: true);
    final sidebar = find.byIcon(Icons.view_sidebar_outlined);
    final body = tester.getRect(find.byKey(_bodyKey));
    expect(body.width, lessThanOrEqualTo(744));
    for (final label in [
      'Home',
      'Bitcoin',
      'Dollars',
      'Activity',
      'Scan',
      'More'
    ]) {
      final target = find.widgetWithText(ListTile, label);
      expect(tester.getRect(target).right, lessThan(body.left));
      await tester.tap(target);
    }
    await tester.tap(sidebar);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byKey(_bodyKey)).width, body.width);
    expect(find.text('Activity'), findsNothing);
    await tester.tap(find.byTooltip('Activity'));
    await tester.tap(sidebar);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byKey(_bodyKey)), body);
    expect(find.text('Activity'), findsOneWidget);
    expect(taps, [
      'home',
      'bitcoinNav',
      'dollarsNav',
      'activity',
      'scan',
      'more',
      'activity'
    ]);
    expect(tester.takeException(), isNull);
  });
}
