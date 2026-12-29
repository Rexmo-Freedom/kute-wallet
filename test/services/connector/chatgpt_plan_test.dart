import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/services/connector/chatgpt_plan.dart';
import 'package:pointycastle/export.dart' as pc;

String _url(List<int> bytes) => base64Url.encode(bytes).split('=').first;
String _json(Map value) => _url(utf8.encode(jsonEncode(value)));
const _delta =
    'data: {"type":"response.output_text.delta","delta":"USD 4.20"}\n\n';
const _done =
    'data: {"type":"response.completed","response":{"status":"completed"}}\n\n';

Future<void> _callback(Uri auth, {bool valid = true}) async {
  final redirect = Uri.parse(auth.queryParameters['redirect_uri']!);
  final location = redirect.replace(queryParameters: {
    'state': valid ? auth.queryParameters['state']! : 'wrong',
    'client_id': 'oaiapp_fixture',
    'code': 'one-time',
  });
  final conn = await Socket.connect('127.0.0.1', redirect.port);
  conn.write(
      'GET ${location.path}?${location.query} HTTP/1.1\r\nHost: 127.0.0.1:${location.port}\r\nConnection: close\r\n\r\n');
  await conn.flush();
  final response = await utf8.decoder.bind(conn).join();
  conn.destroy();
  expect(response, startsWith(valid ? 'HTTP/1.1 200' : 'HTTP/1.1 400'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  test('rejects partial streams, tool output and usage limits', () {
    expect(completedPlanAnswer(_delta + _done), 'USD 4.20');
    for (final response in [
      _delta,
      _done,
      '${_delta}data: {"type":"response.incomplete"}\n\n$_done'
    ]) {
      expect(() => completedPlanAnswer(response), throwsFormatException);
    }
    expect(
        () => completedPlanAnswer(
            'data: {"type":"error","code":"subscription_sharing_usage_limit"}'),
        throwsA(isA<PlanLimit>()));
  });

  test('requires plan usage permission before requesting wallet answers',
      () async {
    final session = ChatGPTPlanSession('test', client: MockClient((r) async {
      expect(r.url.path, '/api/accounts/oauth/token');
      return http.Response('{"scope":"openid profile email"}', 200);
    }), openBrowser: (auth) async {
      unawaited(_callback(auth));
      return true;
    });
    addTearDown(session.close);
    await expectLater(session.signIn(), throwsA(isA<PlanAccessDenied>()));
    expect(session.signedIn, isFalse);
  });

  test(
      'loopback consent, PKCE, ID token, expiry, approved data and session isolation',
      () async {
    final random = Random.secure();
    final generator = pc.RSAKeyGenerator()
      ..init(pc.ParametersWithRandom(
          pc.RSAKeyGeneratorParameters(BigInt.from(65537), 2048, 32),
          pc.FortunaRandom()
            ..seed(pc.KeyParameter(Uint8List.fromList(
                List.generate(32, (_) => random.nextInt(256)))))));
    final pair = generator.generateKeyPair();
    final h = pair.publicKey.modulus!.toRadixString(16);
    final n = _url([
      for (int i = 0; i < h.length; i += 2)
        int.parse(h.substring(i, i + 2), radix: 16)
    ]);
    final keys = [
      {'kty': 'RSA', 'kid': 'test', 'e': 'AQAB', 'n': n}
    ];
    var allowed = true;
    var responses = 0;
    late Uri auth;
    late String jwt;
    const clientId = 'oaiapp_fixture';
    final requested = <String>[];
    const sample = {
      'dollars': {'availableCents': 420}
    };
    final client = MockClient((r) async {
      requested.add(r.url.path);
      expect(r.url.scheme, 'https');
      if (r.url.host == 'auth.openai.com') {
        expect(r.headers.containsKey('Authorization'), isFalse);
        if (r.url.path == '/.well-known/jwks.json') {
          return http.Response(jsonEncode({'keys': keys}), 200);
        }
        expect(r.url.path, '/api/accounts/oauth/token');
        expect(r.bodyFields['client_id'], clientId);
        expect(
            r.bodyFields['redirect_uri'], auth.queryParameters['redirect_uri']);
        expect(
            _url(sha256
                .convert(ascii.encode(r.bodyFields['code_verifier']!))
                .bytes),
            auth.queryParameters['code_challenge']);
        final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final body = [
          _json({'alg': 'RS256', 'kid': 'test'}),
          _json({
            'iss': 'https://auth.openai.com',
            'sub': 'person',
            'aud': clientId,
            'nonce': auth.queryParameters['nonce'],
            'iat': now,
            'exp': now + 3600
          }),
        ].join('.');
        final signer = pc.Signer('SHA-256/RSA')
          ..init(
              true, pc.PrivateKeyParameter<pc.RSAPrivateKey>(pair.privateKey));
        jwt =
            '$body.${_url((signer.generateSignature(ascii.encode(body)) as pc.RSASignature).bytes)}';
        return http.Response(
            jsonEncode({
              'access_token': 'access-fixture',
              'token_type': 'Bearer',
              'expires_in': 3600,
              'scope': auth.queryParameters['scope'],
              'id_token': jwt
            }),
            200);
      }
      expect(r.url.host, 'api.openai.com');
      expect(r.headers['Authorization'], 'Bearer access-fixture');
      if (r.url.path == '/v1/models') {
        return http.Response(
            '{"models":[{"slug":"fixture","visibility":"list"}]}', 200);
      }
      expect(r.url.path, '/v1/responses');
      responses++;
      final body = jsonDecode(r.body);
      expect(body['store'], isFalse);
      expect(body['stream'], isTrue);
      expect(body.containsKey('tools'), isFalse);
      expect(jsonDecode(body['input'].single['content']),
          {'question': 'What is available?', 'snapshot': sample});
      return http.Response(_delta + _done, 200);
    });
    final session = ChatGPTPlanSession('wallet-test', client: client,
        openBrowser: (uri) async {
      auth = uri;
      expect(auth.host, 'auth.openai.com');
      expect(auth.queryParameters['code_challenge_method'], 'S256');
      expect(auth.queryParameters['client_id'], 'dynamic_agent_client');
      expect(
          auth.queryParameters['ext_agent_host_id'], startsWith('urn:uuid:'));
      expect(auth.toString(), isNot(contains('wallet-test')));
      unawaited(_callback(auth, valid: false).then((_) => _callback(auth)));
      return true;
    });
    addTearDown(session.close);
    await session.signIn();
    expect(session.signedIn, isTrue);
    expect(
        () => verifyPlanIdentity(jwt, keys,
            client: clientId, nonce: 'unrelated', now: DateTime.now()),
        throwsFormatException);
    expect(
        () => verifyPlanIdentity(jwt, keys,
            client: clientId,
            nonce: auth.queryParameters['nonce']!,
            now: DateTime.now().add(const Duration(days: 1))),
        throwsFormatException);
    expect(
        await session.answer('What is available?', sample,
            stillApproved: () => allowed),
        'USD 4.20');
    await expectLater(
        session.answer('What is available?', sample, stillApproved: () {
          final current = allowed;
          allowed = false;
          return current;
        }),
        throwsFormatException);
    expect(requested.last, '/v1/models');
    expect(responses, 1);
    expect(await session.close(), isTrue);
    expect(session.signedIn, isFalse);
    await expectLater(
        session.answer('What is available?', sample, stillApproved: () => true),
        throwsFormatException);
    final persisted = (await const FlutterSecureStorage().readAll()).toString();
    expect(persisted, contains(clientId));
    expect(persisted, isNot(contains('access-fixture')));
    expect(persisted, isNot(contains('availableCents')));
  });
}
