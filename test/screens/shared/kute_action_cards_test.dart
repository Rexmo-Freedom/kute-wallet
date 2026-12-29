// The shared big-square action cards (kute_action_cards.dart): the grid's
// layouts for one to four cards (as tall as their content, no floor; the
// lone card or an odd last one full width and compact, the visual at its
// left and a chevron at its right), a disabled card's badge, and the
// full-width flat market and position options.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/theme/app_theme.dart';

KuteActionCard _card(String title, {String? sub, VoidCallback? onTap,
        String? badge}) =>
    KuteActionCard(
      key: ValueKey('card-$title'),
      visual: const Icon(Icons.star_rounded, size: 40),
      title: title,
      subtitle: sub,
      badge: badge,
      onTap: onTap,
    );

Future<void> _pump(WidgetTester tester, List<KuteActionCard> cards,
    {KuteActionCard? lead, bool oneLineTitles = false}) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(430, 932),
    builder: (_, __) => MaterialApp(
      theme: ThemeData(extensions: [AppColorsExtension.light()]),
      home: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            KuteActionCardGrid(
                cards: cards, lead: lead, oneLineTitles: oneLineTitles)
          ],
        ),
      ),
    ),
  ));
  await tester.pump();
}

Rect _r(WidgetTester tester, String title) =>
    tester.getRect(find.byKey(ValueKey('card-$title')));

void main() {
  Finder chevronOf(String title) => find.descendant(
      of: find.byKey(ValueKey('card-$title')),
      matching: find.byIcon(Icons.chevron_right_rounded));

  testWidgets(
      'one card is full width and compact (founder: "no need to be as '
      'big"): the visual at its left, the title over its line beside it, a '
      'chevron at its right; as tall as that, no taller', (tester) async {
    var taps = 0;
    await _pump(tester, [
      _card('Also sends to', sub: 'USDC, USDT, ETH and 19 more',
          onTap: () => taps++),
    ]);
    final a = _r(tester, 'Also sends to');
    expect(a.left, moreOrLessEquals(20));
    expect(a.width, moreOrLessEquals(390));
    final visual = tester.getRect(find.descendant(
        of: find.byKey(const ValueKey('card-Also sends to')),
        matching: find.byIcon(Icons.star_rounded)));
    final title = tester.getRect(find.text('Also sends to'));
    final line = tester.getRect(find.text('USDC, USDT, ETH and 19 more'));
    final chevron = tester.getRect(chevronOf('Also sends to'));
    // The visual inside the padding and the hairline, at the left; the
    // text beside it, the title over its line; the chevron at the right.
    expect(visual.left - a.left, moreOrLessEquals(kKuteActionCardPadding + 1));
    expect(title.left, greaterThanOrEqualTo(visual.right));
    expect(line.top, greaterThanOrEqualTo(title.bottom));
    expect(line.left, moreOrLessEquals(title.left));
    expect(a.right - chevron.right,
        moreOrLessEquals(kKuteActionCardPadding + 1));
    expect(chevron.center.dy, moreOrLessEquals(a.center.dy, epsilon: 1));
    // As tall as its taller side (the 40 visual or the text) and the
    // padding, nothing more: far from a square across the whole width.
    final content = math.max(kKuteActionCardVisualSlot, line.bottom - title.top);
    expect(a.height,
        moreOrLessEquals(content + 2 * (kKuteActionCardPadding + 1),
            epsilon: 1));
    expect(a.height, lessThan(100));
    expect(
        tester.getSemantics(find.byKey(const ValueKey('card-Also sends to'))),
        matchesSemantics(
            label: 'Also sends to, USDC, USDT, ETH and 19 more',
            isButton: true));
    await tester.tap(find.byKey(const ValueKey('card-Also sends to')));
    await tester.pumpAndSettle();
    expect(taps, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'the lone card\'s words wrap whole beside the visual, the card grows '
      'with them; a disabled lone card reads its badge in the chevron\'s '
      'place', (tester) async {
    const long = 'A line long enough that it needs a second line and a '
        'third one beside the visual at this width, never cut';
    await _pump(tester, [_card('Lone', sub: long, badge: 'SOON')]);
    final a = _r(tester, 'Lone');
    final text = tester.widget<Text>(find.text(long));
    expect(text.maxLines, isNull);
    expect(text.overflow, isNull);
    expect(tester.getRect(find.text(long)).bottom,
        lessThanOrEqualTo(a.bottom - kKuteActionCardPadding));
    expect(a.height, greaterThan(kKuteActionCardVisualSlot + 2 * kKuteActionCardPadding + 2));
    expect(find.text('SOON'), findsOneWidget);
    expect(chevronOf('Lone'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'two squares are as tall as their content, the taller one setting the '
      'row: no floor, no half-empty card', (tester) async {
    await _pump(tester, [
      _card('A', sub: 'One line', onTap: () {}),
      _card('B', sub: 'Two', onTap: () {}),
    ]);
    final a = _r(tester, 'A');
    final line = tester.getRect(find.text('One line'));
    expect(a.bottom - line.bottom,
        moreOrLessEquals(kKuteActionCardPadding + 1, epsilon: 1));
    expect(a.height, lessThan(170));
    expect(chevronOf('A'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('two cards: equal, side by side, 12 apart, equally tall',
      (tester) async {
    await _pump(tester, [
      _card('A', sub: 'One line', onTap: () {}),
      _card('B', sub: 'A longer line that takes two lines here', onTap: () {}),
    ]);
    final a = _r(tester, 'A');
    final b = _r(tester, 'B');
    expect(a.top, b.top);
    expect(a.width, moreOrLessEquals(b.width));
    expect(a.height, b.height);
    expect(b.left - a.right, moreOrLessEquals(12));
  });

  testWidgets(
      'a lead card goes on top, full width, larger than the cards under it '
      '(a larger title, its chevron); two under it are squares, one is '
      'compact full width, none leaves it alone', (tester) async {
    await _pump(tester, [_card('Dollars'), _card('Wallet')],
        lead: _card('Bitcoin', sub: 'Bitcoin and Lightning'));
    final top = _r(tester, 'Bitcoin');
    expect(top.width, moreOrLessEquals(390));
    expect(chevronOf('Bitcoin'), findsOneWidget);
    final a = _r(tester, 'Dollars'), b = _r(tester, 'Wallet');
    expect(a.top, greaterThan(top.bottom));
    expect(a.top, moreOrLessEquals(b.top));
    expect(a.width, moreOrLessEquals(b.width));
    expect(chevronOf('Dollars'), findsNothing);
    double size(String title) =>
        tester.widget<Text>(find.text(title)).style!.fontSize!;
    expect(size('Bitcoin'), greaterThan(size('Dollars')));

    await _pump(tester, [_card('Dollars')], lead: _card('Bitcoin'));
    expect(_r(tester, 'Dollars').width, moreOrLessEquals(390));
    expect(chevronOf('Dollars'), findsOneWidget);
    expect(_r(tester, 'Dollars').height,
        lessThan(_r(tester, 'Bitcoin').height));

    await _pump(tester, const [], lead: _card('Bitcoin'));
    expect(_r(tester, 'Bitcoin').width, moreOrLessEquals(390));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'oneLineTitles: two squares where both titles read on one line, else '
      'two compact full-width cards, never a squeezed font', (tester) async {
    await _pump(tester, [_card('Bitcoin'), _card('Wallet')],
        oneLineTitles: true);
    expect(_r(tester, 'Bitcoin').top, moreOrLessEquals(_r(tester, 'Wallet').top));
    expect(_r(tester, 'Bitcoin').right, lessThan(_r(tester, 'Wallet').left));

    const long = 'From another wallet or exchange';
    await _pump(tester, [_card('Bitcoin'), _card(long)], oneLineTitles: true);
    final a = _r(tester, 'Bitcoin'), b = _r(tester, long);
    expect(b.top, greaterThan(a.bottom));
    for (final r in [a, b]) {
      expect(r.width, moreOrLessEquals(390));
    }
    expect(chevronOf('Bitcoin'), findsOneWidget);
    expect(chevronOf(long), findsOneWidget);
    // The same title size as ever.
    expect(tester.widget<Text>(find.text(long)).style!.fontSize,
        tester.widget<Text>(find.text('Bitcoin')).style!.fontSize);

    // Without the rule the long title wraps in its square, as before.
    await _pump(tester, [_card('Bitcoin'), _card(long)]);
    expect(_r(tester, 'Bitcoin').top, moreOrLessEquals(_r(tester, long).top));
    expect(tester.takeException(), isNull);
  });

  testWidgets('three short labels sit three across', (tester) async {
    await _pump(tester, [
      _card('Buy', onTap: () {}),
      _card('Send', onTap: () {}),
      _card('Get', onTap: () {}),
    ]);
    final a = _r(tester, 'Buy');
    final c = _r(tester, 'Get');
    expect(a.top, c.top);
    expect(c.left, greaterThan(_r(tester, 'Send').right));
  });

  testWidgets('three labels that do not fit: two over one full width',
      (tester) async {
    await _pump(tester, [
      _card('Send the market', sub: 'A link they can open, with your code',
          onTap: () {}),
      _card('Send this prediction', sub: 'They get your pick, ready to place',
          onTap: () {}),
      _card('Show off this position', sub: 'A card with your result',
          onTap: () {}),
    ]);
    final a = _r(tester, 'Send the market');
    final b = _r(tester, 'Send this prediction');
    final c = _r(tester, 'Show off this position');
    expect(a.top, b.top);
    expect(c.top, greaterThan(a.bottom));
    expect(c.width, moreOrLessEquals(390));
    // The full-width one is the compact card: a chevron, the visual at
    // its left, lower than the squares; the squares show no chevron.
    expect(chevronOf('Show off this position'), findsOneWidget);
    expect(chevronOf('Send the market'), findsNothing);
    expect(c.height, lessThan(a.height));
    expect(tester.getRect(find.text('Show off this position')).left,
        greaterThan(c.left + kKuteActionCardPadding + 30));
    expect(tester.takeException(), isNull);
  });

  testWidgets('four cards: a 2 x 2 grid', (tester) async {
    await _pump(tester, [
      for (final t in ['A', 'B', 'C', 'D']) _card(t, onTap: () {}),
    ]);
    expect(_r(tester, 'A').top, _r(tester, 'B').top);
    expect(_r(tester, 'C').top, _r(tester, 'D').top);
    expect(_r(tester, 'C').top, greaterThan(_r(tester, 'A').bottom));
    expect(_r(tester, 'C').left, moreOrLessEquals(_r(tester, 'A').left));
  });

  testWidgets('a disabled card shows its badge and ignores taps',
      (tester) async {
    var taps = 0;
    await _pump(tester, [
      _card('A', badge: 'SELECTED'),
      _card('B', onTap: () => taps++),
    ]);
    expect(find.text('SELECTED'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('card-A')));
    await tester.tap(find.byKey(const ValueKey('card-B')));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  group('fact cards (the Send Review\'s From and To)', () {
    KuteActionCard fact(String label, String title,
            {String? sub,
            VoidCallback? onTap,
            Widget Function(TextStyle style)? oneLine}) =>
        KuteActionCard.fact(
          key: ValueKey('card-$title'),
          visual: const Icon(Icons.star_rounded, size: 40),
          label: label,
          title: title,
          subtitle: sub,
          oneLineTitle: oneLine,
          onTap: onTap,
        );

    Iterable<double> opacities(WidgetTester tester, String title) => tester
        .widgetList<Opacity>(find.descendant(
            of: find.byKey(ValueKey('card-$title')),
            matching: find.byType(Opacity)))
        .map((o) => o.opacity);

    testWidgets(
        'two squares side by side, the label over the title; without a tap '
        'a fact is plain (read out, never a button, never dimmed), with one '
        'it presses; neither shows a chevron', (tester) async {
      var taps = 0;
      await _pump(tester, [
        fact('From', 'Bitcoin', sub: 'Available · 361 sats'),
        fact('To', 'alice', sub: 'Lightning', onTap: () => taps++),
      ], oneLineTitles: true);
      final a = _r(tester, 'Bitcoin'), b = _r(tester, 'alice');
      expect(a.top, b.top);
      expect(a.height, b.height);
      expect(b.left - a.right, moreOrLessEquals(12));
      expect(tester.getRect(find.text('From')).bottom,
          lessThanOrEqualTo(tester.getRect(find.text('Bitcoin')).top));
      expect(tester.getRect(find.text('From')).left,
          moreOrLessEquals(tester.getRect(find.text('Bitcoin')).left));
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);

      expect(opacities(tester, 'Bitcoin'), isEmpty);
      expect(opacities(tester, 'alice'), everyElement(1.0));
      expect(
          tester.getSemantics(find.byKey(const ValueKey('card-Bitcoin'))),
          isSemantics(
              label: 'From, Bitcoin, Available · 361 sats',
              isButton: false));
      expect(
          tester.getSemantics(find.byKey(const ValueKey('card-alice'))),
          isSemantics(label: 'To, alice, Lightning', isButton: true));
      await tester.tap(find.byKey(const ValueKey('card-Bitcoin')));
      await tester.tap(find.byKey(const ValueKey('card-alice')));
      await tester.pumpAndSettle();
      expect(taps, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'a title that shapes itself keeps to one line at the square\'s width '
        '(laid out under the row\'s IntrinsicHeight) and keeps the pair '
        'squares', (tester) async {
      const addr = 'bc1qar0srrr7xfkvy5l643lydnw9re59gtzzwf5mdq';
      double? width;
      await _pump(tester, [
        fact('From', 'Bitcoin', sub: 'Available · 361 sats'),
        fact('To', addr,
            onTap: () {},
            oneLine: (style) => LayoutBuilder(builder: (context, c) {
                  width = c.maxWidth;
                  return Text('bc1qar0…f5mdq', maxLines: 1, style: style);
                })),
      ], oneLineTitles: true);
      final a = _r(tester, 'Bitcoin'), b = _r(tester, addr);
      expect(a.top, b.top, reason: 'still two squares');
      expect(a.height, b.height);
      // The square's text width: its width less the padding and the
      // hairline on both sides.
      expect(width,
          moreOrLessEquals(b.width - 2 * (kKuteActionCardPadding + 1)));
      final line = tester.getRect(find.text('bc1qar0…f5mdq'));
      expect(line.height,
          lessThan(1.5 * tester.getRect(find.text('Bitcoin')).height));
      expect(find.text(addr), findsNothing, reason: 'read out, not drawn');
      expect(tester.getSemantics(find.byKey(const ValueKey('card-$addr'))),
          isSemantics(label: 'To, $addr'));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'a pair that cannot stay squares goes full width, compact; a fact '
        'opens nothing, so neither shows a chevron, with a tap or without',
        (tester) async {
      const long = 'A balance whose name runs long';
      var taps = 0;
      await _pump(tester, [
        fact('From', long, sub: 'Available · 361 sats'),
        fact('To', 'alice', onTap: () => taps++),
      ], oneLineTitles: true);
      final a = _r(tester, long), b = _r(tester, 'alice');
      expect(b.top, greaterThan(a.bottom));
      expect(a.width, moreOrLessEquals(390));
      expect(b.width, moreOrLessEquals(390));
      expect(chevronOf(long), findsNothing);
      expect(chevronOf('alice'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('card-alice')));
      await tester.pumpAndSettle();
      expect(taps, 1);
      expect(tester.getRect(find.text('From')).bottom,
          lessThanOrEqualTo(tester.getRect(find.text(long)).top));
      expect(opacities(tester, long), isEmpty);
      expect(tester.takeException(), isNull);
    });
  });

  group('option cards', () {
    KuteActionCard option(String title, {String? sub, VoidCallback? onTap}) =>
        KuteActionCard.option(
          key: ValueKey('card-$title'),
          icon: Icons.shield_outlined,
          title: title,
          subtitle: sub,
          onTap: onTap ?? () {},
        );

    testWidgets(
        'a single option aligns to the content and is a flat, '
        'accessible action', (tester) async {
      const title = 'Rules and resolution';
      const date = 'Ends Apr 1, 2027';
      await _pump(tester, [
        KuteActionCard.option(
          key: const ValueKey('card-$title'),
          icon: Icons.gavel_rounded,
          title: title,
          subtitle: date,
          onTap: () {},
        ),
      ]);
      final row = find.byKey(const ValueKey('card-$title'));
      final rect = tester.getRect(row);
      final icon = tester.getRect(find.byIcon(Icons.gavel_rounded));
      final text = tester.getRect(find.text(title));
      final line = tester.getRect(find.text(date));
      final chevron = tester.getRect(chevronOf(title));
      expect(rect.left, 20);
      expect(rect.width, 390);
      expect(icon.width, kKuteOptionCardIconSize);
      expect(icon.center.dx, rect.left + kKuteOptionCardVisualSlot / 2);
      expect(icon.center.dy, closeTo(rect.center.dy, 1));
      expect(text.left, icon.right + kKuteOptionCardRowGap + 1);
      expect(line.left, text.left);
      expect(line.top, greaterThan(text.bottom));
      expect(chevron.right, rect.right);
      expect(chevron.center.dy, closeTo(rect.center.dy, 1));
      expect(text.right, lessThan(chevron.left));
      expect(rect.height,
          closeTo(line.bottom - text.top + 2 * kKuteOptionCardPadding, 1));
      expect(find.byType(Divider), findsNothing);
      expect(find.descendant(of: row, matching: find.byType(DecoratedBox)),
          findsNothing);
      final surface = tester.widget<Material>(
          find.descendant(of: row, matching: find.byType(Material)));
      expect(surface.type, MaterialType.transparency);
      expect(surface.elevation, 0);
      expect(
          tester.getSemantics(row),
          matchesSemantics(
              label: '$title, $date',
              isButton: true,
              isEnabled: true,
              hasEnabledState: true,
              hasTapAction: true));
    });

    for (final count in [2, 3, 4, 5]) {
      testWidgets('$count options stack with inset separators', (tester) async {
        final titles = [
          'Add margin',
          'Protect it',
          'Advanced chart',
          'Details',
          'Closing conditions'
        ].take(count).toList();
        await _pump(tester, [
          for (final title in titles) option(title, sub: 'Subtitle'),
        ]);
        expect(find.byType(Divider), findsNWidgets(count - 1));
        for (final (i, title) in titles.indexed) {
          final row = _r(tester, title);
          final label = tester.getRect(find.text(title));
          expect(row.left, 20);
          expect(row.width, 390);
          expect(row.height, inInclusiveRange(kMinInteractiveDimension, 72));
          expect(label.left,
              row.left + kKuteOptionCardVisualSlot + kKuteOptionCardRowGap);
          expect(chevronOf(title), findsOneWidget);
          if (i == 0) continue;
          final divider =
              tester.widget<Divider>(find.byType(Divider).at(i - 1));
          expect(divider.indent, label.left - row.left);
          expect(row.top - _r(tester, titles[i - 1]).bottom, closeTo(1, 0.1));
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('long values wrap, and a disabled option offers no tap',
        (tester) async {
      const long =
          'This translated description has more than enough text to wrap across several lines.';
      await _pump(tester, [
        option('Protect it', sub: long),
        KuteActionCard.option(
          key: const ValueKey('card-Margin'),
          icon: Icons.shield_outlined,
          title: 'Margin',
          onTap: null,
        ),
      ]);
      expect(tester.widget<Text>(find.text(long)).maxLines, isNull);
      expect(_r(tester, 'Protect it').height,
          greaterThan(_r(tester, 'Margin').height));
      expect(_r(tester, 'Margin').height,
          greaterThanOrEqualTo(kMinInteractiveDimension));
      expect(chevronOf('Margin'), findsNothing);
      expect(
          tester.getSemantics(find.byKey(const ValueKey('card-Margin'))),
          matchesSemantics(
              label: 'Margin', isButton: true, hasEnabledState: true));
      expect(tester.takeException(), isNull);
    });

    testWidgets('a tap runs the option with the rows\' selection click',
        (tester) async {
      final haptics = <String?>[];
      tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          haptics.add(call.arguments as String?);
        }
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));
      var taps = 0;
      await _pump(tester, [option('Details', onTap: () => taps++)]);
      await tester.tap(find.byKey(const ValueKey('card-Details')));
      await tester.pumpAndSettle();
      expect(taps, 1);
      expect(haptics, ['HapticFeedbackType.selectionClick']);
    });
  });
}
