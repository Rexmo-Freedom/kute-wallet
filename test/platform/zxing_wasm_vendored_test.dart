// web/zxing_wasm/ is the zxing-wasm build mobile_scanner expects: the
// exact version it pins (a dependency bump that moves it fails here, so
// the vendored copy is refreshed with it), the wasm the script names by
// hash, and the files the README lists.

import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: implementation_imports
import 'package:mobile_scanner/src/web/web_library_versions.dart';

void main() {
  final script = File('web/zxing_wasm/zxing_reader.js');
  final wasm = File('web/zxing_wasm/zxing_reader.wasm');
  final readme = File('web/zxing_wasm/README.md');

  String sha(File f) => sha256.convert(f.readAsBytesSync()).toString();

  test('the vendored reader is the version mobile_scanner pins', () {
    final source = script.readAsStringSync();
    expect(source, startsWith('var ZXingWASM='));
    expect(source, contains('`$zxingWasmVersion`'));
    expect(readme.readAsStringSync(), contains('zxing-wasm@$zxingWasmVersion'));
  });

  test('the wasm is the one the script names (ZXING_WASM_SHA256)', () {
    final named = RegExp(r'ZXING_WASM_SHA256=`([0-9a-f]{64})`')
        .firstMatch(script.readAsStringSync())
        ?.group(1);
    expect(named, isNotNull);
    expect(sha(wasm), named);
    // A real wasm module.
    expect(wasm.readAsBytesSync().sublist(0, 4), [0x00, 0x61, 0x73, 0x6d]);
  });

  test('the README carries both hashes', () {
    final text = readme.readAsStringSync();
    expect(text, contains(sha(script)));
    expect(text, contains(sha(wasm)));
  });

  test('the page never loads it up front; the worker never precaches it', () {
    expect(File('web/index.html').readAsStringSync(), isNot(contains('zxing')));
    expect(File('tool/web_pwa_stamp.dart').readAsStringSync(),
        isNot(contains("'zxing_wasm/")));
  });
}
