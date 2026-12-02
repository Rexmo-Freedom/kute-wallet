// The Bitcoin deposit address stays put: the same one across SDK
// reconnects, and a fresh one only the first time on a device or once
// money arrived on it and a receive screen opens. It used to change on
// screen the moment a deposit landed, and on every SDK reconnect; then
// the "money arrived" note lived in memory only, so a restart between the
// deposit and the next receive screen showed the paid address forever.
import 'dart:io';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/models/breez/sdk_instance.dart' show BreezSdkSpark;
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/breez_config_provider.dart'
    show breezSDKProvider;
import 'package:kute/providers/breez_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:mocktail/mocktail.dart';

class _Sdk extends Mock implements BreezSdk {}

class _Wrapper extends Mock implements BreezSdkSpark {}

/// A fake SDK: a new address each time one is asked for, else the current
/// one (or [drift] when set). Records what each read asked.
class _FakeSdk {
  _FakeSdk(this.prefix) {
    when(() => sdk.receivePayment(request: any(named: 'request')))
        .thenAnswer((call) async {
      final req = call.namedArguments[#request] as ReceivePaymentRequest;
      final method = req.paymentMethod as ReceivePaymentMethod_BitcoinAddress;
      asked.add(method.newAddress);
      if (down != null) throw down!;
      if (method.newAddress == true) n++;
      final address =
          method.newAddress == true ? '$prefix$n' : (drift ?? '$prefix$n');
      return ReceivePaymentResponse(paymentRequest: address, fee: BigInt.zero);
    });
    when(() => wrapper.instance).thenReturn(sdk);
  }

  final String prefix;
  final sdk = _Sdk();
  final wrapper = _Wrapper();
  final asked = <bool?>[];
  var n = 0;
  String? drift;
  Object? down;
}

ProviderContainer _container(_FakeSdk fake, String walletId) {
  final c = ProviderContainer(overrides: [
    settingsProvider.overrideWith((_) => SettingsModel(Settings(
          currency: 'USD',
          language: 'en',
          btcFormat: 'sats',
          backup: true,
          biometricsEnabled: false,
          bitcoinElectrumNode: '',
          nodeType: '',
          reviewDone: true,
          activeWalletId: walletId,
          wallets: [WalletConfig(id: walletId, name: 'Spending')],
        ))),
    breezSDKProvider.overrideWith((_) async => fake.wrapper),
  ]);
  addTearDown(c.dispose);
  return c;
}

Future<String> _read(ProviderContainer c) {
  c.invalidate(getSparkBitcoinAddressProvider);
  return c.read(getSparkBitcoinAddressProvider.future);
}

Payment _deposit(String txid, {PaymentStatus status = PaymentStatus.completed}) =>
    Payment(
      id: 'p-$txid',
      paymentType: PaymentType.receive,
      status: status,
      amount: BigInt.from(1000),
      fees: BigInt.zero,
      timestamp: BigInt.zero,
      method: PaymentMethod.deposit,
      details: PaymentDetails.deposit(txId: txid, vout: 0),
    );

void main() {
  late Directory dir;
  setUpAll(() async {
    registerFallbackValue(const ReceivePaymentRequest(
        paymentMethod: ReceivePaymentMethod.bitcoinAddress()));
    dir = await Directory.systemTemp.createTemp('spark_address');
    Hive.init(dir.path);
  });
  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });
  setUp(() async {
    SparkDepositAddressRotation.debugReset();
    await (await Hive.openBox('addresses')).clear();
  });

  test('fresh once, then the same address until money arrives and a '
      'receive screen opens', () async {
    final fake = _FakeSdk('bc1q');
    final c = _container(fake, 'spending');

    // First read on this device: a fresh address.
    expect(await c.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    expect(fake.asked, [true]);
    // An SDK reconnect rebuilds the provider: the current address stays.
    await _read(c);
    expect(fake.asked.last, isFalse);
    // Money arrived: nothing changes yet (a receive screen may be open).
    await SparkDepositAddressRotation.request('spending');
    expect(await _read(c), 'bc1q1');
    expect(fake.asked.last, isFalse);
    // The next receive screen opens: now it rotates, once.
    expect(await SparkDepositAddressRotation.apply('spending'), isTrue);
    expect(await _read(c), 'bc1q2');
    expect(fake.asked.last, isTrue);
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    await _read(c);
    expect(fake.asked.last, isFalse);

    // A reconnect whose SDK read answers another address: the one the
    // wallet gave out is still shown (it still receives).
    fake.drift = 'bc1qother';
    expect(await _read(c), 'bc1q2');
    fake.drift = null;
    // The SDK cannot answer at all: still the same address, not nothing.
    fake.down = StateError('offline');
    expect(await _read(c), 'bc1q2');
    fake.down = null;
  });

  test('a request survives a restart and is applied by the next receive '
      'screen', () async {
    final fake = _FakeSdk('bc1q');
    final before = _container(fake, 'spending');
    expect(await before.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    await SparkDepositAddressRotation.request('spending');
    before.dispose();

    // The app is killed: memory is gone, the store is not.
    SparkDepositAddressRotation.debugReset();
    final after = _container(fake, 'spending');
    // A cold start and its reconnects read the pinned address.
    expect(await after.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    expect(await _read(after), 'bc1q1');
    expect(fake.asked.last, isFalse);
    // The receive screen opens: it rotates.
    expect(await SparkDepositAddressRotation.apply('spending'), isTrue);
    expect(await _read(after), 'bc1q2');
    expect(fake.asked.last, isTrue);
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
  });

  test('cleared only once a fresh address is answered and stored', () async {
    final fake = _FakeSdk('bc1q');
    final c = _container(fake, 'spending');
    expect(await c.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    await SparkDepositAddressRotation.request('spending');
    expect(await SparkDepositAddressRotation.apply('spending'), isTrue);

    // The SDK cannot answer the fresh read: the request stands.
    fake.down = StateError('offline');
    await expectLater(_read(c), throwsA(anything));
    fake.down = null;
    SparkDepositAddressRotation.debugReset();
    expect(await SparkDepositAddressRotation.apply('spending'), isTrue);
    expect(await _read(c), 'bc1q2');
    final box = await Hive.openBox('addresses');
    expect(box.get('sparkDepositAddress_spending'), 'bc1q2');
    expect(box.get('sparkDepositRotate_spending'), isNull);
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
  });

  test('requests are per wallet', () async {
    final a = _FakeSdk('bc1qa');
    final b = _FakeSdk('bc1qb');
    final ca = _container(a, 'wallet-a');
    final cb = _container(b, 'wallet-b');
    expect(await ca.read(getSparkBitcoinAddressProvider.future), 'bc1qa1');
    expect(await cb.read(getSparkBitcoinAddressProvider.future), 'bc1qb1');

    await SparkDepositAddressRotation.request('wallet-a');
    expect(await SparkDepositAddressRotation.apply('wallet-b'), isFalse);
    expect(await _read(cb), 'bc1qb1');
    expect(await SparkDepositAddressRotation.apply('wallet-a'), isTrue);
    // Wallet b's reads are untouched by wallet a's rotation being due.
    expect(await _read(cb), 'bc1qb1');
    expect(b.asked.last, isFalse);
    expect(await _read(ca), 'bc1qa2');
  });

  test('a reconnect alone never rotates, even with a request stored',
      () async {
    final fake = _FakeSdk('bc1q');
    final c = _container(fake, 'spending');
    expect(await c.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    await SparkDepositAddressRotation.request('spending');
    for (var i = 0; i < 3; i++) {
      expect(await _read(c), 'bc1q1');
      expect(fake.asked.last, isFalse);
    }
    final box = await Hive.openBox('addresses');
    expect(box.get('sparkDepositRotate_spending'), 'bc1q1');
  });

  test('an unreadable store never rotates', () async {
    final fake = _FakeSdk('bc1q');
    final c = _container(fake, 'spending');
    expect(await c.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    final box = await Hive.openBox('addresses');
    // A value that is not an address (corrupt or foreign) asks nothing.
    await box.put('sparkDepositRotate_spending', 42);
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    await box.put('sparkDepositRotate_spending', '');
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    // Without a wallet id nothing is read at all.
    expect(await SparkDepositAddressRotation.apply(null), isFalse);
    await SparkDepositAddressRotation.request('');
    // The store cannot be opened: no request is made, none is applied.
    await Hive.close();
    final blocked = File('${dir.path}/addresses.hive');
    final saved = await blocked.readAsBytes();
    await blocked.delete();
    await Directory('${dir.path}/addresses.hive').create();
    try {
      await expectLater(Hive.openBox('addresses'), throwsA(anything));
      await SparkDepositAddressRotation.request('spending');
      expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    } finally {
      await Directory('${dir.path}/addresses.hive').delete(recursive: true);
      await blocked.writeAsBytes(saved);
    }
    await Hive.openBox('addresses');
    expect(await _read(c), 'bc1q1');
    expect(fake.asked.last, isFalse);
  });

  test('a request for an address the wallet moved on from is dropped',
      () async {
    final fake = _FakeSdk('bc1q');
    final c = _container(fake, 'spending');
    expect(await c.read(getSparkBitcoinAddressProvider.future), 'bc1q1');
    // Money on an older address the wallet no longer shows asks nothing.
    await SparkDepositAddressRotation.request('spending', address: 'bc1qold');
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    // A stored request whose address is no longer the pinned one is stale.
    final box = await Hive.openBox('addresses');
    await box.put('sparkDepositRotate_spending', 'bc1qold');
    expect(await SparkDepositAddressRotation.apply('spending'), isFalse);
    expect(box.get('sparkDepositRotate_spending'), isNull);
    // The pinned address itself: rotates at the next receive screen.
    await SparkDepositAddressRotation.request('spending', address: 'bc1q1');
    expect(await SparkDepositAddressRotation.apply('spending'), isTrue);
    expect(await _read(c), 'bc1q2');
  });

  group('sparkAddressPaidByClaimedDeposit', () {
    test('a credited deposit paid into the address', () {
      expect(
          sparkAddressPaidByClaimedDeposit({'ABC'}, [_deposit('abc')]), isTrue);
      expect(
          sparkAddressPaidByClaimedDeposit(
              {'abc'}, [_deposit('abc', status: PaymentStatus.pending)]),
          isTrue);
    });

    test('nothing paid in, another tx, or a failed deposit', () {
      expect(sparkAddressPaidByClaimedDeposit({}, [_deposit('abc')]), isFalse);
      expect(
          sparkAddressPaidByClaimedDeposit({'def'}, [_deposit('abc')]), isFalse);
      expect(
          sparkAddressPaidByClaimedDeposit(
              {'abc'}, [_deposit('abc', status: PaymentStatus.failed)]),
          isFalse);
    });
  });
}
