// Creating a passkey wallet on the web: the sign-in ALWAYS comes first, as
// on the phones, so an existing Kute passkey derives the new label and no
// second passkey is minted (founder, 1 December 2026). From 26 November to
// 1 December a browser that knew no Kute credential and could not sign in
// silently went straight to the create, and every such browser added
// another passkey with the same name to the same account.
//
// A browser without the silent mode shows its ordinary sign-in sheet;
// closing it is a cancel on the SIGN-IN sheet (nothing minted, nothing
// saved), after which passkey_choice.dart offers a new passkey and re-runs
// with skipSignIn (passkey_choice_signin_cancel_test.dart).
//
// Since the same day ("We found your wallet"), PasskeyChoice asks with
// `discoverFirst`: a browser or phone that knows no Kute credential runs a
// DISCOVERY first, so wallets already on the passkey are offered before
// anything is created (passkey_found_create_test.dart). The sign-in order
// below is what runs without it: a known credential, or after the offer.

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/screens/creation/passkey_choice.dart';
import 'package:kute/services/passkey_home.dart';

const phrase =
    'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';

Wallet _wallet(String label) => Wallet(
    seed: Seed.mnemonic(mnemonic: phrase, passphrase: null), label: label);

final _cancelled = PasskeyError.prf(PrfProviderError.userCancelled());
final _notFound =
    PasskeyError.prf(PrfProviderError.credentialNotFound('none here'));

void main() {
  late List<String> order;
  late List<WalletConfig> saved;

  // [silent]: whether the browser can ask for a passkey without showing a
  // sheet when there is none (Chrome's immediate mode; Safari has none).
  // [known]: whether this browser already remembers a Kute passkey.
  PasskeyWalletCreation creation({
    required bool web,
    Object? signInError,
    bool silent = true,
    bool known = false,
  }) =>
      PasskeyWalletCreation(
        ceremonies: PasskeyCeremonies(
          signIn: (label) async => throw UnimplementedError(),
          register: (label, name) async => throw UnimplementedError(),
          hasLegacyCredential: () async => false,
          hasKnownCredential: () async => false,
          cacheLabel: (_) async {},
          markPending: (_) async {},
          publishLabel: (_) {},
          kute: PasskeyHomeCeremonies(
            platformRefusesRp: () async => false,
            signIn: (label) async {
              order.add('sign_in');
              if (signInError != null) throw signInError;
              return _wallet(label);
            },
            register: (label, name) async {
              order.add('register');
              return _wallet(label);
            },
            // A browser (or phone) that remembers no Kute passkey.
            hasKnownCredential: () async => known,
            markPending: (_) async {},
            publishLabel: (_) {},
            breezFallback: !web,
            web: web,
            silentCheck: () async => silent,
          ),
        ),
        addWallet: (config) async => saved.add(config),
        primeSpark: () {},
      );

  Future<PasskeyCreationResult> run(PasskeyWalletCreation c,
          {bool skipSignIn = false}) =>
      c.create(
          walletId: 'w1',
          label: 'Daily · 1',
          name: 'Daily',
          skipSignIn: skipSignIn);

  setUp(() {
    order = [];
    saved = [];
  });

  test('web, nothing remembered: an existing passkey answers, none is minted',
      () async {
    final r = await run(creation(web: true));
    expect(order, ['sign_in']);
    expect(r.path, 'sign_in');
    expect(r.home, PasskeyHome.kuteMoney);
    expect(saved.single.passkeyLabel, 'Daily · 1');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('web, the sign-in sheet is closed: a cancel, nothing minted or saved',
      () async {
    await expectLater(
      run(creation(web: true, signInError: _cancelled)),
      throwsA(isA<PasskeySheetCancelled>()
          .having((e) => e.sheet, 'sheet', PasskeySheet.signIn)
          .having((e) => e.home, 'home', PasskeyHome.kuteMoney)),
    );
    expect(order, ['sign_in']);
    expect(saved, isEmpty);
  });

  test('web, after the new-passkey offer is accepted: the create alone',
      () async {
    final r = await run(creation(web: true), skipSignIn: true);
    expect(order, ['register']);
    expect(r.path, 'create_after_cancel');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('web, the browser reports no passkey silently: then the create',
      () async {
    final r = await run(creation(web: true, signInError: _notFound));
    expect(order, ['sign_in', 'register']);
    expect(r.path, 'create');
  });

  // Founder, 1 December 2026, on Safari's "You don't have any passkeys
  // saved for this website" sheet before the create: "first sign in is
  // asking if i have passkey, which is wrong".
  test('web, no silent check, nothing remembered: the create alone, no sheet '
      'first', () async {
    final r = await run(creation(web: true, silent: false));
    expect(order, ['register']);
    expect(r.path, 'create');
    expect(saved.single.passkeyProvider, PasskeyHomes.markerKuteMoney);
  });

  test('web, no silent check, discoverFirst asked: still the create alone',
      () async {
    final r = await creation(web: true, silent: false).create(
        walletId: 'w1', label: 'Daily · 1', name: 'Daily', discoverFirst: true);
    expect(order, ['register']);
    expect(r.path, 'create');
  });

  test('web, no silent check, a passkey remembered here: the sign-in, none '
      'minted', () async {
    final r = await run(creation(web: true, silent: false, known: true));
    expect(order, ['sign_in']);
    expect(r.path, 'sign_in');
  });

  test('phones never create first, whatever the silent check says', () async {
    final r = await run(creation(web: false, silent: false));
    expect(order, ['sign_in']);
    expect(r.path, 'sign_in');
  });

  test('phones: the same order', () async {
    final existing = await run(creation(web: false));
    expect(order, ['sign_in']);
    expect(existing.path, 'sign_in');
    order.clear();
    final fresh = await run(creation(web: false, signInError: _notFound));
    expect(order, ['sign_in', 'register']);
    expect(fresh.path, 'create');
  });

  test('with discoverFirst and nothing known: the discovery replaces the '
      'sign-in', () async {
    final c = PasskeyWalletCreation(
      ceremonies: PasskeyCeremonies(
        hasLegacyCredential: () async => false,
        kute: PasskeyHomeCeremonies(
          platformRefusesRp: () async => false,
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
            throw _notFound;
          },
          hasKnownCredential: () async => false,
          markPending: (_) async {},
          publishLabel: (_) {},
          breezFallback: false,
        ),
      ),
      addWallet: (config) async => saved.add(config),
      primeSpark: () {},
    );
    final r = await c.create(
        walletId: 'w1', label: 'Daily · 1', name: 'Daily', discoverFirst: true);
    expect(order, ['discover', 'register']);
    expect(r.path, 'create');
  });
}
