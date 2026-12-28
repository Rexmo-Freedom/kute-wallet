import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/settings/connector_inbox_alert.dart';
import 'package:kute/services/connector/connector_inbox.dart';

Map<String, dynamic> response(List<String> ids, {bool active = true}) => {
      'active': active,
      'items': [
        for (final id in ids)
          {
            'id': id,
            'until': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 4))
                .toIso8601String()
          },
        {'id': 'expired', 'until': '2000-01-01T00:00:00Z'},
        {'id': 'broken', 'until': 'not a time'},
      ]
    };

void main() {
  testWidgets(
      'offline recovery, new connection, disconnect and no late response after lock',
      (tester) async {
    final reads = <List<String>?>[];
    final old = Completer<Map<String, dynamic>>();
    final late = Completer<Map<String, dynamic>>();
    final inbox = ConnectorInbox((known) async {
      reads.add(known);
      switch (reads.length) {
        case 1:
          throw StateError('offline');
        case 2:
          return response(['first']);
        case 3:
          return old.future;
        case 4:
          return response(['next']);
        case 5:
          return response(['next'], active: false);
        default:
          return late.future;
      }
    });
    final states = <List<String>>[];
    inbox.addListener(states.add);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(states.last, ['first']);
    await tester.pump(const Duration(milliseconds: 300));
    expect(reads, [
      null,
      null,
      ['first']
    ]);
    inbox.wake();
    await tester.pump(const Duration(milliseconds: 180));
    expect(reads.last, isNull);
    expect(states.last, ['next']);
    old.complete(response(['stale']));
    await tester.pump();
    expect(states.last, ['next']);
    await tester.pump(const Duration(milliseconds: 300));
    expect(states.last, isEmpty);
    await tester.pump(const Duration(seconds: 10));
    expect(reads.length, 5);
    inbox.wake();
    await tester.pump(const Duration(milliseconds: 180));
    expect(reads.length, 6);
    inbox.dispose();
    late.complete(response(['late']));
    await tester.pump(const Duration(minutes: 6));
    expect(states.last, isEmpty);
    expect(reads.length, 6);
  });

  testWidgets(
      'a narrow screen shows one generic alert, only user taps open the inbox',
      (tester) async {
    tester.view.physicalSize = const Size(320, 650);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var ids = ['first'];
    var opens = 0;
    await tester.pumpWidget(ProviderScope(
        overrides: [
          connectorInboxProvider
              .overrideWith((ref) => ConnectorInbox((_) async => response(ids)))
        ],
        child: MaterialApp(
            home: Scaffold(
                body: Stack(children: [
          ConnectorInboxAlert(openInbox: () => opens++),
        ])))));
    await tester.pump(Duration.zero);
    expect(find.text('New request in Kute'), findsOneWidget);
    expect(find.text('first'), findsNothing);
    expect(opens, 0);
    await tester.tap(find.byTooltip('Hide alert'));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('New request in Kute'), findsNothing);
    expect(opens, 0);
    ids = ['first', 'second'];
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('2 requests in Kute'), findsOneWidget);
    await tester.tap(find.text('Open'));
    await tester.pump();
    expect(opens, 1);
    expect(find.text('2 requests in Kute'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
