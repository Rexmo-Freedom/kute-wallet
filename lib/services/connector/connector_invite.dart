import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/viewed_wallet_provider.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';

/// Approval is provisional until the assistant exchanges the OAuth code.
/// Search needs only the answer to "should I offer setup?" for this wallet.
DateTime? connectedUntil(Iterable<Map<String, dynamic>> grants, DateTime now) {
  DateTime? last;
  for (final g in grants) {
    final expires = g['expiresAt'];
    if (g['pending'] != false || expires is! String) continue;
    final expiry = DateTime.tryParse(expires);
    if (expiry != null && expiry.isAfter(last ?? now)) last = expiry;
  }
  return last;
}

final connectorInviteProvider = FutureProvider.autoDispose<bool>((ref) async {
  if (!connectorEnabled ||
      !ref.watch(sessionUnlockedProvider) ||
      !ref.watch(appVisibleProvider)) {
    return false;
  }
  ref.watch(sessionAuthProvider);
  ref.watch(settingsProvider.select((s) => s.activeWalletId));
  final viewed = ref.watch(viewedWalletIdProvider);
  final container = ref.container;
  final owner = connectorOwner(container);
  if (owner == null || (viewed != null && viewed != owner)) return false;

  // Local builds can explain how to connect without attempting a request.
  if (ConnectorApi.publicEndpoint == null) return true;

  var disposed = false;
  Timer? timer;
  ref.onDispose(() {
    disposed = true;
    timer?.cancel();
  });
  bool current() => !disposed && connectorOwner(container) == owner;
  try {
    final result = await ConnectorApi(current).connections();
    if (!current()) return false;
    final grants = (result['connections'] as List).cast<Map<String, dynamic>>();
    final now = DateTime.now();
    final until = connectedUntil(grants, now);
    if (until != null) {
      // A 30-day delay exceeds the maximum browser timer interval.
      final left = until.difference(now);
      const maximum = Duration(days: 20);
      timer = Timer(left > maximum ? maximum : left, ref.invalidateSelf);
      return false;
    }
    // The browser may finish pairing after the sheet is closed.
    if (grants.any((g) => g['pending'] == true)) {
      timer = Timer(const Duration(seconds: 10), ref.invalidateSelf);
    }
    return true;
  } catch (_) {
    // An unavailable endpoint is not evidence that access was granted.
    // Keep setup reachable so the user can see the error and retry.
    return current();
  }
});
