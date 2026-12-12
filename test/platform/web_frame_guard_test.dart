// The web shell's two pre-Flutter rules stay wired: inside another page the
// app starts only on Kute's own site (web/frame_guard.js, the first script
// of the page, and the bootstrap honours its refusal), and ?install=1
// offers the browser's install dialog (web/install.js). Both files are part
// of the app shell the service worker keeps.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final page = File('web/index.html').readAsStringSync();
  final guard = File('web/frame_guard.js').readAsStringSync();
  final install = File('web/install.js').readAsStringSync();

  test('frame_guard.js is the first script of the page', () {
    final first = RegExp(r'<script\b[^>]*>').firstMatch(page)!.group(0)!;
    expect(first, '<script src="frame_guard.js">');
  });

  test('framed, only the two site origins are let in', () {
    final allowed = RegExp(r'var ALLOWED = \[([^\]]*)\];')
        .firstMatch(guard)!
        .group(1)!;
    expect(
      RegExp(r'"([^"]+)"').allMatches(allowed).map((m) => m.group(1)),
      ['https://kutemoney.com', 'https://www.kutemoney.com'],
    );
    expect(guard, contains('if (window.top === window.self) return;'));
    expect(guard, contains('window.kuteFrameRefused = true;'));
  });

  test('the bootstrap starts nothing in a refused frame', () {
    final bootstrap = File('web/flutter_bootstrap.js').readAsStringSync();
    expect(bootstrap, contains('if (window.kuteFrameRefused) return;'));
    expect(
      bootstrap.indexOf('if (window.kuteFrameRefused) return;'),
      lessThan(bootstrap.indexOf('_flutter.loader.load(')),
    );
  });

  // Flutter swaps the page's viewport tag for its own, without
  // viewport-fit=cover; without it iOS reports no safe area and the
  // installed app draws under the home indicator.
  test('the bootstrap keeps viewport-fit=cover on the viewport tag', () {
    final bootstrap = File('web/flutter_bootstrap.js').readAsStringSync();
    expect(page, contains('viewport-fit=cover'));
    expect(bootstrap, contains('meta[name="viewport"]'));
    expect(bootstrap, contains('viewport-fit=cover'));
    expect(bootstrap, contains('new MutationObserver(coverViewport)'));
    expect(
      bootstrap.indexOf('new MutationObserver(coverViewport)'),
      lessThan(bootstrap.indexOf('_flutter.loader.load(')),
    );
  });

  test('install.js acts only on ?install=1, outside a frame', () {
    expect(page, contains('<script src="install.js" defer></script>'));
    expect(install, contains('if (window.top !== window.self) return;'));
    expect(install, contains('.get("install") === "1"'));
    expect(install, contains('if (!asked) return;'));
  });

  // An iPhone has no install dialog a page can open: the card says how.
  test('install.js tells an iPhone how to add the app to the Home Screen',
      () {
    expect(install, contains('/iPhone|iPad|iPod/'));
    expect(install, contains('Add Kute Money to your Home Screen'));
    expect(install,
        contains('Open the Share menu, then tap Add to Home Screen.'));
    // Already installed: nothing, on any device.
    expect(
      install.indexOf('if (standalone) return;'),
      lessThan(install.indexOf('Add Kute Money to your Home Screen')),
    );
  });

  test('both files are in the shell the service worker keeps', () {
    final worker = File('web/sw.js').readAsStringSync();
    final stamp = File('tool/web_pwa_stamp.dart').readAsStringSync();
    for (final name in ['frame_guard', 'install']) {
      expect(worker, contains('$name\\\\.js'));
      expect(stamp, contains("'$name.js',"));
    }
  });
}
