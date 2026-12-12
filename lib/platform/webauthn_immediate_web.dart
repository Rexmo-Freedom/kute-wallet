import 'dart:js_interop';
import 'dart:js_interop_unsafe';

/// `getClientCapabilities()[key] === true`; false for anything else (no
/// method, no key, false, an error or a slow answer).
Future<bool> _capability(String key) async {
  try {
    final pkc = globalContext['PublicKeyCredential'] as JSObject?;
    if (pkc == null || !pkc.has('getClientCapabilities')) return false;
    final caps = await pkc
        .callMethod<JSPromise<JSObject?>>('getClientCapabilities'.toJS)
        .toDart
        .timeout(const Duration(seconds: 2));
    return (caps?[key] as JSBoolean?)?.toDart ?? false;
  } catch (_) {
    return false;
  }
}

Future<bool> immediateMediation() => _capability('immediateGet');

Future<bool> relatedOrigins() => _capability('relatedOrigins');
