// WE FOUND YOUR WALLET at Create account (founder, 1 December 2026): a
// device or browser that knows no Kute credential DISCOVERS first, so a
// passkey that already holds wallets is offered before anything is created
// (passkey_found_offer.dart). A passkey with no wallet gets the new label
// pinned to its credential; no passkey mints as before; "Create a new
// wallet" from the offer derives a new label on the found passkey and
// never mints.

import 'dart:typed_data';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/screens/creation/passkey_choice.dart';
import 'package:kute/services/passkey_home.dart';
import 'package:kute/services/passkey_service.dart';

const phrase =
    'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';

Wallet _wallet(String label) => Wallet(
    seed: Seed.mnemonic(mnemonic: phrase, passphrase: null), label: label);

final _cancelled = PasskeyError.prf(PrfProviderError.userCancelled());
final _notFound =
    PasskeyError.prf(PrfProviderError.credentialNotFound('none here'));
final _cred = Uint8List.fromList([7, 8, 9]);

void main() {
  late List<String> order;
  late List<WalletConfig> saved;
  late List<Uint8List?> pinnedTo;

  PasskeyWalletCreation creation({
    bool web = false,
    bool known = false,
    bool refusesRp = false,
    List<String> labels = const [],
    Object? discoverError,
    Object? signInOnError,
    bool tapBeforeFoundSignIn = false,
  }) =>
      PasskeyWalletCreation(
        ceremonies: PasskeyCeremonies(
          // The Breez home: never asked by anything here.
          signIn: (label) async {
            order.add('breez_sign_in');
            return _wallet(label);
          },
          register: (label, name) async {
            order.add('breez_register');
            return _wallet(label);
          },
          hasLegacyCredential: () async => false,
          hasKnownCredential: () async => false,
          cacheLabel: (_) async {},
          markPending: (_) async {},
          publishLabel: (_) {},
          kute: PasskeyHomeCeremonies(
            platformRefusesRp: () async => refusesRp,
            signIn: (label) async {
              order.add('sign_in');
              return _wallet(label);
            },
            register: (label, name) async {
              order.add('register');
              return _wallet(label);
            },
            discover: () async {
              order.add('discover');
              if (discoverError != null) throw discoverError;
              return PasskeyDiscovery(
                  labels: labels, credentialId: _cred, home: PasskeyHome.kuteMoney);
            },
            signInOnCredential: (label, id) async {
              order.add('sign_in_on');
              pinnedTo.add(id);
              if (signInOnError != null) throw signInOnError;
              return _wallet(label);
            },
            hasKnownCredential: () async => known,
            markPending: (_) async {},
            publishLabel: (_) {},
            breezFallback: !web,
            tapBeforeFoundSignIn: tapBeforeFoundSignIn,
          ),
        ),
        addWallet: (config) async => saved.add(config),
        primeSpark: () {},
      );

  Future<PasskeyCreationResult> run(PasskeyWalletCreation c,
          {bool discoverFirst = true, FoundPasskeyCredential? onFound}) =>
      c.create(
        walletId: 'w1',
        label: 'Daily · 1',
        name: 'Daily',
        discoverFirst: discoverFirst,
        onFoundPasskey: onFound,
      );

  setUp(() {
    order = [];
    saved = [];
    pinnedTo = [];
  });

  test('nothing known and wallets found: the offer, nothing created',
      () async {
    await expectLater(
      run(creation(labels: ['Savings · 1710000000000'])),
      throwsA(isA<PasskeyWalletsFound>()
          .having((e) => e.discovery.labels, 'labels',
              ['Savings · 1710000000000'])
          .having((e) => e.discovery.credentialId, 'credential', _cred)),
    );
    expect(order, ['discover']);
    expect(saved, isEmpty);
  });

  test('a passkey with no wallet: the new label pinned to it, nothing minted',
      () async {
    final r = await run(creation());
    expect(order, ['discover', 'sign_in_on']);
    expect(pinnedTo.single, _cred);
    expect(r.path, 'sign_in');
    expect(r.home, PasskeyHome.kuteMoney);
    expect(saved.single.passkeyLabel, 'Daily · 1');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('no passkey (the typed not-found): minted as today', () async {
    final r = await run(creation(discoverError: _notFound));
    expect(order, ['discover', 'register']);
    expect(r.path, 'create');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('the discovery sheet closed: the sign-in cancel of today', () async {
    await expectLater(
      run(creation(web: true, discoverError: _cancelled)),
      throwsA(isA<PasskeySheetCancelled>()
          .having((e) => e.sheet, 'sheet', PasskeySheet.signIn)
          .having((e) => e.passkeyFound, 'passkeyFound', isFalse)
          .having((e) => e.home, 'home', PasskeyHome.kuteMoney)),
    );
    expect(order, ['discover']);
    expect(saved, isEmpty);
  });

  // Review item 3(a): a discovery that fails for another reason (the relays
  // that list the wallets unreachable, a timeout) creates NOTHING: no mint,
  // and not the recovery-phrase fallback either (PasskeyStepFailed would
  // lead there).
  for (final (name, error) in [
    ('relays unreachable', PasskeyError.relayConnectionFailed('offline')),
    ('relay read failed', PasskeyError.nostrReadFailed('timeout')),
    ('anything else', StateError('timeout')),
  ]) {
    test('discovery fails ($name): nothing created, no fallback', () async {
      await expectLater(
          run(creation(web: name == 'anything else', discoverError: error)),
          throwsA(isA<PasskeyDiscoveryFailed>()
              .having((e) => e.cause, 'cause', error)));
      expect(order, ['discover']);
      expect(saved, isEmpty);
    });
  }

  test('web: a passkey with no wallet stops for a tap before the pinned '
      'sign-in', () async {
    await expectLater(
        run(creation(web: true, tapBeforeFoundSignIn: true)),
        throwsA(isA<PasskeyFoundEmpty>().having(
            (e) => e.discovery.credentialId, 'credential', _cred)));
    expect(order, ['discover']);
    expect(saved, isEmpty);
  });

  test('a known Kute credential signs in as today, no discovery', () async {
    final r = await run(creation(known: true, labels: ['Savings · 1']));
    expect(order, ['sign_in']);
    expect(r.path, 'sign_in');
  });

  test('after the offer (discoverFirst off): the sign-in of today', () async {
    await run(creation(labels: ['Savings · 1']), discoverFirst: false);
    expect(order, ['sign_in']);
  });

  test('"Create a new wallet": a new label on the found passkey, no mint',
      () async {
    final r = await run(creation(labels: ['Savings · 1']),
        onFound: FoundPasskeyCredential(_cred));
    expect(order, ['sign_in_on']);
    expect(pinnedTo.single, _cred);
    expect(r.path, 'sign_in');
    expect(saved.single.passkeyLabel, 'Daily · 1');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('on the found passkey, a not-found never mints', () async {
    await expectLater(
        run(creation(signInOnError: _notFound),
            onFound: FoundPasskeyCredential(_cred)),
        throwsA(isA<PasskeyStepFailed>()));
    expect(order, ['sign_in_on']);
    expect(saved, isEmpty);
  });

  test('on the found passkey, a cancel is marked so no new passkey is offered',
      () async {
    await expectLater(
        run(creation(signInOnError: _cancelled)),
        throwsA(isA<PasskeySheetCancelled>()
            .having((e) => e.passkeyFound, 'passkeyFound', isTrue)));
    expect(order, ['discover', 'sign_in_on']);
    expect(saved, isEmpty);
  });

  test('on the found passkey, a refused RP never falls back to Breez',
      () async {
    await expectLater(
        run(creation(refusesRp: true), onFound: FoundPasskeyCredential(_cred)),
        throwsA(isA<PasskeyStepFailed>()));
    expect(order, isEmpty);
  });

  test('the web never touches the Breez home', () async {
    await expectLater(run(creation(web: true, labels: ['Savings · 1'])),
        throwsA(isA<PasskeyWalletsFound>()));
    await run(creation(web: true), onFound: FoundPasskeyCredential(_cred));
    await run(creation(web: true, discoverError: _notFound));
    expect(order.where((o) => o.startsWith('breez')), isEmpty);
  });
}
