import 'package:kute/notifications/push_permission.dart';
import 'package:kute/platform/connector_pair.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:kute/platform/platform_caps.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb, ValueNotifier;

class FirebaseService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  /// Push can be used here: the platform has `firebase_messaging`, and on
  /// web a Firebase app exists (web boots without one until web options
  /// are added to firebase_options.dart). Phones and macOS answer true.
  static bool get pushAvailable =>
      PlatformCaps.hasPushNotifications &&
      (!kIsWeb || Firebase.apps.isNotEmpty);

  static Future<void> initialize() async {
    if (!pushAvailable) return;
    _attachMessageListeners();
  }

  /// Wire foreground + tap handlers so push retention shows up in
  /// Analytics. Topics include `prices` and `errors` today; the
  /// payload `type` field (if the backend sets it) makes the event
  /// segmentable. No body text is recorded — those can carry user
  /// PII (recipient names, addresses).
  static bool _listenersAttached = false;

  // Untrusted push data is a wake-up signal only. Fetch details after unlock.
  static final reviewSignal = ValueNotifier<bool>(false);
  static final inboxWake = ValueNotifier<int>(0);
  static bool get inboxPushAvailable => kIsWeb ? webInboxPushAvailable : pushAvailable;

  static void _review(RemoteMessage message) {
    if (message.data['type'] == 'mcp_demo_review' ||
        message.data['type'] == 'mcp_wallet_view') {
      reviewSignal.value = true;
    }
  }

  // A token goes to the current, short-lived grant only after an explicit
  // user action in Connected AIs. Never cache a wallet bearer here.
  static Future<String?> reviewDeviceToken() async {
    if (kIsWeb) return webInboxToken();
    if (!pushAvailable) return null;
    try {
      final status =
          await PushPermission.request(surface: PushPermission.settingsSurface);
      if (!status.isEnabled) return null;
      return await _firebaseMessaging
          .getToken()
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      return null;
    }
  }

  static void _attachMessageListeners() {
    // Attach once per process: a second attach would double every
    // received/opened event (and re-read the same initial message).
    if (_listenersAttached) return;
    _listenersAttached = true;
    FirebaseMessaging.onMessage.listen((message) {
      if (message.data['type'] == 'mcp_demo_review' || message.data['type'] == 'mcp_wallet_view') {
        inboxWake.value++;
      }
      TrackingService.pushNotificationReceived(
          notificationType: _notificationType(message));
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _review(message);
      TrackingService.pushNotificationOpened(
          notificationType: _notificationType(message));
    });
    // The very first launch from a notification tap lands here —
    // onMessageOpenedApp only fires for warm/cold app-to-foreground.
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message == null) return;
      _review(message);
      TrackingService.pushNotificationOpened(
          notificationType: _notificationType(message));
    }).catchError((_) {});
  }

  static final RegExp _categoricalType = RegExp(r'^[a-z][a-z0-9_]{0,39}$');

  /// Categorical push kind for analytics. Only a short snake_case payload
  /// `type` key passes through; anything else (free text, ids, URLs) is
  /// bucketed as 'other', and a missing type falls back to the topic the
  /// message came from ('prices' / 'errors') or 'direct'. Never the title,
  /// body or any other payload field.
  static String _notificationType(RemoteMessage message) {
    final raw = message.data['type']?.toString().trim().toLowerCase();
    if (raw != null && raw.isNotEmpty) {
      return _categoricalType.hasMatch(raw) ? raw : 'other';
    }
    final from = message.from ?? '';
    if (from.startsWith('/topics/')) {
      final topic = from.substring('/topics/'.length).toLowerCase();
      return _categoricalType.hasMatch(topic) ? 'topic_$topic' : 'topic_other';
    }
    return 'direct';
  }

  /// Shows the OS push prompt and wires a grant (topics + AppsFlyer
  /// uninstall token). The automatic once-per-install ask lives in
  /// [PushPermission.requestOnceFromHome]; this is the manual entry.
  static Future<void> requestNotificationPermissions(
      {String surface = PushPermission.settingsSurface}) async {
    await PushPermission.request(surface: surface);
  }

  /// Subscribes to the app's FCM topics. Returns false (never throws)
  /// when the subscribe did not go through, so the caller can retry
  /// later instead of recording a subscription that never happened.
  static Future<bool> subscribeToTopics() async {
    try {
      await _firebaseMessaging.subscribeToTopic('prices');
      await _firebaseMessaging.subscribeToTopic('errors');
    } catch (_) {
      return false;
    }
    TrackingService.notificationSubscribed(type: 'prices');
    TrackingService.notificationSubscribed(type: 'errors');
    return true;
  }
}
