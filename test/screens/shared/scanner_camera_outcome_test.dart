// The web scanner's camera decision: what the browser's stored permission
// and getUserMedia's error name mean for the sheet. Safari and Chrome
// answer differently; both are covered.

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/scanner/scanner_camera_outcome.dart';

void main() {
  group('whether to ask the browser first', () {
    test('only a stored grant skips the question', () {
      expect(webCameraNeedsAsk('granted'), isFalse);
    });

    test('Safari: "prompt" (never asked, or a site its settings deny) asks',
        () {
      expect(webCameraNeedsAsk('prompt'), isTrue);
    });

    test('Chrome: "denied" still asks, so the refusal comes from the browser',
        () {
      expect(webCameraNeedsAsk('denied'), isTrue);
    });

    test('no permissions query, or it threw (older Safari): asks', () {
      expect(webCameraNeedsAsk('unknown'), isTrue);
    });
  });

  group('getUserMedia outcome', () {
    test('resolved: the camera is on', () {
      expect(webCameraOutcome(null), WebCameraOutcome.granted);
    });

    test('refused by the person or a setting (Safari and Chrome): access off',
        () {
      for (final name in [
        'NotAllowedError',
        'PermissionDeniedError',
        'SecurityError',
      ]) {
        expect(webCameraOutcome(name), WebCameraOutcome.denied, reason: name);
      }
    });

    test('no camera, or no camera API: nothing to retry', () {
      for (final name in [
        'NotFoundError',
        'DevicesNotFoundError',
        'OverconstrainedError',
        'ConstraintNotSatisfiedError',
        'NotSupportedError',
      ]) {
        expect(webCameraOutcome(name), WebCameraOutcome.noCamera,
            reason: name);
      }
    });

    test('held by another app or tab: worth a retry, never "access off"', () {
      for (final name in ['NotReadableError', 'TrackStartError', 'AbortError']) {
        expect(webCameraOutcome(name), WebCameraOutcome.busy, reason: name);
      }
    });

    test('anything else: worth a retry, never "access off"', () {
      expect(webCameraOutcome('TypeError'), WebCameraOutcome.failed);
      expect(webCameraOutcome('UnknownError'), WebCameraOutcome.failed);
      expect(webCameraOutcome(''), WebCameraOutcome.failed);
    });
  });

  group('error name from a rejection text', () {
    test("Safari's text", () {
      expect(
          webCameraErrorNameIn('NotAllowedError: The request is not allowed '
              'by the user agent or the platform in the current context, '
              'possibly because the user denied permission.'),
          'NotAllowedError');
    });

    test("Chrome's text", () {
      expect(webCameraErrorNameIn('NotReadableError: Could not start video '
              'source'),
          'NotReadableError');
      expect(webCameraErrorNameIn('NotFoundError: Requested device not found'),
          'NotFoundError');
    });

    test('unknown text: none', () {
      expect(webCameraErrorNameIn('Something else'), isNull);
    });
  });

  test('analytics reasons are coarse categories', () {
    expect(WebCameraOutcome.values.map(webCameraReason).toSet(),
        {'granted', 'denied', 'no_camera', 'busy', 'other'});
  });

  group('web QR reader', () {
    test('a BarcodeDetector that reads QR: no download', () {
      expect(webDetectorReadsQr(['aztec', 'qr_code', 'ean_13']), isTrue);
    });

    test('no BarcodeDetector (Safari, Firefox): the vendored reader', () {
      expect(webDetectorReadsQr(null), isFalse);
    });

    test('a detector with no formats (Chrome on Linux) or no QR: vendored', () {
      expect(webDetectorReadsQr(const []), isFalse);
      expect(webDetectorReadsQr(['ean_13', 'code_128']), isFalse);
    });

    test('the wasm comes from this site, under the page base', () {
      expect(
          zxingWasmFileUrl('https://app.kutewallet.com/', 'zxing_reader.wasm'),
          'https://app.kutewallet.com/zxing_wasm/zxing_reader.wasm');
      expect(zxingWasmFileUrl('http://localhost:5185/', 'zxing_reader.wasm'),
          'http://localhost:5185/zxing_wasm/zxing_reader.wasm');
    });

    test('a hash route or a sub-path base keeps the base folder', () {
      expect(
          zxingWasmFileUrl(
              'https://app.kutewallet.com/#/home', 'zxing_reader.wasm'),
          'https://app.kutewallet.com/zxing_wasm/zxing_reader.wasm');
      expect(zxingWasmFileUrl('https://example.org/kute/', 'zxing_reader.wasm'),
          'https://example.org/kute/zxing_wasm/zxing_reader.wasm');
    });

    test('a path in the asked name never leaves the folder', () {
      expect(
          zxingWasmFileUrl('https://app.kutewallet.com/',
              'https://cdn.example/zxing_reader.wasm'),
          'https://app.kutewallet.com/zxing_wasm/zxing_reader.wasm');
      expect(zxingWasmFileUrl('https://app.kutewallet.com/', '../x.wasm'),
          'https://app.kutewallet.com/zxing_wasm/x.wasm');
    });

    test('the reader script is the vendored one', () {
      expect(zxingReaderScript, 'zxing_wasm/zxing_reader.js');
    });
  });
}
