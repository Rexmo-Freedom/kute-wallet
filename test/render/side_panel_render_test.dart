// Every sheet at the side on a laptop (founder, 24 November 2026, of
// Receive and the Bitcoin receive opened from the top bar as centred
// panels: "these ones should open to the side like on fullscreen mode";
// 9 December 2026, of every other sheet: "every form opens as a right
// side panel", "never a centred floating card"; kute_wide_frames.dart,
// EVERY SHEET AT THE SIDE). On EXPANDED a sheet opens at the window's
// right edge, full height, `kuteSidePanelWidth` wide, whatever opened it,
// and a step opened from it stacks in the same place with no second dim;
// a real alert stays small and centred; MEDIUM and a phone keep their
// bottom sheets. The scanner in a panel draws one close and no drag
// handle. In a browser (EXPANDED from 600, an iPad) the panel never
// passes the window, leaves a strip of the page to tap, and ends at the
// on-screen keyboard with its primary above it.
//
// Also a look by eye, light and dark, at 1440x900, 1180x820, 1920x1080,
// 2400x1350, a browser's 820x1180, 768x1024 and 620x900, and 430x932 (a
// phone, as before), written only when asked:
//   SIDE_PANEL_RENDER=<dir> flutter test test/render/side_panel_render_test.dart

import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_alert_dialog.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_dialog.dart';
import 'package:kute/screens/shared/kute_page_route.dart';
import 'package:kute/screens/shared/kute_success_overlay.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/screens/receive/receive_sheet.dart';
import 'package:kute/screens/scanner/scanner_sheet.dart'
    show showRoutingScannerSheet;
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';

import '../helpers/bitcoin_receive_harness.dart';
import '../helpers/fake_scanner_camera.dart';
import '../helpers/runtime_policy_fixture.dart';

final _dir = Platform.environment['SIDE_PANEL_RENDER'];

const _card = ValueKey('kute-dialog-card');

Future<void> _shoot(WidgetTester tester, String name) async {
  debugDisableShadows = false;
  for (final o in tester.allRenderObjects) {
    o.markNeedsPaint();
  }
  await tester.pump();
  await tester.runAsync(() async {
    final view = tester.binding.renderViews.first;
    final layer = view.debugLayer! as OffsetLayer;
    final image = await layer.toImage(Offset.zero & view.size, pixelRatio: 1);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory(_dir!).createSync(recursive: true);
    File('$_dir/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
  debugDisableShadows = true;
  await tester.pump();
}

/// [open] as a top bar action opens it: in the action's side zone.
Future<void> Function(BuildContext) _fromTopBar(
        Future<void> Function(BuildContext) open) =>
    (context) => KuteSideFlow.run(() => open(context));

/// A page that opens a panel as the router builds it (the way the
/// scanner's hand-off reaches Send: `router.push`, the route built in the
/// next frame).
class _PanelPage extends Page<void> {
  const _PanelPage({super.key, required this.label});

  final String label;

  @override
  Route<void> createRoute(BuildContext context) => KuteDialogRoute<void>(
        settings: this,
        builder: (_) => SizedBox(height: 300, child: Text(label)),
      );
}

/// A window with a router: `/` holds [home], `/next` is a panel page.
Future<GoRouter> _pumpRouter(WidgetTester tester, Widget home,
    {Size size = const Size(1440, 900)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, __) => home),
    GoRoute(
        path: '/next',
        pageBuilder: (_, state) =>
            _PanelPage(key: state.pageKey, label: 'next panel')),
  ]);
  addTearDown(router.dispose);
  await tester.pumpWidget(ProviderScope(
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      builder: (_, __) => MaterialApp.router(
        theme: buildLightTheme(),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  ));
  await tester.pump();
  return router;
}

/// Opens a panel that says [label].
Future<void> _panel(BuildContext context, String label,
        {WidgetBuilder? builder}) =>
    showKuteDialog<void>(
      context: context,
      builder: builder ?? (_) => SizedBox(height: 300, child: Text(label)),
    );

/// The panel holding [label].
Rect _cardOf(WidgetTester tester, String label) => tester.getRect(find
    .ancestor(of: find.text(label), matching: find.byKey(_card))
    .first);

/// Whether the panel holding [label] sits at the window's right edge,
/// full height.
bool _atSide(WidgetTester tester, String label,
    {Size window = const Size(1440, 900)}) {
  final rect = _cardOf(tester, label);
  return rect.right == window.width &&
      rect.top == 0 &&
      rect.height == window.height &&
      rect.width == kuteSidePanelWidth;
}

/// The route of the panel holding [label].
KuteDialogRoute<dynamic> _routeOf(WidgetTester tester, String label) =>
    ModalRoute.of(tester.element(find.text(label)))! as KuteDialogRoute;

/// The panel sits at the window's right edge, full height.
void _expectSide(WidgetTester tester, Size window, {int count = 1}) {
  final cards = find.byKey(_card);
  expect(cards, findsNWidgets(count));
  final rect = tester.getRect(cards.last);
  expect(rect.right, window.width);
  expect(rect.top, 0);
  expect(rect.height, window.height);
  expect(rect.width, kuteSidePanelWidth);
}

void main() {
  setUp(() async {
    KuteSideFlow.reset();
    final policy = runtimePolicyFixture();
    RuntimeCapabilitiesService.debugInstance = policy;
    await policy.refresh();
    TrackingService.debugTrackObserver = (_, __) {};
  });

  tearDown(() {
    KuteSideFlow.reset();
    KuteLayout.debugWeb = false;
    RuntimeCapabilitiesService.debugInstance = null;
    TrackingService.debugTrackObserver = null;
  });

  const laptop = Size(1440, 900);

  testWidgets('Receive from the top bar opens at the side, its steps too',
      (tester) async {
    await openBitcoinReceive(tester, ReceiveWorld(),
        size: laptop, open: _fromTopBar(showBitcoinQrReceiveSheet));
    await tester.pump(const Duration(milliseconds: 400));
    _expectSide(tester, laptop);
    // Request amount: a step from a step, in the same place.
    await tester.tap(find.byKey(const ValueKey('receive-request-amount')));
    await settleReceive(tester);
    await tester.pump(const Duration(milliseconds: 400));
    _expectSide(tester, laptop, count: 2);
    expect(tester.takeException(), isNull);
    await closeBitcoinReceive(tester);
  });

  testWidgets('a sheet nothing armed opens at the side as well',
      (tester) async {
    await openBitcoinReceive(tester, ReceiveWorld(), size: laptop);
    await tester.pump(const Duration(milliseconds: 400));
    _expectSide(tester, laptop);
    await closeBitcoinReceive(tester);
  });

  testWidgets('a phone keeps its bottom sheet', (tester) async {
    await openBitcoinReceive(tester, ReceiveWorld(),
        size: const Size(430, 932),
        open: _fromTopBar(showBitcoinQrReceiveSheet));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(_card), findsNothing);
    await closeBitcoinReceive(tester);
  });

  testWidgets('the scanner in a side panel: one close, no drag handle',
      (tester) async {
    final cameras = FakeScannerCameras();
    await openBitcoinReceive(tester, ReceiveWorld(),
        size: laptop,
        overrides: [cameras.override],
        open: _fromTopBar(showRoutingScannerSheet));
    await tester.pump(const Duration(milliseconds: 400));
    _expectSide(tester, laptop);
    expect(find.byKey(const ValueKey('scanner-close')), findsOneWidget);
    expect(find.byKey(const ValueKey('kute-dialog-close')), findsNothing);
    await closeBitcoinReceive(tester);
  });

  group('the window alone decides', () {
    late BuildContext home;
    Widget homePage() => Builder(builder: (context) {
          home = context;
          return const Scaffold(body: SizedBox.expand());
        });

    /// A panel's slide in or out, whole.
    Future<void> opened(WidgetTester tester) async {
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
    }

    Future<void> frames(WidgetTester tester, [int n = 3]) async {
      for (var i = 0; i < n; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
    }

    /// A sheet as the app opens one, with a primary for the bar.
    Future<void> sheet(BuildContext context, String label) =>
        showAppBottomSheet<void>(
          context: context,
          builder: (_) => AppBottomSheetContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBottomSheetHeader(title: label),
                const TextField(),
                KuteBarContextScope(
                  barContext: KuteBarContext.primary(
                      label: 'Continue', onPrimary: () {}),
                  child: const SizedBox(height: 80),
                ),
              ],
            ),
          ),
        );

    Future<void> alert(BuildContext context) => showKuteAlert<void>(
          context: context,
          builder: (ctx) => CustomAlertDialog(
            title: 'Delete it?',
            content: 'This cannot be undone.',
            buttons: [
              CustomAlertAction(
                  text: 'Delete', onPressed: () => Navigator.of(ctx).pop()),
            ],
          ),
        );

    for (final window in const [
      Size(1440, 900),
      Size(1920, 1080),
      Size(2400, 1350),
      Size(900, 700),
    ]) {
      final at = '${window.width.toInt()}x${window.height.toInt()}';
      testWidgets('a sheet nothing armed is the side panel, its content at '
          'the top and its primary pinned at the foot ($at)', (tester) async {
        await _pumpRouter(tester, homePage(), size: window);
        unawaited(sheet(home, 'Rename'));
        await opened(tester);
        expect(_atSide(tester, 'Rename', window: window), isTrue);
        expect(_routeOf(tester, 'Rename').barrierColor, kuteSidePanelBarrier);
        // The heading under the panel's top, the primary at its foot.
        expect(tester.getRect(find.text('Rename')).top, lessThan(80));
        final primary =
            tester.getRect(find.byKey(const ValueKey('kute-dialog-primary')));
        expect(primary.bottom, window.height);
        expect(primary.left, greaterThanOrEqualTo(window.width - 448));
        // The panel's own X where the content draws none, a full target.
        final close =
            tester.getRect(find.byKey(const ValueKey('kute-dialog-close')));
        expect(close.right, lessThanOrEqualTo(window.width));
        expect(close.top, lessThan(40));
        expect(close.width, greaterThanOrEqualTo(40));
        expect(close.height, greaterThanOrEqualTo(40));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('an action that opened nothing changes nothing: the next '
        'panel is at the side like any other', (tester) async {
      await _pumpRouter(tester, homePage());
      KuteSideFlow.run(() {});
      await frames(tester);
      unawaited(_panel(home, 'unrelated'));
      await opened(tester);
      expect(_atSide(tester, 'unrelated'), isTrue);
    });

    testWidgets('a route the router builds in the next frame is at the side',
        (tester) async {
      final router = await _pumpRouter(tester, homePage());
      unawaited(router.push('/next'));
      await tester.pump();
      await opened(tester);
      expect(_atSide(tester, 'next panel'), isTrue);
    });

    testWidgets('the scanner hands off to Send: closing its side panel and '
        'pushing the next lands at the side', (tester) async {
      final router = await _pumpRouter(tester, homePage());
      unawaited(_panel(home, 'scanner',
          builder: (context) => SizedBox(
                height: 300,
                child: TextButton(
                  // _pushToConfirmSend: close, then push through the router.
                  onPressed: () {
                    final r = GoRouter.of(context);
                    Navigator.of(context).pop();
                    unawaited(r.push('/next'));
                  },
                  child: const Text('scanner'),
                ),
              )));
      await tester.pump();
      await opened(tester);
      expect(_atSide(tester, 'scanner'), isTrue);
      await frames(tester, 10);
      await tester.tap(find.text('scanner'));
      await tester.pump();
      await opened(tester);
      expect(find.text('scanner'), findsNothing);
      expect(_atSide(tester, 'next panel'), isTrue);
      expect(router.state.uri.path, '/next');
    });

    testWidgets('a panel opened from a side panel stacks over it with no '
        'second dim; one opened once it has closed brings its own',
        (tester) async {
      await _pumpRouter(tester, homePage());
      unawaited(_panel(home, 'flow'));
      await opened(tester);
      await frames(tester, 10);
      unawaited(_panel(home, 'step'));
      await opened(tester);
      expect(_atSide(tester, 'step'), isTrue);
      expect(_cardOf(tester, 'step'), _cardOf(tester, 'flow'));
      expect(_routeOf(tester, 'flow').barrierColor, kuteSidePanelBarrier);
      expect(_routeOf(tester, 'step').barrierColor, Colors.transparent);
      Navigator.of(home, rootNavigator: true).pop();
      await opened(tester);
      Navigator.of(home, rootNavigator: true).pop();
      await opened(tester);
      await frames(tester);
      expect(KuteSideFlow.anyOpen, isFalse);
      unawaited(_panel(home, 'later'));
      await opened(tester);
      expect(_atSide(tester, 'later'), isTrue);
      expect(_routeOf(tester, 'later').barrierColor, kuteSidePanelBarrier);
    });

    testWidgets('Escape closes the top panel only; a click outside closes '
        'the one that is left', (tester) async {
      await _pumpRouter(tester, homePage());
      unawaited(_panel(home, 'flow'));
      await opened(tester);
      unawaited(_panel(home, 'step'));
      await opened(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await opened(tester);
      expect(find.text('step'), findsNothing);
      expect(find.text('flow'), findsOneWidget);
      await tester.tapAt(const Offset(200, 450));
      await opened(tester);
      expect(find.text('flow'), findsNothing);
      expect(find.byKey(_card), findsNothing);
    });

    testWidgets('a real alert stays small and centred, over a side panel '
        'too', (tester) async {
      await _pumpRouter(tester, homePage());

      void expectCentred() {
        final rect = _cardOf(tester, 'Delete it?');
        expect(rect.center.dx, laptop.width / 2);
        expect(rect.width, KuteLayout.sheetMaxWidth);
        expect(rect.top, kutePanelTop(laptop));
        expect(rect.height, lessThan(laptop.height / 2));
        expect(_routeOf(tester, 'Delete it?').barrierColor, kutePanelBarrier);
      }

      unawaited(alert(home));
      await opened(tester);
      expectCentred();
      // Nothing but its button closes it.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.tapAt(const Offset(200, 450));
      await opened(tester);
      expect(find.text('Delete it?'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await opened(tester);
      expect(find.byKey(_card), findsNothing);

      unawaited(sheet(home, 'Rename'));
      await opened(tester);
      unawaited(alert(home));
      await opened(tester);
      expect(_atSide(tester, 'Rename'), isTrue);
      expectCentred();
      // An alert is no side panel: it holds no place in the stack.
      await tester.tap(find.text('Delete'));
      await opened(tester);
      expect(KuteSideFlow.anyOpen, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('the result sheet is the side panel: Done pinned in its '
        'foot, the quiet button right above it; Escape and a click outside '
        'do what Done does', (tester) async {
      KuteConfirmation.debugFeedbackOverride = () async {};
      addTearDown(() => KuteConfirmation.debugFeedbackOverride = null);
      await _pumpRouter(tester, homePage());
      var done = 0;
      void show() {
        final navigator = Navigator.of(home, rootNavigator: true);
        pushKuteSuccessOverlay(
          navigator: navigator,
          overlay: KuteConfirmation(
            message: 'Moved to Dollars',
            amount: r'$25.00',
            rows: const {'From': 'Bitcoin'},
            secondaryButtonText: 'View activity',
            onSecondary: () {},
            onDone: () {
              done++;
              navigator.pop();
            },
          ),
        );
      }

      show();
      await opened(tester);
      expect(_atSide(tester, 'Moved to Dollars'), isTrue);
      expect(tester.getRect(find.text('Moved to Dollars')).top, lessThan(80));
      final primary =
          tester.getRect(find.byKey(const ValueKey('kute-dialog-primary')));
      expect(primary.bottom, laptop.height);
      expect(find.descendant(
              of: find.byKey(const ValueKey('kute-dialog-primary')),
              matching: find.text('Done')),
          findsOneWidget);
      final secondary = tester
          .getRect(find.byKey(const ValueKey('kute-confirmation-secondary')));
      expect(secondary.bottom, lessThanOrEqualTo(primary.top));
      expect(primary.top - secondary.bottom, lessThan(24));
      // No X: the scrim and Done are its close.
      expect(find.byKey(const ValueKey('kute-dialog-close')), findsNothing);
      // The side panel's light dim.
      final scrim = find.descendant(
          of: find.byKey(const ValueKey('kute-confirmation-scrim')),
          matching: find.byType(ColoredBox));
      expect(tester.widget<ColoredBox>(scrim).color, kuteSidePanelBarrier);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await opened(tester);
      expect(done, 1);
      expect(find.text('Moved to Dollars'), findsNothing);

      show();
      await opened(tester);
      await tester.tapAt(const Offset(200, 450));
      await opened(tester);
      expect(done, 2);
      expect(find.text('Moved to Dollars'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a detail sheet that would rise as a column in the middle '
        'is the side panel', (tester) async {
      await _pumpRouter(tester, homePage());
      unawaited(Navigator.of(home, rootNavigator: true).push<void>(
          KuteSheetPageRoute(
              builder: (_) => const Scaffold(body: Text('Details')))));
      await opened(tester);
      expect(_atSide(tester, 'Details'), isTrue);
      final route = ModalRoute.of(tester.element(find.text('Details')))!;
      expect(route.barrierColor, kuteSidePanelBarrier);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await opened(tester);
      expect(find.text('Details'), findsNothing);
    });

    for (final (name, window) in const [
      ('MEDIUM', Size(820, 1180)),
      ('a phone', Size(430, 932)),
    ]) {
      testWidgets('$name keeps its bottom sheets, result sheet and detail '
          'sheet: no panel', (tester) async {
        KuteConfirmation.debugFeedbackOverride = () async {};
        addTearDown(() => KuteConfirmation.debugFeedbackOverride = null);
        await _pumpRouter(tester, homePage(), size: window);
        unawaited(sheet(home, 'Rename'));
        await opened(tester);
        expect(find.byKey(_card), findsNothing);
        // Anchored at the window's foot, never taller than it.
        final box = tester.getRect(find.byType(AppBottomSheetContainer));
        expect(box.bottom, window.height);
        expect(box.top, greaterThan(window.height / 2));
        Navigator.of(home, rootNavigator: true).pop();
        await opened(tester);

        final navigator = Navigator.of(home, rootNavigator: true);
        pushKuteSuccessOverlay(
          navigator: navigator,
          overlay: KuteConfirmation(
              message: 'Moved to Dollars', onDone: navigator.pop),
        );
        await opened(tester);
        expect(find.byKey(_card), findsNothing);
        final scrim = find.descendant(
            of: find.byKey(const ValueKey('kute-confirmation-scrim')),
            matching: find.byType(ColoredBox));
        expect(tester.widget<ColoredBox>(scrim).color,
            tester.element(scrim).colors.modalBarrier);
        navigator.pop();
        await opened(tester);

        final detail = KuteSheetPageRoute<void>(
            builder: (_) => const Scaffold(body: Text('Details')));
        expect(detail.side, isFalse);
        expect(detail.barrierColor, const Color(0x66000000));
        unawaited(navigator.push<void>(detail));
        await opened(tester);
        expect(find.byKey(_card), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }

    // An iPad's browser: EXPANDED from 600 (kute_layout.dart), touch, no
    // Escape and no hover.
    group('in a browser', () {
      setUp(() => KuteLayout.debugWeb = true);

      for (final window in const [
        Size(820, 1180),
        Size(768, 1024),
        Size(1180, 820),
        Size(620, 900),
        Size(600, 900),
      ]) {
        final at = '${window.width.toInt()}x${window.height.toInt()}';
        testWidgets('the panel stays inside the window and leaves a strip '
            'of the page to tap, which closes it ($at)', (tester) async {
          await _pumpRouter(tester, homePage(), size: window);
          unawaited(sheet(home, 'Rename'));
          await opened(tester);
          final rect = _cardOf(tester, 'Rename');
          expect(rect.right, window.width);
          expect(rect.width, kuteSidePanelWidth);
          expect(rect.height, window.height);
          // What is left of the page: a tap target, never a sliver.
          expect(rect.left, greaterThanOrEqualTo(152));
          final close =
              tester.getRect(find.byKey(const ValueKey('kute-dialog-close')));
          expect(close.width, greaterThanOrEqualTo(40));
          expect(close.height, greaterThanOrEqualTo(40));
          await tester.tapAt(Offset(rect.left / 2, window.height / 2));
          await opened(tester);
          expect(find.byKey(_card), findsNothing);

          // Its X closes it too.
          unawaited(sheet(home, 'Rename'));
          await opened(tester);
          await tester.tap(find.byKey(const ValueKey('kute-dialog-close')));
          await opened(tester);
          expect(find.byKey(_card), findsNothing);
          expect(tester.takeException(), isNull);
        });

        testWidgets('with the on-screen keyboard up the panel ends at the '
            'keyboard, its primary above it ($at)', (tester) async {
          await _pumpRouter(tester, homePage(), size: window);
          unawaited(sheet(home, 'Rename'));
          await opened(tester);
          const keyboard = 360.0;
          tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
          await opened(tester);
          final rect = _cardOf(tester, 'Rename');
          expect(rect.top, 0);
          expect(rect.bottom, window.height - keyboard);
          final primary =
              tester.getRect(find.byKey(const ValueKey('kute-dialog-primary')));
          expect(primary.bottom, window.height - keyboard);
          expect(tester.getRect(find.byType(TextField)).bottom,
              lessThanOrEqualTo(primary.top));
          expect(tester.takeException(), isNull);
        });
      }
    });
  });

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';
    testWidgets('render: side panels $mode', skip: _dir == null,
        (tester) async {
      await loadReceiveFonts(tester);
      for (final (tag, size, web) in [
        ('1440x900', laptop, false),
        ('1180x820', const Size(1180, 820), false),
        ('1920x1080', const Size(1920, 1080), false),
        ('2400x1350', const Size(2400, 1350), false),
        // A browser (an iPad's): EXPANDED from 600.
        ('web_820x1180', const Size(820, 1180), true),
        ('web_768x1024', const Size(768, 1024), true),
        ('web_620x900', const Size(620, 900), true),
        ('430x932', const Size(430, 932), false),
      ]) {
        KuteLayout.debugWeb = web;
        Future<void> shot(String name) async {
          await tester.pump(const Duration(milliseconds: 500));
          await _shoot(tester, '${name}_${tag}_$mode');
          expect(tester.takeException(), isNull, reason: '$name $tag');
        }

        KuteSideFlow.reset();
        await openBitcoinReceive(tester, ReceiveWorld(),
            dark: dark,
            size: size,
            open: _fromTopBar(showBitcoinReceiveSheet));
        await shot('receive_chooser');
        await closeBitcoinReceive(tester, reopen: true);

        KuteSideFlow.reset();
        await openBitcoinReceive(tester, ReceiveWorld(),
            dark: dark,
            size: size,
            open: _fromTopBar(showBitcoinQrReceiveSheet));
        await shot('receive_bitcoin');
        await tester.tap(find.byKey(const ValueKey('receive-request-amount')));
        await settleReceive(tester);
        await shot('receive_request_amount');
        await closeBitcoinReceive(tester, reopen: true);

        KuteSideFlow.reset();
        await openBitcoinReceive(tester, ReceiveWorld(),
            dark: dark,
            size: size,
            overrides: [FakeScannerCameras().override],
            open: _fromTopBar(showRoutingScannerSheet));
        await shot('scanner');
        await closeBitcoinReceive(tester, reopen: true);
      }
      RuntimeCapabilitiesService.instance.dispose();
    });
  }
}
