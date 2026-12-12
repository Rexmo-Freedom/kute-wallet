Vendored from npm zxing-wasm@3.1.6 (tarball
https://registry.npmjs.org/zxing-wasm/-/zxing-wasm-3.1.6.tgz, sha512
mU7UNuvl+hOT+nlSOQTMHZ2tM8lRMsbjDIp5IO/+HmBl/FOq77q0OSZPJ3cm42A9c1MKU6Uve67FiGdkhsrT9g==),
MIT licensed (LICENSE, copied from the package),
https://github.com/Sec-ant/zxing-wasm (zxing-cpp compiled to WebAssembly).
The QR reader of the web scanner in browsers without a built-in
BarcodeDetector (Safari, Firefox, Chrome on Windows / Linux).

Files copied unchanged from the tarball, renamed only:
  zxing_reader.js    <- dist/iife/reader/index.js   (37,951 bytes)
    sha256 ffd72d59d54082194f7c086b384dcd930bdeb0c5b39fbb13779694e69bb0d344
  zxing_reader.wasm  <- dist/reader/zxing_reader.wasm (946,860 bytes)
    sha256 5003fb4b88c4fbd1fd518a2fd8c8ad365c519e183a08c03a322dddfea3cea84e
    (the same hash the script carries as ZXING_WASM_SHA256)
Both are byte-identical to what mobile_scanner would otherwise fetch from
https://cdn.jsdelivr.net/npm/zxing-wasm@3.1.6/dist/iife/reader/index.js and
https://fastly.jsdelivr.net/npm/zxing-wasm@3.1.6/dist/reader/zxing_reader.wasm,
which the Content-Security-Policy (script-src 'self') blocks.

Version: exactly the one mobile_scanner pins (zxingWasmVersion in
lib/src/web/web_library_versions.dart of the mobile_scanner in
pubspec.lock): the Dart side reads the result shape of this version.

Loaded on demand only: lib/platform/web_barcode_reader_web.dart adds the
script (id mobile-scanner-zxing-wasm, so mobile_scanner never adds its
own) when a scanner opens in a browser whose BarcodeDetector cannot read
QR codes, then points the reader's wasm at this folder
(prepareZXingModule({overrides: {locateFile}})). Browsers with a
BarcodeDetector never download either file. Not in the service worker's
precache; cached at runtime the first time a scanner uses it (web/sw.js).
iOS and Android scan natively and never use it.

Refresh: when mobile_scanner moves zxingWasmVersion, npm pack
zxing-wasm@<version>, check the tarball against `npm view
zxing-wasm@<version> dist.integrity`, copy the same two files (and
LICENSE), and update the version, sizes and hashes here.
