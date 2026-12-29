import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/http/shared_http_client.dart';
import 'package:kute/services/wallet_identity_service.dart';

const connectorEnabled = bool.fromEnvironment('KUTE_MCP');

/// Safe to display. Never forward a response body, token or pairing code.
class ConnectorFailure extends StateError {
  ConnectorFailure(super.message);
}

class ConnectorApi {
  ConnectorApi(this.stillUnlocked);
  final bool Function() stillUnlocked;

  static Uri? get _backend {
    final raw = dotenv.isInitialized ? dotenv.env['BACKEND'] : null;
    final uri = raw == null ? null : Uri.tryParse(raw);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      return null;
    }
    return uri;
  }

  /// Copy only the public resource on the configured API origin. The wallet
  /// URL can contain a one-time pairing secret and is never used here.
  static Uri? get publicEndpoint => _backend?.resolve('/mcp');

  // Recheck ownership after a session renewal, before each send and on return.
  Future<Map<String, dynamic>> _post(String route,
      [Map<String, Object> fields = const {}]) async {
    final base = _backend;
    if (!stillUnlocked() || base == null) {
      throw StateError('Unavailable');
    }
    final uri = base.resolve('/api/v1/connector/$route');
    var identity = WalletIdentityService.pubkey;
    if (identity == null &&
        (dotenv.env['BREEZ_API_KEY'] ?? '').trim().isEmpty) {
      throw ConnectorFailure(
          'Wallet setup is incomplete. This build needs a Breez SDK key.');
    }
    bool sameWallet() =>
        stillUnlocked() &&
        (identity?.isNotEmpty ?? false) &&
        identity == WalletIdentityService.pubkey &&
        identity == AffiliateService.sessionIdentity &&
        AffiliateService.affiliateId != null;
    final result = await AffiliateService.sendWithSession('connector', (auth) {
      // A cold start may establish the wallet identity during session mint.
      // Pin it once. A subsequent re-auth must still match the original.
      identity ??= WalletIdentityService.pubkey;
      if (identity == null) {
        throw ConnectorFailure('Wallet is still starting. Try again shortly.');
      }
      if (!sameWallet() ||
          auth['Authorization'] != 'Bearer ${AffiliateService.sessionToken}') {
        throw ConnectorFailure('Wallet session changed. Reopen your wallet.');
      }
      return SharedHttpClient.post(uri,
          headers: {...auth, 'Content-Type': 'application/json'},
          body: jsonEncode(fields),
          // The inbox watcher schedules its own retries. Recheck the wallet
          // and session before each attempt, including after an outage.
          kind: HttpCallKind.userAction,
          timeout: const Duration(seconds: 12));
    });
    if (!sameWallet()) throw StateError('Wallet changed');
    final status = result.statusCode;
    if (status < 200 || status >= 300) {
      throw ConnectorFailure(switch (status) {
        401 => 'Wallet sign-in expired. Unlock your wallet again.',
        403 => 'This wallet can’t access assistant connections.',
        404 when route == 'inspect' =>
          'Code invalid or expired. Connect again in your assistant.',
        404 => 'Assistant connections aren’t enabled on this server.',
        429 => 'Too many attempts. Try again in a minute.',
        >= 500 => 'Kute’s server is temporarily unavailable.',
        _ => 'Kute couldn’t complete that request.',
      });
    }
    return result.statusCode == 204
        ? <String, dynamic>{}
        : jsonDecode(result.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> inbox(List<String>? known) =>
      _post('inbox', {if (known != null) 'known': known});
  Future<Map<String, dynamic>> inspect(String pair) =>
      _post('inspect', {'pair': pair});
  Future<Map<String, dynamic>> connections() => _post('connections');

  /// A wake-up carries only previously registered grant IDs. It cannot
  /// request other sections, identify a new account or authorize a grant.
  Future<Set<String>> waitRefresh(Set<String> ids) async {
    if (ids.isEmpty || ids.length > 16) return {};
    final result = await _post('wait-refresh', {'ids': ids.toList()});
    final signals = result['ids'];
    if (signals is! List || signals.length > 16) return {};
    return signals.whereType<String>().where(ids.contains).toSet();
  }

  Future<Map<String, dynamic>> openReview(String reference) =>
      _post('review', {'reference': reference});
  Future<void> approve(
      String id, String pair, DollarsSnapshot snapshot, String? device,
      {int durationSeconds = 900}) async {
    await _post('approve', {
      'id': id,
      'pair': pair,
      'scope': snapshot.scope,
      'durationSeconds': durationSeconds,
      'snapshot': snapshot.toJson(),
      if (device != null) 'device': device
    });
  }

  Future<void> refresh(String id, DollarsSnapshot snapshot) async {
    await _post('refresh', {'id': id, 'snapshot': snapshot.toJson()});
  }

  Future<void> disconnect(String id) async {
    await _post('disconnect', {'id': id});
  }

  Future<String> takeView(String id) async {
    final reply = await _post('take-view', {'id': id});
    return reply['view'] as String;
  }

  Future<void> dismiss(String review) async {
    await _post('dismiss', {'id': review});
  }

  Future<void> device(String id, String token) async {
    await _post('device', {'id': id, 'device': token});
  }
}

/// Accept only the known simulated review. No payload is forwarded to order
/// funding, signing, a URL launcher or venue code.
bool isDemoOrder(Object? v) {
  const fixture = {
    'version': 1,
    'kind': 'limit_order',
    'venue': 'hyperliquid',
    'marketType': 'spot',
    'marketId': 'DEMO_MARKET',
    'side': 'buy',
    'quantity': '0.5',
    'quantityUnit': 'base',
    'limitPrice': '20.00',
    'quoteCurrency': 'USDC',
    'timeInForce': 'GTC'
  };
  return v is Map &&
      v.length == fixture.length &&
      fixture.entries.every((e) => v[e.key] == e.value);
}
