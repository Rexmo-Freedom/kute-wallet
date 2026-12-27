// The search on a laptop, by eye and by measure: the web's real top bar
// with its search field over the Bitcoin home, and the search opened FROM
// that field (a click on it, as a person does). On EXPANDED the field
// itself is typed in and the panel is its dropdown
// (unified_search_screen.dart, THE TOP BAR'S FIELD).
//
//   * Laptops: 1440x900, 1920x1080, 2400x1350 and a narrow 1000x700
//     window (the field is the bar's icon button there, and opens into a
//     field at its spot).
//   * An iPad's browser (EXPANDED on the web from 600): 1180x820,
//     820x1180, 768x1024 and a narrow 620x900 window, also with the
//     on-screen keyboard up (a 360 bottom inset): the panel ends above
//     it; under 640 wide the results are one column.
//   * The field on a row of its own, 840 wide (the form the founder
//     looked at; the app's bar holds the field today, so the row is this
//     file's own): the panel takes the field's width, the same edges.
//
// Shots a case, light and dark: the bar as it rests, the search open on
// its options, the results for a query, Sal's answer (and the keyboard
// ones). THE NO-JUMP CHECK ([_expectNoJump]) measures, before and after
// the click, the field's rect, its words' glyph box, the pixels of the
// words and the search icon, the caret's place, and the same words typed.
// Written only when asked:
//   DESK_SEARCH_DROP_RENDER=<dir> flutter test test/render/desk_search_drop_render_test.dart

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:money2/money2.dart';
import 'package:kute/app_router.dart' show AppRouter;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/advisor_context.dart';
import 'package:kute/models/advisor_model.dart';
import 'package:kute/models/currency_conversions.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/providers/currency_conversions_provider.dart'
    show CurrencyNotifier, currencyProvider, currentBtcUsdProvider;
import 'package:kute/providers/hyperliquid_account_provider.dart'
    show hyperliquidAddressProvider;
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_search_provider.dart';
import 'package:kute/providers/hyperliquid_watchlist_provider.dart';
import 'package:kute/providers/one_balance_provider.dart';
import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/polymarket_sports_provider.dart';
import 'package:kute/providers/polymarket_watchlist_provider.dart';
import 'package:kute/providers/refresh_everything_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/shell_wallet_provider.dart';
import 'package:kute/providers/unified_search_provider.dart';
import 'package:kute/providers/usd_account_provider.dart';
import 'package:kute/providers/usd_rewards_provider.dart';
import 'package:kute/screens/app_shell.dart';
import 'package:kute/screens/home/bitcoin_home_panes.dart';
import 'package:kute/screens/home/components/kute_shell_bar.dart'
    show KuteTopSearchField;
import 'package:kute/screens/home/components/kute_top_nav_bar.dart';
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart';
import 'package:kute/screens/search/unified_search_screen.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/services/advisor/advisor_input_guard.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/search_recent_store.dart';
import 'package:kute/theme/app_theme.dart';

import '../helpers/offline_venue_overrides.dart';
import '../helpers/portfolio_overrides.dart';
import '../helpers/shell_bar_harness.dart';
import '../screens/usd/investments_harness.dart'
    show
        InvestmentsTestPolicy,
        RecordingRefresh,
        RecordingRewardsApi,
        kEarnOff,
        kInvestmentsTestBalance;

final _dir = Platform.environment['DESK_SEARCH_DROP_RENDER'];

/// Sal, answering at once: one plain answer block.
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
            id: 'a1',
            kind: AdvisorBlockKind.answer,
            markdown: 'Tesla trades as a perpetual on Investing, up 2.1% '
                'today at \$438.21. On Predictions, the market on 2 million '
                'deliveries in 2026 gives it 44%.'),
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

/// The trending feed, loaded: three events.
class _Feed extends PolyFeedNotifier {
  @override
  PolyFeedState build(PolyFeedQuery arg) =>
      PolyFeedState(events: _predictions.take(3).toList(), done: true);
}

class _NoStars extends HlWatchlistNotifier {
  @override
  List<String> build() => const [];
}

class _NoPolyStars extends PolyWatchlistNotifier {
  @override
  List<String> build() => const [];
}

class _Currency extends StateNotifier<CurrencyState>
    implements CurrencyNotifier {
  _Currency() : super(CurrencyState({'USD': Fixed.fromInt(1)}));
  @override
  Future<void> updateRates() async {}
}

class _Blank extends StatelessWidget {
  const _Blank(this.name);
  final String name;

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: context.colors.background,
      body: Center(child: Text('page $name')));
}

PolymarketEvent _event(String title,
        {required List<PolymarketOutcome> outcomes}) =>
    PolymarketEvent(
      id: title,
      slug: title.toLowerCase().replaceAll(RegExp(r'[^a-z]+'), '-'),
      title: title,
      volume: 1200000,
      liquidity: 50000,
      category: 'other',
      tags: const [],
      endDate: DateTime(2027, 2, 7),
      conditionId: 'c-$title',
      outcomes: outcomes,
    );

final _predictions = [
  _event('Will Bitcoin hit \$150k by March?', outcomes: const [
    PolymarketOutcome(name: 'Yes', price: 0.62),
    PolymarketOutcome(name: 'No', price: 0.38),
  ]),
  _event('Fed decision in December?', outcomes: const [
    PolymarketOutcome(name: 'No change', price: 0.71),
    PolymarketOutcome(name: '25 bps decrease', price: 0.24),
  ]),
  _event('Tesla to deliver 2M cars in 2026?', outcomes: const [
    PolymarketOutcome(name: 'Yes', price: 0.44),
    PolymarketOutcome(name: 'No', price: 0.56),
  ]),
];

HlMarket _market(String coin, double px, double prev,
        {String cat = 'crypto'}) =>
    HlMarket(
      coin: coin,
      wireCoin: coin,
      assetId: coin.hashCode & 0xff,
      kind: HlMarketKind.perp,
      szDecimals: 4,
      maxLeverage: 10,
      onlyIsolated: false,
      markPx: px,
      midPx: px,
      prevDayPx: prev,
      dayNtlVlm: kHlLowLiquidityDayVolumeUsd * 20,
      category: cat,
      iconUrl: null,
      unitAssetName: null,
    );

final _universe = [
  _market('BTC', 121845, 119200),
  _market('ETH', 4410, 4120),
  _market('SOL', 198.4, 212.1),
  _market('TSLA', 438.21, 429.1, cat: 'stocks'),
  _market('NVDA', 191.2, 182.7, cat: 'stocks'),
  _market('GLD', 3871.4, 3855.3, cat: 'commodities'),
  _market('DOGE', 0.241, 0.262),
  _market('HYPE', 48.2, 44.9),
];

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
  HlMarketSearchResult(
      coin: 'TSLA',
      wireCoin: '@182',
      kind: HlMarketKind.spot,
      isStock: true,
      name: 'Tesla',
      category: 'stocks',
      iconUrl: null,
      markPx: 437.95,
      dayChangePct: 0.0198),
];

Future<void> _fonts(WidgetTester tester) => tester.runAsync(() async {
      for (final family in [GoogleFonts.inter().fontFamily!, 'Inter']) {
        final inter = FontLoader(family);
        for (final f in ['Regular', 'SemiBold', 'Bold']) {
          inter.addFont(rootBundle.load('lib/assets/fonts/Inter-$f.ttf'));
        }
        await inter.load();
      }
      final icons = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();
    });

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
    image.dispose();
  });
  debugDisableShadows = true;
  await tester.pump();
}

ThemeData _theme(bool dark) {
  final base = dark ? buildDarkTheme() : buildLightTheme();
  return base.copyWith(
    splashFactory: NoSplash.splashFactory,
    textTheme: base.textTheme.apply(fontFamily: 'Inter'),
  );
}

Future<void> _pump(WidgetTester tester, Size size, bool dark) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final policy = InvestmentsTestPolicy(kEarnOff);
  RuntimeCapabilitiesService.debugInstance = policy;
  addTearDown(() => RuntimeCapabilitiesService.debugInstance = null);
  // The app's own root navigator: the field opens the search over it
  // (openKuteBarSheet).
  final router = GoRouter(
      navigatorKey: AppRouter.rootNavigatorKey,
      initialLocation: '/home',
      routes: [
        StatefulShellRoute(
          navigatorContainerBuilder: (context, shell, children) =>
              AppShell(navigationShell: shell, children: children),
          builder: (context, state, shell) => shell,
          branches: [
            for (final (path, page) in [
              ('/home', const BitcoinHomePanes()),
              ('/bank', const _Blank('bank')),
              ('/usd', const UsdAccountScreen()),
              ('/hyperliquid', const _Blank('investing')),
              ('/polymarket', const _Blank('predictions')),
            ])
              StatefulShellBranch(routes: [
                GoRoute(
                  path: path,
                  pageBuilder: (_, state) =>
                      NoTransitionPage<void>(key: state.pageKey, child: page),
                ),
              ]),
          ],
        ),
      ]);
  addTearDown(router.dispose);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      ...offlineVenueOverrides,
      ...portfolioOverrides(dollars: kInvestmentsTestBalance.dollarsUsd),
      currentBtcUsdProvider.overrideWithValue(100000),
      currencyProvider.overrideWith((_) => _Currency()),
      runtimeCapabilitiesProvider.overrideWithValue(policy),
      settingsProvider.overrideWith((_) => SettingsModel(Settings(
            currency: 'USD',
            language: 'en',
            btcFormat: 'sats',
            backup: false,
            biometricsEnabled: false,
            bitcoinElectrumNode: '',
            nodeType: 'Blockstream',
            reviewDone: true,
            activeWalletId: 'spending',
            wallets: [WalletConfig(id: 'spending', name: 'Spending')],
          ))),
      shellWalletIdProvider.overrideWith((_) => null),
      oneBalanceProvider.overrideWithValue(kInvestmentsTestBalance),
      usdBalanceProvider.overrideWithValue(kInvestmentsTestBalance.dollarsUsd),
      sparkIdentityPubkeyProvider.overrideWith((_) async => 'pub'),
      hyperliquidAddressProvider.overrideWith((_) async => null),
      usdRewardsApiProvider.overrideWithValue(RecordingRewardsApi()),
      hlWatchlistProvider.overrideWith(_NoStars.new),
      polyWatchlistProvider.overrideWith(_NoPolyStars.new),
      refreshEverythingProvider.overrideWith(RecordingRefresh.new),
      ..._searchOverrides(),
    ],
    // The app's own ScreenUtil setup (app_widget.dart).
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        theme: _theme(dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: shellBarBuilder,
      ),
    ),
  ));
  await tester.pump();
}

/// The search: its home blocks and the results for "tesla".
List<Override> _searchOverrides() => [
      aiEnabledProvider.overrideWith((_) async => true),
      advisorSessionProvider.overrideWith(_Advisor.new),
      sportsLiveProvider.overrideWith(_Sports.new),
      unifiedSearchResultsProvider
          .overrideWith((_) async => UnifiedSearchResults.empty),
      globalMarketResultsProvider.overrideWith((ref) =>
          ref.watch(searchQueryProvider) != 'tesla'
              ? const AsyncValue.data([])
              : AsyncValue.data([
                  GlobalMarketSearchResult(_predictions[2]),
                  GlobalMarketSearchResult(_predictions[0]),
                ])),
      globalHyperliquidResultsProvider.overrideWith((ref) =>
          ref.watch(searchQueryProvider) != 'tesla'
              ? const AsyncValue.data([])
              : const AsyncValue.data(_investing)),
      hyperliquidAllMarketsProvider.overrideWith((_) => _universe),
      hyperliquidBrowseUniverseProvider
          .overrideWith((_) => AsyncValue.data(_universe)),
      polyBrowseFeedProvider.overrideWith(_Feed.new),
    ];

/// The caret blinks: shoot it while it shows.
Future<void> _caretOn(WidgetTester tester) async {
  for (var i = 0; i < 12 && !_editable(tester).showCursor.value; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The field on a row of its own under a plain bar, [width] wide.
Future<void> _pumpRow(
    WidgetTester tester, Size size, bool dark, double width) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    overrides: _searchOverrides(),
    child: ScreenUtilInit(
      designSize: KuteLayout.designSizeFor(size),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: AppRouter.rootNavigatorKey,
        theme: _theme(dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: shellBarBuilder,
        home: Builder(
          builder: (context) => Scaffold(
            backgroundColor: context.colors.background,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 64,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('kute.',
                          style: TextStyle(
                              color: context.colors.textPrimary,
                              fontSize: 24,
                              fontWeight: FontWeight.w800)),
                    ),
                  ),
                  SizedBox(width: width, child: const KuteTopSearchField()),
                  const SizedBox(height: 16),
                  for (var i = 0; i < 4; i++)
                    Container(
                      width: width,
                      height: 120,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: AppDecorations.card(context),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  ));
  await tester.pump();
}

Future<void> _settle(WidgetTester tester, [int frames = 20]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void _drain(WidgetTester tester) {
  for (Object? e = tester.takeException();
      e != null;
      e = tester.takeException()) {
    final text = '$e'.split('\n').first;
    if (!text.contains('MissingPlugin') && !text.contains('HTTP')) {
      // ignore: avoid_print
      print('RENDER problem: $text');
    }
  }
}

final _field = find.byKey(const ValueKey('kute-top-search-field'));
final _button = find.byKey(const ValueKey('kute-top-search-button'));
final _typed = find.byKey(const ValueKey('search-field-composer'));
final _words = find.byKey(const ValueKey('kute-search-field-words'));
final _panel = find.byKey(const ValueKey('search-panel'));

/// The view's pixels in [rect] (RGBA, row by row), as drawn now.
Future<List<int>> _pixels(WidgetTester tester, Rect rect) async {
  debugDisableShadows = false;
  for (final o in tester.allRenderObjects) {
    o.markNeedsPaint();
  }
  await tester.pump();
  late List<int> bytes;
  await tester.runAsync(() async {
    final view = tester.binding.renderViews.first;
    final layer = view.debugLayer! as OffsetLayer;
    final image = await layer.toImage(rect, pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    bytes = data!.buffer.asUint8List().toList();
    image.dispose();
  });
  debugDisableShadows = true;
  await tester.pump();
  return bytes;
}

int _differing(List<int> a, List<int> b) {
  expect(a.length, b.length);
  var n = 0;
  for (var i = 0; i < a.length; i += 4) {
    if ((a[i] - b[i]).abs() > 2 ||
        (a[i + 1] - b[i + 1]).abs() > 2 ||
        (a[i + 2] - b[i + 2]).abs() > 2) {
      n++;
    }
  }
  return n;
}

/// Which pixels are ink (nearer the text's colour than the field's
/// fill), whatever the text's colour: half of the band's strongest ink.
List<bool> _mask(List<int> px) {
  final bg = (px[0], px[1], px[2]);
  final d = [
    for (var i = 0; i < px.length; i += 4)
      (px[i] - bg.$1).abs() +
          (px[i + 1] - bg.$2).abs() +
          (px[i + 2] - bg.$3).abs(),
  ];
  final most = d.reduce((a, b) => a > b ? a : b);
  return [for (final v in d) most > 0 && v * 2 > most];
}

int _maskDiff(List<bool> a, List<bool> b) {
  expect(a.length, b.length);
  var n = 0;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) n++;
  }
  return n;
}

/// The box of a line of text on screen (its first to its last glyph, the
/// line's own top and bottom): a Text's words.
Rect _wordsBox(WidgetTester tester, Finder words) {
  final p = tester.renderObject<RenderParagraph>(
      find.descendant(of: words, matching: find.byType(RichText)));
  final length = p.text.toPlainText().length;
  final boxes = p.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: length));
  final r = boxes
      .map((b) => b.toRect())
      .reduce((a, b) => a.expandToInclude(b));
  return r.shift(p.localToGlobal(Offset.zero));
}

RenderEditable _editable(WidgetTester tester) =>
    tester.allRenderObjects.whereType<RenderEditable>().single;

/// The same for what is typed in the field.
Rect _typedBox(WidgetTester tester) {
  final e = _editable(tester);
  final length = e.text!.toPlainText().length;
  final boxes = e.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: length));
  final r = boxes
      .map((b) => b.toRect())
      .reduce((a, b) => a.expandToInclude(b));
  return r.shift(e.localToGlobal(Offset.zero));
}

void _expectSameBox(Rect a, Rect b) {
  expect(a.left, moreOrLessEquals(b.left, epsilon: 0.01));
  expect(a.top, moreOrLessEquals(b.top, epsilon: 0.01));
  expect(a.right, moreOrLessEquals(b.right, epsilon: 0.01));
  expect(a.bottom, moreOrLessEquals(b.bottom, epsilon: 0.01));
}

/// What is measured of the resting field before the click.
class _Rest {
  _Rest(this.field, this.words, this.wordsInk, this.iconInk, this.label);
  final Rect field;
  final Rect words;
  final List<int> wordsInk;
  final List<int> iconInk;
  final String label;

  /// The words' band, less the caret's place at its start.
  Rect get wordsBand => Rect.fromLTRB(
      words.left.floorToDouble() + 4,
      field.top + 4,
      words.right.ceilToDouble() + 2,
      field.bottom - 4);

  /// The whole band of the words, caret included (for the ink's shape).
  Rect get inkBand => Rect.fromLTRB(words.left.floorToDouble() - 2,
      field.top + 4, words.right.ceilToDouble() + 4, field.bottom - 4);
  Rect get iconBand =>
      Rect.fromLTWH(field.left.floorToDouble() + 10, field.top + 6, 28, 26);
}

Future<_Rest> _measureRest(WidgetTester tester, Finder field) async {
  final words = find.descendant(of: field, matching: _words);
  final rest = _Rest(tester.getRect(field), _wordsBox(tester, words),
      const [], const [], tester.widget<Text>(words).data!);
  return _Rest(rest.field, rest.words, await _pixels(tester, rest.wordsBand),
      await _pixels(tester, rest.iconBand), rest.label);
}

/// THE NO-JUMP CHECK: the field typed in stands on the resting field to
/// the pixel. Call with the search just opened and nothing typed; [rest]
/// was measured before the click.
///   1. the typed-in field's rect is the resting field's;
///   2. its placeholder's glyph box is the resting words' glyph box, and
///      the pixels of the words (less the caret's two columns) and of
///      the search icon are the same pixels;
///   3. the caret stands at the words' left edge, on their line;
///   4. the same words TYPED land glyph for glyph where the placeholder
///      was (the same box; the same ink shape, in the text colour).
Future<void> _expectNoJump(WidgetTester tester, String tag, _Rest rest) async {
  final typed = tester.getRect(_typed);
  final placeholder =
      _wordsBox(tester, find.descendant(of: _typed, matching: _words));
  final e = _editable(tester);
  final caret = e
      .getLocalRectForCaret(const TextPosition(offset: 0))
      .shift(e.localToGlobal(Offset.zero));
  final wordsDiff =
      _differing(rest.wordsInk, await _pixels(tester, rest.wordsBand));
  final iconDiff =
      _differing(rest.iconInk, await _pixels(tester, rest.iconBand));
  expect(typed, rest.field);
  _expectSameBox(placeholder, rest.words);
  // (The caret is drawn on a whole pixel.)
  expect(caret.left, moreOrLessEquals(rest.words.left, epsilon: 1));
  expect(caret.top, lessThanOrEqualTo(rest.words.top + 0.01));
  expect(caret.bottom, greaterThanOrEqualTo(rest.words.bottom - 0.01));
  expect(wordsDiff, 0);
  expect(iconDiff, 0);

  // The placeholder's ink, then the same words typed.
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump();
  final hintMask = _mask(await _pixels(tester, rest.inkBand));
  final input = find.descendant(of: _typed, matching: find.byType(TextField));
  await tester.enterText(input, rest.label);
  await tester.pump();
  final written = _typedBox(tester);
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump();
  final typedMask = _mask(await _pixels(tester, rest.inkBand));
  final inkDiff = _maskDiff(hintMask, typedMask);
  // The ink's own box in the band (first and last row and column with
  // ink): glyph edges are antialiased differently in the two colours, so
  // the shapes are compared by their box and a small tolerance.
  final w = rest.inkBand.width.round();
  (int, int, int, int) inkBox(List<bool> m) {
    var l = w, t = m.length, r = -1, btm = -1;
    for (var i = 0; i < m.length; i++) {
      if (!m[i]) continue;
      final x = i % w, y = i ~/ w;
      if (x < l) l = x;
      if (x > r) r = x;
      if (y < t) t = y;
      if (y > btm) btm = y;
    }
    return (l, t, r, btm);
  }

  final hintInk = inkBox(hintMask), typedInk = inkBox(typedMask);
  // ignore: avoid_print
  print('NOJUMP $tag\n  field  rest ${rest.field}\n         typed $typed\n'
      '  words  rest ${rest.words}\n         placeholder $placeholder\n'
      '         written $written\n  caret  $caret\n'
      '  pixels differing: words $wordsDiff, icon $iconDiff; ink shape '
      'placeholder vs written: $inkDiff of ${hintMask.length} '
      '(${hintMask.where((b) => b).length} ink); ink box (l, t, r, b) '
      'placeholder $hintInk written $typedInk');
  // The same start, top and end (an editable line's own box runs a
  // little lower, the glyphs do not), and the same ink.
  expect(written.left, moreOrLessEquals(rest.words.left, epsilon: 0.01));
  expect(written.top, moreOrLessEquals(rest.words.top, epsilon: 0.01));
  expect(written.right, moreOrLessEquals(rest.words.right, epsilon: 0.01));
  expect((typedInk.$1 - hintInk.$1).abs(), lessThanOrEqualTo(1));
  expect((typedInk.$2 - hintInk.$2).abs(), lessThanOrEqualTo(1));
  expect((typedInk.$3 - hintInk.$3).abs(), lessThanOrEqualTo(1));
  expect((typedInk.$4 - hintInk.$4).abs(), lessThanOrEqualTo(1));
  expect(inkDiff, lessThanOrEqualTo(hintMask.where((b) => b).length ~/ 6));
  await tester.enterText(input, '');
  await tester.tap(_typed);
  await _settle(tester, 6);
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    KuteBarPane.debugWeb = true;
    KuteLayout.debugWeb = true;
    kuteTopBarMode.value = KuteTopBarMode.labels;
    OpenOnce.reset();
    for (final m in _universe) {
      HlIconAvailability.debugSeed(m);
    }
    SearchRecentStore.entries.value = const [
      SearchRecentEntry(
          kind: SearchRecentKind.investing, id: 'BTC', label: 'BTC'),
      SearchRecentEntry(
          kind: SearchRecentKind.query, id: 'fed rates', label: 'fed rates'),
    ];
  });
  tearDown(() {
    KuteBarPane.debugWeb = false;
    KuteLayout.debugWeb = false;
    kuteTopSearchInBar.value = true;
    kuteTopBarMode.value = KuteTopBarMode.labels;
    HlIconPrefetch.debugReset();
    SearchRecentStore.entries.value = const [];
  });

  for (final (label, size, touch) in [
    ('1440x900', const Size(1440, 900), false),
    ('1920x1080', const Size(1920, 1080), false),
    ('2400x1350', const Size(2400, 1350), false),
    ('1000x700', const Size(1000, 700), false),
    // An iPad's browser (EXPANDED on the web from 600): landscape,
    // upright, and a narrow window; the on-screen keyboard comes up.
    ('1180x820', const Size(1180, 820), true),
    ('820x1180', const Size(820, 1180), true),
    ('768x1024', const Size(768, 1024), true),
    ('620x900', const Size(620, 900), true),
  ]) {
    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      testWidgets('desk search $label $mode', skip: _dir == null,
          (tester) async {
        debugDisableShadows = true;
        addTearDown(() => debugDisableShadows = true);
        installShellBar();
        await _fonts(tester);
        await tester.runAsync(() => AdvisorInputGuard.isSafe('tesla'));
        await _pump(tester, size, dark);
        await _settle(tester, 30);
        _drain(tester);
        await _shoot(tester, 'bar_${label}_$mode');

        // The control the bar holds at this width: the field, or on a
        // narrow window its icon button.
        final isField = _field.evaluate().isNotEmpty;
        final control = isField ? _field : _button;
        expect(control, findsOneWidget);
        final rest = tester.getRect(control);
        final measured = isField ? await _measureRest(tester, _field) : null;

        await tester.tap(control);
        await _settle(tester, 10);
        _drain(tester);
        expect(_panel, findsOneWidget);
        // The caret is in the field: typing searches at once.
        final editable = tester.widget<EditableText>(
            find.descendant(of: _typed, matching: find.byType(EditableText)));
        expect(editable.focusNode.hasFocus, isTrue);
        await _caretOn(tester);
        await _shoot(tester, 'open_${label}_$mode');
        if (measured != null) {
          await _expectNoJump(tester, '$label $mode', measured);
        }
        final typed = tester.getRect(_typed);
        final panel = tester.getRect(_panel);
        // ignore: avoid_print
        print('RENDER $label $mode control $rest field $typed panel $panel');
        // Inside the window with its margins, under the field, centred on
        // it (or stopped at a gutter).
        expect(typed.top, rest.top);
        expect(typed.height, rest.height);
        expect(panel.top, typed.bottom + kuteAttachedPanelGap);
        expect(panel.left, greaterThanOrEqualTo(kuteAttachedPanelGutter));
        expect(panel.right,
            lessThanOrEqualTo(size.width - kuteAttachedPanelGutter + 0.5));
        expect(typed.left, greaterThanOrEqualTo(kuteAttachedPanelGutter));
        expect(typed.right,
            lessThanOrEqualTo(size.width - kuteAttachedPanelGutter + 0.5));
        expect(panel.bottom,
            lessThanOrEqualTo(size.height - kutePanelMargin + 0.5));
        expect(
            (panel.center.dx - typed.center.dx).abs() < 0.5 ||
                (panel.left - kuteAttachedPanelGutter).abs() < 0.5 ||
                (panel.right - (size.width - kuteAttachedPanelGutter)).abs() <
                    0.5,
            isTrue);

        if (touch) {
          // The on-screen keyboard: the panel ends above it and scrolls
          // inside; the field stays where it is.
          tester.view.viewInsets = const FakeViewPadding(bottom: 360);
          await _settle(tester, 10);
          _drain(tester);
          expect(tester.getRect(_typed), typed);
          expect(tester.getRect(_panel).bottom,
              lessThanOrEqualTo(size.height - 360 + 0.5));
          await _shoot(tester, 'keyboard_${label}_$mode');
        }

        await tester.enterText(
            find.descendant(of: _typed, matching: find.byType(TextField)),
            'tesla');
        await tester.pump(const Duration(milliseconds: 200));
        await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)));
        await _settle(tester, 15);
        _drain(tester);
        // Typing happens in the field: it has not moved.
        expect(tester.getRect(_typed), typed);
        expect(find.descendant(of: _typed, matching: find.text('tesla')),
            findsOneWidget);
        final twoColumns =
            find.byKey(const ValueKey('search-results-side-by-side'));
        expect(twoColumns,
            panel.width >= kSearchTwoColumnsMinWidth
                ? findsOneWidget
                : findsNothing);
        if (touch) {
          await _shoot(tester, 'keyboard_results_${label}_$mode');
          tester.view.resetViewInsets();
          await _settle(tester, 10);
        }
        await _shoot(tester, 'results_${label}_$mode');

        await tester.testTextInput.receiveAction(TextInputAction.send);
        await _settle(tester, 15);
        _drain(tester);
        await _shoot(tester, 'sal_${label}_$mode');

        // A tap outside closes it (nothing depends on Escape).
        await tester.tapAt(Offset(8, size.height - 8));
        await _settle(tester, 10);
        expect(_panel, findsNothing);

        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 7));
        _drain(tester);
      });
    }
  }

  // The field on a row of its own (see the file header).
  for (final (label, size) in [
    ('1440x900', const Size(1440, 900)),
    ('1180x820', const Size(1180, 820)),
  ]) {
    for (final dark in [false, true]) {
      final mode = dark ? 'dark' : 'light';
      testWidgets('row form $label $mode', skip: _dir == null, (tester) async {
        debugDisableShadows = true;
        addTearDown(() => debugDisableShadows = true);
        installShellBar();
        // This row's field is the one that answers the keys.
        kuteTopSearchInBar.value = false;
        await _fonts(tester);
        await tester.runAsync(() => AdvisorInputGuard.isSafe('tesla'));
        await _pumpRow(tester, size, dark, 840);
        await _settle(tester, 10);
        _drain(tester);
        await _shoot(tester, 'row_bar_${label}_$mode');
        final measured = await _measureRest(tester, _field);

        await tester.tap(_field);
        await _settle(tester, 10);
        _drain(tester);
        expect(_panel, findsOneWidget);
        await _caretOn(tester);
        await _shoot(tester, 'row_open_${label}_$mode');
        await _expectNoJump(tester, 'row $label $mode', measured);
        // The panel is the field's dropdown: the same left and right
        // edges, right under it.
        final typed = tester.getRect(_typed);
        final panel = tester.getRect(_panel);
        // ignore: avoid_print
        print('RENDER row $label $mode field $typed panel $panel');
        expect(panel.left, typed.left);
        expect(panel.right, typed.right);
        expect(panel.top, typed.bottom + kuteAttachedPanelGap);

        await tester.enterText(
            find.descendant(of: _typed, matching: find.byType(TextField)),
            'tesla');
        await tester.pump(const Duration(milliseconds: 200));
        await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 50)));
        await _settle(tester, 15);
        _drain(tester);
        expect(tester.getRect(_typed), typed);
        await _caretOn(tester);
        await _shoot(tester, 'row_results_${label}_$mode');

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester, 10);
        expect(_panel, findsNothing);
        // The keys open it too, the caret in the field.
        await tester.sendKeyEvent(LogicalKeyboardKey.slash, character: '/');
        await _settle(tester, 10);
        expect(_panel, findsOneWidget);
        expect(tester.getRect(_typed), typed);
        expect(_editable(tester).hasFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester, 10);

        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 7));
        _drain(tester);
      });
    }
  }
}
