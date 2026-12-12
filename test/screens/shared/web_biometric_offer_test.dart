// The web's one-time "Open Kute with Face ID" sheet
// (web_biometric_offer.dart): when it is due (only with a passkey wallet's
// own passkey, never in the load that created it, never for 12 words
// alone), what it is called per browser, turning it on from the tap, and
// Later or a failed check keeping it away for 30 days.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/browser_signals.dart';
import 'package:kute/platform/plain_web_storage.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/web_biometric_offer.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

const _iphone = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148',
);
const _android = BrowserSignals(
  maxTouchPoints: 5,
  coarsePointer: true,
  noHover: true,
  userAgent: 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0 Mobile Safari/537.36',
);
const _mac = BrowserSignals(
  maxTouchPoints: 0,
  coarsePointer: false,
  noHover: false,
  userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
);
const _windows = BrowserSignals(
  maxTouchPoints: 0,
  coarsePointer: false,
  noHover: false,
  userAgent: 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0',
);

/// Settings whose biometrics switch stays in memory.
class _MemorySettings extends SettingsModel {
  _MemorySettings(super.state);

  @override
  Future<void> setBiometricsEnabled(bool enabled) async {
    state = state.copyWith(biometricsEnabled: enabled);
  }
}

Settings _settings() => Settings(
      currency: 'USD',
      language: 'en',
      btcFormat: 'sats',
      backup: false,
      biometricsEnabled: false,
      bitcoinElectrumNode: '',
      nodeType: 'Blockstream',
      reviewDone: false,
      wallets: [WalletConfig(id: 'spending', name: 'Spending')],
      activeWalletId: 'spending',
    );

void main() {
  late List<(String, Map<String, Object>?)> events;
  var now = DateTime(2026, 11, 30, 12);
  late ProviderContainer container;

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    PlainWebStorage.debugValues = {};
    WebBiometricOffer.debugReset();
    now = DateTime(2026, 11, 30, 12);
    WebBiometricOffer.debugNow = () => now;
    WebBiometricOffer.debugCanEnrol = true;
    debugBrowserSignals = _iphone;
    events = [];
    TrackingService.debugTrackObserver = (e, p) => events.add((e, p));
  });

  tearDown(() {
    WebBiometricOffer.debugReset();
    debugBrowserSignals = null;
    PlainWebStorage.debugValues = null;
    TrackingService.debugTrackObserver = null;
  });

  /// A page with one button that asks, as the app does once on the tabs.
  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    container = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => _MemorySettings(_settings())),
    ]);
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        builder: (_, __) => MaterialApp(
          theme: ThemeData(extensions: [AppColorsExtension.light()]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => WebBiometricOffer.showIfDue(context),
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

  Finder title() => find.byKey(const ValueKey('web-biometric-offer-title'));
  Finder body() => find.byKey(const ValueKey('web-biometric-offer-body'));
  Finder later() => find.byKey(const ValueKey('web-biometric-offer-later'));
  /// The scopes that declare a primary (the sheet's own frame declares a
  /// hidden one around them).
  List<KuteBarContext> primaries(WidgetTester tester) => [
        for (final s in tester
            .widgetList<KuteBarContextScope>(find.byType(KuteBarContextScope)))
          if (s.barContext.label.isNotEmpty) s.barContext
      ];
  KuteBarContext bar(WidgetTester tester) => primaries(tester).single;
  List<String> names() => [for (final e in events) e.$1];

  test('what the check is called in each browser', () {
    final l10n = l10nForLanguage('en');
    expect(WebBiometricOffer.methodName(l10n, _iphone), 'Face ID');
    expect(WebBiometricOffer.methodName(l10n, _mac), 'Touch ID');
    expect(WebBiometricOffer.methodName(l10n, _windows), 'Windows Hello');
    expect(WebBiometricOffer.methodName(l10n, _android), 'fingerprint');
  });

  test('due only on a browser that can enrol, and not while snoozed', () {
    expect(WebBiometricOffer.due, isTrue);
    WebBiometricOffer.debugCanEnrol = false;
    expect(WebBiometricOffer.due, isFalse);
    WebBiometricOffer.debugCanEnrol = true;
    PlainWebStorage.debugValues![WebBiometricOffer.storageKey] =
        now.subtract(const Duration(days: 29)).toIso8601String();
    expect(WebBiometricOffer.due, isFalse);
    PlainWebStorage.debugValues![WebBiometricOffer.storageKey] =
        now.subtract(const Duration(days: 31)).toIso8601String();
    expect(WebBiometricOffer.due, isTrue);
  });

  test('without the seam: never for a browser with no wallet passkey', () {
    // Off the web, as for a 12-word-only browser: no wallet passkey is
    // known here, so the offer (which would have to create one) is off.
    WebBiometricOffer.debugCanEnrol = null;
    expect(WebBiometricOffer.due, isFalse);
  });

  testWidgets('asks once per page load, in the browser\'s own words',
      (tester) async {
    WebBiometricOffer.debugEnrol = () async => true;
    await pump(tester);
    await ask(tester);
    expect(title(), findsOneWidget);
    expect(tester.widget<Text>(title()).data, 'Open Kute with Face ID');
    expect(
        tester.widget<Text>(body()).data,
        'Use the same Face ID as your wallet in place of your PIN. '
        'No new passkey is created.');
    expect(bar(tester).label, 'Use Face ID');
    expect(names(), ['biometric_offer_shown']);
    expect(events.single.$2, {'mode': 'wallet_passkey'});
    await tester.tap(later());
    await tester.pumpAndSettle();
    expect(title(), findsNothing);
    // Once since the page loaded, whatever the answer.
    PlainWebStorage.debugValues!.clear();
    await ask(tester);
    expect(title(), findsNothing);
  });

  testWidgets('Use turns biometric unlock on and closes, nothing snoozed',
      (tester) async {
    var enrolled = 0;
    WebBiometricOffer.debugEnrol = () async {
      enrolled++;
      return true;
    };
    await pump(tester);
    await ask(tester);
    expect(container.read(settingsProvider).biometricsEnabled, isFalse);
    bar(tester).onPrimary!();
    await tester.pumpAndSettle();
    expect(enrolled, 1);
    expect(container.read(settingsProvider).biometricsEnabled, isTrue);
    expect(title(), findsNothing);
    expect(PlainWebStorage.debugValues, isEmpty);
    expect(names(), ['biometric_offer_shown', 'biometrics_toggled']);
    expect(events.last.$2, {
      'enabled': true,
      'source': 'unlock_offer',
      'mode': 'wallet_passkey',
    });
  });

  testWidgets('a check that does not go through: said once, PIN stays, 30 days',
      (tester) async {
    WebBiometricOffer.debugEnrol = () async => false;
    await pump(tester);
    await ask(tester);
    bar(tester).onPrimary!();
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(body()).data,
        "Couldn't turn it on in this browser. Your PIN still opens Kute.");
    expect(primaries(tester), isEmpty);
    expect(container.read(settingsProvider).biometricsEnabled, isFalse);
    expect(PlainWebStorage.debugValues![WebBiometricOffer.storageKey],
        now.toIso8601String());
    expect(events.last.$1, 'biometric_offer_dismissed');
    expect(events.last.$2, {'reason': 'check_failed'});
    await tester.tap(later());
    await tester.pumpAndSettle();
    // One dismissal, not two.
    expect(names().where((n) => n == 'biometric_offer_dismissed').length, 1);
  });

  testWidgets('Later keeps it away for 30 days', (tester) async {
    await pump(tester);
    await ask(tester);
    await tester.tap(later());
    await tester.pumpAndSettle();
    expect(PlainWebStorage.debugValues![WebBiometricOffer.storageKey],
        now.toIso8601String());
    expect(events.last.$1, 'biometric_offer_dismissed');
    expect(events.last.$2, {'reason': 'later'});
    expect(container.read(settingsProvider).biometricsEnabled, isFalse);
  });
}
