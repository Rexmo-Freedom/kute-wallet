/// Web: `navigator.mediaDevices.getUserMedia({video: true})`, every track
/// stopped as soon as it is granted (web_camera_access.dart).
library;

import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:kute/screens/scanner/scanner_camera_outcome.dart';

/// Not `async`: the request goes out before this returns, inside the
/// caller's user activation.
Future<String?> askForWebCamera() {
  final JSPromise<JSObject> request;
  try {
    final navigator = globalContext['navigator'] as JSObject?;
    final devices = navigator?['mediaDevices'] as JSObject?;
    if (devices == null || !devices.has('getUserMedia')) {
      return Future.value('NotSupportedError');
    }
    final constraints = JSObject()..['video'] = true.toJS;
    request = devices.callMethod<JSPromise<JSObject>>(
        'getUserMedia'.toJS, constraints);
  } catch (e) {
    return Future.value(_errorName(e));
  }
  return request.toDart.then<String?>((stream) {
    try {
      final tracks = stream.callMethod<JSArray<JSObject>>('getTracks'.toJS);
      for (final track in tracks.toDart) {
        track.callMethod<JSAny?>('stop'.toJS);
      }
    } catch (_) {}
    return null;
  }, onError: (Object e) => _errorName(e));
}

String _errorName(Object error) {
  try {
    final name = ((error as JSObject)['name'] as JSString?)?.toDart;
    if (name != null && name.isNotEmpty) return name;
  } catch (_) {}
  return webCameraErrorNameIn(error.toString()) ?? 'UnknownError';
}
