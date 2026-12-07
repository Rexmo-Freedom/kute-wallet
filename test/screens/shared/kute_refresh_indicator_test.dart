// The app's pull-to-refresh on a laptop: the wheel or the trackpad
// scrolled up at a list's top refreshes; scrolling a list never does.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/screens/shared/kute_refresh_indicator.dart';

void main() {
  late int refreshes;

  Future<void> pumpList(WidgetTester tester, {int rows = 40}) async {
    refreshes = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: KuteRefreshIndicator(
          onRefresh: () async => refreshes++,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < rows; i++)
                SizedBox(height: 60, child: Text('row $i')),
            ],
          ),
        ),
      ),
    ));
  }

  Future<void> wheel(WidgetTester tester, double dy, {double dx = 0}) async {
    final at = tester.getCenter(find.byType(KuteRefreshIndicator));
    await tester.sendEventToBinding(PointerScrollEvent(
      position: at,
      kind: PointerDeviceKind.mouse,
      scrollDelta: Offset(dx, dy),
    ));
    await tester.pump();
  }

  double offset(WidgetTester tester) =>
      tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels;

  testWidgets('wheel up at the top refreshes, once per gesture',
      (tester) async {
    await pumpList(tester);
    await wheel(tester, -100);
    await wheel(tester, -100);
    expect(refreshes, 0);
    await wheel(tester, -100);
    // The spinner comes down (150 ms), then the refresh starts.
    await tester.pump(const Duration(milliseconds: 200));
    expect(refreshes, 1);
    expect(find.byType(RefreshProgressIndicator), findsOneWidget);
    // The rest of the same gesture (a trackpad's momentum) does nothing.
    await wheel(tester, -300);
    await wheel(tester, -300);
    await tester.pumpAndSettle();
    expect(refreshes, 1);
    // A new gesture refreshes again.
    await tester.pump(kKuteWheelGestureGap + const Duration(milliseconds: 50));
    await wheel(tester, -300);
    await tester.pumpAndSettle();
    expect(refreshes, 2);
  });

  testWidgets('a short scroll up at the top does nothing', (tester) async {
    await pumpList(tester);
    await wheel(tester, -100);
    await tester.pump(kKuteWheelGestureGap + const Duration(milliseconds: 50));
    await wheel(tester, -100);
    await tester.pump(kKuteWheelGestureGap + const Duration(milliseconds: 50));
    await wheel(tester, -100);
    await tester.pumpAndSettle();
    expect(refreshes, 0);
  });

  testWidgets('scrolling the list up to its top never refreshes',
      (tester) async {
    await pumpList(tester);
    await wheel(tester, 200);
    expect(offset(tester), 200);
    await tester.pump(kKuteWheelGestureGap + const Duration(milliseconds: 50));
    // One gesture: the list comes back to its top, then the momentum goes on.
    await wheel(tester, -150);
    await wheel(tester, -150);
    expect(offset(tester), 0);
    await wheel(tester, -400);
    await wheel(tester, -400);
    await tester.pumpAndSettle();
    expect(refreshes, 0);
  });

  testWidgets('scrolling down or sideways never refreshes', (tester) async {
    await pumpList(tester);
    await wheel(tester, 400);
    await wheel(tester, -10, dx: -600);
    await tester.pumpAndSettle();
    expect(refreshes, 0);
  });

  testWidgets('an empty list refreshes too', (tester) async {
    await pumpList(tester, rows: 0);
    await wheel(tester, -300);
    await tester.pumpAndSettle();
    expect(refreshes, 1);
  });

  testWidgets('a column beside the list refreshes through its key',
      (tester) async {
    var refreshes = 0;
    final key = GlobalKey<KuteRefreshIndicatorState>();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Row(children: [
          Expanded(
            child: KuteRefreshIndicator(
              key: key,
              onRefresh: () async => refreshes++,
              child: ListView(children: const [Text('row')]),
            ),
          ),
          SizedBox(
            width: 200,
            child: KuteWheelRefresh(
              onRefresh: () => key.currentState?.show(),
              child: const SizedBox.expand(key: ValueKey('side')),
            ),
          ),
        ]),
      ),
    ));
    await tester.sendEventToBinding(PointerScrollEvent(
      position: tester.getCenter(find.byKey(const ValueKey('side'))),
      scrollDelta: const Offset(0, -300),
    ));
    await tester.pumpAndSettle();
    expect(refreshes, 1);
  });
}
