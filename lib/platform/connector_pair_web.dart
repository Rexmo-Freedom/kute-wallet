import 'dart:js_interop';
import 'dart:js_interop_unsafe';

String? takeKutePair([Uri? endpoint]) {
  if (Uri.base.scheme != 'https' &&
      (Uri.base.origin != 'http://localhost:5173' ||
          endpoint?.toString() !=
              'https://kute-staging-backend-ams-zykl3.ondigitalocean.app/mcp')) {
    return null;
  }
  if (!globalContext.has('takeKutePair')) return null;
  final code = globalContext.callMethod<JSString?>('takeKutePair'.toJS)?.toDart;
  return code != null && RegExp(r'^[A-Z2-7]{12}$').hasMatch(code) ? code : null;
}

String? takeKuteReview() {
  if (!globalContext.has('takeKuteReview')) return null;
  final ref =
      globalContext.callMethod<JSString?>('takeKuteReview'.toJS)?.toDart;
  return ref != null &&
          RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$')
              .hasMatch(ref)
      ? ref
      : null;
}

bool takeKuteInbox() =>
    globalContext.has('takeKuteInbox') &&
    globalContext.callMethod<JSBoolean>('takeKuteInbox'.toJS).toDart;

void listenKuteInbox(void Function(bool)? onWake) {
  if (onWake == null) {
    globalContext.delete('kuteInboxWake'.toJS);
    return;
  }
  globalContext.setProperty(
      'kuteInboxWake'.toJS, ((JSBoolean open) => onWake(open.toDart)).toJS);
}

bool get webInboxPushAvailable => globalContext.has('kuteRequestPush');

Future<String?> webInboxToken() async {
  if (!webInboxPushAvailable) return null;
  try {
    final token = await globalContext
        .callMethod<JSPromise<JSString?>>('kuteRequestPush'.toJS)
        .toDart
        .timeout(const Duration(seconds: 24));
    final value = token?.toDart;
    return value != null && value.isNotEmpty ? 'web:$value' : null;
  } catch (_) {
    return null;
  }
}

void listenKutePair(void Function()? onReady) {
  if (onReady == null) {
    globalContext.delete('kutePairReady'.toJS);
    return;
  }
  globalContext.setProperty('kutePairReady'.toJS, onReady.toJS);
}

bool finishKutePair(String pair) =>
    globalContext.has('kutePairApproved') &&
    globalContext
        .callMethod<JSBoolean>('kutePairApproved'.toJS, pair.toJS)
        .toDart;
