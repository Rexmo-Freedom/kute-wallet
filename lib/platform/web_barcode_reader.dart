/// Web: get the scanner's QR reader ready before mobile_scanner starts.
/// A browser whose own `BarcodeDetector` reads QR codes (Chrome on Mac
/// and Android) uses it and downloads nothing. Any other (Safari,
/// Firefox, Chrome on Windows / Linux) gets zxing-wasm from this site
/// (web/zxing_wasm/, vendored: the page's Content-Security-Policy allows
/// scripts and wasm from 'self' only), loaded the first time a scanner
/// opens and never on page load. Throws when the reader did not load;
/// the next call tries again.
/// Native: nothing to do (mobile_scanner scans natively).
library;

export 'web_barcode_reader_native.dart'
    if (dart.library.js_interop) 'web_barcode_reader_web.dart';
