// The hero balance shows a 0 only when it is known: the Breez SDK is
// connected, or the wallet was created fresh on this device. While the SDK
// is connecting, failed to connect or waits for a tap, a 0 is the loading
// shimmer, never "₿0" (2 December 2026: a web wallet whose connect had
// failed read ₿0 over its own receives). A last known balance above 0
// shows at once.

import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/home/home.dart' show heroBalanceShowsSkeleton;

void main() {
  test('a brand-new wallet renders 0 instead of the skeleton', () {
    expect(
        heroBalanceShowsSkeleton(
            sdkConnected: false, btcSats: 0, createdEmpty: true),
        isFalse);
  });

  test('connect not finished or failed: a 0 is the skeleton, not ₿0', () {
    // Connecting, failed, or waiting for the passkey tap: all are "not
    // connected" here, whatever the cache holds (a cached 0 included).
    expect(
        heroBalanceShowsSkeleton(
            sdkConnected: false, btcSats: 0, createdEmpty: false),
        isTrue);
  });

  test('a connected SDK shows its 0', () {
    expect(
        heroBalanceShowsSkeleton(
            sdkConnected: true, btcSats: 0, createdEmpty: false),
        isFalse);
  });

  test('a last known balance above 0 shows at once', () {
    expect(
        heroBalanceShowsSkeleton(
            sdkConnected: false, btcSats: 6000, createdEmpty: false),
        isFalse);
  });
}
