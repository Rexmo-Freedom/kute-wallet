// The bar's primary button, lifted above the keyboard, takes the tap
// where it is drawn (kute_shell_bar.dart).
//
// Reported 3 December 2026 (screen recording): on Send, an address typed
// with the keyboard up, Continue tapped, and Review named the first
// Frequent contact instead. The lift was a paint-only Transform over a box
// still laid out at the screen's foot, so the hit test never reached the
// button where it was drawn and the tap fell through to the page under
// it: the contact row there filled its address and went on to the amount.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/shell_bar_harness.dart';

void main() {
  testWidgets(
      'with the keyboard up, a tap on the lifted Continue runs it and '
      'never reaches the page under it', (tester) async {
    installShellBar();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    var continued = 0;
    var underneath = 0;
    await tester.pumpWidget(ProviderScope(
      child: shellBarApp(
        home: Scaffold(
          // The page under the bar: every pixel of it a target, as the
          // Send to step's contact rows are.
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => underneath++,
            child: KuteBarContextScope(
              barContext: KuteBarContext.primary(
                label: 'Continue',
                onPrimary: () => continued++,
                enabled: true,
                source: 'test',
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(barIsPrimary(tester), isTrue);

    // The keyboard comes up: the button rides above it.
    tester.view.viewInsets = const FakeViewPadding(bottom: 900);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();

    final drawn = tester.getCenter(findBarPrimary().last);
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    final keyboardTop = screen.height - 900 / tester.view.devicePixelRatio;
    expect(drawn.dy, lessThan(keyboardTop),
        reason: 'the button is drawn above the keyboard');

    await tester.tapAt(drawn);
    await tester.pumpAndSettle();

    expect(continued, 1, reason: 'the tap runs Continue');
    expect(underneath, 0, reason: 'the page under the button sees nothing');
  });

  testWidgets(
      'the room between the lifted bar and the keyboard stays the page\'s',
      (tester) async {
    installShellBar();
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    var continued = 0;
    var underneath = 0;
    await tester.pumpWidget(ProviderScope(
      child: shellBarApp(
        home: Scaffold(
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => underneath++,
            child: KuteBarContextScope(
              barContext: KuteBarContext.primary(
                label: 'Continue',
                onPrimary: () => continued++,
                enabled: true,
                source: 'test',
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 900);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();

    // Under the button, above the keyboard: the lift is empty room, not
    // a surface that eats the tap.
    final button = tester.getRect(findBarPrimary().last);
    await tester.tapAt(Offset(button.center.dx, button.bottom + 12));
    await tester.pumpAndSettle();

    expect(continued, 0);
    expect(underneath, 1);
  });
}
