// IN A LAPTOP'S BROWSER A CARD'S BUTTON COPIES (web_card_clipboard.dart;
// founder, 12 December 2026: the macOS share menu's "Copy" pasted the
// card twice in WhatsApp and dropped the message). The bar still reads
// "Share" (founder, the same day), the card goes to the clipboard once as a PNG with the message beside it
// as text, "Copied to clipboard" says so, and the share sheet is not
// opened; a browser that refuses the write gets the share sheet as
// before; everywhere else nothing changes.

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/platform/web_card_clipboard.dart';
import 'package:kute/screens/share/brag/brag_preview_sheet.dart';
import 'package:kute/screens/share/cards/share_card_preview.dart';
import 'package:kute/screens/share/share_market_sheet.dart';
import 'package:share_plus/share_plus.dart' show XFile;

import '../../helpers/kute_bar_test_support.dart';
import 'brag/brag_fixtures.dart';
import 'brag/brag_test_fonts.dart';
import 'share_test_harness.dart';

const _png = [0x89, 0x50, 0x4E, 0x47];

void main() {
  late ShareTestEnv env;
  // What reached the clipboard: the PNG and the text, one entry a write.
  late List<(Uint8List?, String)> copied;
  // What reached the share sheet.
  late List<String> shared;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await loadBragFonts();
  });

  setUp(() {
    env = setUpShareTest();
    copied = [];
    shared = [];
    ShareCardShare.debugSharer = (image, text) async {
      shared.add(text);
      return 'success';
    };
    BragPreviewSheet.debugSharer = (XFile image, text) async {
      shared.add(text);
    };
  });

  tearDown(() {
    tearDownShareTest();
    BragPreviewSheet.debugSharer = null;
    BragPreviewSheet.debugLineSeed = null;
    WebCardClipboard.debugActive = null;
    WebCardClipboard.debugWriter = null;
  });

  void laptopBrowser({bool takes = true}) {
    WebCardClipboard.debugActive = true;
    WebCardClipboard.debugWriter = (png, text) async {
      final bytes = await png;
      copied.add((bytes, text));
      return takes;
    };
  }

  const market = ShareMarketSheet(
    title: 'Will it rain',
    subtitle: null,
    deepLink: 'https://web.test/m/will-it-rain',
    marketSlug: 'will-it-rain',
    chance: 60,
    venue: 'polymarket',
  );

  testWidgets(
      'a card sheet in a laptop\'s browser: the bar reads "Share", the card '
      'is on the clipboard once as a PNG with the message and its link as '
      'text, "Copied to clipboard" says so, the share sheet is not opened '
      'and the event says copied', (tester) async {
    laptopBrowser();
    await pumpShareWidget(tester, env, market);
    expect(kuteBarPrimaryWithText('Share'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Copy'), findsNothing);

    await shareCardAndWait(tester, copied);
    expect(copied, hasLength(1));
    final (bytes, text) = copied.single;
    expect(bytes!.sublist(0, 4), _png);
    expect(text, contains('https://app.kutemoney.com/#/'));
    expect(shared, isEmpty);
    expect(find.text('Copied to clipboard'), findsOneWidget);
    expect(env.paramsOf('share_market_link_shared').single,
        containsPair('result', 'copied'));
    // The toast's own timer.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);
  });

  testWidgets(
      'the browser refuses the write: the share sheet, as before, and no '
      '"Copied to clipboard"', (tester) async {
    laptopBrowser(takes: false);
    await pumpShareWidget(tester, env, market);

    await shareCardAndWait(tester, shared);
    expect(copied, hasLength(1));
    expect(shared, hasLength(1));
    expect(find.text('Copied to clipboard'), findsNothing);
    expect(env.paramsOf('share_market_link_shared').single,
        containsPair('result', 'success'));
  });

  testWidgets(
      'a phone (and its browser): "Share", the share sheet, nothing on the '
      'clipboard', (tester) async {
    WebCardClipboard.debugWriter = (png, text) async {
      copied.add((await png, text));
      return true;
    };
    await pumpShareWidget(tester, env, market);
    expect(WebCardClipboard.active, isFalse);
    expect(kuteBarPrimaryWithText('Share'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Copy'), findsNothing);

    await shareCardAndWait(tester, shared);
    expect(shared, hasLength(1));
    expect(copied, isEmpty);
    expect(find.text('Copied to clipboard'), findsNothing);
  });

  testWidgets(
      'the brag sheet in a laptop\'s browser: "Share", one PNG with the '
      'link, "Copied to clipboard", brag_shared fires and the share sheet '
      'is not opened; refused, the share sheet', (tester) async {
    BragPreviewSheet.debugLineSeed = 1;
    laptopBrowser();
    await pumpShareWidget(
        tester, env, BragPreviewSheet(data: fakeBragPosition()));
    expect(kuteBarPrimaryWithText('Share'), findsOneWidget);

    await shareCardAndWait(tester, copied);
    expect(copied, hasLength(1));
    final (bytes, text) = copied.single;
    expect(bytes!.sublist(0, 4), _png);
    expect(text, contains('https://app.kutemoney.com/#/s/p/'));
    expect(shared, isEmpty);
    expect(find.text('Copied to clipboard'), findsOneWidget);
    expect(env.paramsOf('brag_shared'), hasLength(1));
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);

    laptopBrowser(takes: false);
    await shareCardAndWait(tester, shared);
    expect(shared, hasLength(1));
    expect(env.paramsOf('brag_shared'), hasLength(2));
  });
}
