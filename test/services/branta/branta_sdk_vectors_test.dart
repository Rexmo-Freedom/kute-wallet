// The real `branta` package behind BrantaPayeeService, offline: Branta's
// own published staging sample codes (developer.branta.pro, Send →
// Staging) against the registry's recorded answers
// (test/fixtures/branta/staging_payments.json, fetched 12 November 2026).
//
// Checks the whole chain Send relies on, per rail: on-chain bitcoin, a
// Lightning invoice, USDC and USDT on Polygon, the swapped-address
// warning, and the privacy model: what reaches Branta is the encrypted
// id (or the invoice encrypted under its own hash), never the address,
// the invoice or the secret; a bare address sends nothing at all.
//
// Since branta 4.4.0 a stablecoin code is an ERC-681 transfer
// (`ethereum:<token>@<chainId>/transfer?address=…`); the Polygon samples
// are the staging ones (published as `pol:` codes) in that form, same id
// and secret. The other rails have no staging samples, so their group
// publishes each through the package's own `addPayment` into an in-memory
// registry and verifies the code it hands back: the same encryption,
// parsing and binding as a real code. The old chain codes (`pol:`,
// `eth:`, `bsc:`, `tron:`, `sol:`) are answered `unknown` without a
// lookup, so USDT on Tron and USDC/USDT on Solana never show a payee.

import 'dart:convert';
import 'dart:io';

import 'package:branta/branta.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kute/helpers/scanned_address.dart';
import 'package:kute/services/branta/branta_payee_service.dart';

const _btcAddr = 'bc1qgw3dzmhnyvcswc9r0v0z0ajtp8ulm4nuyeahwr';
const _btcSecret = '05eb145d-b5cb-452a-9256-0bdfd9a15ffa';
const _btcCode = 'bitcoin:$_btcAddr?branta_id=6SpYCe23r79x0t8rNvmjWqhrg8hen4xz'
    '%2FYSXhNJ9HLSYrTRPnm%2BSwAuf6NOKobnwE%2B3MQBNkyTnCtIWpKKX2E9ZUWVedig%3D%3D'
    '&branta_secret=$_btcSecret';

/// Branta's Tampered sample: the Not found address with the params of the
/// bitcoin sample.
const _swapped = 'bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kv8f3t4';
const _tamperedCode = 'bitcoin:$_swapped?branta_id=6SpYCe23r79x0t8rNvmjWqhrg8hen4xz'
    '%2FYSXhNJ9HLSYrTRPnm%2BSwAuf6NOKobnwE%2B3MQBNkyTnCtIWpKKX2E9ZUWVedig%3D%3D'
    '&branta_secret=$_btcSecret';

const _usdcAddr = '0xAb5801a7D398351b8bE11C439e05C5B3259aeC9B';
const _usdcCode = 'ethereum:0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359@137'
    '/transfer?address=$_usdcAddr&uint256=5e7&user=send&currency=USD'
    '&branta_id=8rnGGWZcg%2Fg3He1OK6yZ6OLOEyusldwIDaoPImRzWjoUGguyXKotuF8ZlGbCZN9TRqx3PdXjvHDdwffdVvIZxmZ00xJvxA%3D%3D'
    '&branta_secret=0515039f-2c31-4467-b62a-4e919079a44e';

const _usdtAddr = '0x278297528c32eCa01295B0d2135984d3442ec963';
const _usdtCode = 'ethereum:0xc2132D05D31c914a87C6611C10748AEb04B58e8F@137'
    '/transfer?address=$_usdtAddr&uint256=5e7&user=send&currency=USD'
    '&branta_id=4WYE9J4TjNitdX7AL%2Fw7frpYdKGwSKHCS5zpFXl%2FlQGwpsQi4%2Fgv5MxgujPFzYMbIKqg2rtyYGpzJCllEA6Qudbi7lLkiA%3D%3D'
    '&branta_secret=c0fab1ee-1526-4efa-b991-9ee138a44cd2';

const _invoice =
    'lnbc10u1p4w23tzpp50uc6g4020tt3ffp5xfpp83k0lcv2spytpymuupqrnsj0eth8jqgsd'
    'qhgfexzmn5vys8xarpva5kuecxq97zvuqsp5tj2a5fd84lhdddzfqz2lwmjqg7n9gp28yy5'
    'vtqd78muyzdt5tmsq9qypsqqcqpf6yv66fkcq609xzk0fcqx82hd7fsjhwrzj8xmq743v5l'
    'rtssrj95r94hyeumqeejgqvtxqy7ks7ec0uc5lc5zxg240xtwgzjtwkmh3aqqm8gyny';

void main() {
  late Map<String, dynamic> fixtures;
  final requests = <Uri>[];
  late BrantaService sdk;
  late BrantaPayeeService service;

  setUpAll(() {
    fixtures = jsonDecode(
            File('test/fixtures/branta/staging_payments.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  setUp(() {
    requests.clear();
    // The registry: a lookup value that is a recorded payment's own
    // (encrypted) destination answers with it; anything else is a 404.
    final client = MockClient((request) async {
      requests.add(request.url);
      final value = request.url.pathSegments.last;
      for (final payments in fixtures.values) {
        final list = payments as List;
        final first = (list.first as Map)['destinations'] as List;
        if ((first.first as Map)['value'] == value) {
          return http.Response(jsonEncode(list), 200,
              headers: {'content-type': 'application/json'});
        }
      }
      return http.Response('', 404);
    });
    sdk = BrantaService(
        environment: BrantaEnvironment.staging, httpClient: client);
    service = BrantaPayeeService(verifier: sdk.verify);
  });

  /// No request carried any of [secrets] (case-insensitive).
  void expectNothingLeaked(List<String> secrets) {
    for (final uri in requests) {
      final sent = Uri.decodeFull(uri.toString()).toLowerCase();
      for (final s in secrets) {
        expect(sent.contains(s.toLowerCase()), isFalse,
            reason: 'a lookup carried "$s": $uri');
      }
    }
  }

  test('on-chain bitcoin: the payee, looked up by the encrypted id only',
      () async {
    service.noteInput(_btcCode);
    final payee = await service.lookup(_btcAddr, BrantaRail.bitcoinOnchain);
    expect(payee?.verified, isTrue);
    expect(payee?.name, 'Branta');
    expect(payee?.logoUrl,
        startsWith('https://staging.guardrail.branta.pro/'));
    expect(requests, hasLength(1));
    expect(requests.single.host, 'staging.guardrail.branta.pro');
    expectNothingLeaked([_btcAddr, _btcSecret]);
    // Paid on Lightning instead, the same code names nobody.
    expect(await service.lookup(_btcAddr, BrantaRail.lightning), isNull);
  });

  test('a swapped address: the warning, never a payee', () async {
    service.noteInput(_tamperedCode);
    final payee = await service.lookup(_swapped, BrantaRail.bitcoinOnchain);
    expect(payee, const BrantaPayee.tampered());
    expectNothingLeaked([_swapped, _btcSecret]);
  });

  test('Lightning: the bare invoice, sent only encrypted under its own hash',
      () async {
    final payee = await service.lookup(_invoice, BrantaRail.lightning);
    expect(payee?.verified, isTrue);
    expect(payee?.name, 'Branta');
    expect(requests, hasLength(1));
    expectNothingLeaked([_invoice.substring(0, 40)]);
  });

  test('USDC on Polygon: the payee only when paid as USDC on Polygon',
      () async {
    service.noteInput(_usdcCode);
    final payee = await service.lookup(_usdcAddr, BrantaRail.usdcPolygon);
    expect(payee?.verified, isTrue);
    expect(payee?.name, 'Branta');
    expect(await service.lookup(_usdcAddr, BrantaRail.usdtPolygon), isNull);
    expectNothingLeaked([_usdcAddr, '0515039f-2c31-4467-b62a-4e919079a44e']);
  });

  test('USDT on Polygon: the payee only when paid as USDT on Polygon',
      () async {
    service.noteInput(_usdtCode);
    expect((await service.lookup(_usdtAddr, BrantaRail.usdtPolygon))?.name,
        'Branta');
    expect(await service.lookup(_usdtAddr, BrantaRail.usdcPolygon), isNull);
    expectNothingLeaked([_usdtAddr, 'c0fab1ee-1526-4efa-b991-9ee138a44cd2']);
  });

  test('the old pol: form of the same sample: no lookup, no payee', () async {
    const old = 'pol:$_usdcAddr?value=50&user=send&currency=USD'
        '&branta_id=8rnGGWZcg%2Fg3He1OK6yZ6OLOEyusldwIDaoPImRzWjoUGguyXKotuF8ZlGbCZN9TRqx3PdXjvHDdwffdVvIZxmZ00xJvxA%3D%3D'
        '&branta_secret=0515039f-2c31-4467-b62a-4e919079a44e';
    service.noteInput(old);
    expect(await service.lookup(_usdcAddr, BrantaRail.usdcPolygon), isNull);
    expect(requests, isEmpty);
  });

  test('a bare address or a bare 0x reaches Branta not at all', () async {
    expect(await service.lookup(_btcAddr, BrantaRail.bitcoinOnchain), isNull);
    expect(await service.lookup(_usdcAddr, BrantaRail.usdcPolygon), isNull);
    expect(requests, isEmpty);
    // Even straight through the package.
    expect((await sdk.verify(_btcAddr)).status, VerifyStatus.unknown);
    expect((await sdk.verify(_usdcAddr)).status, VerifyStatus.unknown);
    expect(requests, isEmpty);
  });

  group('branta 4.4.0 stablecoin rails, round trip', () {
    // Published payments, by their encrypted destination value.
    final registry = <String, Map<String, dynamic>>{};
    final lookups = <Uri>[];
    late BrantaService publisher;
    late BrantaService verifier;
    late BrantaPayeeService payees;

    setUp(() {
      registry.clear();
      lookups.clear();
      final client = MockClient((request) async {
        if (request.method == 'POST') {
          final payment =
              Map<String, dynamic>.from(jsonDecode(request.body) as Map)
                ..['platform'] = 'Branta'
                ..['platform_logo_url'] =
                    'https://staging.guardrail.branta.pro/logo.png';
          for (final d in payment['destinations'] as List) {
            registry[(d as Map)['value'] as String] = payment;
          }
          return http.Response(jsonEncode(payment), 201,
              headers: {'content-type': 'application/json'});
        }
        lookups.add(request.url);
        final hit = registry[request.url.pathSegments.last];
        return hit == null
            ? http.Response('', 404)
            : http.Response(jsonEncode([hit]), 200,
                headers: {'content-type': 'application/json'});
      });
      publisher = BrantaService(
          environment: BrantaEnvironment.staging,
          apiKey: 'test-publisher',
          httpClient: client);
      verifier = BrantaService(
          environment: BrantaEnvironment.staging, httpClient: client);
      payees = BrantaPayeeService(verifier: verifier.verify);
    });

    /// A merchant's code for [address] on [type], as Branta hands it out.
    /// [prefix] is the code up to its query: `ethereum:<token>@<chainId>
    /// /transfer` (the deposit address goes in `address=`), or an old chain
    /// scheme such as `tron:<address>`.
    Future<({String code, String secret})> publish(
        String prefix, String address, DestinationType type) async {
      final result = await publisher.addPayment(
          PaymentBuilder().addDestination(address, type: type).build());
      final id = result.payment.destinations.single.value;
      final params = '&branta_id=${Uri.encodeComponent(id)}'
          '&branta_secret=${Uri.encodeComponent(result.secret)}';
      return (
        code: prefix.startsWith('ethereum:')
            ? '$prefix?address=$address&uint256=5e7$params'
            : '$prefix?value=50&currency=USD$params',
        secret: result.secret,
      );
    }

    const deposit = '0x278297528c32eCa01295B0d2135984d3442ec963';
    // (ERC-681 prefix, Branta type, Kute's rail, Kute's chain slug, asset,
    // a rail on the same address Kute must not badge)
    final rails = [
      (
        'ethereum:0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48@1/transfer',
        DestinationType.usdcEthereum,
        BrantaRail.usdcEthereum,
        'ethereum',
        'USDC',
        BrantaRail.usdtEthereum,
      ),
      (
        'ethereum:0xdAC17F958D2ee523a2206206994597C13D831ec7@1/transfer',
        DestinationType.usdtEthereum,
        BrantaRail.usdtEthereum,
        'ethereum',
        'USDT',
        BrantaRail.usdtPolygon,
      ),
      (
        'ethereum:0x8AC76a51cc950d9822D68b83fE1Ad97B32Cd580d@56/transfer',
        DestinationType.usdcBsc,
        BrantaRail.usdcBsc,
        'bsc',
        'USDC',
        BrantaRail.usdcEthereum,
      ),
      (
        'ethereum:0x55d398326f99059fF775485246999027B3197955@56/transfer',
        DestinationType.usdtBsc,
        BrantaRail.usdtBsc,
        'bsc',
        'USDT',
        BrantaRail.usdcBsc,
      ),
      (
        'ethereum:0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913@8453/transfer',
        DestinationType.usdcBase,
        BrantaRail.usdcBase,
        'base',
        'USDC',
        BrantaRail.usdtBase,
      ),
      (
        'ethereum:0xfde4C96c8593536E31F229EA8f37b2ADa2699bb2@8453/transfer',
        DestinationType.usdtBase,
        BrantaRail.usdtBase,
        'base',
        'USDT',
        BrantaRail.usdcBase,
      ),
      (
        'ethereum:0xaf88d065e77c8cC2239327C5EDb3A432268e5831@42161/transfer',
        DestinationType.usdcArbitrum,
        BrantaRail.usdcArbitrum,
        'arbitrum',
        'USDC',
        BrantaRail.usdtArbitrum,
      ),
      (
        'ethereum:0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9@42161/transfer',
        DestinationType.usdtArbitrum,
        BrantaRail.usdtArbitrum,
        'arbitrum',
        'USDT',
        BrantaRail.usdcArbitrum,
      ),
    ];

    for (final (prefix, type, rail, chain, asset, wrong) in rails) {
      test('${type.jsonValue}: the payee only when paid on that very rail',
          () async {
        const address = deposit;
        final (:code, :secret) = await publish(prefix, address, type);
        // What Kute pays for this code: its address, on this rail.
        expect(bareRecipientAddress(code), address);
        expect(bareCrossChainRecipient(code), address);
        expect(brantaRailFor(assetCode: asset, chain: chain), rail);

        payees.noteInput(code);
        final payee = await payees.lookup(address, rail);
        expect(payee?.verified, isTrue);
        expect(payee?.name, 'Branta');
        expect(payee?.logoUrl, 'https://staging.guardrail.branta.pro/logo.png');
        // Another token or another network on the same address: nothing.
        expect(await payees.lookup(address, wrong), isNull);

        // Branta saw the encrypted id only: never the address or secret.
        expect(lookups, isNotEmpty);
        for (final uri in lookups) {
          final sent = Uri.decodeFull(uri.toString()).toLowerCase();
          expect(sent.contains(address.toLowerCase()), isFalse);
          expect(sent.contains(secret.toLowerCase()), isFalse);
        }
      });
    }

    test('Tron and Solana codes: no verify code since 4.4.0, so no payee',
        () async {
      for (final (prefix, address, type, rail) in [
        (
          'tron:T9yD14Nj9j7xAB4dbGeiX9h8unkKHxuWwb',
          'T9yD14Nj9j7xAB4dbGeiX9h8unkKHxuWwb',
          DestinationType.usdtTron,
          BrantaRail.usdtTron
        ),
        (
          'sol:Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB',
          'Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB',
          DestinationType.usdtSolana,
          BrantaRail.usdtSolana
        ),
      ]) {
        final (:code, secret: _) = await publish(prefix, address, type);
        payees.noteInput(code);
        expect(await payees.lookup(address, rail), isNull);
      }
      expect(lookups, isEmpty);
    });

    test('eth: and bsc: codes name their network for the Dollars Send', () {
      expect(
          evmPaymentChainId('eth:0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
              '?branta_id=x&branta_secret=y'),
          1);
      expect(
          evmPaymentChainId('BSC:0x55d398326f99059fF775485246999027B3197955'),
          56);
    });

    test('a swapped deposit address: the warning, never a payee', () async {
      const swapped = '0x1111111111111111111111111111111111111111';
      final t = await publish(
          'ethereum:0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913@8453/transfer',
          deposit,
          DestinationType.usdcBase);
      payees.noteInput(t.code.replaceFirst(deposit, swapped));
      expect(await payees.lookup(swapped, BrantaRail.usdcBase),
          const BrantaPayee.tampered());
    });

    test('a bare address on a new rail reaches Branta not at all', () async {
      const sol = 'Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB';
      await publish('sol', sol, DestinationType.usdtSolana);
      expect(await payees.lookup(sol, BrantaRail.usdtSolana), isNull);
      expect((await verifier.verify(sol)).status, VerifyStatus.unknown);
      expect((await verifier.verify('sol:$sol')).status, VerifyStatus.unknown);
      expect(lookups, isEmpty);
    });
  });
}
