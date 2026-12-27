// The web's storage warning for a 12-word wallet on an Apple browser
// (web_storage_warning.dart): who sees it, which sheet, the browser's own
// steps, Back up / Got it / Later and their snoozes, once per page load,
// and the biometric offer waiting for the next load.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/browser_signals.dart';
import 'package:kute/platform/plain_web_storage.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/web_biometric_offer.dart';
import 'package:kute/screens/shared/web_storage_warning.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

const _iphone = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148',
);
const _iphoneChrome = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/131.0 Mobile/15E148',
);
const _iphoneInstalled = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  standalone: true,
  userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148',
);
const _ipadAsMac = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
);
const _macSafari = BrowserSignals(
  maxTouchPoints: 0,
  coarsePointer: false,
  noHover: false,
  userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
);
const _macChrome = BrowserSignals(
  maxTouchPoints: 0,
  coarsePointer: false,
  noHover: false,
  userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36',
);
const _android = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0 Mobile Safari/537.36',
);

WalletConfig _words({bool backedUp = false}) => WalletConfig(
    id: 'spending', name: 'Spending', sparkEnabled: true, backedUp: backedUp);

void expectEvent((String, Map<String, Object>?) event, String name,
    Map<String, Object> params) {
  expect(event.$1, name);
  expect(event.$2, params);
}

void main() {
  late List<(String, Map<String, Object>?)> events;
  var now = DateTime(2026, 12, 1, 12);
  late List<String> opened;

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    PlainWebStorage.debugValues = {};
    WebStorageWarning.debugReset();
    WebBiometricOffer.debugReset();
    now = DateTime(2026, 12, 1, 12);
    WebStorageWarning.debugNow = () => now;
    WebStorageWarning.debugIsWeb = true;
    opened = [];
    WebStorageWarning.debugOpenBackup = (_, id) => opened.add(id);
    debugBrowserSignals = _iphone;
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() {
    WebStorageWarning.debugReset();
    WebBiometricOffer.debugReset();
    debugBrowserSignals = null;
    PlainWebStorage.debugValues = null;
    TrackingService.debugTrackObserver = null;
  });

  /// A page with one button that asks, as the app does once on the tabs.
  Future<void> pump(WidgetTester tester, WalletConfig wallet,
      {bool dark = false}) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp(
          theme: ThemeData(extensions: [
            dark ? AppColorsExtension.dark() : AppColorsExtension.light()
          ]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => WebStorageWarning.showIfDue(context, wallet),
                child: const Text('ask'),
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pump();
  }

  Future<void> ask(WidgetTester tester) async {
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
  }

  Finder title() => find.byKey(const ValueKey('web-storage-warning-title'));
  Finder body() => find.byKey(const ValueKey('web-storage-warning-body'));
  Finder later() => find.byKey(const ValueKey('web-storage-warning-later'));
  KuteBarContext bar(WidgetTester tester) => [
        for (final s in tester
            .widgetList<KuteBarContextScope>(find.byType(KuteBarContextScope)))
          if (s.barContext.label.isNotEmpty) s.barContext
      ].single;

  test('the Apple browsers, and nothing else', () {
    expect(WebStorageWarning.applePlatform(_iphone), 'ios');
    expect(WebStorageWarning.applePlatform(_iphoneChrome), 'ios');
    expect(WebStorageWarning.applePlatform(_ipadAsMac), 'ipados');
    expect(WebStorageWarning.applePlatform(_macSafari), 'mac');
    expect(WebStorageWarning.applePlatform(_macChrome), isNull);
    expect(WebStorageWarning.applePlatform(_android), isNull);
    // Already the installed Home Screen app: exempt, nothing to say.
    expect(WebStorageWarning.applePlatform(_iphoneInstalled), isNull);
    expect(WebStorageWarning.applePlatform(null), isNull);
  });

  test('only a 12-word wallet, only on the web', () {
    expect(WebStorageWarning.kindFor(_words()), StorageWarningKind.backup);
    expect(WebStorageWarning.kindFor(_words(backedUp: true)),
        StorageWarningKind.homeScreen);
    expect(
        WebStorageWarning.kindFor(WalletConfig(
            id: 'p', name: 'P', sparkEnabled: true, isPasskey: true)),
        isNull);
    expect(
        WebStorageWarning.kindFor(WalletConfig(
            id: 'l', name: 'L', isHardware: true, walletType: 'ledger')),
        isNull);
    expect(
        WebStorageWarning.kindFor(
            WalletConfig(id: 'w', name: 'W', isWatchOnly: true)),
        isNull);
    expect(WebStorageWarning.kindFor(null), isNull);
    debugBrowserSignals = _android;
    expect(WebStorageWarning.kindFor(_words()), isNull);
    debugBrowserSignals = _iphone;
    WebStorageWarning.debugIsWeb = false;
    expect(WebStorageWarning.kindFor(_words()), isNull);
  });

  test('snoozes: 3 days for the words, 30 for the Home Screen, Got it ends it',
      () {
    PlainWebStorage.debugValues![WebStorageWarning.backupKey] =
        now.subtract(const Duration(days: 2)).toIso8601String();
    expect(WebStorageWarning.kindFor(_words()), isNull);
    PlainWebStorage.debugValues![WebStorageWarning.backupKey] =
        now.subtract(const Duration(days: 4)).toIso8601String();
    expect(WebStorageWarning.kindFor(_words()), StorageWarningKind.backup);

    final backed = _words(backedUp: true);
    PlainWebStorage.debugValues![WebStorageWarning.homeScreenKey] =
        now.subtract(const Duration(days: 29)).toIso8601String();
    expect(WebStorageWarning.kindFor(backed), isNull);
    PlainWebStorage.debugValues![WebStorageWarning.homeScreenKey] =
        now.subtract(const Duration(days: 31)).toIso8601String();
    expect(WebStorageWarning.kindFor(backed), StorageWarningKind.homeScreen);
    PlainWebStorage.debugValues![WebStorageWarning.homeScreenDoneKey] =
        now.toIso8601String();
    expect(WebStorageWarning.kindFor(backed), isNull);
  });

  for (final dark in [false, true]) {
    testWidgets(
        'words not backed up: the plain fact, Back up opens the backup '
        'flow, 3 days (${dark ? 'dark' : 'light'})', (tester) async {
      await pump(tester, _words(), dark: dark);
      await ask(tester);
      expect(tester.takeException(), isNull);
      expect(tester.widget<Text>(title()).data, 'Write down your 12 words');
      expect(
          tester.widget<Text>(body()).data,
          "This wallet lives in this browser. The browser can erase a "
          "site's data if you don't open it for 7 days. Your 12 words are "
          'the only way to get it back.');
      expect(bar(tester).label, 'Back up');
      expectEvent(events.first, 'storage_warning_shown',
          {'kind': 'backup', 'platform': 'ios'});
      bar(tester).onPrimary!();
      await tester.pumpAndSettle();
      expect(title(), findsNothing);
      expect(opened, ['spending']);
      expect(PlainWebStorage.debugValues![WebStorageWarning.backupKey],
          now.toIso8601String());
      expectEvent(events.last, 'storage_warning_action',
          {'kind': 'backup', 'action': 'backup'});
      // Once since the page loaded, and the biometric offer waits.
      expect(WebStorageWarning.askedThisLoad, isTrue);
      WebBiometricOffer.debugCanEnrol = true;
      expect(WebBiometricOffer.due, isFalse);
      PlainWebStorage.debugValues!.clear();
      await ask(tester);
      expect(title(), findsNothing);
    });
  }

  testWidgets('backed up on an iPhone: the Home Screen steps, Got it ends it',
      (tester) async {
    await pump(tester, _words(backedUp: true));
    await ask(tester);
    expect(tester.widget<Text>(title()).data, 'Add Kute to your Home Screen');
    final text = tester.widget<Text>(body()).data!;
    expect(
        text, contains('Open the Share menu, then choose Add to Home Screen'));
    expect(text, contains('starts empty: tap Log in and enter your 12 words'));
    expect(bar(tester).label, 'Got it');
    bar(tester).onPrimary!();
    await tester.pumpAndSettle();
    expect(title(), findsNothing);
    expect(opened, isEmpty);
    expect(PlainWebStorage.debugValues![WebStorageWarning.homeScreenDoneKey],
        isNotNull);
    expectEvent(events.last, 'storage_warning_action',
        {'kind': 'home_screen', 'action': 'got_it'});
  });

  testWidgets('backed up in Safari on a Mac: the Dock steps, Later 30 days',
      (tester) async {
    debugBrowserSignals = _macSafari;
    await pump(tester, _words(backedUp: true));
    await ask(tester);
    expect(tester.widget<Text>(title()).data, 'Add Kute to your Dock');
    expect(tester.widget<Text>(body()).data,
        contains('In Safari, choose File, then Add to Dock.'));
    expectEvent(events.first, 'storage_warning_shown',
        {'kind': 'home_screen', 'platform': 'mac'});
    await tester.tap(later());
    await tester.pumpAndSettle();
    expect(PlainWebStorage.debugValues![WebStorageWarning.homeScreenKey],
        now.toIso8601String());
    expect(PlainWebStorage.debugValues![WebStorageWarning.homeScreenDoneKey],
        isNull);
    expectEvent(events.last, 'storage_warning_action',
        {'kind': 'home_screen', 'action': 'later'});
    // One answer, not two.
    expect(events.where((e) => e.$1 == 'storage_warning_action').length, 1);
  });

  testWidgets('swiped away: the same as Later', (tester) async {
    debugBrowserSignals = _ipadAsMac;
    await pump(tester, _words());
    await ask(tester);
    expect(events.first.$2, {'kind': 'backup', 'platform': 'ipados'});
    await tester.tapAt(const Offset(215, 40));
    await tester.pumpAndSettle();
    expect(title(), findsNothing);
    expect(PlainWebStorage.debugValues![WebStorageWarning.backupKey],
        now.toIso8601String());
    expectEvent(events.last, 'storage_warning_action',
        {'kind': 'backup', 'action': 'swiped'});
  });

  testWidgets('a private window whose storage throws still shows it',
      (tester) async {
    // No debug map: the real store, which is absent off the web and
    // reads null; PlainWebStorage swallows any throw.
    PlainWebStorage.debugValues = null;
    await pump(tester, _words());
    await ask(tester);
    expect(title(), findsOneWidget);
    await tester.tap(later());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
