// The web's label publish (passkey_service.dart, THE WEB'S LABEL PUBLISH):
// never two SDK `store` calls for one label at once (an attempt the app
// stopped waiting for still counts), after a `register()` the SDK's own
// publish is verified by a list before any write, a listed label has
// landed and clears the reminder, and a slow store that lands late is
// counted without a second write.

import 'dart:async';
import 'dart:io';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/services/passkey_prf_service.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/secure/flutter_secret_store.dart';
import 'package:kute/services/tracking_service.dart';

import 'support/fake_secret_store.dart';

/// A relay the page can reach, behind a slow SDK: every `store` reads the
/// relay then writes a NEW event when the label is missing (as
/// `NostrSaltClient::store_label` does), and can be held on [gate].
class _SlowLabels implements PasskeyLabels {
  final relay = <String>[];
  int storeCalls = 0;
  int listCalls = 0;
  int running = 0;
  int maxRunning = 0;
  Completer<void>? gate;
  bool listFails = false;
  bool storeFails = false;

  /// `store` returns without the event reaching the relay.
  bool storeLies = false;

  /// `store` never settles.
  bool storeHangs = false;

  @override
  Future<void> store({required String label}) async {
    storeCalls++;
    running++;
    if (running > maxRunning) maxRunning = running;
    try {
      final missing = !relay.contains(label);
      if (gate != null) await gate!.future;
      if (storeHangs) await Completer<void>().future;
      if (storeFails) throw Exception('relay down');
      if (missing && !storeLies) relay.add(label);
    } finally {
      running--;
    }
  }

  @override
  Future<List<String>> list() async {
    listCalls++;
    if (listFails) throw Exception('relay down');
    return List.of(relay);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _Client implements PasskeyClient {
  _Client(this.labelsFake);
  final _SlowLabels labelsFake;

  @override
  PasskeyLabels labels() => labelsFake;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeKeychain keychain;
  late Directory hiveDir;
  late _SlowLabels labels;
  late List<(String, Map<String, Object>?)> events;
  late List<String> backedUp;

  setUp(() async {
    keychain = FakeKeychain();
    SecretStores.debugOverride(local: keychain.local, synced: keychain.synced);
    PasskeyPrfService.clearMemory();
    hiveDir = await Directory.systemTemp.createTemp('passkey_label_web');
    Hive.init(hiveDir.path);
    labels = _SlowLabels();
    PasskeyService.debugSetClient(_Client(labels));
    PasskeyService.debugResetPendingLabels();
    PasskeyService.debugWebLabelPublish = true;
    PasskeyService.labelPublishBackoff = Duration.zero;
    PasskeyService.webSdkPublishGrace = Duration.zero;
    PasskeyService.webLabelListTimeout = const Duration(milliseconds: 200);
    PasskeyService.webLabelStoreTimeout = const Duration(milliseconds: 30);
    backedUp = [];
    PasskeyService.breez.labelPublishedHandler = (l) async => backedUp.add(l);
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() async {
    TrackingService.debugTrackObserver = null;
    PasskeyService.debugWebLabelPublish = null;
    PasskeyService.debugNow = null;
    PasskeyService.webSdkPublishGrace = const Duration(seconds: 60);
    PasskeyService.webLabelListTimeout = const Duration(seconds: 100);
    PasskeyService.webLabelStoreTimeout = const Duration(seconds: 120);
    PasskeyService.webStoreHardLimit = const Duration(minutes: 5);
    PasskeyService.debugSetClient(null);
    PasskeyService.debugResetPendingLabels();
    PasskeyPrfService.clearMemory();
    SecretStores.debugReset();
    await Hive.close();
    await hiveDir.delete(recursive: true);
  });

  Map<String, Object>? published() => events
      .where((e) => e.$1 == 'passkey_label_published')
      .map((e) => e.$2)
      .lastOrNull;

  test('a slow store that times out is waited for, never doubled, and its '
      'late landing counts', () async {
    labels.gate = Completer<void>();
    final publish =
        PasskeyService.publishLabelInBackground('A · 1', trigger: 'create');
    // The store call has begun (on a busy machine that alone can take
    // longer than the cap: CI once reached the line below with no call
    // yet), then past the first attempt's cap: the SDK call is still
    // running.
    for (var i = 0; i < 1000 && labels.storeCalls == 0; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    await Future<void>.delayed(const Duration(milliseconds: 45));
    expect(labels.storeCalls, 1);
    labels.gate!.complete();
    expect(await publish, isTrue);

    expect(labels.storeCalls, 1);
    expect(labels.maxRunning, 1);
    expect(labels.relay, ['A · 1']);
    expect(await PasskeyService.hasPendingLabel('A · 1'), isFalse);
    expect(backedUp, ['A · 1']);
    expect(published(), containsPair('result', 'landed'));
  });

  test('a retry while the abandoned store still runs joins it: no second '
      'write', () async {
    labels.gate = Completer<void>();
    final first =
        PasskeyService.publishLabelInBackground('A · 1', trigger: 'create');
    expect(await first, isFalse); // three capped attempts, store still runs
    expect(labels.storeCalls, 1);

    final retry =
        PasskeyService.publishLabelInBackground('A · 1', trigger: 'retry');
    await Future<void>.delayed(const Duration(milliseconds: 10));
    labels.gate!.complete();
    expect(await retry, isTrue);
    expect(labels.storeCalls, 1);
    expect(labels.maxRunning, 1);
    expect(labels.relay, ['A · 1']);
    expect(backedUp, ['A · 1']);
  });

  test('after register(): the SDK\'s own publish is listed, nothing written',
      () async {
    var now = DateTime(2026, 12, 1, 16, 54, 49);
    PasskeyService.debugNow = () => now;
    PasskeyService.webSdkPublishGrace = const Duration(milliseconds: 40);
    PasskeyService.breez.debugNoteSdkPublish('A · 1', now);
    // The SDK's background publish lands during the grace.
    Timer(const Duration(milliseconds: 10), () => labels.relay.add('A · 1'));
    final publish =
        PasskeyService.publishLabelInBackground('A · 1', trigger: 'create');
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(labels.listCalls, 0, reason: 'waits for the SDK first');
    expect(await publish, isTrue);
    expect(labels.storeCalls, 0);
    expect(labels.relay, ['A · 1']);
    expect(backedUp, ['A · 1']);
    expect(await PasskeyService.hasPendingLabel('A · 1'), isFalse);
  });

  test('after register(): really missing after the grace, one write', () async {
    PasskeyService.breez.debugNoteSdkPublish('A · 1', DateTime(2000));
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'create'),
        isTrue);
    expect(labels.storeCalls, 1);
    expect(labels.relay, ['A · 1']);
  });

  test('a relay that never answers: pending stays, writes never overlap',
      () async {
    labels.listFails = true;
    labels.storeFails = true;
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'create'),
        isFalse);
    expect(labels.maxRunning, 1);
    expect(labels.storeCalls, lessThanOrEqualTo(3));
    expect(await PasskeyService.hasPendingLabel('A · 1'), isTrue);
    expect(backedUp, isEmpty);
    expect(published(), containsPair('result', 'failed'));
  });

  test('the reminder\'s relay check uses the web cap and confirms a listed '
      'label without writing', () async {
    labels.relay.add('A · 1');
    await PasskeyService.breez.markLabelPending('A · 1');
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'reminder'),
        isTrue);
    expect(labels.storeCalls, 0);
    expect(backedUp, ['A · 1']);
  });

  test('a store that returns is not landed until a list shows the label',
      () async {
    labels.storeLies = true;
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'create'),
        isFalse);
    expect(labels.storeCalls, greaterThanOrEqualTo(1));
    expect(await PasskeyService.hasPendingLabel('A · 1'), isTrue);
    expect(backedUp, isEmpty);
  });

  test('a store that never settles stops blocking after the hard limit',
      () async {
    PasskeyService.webStoreHardLimit = const Duration(milliseconds: 300);
    labels.storeHangs = true;
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'create'),
        isFalse);
    expect(labels.storeCalls, 1, reason: 'no write while the first lives');
    await Future<void>.delayed(const Duration(milliseconds: 320));
    labels.storeHangs = false;
    expect(
        await PasskeyService.publishLabelInBackground('A · 1',
            trigger: 'retry'),
        isTrue);
    expect(labels.storeCalls, 2);
    expect(labels.relay, ['A · 1']);
  });
}
