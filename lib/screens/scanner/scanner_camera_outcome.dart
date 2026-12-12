// lib/screens/scanner/scanner_camera_outcome.dart
//
// What the scanner sheet shows when a browser answers the camera request,
// decided from the browser's own words only (pure, no browser needed):
// the stored permission (`navigator.permissions.query({name: 'camera'})`)
// and the name of the error `getUserMedia` rejected with.

/// How a browser's camera request ended, for the sheet's state.
enum WebCameraOutcome {
  /// The camera is on: start the scanner.
  granted,

  /// Refused by the person or by a browser setting: "Camera access is
  /// off", Try Again asks again from its own tap.
  denied,

  /// No camera on this device (or none this browser can use): one line,
  /// photos are the way in, nothing to retry.
  noCamera,

  /// The camera is there but would not start (another app or tab holds
  /// it, the hardware failed): worth a retry.
  busy,

  /// Anything else: worth a retry.
  failed,
}

/// Whether the browser has to be asked for the camera before the scanner
/// starts. Only a stored `granted` skips the question: Safari answers
/// `prompt` for a site its settings deny until the page has asked once
/// (WebKit `shouldChangeDeniedToPromptForCamera`), and `unknown` (no
/// query, or the query threw, as older Safari does for `camera`) says
/// nothing either. Asking is what makes the browser prompt.
bool webCameraNeedsAsk(String permissionState) => permissionState != 'granted';

/// The sheet's state for the error name `getUserMedia` rejected with
/// (`null` when it resolved). Names from the Media Capture spec plus the
/// old Chrome and Firefox ones still seen in the wild.
WebCameraOutcome webCameraOutcome(String? errorName) {
  switch (errorName) {
    case null:
      return WebCameraOutcome.granted;
    // The person said no, a browser or site setting says no, or (Safari)
    // the page asked again without a tap after a refusal.
    case 'NotAllowedError':
    case 'PermissionDeniedError':
    case 'SecurityError':
      return WebCameraOutcome.denied;
    // No camera, or no camera API (an insecure page, an old browser).
    case 'NotFoundError':
    case 'DevicesNotFoundError':
    case 'OverconstrainedError':
    case 'ConstraintNotSatisfiedError':
    case 'NotSupportedError':
      return WebCameraOutcome.noCamera;
    // There, but held by another app or tab, or the hardware failed.
    case 'NotReadableError':
    case 'TrackStartError':
    case 'AbortError':
      return WebCameraOutcome.busy;
    default:
      return WebCameraOutcome.failed;
  }
}

/// The error name inside a rejection's text, for when the rejection is
/// not a readable `DOMException` (`"NotAllowedError: The request is not
/// allowed ..."`). `null` when none of the known names is in it.
String? webCameraErrorNameIn(String text) {
  for (final name in const [
    'NotAllowedError',
    'PermissionDeniedError',
    'SecurityError',
    'NotFoundError',
    'DevicesNotFoundError',
    'OverconstrainedError',
    'ConstraintNotSatisfiedError',
    'NotSupportedError',
    'NotReadableError',
    'TrackStartError',
    'AbortError',
  ]) {
    if (text.contains(name)) return name;
  }
  return null;
}

/// Coarse analytics reason for a camera that did not start (never ids,
/// never anything scanned).
String webCameraReason(WebCameraOutcome outcome) => switch (outcome) {
      WebCameraOutcome.granted => 'granted',
      WebCameraOutcome.denied => 'denied',
      WebCameraOutcome.noCamera => 'no_camera',
      WebCameraOutcome.busy => 'busy',
      WebCameraOutcome.failed => 'other',
    };

/// Web: whether the browser's own `BarcodeDetector` reads QR codes, from
/// its `getSupportedFormats()` answer (`null`: no BarcodeDetector, or the
/// call failed). Only then is the vendored zxing-wasm reader skipped (no
/// download at all); a detector that reads only other formats, or none,
/// gets the vendored reader.
bool webDetectorReadsQr(List<String>? supportedFormats) =>
    supportedFormats != null && supportedFormats.contains('qr_code');

/// The folder under `web/` holding the vendored zxing-wasm reader
/// (web/zxing_wasm/README.md).
const zxingWasmFolder = 'zxing_wasm/';

/// The vendored reader script, relative to the page's base.
const zxingReaderScript = '${zxingWasmFolder}zxing_reader.js';

/// Where the reader fetches [file] (its `locateFile` hook, which asks
/// for `zxing_reader.wasm`): the same name in [zxingWasmFolder] under the
/// page's base URI, never the CDN the script names by default. Any path
/// in [file] is dropped, so it can only name a file of that folder.
String zxingWasmFileUrl(String baseUri, String file) {
  final name = file.split('/').last;
  return Uri.parse(baseUri).resolve('$zxingWasmFolder$name').toString();
}
