import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/helpers/kute_dog_asset.dart';
import 'package:kute/screens/shared/kute_dog_scenes.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/wallet_icon.dart';

void main() {
  test('the two wallet marks use the shared renderer for the Blender face', () {
    for (final entry in {
      'lib/screens/settings/wallets_screen.dart': '_WalletTypeTile',
      'lib/screens/portfolio/wallet_detail_screen.dart': '_WalletLogo',
    }.entries) {
      final source = File(entry.key).readAsStringSync();
      final tile =
          source.split('class ${entry.value} extends').last.split('\n}').first;
      expect(tile, contains('BrandMark('), reason: entry.key);
      expect(tile, isNot(contains('SvgPicture.asset(')), reason: entry.key);
    }
    for (final dark in [true, false]) {
      final visual = WalletVisual.fromWallet(
        walletType: 'spark',
        isHardware: false,
        isWatchOnly: false,
        isDark: dark,
      );
      expect(visual.svgAsset, const SalStill.face(size: 32).asset);
    }
  });

  test('the offline shell carries three transparent Blender frames', () async {
    final shell = File('tool/web_pwa_stamp.dart').readAsStringSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, isNot(contains('lib/assets/kute_dog')));
    for (final frame in const [
      SalStill.body(size: 160),
      SalStill.face(size: 32),
      SalStill.search(size: 46),
    ]) {
      expect(shell, contains("'assets/${frame.asset}'"));
      final codec =
          await ui.instantiateImageCodec(File(frame.asset).readAsBytesSync());
      final image = (await codec.getNextFrame()).image;
      final data = (await image.toByteData())!;
      expect(image.width, image.height);
      expect(image.width, greaterThanOrEqualTo(frame.size * 3));
      expect(data.getUint8(3), 0);
      expect(
          data.getUint8(
              4 * (image.height ~/ 2 * image.width + image.width ~/ 2) + 3),
          greaterThan(240));
      image.dispose();
      codec.dispose();
    }
  });

  testWidgets('a slow or missing sprite never draws a flat or empty mark',
      (tester) async {
    final pending = Completer<SalClip?>();
    SalSpriteCache.debugSetManifest({
      for (final key in ['idle', 'search', 'body_hero'])
        key: <String, dynamic>{}
    });
    SalSpriteCache.debugLoader = (_, __) => pending.future;
    addTearDown(SalSpriteCache.debugReset);
    await tester.pumpWidget(const MaterialApp(
      home: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        BrandMark(asset: kuteDogLightAsset, size: 32),
        KuteDogMagnifier(size: 46, lensColor: Colors.black),
        SalIdleDirector(size: 160, fallback: SalStill.body(size: 160)),
      ])),
    ));
    void check() {
      expect(find.byType(SvgPicture), findsNothing);
      final stills = tester.widgetList<SalStill>(find.byType(SalStill));
      expect(stills.map((s) => s.asset), [
        const SalStill.face(size: 32).asset,
        const SalStill.search(size: 46).asset,
        const SalStill.body(size: 160).asset,
      ]);
      for (final element in stills) {
        expect(
            tester.getSize(find.byWidget(element)), Size.square(element.size));
      }
    }

    check();
    pending.complete(null);
    await tester.pump();
    await tester.pump();
    check();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
