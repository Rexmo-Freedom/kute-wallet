// Both accounts supply their own navigation. A market browser keeps
// the pager switch. Hardware wallets retain their strip.
// These tests exercise the real shell and its route transitions.
import 'dart:ui' show SemanticsRole, Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/screens/usd/usd_account_screen.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/providers/nav_bar_visibility_provider.dart';
import 'package:kute/screens/home/components/home_tab_switch.dart';
import 'package:kute/screens/home/components/kute_top_nav_bar.dart';
import 'package:kute/screens/home/home.dart';
import 'package:kute/screens/home/wallet_more.dart';
import 'package:kute/screens/home/wallet_overview.dart';
import 'package:kute/screens/home/wallet_task.dart' show WalletTask;
import 'package:kute/screens/shared/service_tab_strip.dart';
import 'package:kute/screens/shared/all_activity.dart';
import 'package:kute/screens/shared/wallet_actions.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

import 'top_switch_harness.dart';
import 'package:kute/screens/shared/open_once.dart';

final _thumb = find.byKey(const ValueKey('home-tab-switch-thumb'));
final _switch = find.byType(HomeTabSwitch);
final _track = find.byKey(const ValueKey('home-tab-switch-track'));
final _home = find.descendant(of: _switch, matching: find.text('Home'));
final _more = find.byKey(const ValueKey('wallet-more'));
final _dollars = find.text('Dollars');
const _account = UsdAccountScreen(
    overview: WalletAccountPage.dollars(balance: Home.bitcoinFigure));
final _page = find.byType(WalletAccountPage);
final _btcTab = find.byKey(const ValueKey('account-tab-bitcoin'));
final _usdTab = find.byKey(const ValueKey('account-tab-dollars'));
final _market = [
  investmentsTabProvider.overrideWith((_) => InvestmentsTab.investing),
];

/// The thumb's place along the track: 0 under Home, 1 under Dollars.
double _place(WidgetTester tester) {
  final thumb = tester.getRect(_thumb);
  final track = tester.getRect(_track);
  return (thumb.left - track.left) / (track.width - thumb.width);
}

List<(String, Map<String, Object>?)> _events() {
  final events = <(String, Map<String, Object>?)>[];
  TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  addTearDown(() => TrackingService.debugTrackObserver = null);
  return events;
}

/// Lets the page's spring land, and the hub glyph's first play end.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    OpenOnce.reset();
  });

  testWidgets('Both balances expand in place and never change the Home route',
      (tester) async {
    final events = _events();
    final router =
        await pumpTopSwitchShell(tester, home: const Home(), dollars: _account);
    await _settle(tester);
    final frame = tester.element(find.byType(WalletFrame));
    for (final (target, scope) in [
      (_btcTab, ActivityScope.bitcoin),
      (_usdTab, ActivityScope.investments)
    ]) {
      await tester.tap(target);
      await _settle(tester);
      expect(find.byType(KuteTopNavBar), findsNothing);
      expect(_switch, findsNothing);
      expect(_page, findsNothing);
      expect(tester.element(find.byType(WalletFrame)), same(frame));
      expect(find.byType(WalletBalances), findsNothing);
      expect(
          tester
              .widget<WalletTaskPanel>(find.byType(WalletTaskPanel))
              .request
              .task,
          WalletTask.balance);
      expect(
          tester
              .widget<AllActivityPreview>(find.byType(AllActivityPreview))
              .scope,
          scope);
      expect(find.byType(WalletActions), findsOneWidget);
      expect(find.byTooltip('Scan'), findsOneWidget);
      expect(find.byTooltip('More'), findsOneWidget);
      expect(router.routeInformationProvider.value.uri.toString(), '/home');
      await tester.tap(find.byKey(const ValueKey('wallet-new-task')));
      await _settle(tester);
      expect(find.byType(WalletActions), findsNothing);
      expect(_btcTab, findsOneWidget);
      expect(_usdTab, findsOneWidget);
      expect(find.text('Get paid'), findsOneWidget);
      expect(find.byType(AllActivityPreview), findsNothing);
    }
    expect(events.where((e) => e.$1 == 'shell_tab_changed'), isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('under Reduce Motion the account changes at once',
      (tester) async {
    final router =
        await pumpTopSwitchShell(tester, reduceMotion: true, dollars: _account);
    await _settle(tester);
    router.go('/usd');
    await tester.pump();
    await tester.pump();
    expect(tester.getRect(_page).left, closeTo(0, .01));
    expect(_switch, findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/usd');
  });

  testWidgets('a swipe moves the Dollars account and lands on Home',
      (tester) async {
    final events = _events();
    final router =
        await pumpTopSwitchShell(tester, location: '/usd', dollars: _account);
    await _settle(tester);
    final finger = await tester.startGesture(const Offset(70, 500));
    await finger.moveBy(const Offset(40, 0));
    await tester.pump();
    final first = tester.getCenter(_page).dx;
    await finger.moveBy(const Offset(129, 0));
    await tester.pump();
    final held = tester.getCenter(_page).dx;
    expect(held - first, closeTo(129, .1));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getCenter(_page).dx, closeTo(held, .1));
    expect(_switch, findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/usd');
    await finger.moveBy(const Offset(100, 0));
    await tester.pump();
    await finger.up();
    await _settle(tester);
    expect(_page, findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/home');
    expect(
        events,
        contains(predicate<(String, Map<String, Object>?)>((e) =>
            e.$1 == 'shell_tab_changed' &&
            e.$2!['method'] == 'swipe' &&
            e.$2!['to_tab'] == 'home')));
    await tester.dragFrom(const Offset(360, 500), const Offset(-300, 0));
    await _settle(tester);
    expect(router.routeInformationProvider.value.uri.path, '/usd');
    expect(tester.getRect(_page).left, closeTo(0, .01));
  });

  testWidgets('a cancelled swipe restores the same account', (tester) async {
    final events = _events();
    final router =
        await pumpTopSwitchShell(tester, location: '/usd', dollars: _account);
    await _settle(tester);
    final finger = await tester.startGesture(const Offset(70, 500));
    await finger.moveBy(const Offset(40, 0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await finger.moveBy(const Offset(20, 0));
    await tester.pump(const Duration(milliseconds: 500));
    await finger.up();
    await _settle(tester);
    expect(tester.getRect(_page).left, closeTo(0, .01));
    expect(router.routeInformationProvider.value.uri.path, '/usd');
    expect(events.map((e) => e.$1), isNot(contains('shell_tab_changed')));
  });

  testWidgets('Dollars and a market browser never draw overlapping navigation',
      (tester) async {
    final router = await pumpTopSwitchShell(tester, dollars: _account);
    await _settle(tester);
    router.go('/usd');
    await _settle(tester);
    expect(_switch, findsNothing);
    final container = ProviderScope.containerOf(tester.element(_page));
    container.read(investmentsTabProvider.notifier).state =
        InvestmentsTab.investing;
    await _settle(tester);
    expect(_place(tester), moreOrLessEquals(1));
    expect(_page, findsNothing);
    await tester.tap(find.text('Overview').first);
    await _settle(tester);
    expect(router.routeInformationProvider.value.uri.toString(),
        '/usd?tab=activity');
    expect(_switch, findsNothing);
    expect(_page, findsOneWidget);
    final answer = tester.widget<WalletTaskPanel>(find.byType(WalletTaskPanel));
    expect(answer.request.asset, WalletAsset.dollars);
    expect(answer.request.task, WalletTask.balance);
    expect(find.byType(WalletBalances), findsNothing);
  });

  for (final (size, locale, scale) in [
    (const Size(320, 568), null, 1.0),
    (const Size(320, 568), const Locale('ja'), 1.0),
    (const Size(320, 568), const Locale('de'), 1.3),
    (const Size(320, 568), null, 1.5),
    (const Size(320, 568), const Locale('de'), 1.5),
    (const Size(320, 568), const Locale('de'), 3.0),
    (const Size(375, 812), null, 1.3),
    (const Size(393, 852), null, 1.0),
    (const Size(393, 852), null, 1.5),
    (const Size(430, 932), null, 1.0),
    (const Size(430, 932), null, 1.5),
    (const Size(430, 932), const Locale('el'), 2.0),
  ]) {
    testWidgets('wallet dock replaces the switch at $size, $locale, ${scale}x',
        (tester) async {
      await pumpTopSwitchShell(tester,
          home: const Home(), size: size, locale: locale, textScale: scale);
      await _settle(tester);
      expect(tester.takeException(), isNull);
      expect(_switch, findsNothing);
      expect(find.byType(KuteTopNavBar), findsNothing);
      final l10n = tester.element(find.byType(WalletOverview)).l10n;
      for (final name in [l10n.home, l10n.scan, l10n.polyPillMore]) {
        final target = tester.getRect(find.byTooltip(name));
        expect(target.width, greaterThanOrEqualTo(44));
        expect(target.height, greaterThanOrEqualTo(44));
        expect(target.left, greaterThanOrEqualTo(0));
        expect(target.right, lessThanOrEqualTo(size.width));
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 7));
    });

    testWidgets('Market switch fits equally at $size, $locale, ${scale}x',
        (tester) async {
      await pumpTopSwitchShell(tester,
          size: size,
          locale: locale,
          textScale: scale,
          location: '/usd',
          overrides: _market);
      await _settle(tester);
      expect(tester.takeException(), isNull);
      final track = tester.getRect(_track);
      final button = tester.getRect(_more);
      expect(button.width, greaterThanOrEqualTo(44));
      expect(button.height, greaterThanOrEqualTo(44));
      expect(track.left, moreOrLessEquals(16.w, epsilon: 0.01));
      expect(track.right, moreOrLessEquals(button.left - 8.w, epsilon: 0.01));
      expect(
          button.center.dx, moreOrLessEquals(size.width - 39.w, epsilon: .01));
      // Equal halves, each the target of 44 pt at least.
      final halves = tester
          .renderObjectList<RenderBox>(find.descendant(
              of: _switch,
              matching: find.byWidgetPredicate((w) =>
                  w is Semantics && w.properties.role == SemanticsRole.tab)))
          .toList();
      expect(halves, hasLength(2));
      expect(halves[0].size.width, moreOrLessEquals(halves[1].size.width));
      expect(halves[0].size.width, moreOrLessEquals(track.width / 2));
      expect(halves[0].size.height, greaterThanOrEqualTo(44));
      // Each item's glyph and words whole inside its half, centred in it.
      final l10n = tester.element(_switch).l10n;
      for (final (i, label) in [l10n.home, l10n.usdAccountTab].indexed) {
        final half = halves[i].localToGlobal(Offset.zero) & halves[i].size;
        final text = find.descendant(of: _switch, matching: find.text(label));
        final row = find.ancestor(of: text, matching: find.byType(Row)).first;
        final words = tester.getRect(text);
        final item = tester.getRect(row);
        expect(half.left - 0.01, lessThanOrEqualTo(item.left));
        expect(item.right, lessThanOrEqualTo(half.right + 0.01));
        expect(item.right, greaterThanOrEqualTo(words.right - 0.01));
        expect(item.center.dx, moreOrLessEquals(half.center.dx, epsilon: 0.5));
        final glyph = tester.getRect(
            find.descendant(of: row, matching: find.byType(Icon)).first);
        expect(glyph.left, greaterThanOrEqualTo(half.left - 0.01));
      }
      expect(_place(tester), moreOrLessEquals(1));
    });
  }

  testWidgets('the words that fit keep their size', (tester) async {
    await pumpTopSwitchShell(tester, location: '/usd', overrides: _market);
    await _settle(tester);
    expect(tester.getRect(_home).width,
        moreOrLessEquals(tester.getSize(_home).width));
    expect(tester.getRect(_dollars).width,
        moreOrLessEquals(tester.getSize(_dollars).width));
  });

  testWidgets('market screen readers hear Home and Dollars and can go home',
      (tester) async {
    final handle = tester.ensureSemantics();
    try {
      final router = await pumpTopSwitchShell(tester,
          location: '/usd', overrides: _market);
      await _settle(tester);
      final home = tester.getSemantics(find.bySemanticsLabel('Home'));
      final dollars = tester.getSemantics(find.bySemanticsLabel('Dollars'));
      expect(home.getSemanticsData().role, SemanticsRole.tab);
      expect(dollars.getSemanticsData().role, SemanticsRole.tab);
      expect(home.parent!.getSemanticsData().role, SemanticsRole.tabBar);
      expect(
          home.getSemanticsData().flagsCollection.isSelected, Tristate.isFalse);
      expect(dollars.getSemanticsData().flagsCollection.isSelected,
          Tristate.isTrue);
      tester.semantics.tap(find.semantics.byLabel('Home'));
      await _settle(tester);
      expect(router.routeInformationProvider.value.uri.path, '/home');
      expect(_switch, findsNothing);
      expect(tester.takeException(), isNull);
    } finally {
      handle.dispose();
    }
  });

  testWidgets('Dollars opens More and its Wallets row opens account management',
      (tester) async {
    final events = _events();
    await pumpTopSwitchShell(tester, location: '/usd', dollars: _account);
    await _settle(tester);
    expect(find.byType(HubPlusGearGlyph), findsNothing);
    expect(find.byType(WalletMoreGlyph), findsOneWidget);
    expect(find.byTooltip('More'), findsOneWidget);
    await tester.tap(find.byTooltip('More'));
    await _settle(tester);
    expect(find.text('More'), findsOneWidget);
    expect(find.text('Financial hub'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('wallet-more-wallets')));
    await _settle(tester);
    expect(find.text('Wallets'), findsOneWidget);
    expect(find.text('Add account'), findsOneWidget);
    expect(find.text('Financial hub'), findsNothing);
    expect(
        events,
        contains(predicate<(String, Map<String, Object>?)>((e) =>
            e.$1 == 'wallet_actions_opened' &&
            e.$2!['source'] == 'wallet_more')));
  });

  testWidgets('Ledger keeps the original hub press and tracking',
      (tester) async {
    final events = _events();
    await pumpTopSwitchShell(tester,
        wallets: [kTopSwitchSpending, kTopSwitchLedger],
        shellWalletId: 'ledger');
    await _settle(tester);
    expect(find.bySemanticsLabel('Financial hub and settings'), findsOneWidget);
    final square = tester
        .widget<Container>(find.byKey(const ValueKey('financial-hub-square')));
    expect((square.decoration! as BoxDecoration).borderRadius,
        AppRadius.buttonBorder);
    final glyph = find.descendant(
        of: find.byType(HubPlusGearGlyph),
        matching: find.byType(AnimatedBuilder));
    final finger = await tester
        .startGesture(tester.getCenter(find.byType(HubPlusGearGlyph)));
    await tester.pump(const Duration(milliseconds: 120));
    final controller =
        tester.widget<AnimatedBuilder>(glyph).listenable as AnimationController;
    expect(controller.isAnimating, isTrue);
    await finger.up();
    await _settle(tester);
    expect(find.text('Financial hub'), findsOneWidget);
    expect(
        events,
        contains(predicate<(String, Map<String, Object>?)>((e) =>
            e.$1 == 'wallet_actions_opened' &&
            e.$2!['source'] == 'home_plus')));
  });

  testWidgets('on a narrow phone the More target stays 44', (tester) async {
    await pumpTopSwitchShell(tester,
        location: '/usd', size: const Size(320, 568), dollars: _account);
    await _settle(tester);
    await tester
        .tapAt(tester.getCenter(find.byTooltip('More')) + const Offset(-21, 0));
    await _settle(tester);
    expect(find.text('More'), findsOneWidget);
  });

  testWidgets('the bar slides away with scroll and comes back', (tester) async {
    final router =
        await pumpTopSwitchShell(tester, location: '/usd', overrides: _market);
    await _settle(tester);
    final container = ProviderScope.containerOf(tester.element(_switch));
    container.read(navBarHiddenProvider.notifier).state = true;
    await _settle(tester);
    expect(tester.getRect(_track).bottom, lessThanOrEqualTo(0));
    await tester.tapAt(const Offset(110, 5));
    await tester.pump();
    expect(router.routeInformationProvider.value.uri.path, '/usd');
    container.read(navBarHiddenProvider.notifier).state = false;
    await _settle(tester);
    expect(tester.getRect(_track).top, greaterThan(0));
  });

  testWidgets('a Ledger keeps its own strip up to the round button, no slot',
      (tester) async {
    await pumpTopSwitchShell(tester,
        wallets: [kTopSwitchSpending, kTopSwitchLedger],
        shellWalletId: 'ledger');
    await _settle(tester);
    expect(_switch, findsNothing);
    final strip = tester.getRect(find.byType(ServiceTabStrip));
    expect(strip.left, moreOrLessEquals(12.w));
    expect(find.byType(HubPlusGearGlyph), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with no pager the thumb springs to the active tab by itself',
      (tester) async {
    var dollarsActive = false;
    late StateSetter set;
    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(430, 932),
      builder: (_, __) => MaterialApp(
        theme: ThemeData(extensions: [AppColorsExtension.light()]),
        home: Scaffold(
          body: Center(
            child: StatefulBuilder(builder: (context, setState) {
              set = setState;
              return HomeTabSwitch(tabs: [
                ServiceTabData(
                    icon: Icons.currency_bitcoin_rounded,
                    label: 'Bitcoin',
                    active: !dollarsActive,
                    onTap: () {}),
                ServiceTabData(
                    icon: Icons.attach_money_rounded,
                    label: 'Dollars',
                    active: dollarsActive,
                    onTap: () {}),
              ]);
            }),
          ),
        ),
      ),
    ));
    expect(_place(tester), moreOrLessEquals(0));
    set(() => dollarsActive = true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    expect(_place(tester), inExclusiveRange(0.0, 1.0));
    await tester.pumpAndSettle();
    expect(_place(tester), moreOrLessEquals(1));
  });
}
