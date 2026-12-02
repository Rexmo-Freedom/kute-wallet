// Who keeps the passkey, per platform and, on the web, per browser; and
// the passkey copy that names it (founder, 2 December 2026, on Chrome on a
// Mac: "kinda not true? isn't it stored in my mac?").

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/helpers/passkey_account_name.dart';
import 'package:kute/l10n/l10n.dart';

void main() {
  const macSafari =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 '
      '(KHTML, like Gecko) Version/18.0 Safari/605.1.15';
  const macChrome =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';
  const iphoneSafari =
      'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 '
      'Safari/604.1';
  const iphoneChrome =
      'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
      'AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/131.0 Mobile/15E148 '
      'Safari/604.1';
  const android =
      'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, '
      'like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';
  const winFirefox =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:132.0) Gecko/20100101 '
      'Firefox/132.0';
  const winEdge =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, '
      'like Gecko) Chrome/131.0.0.0 Safari/537.36 Edg/131.0.0.0';
  const macEdge =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36 Edg/131.0.0.0';
  const winChrome =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, '
      'like Gecko) Chrome/131.0.0.0 Safari/537.36';

  PasskeyKeeper web(String ua) => passkeyKeeper(web: true, userAgent: ua);

  test('the web follows the browser and its system', () {
    expect(web(macSafari), PasskeyKeeper.apple);
    expect(web(iphoneSafari), PasskeyKeeper.apple);
    expect(web(iphoneChrome), PasskeyKeeper.apple);
    expect(web(macChrome), PasskeyKeeper.google);
    expect(web(android), PasskeyKeeper.google);
    expect(web(winFirefox), PasskeyKeeper.other);
    expect(web(winEdge), PasskeyKeeper.other);
    // Edge on a Mac says "Safari/" too; it is not Safari.
    expect(web(macEdge), PasskeyKeeper.other);
  });

  test('the phones are as before', () {
    expect(passkeyKeeper(web: false, ios: true), PasskeyKeeper.apple);
    expect(passkeyKeeper(web: false, ios: false), PasskeyKeeper.google);
  });

  /// Runs [body] with a localized context in [locale].
  Future<void> withL10n(WidgetTester tester, Locale locale,
      void Function(BuildContext context) body) async {
    await tester.pumpWidget(MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        body(context);
        return const SizedBox();
      }),
    ));
  }

  group('the web\'s passkey copy names no account and no phone', () {
    testWidgets('the footer, in English', (tester) async {
      await withL10n(tester, const Locale('en'), (context) {
        final web = passkeyChoiceFooterText(context, web: true);
        expect(web,
            'Your login is saved as a passkey by your browser or password '
            'manager. Keep that passkey and you can always sign back in.');
        for (final word in ['Google', 'Apple', 'account', 'phone']) {
          expect(web, isNot(contains(word)), reason: word);
        }
        // The phones keep naming the account and a new phone.
        final phone = passkeyChoiceFooterText(context, web: false);
        expect(phone, contains('phone'));
        expect(phone, contains('account'));
      });
    });

    testWidgets('the footer, in every language: no account, no phone',
        (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await withL10n(tester, locale, (context) {
          final l10n = context.l10n;
          final web = passkeyChoiceFooterText(context, web: true);
          expect(web, l10n.passkeyChoiceFooterWeb);
          expect(web, isNot(contains(l10n.passkeyChoiceGoogleAccount)),
              reason: locale.languageCode);
          expect(web, isNot(contains(l10n.passkeyChoiceAppleAccount)),
              reason: locale.languageCode);
          expect(web, isNot(contains('Google')), reason: locale.languageCode);
          expect(web, isNot(contains('Apple')), reason: locale.languageCode);
        });
      }
    });

    testWidgets('the Portuguese footer', (tester) async {
      await withL10n(tester, const Locale('pt'), (context) {
        final web = passkeyChoiceFooterText(context, web: true);
        expect(web, isNot(contains('Google')));
        expect(web, isNot(contains('telemóvel')));
        expect(web, isNot(contains('conta')));
      });
    });

    testWidgets('the restore screen\'s passkey button and failure',
        (tester) async {
      await withL10n(tester, const Locale('en'), (context) {
        expect(restoreUsePasskeyText(context, web: true), 'Use your passkey');
        expect(restorePasskeyFailedText(context, web: true),
            "Kute couldn't restore this wallet with your passkey. Try again.");
        expect(restoreUsePasskeyText(context, web: false),
            anyOf('Use your Apple account', 'Use your Google account'));
      });
    });

    testWidgets('"Works with": only where the browser saves passkeys as the '
        'phone it runs on does', (tester) async {
      await withL10n(tester, const Locale('en'), (context) {
        String? line(String ua) =>
            passkeyWorksWith(context, web: true, userAgent: ua);
        expect(line(iphoneSafari), 'Works with Apple Passwords');
        expect(line(iphoneChrome), 'Works with Apple Passwords');
        expect(line(macSafari), 'Works with Apple Passwords');
        expect(line(android), 'Works with Google Password Manager');
        // A computer's Chrome, Edge or Firefox: could be anywhere.
        expect(line(macChrome), isNull);
        expect(line(winChrome), isNull);
        expect(line(macEdge), isNull);
        expect(line(winEdge), isNull);
        expect(line(winFirefox), isNull);
      });
    });
  });
}
