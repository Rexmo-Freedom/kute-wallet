// lib/screens/scanner/scanner_camera.dart
//
// The camera behind the scanner sheet, behind a seam: the app drives
// mobile_scanner through [MobileScannerCamera]; tests override
// [scannerCameraFactoryProvider] with a fake that hands codes in by hand
// (there is no camera in a widget test).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Colors;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:kute/platform/camera_permission_state.dart';
import 'package:kute/platform/web_barcode_reader.dart';
import 'package:kute/platform/web_camera_access.dart';
import 'package:kute/screens/scanner/scanner_camera_outcome.dart';

/// The camera permission is off: retrying can never start the camera.
class ScannerCameraDenied implements Exception {
  const ScannerCameraDenied();
}

/// This device has no camera to scan with (the simulator): retrying can
/// never start one.
class ScannerCameraUnavailable implements Exception {
  const ScannerCameraUnavailable();
}

/// The camera did not start for a reason worth a retry. [reason] is a
/// coarse category for analytics (`busy`, `decoder`, `other`), never
/// anything about the device or a code.
class ScannerCameraFailed implements Exception {
  const ScannerCameraFailed(this.reason);
  final String reason;

  @override
  String toString() => 'ScannerCameraFailed($reason)';
}

/// One camera session of the scanner sheet. Created when the sheet opens,
/// disposed when it closes; never reused after [dispose].
abstract class ScannerCamera {
  /// Whether the torch is on, for the flash control.
  ValueListenable<bool> get torchOn;

  /// Whether this camera has a torch (a laptop's, and any camera in a
  /// browser, has none): the flash control shows only while it does. True
  /// until a running camera says otherwise.
  ValueListenable<bool> get hasTorch;

  /// Start the preview. Throws [ScannerCameraDenied] when the camera
  /// permission is off and [ScannerCameraUnavailable] when the device has
  /// no camera; anything else it throws is worth a retry. [userTap]: the
  /// call is inside the person's tap (Try Again), so a browser may ask
  /// again after a refusal; it must then be called synchronously from
  /// the tap handler.
  Future<void> start({bool userTap = false});

  Future<void> stop();

  Future<void> toggleTorch();

  /// Release the camera. Safe to call more than once.
  Future<void> dispose();

  /// The live preview, calling [onDetect] with every capture.
  Widget buildPreview(void Function(BarcodeCapture capture) onDetect);
}

/// Builds the camera for one sheet. [multiPart] reads animated codes
/// (BBQr, UR) frame by frame, so it scans QR only and never throttles.
typedef ScannerCameraFactory = ScannerCamera Function(
    {required bool multiPart});

final scannerCameraFactoryProvider = Provider<ScannerCameraFactory>(
  (ref) =>
      ({required bool multiPart}) => MobileScannerCamera(multiPart: multiPart),
);

/// The real camera: a [MobileScannerController] and its [MobileScanner].
class MobileScannerCamera implements ScannerCamera {
  MobileScannerCamera({required bool multiPart})
      : _controller = multiPart
            // Animated PSBT QRs (Sparrow BBQr, Jade UR, Passport UR) cycle
            // frames at 4 to 8 fps; a throttled detector misses every
            // other frame. The multi-part assembler dedupes identical
            // frames itself.
            ? MobileScannerController(
                detectionSpeed: DetectionSpeed.noDuplicates,
                returnImage: false,
                torchEnabled: false,
                formats: const [BarcodeFormat.qrCode],
                autoStart: !kIsWeb,
              )
            // On the web the sheet alone starts the camera, after its own
            // ask (see [_askBrowser]): the widget's own start would race
            // it with a second camera request. Native unchanged.
            : MobileScannerController(autoStart: !kIsWeb) {
    _controller.addListener(_syncTorch);
  }

  final MobileScannerController _controller;
  final ValueNotifier<bool> _torchOn = ValueNotifier(false);
  final ValueNotifier<bool> _hasTorch = ValueNotifier(true);
  bool _disposed = false;

  /// Web: the browser granted the camera to this session's own request.
  bool _webAccess = false;

  /// Web: the ask in flight, shared by overlapping starts (a resume while
  /// the browser's prompt is up) so the browser is asked once.
  Future<void>? _asking;

  void _syncTorch() {
    if (_disposed) return;
    _torchOn.value = _controller.value.torchState == TorchState.on;
    _hasTorch.value = !(_controller.value.isRunning &&
        _controller.value.torchState == TorchState.unavailable);
  }

  @override
  ValueListenable<bool> get torchOn => _torchOn;

  @override
  ValueListenable<bool> get hasTorch => _hasTorch;

  /// The start in flight, shared by overlapping starts (a resume while
  /// the first is still starting): a second controller start would only
  /// fail with "already starting" and count as a failed try.
  Future<void>? _starting;

  @override
  Future<void> start({bool userTap = false}) => _starting ??=
      _start(userTap: userTap).whenComplete(() => _starting = null);

  Future<void> _start({required bool userTap}) async {
    if (_disposed) return;
    if (kIsWeb) {
      // The browser is asked first, synchronously inside a tap (no await
      // before it); the QR reader loads meanwhile (zxing-wasm from this
      // site where the browser has no QR BarcodeDetector).
      final asking = _webAccess
          ? null
          : (_asking ??=
              _askBrowser(userTap: userTap).whenComplete(() => _asking = null));
      final decoder = prepareWebBarcodeReader()
          .then<Object?>((_) => null, onError: (Object e) => e);
      if (asking != null) await asking;
      if (await decoder != null) throw const ScannerCameraFailed('decoder');
      if (_disposed) return;
    }
    try {
      await _controller.start();
      // mobile_scanner v7 does not throw a start the platform refused (a
      // camera permission that is off, no camera, a browser that blocks
      // it): it keeps the error in its own value and returns. Hand it on,
      // or the sheet takes a dead black preview for a live one and never
      // says why.
      final error = _controller.value.error;
      if (error != null && !_controller.value.isRunning) throw error;
    } on MobileScannerException catch (e) {
      if (e.errorCode == MobileScannerErrorCode.controllerDisposed) {
        // mobile_scanner 7.5: a stop or dispose that lands while the
        // camera is starting ends that start this way. The sheet closing
        // is no failure (nothing to show, nothing to report); a stop
        // that was not ours (a lifecycle pause, the previous sheet still
        // releasing the camera) is worth another try.
        if (_disposed) return;
        throw const ScannerCameraFailed('other');
      }
      if (e.errorCode == MobileScannerErrorCode.permissionDenied) {
        throw const ScannerCameraDenied();
      }
      if (e.errorCode == MobileScannerErrorCode.unsupported) {
        throw const ScannerCameraUnavailable();
      }
      // Web: the decoder script (zxing-wasm, for a browser without
      // BarcodeDetector such as Safari) did not load.
      if (kIsWeb &&
          (e.errorDetails?.message ?? '').contains('BarcodeReader script')) {
        throw const ScannerCameraFailed('decoder');
      }
      rethrow;
    }
  }

  /// Web: ask the browser for the camera ourselves before mobile_scanner
  /// starts. mobile_scanner first picks and loads its decoder and only
  /// then calls `getUserMedia`, so a decoder that never loads (or a
  /// lifecycle stop in between) means the browser is never asked, and
  /// nothing about the permission is known. Asking first makes the
  /// browser prompt where it has not decided yet and names the real
  /// outcome. A stored `granted` skips it (no second camera start).
  /// From a tap, the request goes out first thing, before any await, so
  /// it carries the tap's user activation.
  Future<void> _askBrowser({required bool userTap}) async {
    final String? errorName;
    if (userTap) {
      errorName = await askForWebCamera();
    } else {
      if (!webCameraNeedsAsk(await cameraPermissionState())) {
        _webAccess = true;
        return;
      }
      errorName = await askForWebCamera();
    }
    switch (webCameraOutcome(errorName)) {
      case WebCameraOutcome.granted:
        _webAccess = true;
      case WebCameraOutcome.denied:
        throw const ScannerCameraDenied();
      case WebCameraOutcome.noCamera:
        throw const ScannerCameraUnavailable();
      case WebCameraOutcome.busy:
        throw const ScannerCameraFailed('busy');
      case WebCameraOutcome.failed:
        throw const ScannerCameraFailed('other');
    }
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    await _controller.stop();
  }

  @override
  Future<void> toggleTorch() async {
    if (_disposed) return;
    await _controller.toggleTorch();
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _controller.removeListener(_syncTorch);
    _torchOn.dispose();
    _hasTorch.dispose();
    // `dispose()` is async in v7: fire it so the OS frees the camera as
    // fast as it can (scan, pay, scan again must not find it "in use").
    await _controller.dispose();
  }

  @override
  Widget buildPreview(void Function(BarcodeCapture capture) onDetect) =>
      MobileScanner(
        controller: _controller,
        onDetect: onDetect,
        // The sheet says why the camera is off, in its own words: the
        // package's own placeholder and error text never show.
        placeholderBuilder: (_) => const ColoredBox(color: Colors.black),
        errorBuilder: (_, __) => const ColoredBox(color: Colors.black),
      );
}
