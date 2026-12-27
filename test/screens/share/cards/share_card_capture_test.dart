// The PNG a share card hands the OS (shareCardImage, share_card_preview
// .dart): exactly the card once, 4:5 at 1080 x 1350, whatever size the
// preview is drawn at in the sheet. Founder, 1 December 2026: on the web
// the image that arrived showed the card twice side by side; this pins
// the capture itself to one whole card, for an Investing and a
// Predictions card, at a phone and a desktop window.

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/share/cards/share_card_data.dart';
import 'package:kute/screens/share/cards/share_card_frame.dart';
import 'package:kute/screens/share/cards/share_card_preview.dart';
import 'package:share_plus/share_plus.dart' show XFile;

import '../share_test_harness.dart';
import 'share_card_fixtures.dart';

/// The width and height in a PNG's IHDR chunk.
(int, int) _pngSize(Uint8List png) {
  final d = ByteData.sublistView(png);
  return (d.getUint32(16), d.getUint32(20));
}

void main() {
  late ShareTestEnv env;

  setUp(() => env = setUpShareTest());
  tearDown(tearDownShareTest);

  final cards = <String, ShareCardData Function()>{
    'investing': fakeTeslaPick,
    'prediction': fakePredictionMarket,
  };
  const windows = {'phone': Size(390, 844), 'desktop': Size(1440, 900)};

  for (final card in cards.entries) {
    for (final window in windows.entries) {
      testWidgets(
          '${card.key} card, ${window.key} window: the PNG is the card once, '
          '1080 x 1350', (tester) async {
        final key = GlobalKey();
        await pumpShareWidget(
            tester,
            env,
            ShareCardPreviewBox(
                data: card.value(), boundaryKey: key, lineSeed: 0));
        tester.view.physicalSize = window.value;
        await tester.pump();

        final sent = <XFile>[];
        ShareCardShare.debugSharer = (image, text) async {
          sent.add(image);
          return 'success';
        };
        final context = tester.element(find.byType(ShareCardPreviewBox));
        final result = await tester.runAsync(
            () => shareCardImage(context, key, text: 't', name: 'x'));
        expect(result, 'success');
        expect(sent, hasLength(1));

        final png =
            await tester.runAsync(sent.single.readAsBytes) as Uint8List;
        expect(png.sublist(0, 8),
            [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
        expect(_pngSize(png), (
          (kShareCardSize.width * kShareCardPixelRatio).round(),
          (kShareCardSize.height * kShareCardPixelRatio).round(),
        ));
        // Nothing after the PNG's end chunk: the file is the image alone.
        expect(String.fromCharCodes(png.sublist(png.length - 8, png.length - 4)),
            'IEND');
      });
    }
  }
}
