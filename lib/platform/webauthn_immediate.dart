/// What this browser's WebAuthn client says it can do, from
/// `PublicKeyCredential.getClientCapabilities()` (WebAuthn Level 3,
/// `ClientCapability`). False off the web, where the browser does not
/// apply (the phones have their own quiet mode and no origins).
///
///   * [webauthnImmediateMediation]: `immediateGet`, a sign-in that can run
///     silently, the same probe as the Breez web provider's
///     `supportsImmediateMediation`. Without it a sign-in always shows the
///     browser's sheet, even with no passkey saved ("You don't have any
///     passkeys saved for this website").
///   * [webauthnRelatedOrigins]: `relatedOrigins`, Related Origin Requests:
///     a page whose origin is not under the passkey's RP id may still run
///     ceremonies for it when the RP's `/.well-known/webauthn` lists that
///     origin. True ONLY when the browser answers `true`: a browser without
///     `getClientCapabilities`, or one that leaves the key out ("no
///     assumptions can be made", MDN), or answers false, reads as false.
library;

import 'webauthn_immediate_native.dart'
    if (dart.library.js_interop) 'webauthn_immediate_web.dart' as impl;

Future<bool> webauthnImmediateMediation() => impl.immediateMediation();

Future<bool> webauthnRelatedOrigins() => impl.relatedOrigins();
