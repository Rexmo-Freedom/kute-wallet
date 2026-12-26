// THE TOP BAR'S FIELD IS TYPED IN, THE PANEL IS ITS DROPDOWN (founder, 9
// December 2026; unified_search_screen.dart, kute_wide_frames.dart's THE
// ATTACHED PANEL). On EXPANDED, opened from the desktop top bar's search
// control:
//   * a field of the same look stands exactly on the bar's, with the
//     caret in it, and what is typed is written there;
//   * the panel hangs under it, centred on it (its own width under a
//     wide field), the page not dimmed, with no row for the close X;
//   * a click outside, Escape and a chosen result close it; "/" and
//     Cmd/Ctrl+K open it.
// Opened from anywhere else (the floating pill) the panel is the centred
// one, dimmed, with its close X; MEDIUM and the phones are as they were.
// (The web is forced with KuteLayout.debugWeb / KuteBarPane.debugWeb.)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/app_router.dart' show AppRouter;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/advisor_context.dart';
import 'package:kute/models/advisor_model.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_search_provider.dart';
import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/polymarket_sports_provider.dart';
import 'package:kute/providers/unified_search_provider.dart';
import 'package:kute/screens/home/components/kute_shell_bar.dart'
    show KuteTopSearchField;
import 'package:kute/screens/search/intent_search.dart';
import 'package:kute/screens/search/unified_search_screen.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart'
    show AppBottomSheetContainer;
import 'package:kute/screens/shared/kute_back_button.dart'
    show KuteCloseButton;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/services/advisor/advisor_input_guard.dart';
import 'package:kute/theme/app_theme.dart';

class _Advisor extends AdvisorSessionNotifier {
  @override
  AdvisorSessionState build() => const AdvisorSessionState();
  @override
  Future<void> ask(String query,
      {AdvisorContext? context,
      String input = 'typed',
      String? template,
      int? chipIndex,
      String? locale}) async {
    state = AdvisorSessionState(turns: [
      AdvisorTurn(query: query, blocks: const [
        AdvisorBlock(
            id: 'a1', kind: AdvisorBlockKind.answer, markdown: 'An answer.'),
      ]),
    ]);
  }
}

class _Sports extends SportsLiveNotifier {
  @override
  Map<String, SportsMatchUpdate> build() => {};
  @override
  void connect() {}
}

class _Feed extends PolyFeedNotifier {
  @override
  PolyFeedState build(PolyFeedQuery arg) =>
      const PolyFeedState(events: [], done: true);
}

final _prediction = PolymarketEvent(
  id: 'tesla',
  slug: 'tesla-deliveries',
  title: 'Tesla to deliver 2M cars in 2026?',
  volume: 1200000,
  liquidity: 50000,
  category: 'other',
  tags: const [],
  endDate: DateTime(2027, 2, 7),
  conditionId: 'c-tesla',
  outcomes: const [
    PolymarketOutcome(name: 'Yes', price: 0.44),
    PolymarketOutcome(name: 'No', price: 0.56),
  ],
);

const _investing = [
  HlMarketSearchResult(
      coin: 'TSLA',
      wireCoin: 'xyz:TSLA',
      kind: HlMarketKind.perp,
      isStock: true,
      name: 'Tesla',
      category: 'stocks',
      iconUrl: null,
      markPx: 438.21,
      dayChangePct: 0.0213,
      maxLeverage: 10),
];

final _field = find.byKey(const ValueKey('kute-top-search-field'));
final _button = find.byKey(const ValueKey('kute-top-search-button'));
final _typed = find.byKey(const ValueKey('search-field-composer'));
final _words = find.byKey(const ValueKey('kute-search-field-words'));
final _panel = find.byKey(const ValueKey('search-panel'));
final _twoColumns = find.byKey(const ValueKey('search-results-side-by-side'));
final _sal = find.byKey(const ValueKey('kute-top-search-sal'));

/// A bar with the search control at [left], [width] wide (or the icon
/// button), over a page; "Pill" opens the search as the floating pill
/// does, from no control.
Future<void> _pump(
  WidgetTester tester,
  Size size, {
  double left = 500,
  double width = 420,
  bool button = false,
  bool reduceMotion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  OpenOnce.reset();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      aiEnabledProvider.overrideWith((_) async => true),
      advisorSessionProvider.overrideWith(_Advisor.new),
      sportsLiveProvider.overrideWith(_Sports.new),
      unifiedSearchResultsProvider
          .overrideWith((_) async => UnifiedSearchResults.empty),
      globalMarketResultsProvider.overrideWith((ref) =>
          ref.watch(searchQueryProvider) != 'tesla'
              ? const AsyncValue.data([])
              : AsyncValue.data([GlobalMarketSearchResult(_prediction)])),
      globalHyperliquidResultsProvider.overrideWith((ref) =>
          ref.watch(searchQueryProvider) != 'tesla'
              ? const AsyncValue.data([])
              : const AsyncValue.data(_investing)),
      hyperliquidAllMarketsProvider.overrideWith((_) => const <HlMarket>[]),
      hyperliquidBrowseUniverseProvider
          .overrideWith((_) => const AsyncValue.data(<HlMarket>[])),
      polyBrowseFeedProvider.overrideWith(_Feed.new),
    ],
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      builder: (_, __) => MaterialApp(
        navigatorKey: AppRouter.rootNavigatorKey,
        theme: buildLightTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        home: Scaffold(
          body: Stack(
            children: [
              Positioned(
                left: left,
                top: 13,
                width: button ? null : width,
                child: KuteTopSearchField(inTopBar: true, button: button),
              ),
              Positioned(
                left: 24,
                bottom: 24,
                child: Builder(
                  builder: (ctx) => TextButton(
                    onPressed: () => showKuteSearch(ctx,
                        searchFirst: true, source: 'home'),
                    child: const Text('Pill'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ));
  await tester.pump();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(
      find.descendant(of: _typed, matching: find.byType(TextField)), text);
  await tester.pump(const Duration(milliseconds: 200));
  await tester
      .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
  await tester.pumpAndSettle();
}

EditableText _input(WidgetTester tester) => tester.widget<EditableText>(
    find.descendant(of: _typed, matching: find.byType(EditableText)));

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 6));
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    expect(await AdvisorInputGuard.isSafe('tesla'), isTrue);
  });
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    KuteLayout.debugWeb = true;
    KuteBarPane.debugWeb = true;
    kuteTopSearchInBar.value = true;
  });
  tearDown(() {
    KuteLayout.debugWeb = false;
    KuteBarPane.debugWeb = false;
    kuteTopSearchInBar.value = true;
  });

  group('the places (kuteAttachedPanelFrames)', () {
    const window = Size(1440, 900);

    test('a field: typed in where it is, the panel centred under it', () {
      const anchor = Rect.fromLTWH(640, 13, 420, 38);
      final f = kuteAttachedPanelFrames(window, anchor);
      expect(f.field, anchor);
      expect(f.panel.center.dx, anchor.center.dx);
      expect(f.panel.left, 490);
      expect(f.panel.width, kuteAttachedPanelWidth);
      expect(f.panel.top, 51 + kuteAttachedPanelGap);
      // Down to the window's bottom less the panel's margin.
      expect(f.panel.bottom, 900 - kutePanelMargin);
    });

    test('a wide field: the panel has its width, the same edges', () {
      const anchor = Rect.fromLTWH(24, 64, 840, 38);
      final f = kuteAttachedPanelFrames(window, anchor);
      expect(f.field, anchor);
      expect(f.panel.left, 24);
      expect(f.panel.right, 864);
    });

    test('a field near the right edge: the panel stops at the gutter', () {
      const anchor = Rect.fromLTWH(960, 13, 300, 38);
      final f = kuteAttachedPanelFrames(window, anchor);
      expect(f.field, anchor);
      expect(f.panel.right, 1440 - kuteAttachedPanelGutter);
      expect(f.panel.width, kuteAttachedPanelWidth);
    });

    test('a field near the left edge: the panel stops at the gutter', () {
      const anchor = Rect.fromLTWH(60, 13, 300, 38);
      final f = kuteAttachedPanelFrames(window, anchor);
      expect(f.panel.left, kuteAttachedPanelGutter);
      expect(f.panel.width, kuteAttachedPanelWidth);
    });

    test('the icon button opens into a field at its spot', () {
      const narrow = Size(1000, 700);
      const anchor = Rect.fromLTWH(565, 13, 38, 38);
      final f = kuteAttachedPanelFrames(narrow, anchor, expand: true);
      expect(f.field.left, 565);
      expect(f.field.top, 13);
      expect(f.field.height, 38);
      // As far as the window's right gutter, at most the field's widest.
      expect(f.field.right, 1000 - kuteAttachedPanelGutter);
      expect(f.field.width, lessThanOrEqualTo(kuteAttachedFieldWidth));
      // The panel stops at the window's right gutter, where the field ends.
      expect(f.panel.right, f.field.right);
      expect(f.panel.left, greaterThanOrEqualTo(kuteAttachedPanelGutter));
    });

    test('a window too narrow for either edge: gutter to gutter', () {
      const narrow = Size(620, 900);
      const anchor = Rect.fromLTWH(322, 13, 38, 38);
      final f = kuteAttachedPanelFrames(narrow, anchor, expand: true);
      expect(f.field.width,
          greaterThanOrEqualTo(kuteAttachedFieldMinWidth));
      expect(f.field.right,
          lessThanOrEqualTo(620 - kuteAttachedPanelGutter));
      expect(f.panel.left, kuteAttachedPanelGutter);
      expect(f.panel.right, 620 - kuteAttachedPanelGutter);
    });

    test('the on-screen keyboard: the panel ends just above it', () {
      const anchor = Rect.fromLTWH(24, 13, 420, 38);
      final f = kuteAttachedPanelFrames(const Size(768, 1024), anchor,
          keyboard: 360);
      expect(f.field, anchor);
      expect(f.panel.bottom, 1024 - 360 - kuteAttachedPanelKeyboardGap);
    });
  });

  testWidgets(
      'EXPANDED, from the field: the field itself is typed in, the panel '
      'hangs under it undimmed, with no close row', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final rest = tester.getRect(_field);
    final restWords =
        tester.getRect(find.descendant(of: _field, matching: _words));
    final label =
        tester.widget<Text>(find.descendant(of: _field, matching: _words)).data;

    await tester.tap(_field);
    await tester.pumpAndSettle();

    // The same field, exactly where the bar's is; its words still there
    // as the placeholder, the caret in it.
    expect(tester.getRect(_typed), rest);
    final placeholder = find.descendant(of: _typed, matching: _words);
    // (The words' box at rest is as wide as the field has room; the
    // glyphs themselves are measured in desk_search_drop_render_test.)
    expect(tester.getRect(placeholder).topLeft, restWords.topLeft);
    expect(tester.getRect(placeholder).height, restWords.height);
    expect(tester.widget<Text>(placeholder).data, label);
    expect(_input(tester).focusNode.hasFocus, isTrue);
    // One field to type in, and no composer line anywhere else; Sal's
    // face still at its end.
    expect(find.byType(EditableText), findsOneWidget);
    expect(find.descendant(of: _typed, matching: _sal), findsOneWidget);
    expect(tester.getRect(find.descendant(of: _typed, matching: _sal)),
        tester.getRect(find.descendant(of: _field, matching: _sal)));

    // The panel: under the field, centred on it, the options at once.
    final panel = tester.getRect(_panel);
    expect(panel.top, rest.bottom + kuteAttachedPanelGap);
    expect(panel.center.dx, moreOrLessEquals(rest.center.dx, epsilon: 0.01));
    expect(panel.width, kuteAttachedPanelWidth);
    expect(find.byKey(const ValueKey('search-home-connect-ai')),
        findsOneWidget);
    // No dim over the page, no row for the close X.
    expect(find.byType(AnimatedModalBarrier), findsNothing);
    expect(find.byType(KuteCloseButton), findsNothing);

    // What is typed is written in the field; it has not moved, and the
    // placeholder has given way.
    await _type(tester, 'tesla');
    expect(tester.getRect(_typed), rest);
    expect(find.descendant(of: _typed, matching: find.text('tesla')),
        findsOneWidget);
    expect(find.descendant(of: _typed, matching: _words), findsNothing);
    expect(_twoColumns, findsOneWidget);
    // The scope chip and the send arrow have joined, inside the field.
    final chip = tester.getRect(find.byKey(const ValueKey('search-scope-chip')));
    expect(chip.left, greaterThan(rest.left));
    expect(chip.right, lessThan(rest.right));
    expect(chip.top, greaterThanOrEqualTo(rest.top));
    expect(chip.bottom, lessThanOrEqualTo(rest.bottom));
    expect(find.descendant(of: _typed, matching: _sal), findsOneWidget);

    // Escape closes it; the bar's field is as it was.
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);
    expect(_typed, findsNothing);
    expect(tester.getRect(_field), rest);
    await _close(tester);
  });

  testWidgets('a click outside closes it; "/" and Cmd+K open it, typing '
      'at once', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final rest = tester.getRect(_field);

    await tester.sendKeyEvent(LogicalKeyboardKey.slash, character: '/');
    await tester.pumpAndSettle();
    expect(tester.getRect(_typed), rest);
    expect(_input(tester).focusNode.hasFocus, isTrue);
    // The "/" that opened it is not written.
    expect(_input(tester).controller.text, isEmpty);
    await tester.tapAt(const Offset(40, 600));
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pumpAndSettle();
    expect(tester.getRect(_typed), rest);
    expect(_input(tester).focusNode.hasFocus, isTrue);
    await tester.tapAt(const Offset(40, 600));
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);
    await _close(tester);
  });

  testWidgets('a wide field: the panel has the field\'s own edges',
      (tester) async {
    await _pump(tester, const Size(1440, 900), left: 24, width: 840);
    final rest = tester.getRect(_field);
    await tester.tap(_field);
    await tester.pumpAndSettle();
    expect(tester.getRect(_typed), rest);
    final panel = tester.getRect(_panel);
    expect(panel.left, rest.left);
    expect(panel.right, rest.right);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('the icon button opens into a field at its spot; a narrow '
      'panel lists the results in one column', (tester) async {
    await _pump(tester, const Size(620, 900), left: 322, button: true);
    final rest = tester.getRect(_button);
    await tester.tap(_button);
    await tester.pumpAndSettle();
    final typed = tester.getRect(_typed);
    expect(typed.left, rest.left);
    expect(typed.top, rest.top);
    expect(typed.height, rest.height);
    expect(typed.right, 620 - kuteAttachedPanelGutter);
    expect(_input(tester).focusNode.hasFocus, isTrue);
    expect(find.descendant(of: _typed, matching: _sal), findsOneWidget);
    final panel = tester.getRect(_panel);
    expect(panel.left, kuteAttachedPanelGutter);
    expect(panel.right, 620 - kuteAttachedPanelGutter);
    expect(panel.width, lessThan(kSearchTwoColumnsMinWidth));
    await _type(tester, 'tesla');
    expect(find.text('Tesla'), findsOneWidget);
    expect(_twoColumns, findsNothing);

    // The on-screen keyboard: the panel ends above it, the field stays.
    tester.view.viewInsets = const FakeViewPadding(bottom: 360);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(tester.getRect(_typed), typed);
    expect(tester.getRect(_panel).bottom, lessThanOrEqualTo(900 - 360));
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();

    // A tap outside closes it (nothing depends on Escape).
    await tester.tapAt(const Offset(300, 880));
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);
    await _close(tester);
  });

  testWidgets('a resize moves the field and the panel with the control',
      (tester) async {
    await _pump(tester, const Size(1440, 900));
    await tester.tap(_field);
    await tester.pumpAndSettle();
    expect(tester.getRect(_typed), tester.getRect(_field));
    // The same bar with the control elsewhere.
    await _pumpMoved(tester);
    await tester.pumpAndSettle();
    final rest = tester.getRect(_field);
    expect(rest.left, 300);
    expect(tester.getRect(_typed), rest);
    expect(tester.getRect(_panel).center.dx,
        moreOrLessEquals(rest.center.dx, epsilon: 0.01));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('Reduce Motion: it appears at once', (tester) async {
    await _pump(tester, const Size(1440, 900), reduceMotion: true);
    final rest = tester.getRect(_field);
    await tester.tap(_field);
    // The frame the route is pushed in, and the one it is built in.
    await tester.pump();
    await tester.pump();
    expect(tester.getRect(_typed), rest);
    final fade = tester.widget<FadeTransition>(find
        .ancestor(of: _panel, matching: find.byType(FadeTransition))
        .last);
    expect(fade.opacity.value, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('a chosen result closes it: a page takes its place at once, '
      'a sheet keeps it under and takes it along', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final navigator = AppRouter.rootNavigatorKey.currentState!;

    // A page (a market's).
    await tester.tap(_field);
    await tester.pumpAndSettle();
    navigator.push(MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('a market'))));
    debugLeaveAttachedSearch();
    await tester.pumpAndSettle();
    expect(find.text('a market'), findsOneWidget);
    expect(_panel, findsNothing);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);

    // The search session ended with it: it opens again.
    await tester.tap(_field);
    await tester.pumpAndSettle();
    expect(_panel, findsOneWidget);

    // A sheet (a transaction's detail).
    showDialog<void>(
        context: navigator.context,
        useRootNavigator: true,
        builder: (_) => const Dialog(child: Text('a detail')));
    debugLeaveAttachedSearch(keepUnder: true);
    await tester.pumpAndSettle();
    expect(find.text('a detail'), findsOneWidget);
    expect(_panel, findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.text('a detail'), findsNothing);
    expect(_panel, findsNothing);
    await _close(tester);
  });

  testWidgets('Sal\'s answer takes the panel; the bar\'s field rests above '
      'it with its words', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final rest = tester.getRect(_field);
    final label =
        tester.widget<Text>(find.descendant(of: _field, matching: _words)).data;
    await tester.tap(_field);
    await tester.pumpAndSettle();
    await _type(tester, 'tesla');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();
    expect(find.text('An answer.'), findsOneWidget);
    // The conversation has its own header, close X and composer.
    expect(_typed, findsNothing);
    final panel = tester.getRect(_panel);
    expect(panel.top, rest.bottom + kuteAttachedPanelGap);
    expect(panel.center.dx, moreOrLessEquals(rest.center.dx, epsilon: 0.01));
    // The bar's field under it has not blanked (the bar's context is
    // hidden while a sheet is up).
    expect(
        tester
            .widget<Text>(find.descendant(of: _field, matching: _words))
            .data,
        label);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('the field keeps its words while a sheet hides the bar\'s '
      'context', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final words = find.descendant(of: _field, matching: _words);
    final label = tester.widget<Text>(words).data;
    expect(label, isNotEmpty);
    final container =
        ProviderScope.containerOf(tester.element(_field), listen: false);
    const hidden = KuteBarContext.hidden();
    container.read(kuteBarContextProvider.notifier).push(hidden);
    await tester.pump();
    expect(tester.widget<Text>(words).data, label);
    container.read(kuteBarContextProvider.notifier).remove(hidden);
    await tester.pump();
    await _close(tester);
  });

  testWidgets('home query opens results without asking Sal', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final context = tester.element(find.text('Pill'));
    final container = ProviderScope.containerOf(context, listen: false);
    final dismissed = showIntentSearch(context, '  tesla  ');
    await tester.pump();
    // Let the input guard's cached dictionary Future resolve outside
    // the fake clock, just as for a typed query in _type.
    await tester.pump(const Duration(milliseconds: 200));
    await tester
        .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.controller.text, 'tesla');
    expect(container.read(searchQueryProvider), 'tesla');
    expect(_twoColumns, findsOneWidget);
    expect(container.read(advisorSessionProvider).isActive, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await dismissed;
    await _close(tester);
  });

  testWidgets('private home input never reaches market search', (tester) async {
    await _pump(tester, const Size(1440, 900));
    final context = tester.element(find.text('Pill'));
    final container = ProviderScope.containerOf(context, listen: false);
    final dismissed = showIntentSearch(context, 'test@example.invalid');
    await tester.pumpAndSettle();
    expect(find.text(context.l10n.salPrivateInputBlocked), findsOneWidget);
    expect(container.read(searchQueryProvider), isEmpty);
    expect(container.read(advisorSessionProvider).isActive, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await dismissed;
    await _close(tester);
  });

  testWidgets('EXPANDED, from the pill: the centred panel as before, '
      'dimmed, with its close X and its own composer', (tester) async {
    await _pump(tester, const Size(1440, 900));
    await tester.tap(find.text('Pill'));
    await tester.pumpAndSettle();
    expect(_typed, findsNothing);
    final panel = tester.getRect(_panel);
    expect(panel.top, kutePanelTop(const Size(1440, 900)));
    expect(panel.center.dx, 720);
    expect(panel.width,
        kSearchPanelMaxWidth - 2 * KuteLayout.paneGap);
    expect(find.byType(AnimatedModalBarrier), findsOneWidget);
    expect(find.byType(KuteCloseButton), findsOneWidget);
    final editable = tester.widget<EditableText>(find.byType(EditableText));
    expect(editable.focusNode.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(_panel, findsNothing);
    await _close(tester);
  });

  testWidgets('MEDIUM (a native 820 window): an anchor changes nothing, '
      'the centred panel', (tester) async {
    KuteLayout.debugWeb = false;
    await _pumpAnchored(tester, const Size(820, 1180));
    await tester.tap(find.text('Anchored'));
    await tester.pumpAndSettle();
    expect(_typed, findsNothing);
    final panel = tester.getRect(_panel);
    expect(panel.top, kutePanelTop(const Size(820, 1180)));
    expect(panel.center.dx, 410);
    expect(find.byType(AnimatedModalBarrier), findsOneWidget);
    expect(find.byType(KuteCloseButton), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await _close(tester);
  });

  testWidgets('a phone: an anchor changes nothing, the sheet',
      (tester) async {
    await _pumpAnchored(tester, const Size(430, 932));
    await tester.tap(find.text('Anchored'));
    await tester.pumpAndSettle();
    expect(_typed, findsNothing);
    expect(_panel, findsNothing);
    expect(find.byType(AppBottomSheetContainer), findsOneWidget);
    expect(find.byType(KuteCloseButton), findsOneWidget);
    await _close(tester);
  });
}

/// The bar of [_pump] again at 1440x900 with the control at 300: the
/// same widgets, so the open search stays up over it.
Future<void> _pumpMoved(WidgetTester tester) =>
    _pump(tester, const Size(1440, 900), left: 300).then((_) {
      // The window "resized": the panel reads its control again.
      tester.view.physicalSize = const Size(1441, 900);
    });

/// A page whose button opens the search WITH an anchor, whatever the
/// window: only EXPANDED attaches.
Future<void> _pumpAnchored(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  OpenOnce.reset();
  await tester.pumpWidget(ProviderScope(
    overrides: [
      aiEnabledProvider.overrideWith((_) async => true),
      advisorSessionProvider.overrideWith(_Advisor.new),
      sportsLiveProvider.overrideWith(_Sports.new),
      unifiedSearchResultsProvider
          .overrideWith((_) async => UnifiedSearchResults.empty),
      globalMarketResultsProvider
          .overrideWith((_) => const AsyncValue.data([])),
      globalHyperliquidResultsProvider
          .overrideWith((_) => const AsyncValue.data([])),
      hyperliquidAllMarketsProvider.overrideWith((_) => const <HlMarket>[]),
      hyperliquidBrowseUniverseProvider
          .overrideWith((_) => const AsyncValue.data(<HlMarket>[])),
      polyBrowseFeedProvider.overrideWith(_Feed.new),
    ],
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      builder: (_, __) => MaterialApp(
        theme: buildLightTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (ctx) => Center(
              child: TextButton(
                onPressed: () => showKuteSearch(
                  ctx,
                  searchFirst: true,
                  source: 'home',
                  anchor: const KuteSearchAnchor(
                      rect: Rect.fromLTWH(100, 13, 300, 38),
                      label: 'Search or Manage with AI'),
                ),
                child: const Text('Anchored'),
              ),
            ),
          ),
        ),
      ),
    ),
  ));
  await tester.pump();
}
