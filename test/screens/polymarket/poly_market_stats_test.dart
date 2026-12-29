// A Predictions market's stats and its Rules and resolution sheet: only
// the pairs with data, written on the sheet's detail rows under their own
// heading, above the rules text and how the market resolves.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/screens/polymarket/components/poly_market_stats.dart';
import 'package:kute/screens/shared/components/sheet_detail_row.dart';
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/theme/app_theme.dart';

String _money(double v) => '\$${v.round()}';

Future<AppLocalizations> _l10n([String code = 'en']) =>
    AppLocalizations.delegate.load(Locale(code));

Future<void> _pump(WidgetTester tester, Widget child,
    {bool dark = false}) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, __) => MaterialApp(
      theme: ThemeData(
        splashFactory: NoSplash.splashFactory,
        fontFamily: 'Inter',
        extensions: [
          dark ? AppColorsExtension.dark() : AppColorsExtension.light()
        ],
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(children: [child]),
        ),
      ),
    ),
  ));
  await tester.pump();
}

PolymarketEvent _event({String? description, DateTime? endDate}) =>
    PolymarketEvent(
      id: 'not-a-number',
      slug: 'will-it-happen',
      title: 'Will it happen?',
      volume: 3100000,
      volume24hr: 307800,
      liquidity: 17900000,
      category: 'politics',
      conditionId: 'cond',
      description: description,
      endDate: endDate,
      outcomes: const [
        PolymarketOutcome(name: 'Yes', price: 0.45, tokenId: 'yes'),
        PolymarketOutcome(name: 'No', price: 0.55, tokenId: 'no'),
      ],
    );

void main() {
  // The app loads these with its Material localizations.
  setUpAll(initializeDateFormatting);

  group('pairs', () {
    test('all four, in order, with the app money format and a short date',
        () async {
      final stats = polyMarketStats(
        await _l10n(),
        volume24hr: 307800,
        volume: 3100000,
        liquidity: 17900000,
        endDate: DateTime(2027, 4, 5, 12),
        ended: false,
        money: _money,
        locale: 'en',
      );
      expect([for (final s in stats) s.label],
          ['24h Volume', 'Total volume', 'Liquidity', 'Ends']);
      expect([for (final s in stats) s.value],
          ['\$307800', '\$3100000', '\$17900000', 'Apr 5, 2027']);
    });

    test('a figure Polymarket has not given is left out', () async {
      final stats = polyMarketStats(
        await _l10n(),
        volume24hr: 0,
        volume: 5200,
        liquidity: 0,
        endDate: null,
        ended: false,
        money: _money,
      );
      expect([for (final s in stats) s.label], ['Total volume']);
      expect(
          polyMarketStats(
            await _l10n(),
            volume24hr: 0,
            volume: 0,
            liquidity: 0,
            endDate: null,
            ended: false,
            money: _money,
          ),
          isEmpty);
    });

    test('a resolved market reads "Ended" with its date', () async {
      final stats = polyMarketStats(
        await _l10n(),
        volume24hr: 0,
        volume: 10,
        liquidity: 0,
        endDate: DateTime(2026, 1, 2, 12),
        ended: true,
        money: _money,
        locale: 'en',
      );
      expect(stats.last.label, 'Ended');
      expect(stats.last.value, 'Jan 2, 2026');
    });

    test('Portuguese labels', () async {
      final l10n = await _l10n('pt');
      expect(l10n.polyStatsTitle, 'Estatísticas');
      expect(l10n.polyRulesAndResolution, 'Regras e resolução');
      final stats = polyMarketStats(
        l10n,
        volume24hr: 1,
        volume: 1,
        liquidity: 1,
        endDate: DateTime(2027, 4, 5, 12),
        ended: false,
        money: _money,
      );
      expect([for (final s in stats) s.label],
          ['Volume 24h', 'Volume total', 'Liquidez', 'Termina']);
    });
  });

  group('on the rules sheet', () {
    const stats = [
      PolyStat('24h Volume', '\$307.8K'),
      PolyStat('Total volume', '\$3.1M'),
      PolyStat('Liquidity', '\$17.9M'),
    ];

    testWidgets('the stats lead the sheet on its own rows, under "Stats"',
        (tester) async {
      await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showPolyRulesSheet(
              context,
              _event(
                description: 'Resolves to Yes if it happens by the date.',
                endDate: DateTime(2027, 4, 5, 12),
              ),
              stats: stats,
            ),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Stats'), findsOneWidget);
      // Three stat rows plus the four resolution rows, all the same row.
      expect(find.byType(SheetDetailRow), findsNWidgets(7));
      for (final stat in stats) {
        final row = find.ancestor(
            of: find.text(stat.label), matching: find.byType(SheetDetailRow));
        expect(row, findsOneWidget, reason: stat.label);
        expect(find.descendant(of: row, matching: find.text(stat.value)),
            findsOneWidget);
      }
      // Stats first, then the rules text, then how it resolves.
      final statsY = tester.getTopLeft(find.text('Stats')).dy;
      final aboutY = tester.getTopLeft(find.text('About')).dy;
      expect(
          tester.getTopLeft(find.text('24h Volume')).dy, greaterThan(statsY));
      expect(aboutY, greaterThan(tester.getTopLeft(find.text('Liquidity')).dy));
      expect(tester.getTopLeft(find.text('Market closes')).dy,
          greaterThan(aboutY));
      expect(find.text('Apr 5, 2027'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no stats, no heading', (tester) async {
      await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showPolyRulesSheet(context, _event()),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Stats'), findsNothing);
      expect(find.byType(SheetDetailRow), findsNWidgets(4));
    });
  });

  group('rules and resolution', () {
    testWidgets('alone, the card is one compact full-width row (founder, '
        '7 November 2026: "way too much"): the gavel, the title over when '
        'the market ends, a chevron, no preview of the rules; a tap opens '
        'the rules sheet', (tester) async {
      const rules = 'This market will resolve to "Yes" if it happens by the '
          'date.\n\nThe resolution source is the official record.';
      final event =
          _event(description: rules, endDate: DateTime(2027, 4, 1, 12));
      final l10n = await _l10n();
      await _pump(
        tester,
        Builder(
          builder: (context) => KuteActionCardGrid(cards: [
            polyRulesCard(context,
                subtitle: polyRulesCardLine(l10n,
                    endDate: event.endDate,
                    ended: false,
                    now: DateTime(2026, 11, 7, 12)),
                onTap: () => showPolyRulesSheet(context, event)),
          ]),
        ),
      );
      final card = find.byKey(kPolyRulesCardKey);
      expect(card, findsOneWidget);
      expect(tester.widget<KuteActionCard>(card).compact, isTrue);
      Finder inCard(Finder f) => find.descendant(of: card, matching: f);
      final rect = tester.getRect(card);
      // The sheet's width, inside its 16 margins.
      expect(rect.width, moreOrLessEquals(375 - 32));
      expect(inCard(find.text('Rules and resolution')), findsOneWidget);
      expect(inCard(find.text('Ends Apr 1, 2027')), findsOneWidget);
      // No preview of the rules on the card: the sheet holds them.
      expect(find.textContaining('This market will resolve'), findsNothing);
      // One row: the gavel at the left, the text beside it, the chevron at
      // the right, all level; a list row's height.
      final gavel = tester.getRect(inCard(find.byIcon(Icons.gavel_rounded)));
      final title = tester.getRect(find.text('Rules and resolution'));
      final date = tester.getRect(find.text('Ends Apr 1, 2027'));
      final chevron =
          tester.getRect(inCard(find.byIcon(Icons.chevron_right_rounded)));
      expect(gavel.width, kKuteOptionCardIconSize);
      expect(title.left, greaterThan(gavel.right));
      expect(date.top, greaterThanOrEqualTo(title.bottom));
      expect(chevron.left, greaterThan(title.right));
      expect(gavel.center.dy, moreOrLessEquals(rect.center.dy, epsilon: 1));
      expect(chevron.center.dy, moreOrLessEquals(rect.center.dy, epsilon: 1));
      expect(rect.height, inInclusiveRange(kMinInteractiveDimension, 72));
      expect(inCard(find.byType(DecoratedBox)), findsNothing);
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.byType(PolyRulesSheet), findsOneWidget);
      expect(
          find.descendant(
              of: find.byType(PolyRulesSheet),
              matching: find.textContaining('This market will resolve')),
          findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test('the card\'s line: the end in the current year, with the year '
        'otherwise, "How it resolves" with none', () async {
      final l10n = await _l10n();
      final now = DateTime(2026, 11, 4, 12);
      expect(
          polyRulesCardLine(l10n,
              endDate: DateTime(2026, 11, 5, 12), ended: false, now: now),
          'Ends Nov 5');
      expect(
          polyRulesCardLine(l10n,
              endDate: DateTime(2027, 4, 5, 12), ended: false, now: now),
          'Ends Apr 5, 2027');
      expect(
          polyRulesCardLine(l10n,
              endDate: DateTime(2026, 11, 1, 12), ended: true, now: now),
          'Ended Nov 1');
      // A past date on a market still trading says nothing about it.
      expect(
          polyRulesCardLine(l10n,
              endDate: DateTime(2026, 11, 1, 12), ended: false, now: now),
          'How it resolves');
      expect(polyRulesCardLine(l10n, endDate: null, ended: false, now: now),
          'How it resolves');
      // In the user's language, the date in its own format.
      final de = await _l10n('de');
      expect(
          polyRulesCardLine(de,
              endDate: DateTime(2026, 11, 5, 12),
              ended: false,
              locale: 'de',
              now: now),
          'Endet am 5. Nov.');
    });

    testWidgets('the sheet holds the rules text and how the market resolves',
        (tester) async {
      await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showPolyRulesSheet(
              context,
              _event(
                description: 'Resolves to Yes if it happens by the date.',
                endDate: DateTime(2027, 4, 5, 12),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Rules and resolution'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Resolves to Yes if it happens by the date.'),
          findsOneWidget);
      expect(find.text('Resolution'), findsNWidgets(2));
      expect(find.byType(SheetDetailRow), findsNWidgets(4));
      expect(find.text('Market closes'), findsOneWidget);
      expect(find.text('Apr 5, 2027'), findsOneWidget);
      expect(find.text('Winners paid \$1.00 per share'), findsOneWidget);
    });

    testWidgets('a market with no rules text and no date still reads',
        (tester) async {
      await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showPolyRulesSheet(context, _event()),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('About'), findsNothing);
      expect(find.text('Date TBD'), findsOneWidget);
    });
  });
}
