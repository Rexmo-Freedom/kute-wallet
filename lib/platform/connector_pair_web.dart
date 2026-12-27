import 'dart:js_interop';
import 'dart:js_interop_unsafe';

String? takeKutePair() {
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
