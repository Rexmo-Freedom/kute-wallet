/// Ask the browser for the camera (`getUserMedia({video: true})`) and
/// let it go again at once, so the person sees the browser's own prompt
/// before the scanner library loads (mobile_scanner loads its decoder
/// first and only then asks, so a decoder that never loads never asks).
/// Resolves to `null` when the camera was granted, else the name of the
/// error the browser rejected with (`NotAllowedError`, `NotFoundError`,
/// ...). The request is made synchronously, inside the caller's tap when
/// there is one: WebKit asks again after a refusal only from a tap.
/// Native: never called; resolves to `null`.
library;

export 'web_camera_access_native.dart'
    if (dart.library.js_interop) 'web_camera_access_web.dart';
