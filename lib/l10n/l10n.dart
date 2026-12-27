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

/// Task labels double as localized keywords in the wallet action field.
extension WalletTaskLabels on AppLocalizations {
  ({
    String hint,
    String pay,
    String receive,
    String convert,
    String investments,
    String payment,
    String retry
  }) get walletTasks => switch (localeName.split('_').first) {
        'bg' => (
            hint: 'Искам да…',
            pay: 'Платя на някого',
            receive: 'Получу пари',
            convert: 'Обменя пари',
            investments: 'Видя инвестициите си',
            payment: 'Проверя плащане',
            retry: 'Опитайте друго действие'
          ),
        'cs' => (
            hint: 'Chci…',
            pay: 'Někomu zaplatit',
            receive: 'Přijmout peníze',
            convert: 'Směnit peníze',
            investments: 'Zobrazit své investice',
            payment: 'Zkontrolovat platbu',
            retry: 'Zkuste jinou akci'
          ),
        'da' => (
            hint: 'Jeg vil…',
            pay: 'Betale nogen',
            receive: 'Modtage penge',
            convert: 'Veksle penge',
            investments: 'Se mine investeringer',
            payment: 'Tjekke en betaling',
            retry: 'Prøv en anden handling'
          ),
        'de' => (
            hint: 'Ich möchte…',
            pay: 'Jemanden bezahlen',
            receive: 'Geld erhalten',
            convert: 'Geld umtauschen',
            investments: 'Meine Anlagen ansehen',
            payment: 'Eine Zahlung prüfen',
            retry: 'Versuche eine andere Aktion'
          ),
        'el' => (
            hint: 'Θέλω να…',
            pay: 'Πληρώσω κάποιον',
            receive: 'Λάβω χρήματα',
            convert: 'Μετατρέψω χρήματα',
            investments: 'Δω τις επενδύσεις μου',
            payment: 'Ελέγξω μια πληρωμή',
            retry: 'Δοκιμάστε άλλη ενέργεια'
          ),
        'es' => (
            hint: 'Quiero…',
            pay: 'Pagar a alguien',
            receive: 'Recibir dinero',
            convert: 'Convertir dinero',
            investments: 'Ver mis inversiones',
            payment: 'Consultar un pago',
            retry: 'Prueba otra acción'
          ),
        'et' => (
            hint: 'Soovin…',
            pay: 'Kellelegi maksta',
            receive: 'Raha saada',
            convert: 'Raha vahetada',
            investments: 'Oma investeeringuid vaadata',
            payment: 'Makset kontrollida',
            retry: 'Proovi muud toimingut'
          ),
        'fi' => (
            hint: 'Haluan…',
            pay: 'Maksaa jollekulle',
            receive: 'Vastaanottaa rahaa',
            convert: 'Vaihtaa rahaa',
            investments: 'Katsoa sijoituksiani',
            payment: 'Tarkistaa maksun',
            retry: 'Kokeile toista toimintoa'
          ),
        'fr' => (
            hint: 'Je veux…',
            pay: 'Payer quelqu’un',
            receive: 'Recevoir de l’argent',
            convert: 'Convertir de l’argent',
            investments: 'Voir mes investissements',
            payment: 'Vérifier un paiement',
            retry: 'Essayez une autre action'
          ),
        'hr' => (
            hint: 'Želim…',
            pay: 'Platiti nekome',
            receive: 'Primiti novac',
            convert: 'Zamijeniti novac',
            investments: 'Vidjeti svoja ulaganja',
            payment: 'Provjeriti plaćanje',
            retry: 'Pokušajte drugu radnju'
          ),
        'hu' => (
            hint: 'Szeretnék…',
            pay: 'Fizetni valakinek',
            receive: 'Pénzt fogadni',
            convert: 'Pénzt váltani',
            investments: 'Megnézni a befektetéseimet',
            payment: 'Ellenőrizni egy fizetést',
            retry: 'Próbáljon másik műveletet'
          ),
        'it' => (
            hint: 'Voglio…',
            pay: 'Pagare qualcuno',
            receive: 'Ricevere denaro',
            convert: 'Convertire denaro',
            investments: 'Vedere i miei investimenti',
            payment: 'Controllare un pagamento',
            retry: 'Prova un’altra azione'
          ),
        'ja' => (
            hint: '何をしますか？',
            pay: '支払う',
            receive: 'お金を受け取る',
            convert: '両替する',
            investments: '投資状況を見る',
            payment: '支払いを確認する',
            retry: '別の操作をお試しください'
          ),
        'lt' => (
            hint: 'Noriu…',
            pay: 'Kam nors sumokėti',
            receive: 'Gauti pinigų',
            convert: 'Išsikeisti pinigų',
            investments: 'Peržiūrėti savo investicijas',
            payment: 'Patikrinti mokėjimą',
            retry: 'Išbandykite kitą veiksmą'
          ),
        'lv' => (
            hint: 'Vēlos…',
            pay: 'Kādam samaksāt',
            receive: 'Saņemt naudu',
            convert: 'Mainīt naudu',
            investments: 'Skatīt savus ieguldījumus',
            payment: 'Pārbaudīt maksājumu',
            retry: 'Izmēģiniet citu darbību'
          ),
        'nl' => (
            hint: 'Ik wil…',
            pay: 'Iemand betalen',
            receive: 'Geld ontvangen',
            convert: 'Geld omwisselen',
            investments: 'Mijn beleggingen bekijken',
            payment: 'Een betaling controleren',
            retry: 'Probeer een andere actie'
          ),
        'pl' => (
            hint: 'Chcę…',
            pay: 'Zapłacić komuś',
            receive: 'Otrzymać pieniądze',
            convert: 'Wymienić pieniądze',
            investments: 'Zobaczyć swoje inwestycje',
            payment: 'Sprawdzić płatność',
            retry: 'Spróbuj innego działania'
          ),
        'pt' => (
            hint: 'Quero…',
            pay: 'Pagar a alguém',
            receive: 'Receber dinheiro',
            convert: 'Converter dinheiro',
            investments: 'Ver os meus investimentos',
            payment: 'Verificar um pagamento',
            retry: 'Tente outra ação'
          ),
        'ro' => (
            hint: 'Vreau să…',
            pay: 'Plătesc pe cineva',
            receive: 'Primesc bani',
            convert: 'Schimb bani',
            investments: 'Îmi văd investițiile',
            payment: 'Verific o plată',
            retry: 'Încearcă altă acțiune'
          ),
        'sk' => (
            hint: 'Chcem…',
            pay: 'Niekomu zaplatiť',
            receive: 'Prijať peniaze',
            convert: 'Zameniť peniaze',
            investments: 'Zobraziť svoje investície',
            payment: 'Skontrolovať platbu',
            retry: 'Skúste inú akciu'
          ),
        'sl' => (
            hint: 'Želim…',
            pay: 'Nekomu plačati',
            receive: 'Prejeti denar',
            convert: 'Zamenjati denar',
            investments: 'Ogledati si svoje naložbe',
            payment: 'Preveriti plačilo',
            retry: 'Poskusite drugo dejanje'
          ),
        'sv' => (
            hint: 'Jag vill…',
            pay: 'Betala någon',
            receive: 'Ta emot pengar',
            convert: 'Växla pengar',
            investments: 'Se mina investeringar',
            payment: 'Kontrollera en betalning',
            retry: 'Prova en annan åtgärd'
          ),
        _ => (
            hint: 'I want to…',
            pay: 'Pay someone',
            receive: 'Get paid',
            convert: 'Convert money',
            investments: 'See my investments',
            payment: 'Check a payment',
            retry: 'Try a different action'
          ),
      };
}
