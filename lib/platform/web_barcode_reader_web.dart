/// Web: picks mobile_scanner's reader and, where the browser has no QR
/// `BarcodeDetector`, loads the vendored zxing-wasm reader from this site
/// (web_barcode_reader.dart, web/zxing_wasm/README.md).
library;

import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:kute/screens/scanner/scanner_camera_outcome.dart';

/// mobile_scanner's script id for its zxing-wasm reader: with a script of
/// this id in the page it adds none of its own (so never the CDN one).
const _scriptId = 'mobile-scanner-zxing-wasm';

/// The preparation in flight or done, shared by every scanner; cleared
/// when it fails so the next scanner tries again.
Future<void>? _ready;

Future<void> prepareWebBarcodeReader() => _ready ??= () async {
      try {
        await _prepare();
      } catch (_) {
        _ready = null;
        rethrow;
      }
    }();

Future<void> _prepare() async {
  final platform = MobileScannerPlatform.instance;
  if (webDetectorReadsQr(await _detectorFormats())) {
    platform.setWebBarcodeReader(WebBarcodeReader.barcodeDetector);
    return;
  }
  platform.setWebBarcodeReader(WebBarcodeReader.zxingWasm);
  // Should mobile_scanner ever load the reader itself, it comes from here
  // too, never from its CDN default.
  platform.setBarcodeLibraryScriptUrl(zxingReaderScript);
  await _loadReaderScript();
  await _loadReaderWasm();
}

/// `BarcodeDetector.getSupportedFormats()`, or `null` without one.
Future<List<String>?> _detectorFormats() async {
  try {
    final detector = globalContext['BarcodeDetector'] as JSObject?;
    if (detector == null) return null;
    final formats = await detector
        .callMethod<JSPromise<JSArray<JSString>>>('getSupportedFormats'.toJS)
        .toDart
        .timeout(const Duration(seconds: 2));
    return [for (final f in formats.toDart) f.toDart];
  } catch (_) {
    return null;
  }
}

JSObject get _document => globalContext['document'] as JSObject;

/// Adds web/zxing_wasm/zxing_reader.js (it defines `window.ZXingWASM`).
Future<void> _loadReaderScript() async {
  final document = _document;
  final existing =
      document.callMethod<JSObject?>('getElementById'.toJS, _scriptId.toJS);
  if (existing != null) {
    if (globalContext.has('ZXingWASM')) return;
    // A load that failed or never finished: start over.
    existing.callMethod<JSAny?>('remove'.toJS);
  }
  final done = Completer<void>();
  final script =
      document.callMethod<JSObject>('createElement'.toJS, 'script'.toJS);
  script['id'] = _scriptId.toJS;
  script['async'] = true.toJS;
  script['src'] = zxingReaderScript.toJS;
  script['onload'] = ((JSAny? _) {
    if (!done.isCompleted) done.complete();
  }).toJS;
  script['onerror'] = ((JSAny? _) {
    if (!done.isCompleted) {
      done.completeError(StateError('$zxingReaderScript did not load'));
    }
  }).toJS;
  (document['head'] as JSObject).callMethod<JSAny?>('appendChild'.toJS, script);
  try {
    await done.future.timeout(const Duration(seconds: 30));
    if (!globalContext.has('ZXingWASM')) {
      throw StateError('$zxingReaderScript defined no ZXingWASM');
    }
  } catch (_) {
    script.callMethod<JSAny?>('remove'.toJS);
    rethrow;
  }
}

/// Points the reader at zxing_wasm/zxing_reader.wasm on this site (its
/// default is a CDN) and instantiates it now, so a wasm that does not
/// load fails the start (the sheet says so) instead of a preview that
/// never reads a code.
Future<void> _loadReaderWasm() async {
  final zxing = globalContext['ZXingWASM'] as JSObject;
  final base = (_document['baseURI'] as JSString).toDart;
  final overrides = JSObject()
    ..['locateFile'] = ((JSString file, JSAny? _) =>
        zxingWasmFileUrl(base, file.toDart).toJS).toJS;
  final options = JSObject()
    ..['overrides'] = overrides
    ..['fireImmediately'] = true.toJS;
  try {
    await zxing
        .callMethod<JSPromise<JSAny?>>('prepareZXingModule'.toJS, options)
        .toDart
        .timeout(const Duration(seconds: 60));
  } catch (_) {
    // Drop the failed instance, or every later read would reuse it.
    try {
      zxing.callMethod<JSAny?>('purgeZXingModule'.toJS);
    } catch (_) {}
    rethrow;
  }
}
