import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:hive_ce/hive.dart';
import 'package:kute/l10n/generated/app_localizations.dart';

export 'package:kute/l10n/generated/app_localizations.dart';

/// Every language the app ships a full translation for (one
/// lib/l10n/app_<code>.arb each), by its native name. The order is the
/// Settings picker's: alphabetical, Latin scripts first, then Greek,
/// Cyrillic and Japanese.
const languageNativeNames = <String, String>{
  'cs': 'Čeština',
  'da': 'Dansk',
  'de': 'Deutsch',
  'et': 'Eesti',
  'en': 'English',
  'es': 'Español',
  'fr': 'Français',
  'hr': 'Hrvatski',
  'it': 'Italiano',
  'lv': 'Latviešu',
  'lt': 'Lietuvių',
  'hu': 'Magyar',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'ro': 'Română',
  'sk': 'Slovenčina',
  'sl': 'Slovenščina',
  'fi': 'Suomi',
  'sv': 'Svenska',
  'el': 'Ελληνικά',
  'bg': 'Български',
  'ja': '日本語',
};

/// Convenience extension to access AppLocalizations from BuildContext.
///
/// Usage: `context.l10n.totalBalance`
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Localizations for code without a BuildContext, in the app language
/// ([languageCode] from settings). Unshipped languages fall back to English.
AppLocalizations l10nForLanguage(String languageCode) {
  final supported = AppLocalizations.supportedLocales
      .any((l) => l.languageCode == languageCode);
  return lookupAppLocalizations(Locale(supported ? languageCode : 'en'));
}

/// Localizations in the language the person picked in Settings, for code
/// with neither a BuildContext nor a ref: policy decisions, venue
/// availability answers and the typed errors services throw. Reads the
/// persisted setting (written before the settings state changes), so it
/// always matches the app's own locale; before settings exist it follows
/// the device like first boot does.
AppLocalizations appL10n() {
  String? stored;
  try {
    if (Hive.isBoxOpen('settings')) {
      stored = Hive.box('settings').get('language') as String?;
    }
  } catch (_) {/* device language */}
  return l10nForLanguage(
      stored ?? PlatformDispatcher.instance.locale.languageCode);
}

/// Short labels shared by the wallet overview and its action menus.
extension WalletActionLabels on AppLocalizations {
  (String, String) get _walletLabels => switch (localeName.split('_').first) {
        'bg' => ('Обмени', 'Добави пари'),
        'cs' => ('Směnit', 'Přidat peníze'),
        'da' => ('Veksl', 'Tilføj penge'),
        'de' => ('Tauschen', 'Geld einzahlen'),
        'el' => ('Μετατροπή', 'Προσθήκη χρημάτων'),
        'es' => ('Convertir', 'Añadir dinero'),
        'et' => ('Vaheta', 'Lisa raha'),
        'fi' => ('Vaihda', 'Lisää rahaa'),
        'fr' => ('Convertir', 'Ajouter de l’argent'),
        'hr' => ('Zamijeni', 'Dodaj novac'),
        'hu' => ('Átváltás', 'Pénz hozzáadása'),
        'it' => ('Converti', 'Aggiungi fondi'),
        'ja' => ('交換', '入金'),
        'lt' => ('Keisti', 'Pridėti pinigų'),
        'lv' => ('Mainīt', 'Pievienot naudu'),
        'nl' => ('Wisselen', 'Geld toevoegen'),
        'pl' => ('Wymień', 'Dodaj pieniądze'),
        'pt' => ('Converter', 'Adicionar dinheiro'),
        'ro' => ('Schimbă', 'Adaugă bani'),
        'sk' => ('Zameniť', 'Pridať peniaze'),
        'sl' => ('Zamenjaj', 'Dodaj denar'),
        'sv' => ('Växla', 'Sätt in pengar'),
        _ => ('Convert', 'Add money'),
      };
  String get walletConvert => _walletLabels.$1;
  String get walletAddMoney => _walletLabels.$2;
}
