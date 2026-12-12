// "Kute Money has moved" (web_moved_notice.dart): only on the old host
// with the switch on, only for a browser holding a wallet, the copy per
// wallet, Back up / open / Later, once per page load, passkeys only where
// the new address can offer them, and the other web sheets waiting.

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
import 'package:kute/screens/shared/web_moved_notice.dart';
import 'package:kute/screens/shared/web_storage_warning.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/services/web_address.dart';
import 'package:kute/theme/app_theme.dart';

const _iphone = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148',
);

WalletConfig _words(String id, {bool backedUp = false}) => WalletConfig(
    id: id, name: id, sparkEnabled: true, backedUp: backedUp);

final _passkey = WalletConfig(
    id: 'pk',
    name: 'pk',
    sparkEnabled: true,
    isPasskey: true,
    passkeyProvider: 'kute-2');

/// A wallet on the legacy kutewallet.com passkey home.
final _legacyPasskey = WalletConfig(
    id: 'pk1',
    name: 'pk1',
    sparkEnabled: true,
    isPasskey: true,
    passkeyProvider: 'kute-1');

void main() {
  late List<(String, Map<String, Object>?)> events;
  late List<String> backups;
  late List<Uri> opened;

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    PlainWebStorage.debugValues = {};
    WebMovedNotice.debugReset();
    WebStorageWarning.debugReset();
    WebBiometricOffer.debugReset();
    WebAddress.debugKuteMoneyIsHome = true;
    WebAddress.debugPageHost = 'app.kutewallet.com';
    WebMovedNotice.debugIsWeb = true;
    WebStorageWarning.debugIsWeb = true;
    WebMovedNotice.debugRelatedOrigins = () async => true;
    backups = [];
    opened = [];
    WebMovedNotice.debugOpenBackup = (_, id) => backups.add(id);
    WebMovedNotice.debugOpenAddress = (uri) async {
      opened.add(uri);
      return true;
    };
    debugBrowserSignals = _iphone;
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() {
    WebMovedNotice.debugReset();
    WebStorageWarning.debugReset();
    WebBiometricOffer.debugReset();
    WebAddress.debugReset();
    debugBrowserSignals = null;
    PlainWebStorage.debugValues = null;
    TrackingService.debugTrackObserver = null;
  });

  bool? shown;

  Future<void> pump(WidgetTester tester, List<WalletConfig> wallets) async {
    shown = null;
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp(
          theme: ThemeData(extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async => shown =
                    await WebMovedNotice.showIfDue(context, wallets,
                        active: wallets.isEmpty ? null : wallets.first),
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

  Finder title() => find.byKey(const ValueKey('web-moved-title'));
  Finder body() => find.byKey(const ValueKey('web-moved-body'));
  Finder later() => find.byKey(const ValueKey('web-moved-later'));
  KuteBarContext bar(WidgetTester tester) => [
        for (final s in tester
            .widgetList<KuteBarContextScope>(find.byType(KuteBarContextScope)))
          if (s.barContext.label.isNotEmpty) s.barContext
      ].single;

  test('only on the old host, with the switch on, on the web, with a wallet',
      () {
    final w = [_words('a')];
    expect(WebMovedNotice.mayBeDue(w), isTrue);
    expect(WebMovedNotice.mayBeDue(const []), isFalse);
    expect(
        WebMovedNotice.mayBeDue(
            [WalletConfig(id: 'w', name: 'W', isWatchOnly: true)]),
        isFalse);
    WebAddress.debugKuteMoneyIsHome = false; // as shipped
    expect(WebMovedNotice.mayBeDue(w), isFalse);
    WebAddress.debugKuteMoneyIsHome = true;
    WebAddress.debugPageHost = 'app.kutemoney.com';
    expect(WebMovedNotice.mayBeDue(w), isFalse);
    WebAddress.debugPageHost = 'app.kutewallet.com';
    WebMovedNotice.debugIsWeb = false;
    expect(WebMovedNotice.mayBeDue(w), isFalse);
  });

  test('the plan: any 12-word wallet first, the one to back up first', () {
    final plan = WebMovedNotice.planFor(
        [_passkey, _words('a', backedUp: true), _words('b'), _words('c')],
        active: _words('c'));
    expect(plan!.kind, MovedWalletKind.phrase);
    expect(plan.backedUp, isFalse);
    expect(plan.backupWalletId, 'c');
    final done = WebMovedNotice.planFor([_words('a', backedUp: true)])!;
    expect(done.backedUp, isTrue);
    expect(done.backupWalletId, isNull);
    expect(WebMovedNotice.planFor([_passkey])!.kind, MovedWalletKind.passkey);
  });

  testWidgets('12 words not backed up: write them down, Back up opens backup',
      (tester) async {
    await pump(tester, [_words('a')]);
    await ask(tester);
    expect(tester.takeException(), isNull);
    expect(tester.widget<Text>(title()).data, 'Kute Money has moved');
    expect(
        tester.widget<Text>(body()).data,
        'Kute Money is now at app.kutemoney.com. Write down your 12 words, '
        'then log in there with them.');
    expect(bar(tester).label, 'Back up');
    expect(events.first.$1, 'web_moved_notice_shown');
    expect(events.first.$2, {'wallet': 'phrase', 'backed_up': false});
    bar(tester).onPrimary!();
    await tester.pumpAndSettle();
    expect(title(), findsNothing);
    expect(backups, ['a']);
    expect(opened, isEmpty);
    expect(events.last.$1, 'web_moved_notice_action');
    expect(events.last.$2, {'action': 'backup'});
    expect(shown, isTrue);
    // Once per page load, and the other web sheets wait for the next.
    expect(WebMovedNotice.askedThisLoad, isTrue);
    expect(WebStorageWarning.kindFor(_words('a')), isNull);
    WebBiometricOffer.debugCanEnrol = true;
    expect(WebBiometricOffer.due, isFalse);
    await ask(tester);
    expect(title(), findsNothing);
    expect(shown, isFalse);
  });

  testWidgets('12 words backed up: the button opens the new address',
      (tester) async {
    await pump(tester, [_words('a', backedUp: true)]);
    await ask(tester);
    expect(bar(tester).label, 'Open app.kutemoney.com');
    expect(events.first.$2, {'wallet': 'phrase', 'backed_up': true});
    bar(tester).onPrimary!();
    await tester.pumpAndSettle();
    expect(opened, [Uri.parse('https://app.kutemoney.com/')]);
    expect(backups, isEmpty);
    expect(events.last.$2, {'action': 'open'});
  });

  testWidgets('a passkey wallet: log in there with the browser method',
      (tester) async {
    await pump(tester, [_passkey]);
    await ask(tester);
    expect(
        tester.widget<Text>(body()).data,
        'Kute Money is now at app.kutemoney.com. Log in there with Face ID.');
    expect(bar(tester).label, 'Open app.kutemoney.com');
    expect(events.first.$2, {'wallet': 'passkey'});
    await tester.tap(later());
    await tester.pumpAndSettle();
    expect(title(), findsNothing);
    expect(opened, isEmpty);
    expect(events.last.$2, {'action': 'later'});
  });

  testWidgets(
      'a kutewallet.com passkey wallet: not told to go (the new address '
      'does not restore it by itself)', (tester) async {
    for (final wallets in [
      [_legacyPasskey],
      [_legacyPasskey, _passkey],
    ]) {
      await pump(tester, wallets);
      await ask(tester);
      expect(title(), findsNothing);
      expect(shown, isFalse);
      expect(events, isEmpty);
      // The page load's other sheets may still be shown.
      expect(WebMovedNotice.askedThisLoad, isFalse);
    }
  });

  testWidgets(
      'a Kute Money passkey wallet needs no related origins at the new '
      'address', (tester) async {
    WebMovedNotice.debugRelatedOrigins = () async => false;
    await pump(tester, [_passkey]);
    await ask(tester);
    expect(title(), findsOneWidget);
    expect(shown, isNull); // still open
  });

  testWidgets('switch off (as shipped): nothing', (tester) async {
    WebAddress.debugKuteMoneyIsHome = false;
    await pump(tester, [_words('a')]);
    await ask(tester);
    expect(title(), findsNothing);
    expect(events, isEmpty);
  });

  testWidgets('every language has the copy, with the address in it',
      (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = await AppLocalizations.delegate.load(locale);
      final texts = [
        l10n.webMovedTitle,
        l10n.webMovedBodyPasskey('app.kutemoney.com', 'Face ID'),
        l10n.webMovedBodyPhrase('app.kutemoney.com'),
        l10n.webMovedOpen('app.kutemoney.com'),
      ];
      for (final t in texts) {
        expect(t.trim(), isNotEmpty, reason: '$locale');
        expect(t.contains('—'), isFalse, reason: '$locale: $t');
      }
      for (final t in texts.skip(1)) {
        expect(t, contains('app.kutemoney.com'), reason: '$locale');
      }
      expect(texts[1], contains('Face ID'), reason: '$locale');
      expect(texts[0], contains('Kute Money'), reason: '$locale');
    }
  });
}
