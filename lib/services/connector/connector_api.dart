import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/services/connector/wallet_snapshot.dart';
import 'package:kute/services/http/shared_http_client.dart';
import 'package:kute/services/wallet_identity_service.dart';

const connectorEnabled = bool.fromEnvironment('KUTE_MCP');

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
    final identity = WalletIdentityService.pubkey;
    bool sameWallet() =>
        stillUnlocked() &&
        identity != null &&
        identity.isNotEmpty &&
        identity == WalletIdentityService.pubkey &&
        identity == AffiliateService.sessionIdentity &&
        AffiliateService.affiliateId != null;
    final result = await AffiliateService.sendWithSession('connector', (auth) {
      if (!sameWallet() ||
          auth['Authorization'] != 'Bearer ${AffiliateService.sessionToken}') {
        throw StateError('Wallet changed');
      }
      return SharedHttpClient.post(uri,
          headers: {...auth, 'Content-Type': 'application/json'},
          body: jsonEncode(fields),
          // The inbox watcher schedules its own retries. Recheck the wallet
          // and session before each attempt, including after an outage.
          kind: HttpCallKind.userAction,
          timeout: const Duration(seconds: 12));
    });
    if (!sameWallet() || result.statusCode < 200 || result.statusCode >= 300) {
      throw StateError('Unavailable');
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
