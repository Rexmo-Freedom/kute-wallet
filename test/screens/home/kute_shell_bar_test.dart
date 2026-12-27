// The bar over everything (kute_shell_bar.dart, kute_bar_context.dart):
// away over the tabs, up with the default over any page or sheet pushed
// over them, never over a dialog or a lock screen, hidden by the keyboard
// and by a hidden context, honouring a page's context while its route is
// current, lifted above a declared action row; and on a market page,
// folding into Sal's circle while the page scrolls down.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart' show NoTransitionPage;
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart' show KuteBarPane;
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/screens/home/components/kute_bottom_action_bar.dart'
    show KuteSalPill;
import 'package:kute/screens/home/components/kute_shell_bar.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/theme/app_theme.dart';

const _kHome = Key('shell-bar-test-home');
final _navKey = GlobalKey<NavigatorState>();

/// The app's layering in miniature: a root navigator under the bar, the
/// scroll listener around it, the route observer on it.
Future<ProviderContainer> _pump(WidgetTester tester,
    {bool reduce = false, Size size = const Size(390, 844)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final container = ProviderContainer(overrides: [
    aiEnabledProvider.overrideWith((_) async => true),
  ]);
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(
    container: container,
    child: ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, __) => MaterialApp(
        theme: ThemeData(
          splashFactory: NoSplash.splashFactory,
          fontFamily: 'Inter',
          extensions: [AppColorsExtension.light()],
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorKey: _navKey,
        navigatorObservers: [KuteBarRouteObserver()],
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduce),
          child: Stack(children: [
            NotificationListener<ScrollNotification>(
              onNotification: kuteBarScroll.report,
              child: child!,
            ),
            const KuteShellBar(),
          ]),
        ),
        home: const Scaffold(body: SizedBox.expand(key: _kHome)),
      ),
    ),
  ));
  await tester.pumpAndSettle();
  return container;
}

NavigatorState _nav(WidgetTester tester) => _navKey.currentState!;

/// A page over the tabs, with a long list to scroll and, when given, a
/// bar context of its own.
Widget _page({KuteBarContext? barContext}) {
  final body = Scaffold(
    body: ListView.builder(
      itemCount: 60,
      itemBuilder: (_, i) => SizedBox(height: 56, child: Text('Row $i')),
    ),
  );
  return barContext == null
      ? body
      : KuteBarContextScope(barContext: barContext, child: body);
}

Future<void> _push(WidgetTester tester, Widget page, {String? name}) async {
  _nav(tester).push(MaterialPageRoute<void>(
      settings: RouteSettings(name: name), builder: (_) => page));
  await tester.pumpAndSettle();
}

/// Whether the bar is up: shown and taking taps.
bool _up(WidgetTester tester) {
  final finder = find.byKey(const ValueKey('kute-shell-bar-slide'));
  // Never shown yet: no bar at all.
  if (finder.evaluate().isEmpty) return false;
  final slide = tester.widget<AnimatedSlide>(finder);
  return slide.offset == Offset.zero;
}

const _market = KuteBarContext(
  label: 'Share with your friends',
  sublabel: 'Send the market',
  clip: 'share',
  actionRowHeight: 80,
);

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    KuteBarRouteObserver.reset();
  });

  testWidgets(
      'only expanded web omits the default pill on a pushed page, '
      'a page\'s own primary still shows',
      (tester) async {
    KuteLayout.debugWeb = true;
    KuteBarPane.debugWeb = true;
    addTearDown(() {
      KuteLayout.debugWeb = false;
      KuteBarPane.debugWeb = false;
    });
    for (final size in const [Size(1440, 900), Size(760, 900)]) {
      await _pump(tester, size: size);
      await _push(tester, _page(), name: 'add_wallet');
      final desktop = size.width >= 900;
      expect(_up(tester), !desktop);
      expect(find.byType(KuteSalPill).hitTestable(),
          desktop ? findsNothing : findsOneWidget);
      expect(find.text('Search your wallet').hitTestable(),
          desktop ? findsNothing : findsOneWidget);
      await _push(
          tester,
          _page(
              barContext: KuteBarContext.primary(
                  label: 'Continue', onPrimary: () {})),
          name: 'form');
      expect(_up(tester), isTrue);
      _nav(tester).pop();
      await tester.pumpAndSettle();
      _nav(tester).popUntil((r) => r.isFirst);
      await tester.pumpAndSettle();
      KuteBarRouteObserver.reset();
    }
  });

  testWidgets(
      'regression (84d61d50): the default pill does not come back over the '
      'home after a market page is opened and closed on the wide web layout',
      (tester) async {
    KuteLayout.debugWeb = true;
    KuteBarPane.debugWeb = true;
    kuteShellMounted.value = true;
    addTearDown(() {
      KuteLayout.debugWeb = false;
      KuteBarPane.debugWeb = false;
      kuteShellMounted.value = false;
    });
    await _pump(tester, size: const Size(1440, 900));
    // The home tab: no default pill (the search is the top bar's).
    expect(_up(tester), isFalse);
    // A market page: its own trade row still shows.
    await _push(
        tester,
        _page(
            barContext: KuteBarContext.trade(
                share: const KuteBarShare(barContext: _market),
                trades: [
          KuteBarTrade(
              id: 'invest',
              label: 'Invest',
              fill: const Color(0xFF22AA66),
              onTap: () {}),
        ])),
        name: 'market');
    expect(_up(tester), isTrue);
    expect(find.text('Invest'), findsOneWidget);
    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse, reason: 'back on the home: still no pill');
    expect(find.text('Search your wallet').hitTestable(), findsNothing);
    // A plain page (the Portfolio, Add account): none, then none again.
    await _push(tester, _page(), name: 'portfolio');
    expect(_up(tester), isFalse);
    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    // Down to a phone's width the pill is back; wide again, gone again.
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue);
    tester.view.physicalSize = const Size(1440, 900);
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
  });

  testWidgets('away over the tabs; up with the default over a pushed page',
      (tester) async {
    await _pump(tester);
    expect(find.byType(KuteSalPill), findsNothing);

    await _push(tester, _page(), name: 'settings');
    expect(_up(tester), isTrue);
    expect(find.text('Search your wallet'), findsOneWidget);

    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
  });

  testWidgets(
      'a bottom sheet counts, but one with no action of its own has no bar '
      'over it; a dialog and a lock screen do not count', (tester) async {
    await _pump(tester);
    final homeContext = _navKey.currentContext!;
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: homeContext,
        builder: (_) => const SizedBox(height: 300, child: Text('Sheet')));
    await tester.pumpAndSettle();
    expect(find.text('Sheet'), findsOneWidget);
    expect(KuteBarRouteObserver.over.value, 1);
    // Founder, 27 November 2026: the pill sat over the Financial hub.
    expect(_up(tester), isFalse);
    expect(find.byType(KuteSalPill).hitTestable(), findsNothing);
    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);

    // A sheet whose action is the bar keeps it.
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: homeContext,
        builder: (_) => KuteBarContextScope(
            barContext:
                KuteBarContext.primary(label: 'Place', onPrimary: () {}),
            child: const SizedBox(height: 300, child: Text('Slip'))));
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue);
    expect(find.text('Place').hitTestable(), findsOneWidget);
    _nav(tester).pop();
    await tester.pumpAndSettle();

    // ignore: unawaited_futures
    showDialog<void>(
        context: homeContext, builder: (_) => const Text('Dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Dialog'), findsOneWidget);
    expect(_up(tester), isFalse);
    _nav(tester).pop();
    await tester.pumpAndSettle();

    await _push(tester, _page(), name: 'open_pin');
    expect(_up(tester), isFalse);
  });

  testWidgets('the keyboard hides it; a hidden context hides it',
      (tester) async {
    final container = await _pump(tester);
    await _push(tester, _page(), name: 'settings');
    expect(_up(tester), isTrue);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue);

    const hidden = KuteBarContext.hidden();
    container.read(kuteBarContextProvider.notifier).push(hidden);
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    container.read(kuteBarContextProvider.notifier).remove(hidden);
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue);
  });

  testWidgets(
      'as the primary button it rides above the keyboard: its own width at '
      'the keyboard\'s top plus 12, down again with the keys; the pill hides',
      (tester) async {
    await _pump(tester);
    await _push(
        tester,
        _page(
            barContext:
                KuteBarContext.primary(label: 'Continue', onPrimary: () {})),
        name: 'form');
    expect(_up(tester), isTrue);
    final button = find.byKey(const ValueKey('kute-bar-primary-button'));
    final rest = tester.getRect(button);

    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue, reason: 'the primary button never hides');
    final lifted = tester.getRect(button);
    expect(rest.bottom - lifted.bottom,
        moreOrLessEquals(336 + kBarKeyboardGap, epsilon: 1));
    expect(lifted.bottom, lessThanOrEqualTo(844 - 336 - kBarKeyboardGap));
    expect(lifted.width, moreOrLessEquals(rest.width, epsilon: 1));
    expect(lifted.width,
        greaterThanOrEqualTo(KuteBarPrimaryButton.minWidth - 0.5));

    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(tester.getRect(button).bottom, moreOrLessEquals(rest.bottom));

    // The pill (a search context) still slides under the keyboard.
    _nav(tester).pop();
    await tester.pumpAndSettle();
    await _push(tester, _page(), name: 'settings');
    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    tester.view.viewInsets = FakeViewPadding.zero;
    await tester.pumpAndSettle();
    expect(_up(tester), isTrue);
  });

  testWidgets(
      'a short sheet hides the bar, unless its own primary is the bar: a '
      'primary context in the same route beats the sheet\'s hidden one',
      (tester) async {
    await _pump(tester);
    var done = 0;
    // A sheet well under the short fraction, whose Done is the bar.
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: _navKey.currentContext!,
        builder: (_) => AppBottomSheetContainer(
              child: KuteBarContextScope(
                barContext: KuteBarContext.primary(
                    label: 'Done', onPrimary: () => done++),
                child: const SizedBox(height: 120, child: Text('Short')),
              ),
            ));
    await tester.pumpAndSettle();
    expect(find.text('Short'), findsOneWidget);
    expect(_up(tester), isTrue);
    expect(find.byKey(const ValueKey('kute-bar-primary')), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(done, 1);
    _nav(tester).pop();
    await tester.pumpAndSettle();

    // The same short sheet with no primary: hidden, as before.
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: _navKey.currentContext!,
        builder: (_) => const AppBottomSheetContainer(
            child: SizedBox(height: 120, child: Text('Short'))));
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    _nav(tester).pop();
    await tester.pumpAndSettle();
  });

  testWidgets(
      'a sheet with its own surface keeps the short-sheet rule through '
      'KuteSheetBarFit: short, the bar goes; tall, it stays and the scroll '
      'leaves it room', (tester) async {
    // Founder, 5 November 2026: the Sal pill sat over the "Add money to
    // Dollars" picker's cards, a sheet that draws its own surface.
    await _pump(tester);
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: _navKey.currentContext!,
        isScrollControlled: true,
        builder: (_) => const KuteSheetBarFit(
            child: SizedBox(height: 300, child: Text('Picker'))));
    await tester.pumpAndSettle();
    expect(find.text('Picker'), findsOneWidget);
    expect(_up(tester), isFalse);
    _nav(tester).pop();
    await tester.pumpAndSettle();

    // Past the short fraction: no bar either (founder, 27 November 2026:
    // a sheet with no action of its own has none over it), and the
    // sheet's scroll content keeps no room for one.
    double? room;
    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: _navKey.currentContext!,
        isScrollControlled: true,
        builder: (_) => KuteSheetBarFit(
              child: SizedBox(
                height: 844 * 0.8,
                child: Builder(builder: (context) {
                  room = kuteSheetBarClearance(context);
                  return const Text('Tall');
                }),
              ),
            ));
    await tester.pumpAndSettle();
    expect(find.text('Tall'), findsOneWidget);
    expect(_up(tester), isFalse);
    expect(room, 0);
    _nav(tester).pop();
    await tester.pumpAndSettle();
  });

  testWidgets(
      'a page\'s context reads while its route is current; a sheet with no '
      'action over it has no bar, and the page\'s comes back', (tester) async {
    await _pump(tester);
    await _push(tester, _page(barContext: _market), name: 'market');
    expect(find.text('Share with your friends'), findsOneWidget);

    // ignore: unawaited_futures
    showKuteModalSheet<void>(
        context: _navKey.currentContext!,
        builder: (_) => const SizedBox(height: 300, child: Text('Slip')));
    await tester.pumpAndSettle();
    expect(_up(tester), isFalse);
    expect(find.text('Share with your friends').hitTestable(), findsNothing);

    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(find.text('Share with your friends'), findsOneWidget);
  });

  testWidgets(
      'a popped market page drops its context: the stack is empty and the '
      'bar is the home default, once, with no lift', (tester) async {
    kuteShellMounted.value = true;
    addTearDown(() => kuteShellMounted.value = false);
    final container = await _pump(tester);
    // On the tab root the one pill is the default.
    expect(find.text('Search your wallet'), findsOneWidget);

    await _push(tester, _page(barContext: _market), name: 'market');
    expect(find.text('Share with your friends'), findsOneWidget);
    expect(container.read(kuteBarContextProvider), hasLength(1));
    final lifted = tester.getRect(find.byType(KuteSalPill)).bottom;

    _nav(tester).pop();
    await tester.pumpAndSettle();
    expect(container.read(kuteBarContextProvider), isEmpty);
    expect(find.text('Share with your friends'), findsNothing);
    expect(find.text('Search your wallet'), findsOneWidget);
    expect(find.byType(KuteSalPill), findsOneWidget);
    expect(_up(tester), isTrue);
    // Back at the foot: no lift kept from the popped page.
    final rest = tester.getRect(find.byType(KuteSalPill)).bottom;
    expect(rest - lifted, moreOrLessEquals(80, epsilon: 1));
  });

  testWidgets(
      'as the primary button: the disabled label in the light look, then the '
      'enabled label with the amount, a tap running the handler, a long '
      'press asking Sal', (tester) async {
    await _pump(tester);
    var placed = 0;
    KuteBarContext primary({required bool enabled}) => KuteBarContext.primary(
          label: 'Place prediction · \$10',
          disabledLabel: 'Enter an amount',
          enabled: enabled,
          onPrimary: () => placed++,
        );
    await _push(tester, _page(barContext: primary(enabled: false)),
        name: 'slip');
    expect(find.byKey(const ValueKey('kute-bar-primary')), findsOneWidget);
    expect(find.byType(KuteSalPill), findsNothing);
    expect(find.text('Enter an amount'), findsOneWidget);
    expect(find.text('Place prediction · \$10'), findsNothing);
    // Its own width, centred, 52 tall.
    final rect =
        tester.getRect(find.byKey(const ValueKey('kute-bar-primary-button')));
    expect(rect.height, KuteBarPrimaryButton.height);
    expect(rect.center.dx, moreOrLessEquals(195, epsilon: 1));
    expect(rect.width, lessThan(300));
    await tester.tap(find.text('Enter an amount'));
    await tester.pumpAndSettle();
    expect(placed, 0);

    _nav(tester).pop();
    await tester.pumpAndSettle();
    await _push(tester, _page(barContext: primary(enabled: true)),
        name: 'slip');
    expect(find.text('Place prediction · \$10'), findsOneWidget);
    await tester.tap(find.text('Place prediction · \$10'));
    await tester.pumpAndSettle();
    expect(placed, 1);
    // A long press asks Sal, never the action (the sheet itself needs
    // the app's root navigator, which this harness has not).
    await tester.longPress(find.text('Place prediction · \$10'));
    await tester.pumpAndSettle();
    expect(placed, 1);
  });

  testWidgets('a declared action row lifts the bar above it',
      (tester) async {
    await _pump(tester);
    await _push(tester, _page(), name: 'settings');
    final rest = tester.getRect(find.byType(KuteSalPill)).bottom;
    _nav(tester).pop();
    await tester.pumpAndSettle();

    await _push(tester, _page(barContext: _market), name: 'market');
    final lifted = tester.getRect(find.byType(KuteSalPill)).bottom;
    expect(rest - lifted, moreOrLessEquals(80, epsilon: 1));
  });

  testWidgets(
      'a market page: scrolling down folds the pill into the circle at the '
      'right; still for 600 ms, or scrolling up, opens it again',
      (tester) async {
    await _pump(tester);
    await _push(tester, _page(barContext: _market), name: 'market');
    final full = tester.getRect(find.byType(KuteSalPill));
    expect(full.width, greaterThan(KuteSalPill.collapsedSize + 40));
    expect(find.text('Share with your friends'), findsOneWidget);

    // Reading down: the content moves up. One frame starts the fold, the
    // springs are through 450 ms later.
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    final folded = tester.getRect(find.byType(KuteSalPill));
    expect(folded.width, moreOrLessEquals(KuteSalPill.collapsedSize, epsilon: 1));
    expect(folded.height, moreOrLessEquals(KuteSalPill.collapsedSize, epsilon: 1));
    // A compact search label no longer fills the screen. The folded
    // circle docks to the screen gutter independently of the label width.
    expect(folded.right, moreOrLessEquals(390 - 12.w, epsilon: 1));
    expect(folded.center.dx, greaterThan(full.center.dx + 100));
    expect(find.text('Share with your friends'), findsNothing);

    // Still for the idle time: back to the full centred pill.
    await tester.pump(kBarScrollIdle);
    await tester.pumpAndSettle();
    final back = tester.getRect(find.byType(KuteSalPill));
    expect(back.width, moreOrLessEquals(full.width, epsilon: 1));
    expect(back.center.dx, moreOrLessEquals(full.center.dx, epsilon: 1));
    expect(find.text('Share with your friends'), findsOneWidget);

    // Down again, then up before the idle time: open at once.
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(tester.getRect(find.byType(KuteSalPill)).width,
        moreOrLessEquals(KuteSalPill.collapsedSize, epsilon: 1));
    await tester.drag(find.byType(ListView), const Offset(0, 120));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(tester.getRect(find.byType(KuteSalPill)).width,
        moreOrLessEquals(full.width, epsilon: 1));
  });

  testWidgets('a page without a market context never folds',
      (tester) async {
    await _pump(tester);
    await _push(tester, _page(), name: 'settings');
    final full = tester.getRect(find.byType(KuteSalPill));
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(tester.getRect(find.byType(KuteSalPill)).width,
        moreOrLessEquals(full.width, epsilon: 1));
  });

  testWidgets('Reduce Motion: the full pill stays, above the row',
      (tester) async {
    await _pump(tester, reduce: true);
    await _push(tester, _page(), name: 'settings');
    final rest = tester.getRect(find.byType(KuteSalPill)).bottom;
    _nav(tester).pop();
    await tester.pumpAndSettle();
    await _push(tester, _page(barContext: _market), name: 'market');
    final full = tester.getRect(find.byType(KuteSalPill));
    expect(rest - full.bottom, moreOrLessEquals(80, epsilon: 1));
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(tester.getRect(find.byType(KuteSalPill)).width,
        moreOrLessEquals(full.width, epsilon: 1));
    expect(find.text('Share with your friends'), findsOneWidget);
  });

  testWidgets('the folded circle is 52 and still takes the tap',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var taps = 0;
    await tester.pumpWidget(ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp(
          theme: ThemeData(extensions: [AppColorsExtension.light()]),
          home: Scaffold(
            body: Center(
              child: KuteSalPill(
                label: 'Share with your friends',
                clip: 'share',
                collapsed: true,
                onTap: () => taps++,
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    final rect = tester.getRect(find.byType(KuteSalPill));
    expect(rect.width, moreOrLessEquals(KuteSalPill.collapsedSize, epsilon: 1));
    expect(rect.height, moreOrLessEquals(KuteSalPill.collapsedSize, epsilon: 1));
    expect(find.text('Share with your friends'), findsNothing);
    await tester.tap(find.byType(KuteSalPill));
    expect(taps, 1);
  });

  test('which routes the bar shows over', () {
    expect(
        KuteBarRouteObserver.counts(MaterialPageRoute<void>(
            settings: const RouteSettings(name: 'settings'),
            builder: (_) => const SizedBox())),
        isTrue);
    expect(
        KuteBarRouteObserver.counts(MaterialPageRoute<void>(
            settings: const RouteSettings(name: 'open_pin'),
            builder: (_) => const SizedBox())),
        isFalse);
    // The router's tab shell and the tab roots: NoTransitionPages.
    expect(
        KuteBarRouteObserver.counts(const NoTransitionPage<void>(child: SizedBox())
            .createRoute(_FakeContext())),
        isFalse);
    // A pushed page whose GoRoute carries no name still counts.
    expect(
        KuteBarRouteObserver.counts(
            const MaterialPage<void>(child: SizedBox()).createRoute(_FakeContext())),
        isTrue);
    expect(
        KuteBarRouteObserver.counts(
            const MaterialPage<void>(name: 'camera', child: SizedBox())
                .createRoute(_FakeContext())),
        isTrue);
    expect(
        KuteBarRouteObserver.counts(
            const MaterialPage<void>(name: 'home', child: SizedBox())
                .createRoute(_FakeContext())),
        isFalse);
  });
}

/// A page's route needs no real context to be created.
class _FakeContext extends Fake implements BuildContext {}
