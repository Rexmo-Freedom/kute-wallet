import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

JSObject? _clipboard() {
  final nav = globalContext['navigator'] as JSObject?;
  return nav?['clipboard'] as JSObject?;
}

/// The asynchronous clipboard with items (absent on an insecure page and
/// in old browsers).
bool supported() {
  try {
    final clipboard = _clipboard();
    return clipboard != null &&
        clipboard.has('write') &&
        globalContext.has('ClipboardItem');
  } catch (_) {
    return false;
  }
}

Future<bool> write(Future<Uint8List?> png, String text) {
  try {
    final blobOf = globalContext['Blob'] as JSFunction;
    JSObject blob(JSAny part, String type) => blobOf.callAsConstructor<JSObject>(
        [part].toJS, <String, Object?>{'type': type}.jsify());
    final items = JSObject();
    // A promise of the PNG: the item is made, and the browser called,
    // inside the tap, while the card is still being captured.
    items['image/png'] = png.then<JSAny?>((bytes) {
      if (bytes == null) throw StateError('no card image');
      return blob(bytes.toJS, 'image/png');
    }).toJS;
    if (text.isNotEmpty) items['text/plain'] = blob(text.toJS, 'text/plain');
    final item = (globalContext['ClipboardItem'] as JSFunction)
        .callAsConstructor<JSObject>(items);
    final written = _clipboard()!
        .callMethod<JSPromise<JSAny?>>('write'.toJS, [item].toJS);
    return written.toDart.then((_) => true, onError: (_) => false);
  } catch (_) {
    png.ignore();
    return Future.value(false);
  }
}
