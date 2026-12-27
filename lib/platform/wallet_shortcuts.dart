import 'package:flutter/services.dart';

/// The native side keeps one short-lived navigation request in memory. Dart
/// consumes it only on an unlocked top-level screen and never sends figures.
class WalletShortcuts {
  WalletShortcuts(this.onReady);
  final void Function() onReady;
  static const _channel = MethodChannel('kute/shortcuts');
  bool _taking = false;
  bool _attached = false;
  bool _again = false;

  void attach() {
    _attached = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'ready') onReady();
    });
  }

  void detach() {
    _attached = false;
    _channel.setMethodCallHandler(null);
  }

  Future<void> take(bool Function() canOpen, void Function(String) go) async {
    if (!_attached || !canOpen()) return;
    if (_taking) {
      _again = true;
      return;
    }
    _taking = true;
    try {
      final destination = await _channel.invokeMethod<String>('take');
      if (!_attached || !canOpen()) return;
      if (destination == 'dollars') go('/usd');
      if (destination == 'bitcoin') go('/home');
    } on PlatformException {
      // The platform shortcut is optional.
    } on MissingPluginException {
      // Older iOS builds.
    } finally {
      _taking = false;
      if (_attached && _again) {
        _again = false;
        onReady();
      }
    }
  }
}
