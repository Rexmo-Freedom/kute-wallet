/// COPYING A SHARE CARD IN A LAPTOP'S BROWSER (founder, 12 December 2026,
/// of a card shared from the web app on a Mac: Share opened the macOS
/// share menu, its "Copy" put the card on the clipboard twice, as a file
/// and as an image, without the message, and WhatsApp pasted two copies
/// of the card and no link).
///
/// The share menu's Copy is the system's and cannot be mended from a
/// page, so in a browser on a laptop a card's button (still "Share") does
/// not open it: it writes the card to the clipboard itself, ONE item holding the PNG
/// and, beside it, the message with its link as plain text (an app that
/// pastes pictures takes the picture once; a text field takes the text).
/// A phone's browser and the phone apps keep the system's share sheet.
///
/// THE WRITE STARTS INSIDE THE TAP. A browser takes a clipboard write
/// only from a user's gesture, and Safari forgets the gesture across the
/// frames a card's capture takes. So [WebCardClipboard.write] is handed
/// the capture still running and calls the browser before anything is
/// awaited: the clipboard item carries a promise of the PNG. Callers must
/// call it with no `await` between the tap and the call.
library;

import 'dart:typed_data';

import 'package:flutter/foundation.dart'
    show
        TargetPlatform,
        defaultTargetPlatform,
        kIsWeb,
        visibleForTesting;

import 'web_card_clipboard_native.dart'
    if (dart.library.js_interop) 'web_card_clipboard_web.dart' as impl;

abstract final class WebCardClipboard {
  /// Tests: whether a card's button copies, whatever the platform.
  @visibleForTesting
  static bool? debugActive;

  /// Tests: stands in for the browser's clipboard.
  @visibleForTesting
  static Future<bool> Function(Future<Uint8List?> png, String text)?
      debugWriter;

  /// Whether a card's button copies the card instead of opening the
  /// system's share sheet: a browser on a laptop (the web build on macOS,
  /// Windows or Linux; an iPad's Safari answers as iOS) whose clipboard
  /// takes an image.
  static bool get active =>
      debugActive ??
      (kIsWeb &&
          (defaultTargetPlatform == TargetPlatform.macOS ||
              defaultTargetPlatform == TargetPlatform.windows ||
              defaultTargetPlatform == TargetPlatform.linux) &&
          impl.supported());

  /// Puts the card on the clipboard: [png] (its capture, still running)
  /// as one image and [text] beside it as plain text. Resolves to whether
  /// the browser took it (false: no image, a refusal, a browser without
  /// the API). Not `async` on purpose: the browser is called before this
  /// returns (see the library comment).
  static Future<bool> write(Future<Uint8List?> png, {required String text}) =>
      (debugWriter ?? impl.write)(png, text);
}
