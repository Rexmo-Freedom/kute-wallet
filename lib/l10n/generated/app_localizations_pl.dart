// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Twoje $amount jest w Inwestowaniu. Formularz wrócił do zwykłego zlecenia 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Twoje $amount jest w Dolarach. Formularz wrócił do zwykłego zlecenia 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Twoje zlecenie z trybu Zaawansowane jest wciąż w drodze. Nowe zlecenie złożysz, gdy się zakończy.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Nie złożono żadnego zlecenia. Pieniądze są na Twoim saldzie inwestycyjnym.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'To zlecenie nie jest tylko do redukcji, więc nie można go przesunąć, dopóki Twoja pozycja tutaj korzysta z dźwigni lub wspólnego salda. Anuluj je i złóż zlecenie tylko do redukcji.';

  @override
  String get slipLiqDependsOnShared =>
      'Zależy od innych pozycji dzielących to saldo';

  @override
  String get slipLiqNoteTiers =>
      'Duże pozycje są likwidowane wcześniej (progi depozytu platformy).';

  @override
  String get hlExpoReductionNoBracket =>
      'Zlecenie zmniejszające tę pozycję jest wysyłane tylko do redukcji, więc nie może mieć take profit ani stop loss. Usuń je, aby je złożyć.';

  @override
  String get hlLeverageNotAvailable => 'Dźwignia nie jest teraz dostępna.';

  @override
  String get hlExpoAboveOffer =>
      'Ta pozycja korzysta z większej dźwigni, niż jest tu oferowana, więc możesz ją tylko zmniejszyć lub zamknąć.';

  @override
  String get hlExpoCloseFirst =>
      'Ta pozycja korzysta z dźwigni lub wspólnego salda. Zamknij ją przed otwarciem przeciwnej strony.';

  @override
  String get hlLeverageSettingGone =>
      'Pozycja lub zlecenia, dla których obliczono to zlecenie, już nie istnieją. Sprawdź zlecenie ponownie.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Twoja pozycja na tym rynku używa ustawienia $setting. Zwiększasz ją w trybie Zaawansowane.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Twoje otwarte zlecenia na tym rynku używają ustawienia $setting. Nowe zlecenia składasz tu w trybie Zaawansowane.';
  }

  @override
  String get slipLiqNotEstimated => 'Brak szacunku';

  @override
  String get hlExpoCrossPosition =>
      'Ta pozycja korzysta ze wspólnego salda, więc tutaj możesz ją tylko zmniejszyć lub zamknąć.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ten rynek pozwala na dźwignię do $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Wspólne saldo nie jest dostępne dla tego zlecenia.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Twoja pozycja na tym rynku używa ustawienia $setting. Zlecenie tutaj musi używać tego samego.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Twoje otwarte zlecenia na tym rynku używają ustawienia $setting. Zlecenie tutaj musi używać tego samego.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nie udało się sprawdzić dźwigni na tym rynku. Spróbuj ponownie za chwilę.';

  @override
  String get hlLeverageSettingChecking => 'Sprawdzanie dźwigni na tym rynku.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Przy $leverage× ruch o około $pct% w przeciwną stronę oznacza utratę całej kwoty.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Przy wspólnym saldzie strata na tej pozycji może zabrać resztę Twoich środków w Inwestycjach, nie tylko tę kwotę.';

  @override
  String get hlLeverageLockedPosition =>
      'Ustawione przez Twoją otwartą pozycję na tym rynku.';

  @override
  String get hlLeverageLockedOrders =>
      'Ustawione przez Twoje otwarte zlecenia na tym rynku.';

  @override
  String get hlExpoLeveragedPosition =>
      'Ta pozycja korzysta z dźwigni, więc tutaj możesz ją tylko zmniejszyć lub zamknąć.';

  @override
  String get webBiometricOfferBody =>
      'Następnym razem otwórz Kute bez wpisywania kodu PIN. Twój kod PIN nadal działa.';

  @override
  String get webBiometricOfferFailed =>
      'Nie udało się włączyć w tej przeglądarce. Twój kod PIN nadal otwiera Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Otwieraj Kute za pomocą $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Zamiast kodu PIN użyj tego samego $method co do portfela. Nowy klucz dostępu nie zostanie utworzony.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Zapisać klucz dostępu dla tej przeglądarki?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Po włączeniu w menedżerze haseł zostanie zapisany klucz dostępu dla tej przeglądarki. Otwiera on Kute tylko tutaj, a Twój kod PIN nadal działa.';

  @override
  String get hlExpoNothingToReduce =>
      'Nie ma tu pozycji, którą to zlecenie mogłoby zmniejszyć.';

  @override
  String get hlRejectNoAccount =>
      'Nie ma jeszcze środków do handlu. Dodaj środki przed złożeniem tego zlecenia.';

  @override
  String get hlExpoPositionUnknown =>
      'Nie udało się sprawdzić Twojej pozycji na tym rynku. Spróbuj ponownie za chwilę.';

  @override
  String get hlProtectStopBelowPrice =>
      'Ustaw stop loss poniżej bieżącej ceny, inaczej od razu zamknie pozycję.';

  @override
  String get hlProtectStopAbovePrice =>
      'Ustaw stop loss powyżej bieżącej ceny, inaczej od razu zamknie pozycję.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Ustaw take profit powyżej bieżącej ceny, inaczej od razu zamknie pozycję.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Ustaw take profit poniżej bieżącej ceny, inaczej od razu zamknie pozycję.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Ustaw cenę limitu na poziomie ceny aktywacji lub poniżej.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Ustaw cenę limitu na poziomie ceny aktywacji lub powyżej.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Ten stop jest za ceną likwidacji: pozycja zostałaby zlikwidowana, zanim się uruchomi.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ta cena jest za ceną rynkową: zlecenie wykona się od razu, z wyższą opłatą takera.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Zamknięcie całości anuluje też jej zlecenia stop i take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Anulowane zlecenia ochronne';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Wciąż otwarte zlecenia ochronne';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Nie udało się anulować jej zleceń stop i take profit. Anuluj je w Zleceniach, aby nie zamknęły nowej pozycji.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Nowy stop loss jest złożony, ale nie udało się anulować starego. Anuluj go w Zleceniach.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Ta pozycja ma już stop loss na $price. Przy zastąpieniu stary zostanie anulowany dopiero po złożeniu nowego.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Ta pozycja ma już stop lossy: $count. Przy zastąpieniu stare zostaną anulowane dopiero po złożeniu nowego.';
  }

  @override
  String get hlProtectReplaceStop => 'Zastąp';

  @override
  String get hlProtectAddStop => 'Dodaj kolejny';

  @override
  String get hlProtectCancelAllTitle => 'Anulować wszystkie zlecenia?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'To anuluje wszystkie otwarte zlecenia ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'To anuluje wszystkie otwarte zlecenia ($count), w tym chroniące pozycję: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Twoje zlecenia w Predictions też zostaną anulowane.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Zostało $left z $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Wykonano $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Twój ostatni trailing stop na tym rynku nie jest jeszcze potwierdzony. Sprawdź otwarte zlecenia. Drugie zlecenie nie zostało wysłane.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop na $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Anulować to zlecenie?';

  @override
  String get totalBalance => 'Saldo łączne';

  @override
  String get or => 'lub';

  @override
  String get recoverAccount => 'Odzyskaj konto';

  @override
  String get recoverPickWalletOne => 'Przywrócić ten portfel?';

  @override
  String get recoverPickWalletMany => 'Wybierz portfel do przywrócenia';

  @override
  String get setPin => 'Ustaw PIN';

  @override
  String get unlock => 'Odblokuj';

  @override
  String get exchange => 'Wymień';

  @override
  String get pay => 'Zapłać';

  @override
  String get home => 'Start';

  @override
  String get analytics => 'Analityka';

  @override
  String get currency => 'Waluta';

  @override
  String get language => 'Język';

  @override
  String get bitcoinUnit => 'Jednostka Bitcoin';

  @override
  String get deleteWallet => 'Usuń portfel';

  @override
  String get receiving => 'Odbieranie';

  @override
  String get sending => 'Wysyłanie';

  @override
  String get portuguese => 'Portugalski';

  @override
  String get english => 'Angielski';

  @override
  String get assets => 'Aktywa';

  @override
  String get comingSoon => 'Już wkrótce';

  @override
  String get swap => 'Zamień';

  @override
  String get receive => 'Odbierz';

  @override
  String get fastest => 'Najszybciej';

  @override
  String get paste => 'Wklej';

  @override
  String get flash => 'Latarka';

  @override
  String get sent => 'Wysłano';

  @override
  String get received => 'Odebrano';

  @override
  String get fee => 'Opłata';

  @override
  String get allTransactions => 'Wszystkie transakcje';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get cancel => 'Anuluj';

  @override
  String get yes => 'Tak';

  @override
  String get outgoing => 'Wychodzące';

  @override
  String get incoming => 'Przychodzące';

  @override
  String get multiple => 'Wiele';

  @override
  String get amount => 'Kwota';

  @override
  String get type => 'Typ';

  @override
  String get invoice => 'Faktura';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Uwierzytelnij się, aby otworzyć aplikację';

  @override
  String get invalidAddress => 'Nieprawidłowy adres';

  @override
  String get transactionSent => 'Transakcja wysłana';

  @override
  String get transactionReceived => 'Transakcja odebrana';

  @override
  String get unconfirmed => 'Niepotwierdzona';

  @override
  String get confirmed => 'Potwierdzona';

  @override
  String get unknown => 'Nieznane';

  @override
  String get burn => 'Spalenie';

  @override
  String get settings => 'Ustawienia';

  @override
  String get swaps => 'Zamiany';

  @override
  String get orderId => 'ID zlecenia';

  @override
  String get receivedAt => 'Odebrano';

  @override
  String get sendTransaction => 'Wyślij transakcję';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Potwierdzenia';

  @override
  String get needed => 'Wymagane';

  @override
  String get processing => 'Przetwarzanie';

  @override
  String get done => 'Gotowe';

  @override
  String get error => 'Błąd';

  @override
  String get details => 'Szczegóły';

  @override
  String get days => 'Dni';

  @override
  String get weeks => 'Tygodnie';

  @override
  String get amountIsTooSmall => 'Kwota jest za mała';

  @override
  String get deleted => 'Usunięto';

  @override
  String get delete => 'Usuń';

  @override
  String get claimed => 'Odebrano';

  @override
  String get claim => 'Odbierz';

  @override
  String get currentBalance => 'Bieżące saldo';

  @override
  String get addressCopiedToClipboard => 'Adres skopiowany do schowka';

  @override
  String get refund => 'Zwrot';

  @override
  String get custom => 'Własna';

  @override
  String get spending => 'Wydatki';

  @override
  String get income => 'Przychody';

  @override
  String get words => 'słów';

  @override
  String get word => 'Słowo';

  @override
  String get backupWallet => 'Kopia zapasowa portfela';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Nieprawidłowy wybór. Spróbuj ponownie.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' dzisiaj';

  @override
  String get skip => 'Pomiń';

  @override
  String get send => 'Wyślij';

  @override
  String get change => 'reszta';

  @override
  String get services => 'Usługi';

  @override
  String get wallets => 'Portfele';

  @override
  String get security => 'Bezpieczeństwo';

  @override
  String get logout => 'Wyloguj';

  @override
  String get networkFee => 'Opłata sieciowa';

  @override
  String get failed => 'Nieudane';

  @override
  String get retry => 'Ponów';

  @override
  String get createWallet => 'Utwórz portfel';

  @override
  String get dashboards => 'Panele';

  @override
  String get charts => 'Wykresy';

  @override
  String get history => 'historia';

  @override
  String get transactionDetails => 'Szczegóły transakcji';

  @override
  String get date => 'Data';

  @override
  String get pending => 'Oczekuje';

  @override
  String get origin => 'Źródło';

  @override
  String get name => 'Nazwa';

  @override
  String get completed => 'Zakończono';

  @override
  String get instant => 'Natychmiast';

  @override
  String get openSupportChat => 'Otwórz czat pomocy';

  @override
  String get paymentId => 'ID płatności';

  @override
  String get welcome => 'Witaj,';

  @override
  String get dailyLimit => 'Limit dzienny';

  @override
  String get recover => 'Odzyskaj';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Udostępnij';

  @override
  String get copy => 'Kopiuj';

  @override
  String get silver => 'Srebrny';

  @override
  String get gold => 'Złoty';

  @override
  String get registered => 'Zarejestrowano:';

  @override
  String get submit => 'Wyślij';

  @override
  String get affiliateCode => 'Kod partnera';

  @override
  String get close => 'Zamknij';

  @override
  String get insufficientFunds => 'Niewystarczające środki';

  @override
  String get waiting => 'Oczekiwanie';

  @override
  String get amounts => 'Kwoty';

  @override
  String get fees => 'Opłaty';

  @override
  String get awaitingPayment => 'Oczekiwanie na płatność';

  @override
  String get about => 'O ';

  @override
  String get paymentReceived => 'Płatność odebrana';

  @override
  String get totalFees => 'Łączne opłaty';

  @override
  String get confirmPin => 'Potwierdź PIN';

  @override
  String get pinsDoNotMatch => 'PIN-y się nie zgadzają';

  @override
  String get attemptsRemaining => 'pozostałe próby';

  @override
  String get support => 'Pomoc';

  @override
  String get price => 'Cena: ';

  @override
  String get register => 'Zarejestruj';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get payments => 'płatności';

  @override
  String get migrate => 'Migruj';

  @override
  String get invalidInput => 'Nieprawidłowe dane';

  @override
  String get warning => 'Ostrzeżenie';

  @override
  String get information => 'Informacje';

  @override
  String get fromAsset => 'Z aktywa';

  @override
  String get toAsset => 'Na aktywo';

  @override
  String get providerFee => 'Opłata dostawcy';

  @override
  String get networkFee2 => 'Opłata sieciowa';

  @override
  String get minAmount => 'Kwota min.';

  @override
  String get price2 => 'Cena';

  @override
  String get feeRate => 'Stawka opłaty';

  @override
  String get loading => 'Ładowanie...';

  @override
  String get buy => 'Kup';

  @override
  String get sell => 'Sprzedaj';

  @override
  String get deposit => 'Wpłać';

  @override
  String get serviceFee => 'Opłata za usługę';

  @override
  String get store => 'Sklep';

  @override
  String get paymentStatus => 'Status płatności';

  @override
  String get paid => 'Zapłacono';

  @override
  String get asset => 'Aktywo';

  @override
  String get recipient => 'Odbiorca';

  @override
  String get confirmation => 'Potwierdzenie';

  @override
  String get transactionId => 'ID transakcji';

  @override
  String get copied => 'Skopiowano';

  @override
  String get blocks => 'bloki';

  @override
  String get purchase => 'Zakup';

  @override
  String get purchaseBitcoin => 'Kup Bitcoin';

  @override
  String get next => 'Dalej';

  @override
  String get accounts => 'Konta';

  @override
  String get searchAction => 'Szukaj';

  @override
  String get all => 'WSZYSTKO';

  @override
  String get confirmTransaction => 'Potwierdź transakcję';

  @override
  String get syncing => 'Synchronizacja';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transakcje';

  @override
  String get optional => '(Opcjonalnie)';

  @override
  String get recipientAddress => 'Adres odbiorcy';

  @override
  String get variation => 'Zmiana';

  @override
  String get chatWithSupport => 'Czat z pomocą';

  @override
  String get id => 'ID';

  @override
  String get from => 'Od';

  @override
  String get to => 'Do';

  @override
  String get paymentMethod => 'Metoda płatności';

  @override
  String get provider => 'Dostawca';

  @override
  String get sync => 'Synchronizuj';

  @override
  String get min => 'Min.';

  @override
  String get max => 'Maks.';

  @override
  String get amountUseMaximum => 'Użyj maksimum';

  @override
  String get serviceFee2 => 'Opłata za usługę';

  @override
  String get backupCompleted => 'Kopia zapasowa gotowa';

  @override
  String get waitingForDeposit => 'Oczekiwanie na wpłatę';

  @override
  String get refundInProgress => 'Zwrot w toku';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Wygasa';

  @override
  String get coin => 'Moneta';

  @override
  String get network => 'Sieć';

  @override
  String get address => 'Adres';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Opłata sieciowa USD';

  @override
  String get save => 'Zapisz';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get expired => 'Wygasło';

  @override
  String get receiveAddress => 'Adres odbioru';

  @override
  String get mandatory => '(Wymagane)';

  @override
  String get refreshing => 'Odświeżanie';

  @override
  String get release => 'Puść';

  @override
  String get insufficientBalance => 'Niewystarczające saldo';

  @override
  String get welcomeBack => 'Witaj ponownie';

  @override
  String get forgotPin2 => 'Nie pamiętasz PIN-u?';

  @override
  String get biometricUnlock => 'Odblokowanie biometryczne';

  @override
  String get createAPin => 'Utwórz PIN';

  @override
  String get confirmYourPin => 'Potwierdź PIN';

  @override
  String get depositAddress => 'Adres wpłaty';

  @override
  String get rate => 'Kurs';

  @override
  String get marketData => 'Dane rynkowe';

  @override
  String get swapInitiated => 'Zamiana rozpoczęta';

  @override
  String get reverse => 'Odwróć';

  @override
  String get refunded => 'Zwrócono';

  @override
  String get comment => 'Komentarz';

  @override
  String get pleaseEnterAValidAmount => 'Wpisz prawidłową kwotę';

  @override
  String get usernameUpdatedSuccessfully => 'Nazwa użytkownika zaktualizowana!';

  @override
  String get editUsername => 'Edytuj nazwę użytkownika';

  @override
  String get editLightningAddress => 'Edytuj adres Lightning';

  @override
  String get pleaseEnterAUsername => 'Wpisz nazwę użytkownika.';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get usernameAlreadyExists => 'Ta nazwa użytkownika jest zajęta';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Wystąpił błąd. Spróbuj ponownie.';

  @override
  String get paymentPending => 'Płatność oczekuje';

  @override
  String get expires => 'Wygasa';

  @override
  String get description => 'Opis';

  @override
  String get onChainTxid => 'TXID on-chain';

  @override
  String get paymentHash => 'Hash płatności';

  @override
  String get sendTx => 'Wyślij TX';

  @override
  String get verifyBackup => 'Zweryfikuj kopię';

  @override
  String get slow => 'Wolno';

  @override
  String get fast => 'Szybko';

  @override
  String get edit => 'Edytuj';

  @override
  String get transactionIdCopied => 'ID transakcji skopiowane';

  @override
  String get quoting => 'Wycena';

  @override
  String get valuation => 'Wycena';

  @override
  String get allocation => 'Alokacja';

  @override
  String get checking => 'Sprawdzanie...';

  @override
  String get comingSoon2 => 'Już wkrótce';

  @override
  String get sendTo => 'Wyślij do';

  @override
  String get quoteExpired => 'Wycena wygasła';

  @override
  String get account => 'Konto';

  @override
  String get actionRequired => 'Wymagane działanie';

  @override
  String get activeWallet => 'Aktywny portfel';

  @override
  String get activity => 'Aktywność';

  @override
  String get addressCopied => 'Adres skopiowany';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Niezgodny adres! Adres na twoim Jade się nie zgadza.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Niezgodny adres! Adres na twoim Ledgerze się nie zgadza.';

  @override
  String get addressVerifiedOnJade => 'Adres zweryfikowany na Jade';

  @override
  String get addressVerifiedOnLedger => 'Adres zweryfikowany na Ledgerze';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Gdy urządzenie podpisze transakcję, zeskanuj wyświetlony podpisany kod QR.';

  @override
  String get appPin => 'PIN aplikacji';

  @override
  String get appearance => 'Wygląd';

  @override
  String get available => 'Dostępne';

  @override
  String get avg => 'Śr.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Wstecz';

  @override
  String get bitcoinAddress => 'Adres Bitcoin';

  @override
  String get bitcoinNetwork => 'Sieć Bitcoin';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning i Spark';

  @override
  String get blockHeight => 'Wysokość bloku';

  @override
  String get buys => 'Zakupy';

  @override
  String get changeUnlockCode => 'Zmień kod odblokowania';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Wybierz portfele, które mają trafić do raportu.';

  @override
  String get claimDeposit => 'Odbierz wpłatę';

  @override
  String get clear => 'Wyczyść';

  @override
  String get confirmClaim => 'Potwierdź odbiór';

  @override
  String get connectSign => 'Połącz i podpisz';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get createdAt => 'Utworzono';

  @override
  String get creatingWallet => 'Tworzenie portfela...';

  @override
  String get currentWallet => 'Bieżący portfel';

  @override
  String get darkMode => 'Tryb ciemny';

  @override
  String get deselectAll => 'Odznacz wszystko';

  @override
  String get destinationNetwork => 'Sieć docelowa';

  @override
  String get displayCurrency => 'Waluta wyświetlania';

  @override
  String get electrumNode => 'Serwer Bitcoin';

  @override
  String get encrypted => 'Zaszyfrowane';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Upewnij się, że węzeł działa. Nieprawidłowy węzeł może pokazywać błędne salda.';

  @override
  String get enterAmount => 'Wpisz kwotę.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Wpisz adres $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Wpisz PIN na urządzeniu Jade...';

  @override
  String get errorLoadingUtxos => 'Nie udało się wczytać monet';

  @override
  String get errorLoadingData => 'Błąd wczytywania danych';

  @override
  String get errorLoadingPriceData => 'Błąd wczytywania danych cenowych';

  @override
  String get export => 'Eksportuj';

  @override
  String get exportPeriod => 'Okres';

  @override
  String get exportPeriodAllTime => 'Cały okres';

  @override
  String get exportPeriodThisYear => 'Ten rok';

  @override
  String get exportPeriodLastYear => 'Zeszły rok';

  @override
  String get exportPeriodLast90Days => 'Ostatnie 90 dni';

  @override
  String get exportOrientationOnly =>
      'Ten raport służy wyłącznie do orientacji. Nie jest dokumentem podatkowym i może być niepełny lub niedokładny.';

  @override
  String get exportActivitySubtitle =>
      'Raport PDF lub arkusz CSV z aktywnością portfela, Inwestowania i Prognoz';

  @override
  String get exportTransactionsSheetTitle => 'Eksportuj transakcje';

  @override
  String get exported => 'Wyeksportowano';

  @override
  String get failedToGetAddress => 'Nie udało się pobrać adresu';

  @override
  String get failedToLoadUtxos => 'Nie udało się wczytać monet';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Szybciej znaczy drożej. Wolniej jest taniej, ale trwa dłużej.';

  @override
  String get feeRate2 => 'Stawka opłaty';

  @override
  String get hlMarketInvestCta => 'Inwestuj';

  @override
  String get financials => 'Finanse';

  @override
  String get createAccount => 'Utwórz konto';

  @override
  String get startTaglineLead => 'Zmiana zaczyna się od ';

  @override
  String get startTaglineAccent => 'ciebie.';

  @override
  String get goBack => 'Wróć';

  @override
  String get gotIt => 'Rozumiem';

  @override
  String get howItWorks2 => 'Jak to działa';

  @override
  String get importSignedFile => 'Importuj podpisany plik';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Zaimportuj podpisany plik z karty SD.';

  @override
  String get incorrectPin => 'Nieprawidłowy PIN';

  @override
  String get inputsOutputs => 'Wejścia / wyjścia';

  @override
  String get insufficientBalanceForFees => 'Niewystarczające saldo na opłaty';

  @override
  String get invalidAddressOrAmount => 'Nieprawidłowy adres lub kwota';

  @override
  String get liquidity => 'PŁYNNOŚĆ';

  @override
  String get lastUpdated => 'Ostatnia aktualizacja';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Ostatnia próba. Portfel zostanie wymazany.';

  @override
  String get lightMode => 'Tryb jasny';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Wczytaj plik na urządzeniu podpisującym i zatwierdź transakcję.';

  @override
  String get mustBe6Digits => 'Musi mieć 6 cyfr';

  @override
  String get netFlow => 'Przepływ netto';

  @override
  String get networkSpeed => 'Szybkość sieci';

  @override
  String get feeEstimateUnavailable =>
      'Szacunek opłaty niedostępny. Ponów lub ustaw własną opłatę.';

  @override
  String get feeRatesStale =>
      'Bieżące stawki opłat są teraz niedostępne. To ostatnie szacunki.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Zaawansowane';

  @override
  String customFeeActive(String rate) {
    return 'Własna opłata: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count monety',
      many: 'Wybrano $count monet',
      few: 'Wybrano $count monety',
      one: 'Wybrano 1 monetę',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Do wysłania';

  @override
  String get coinSelectionEstimatedFee => 'Szacowana opłata';

  @override
  String get coinSelectionEnough => 'Wystarczy na płatność i opłatę sieciową.';

  @override
  String get coinSelectionNotEnough => 'Jeszcze za mało. Wybierz więcej monet.';

  @override
  String get coinSelectionAutomaticHint =>
      'Wybór automatyczny dobiera monety za ciebie.';

  @override
  String get coinSelectionDrainHint =>
      'Każda wybrana moneta zostanie wysłana w całości.';

  @override
  String get noUtxosAvailable => 'Brak dostępnych monet';

  @override
  String get noActiveWalletFound => 'Nie znaleziono aktywnego portfela.';

  @override
  String get noPriceDataForThisRange => 'Brak danych cenowych dla tego zakresu';

  @override
  String get noResults => 'Brak wyników';

  @override
  String get noTransactionSelected => 'Nie wybrano transakcji';

  @override
  String get noTransactionsToExport => 'Brak transakcji do eksportu';

  @override
  String get noWalletSelected => 'Nie wybrano portfela';

  @override
  String get nodeId => 'ID węzła';

  @override
  String get notAvailable => 'Niedostępne';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Dozwolone są tylko małe litery, cyfry i \"._-\".';

  @override
  String get out => 'Wyjście';

  @override
  String get overview => 'Przegląd';

  @override
  String get pasteSignedTransactionHere => 'Wklej tu podpisaną transakcję...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Wklej poniżej podpisaną transakcję i wyślij.';

  @override
  String get pleaseEnterAWalletName => 'Wpisz nazwę portfela';

  @override
  String get pleaseEnterAnAddress => 'Wpisz adres.';

  @override
  String get pleaseSetUpYourPinFirst => 'Najpierw ustaw PIN';

  @override
  String get popular => 'Popularne';

  @override
  String get preferences => 'Preferencje';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Prywatne';

  @override
  String get receiveBitcoin => 'Odbierz Bitcoin';

  @override
  String get refunding => 'Zwracanie';

  @override
  String get refundingDeposit => 'Zwracanie wpłaty';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get renameWallet => 'Zmień nazwę portfela';

  @override
  String get requirements => 'Wymagania:';

  @override
  String get scan => 'Skanuj';

  @override
  String get scanSignedQr => 'Skanuj podpisany QR';

  @override
  String get seeAll => 'Zobacz wszystko';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get selectADateRange => 'Wybierz zakres dat.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Wybierz właściwe słowo dla każdej pozycji';

  @override
  String get sells => 'Sprzedaże';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Podpisana transakcja nie zgadza się z oryginałem. Ze względów bezpieczeństwa wysyłka przerwana.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Pokaż ten kod QR urządzeniu podpisującemu i pozwól mu zeskanować wszystkie klatki.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Podpisz transakcję zewnętrznym narzędziem lub urządzeniem.';

  @override
  String get sparkTransfer => 'Przelew Spark';

  @override
  String get split => 'Podziel';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Stuknij poniżej, aby połączyć. W razie potrzeby pojawi się prośba o otwarcie aplikacji Bitcoin.';

  @override
  String get technicalDetails => 'Szczegóły techniczne';

  @override
  String get timestamp => 'Znacznik czasu';

  @override
  String get total => 'Razem';

  @override
  String get totalFee => 'Łączna opłata';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Dostępne: $amount';
  }

  @override
  String get trackAddress => 'Śledź adres';

  @override
  String get trading => 'Inwestowanie';

  @override
  String get turnOnYourJadeAndEnableBluetooth => 'Włącz Jade i Bluetooth.';

  @override
  String get txId => 'ID Tx';

  @override
  String get unclaimedDeposit => 'Nieodebrana wpłata';

  @override
  String get verifyYourBackup => 'Zweryfikuj kopię zapasową';

  @override
  String get verifyOnJade => 'Zweryfikuj na Jade';

  @override
  String get verifyOnLedger => 'Zweryfikuj na Ledgerze';

  @override
  String get verifying => 'Weryfikacja...';

  @override
  String get viewInMempool => 'Zobacz w Mempool';

  @override
  String get viewOnSparkScan => 'Zobacz w Spark Scan';

  @override
  String get volume => 'Wolumen';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Portfel utworzony';

  @override
  String get walletName => 'Nazwa portfela';

  @override
  String get watchOnly => 'Tylko podgląd';

  @override
  String get withdraw => 'Wypłać';

  @override
  String get youReceive => 'Otrzymasz';

  @override
  String get youSend => 'Wysyłasz';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Prognozy';

  @override
  String get enterPinToContinue => 'Wpisz PIN, aby kontynuować';

  @override
  String get verifyYourIdentity => 'Potwierdź tożsamość';

  @override
  String get restoreSecretsTitle => 'Przywróć portfele na tym telefonie';

  @override
  String get restoreSecretsBody =>
      'Klucz portfela zostaje na starym telefonie dla twojego bezpieczeństwa, więc nie został przeniesiony z danymi. Przywróć każdy portfel, aby działać tutaj.';

  @override
  String get restoreNeedsRecovery => 'Wymaga odzyskania';

  @override
  String get restoreWalletRestored => 'Przywrócono';

  @override
  String get restoreEnterPhrase => 'Wpisz frazę odzyskiwania';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Te słowa pasują do portfela $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Te słowa należą do innego portfela. Sprawdź je i spróbuj ponownie.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName nie ma zapisanej kontroli. Te słowa przechowują $amount w sieci Bitcoin. Użyć ich dla tego portfela?';
  }

  @override
  String get restoreBalanceUnknown => 'nieznaną kwotę';

  @override
  String get restoreAddAsNewWallet => 'Dodaj jako nowy portfel';

  @override
  String get restoreUseLegacyCopy => 'Użyj zapisanej kopii odzyskiwania';

  @override
  String restoreUsePasskey(String account) {
    return 'Użyj: $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nie udało się przywrócić tego portfela za pomocą: $account. Spróbuj ponownie.';
  }

  @override
  String get restoreUsePhraseInstead => 'Użyj zamiast tego 12 słów';

  @override
  String get restoreStartFresh => 'Zacznij od nowa';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Wpisz $word, aby usunąć wszystkie portfele z tego telefonu.';
  }

  @override
  String get restoreStartFreshWord => 'USUŃ';

  @override
  String get restoreWalletsAction => 'Przywróć portfele';

  @override
  String get seedUnavailableBanner =>
      'Ten portfel trzeba przywrócić na tym telefonie.';

  @override
  String get seedUnavailableAction => 'Przywróć';

  @override
  String get storageUnavailableTitle =>
      'Kute nie ma teraz dostępu do bezpiecznego magazynu telefonu.';

  @override
  String get storageUnavailableBody =>
      'Twoje portfele są bezpieczne. Spróbuj ponownie za chwilę.';

  @override
  String get storageUnavailableRetry => 'Spróbuj ponownie';

  @override
  String get pinSheetLocked =>
      'Za dużo błędnych PIN-ów. Kute jest na razie zablokowane.';

  @override
  String get changePinBlocked =>
      'Kute nie może zmienić PIN-u, gdy jednego z portfeli nie da się odczytać. Spróbuj później.';

  @override
  String get backupDoneDeviceBound =>
      'Twoje 12 słów pozwala przywrócić ten portfel na nowym telefonie. Kopie zapasowe telefonu i przenoszenie danych nie obejmują klucza portfela.';

  @override
  String get walletsShowQr => 'Pokaż kod QR';

  @override
  String get seedHiddenWhileRecording =>
      'Fraza odzyskiwania jest ukryta podczas nagrywania ekranu.';

  @override
  String get seedScreenshotWarning =>
      'Zrobiono zrzut ekranu frazy odzyskiwania. Usuń go ze zdjęć, aby chronić portfel.';

  @override
  String lockedForTime(String time) {
    return 'Zablokowane na $time';
  }

  @override
  String get customFee => 'Własna opłata';

  @override
  String get setLabel => 'Ustaw';

  @override
  String get standard => 'Standardowa';

  @override
  String get sendRouteDetails => 'Szczegóły trasy';

  @override
  String get sendRouteDetailsSubtitle =>
      'Kto przesyła pieniądze i dokąd trafiają';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset w sieci $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'W jakiej sieci jest ten adres?';

  @override
  String get sendTapToChoose => 'Stuknij, aby wybrać';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ten portfel może wysyłać tylko Bitcoin.';

  @override
  String get sendWhereTo => 'Dokąd?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Opłata sieciowa: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Ten kod można opłacić tylko z portfela wydatków.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Ten adres jest w innej sieci. Wybierz ją w następnym kroku.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Niepodpisana transakcja skopiowana';

  @override
  String get hwApproveOnLedger => 'Zatwierdź na Ledgerze';

  @override
  String get hwApproveOnJade => 'Zatwierdź na Jade';

  @override
  String get hwOtherWaysToSign => 'Inne sposoby podpisu';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Zapisz plik niepodpisanej transakcji na karcie SD lub w pamięci urządzenia.';

  @override
  String get hwSaveUnsignedTransaction => 'Zapisz niepodpisaną transakcję';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Skopiuj niepodpisaną transakcję i wklej ją do narzędzia do podpisu.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopiuj niepodpisaną transakcję';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Rozmiar';

  @override
  String hwNerdBytes(String count) {
    return '$count B';
  }

  @override
  String get hwNerdFingerprint => 'Odcisk portfela';

  @override
  String get hwNerdUnsignedTransaction => 'Niepodpisana transakcja';

  @override
  String get qrHavingTroubleScanning => 'Problem ze skanowaniem?';

  @override
  String get qrCouldNotBuild =>
      'Nie udało się utworzyć kodu QR dla tej transakcji.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Ta transakcja jest za duża na jeden kod QR. Przełącz na Animowany, a urządzenie podpisujące samo zeskanuje wszystkie klatki ($count).';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Ta transakcja jest za duża na jeden kod QR. Użyj trybu Animowany.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Następnie zatwierdzisz ją na urządzeniu';

  @override
  String get sendPreparingTransaction => 'Przygotowywanie transakcji…';

  @override
  String get sendDetectedLightningPayment => 'Płatność Lightning';

  @override
  String get sendDetectedLightningAddress => 'Adres Lightning';

  @override
  String get sendVerifiedByBranta => 'Zweryfikowane przez Branta';

  @override
  String get sendBrantaTampered =>
      'Branta zgłasza, że ten adres został podmieniony. Sprawdź go z odbiorcą, zanim wyślesz.';

  @override
  String get sendDetectedBitcoinAddress => 'Adres Bitcoin';

  @override
  String get sendDetectedSpendingWalletAddress => 'Adres portfela wydatków';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adres typu Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Adres Solana';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet jest teraz widoczny wraz z innymi portfelami.';
  }

  @override
  String get sendCouldNotSend =>
      'Nie udało się wysłać. Nic nie opuściło portfela.';

  @override
  String get sendCouldNotComplete =>
      'Nie udało się dokończyć wysyłki. Sprawdź aktywność, zanim spróbujesz ponownie.';

  @override
  String get sendCouldNotEstimateFee =>
      'Nie udało się oszacować opłaty. Spróbuj ponownie.';

  @override
  String get sendCouldNotPrepare =>
      'Nie udało się przygotować płatności. Sprawdź kwotę i adres, a potem spróbuj ponownie.';

  @override
  String get scanCouldNotRead =>
      'Nie udało się odczytać kodu. Spróbuj ponownie.';

  @override
  String get scanSecretRefused =>
      'Ten kod wygląda na frazę odzyskiwania lub klucz prywatny, a nie adres. Zachowaj go w tajemnicy.';

  @override
  String get walletImportCouldNotImport =>
      'Nie udało się zaimportować portfela. Spróbuj ponownie.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Nie udało się odebrać wypłaty. Spróbuj ponownie.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Nie udało się odczytać pliku. Wybierz plik podpisanej transakcji i spróbuj ponownie.';

  @override
  String get hwCouldNotSignWithJade =>
      'Nie udało się podpisać na Jade. Sprawdź urządzenie i spróbuj ponownie.';

  @override
  String get jadeErrorWrongDevice =>
      'To nie jest Jade sparowany z tym portfelem. Nic nie zostało podpisane. Podłącz sparowany Jade albo sparuj ten, aktualizując główny odcisk portfela.';

  @override
  String get medium => 'Średnio';

  @override
  String get claimFeeWarning => 'Opłata przekracza połowę wartości wpłaty';

  @override
  String get claimFeeExceedsDeposit => 'Opłata przekracza wartość wpłaty';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Wzrost';

  @override
  String get downLabel => 'Spadek';

  @override
  String get backUpBannerTitle => 'Zrób kopię zapasową portfela';

  @override
  String get backUpBannerSubtitle => 'Na wypadek utraty telefonu';

  @override
  String get backUpBannerAction => 'Zrób kopię';

  @override
  String get cancelOrder => 'Anuluj zlecenie';

  @override
  String get requestRefund => 'Poproś o zwrot';

  @override
  String get unspent => 'NIEWYDANE';

  @override
  String get scanQrCode => 'Skanuj kod QR';

  @override
  String get importFile => 'Importuj plik';

  @override
  String get confirmImport => 'Potwierdź import';

  @override
  String get openBitcoinApp => 'Otwórz aplikację Bitcoin';

  @override
  String get addWallet => 'Dodaj konto';

  @override
  String get recoveryPhrase => 'Fraza odzyskiwania';

  @override
  String get qrError => 'Błąd QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metoda';

  @override
  String get payout => 'Wypłata';

  @override
  String get maxSlippage => 'Maks. poślizg';

  @override
  String get tapToRetry => 'Stuknij, aby ponowić';

  @override
  String get resolved => 'Rozstrzygnięte';

  @override
  String get bid => 'Kupno';

  @override
  String get ask => 'Sprzedaż';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Błąd: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Ledger jest połączony, ale aplikacja Bitcoin nie jest jeszcze otwarta.\\n\\nOtwórz aplikację Bitcoin na Ledgerze, a potem stuknij Ponów.';

  @override
  String get selectWalletType => 'Wybierz typ portfela';

  @override
  String get chooseDeviceForXpub =>
      'Wybierz urządzenie, które wygenerowało ten xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Połącz z $device przez Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Zeskanuj kod QR adresu Bitcoin';

  @override
  String get findBitcoinAddressToTrack =>
      'Znajdź adres Bitcoin, który chcesz śledzić.';

  @override
  String get tapToScanQrCode => 'Stuknij poniżej, aby zeskanować kod QR.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Wklej adres Bitcoin ze schowka';

  @override
  String get searchPredictions => 'Szukaj prognoz...';

  @override
  String get labelOptional => 'Etykieta (opcjonalnie)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Połącz Jade';

  @override
  String get connectLedger => 'Połącz Ledger';

  @override
  String get target => 'Cel';

  @override
  String get attention => 'Uwaga';

  @override
  String get sdCard => 'Karta SD';

  @override
  String get utxoDust => 'Pył';

  @override
  String get coinMapAgeTitle => 'Wiek';

  @override
  String get coinMapAgeDay => 'Poniżej dnia';

  @override
  String get coinMapAgeMonth => 'Poniżej miesiąca';

  @override
  String get coinMapAgeYear => 'Poniżej roku';

  @override
  String get coinMapAgeOlder => 'Ponad rok';

  @override
  String coinMapDustLegend(String sats) {
    return 'Pył poniżej $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Monety-pył';

  @override
  String get coinMapSmallCoins => 'Mniejsze monety';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count godz.';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count mies.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count r.';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nie zgadza się. Wpisz ponownie.';

  @override
  String get referrerFriendInvitedYou => 'Znajomy cię zaprosił';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Zaproś jeszcze $count znajomych, aby zarabiać $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Połącz urządzenie ponownie';

  @override
  String get restoreAddAddressAgainRow => 'Dodaj adres ponownie';

  @override
  String get restoreImportWalletAgainRow => 'Zaimportuj portfel ponownie';

  @override
  String removeWalletTitle(String name) {
    return 'Usunąć $name z tego telefonu?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Twój bitcoin zostaje na urządzeniu. Możesz go dodać ponownie w każdej chwili.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute przestanie pokazywać ten portfel. Nic nie zostanie wydane ani przeniesione.';

  @override
  String get removeWalletTrackedBody =>
      'Kute przestanie obserwować ten adres. Nic nie zostanie wydane ani przeniesione.';

  @override
  String get removeWalletHotBody =>
      'Odzyskasz go tylko za pomocą frazy odzyskiwania. Upewnij się, że masz ją zapisaną.';

  @override
  String get removeWalletPasskeyBody =>
      'Możesz go później dodać ponownie przez konto, za pomocą którego go utworzono.';

  @override
  String get removeWalletAction => 'Usuń';

  @override
  String get forgotPinTitle => 'Nie pamiętasz PIN-u?';

  @override
  String get forgotPinBody =>
      'Dodaj go ponownie kluczem dostępu lub 12 słowami.';

  @override
  String get forgotPinAction => 'Usuń i zacznij od nowa';

  @override
  String get walletTypeHardware => 'Portfel sprzętowy';

  @override
  String get walletTypeViewOnly => 'Tylko podgląd';

  @override
  String get walletTypeTracked => 'Śledzony adres';

  @override
  String get walletTypeBitcoin => 'Portfel Bitcoin';

  @override
  String get walletTypeKute => 'Portfel Kute';

  @override
  String get walletPublicKey => 'Klucz publiczny portfela';

  @override
  String get walletPublicKeyShowFull => 'Pokaż cały klucz';

  @override
  String get sparkRecoveryNote =>
      'Spark to szybka warstwa na Bitcoinie, na której Kute trzyma Twoje saldo. Kontrolujesz je tylko Ty. Zwykły portfel Bitcoin nie pokaże tego salda z tych słów. Aby je odzyskać, przywróć słowa w portfelu obsługującym Spark, na przykład Kute, Wallet of Satoshi lub Glow od Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nigdy nie udostępniaj tych słów. Każdy, kto je ma, może zabrać wszystko z tego portfela.';

  @override
  String get viewOnlyWalletTitle => 'Portfel tylko do podglądu';

  @override
  String get seedWordsViewOnlyNote =>
      'Ten portfel jest tylko do podglądu. Jego kluczy nie ma na tym telefonie, więc nie ma frazy odzyskiwania do pokazania.';

  @override
  String get exportCollectingActivity => 'Zbieranie aktywności';

  @override
  String get exportBuildingReport => 'Tworzenie raportu';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Informacje dla pomocy i opcje techniczne';

  @override
  String get settingsServerDefault => 'Domyślny';

  @override
  String get settingsServerCustom => 'Własny';

  @override
  String get settingsServerCustomSubtitle => 'Twój własny serwer';

  @override
  String get settingsMoreServers => 'Więcej serwerów';

  @override
  String get settingsServerAddress => 'Adres serwera';

  @override
  String get settingsServerAddressExample =>
      'Na przykład electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Wpisz adres serwera, np. electrum.example.com:50002, lub adres https.';

  @override
  String get importScanQrDescription => 'Zeskanuj kod QR z urządzenia';

  @override
  String get importFileDescription =>
      'Wczytaj plik wyeksportowany z urządzenia';

  @override
  String get importPasteDescription => 'Wklej tu klucz';

  @override
  String get importPasteHint => 'Wklej klucz publiczny z urządzenia';

  @override
  String get importKeyLooksGood => 'Wygląda dobrze';

  @override
  String get importCustomPath => 'Własna';

  @override
  String get importWhereIsQr => 'Gdzie znajdę kod QR?';

  @override
  String get scannerKeepInFrame => 'Trzymaj kod w ramce';

  @override
  String get trackAddressPasteHint => 'Wklej adres Bitcoin';

  @override
  String get trackAddressWatchOnlyNote =>
      'Możesz obserwować ten adres, ale nie możesz z niego wysyłać.';

  @override
  String get trackAddressHeroTitle => 'Obserwuj adres Bitcoin';

  @override
  String get trackAddressHeroSubtitle =>
      'Zobacz jego saldo i aktywność w Kute.';

  @override
  String get settingsBackupAndRecovery => 'Kopia i odzyskiwanie';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Zobacz frazę odzyskiwania';

  @override
  String get recoveryPhraseCopied =>
      'Fraza odzyskiwania skopiowana. Schowek zostanie wyczyszczony za 60 sekund.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Nie udało się pokazać frazy odzyskiwania dla $walletName. Spróbuj ponownie.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Nie udało się wczytać frazy odzyskiwania. Spróbuj ponownie.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Wpisz PIN, aby zobaczyć frazę odzyskiwania';

  @override
  String get recoveryPhraseInvalid =>
      'Te słowa nie tworzą prawidłowej frazy odzyskiwania. Sprawdź każde słowo i spróbuj ponownie.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Wpisz frazę odzyskiwania, aby przywrócić portfel.';

  @override
  String get recoveryPhraseSectionLabel => 'Fraza odzyskiwania';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Nie znaleziono Twojego portfela. Spróbuj ponownie lub zaloguj się za pomocą swoich 12 słów.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Nie udało się otworzyć tego portfela. Spróbuj ponownie lub zaloguj się za pomocą swoich 12 słów.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Nie znaleziono portfela. Zaloguj się za pomocą swoich 12 słów.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Odblokuj przez $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Skonfiguruj portfel';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute chroni twój portfel przez $method. Nie musisz niczego zapisywać.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Użyj: $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Twój login jest zapisany na koncie: $account. Zachowaj to konto, a zalogujesz się na nowym telefonie.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Konto Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'Konto Google';

  @override
  String get passkeyChoiceCancelled =>
      'Konfiguracja anulowana. Nic nie zostało utworzone.';

  @override
  String get passkeyBackupSyncing => 'Synchronizowanie kopii zapasowej…';

  @override
  String get passkeyFinishBackupTitle => 'Dokończ zapisywanie tego portfela';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Zapisuje nazwę, nigdy klucze prywatne';

  @override
  String get passkeyFinishBackupBody =>
      'Potwierdź kluczem dostępu, aby zapisać nazwę tego portfela i by nowy telefon go znalazł. Twoje klucze prywatne nigdy nie są udostępniane.';

  @override
  String get passkeyFinishBackupFailed =>
      'Nie udało się zapisać nazwy tego portfela. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get passkeyCreateNewTitle => 'Nie znaleziono klucza dostępu';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nic nie zostało utworzone. Utworzyć zamiast tego nowy klucz dostępu dla tego portfela za pomocą $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Utwórz nowy klucz dostępu';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Nie udało się skonfigurować: $method. Portfel utworzono ze słowami odzyskiwania.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'odcisk palca';

  @override
  String get biometricFaceUnlock => 'rozpoznawanie twarzy';

  @override
  String get confirmationAddressTracked => 'Adres dodany';

  @override
  String get errorCopyCreateWallet =>
      'Nie udało się utworzyć portfela. Spróbuj ponownie.';

  @override
  String get errorCopySetPin =>
      'Nie udało się zapisać PIN-u. Spróbuj ponownie.';

  @override
  String get errorCopyUnlock =>
      'Nie udało się odblokować Kute. Spróbuj ponownie.';

  @override
  String get errorCopyRecoverWallet =>
      'Nie udało się odzyskać portfela. Sprawdź słowa i spróbuj ponownie.';

  @override
  String get errorCopyImportWallet =>
      'Nie udało się dodać portfela. Spróbuj ponownie.';

  @override
  String get errorCopyTrackAddress =>
      'Nie udało się dodać adresu. Spróbuj ponownie.';

  @override
  String get errorCopyReadFile =>
      'Nie udało się odczytać pliku. Spróbuj ponownie.';

  @override
  String get errorCopyExport =>
      'Nie udało się utworzyć raportu. Spróbuj ponownie.';

  @override
  String get errorCopyChangePin =>
      'Nie udało się zmienić PIN-u. Spróbuj ponownie.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nie udało się zapisać portfela na tym telefonie. Nic nie zostało usunięte. Spróbuj ponownie.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Ta trasa jest chwilowo niedostępna. Spróbuj później.';

  @override
  String get pleaseSetUpPINFirst => 'Najpierw ustaw PIN';

  @override
  String connectingToDevice(String device) {
    return 'Łączenie z $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Nie udało się pobrać danych portfela.';

  @override
  String get enterPINOnJadeDevice => 'Wpisz PIN na urządzeniu Jade...';

  @override
  String get orderCancelled => 'Zlecenie anulowane';

  @override
  String get cannotSellTokenUnavailable => 'Nie można sprzedać: brak ID tokena';

  @override
  String soldShares(String shares, String outcome) {
    return 'Sprzedano udziały ($shares): $outcome';
  }

  @override
  String get loadingAccount => 'Wczytywanie konta...';

  @override
  String get outcomeNotAvailable =>
      'Ten wynik nie jest jeszcze dostępny do handlu.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Zlecenie złożone: udziały ($shares), $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Handel jest ograniczony w regionie, w którym wydaje się być twoje połączenie internetowe. Jeśli nie jesteś w tym miejscu, sprawdź ustawienia VPN.';

  @override
  String get ohlcOpen => 'Otwarcie: ';

  @override
  String get ohlcHigh => 'Maks.: ';

  @override
  String get ohlcLow => 'Min.: ';

  @override
  String get ohlcClose => 'Zamknięcie: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Opowiedz nam trochę o sobie';

  @override
  String get betaSurveySubtitle =>
      'To pomaga nam dopasować Kute do osób takich jak ty. Całkowicie opcjonalne.';

  @override
  String get betaSurveyGender => 'PŁEĆ';

  @override
  String get betaSurveyMale => 'Mężczyzna';

  @override
  String get betaSurveyFemale => 'Kobieta';

  @override
  String get betaSurveyAge => 'PRZEDZIAŁ WIEKU';

  @override
  String get betaSurveyContinue => 'Dalej';

  @override
  String get betaSurveySkip => 'Pomiń ten krok';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum to $amount na zamówienie.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimum to $amount na zamówienie.';
  }

  @override
  String get cashAppWaitingPayment => 'Oczekiwanie na twoją płatność';

  @override
  String get cashAppScanInvoice =>
      'Albo zeskanuj fakturę dowolnym portfelem Lightning.';

  @override
  String get cashAppCopyInvoice => 'Kopiuj fakturę';

  @override
  String get cashAppInvoiceCopied => 'Faktura skopiowana';

  @override
  String get cashAppWaitingForApp => 'Oczekiwanie na Cash App';

  @override
  String get cashAppOpenAgain => 'Otwórz Cash App ponownie';

  @override
  String get cashAppRefundNote =>
      'Jeśli już zapłacono, kwota zostanie zwrócona.';

  @override
  String get cashAppPaymentWindowEnded => 'Czas na płatność minął';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Czas na płatność minął. Sprawdzanie ostatecznego statusu.';

  @override
  String get cashAppCheckStatus => 'Sprawdź status';

  @override
  String get cashAppCreateNewPurchase => 'Utwórz nowy zakup';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Poprzedni zakup zostaje w Aktywności. Każda już wysłana płatność będzie nadal śledzona.';

  @override
  String get cashAppCancelPurchase => 'Anuluj zakup';

  @override
  String get cashAppCancelPurchaseTitle => 'Anulować ten zakup?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Faktura zostanie usunięta z Aktywności i nic więcej nie będzie z nią oczekiwane. Anuluj tylko, jeśli nie wysłano płatności w Cash App. Płatność już wysłana i tak dotrze.';

  @override
  String get cashAppKeepPurchase => 'Zachowaj';

  @override
  String get cashAppPurchaseCancelled => 'Zakup anulowany';

  @override
  String get cashAppInvoice => 'Faktura Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Kupiono Bitcoin';

  @override
  String get cashAppDollarsPurchased => 'Kupiono Dolary';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nie udało się pobrać adresu odbioru dla $name. Spróbuj ponownie.';
  }

  @override
  String get openCashApp => 'Otwórz Cash App';

  @override
  String get purchaseProcessing => 'Przetwarzanie zakupu...';

  @override
  String get purchaseFailed => 'Zakup nieudany';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get shareLink => 'Udostępnij';

  @override
  String get deletePayLink => 'Usuń';

  @override
  String get receiveInto => 'Odbierz na';

  @override
  String get receiveScanOrShareSubtitle =>
      'Zeskanuj lub udostępnij ten kod, aby otrzymać płatność.';

  @override
  String get receiveSyncingWalletCaption =>
      'Synchronizacja portfela. Adres pojawi się za chwilę.';

  @override
  String get receiveBeneficiary => 'Beneficjent';

  @override
  String get receiveFailedToGetRate => 'Nie udało się pobrać kursu';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Błąd sieci. Stuknij, aby ponowić.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Twoje konto Prognoz jest jeszcze konfigurowane. Spróbuj ponownie za chwilę.';

  @override
  String get receiveConnectionFailed => 'Połączenie nieudane.';

  @override
  String get receiveAuthenticationFailed => 'Uwierzytelnianie nieudane.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Nie udało się zweryfikować adresu na Jade.';

  @override
  String get receivePickANewHandle =>
      'Wybierz nową nazwę, której inni użyją, aby ci zapłacić.';

  @override
  String get receiveQrFormatUnified => 'Ujednolicony';

  @override
  String get receiveQrFormatBitcoinOnly => 'Tylko Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Tylko Lightning';

  @override
  String get receiveQrCodeLabel => 'Kod QR';

  @override
  String get receiveCopyAndPaste => 'Kopiuj i wklej';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Podpisywanie anulowane lub nieudane.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Sprawdź, czy te dane zgadzają się z tym, co pokazuje urządzenie.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Wysyłanie $amount $unit Bitcoin na adres $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Używasz QR PIN? Najpierw odblokuj tu Jade';

  @override
  String get receiveConnecting => 'Łączenie...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Przed potwierdzeniem sprawdź adres i kwotę na ekranie Jade.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Przed potwierdzeniem sprawdź adres i kwotę na ekranie Ledgera.';

  @override
  String get receiveWithdrawalNoBalance =>
      'To żądanie wypłaty nie ma dostępnego salda.';

  @override
  String get receiveLightningWithdrawal => 'Wypłata Lightning';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ten link do wypłaty został już użyty.';

  @override
  String get receiveWithdrawalLinkExpired => 'Ten link do wypłaty wygasł.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Brak połączenia z usługą wypłaty. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Na tym obrazie nie znaleziono kodu QR.';

  @override
  String get receiveCameraUnavailable => 'Aparat niedostępny';

  @override
  String get receiveProcessing => 'Przetwarzanie...';

  @override
  String get receiveGallery => 'Galeria';

  @override
  String get walletsSpendingAccountSection => 'Konto wydatków';

  @override
  String get walletsHardwareWalletsSection => 'Portfele sprzętowe';

  @override
  String get walletsWatchAnAddressSection => 'Obserwuj adres';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Połączenia z bankiem. Już wkrótce.';

  @override
  String get walletsExchange => 'Giełda';

  @override
  String get walletsExchangeImportComingSoon => 'Import z giełdy. Już wkrótce.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Już wkrótce.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Już wkrótce.';

  @override
  String get walletsSoon => 'Wkrótce';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nie udało się połączyć z $device.';
  }

  @override
  String get walletsConnectionFailed => 'Połączenie nieudane';

  @override
  String get walletsAuthenticationFailed => 'Uwierzytelnianie nieudane';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Odblokuj Jade i przejdź do Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Używasz QR PIN? Najpierw odblokuj tu Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Na ekranie Jade pojawi się kod QR. Stuknij poniżej, aby go zeskanować.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Na urządzeniu $device przejdź do Export Xpub i wyświetl kod QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Stuknij poniżej, aby zeskanować kod QR z urządzenia.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Włącz Jade i upewnij się, że Bluetooth jest włączony.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Stuknij poniżej, aby połączyć. Gdy Jade poprosi, wpisz PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Całkowicie zamknij Ledger Live na komputerze i telefonie.';

  @override
  String get walletsTurnOnUnlockLedger => 'Włącz i odblokuj Ledgera.';

  @override
  String get walletsAdvanced => 'Zaawansowane';

  @override
  String get walletsAddressType => 'Typ adresu';

  @override
  String get walletsAddressTypeHelper =>
      'Większość nowoczesnych portfeli używa Native SegWit. Zmień to tylko, jeśli urządzenie tak wskazuje.';

  @override
  String get walletsDerivationPath => 'Ścieżka derywacji';

  @override
  String get walletsUsingCustomPathWarning =>
      'Używasz własnej ścieżki. Upewnij się, że zgadza się z portfelem sprzętowym.';

  @override
  String get walletsConnect => 'Połącz';

  @override
  String get walletsImportXpubExplainer =>
      'Połącz urządzenie, aby zaimportować jego klucz publiczny. Kute może pokazywać salda i odbierać środki, a klucze zostają na urządzeniu.';

  @override
  String get walletsInvalidKeyHint =>
      'To jeszcze nie wygląda na prawidłowy klucz publiczny';

  @override
  String get walletsInvalidAddressHint =>
      'To jeszcze nie wygląda na prawidłowy adres Bitcoin';

  @override
  String get walletsOtherWaysToImport => 'Inne sposoby importu';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Włącz Jade i odblokuj go PIN-em.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Upewnij się, że Bluetooth jest włączony na obu urządzeniach.';

  @override
  String get walletsFixKeepJadeClose => 'Trzymaj Jade blisko telefonu.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Zamknij Ledger Live na komputerze i telefonie.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Odblokuj Ledgera i otwórz aplikację Bitcoin.';

  @override
  String get walletsTryAgain => 'Spróbuj ponownie';

  @override
  String get walletsSupportedModels => 'Obsługiwane modele';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Na urządzeniu $device wyeksportuj portfel do pliku (karta SD lub pamięć).';
  }

  @override
  String get walletsTapToImportFile =>
      'Stuknij poniżej, aby zaimportować plik.';

  @override
  String get walletsTrackedAddress => 'Śledzony adres';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Brak zapisanej frazy odzyskiwania dla tego portfela.';

  @override
  String get walletsNoAddressStored =>
      'Brak zapisanego adresu dla tego portfela.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Można bezpiecznie udostępnić. Każdy, kto to ma, zobaczy saldo i historię portfela, ale nie może wydawać środków.';

  @override
  String get walletsNoXpubStored => 'Brak zapisanego xpub dla tego portfela.';

  @override
  String get walletsXpubSafeToShare =>
      'Można bezpiecznie udostępnić aplikacjom tylko do podglądu. Nie daje dostępu do wydawania.';

  @override
  String get accountName => 'Nazwa konta';

  @override
  String get walletsCheckingYourDevice => 'Sprawdzanie urządzenia…';

  @override
  String get walletsNotAvailableOnDevice => 'Niedostępne na tym urządzeniu.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Brak frazy odzyskiwania do zarządzania.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Zamiast tego zapiszesz 12-wyrazową frazę odzyskiwania.';

  @override
  String get walletsShown12WordsWarning =>
      'Zobaczysz 12-wyrazową frazę odzyskiwania. Każdy, kto ją ma, uzyska dostęp do portfela. Zapisz ją w bezpiecznym miejscu.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Udostępnij swój kod i zarabiaj do $rate tego, co Kute zarabia na zaproszonych znajomych.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Udostępnij swój kod i zarabiaj część tego, co Kute zarabia na zaproszonych znajomych.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Korzystam z Kute. Dołącz przez mój link i zyskaj $discount zniżki na opłaty Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Korzystam z Kute. Dołącz przez mój link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Korzystam z Kute. Dołącz z moim kodem $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Korzystam z Kute. Dołącz z moim kodem $code i zyskaj $discount zniżki na opłaty Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Potwierdź zaproszenie znajomego, aby zyskać $discount zniżki na opłaty Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Potwierdź zaproszenie znajomego.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Jeśli zaprosił cię znajomy, wpisz jego kod, aby zyskać $discount zniżki na opłaty Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Jeśli zaprosił cię znajomy, wpisz jego kod.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Zapraszaj znajomych i zarabiaj część tego, co Kute na nich zarabia.';

  @override
  String get accountCouldntLoadEarnData =>
      'Nie udało się wczytać danych Zarabiaj';

  @override
  String get accountTryAgain => 'Spróbuj ponownie';

  @override
  String get accountCopyLink => 'Kopiuj link';

  @override
  String get accountLinkCopied => 'Link skopiowany';

  @override
  String get accountCodeCopied => 'Kod skopiowany';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Korzystam z Kute. Dołącz przez mój link i zyskaj $discount zniżki na opłaty Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Korzystam z Kute. Dołącz z moim kodem $code i zyskaj $discount zniżki na opłaty Kute.';
  }

  @override
  String get accountPendingPayout => 'Oczekująca wypłata';

  @override
  String get accountPaidToDate => 'Wypłacono dotąd';

  @override
  String get accountEarnings => 'Zarobki';

  @override
  String get accountNotEnoughDataYet => 'Za mało danych';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate przy $count znajomych';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Znajomi mają $discount zniżki na opłaty Kute, dopóki są z tobą.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Zarabiaj $rate opłat swoich znajomych';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Oni mają $discount zniżki na opłaty Kute';
  }

  @override
  String get referralShareInvite => 'Udostępnij zaproszenie';

  @override
  String get referralFriendsJoined => 'Dołączeni znajomi';

  @override
  String get referralYourRate => 'Twoja stawka';

  @override
  String get referralTopRate => 'Masz najwyższą stawkę';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count znajomych',
      many: '$count znajomych',
      few: '$count znajomych',
      one: '1 znajomy',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Udostępnij swój link';

  @override
  String get referralStepShareLine => 'Wyślij znajomym swój link lub kod.';

  @override
  String get referralStepJoin => 'Dołączają i handlują';

  @override
  String referralStepEarn(String rate) {
    return 'Zarabiasz $rate ich opłat';
  }

  @override
  String get accountPayments => 'Płatności';

  @override
  String get accountYourFriends => 'Twoi znajomi';

  @override
  String accountUserNumber(int number) {
    return 'Użytkownik #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Masz kod od znajomego?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Wpisz go, aby docenić znajomego i zyskać $discount zniżki na opłaty Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Wpisz go, aby docenić znajomego.';

  @override
  String get accountCodeHint => 'KOD';

  @override
  String get accountApplyCode => 'Użyj kodu';

  @override
  String accountCodeApplied(String discount) {
    return 'Kod zastosowany. Masz teraz $discount zniżki na opłaty Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kod zastosowany.';

  @override
  String get accountCodeDoesntExist => 'Taki kod nie istnieje.';

  @override
  String get accountFriendCodeAlreadySet => 'Masz już ustawiony kod znajomego.';

  @override
  String get accountCodeEntryClosed => 'Kod można wpisać tylko w ciągu 7 dni.';

  @override
  String get accountCantUseOwnCode => 'Nie możesz użyć własnego kodu.';

  @override
  String get accountSomethingWentWrong =>
      'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get accountFollowSystemTheme => 'Motyw systemowy';

  @override
  String get accountThemeMatchesDevice => 'Motyw zgodny z urządzeniem';

  @override
  String get accountPreparingExport => 'Przygotowywanie eksportu...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Wczytywanie $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Portfel $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Brak połączenia z $input. Sprawdź host i port albo wybierz serwer z listy.';
  }

  @override
  String get accountWallet => 'Portfel';

  @override
  String get accountHardwareWallets => 'Portfele sprzętowe';

  @override
  String get accountWatchOnly => 'Tylko podgląd';

  @override
  String get accountOpenPositions => 'Otwarte pozycje';

  @override
  String get accountSpendableBalance => 'Saldo do wydania';

  @override
  String get betCouldNotLoadTopic =>
      'Nie udało się wczytać tematu. Przeciągnij, aby ponowić.';

  @override
  String get betNoOpenMarketsInTopic =>
      'W tym temacie nie ma teraz otwartych rynków.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum to $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Cena limitu';

  @override
  String betMarketPrice(String price) {
    return 'Rynek $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Może zostać zrealizowane od razu po twojej cenie lub lepszej. Niezrealizowane udziały zostają w Otwartych zleceniach do realizacji lub anulowania.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Złóż limit $amount po $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Prognozuj $side za $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Prognozuj za $amount';
  }

  @override
  String get betPredictionPlaced => 'Prognoza złożona';

  @override
  String get betCouldNotPlacePrediction => 'Nie udało się złożyć prognozy';

  @override
  String get betFundsSafeRetryOrClose =>
      'Twoje środki są bezpieczne. Ponów lub zamknij. Nic nie utknęło.';

  @override
  String get betPlacingOrder => 'Składanie zlecenia';

  @override
  String get betSendingBitcoin => 'Wysyłanie bitcoina';

  @override
  String get betContactingPolymarket => 'Łączenie z Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Przełącz na portfel wydatków';

  @override
  String get betAddSpendingWallet => 'Dodaj portfel wydatków';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Prognozy są składane z portfela wydatków. Bieżące konto służy tylko do podpisywania i nie może składać zleceń.';

  @override
  String get betNeedSpendingWallet =>
      'Do składania prognoz potrzebujesz portfela wydatków. Konta sprzętowe, tylko do podglądu i śledzone nie mogą podpisywać zleceń.';

  @override
  String get betSwitchWallet => 'Zmień portfel';

  @override
  String get betCreateSpendingWallet => 'Utwórz portfel wydatków';

  @override
  String betYesPrice(String price) {
    return 'Tak $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nie $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Składanie zlecenia...';

  @override
  String get betCurrentValue => 'Bieżąca wartość';

  @override
  String betPercentChance(String percent) {
    return 'Szansa $percent%';
  }

  @override
  String get betShares => 'Udziały';

  @override
  String get betInvested => 'Zainwestowano';

  @override
  String betEndsDate(String date) {
    return 'Koniec $date';
  }

  @override
  String get betNoHistoryYet => 'Brak historii';

  @override
  String get betClosingConditions => 'Warunki zamknięcia';

  @override
  String get betMarketCategory => 'Rynek';

  @override
  String get betLiveUpper => 'NA ŻYWO';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Koniec za';

  @override
  String get betYesChance => 'Szansa na Tak';

  @override
  String get betAwaitingLiquidity => 'Jeszcze nie otwarty';

  @override
  String get betNoPricesYet => 'Brak cen';

  @override
  String get betTapMarketToPredict => 'Stuknij rynek, aby prognozować';

  @override
  String get betMarketsSuffix => 'rynki';

  @override
  String get betNo => 'Nie';

  @override
  String get betDraw => 'Remis';

  @override
  String get bet24hVolume => 'Wolumen 24h';

  @override
  String get betTotalVolume => 'Łączny wolumen';

  @override
  String get betLiquidity => 'Płynność';

  @override
  String get betMarketInfo => 'O rynku';

  @override
  String get betLivestream => 'Transmisja na żywo';

  @override
  String get betAbout => 'Informacje';

  @override
  String get betResolution => 'Rozstrzygnięcie';

  @override
  String get betMarketCreated => 'Rynek utworzony';

  @override
  String get betTradingIsOpen => 'Handel otwarty';

  @override
  String get betTradingActive => 'Handel aktywny';

  @override
  String get betBuyAndSellShares => 'Kupuj i sprzedawaj udziały';

  @override
  String get betMarketCloses => 'Zamknięcie rynku';

  @override
  String get betDateTbd => 'Data do ustalenia';

  @override
  String get betWinnersPaid => 'Zwycięzcy dostają 1,00 \$ za udział';

  @override
  String get betGroupMoneyline => 'Zwycięzca';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Powyżej/poniżej';

  @override
  String get betGroupProps => 'Inne prognozy';

  @override
  String get betGroupOther => 'Inne';

  @override
  String betLimitSellPlaced(String price) {
    return 'Zlecenie sprzedaży z limitem złożone po $price. Niezrealizowane udziały śledź w Otwartych zleceniach.';
  }

  @override
  String get betPositionSold => 'Pozycja sprzedana';

  @override
  String get betCouldNotSell => 'Nie udało się sprzedać';

  @override
  String get betSharesSafeRetryOrClose =>
      'Twoje udziały są bezpieczne. Ponów lub zamknij. Nic nie utknęło.';

  @override
  String get betSellAt => 'Sprzedaj po';

  @override
  String betSharesCount(String count) {
    return 'Udziały: $count';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Śr. $avg  ·  Teraz $now';
  }

  @override
  String get betSellingEllipsis => 'Sprzedawanie...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Sprzedaj po $price · limit';
  }

  @override
  String get betPlaceLimit => 'Ustaw cenę limitu';

  @override
  String get sellNow => 'Sprzedaj teraz';

  @override
  String get betPositionCleared => 'Pozycja wyczyszczona';

  @override
  String get predictDustSellError =>
      'Nikt już nie kupuje tego wyniku. Jego cena wynosi praktycznie 0 \$, więc tych udziałów nie da się sprzedać. Po rozstrzygnięciu rynku możesz wyczyścić pozycję.';

  @override
  String get betAlreadyClaimedRefreshing => 'Już odebrano. Odświeżanie…';

  @override
  String get betClaimNothingHeld =>
      'Już sprzedano lub odebrano. Z tej prognozy nie ma już nic do odebrania.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket wciąż zapisuje ten wynik. Twoje $amount będzie do odebrania za kilka minut.';
  }

  @override
  String get betNoPayout => 'Brak wypłaty';

  @override
  String betClaimAmount(String amount) {
    return 'Odbierz $amount';
  }

  @override
  String get betClearPosition => 'Wyczyść pozycję';

  @override
  String get betOpenOrders => 'Otwarte zlecenia';

  @override
  String get betLoadingEllipsis => 'Ładowanie…';

  @override
  String get betNoRestingOrders =>
      'Brak oczekujących zleceń.\nTwoje zlecenia z limitem pojawią się tutaj.';

  @override
  String get betCouldNotCancel => 'Nie udało się anulować. Spróbuj ponownie.';

  @override
  String get betBuyUpper => 'KUP';

  @override
  String get betSellUpper => 'SPRZEDAJ';

  @override
  String get betOrder => 'Zlecenie';

  @override
  String get betLimitPending => 'Limit · oczekuje';

  @override
  String betExecutesAt(String price) {
    return 'Realizacja po $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Kupi, gdy cena spadnie do $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Kupi, gdy cena osiągnie $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Sprzeda, gdy cena wzrośnie do $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Sprzeda, gdy cena osiągnie $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Kup udziały: $count · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Sprzedaj udziały: $count · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return 'Zrealizowano $percent%, częściowo dopasowane';
  }

  @override
  String get betRestingBuyNote =>
      'Czeka w arkuszu zleceń. Nie pojawi się w pozycjach, dopóki nie zostanie zrealizowane.';

  @override
  String get betRestingSellNote =>
      'Czeka w arkuszu zleceń. Twoje udziały są zablokowane do realizacji.';

  @override
  String get betRoutingToBitcoinWallet => 'Przekazywanie do portfela Bitcoin…';

  @override
  String betEndsCountdown(String time) {
    return 'KONIEC $time';
  }

  @override
  String get depositToPickerTitle => 'Wpłać na';

  @override
  String get depositPickHowYouWantToPay => 'Wybierz sposób płatności.';

  @override
  String get homeNavConversionStarted => 'Wymiana rozpoczęta';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Adres Bitcoin, Lightning lub Spark';

  @override
  String get sendAutoSwapFromBitcoin => 'Z twojego Bitcoina';

  @override
  String get sendAddressNotIdentified => 'Nie rozpoznano adresu';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Wybierz sieć z listy, aby kontynuować';

  @override
  String get sendOtherCrypto => 'Inne krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Dokąd mają trafić pieniądze?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Portfel zmienił się w trakcie przygotowania. Stuknij Spróbuj ponownie, aby przygotować dla bieżącego portfela.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ta kwota jest poniżej minimum sieci dla transakcji on-chain. Spróbuj większej kwoty lub niższej opłaty.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Za mało środków na kwotę i opłatę sieciową. Zmniejsz kwotę lub stuknij 100%, aby wysłać wszystko.';

  @override
  String get sendFeeChangedTryAgain =>
      'Opłata sieciowa zmieniła się od czasu przeglądu. Nic nie opuściło portfela. Spróbuj ponownie, aby zobaczyć nową kwotę.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Adres docelowy jest nieprawidłowy.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ten portfel wysyła Bitcoin on-chain. Przełącz na portfel wydatków, aby płacić przez Lightning.';

  @override
  String get sendFromPickerTitle => 'Wyślij z';

  @override
  String get sendHowMuchBitcoin => 'Ile Bitcoin?';

  @override
  String get sendHowMuch => 'Ile?';

  @override
  String get sendWhereShouldItLand => 'Dokąd ma trafić?';

  @override
  String get sendReview => 'Przegląd';

  @override
  String get sendConfirmTheDetails => 'Potwierdź szczegóły.';

  @override
  String get sendSign => 'Podpisz';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Podpisz transakcję na urządzeniu.';

  @override
  String get sendCalculatingEllipsis => 'Obliczanie…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Bieżąca wycena · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Bieżąca wycena · $provider · opłata $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Dostępne · $balance';
  }

  @override
  String get sendEstimatedTime => 'Szacowany czas';

  @override
  String get sendNetworkSpeed => 'Szybkość sieci';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Potrzeba ₿$needed · masz ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Kwota za mała na wysyłkę on-chain. Zwiększ kwotę.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Kwota jest poniżej minimum sieci. Zwiększ kwotę.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Adres docelowy jest nieprawidłowy.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Opłata za routing';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'To żądanie płatności obsługuje tylko Lightning. Przełącz na portfel z obsługą Lightning, aby zapłacić.';

  @override
  String get sendPasteBitcoinAddress => 'Wklej adres Bitcoin';

  @override
  String get sendPasteAddressOrLightning => 'Wklej adres lub @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ten portfel wysyła Bitcoin on-chain. Przełącz na portfel wydatków, aby płacić przez Lightning.';

  @override
  String get sendSendingEllipsis => 'Wysyłanie…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Środki od razu opuszczą portfel';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Tworzenie niepodpisanej transakcji…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Nie udało się przygotować transakcji';

  @override
  String get sendUnknownError => 'Nieznany błąd';

  @override
  String get sendSendFailed => 'Wysyłka nieudana';

  @override
  String get sendReadyToSend => 'Gotowe do wysłania';

  @override
  String get sendSteps => 'Kroki';

  @override
  String get sendProgress => 'Postęp';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Nie zamykaj aplikacji, dopóki to się nie zakończy.';

  @override
  String get activityTracked => 'Śledzone';

  @override
  String get activitySignerDevices => 'Urządzenia podpisujące';

  @override
  String get activityNoAccountsMatchAction =>
      'Żadne konto nie pasuje do tej akcji.';

  @override
  String get activityUtxos => 'Monety';

  @override
  String get activityBitcoinWaiting => 'Bitcoin czeka';

  @override
  String get activityTapToAddToWallet => 'Stuknij, aby dodać do portfela';

  @override
  String get activityDepositWaiting => 'Wpłata czeka';

  @override
  String get activityTapToAddToBalance => 'Stuknij, aby dodać ją do salda';

  @override
  String get activityAddingToBalance => 'Dodawanie do salda…';

  @override
  String depositStatusConfirming(String current) {
    return 'Potwierdzanie · $current z 3';
  }

  @override
  String get depositStatusWaitingFee => 'Czeka na niższą opłatę';

  @override
  String get depositStatusFailed => 'Jeszcze nie dodano';

  @override
  String get depositAutoAfterConfirmations =>
      'Dodawane automatycznie, często w ciągu kilku minut, a najpóźniej po 3 potwierdzeniach. Od pierwszego potwierdzenia możesz je odebrać wcześniej za opłatą.';

  @override
  String get activityClaimNowAvailable => 'Możesz odebrać teraz';

  @override
  String get depositReasonFeeHigh =>
      'Opłata za dodanie jest teraz wyjątkowo wysoka. Zostanie dodana automatycznie, gdy opłata spadnie, albo możesz odebrać ją teraz.';

  @override
  String get depositReasonFailed =>
      'Jeszcze nie udało się dodać. Spróbuj ponownie.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Odbierz teraz · opłata $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Opłata za odbiór teraz';

  @override
  String get depositWaitForLowerFee => 'Poczekaj na niższą opłatę';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount czeka na dodanie do salda';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Potwierdź opłatę do $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Nie udało się dodać twojego bitcoina';

  @override
  String get activityAddToWallet => 'Dodaj do portfela';

  @override
  String get activityArriving => 'W drodze';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current z 3 potwierdzeń';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current z 3 potwierdzeń. Twój bitcoin będzie gotowy najpóźniej po trzecim, często wcześniej.';
  }

  @override
  String get activityFeeLimit => 'Limit opłaty';

  @override
  String activityUpToAmount(String amount) {
    return 'Do $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Wyceniana przy dodaniu';

  @override
  String get activityBitcoinAdded => 'Bitcoin dodany do portfela';

  @override
  String get activityBitcoinAddedPending =>
      'Pojawienie się w saldzie może potrwać kilka minut.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Dodanie tego bitcoina wymaga opłaty sieciowej $amount, powyżej twojego limitu. Podnieś limit w Zaawansowanych i spróbuj ponownie.';
  }

  @override
  String get receiveMoreOptions => 'Więcej opcji';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Utwórz żądanie';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Wyślij USDC w sieci Polygon. Po dotarciu zostaną zamienione na bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Wyślij USDC w sieci Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Akceptowane jest też USDC z mostu (USDC.e).';

  @override
  String get activityChangeOutput => 'Reszta';

  @override
  String get activityNetworkFee => 'Opłata sieciowa';

  @override
  String get activityOtherOutputs => 'Inne';

  @override
  String get activityNeedsAttention => 'Wymaga uwagi';

  @override
  String get activityStatusCode => 'Kod statusu';

  @override
  String get activityNoLongerTracked => 'Już nie śledzone';

  @override
  String get activityLegacyOrderNote =>
      'Kute nie obsługuje już tego dostawcy, więc to zamówienie nie jest aktualizowane. Szczegóły pokazują ostatni status widziany przez Kute.';

  @override
  String get activityTrackExchange => 'Śledź tę wymianę';

  @override
  String get activityViewOnBlockchain => 'Zobacz w blockchainie';

  @override
  String get searchIdlePrompt => 'Szukaj transakcji, Prognoz i Inwestowania';

  @override
  String get searchInvestingMarket => 'Rynek Inwestowania';

  @override
  String get searchCryptoMarkets => 'Rynki krypto';

  @override
  String get activitySender => 'Nadawca';

  @override
  String get depositAddFailed =>
      'Nie udało się dodać tego bitcoina do portfela. Spróbuj ponownie.';

  @override
  String get receiveRequestFailed =>
      'Nie udało się utworzyć żądania płatności. Spróbuj ponownie.';

  @override
  String get receiveDepositAddressFailed =>
      'Nie udało się utworzyć adresu wpłaty. Spróbuj ponownie.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Inne monety mogą trafić tylko do portfela wydatków. Przełącz na niego i spróbuj ponownie.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Ta moneta i sieć nie są jeszcze dostępne do wpłat. Wybierz inne.';

  @override
  String get activityStables => 'Stablecoiny';

  @override
  String get activityBitcoinWallet => 'Portfel Bitcoin';

  @override
  String get activityNoBalancesYet => 'Brak sald';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monety',
      many: '$count monet',
      few: '$count monety',
      one: '1 moneta',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'kurs na żywo';

  @override
  String get activityToday => 'Dzisiaj';

  @override
  String get activityYesterday => 'Wczoraj';

  @override
  String activityRowBought(String name) {
    return 'Kupiono · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Sprzedano · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Wygrana · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Przegrana · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prognoza · $name';
  }

  @override
  String activityRowLong(String coin) {
    return 'Long $coin';
  }

  @override
  String activityRowShort(String coin) {
    return 'Short $coin';
  }

  @override
  String activityRowReduced(String coin) {
    return 'Zmniejszono · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Zlikwidowano · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'do: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'z: $name';
  }

  @override
  String get activityRowDeposit => 'Wpłata';

  @override
  String get activityRowWithdraw => 'Wypłata';

  @override
  String get activityNoTransactionsYet => 'Brak transakcji';

  @override
  String get activityDollar => 'Dolar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Hash Tx';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Oczekiwanie na wpłatę';

  @override
  String get activityDepositReceived => 'Wpłata otrzymana';

  @override
  String get activityApproved => 'Zatwierdzone';

  @override
  String get activityProcessingEllipsis => 'Przetwarzanie…';

  @override
  String get usdAccountTab => 'Dolary';

  @override
  String activityFromAmount(String amount) {
    return 'z $amount';
  }

  @override
  String get activityUnclaimed => 'Nieodebrane';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Twój portfel';

  @override
  String get activityReference => 'Referencja';

  @override
  String get activityDepositNetwork => 'Sieć wpłaty';

  @override
  String get activityReceiveNetwork => 'Sieć odbioru';

  @override
  String get activityWithdrawalAddress => 'Adres wypłaty';

  @override
  String get activityExchangeId => 'ID wymiany';

  @override
  String get activityInvoicePaidByCashApp => 'Faktura opłacona przez Cash App';

  @override
  String get activityDeliveredTo => 'Dostarczono do';

  @override
  String get activityRefundAddress => 'Adres zwrotu';

  @override
  String get predictionsCryptoMarkets => 'Rynki krypto';

  @override
  String get activitySettling => 'Rozliczanie';

  @override
  String get activitySettled => 'Rozliczono';

  @override
  String activityAmountProfit(String amount) {
    return 'Zysk $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Strata $amount';
  }

  @override
  String get activitySharesLowercase => 'udziały';

  @override
  String get activityTrade => 'Transakcja';

  @override
  String get activityOutcome => 'Wynik';

  @override
  String get activityBacked => 'Prognozowano';

  @override
  String get activityProfit => 'Zysk';

  @override
  String get activityLoss => 'Strata';

  @override
  String get activityValueThen => 'Wartość wtedy';

  @override
  String get activityChangeSince => 'Zmiana od';

  @override
  String get activityNerdData => 'Dane dla nerdów';

  @override
  String activityInputIndex(String index) {
    return 'Wejście #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Wyjście #$index';
  }

  @override
  String get activityOnChainDeposit => 'Wpłata on-chain';

  @override
  String get predictOrderBookUnavailable => 'Arkusz zleceń niedostępny';

  @override
  String predictTradeYes(String price) {
    return 'Kup Tak $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Kup Nie $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Wiadomości';

  @override
  String get predictEndDate => 'Data końca';

  @override
  String get predictTbd => 'Do ustalenia';

  @override
  String get predictPayoutPerShare => '1,00 \$ / udział';

  @override
  String get predictJustNow => 'przed chwilą';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min temu';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours godz. temu';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days d temu';
  }

  @override
  String get predictNoCommentsYet => 'Brak komentarzy';

  @override
  String get predictAnonymousUser => 'Anonim';

  @override
  String get betPlacedJustNow => 'złożono przed chwilą';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'złożono $minutes min temu';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'złożono $hours godz. temu';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'złożono $days d temu';
  }

  @override
  String get polyChartBought => 'Kupiono';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change w ciągu $span';
  }

  @override
  String get betTbd => 'Do ustalenia';

  @override
  String get betClosed => 'Zamknięty';

  @override
  String get betNow => 'Teraz';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Portfel Prognoz nie jest jeszcze gotowy. Spróbuj ponownie za chwilę.';

  @override
  String get homeNavPredictionsBalance => 'Saldo Prognoz';

  @override
  String get homeNavMasterFingerprint => 'Główny odcisk';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Wklej 8-znakowy odcisk portfela sprzętowego. Znajdziesz go w ustawieniach urządzenia lub w menu tożsamości.';

  @override
  String get homeNavDerivationPath => 'Ścieżka derywacji';

  @override
  String get homeNavEnter8HexCharacters => 'Wpisz 8 znaków szesnastkowych';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Musi mieć dokładnie 8 znaków szesnastkowych (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Konto bankowe';

  @override
  String get homeNavPredictionsUnavailableHere => 'Prognozy są tu niedostępne';

  @override
  String get hwScanningForDevices => 'Wyszukiwanie urządzeń...';

  @override
  String get hwNoDevicesFound => 'Nie znaleziono urządzeń';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count urządzenia',
      many: 'Znaleziono $count urządzeń',
      few: 'Znaleziono $count urządzenia',
      one: 'Znaleziono 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Szukanie urządzeń $brand...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nie znaleziono urządzeń $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Upewnij się, że Jade jest włączony i ma włączony Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Upewnij się, że Ledger jest odblokowany i ma włączony Bluetooth.';

  @override
  String get hwJadeDevice => 'Urządzenie Jade';

  @override
  String get hwLedgerDevice => 'Urządzenie Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animowany';

  @override
  String get qrModeStatic => 'Statyczny';

  @override
  String get qrSingleCode => 'Jeden kod QR';

  @override
  String qrDensityBytes(int bytes) {
    return 'Gęstość: $bytes B';
  }

  @override
  String qrFrameCount(int count) {
    return 'Kody QR: $count';
  }

  @override
  String get milestones => 'Kamienie milowe';

  @override
  String get milestoneFirstSatTitle => 'Twój pierwszy sat';

  @override
  String get milestoneFirstSatSubtitle => 'Otrzymano pierwszego bitcoina.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Twoje saldo przekroczyło 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Twoje saldo przekroczyło 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Pierwsza płatność Lightning';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Pierwszy raz zapłacono przez Lightning.';

  @override
  String get milestoneFirstSavingsDepositTitle =>
      'Pierwsza wpłata na oszczędności';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Dokonano pierwszej wpłaty na oszczędności.';

  @override
  String get milestoneFirstPredictionTitle => 'Pierwsza prognoza';

  @override
  String get milestoneFirstPredictionSubtitle => 'Złożono pierwszą prognozę.';

  @override
  String get milestoneFirstWinTitle => 'Pierwsza wygrana prognoza';

  @override
  String get milestoneFirstWinSubtitle =>
      'Twoja pierwsza prognoza przyniosła wypłatę.';

  @override
  String get accountYourCode => 'Twój kod';

  @override
  String get revealYourRecoveryPhrase => 'Pokaż frazę odzyskiwania';

  @override
  String get recoveryPhraseTitle => 'Fraza odzyskiwania';

  @override
  String get writeTheseDown => 'Zapisz je';

  @override
  String wordsInOrderWarning(int count) {
    return 'Słowa w kolejności: $count. Każdy, kto je ma, kontroluje twój portfel.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase => 'Zapisano frazę odzyskiwania.';

  @override
  String get selectWallet => 'Wybierz portfel';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Nie udało się wczytać frazy odzyskiwania.';

  @override
  String get settingsSupportAndFeedback => 'Pomoc i opinie';

  @override
  String get settingsRateTheApp => 'Oceń aplikację';

  @override
  String get settingsLeaveAReview => 'Wystaw opinię';

  @override
  String get getHelpFromKuteTeam => 'Uzyskaj pomoc od zespołu Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Odblokuj Face ID lub Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Udostępniaj analitykę użycia';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Pomóż ulepszać Kute danymi o tym, jak korzystasz z aplikacji';

  @override
  String get settingsPickLightOrDarkBelow => 'Wybierz poniżej jasny lub ciemny';

  @override
  String get settingsReferralProgram => 'Program poleceń';

  @override
  String get hubReferrals => 'Polecenia';

  @override
  String get hubReferralsSubtitle => 'Zaproś znajomych';

  @override
  String get hubSupportSubtitle => 'Uzyskaj pomoc';

  @override
  String get hubSettingsSubtitle => 'Bezpieczeństwo i więcej';

  @override
  String get settingsEarnAShareOfFees =>
      'Zarabiaj część tego, co Kute zarabia na twoich znajomych';

  @override
  String get settingsExportTransactions => 'Eksportuj transakcje';

  @override
  String get settingsGeneratingReport => 'Generowanie raportu';

  @override
  String get settingsDone => 'Gotowe';

  @override
  String get autoLock => 'Autoblokada';

  @override
  String get autoLockImmediately => 'Natychmiast';

  @override
  String get autoLockAfterOneMinute => 'Po 1 minucie';

  @override
  String get autoLockAfterFiveMinutes => 'Po 5 minutach';

  @override
  String get changePinEnterCurrent => 'Wpisz obecny PIN';

  @override
  String get changePinCreateNew => 'Utwórz 6-cyfrowy PIN';

  @override
  String get changePinConfirmNew => 'Potwierdź 6-cyfrowy PIN';

  @override
  String get settingsCustomElectrumNode => 'Własny serwer Bitcoin';

  @override
  String get maximumClaimFee => 'Maksymalna opłata za odbiór';

  @override
  String get maximumClaimFeeExplanation =>
      'Ustaw, ile maksymalnie może kosztować ten odbiór, w sats. To limit opłaty, a nie szybkość potwierdzenia. Jeśli wymagana opłata będzie wyższa, odbiór zostanie zatrzymany.';

  @override
  String get depositActionWalletChanged =>
      'Portfel się zmienił. Otwórz wpłatę ponownie, aby kontynuować.';

  @override
  String get depositActionBusy => 'Dla tej wpłaty trwa już inna akcja.';

  @override
  String get depositActionWalletUnavailable =>
      'Portfel nie jest gotowy. Odblokuj aplikację, poczekaj chwilę i spróbuj ponownie.';

  @override
  String get depositActionInvalidDeposit =>
      'Nie udało się odczytać tej wpłaty. Odśwież i spróbuj ponownie.';

  @override
  String get depositActionImmature => 'Ta wpłata wciąż czeka na potwierdzenia.';

  @override
  String get depositActionRefundInProgress => 'Dla tej wpłaty trwa już zwrot.';

  @override
  String get depositActionInvalidFee =>
      'Maksymalna opłata za odbiór musi być większa od zera i mniejsza od wpłaty.';

  @override
  String get depositAlreadyReceived =>
      'Ta wpłata została już otrzymana. Aktualizowanie salda.';

  @override
  String get depositNoLongerPending =>
      'Ta wpłata już nie oczekuje. Odświeżanie statusu.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Sugerowane na podstawie ostatniej wyceny $sats sats, z pewnym zapasem.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Ostatnia wycena odbioru wyniosła $sats sats, co pochłonęłoby całą wpłatę. Możesz poczekać na niższe opłaty lub ją zwrócić.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Odbiór mógł zostać wysłany. Sprawdzanie statusu wpłaty.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin wysłany';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Do $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Kopia portfela gotowa';

  @override
  String get confirmationPinUpdated => 'PIN zmieniony';

  @override
  String get confirmationWalletRecovered => 'Portfel odzyskany';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Wysłano do $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Przeniesiono do $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Zamieniono na $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Zlecenie zrealizowane';

  @override
  String get confirmationWinningsClaimed => 'Wygrana odebrana';

  @override
  String get guardQuoteRejected =>
      'Nie udało się zweryfikować tego przelewu, więc nic nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get guardAmountTooSmall =>
      'Ten przelew straciłby za dużo na opłatach, więc nic nie zostało wysłane. Spróbuj większej kwoty.';

  @override
  String get guardQuoteExpired =>
      'Ta cena wygasła. Sprawdź zaktualizowaną kwotę i potwierdź ponownie.';

  @override
  String get guardDepositTermsRejected =>
      'Wpłaty do Inwestowania są teraz niedostępne. Nic nie zostało wysłane.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Nie udało się zweryfikować adresu wypłaty, więc nic nie zostało wypłacone.';

  @override
  String get investingAccountNotReady =>
      'Twoje konto Inwestowania nie jest jeszcze gotowe. Otwórz raz Inwestowanie i spróbuj ponownie.';

  @override
  String get invalidRecipientNothingSent =>
      'Nieprawidłowy adres odbiorcy. Nic nie zostało wysłane.';

  @override
  String get walletSessionUnavailable =>
      'Nie udało się teraz zweryfikować portfela, więc nic nie zostało wysłane. Spróbuj ponownie za chwilę.';

  @override
  String get ledgerErrorLocked =>
      'Ledger jest zablokowany. Odblokuj go i spróbuj ponownie.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Otwórz aplikację $app na Ledgerze i spróbuj ponownie.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Zainstaluj aplikację $app na Ledgerze przez Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Zaktualizuj aplikację $app na Ledgerze przez Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Odrzucono żądanie na Ledgerze. Nic nie zostało wysłane.';

  @override
  String get ledgerErrorDataRejected =>
      'Ledger odrzucił te dane. Sprawdź typ adresu portfela lub ustawienia aplikacji na Ledgerze.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'To żądanie jest za duże dla Ledgera.';

  @override
  String get ledgerErrorDisconnected =>
      'Ledger rozłączył się przed zatwierdzeniem. Nic nie zostało wysłane.';

  @override
  String get ledgerErrorWrongDevice => 'Ten Ledger nie pasuje do tego konta.';

  @override
  String get ledgerErrorWrongSigner =>
      'Podpis z Ledgera nie pasuje do tego konta. Nic nie zostało wysłane.';

  @override
  String get ledgerErrorTimeout =>
      'Ledger nie odpowiedział na czas. Spróbuj ponownie.';

  @override
  String get ledgerErrorBusy =>
      'Ledger wciąż obsługuje inne żądanie. Najpierw je zakończ.';

  @override
  String get ledgerErrorPermission =>
      'Zezwól Kute na dostęp do Bluetooth w Ustawieniach, aby połączyć Ledgera.';

  @override
  String get ledgerErrorUnknown =>
      'Coś poszło nie tak z Ledgerem. Spróbuj ponownie.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Coś poszło nie tak z Ledgerem (kod $code). Spróbuj ponownie.';
  }

  @override
  String get ledgerTransportLabel => 'Połącz przez';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Upewnij się, że Ledger jest odblokowany i podłączony kablem USB.';

  @override
  String get ledgerVenueIconsLabel => 'Działa z Hyperliquid i Polymarket';

  @override
  String get ledgerConnectTitle => 'Połącz Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Inwestowanie';

  @override
  String get ledgerTabInvestingSemantics => 'Inwestowanie, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prognozy';

  @override
  String get ledgerTabPredictionsSemantics => 'Prognozy, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Używaj tego Ledgera do inwestowania';

  @override
  String get ledgerPartialLoad => 'Nie udało się wczytać części sald';

  @override
  String get ledgerRetry => 'Ponów';

  @override
  String get ledgerBalanceUnavailable => 'Niedostępne';

  @override
  String get ledgerInvestCta => 'Połącz Ledger, aby inwestować';

  @override
  String get ledgerSetupTurnOnCta => 'Włącz inwestowanie';

  @override
  String get ledgerSetupTurnedOnTitle => 'Inwestowanie włączone';

  @override
  String get ledgerSetupBodyPlain =>
      'Ledger może też obsługiwać twoje konta Inwestowania i Prognoz. Potwierdź to raz na urządzeniu. Potem każda inwestycja i prognoza wymaga tam twojego zatwierdzenia.';

  @override
  String get ledgerSetupStepCheck => 'Sprawdź tego Ledgera';

  @override
  String get ledgerSetupStepConfirm => 'Potwierdź na Ledgerze';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Potwierdź raz na Ledgerze, aby widzieć tu Inwestowanie i Prognozy. Każda akcja nadal wymaga zatwierdzenia na urządzeniu.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Najpierw włącz inwestowanie dla tego Ledgera.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Przenoś pieniądze między gotówką a saldem inwestycyjnym.';

  @override
  String get ledgerTransferToInvesting => 'Na saldo inwestycyjne';

  @override
  String get ledgerTransferToCash => 'Na gotówkę';

  @override
  String get ledgerHlCash => 'Gotówka';

  @override
  String get ledgerHlInvestingBalance => 'Saldo inwestycyjne';

  @override
  String get ledgerActivityMergedShares => 'Połączone udziały';

  @override
  String get ledgerActivitySplitShares => 'Podzielone udziały';

  @override
  String get ledgerFeeFree => 'Bezpłatnie';

  @override
  String get ledgerFeeRelayerNote =>
      'Relayer Kute płaci opłatę sieciową Polygon. Nic nie jest pobierane z tej kwoty.';

  @override
  String get ledgerHowThisWorks => 'Jak to działa';

  @override
  String get ledgerFundIntroLine =>
      'Zatwierdzasz dwa razy na Ledgerze. Środki są gotowe po potwierdzeniu przez sieć, zwykle w ciągu godziny.';

  @override
  String get ledgerPmFundIntroLine =>
      'Zatwierdzasz teraz dwa razy na Ledgerze i jeszcze raz, gdy dotrze bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Potwierdzasz adres odbioru i wypłatę na Ledgerze. Bitcoin dotrze po potwierdzeniu przez sieć.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Potwierdź na Ledgerze adres odbioru Bitcoin i wypłatę. Przeniesienie pieniędzy z salda inwestycyjnego może wymagać jeszcze jednego potwierdzenia.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin dotrze na Ledgera po potwierdzeniu przez sieć.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Pieniądze trafiają jako gotówka na konto Inwestowania. Przeniesienie ich na saldo inwestycyjne to osobny krok.';

  @override
  String get ledgerArrivesAfterNetwork => 'Dotrze po potwierdzeniu przez sieć.';

  @override
  String get ledgerSubmitPendingPlain => 'Wysłano. Wciąż to potwierdzamy.';

  @override
  String get ledgerFundReviewProvider => 'Dostawca';

  @override
  String get ledgerPmFundGasTitlePlain => 'Opłaty sieciowe są pokryte';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute płaci opłatę sieciową za ten krok. Opłata za wymianę jest pokazana w wycenie przed zatwierdzeniem.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute płaci opłatę sieciową za ten krok.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin dotrze po potwierdzeniu przez sieć. Może to potrwać do godziny.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Wysłano. Dotrze po potwierdzeniu przez sieć.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Kod Ledgera $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Zaawansowane';

  @override
  String get ledgerActivityEmpty => 'Brak aktywności';

  @override
  String get ledgerSetupStepSave => 'Zapisz konto';

  @override
  String get ledgerSetupCompareAddress =>
      'Porównaj ten adres z adresem na ekranie Ledgera. Zatwierdź na urządzeniu tylko, jeśli się zgadzają.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Kontrole Bitcoin przed i po potwierdzają, że oba konta należą do tego samego Ledgera i tego samego hasła (passphrase).';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Pozycje';

  @override
  String get ledgerInvestingEmpty => 'Brak inwestycji';

  @override
  String get ledgerSideBuy => 'Kup';

  @override
  String get ledgerSideSell => 'Sprzedaj';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size po $price';
  }

  @override
  String get ledgerClaimCta => 'Połącz Ledger, aby odebrać';

  @override
  String get ledgerSellCta => 'Połącz Ledger, aby sprzedać';

  @override
  String get ledgerPmLegacyReadOnly =>
      'To konto Prognoz nie jest jeszcze obsługiwane w Kute. Możesz je tu zobaczyć, ale nie możesz nim zarządzać.';

  @override
  String get ledgerPmClaimable => 'Gotowe do odebrania';

  @override
  String get polyAwaitingResult => 'Zakończone · Wynik za kilka minut';

  @override
  String get polyAwaitingWon => 'Wygrana';

  @override
  String get polyAwaitingLost => 'Zakończone · Przegrane';

  @override
  String get polyAwaitingResultSoon => 'Zakończone · Oczekiwanie na wynik';

  @override
  String get polyAwaitingWonSoon => 'Wygrana';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Zakończone · Wynik za około $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Zakończone · Wynik za około $hours godz.';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Zakończone · Wynik za mniej niż minutę';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Wygrana · Do odebrania za około $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Wygrana · Do odebrania za około $hours godz.';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Wygrana · Do odebrania za mniej niż minutę';

  @override
  String get ledgerSetupTitle => 'Inwestuj z Ledgerem';

  @override
  String get ledgerSetupTryAgainCta => 'Spróbuj ponownie';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Zostań przy samym Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Łączenie z Ledgerem';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Otwórz aplikację Bitcoin na Ledgerze';

  @override
  String get ledgerSetupStepCheckingAccount => 'Sprawdzanie konta';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Otwórz aplikację Ethereum na Ledgerze';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Sprawdź adres na Ledgerze i zatwierdź';

  @override
  String get ledgerSetupStepSaving => 'Zapisywanie';

  @override
  String get ledgerAppAuthReason =>
      'Potwierdź, że to ty, aby zatwierdzić Ledgerem';

  @override
  String get ledgerApprovalConnectTitle => 'Połącz Ledgera';

  @override
  String get ledgerApprovalConnectBody =>
      'Wybierz, jak Ledger połączy się z tym telefonem.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Kabel USB';

  @override
  String get ledgerApprovalScanningTitle => 'Szukanie Ledgera';

  @override
  String get ledgerApprovalScanningBody =>
      'Włącz Ledgera, odblokuj go i trzymaj blisko telefonu.';

  @override
  String get ledgerApprovalNoDevices => 'Nie znaleziono jeszcze Ledgera';

  @override
  String get ledgerApprovalScanAgain => 'Szukaj ponownie';

  @override
  String get ledgerApprovalConnectingTitle => 'Łączenie';

  @override
  String get ledgerApprovalConnectingBody =>
      'Trzymaj Ledgera odblokowanego i w pobliżu.';

  @override
  String get ledgerUnlockStep => 'Odblokuj Ledgera';

  @override
  String get ledgerUnlockStepBody =>
      'Wpisz PIN na Ledgerze, a potem stuknij Spróbuj ponownie.';

  @override
  String get ledgerOpenAppStep => 'Otwórz aplikację Ethereum na Ledgerze';

  @override
  String get ledgerOpenAppStepBody =>
      'Potwierdź na Ledgerze, jeśli poprosi o otwarcie aplikacji.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Otwórz aplikację Ethereum na Ledgerze, a potem stuknij Spróbuj ponownie.';

  @override
  String get ledgerInstallAppStep =>
      'Zainstaluj aplikację Ethereum na Ledgerze przez Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Zaktualizuj aplikację Ethereum na Ledgerze przez Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Gdy skończysz, stuknij Spróbuj ponownie.';

  @override
  String get ledgerCheckingAccountStep => 'Sprawdzanie konta';

  @override
  String get ledgerCheckingAccountBody =>
      'Sprawdzamy, czy ten Ledger pasuje do tego konta.';

  @override
  String get ledgerReviewTitle => 'Przegląd';

  @override
  String get ledgerReviewBody =>
      'Sprawdź szczegóły. Nic się nie stanie, dopóki nie zatwierdzisz na Ledgerze.';

  @override
  String get ledgerReadableNote =>
      'Ledger pokaże te szczegóły. Przed zatwierdzeniem sprawdź, czy się zgadzają.';

  @override
  String get ledgerOpaqueNote =>
      'Ledger pokaże kod, a nie szczegóły. Przed zatwierdzeniem sprawdź szczegóły tutaj.';

  @override
  String get ledgerApproveStep => 'Zatwierdź na Ledgerze';

  @override
  String get ledgerApproveStepBody =>
      'Sprawdź żądanie na Ledgerze i tam je zatwierdź.';

  @override
  String get ledgerSubmittingStep => 'Wysyłanie';

  @override
  String get ledgerSubmittingBody =>
      'Ledger zatwierdził. Wysyłamy teraz żądanie.';

  @override
  String get ledgerPendingStatus => 'Wysłano. Oczekiwanie na potwierdzenie.';

  @override
  String get ledgerPendingBody =>
      'Możesz to zamknąć. Sprawdzamy dalej i nigdy nie wyślemy tego dwa razy.';

  @override
  String get ledgerCheckStatus => 'Sprawdź status';

  @override
  String get ledgerApprovalFailedTitle => 'Nie ukończono';

  @override
  String get ledgerApproveAgain => 'Zatwierdź ponownie';

  @override
  String get ledgerApprovalClose => 'Zamknij';

  @override
  String get ledgerRejectedAfterSignature =>
      'Odrzucono żądanie na Ledgerze. Sprawdź aktywność, zanim spróbujesz ponownie.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Ledger rozłączył się po zatwierdzeniu. Sprawdź aktywność, zanim spróbujesz ponownie.';

  @override
  String get ledgerErrorCheckActivity =>
      'Coś poszło nie tak po zatwierdzeniu na Ledgerze. Sprawdź aktywność, zanim spróbujesz ponownie.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Potwierdź, że to ty, aby kontynuować.';

  @override
  String get ledgerErrorActionBlocked =>
      'Ta akcja nie jest jeszcze dostępna dla kont Ledger.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Inwestowanie jest ograniczone w regionie, w którym wydaje się być twoje połączenie internetowe. Jeśli nie jesteś w tym miejscu, sprawdź ustawienia VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Inwestowanie jest chwilowo niedostępne. Spróbuj później.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'To konto Prognoz nie jest jeszcze obsługiwane w Kute.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Szczegóły się zmieniły. Przejrzyj je ponownie przed zatwierdzeniem.';

  @override
  String get ledgerErrorNonceRejected =>
      'Żądanie wygasło, zanim zostało przyjęte. Zatwierdź ponownie, aby ponowić.';

  @override
  String get ledgerErrorVenueRejected =>
      'Żądanie nie zostało przyjęte. Na koncie nic się nie zmieniło.';

  @override
  String get ledgerPriceUnavailable => 'Cena niedostępna';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Dostępne: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Akcja';

  @override
  String get ledgerSummaryAmount => 'Kwota';

  @override
  String get ledgerSummaryMarket => 'Rynek';

  @override
  String get ledgerSummaryOutcome => 'Wynik';

  @override
  String get ledgerSummaryShares => 'Udziały';

  @override
  String get ledgerSummaryMinProceeds => 'Otrzymasz co najmniej';

  @override
  String get ledgerSummaryDestination => 'Cel';

  @override
  String get ledgerSummaryFrom => 'Z';

  @override
  String get ledgerSummaryTo => 'Do';

  @override
  String get ledgerSummarySide => 'Strona';

  @override
  String get ledgerSummarySize => 'Wielkość';

  @override
  String get ledgerSummaryLeverage => 'Dźwignia';

  @override
  String get ledgerSummaryPriceType => 'Cena';

  @override
  String get ledgerSummaryLimitPrice => 'Najgorsza cena';

  @override
  String get ledgerSummaryFeeRate => 'Stawka opłaty';

  @override
  String get ledgerSummaryBuilder => 'Odbiorca opłaty';

  @override
  String get ledgerSellSlippageNote =>
      'Sprzedaje teraz po najlepszej dostępnej cenie, maksymalnie 5% poniżej bieżącej ceny kupna.';

  @override
  String get ledgerSellTooSmall => 'Ta kwota jest za mała do sprzedaży.';

  @override
  String get ledgerSold => 'Sprzedano';

  @override
  String get ledgerClaimTitle => 'Odbierz wygrane';

  @override
  String get ledgerClaimSubtitle => 'Każdy odbiór zatwierdzasz na Ledgerze.';

  @override
  String get ledgerClaimOneAtATime => 'Odbiory zatwierdza się po jednym rynku.';

  @override
  String get ledgerClaimNotReady =>
      'Ten wynik nie jest jeszcze ostateczny. Spróbuj później.';

  @override
  String get ledgerClaimRowSubmitted => 'Wysłano';

  @override
  String get ledgerClaimRowPending => 'Oczekuje';

  @override
  String get ledgerClaimSubmitted =>
      'Odbiór wysłany. Środki dotrą po potwierdzeniu przez sieć.';

  @override
  String get ledgerWithdrawTitle => 'Wypłać na Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Wysyła gotówkę z Prognoz na konto Bitcoin na Ledgerze.';

  @override
  String get ledgerWithdrawDestination => 'Twoje konto Bitcoin na Ledgerze';

  @override
  String get ledgerWithdrawCta => 'Połącz Ledger, aby wypłacić';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Najpierw udostępnij te środki do wypłaty. To osobne zatwierdzenie na Ledgerze.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Udostępnij środki do wypłaty';

  @override
  String get ledgerWithdrawNotEnough =>
      'Na tym koncie nie ma dość gotówki na tę kwotę.';

  @override
  String get ledgerUnwrapSummary => 'Udostępnij środki do wypłaty';

  @override
  String get ledgerUnwrapDone => 'Środki są gotowe do wypłaty';

  @override
  String get ledgerTransferTitle => 'Przenieś środki';

  @override
  String get ledgerMoveCta => 'Połącz Ledger, aby przenieść';

  @override
  String get ledgerTransferDone => 'Środki przeniesione';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Inwestowanie z Ledgerem nie jest jeszcze dostępne. Ledger pokazałby kod zamiast szczegółów, więc na razie to wyłączamy.';

  @override
  String get depositToTrade => 'Wpłać, aby inwestować';

  @override
  String get depositToPredict => 'Wpłać, aby prognozować';

  @override
  String slipDepositIncoming(String amount) {
    return 'Wpłata w drodze · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Twoje pieniądze są w drodze. Przycisk odblokuje się, gdy dotrą.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Twoje inne zlecenie jest jeszcze składane. Złożysz to, gdy tamto się zakończy.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Twoja inna prognoza jest jeszcze składana. Złożysz tę, gdy tamta się zakończy.';

  @override
  String get slipDepositAddMore => 'Dodaj więcej';

  @override
  String get slipDepositFailedNote =>
      'Twoja wpłata nie doszła do skutku. Możesz wpłacić ponownie.';

  @override
  String get ledgerOrderStepsNote =>
      'Ledger może poprosić o maksymalnie trzy zatwierdzenia: jednorazowe zatwierdzenie opłaty, dźwignię i zlecenie.';

  @override
  String get ledgerOrderMarketPrice => 'Rynkowa';

  @override
  String get ledgerOrderTooSmall =>
      'Ta kwota jest poniżej minimalnej wielkości zlecenia.';

  @override
  String get ledgerOrderFilled => 'Zrealizowane';

  @override
  String get ledgerOrderPlaced => 'Zlecenie złożone';

  @override
  String get ledgerOrderCancelled => 'Zlecenie anulowane';

  @override
  String get ledgerCancelOrderSummary => 'Anuluj zlecenie';

  @override
  String get ledgerCancelOrderCta => 'Połącz Ledger, aby anulować';

  @override
  String get ledgerVerifyAddressTitle => 'Sprawdź adres na Ledgerze';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Twój bitcoin trafi na ten adres na $name. Zatwierdź na Ledgerze tylko, jeśli pokazuje ten sam adres.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adres dostawy';

  @override
  String get ledgerVerifyAddressButton => 'Zweryfikuj na Ledgerze';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Sprawdź Ledgera. Zatwierdź tylko, jeśli adres się zgadza.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adres na Ledgerze się nie zgadza. Nic nie zostało kupione.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'To konto Ledger nie może pokazać adresu. Nic nie zostało kupione.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Potwierdź adres na Ledgerze, aby kupić przez Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Ten przelew jest teraz niedostępny. Nic nie zostało wysłane.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum dla tego przelewu to $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maksimum dla tego przelewu to $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ta kwota jest poniżej minimum dla tego przelewu.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ta kwota przekracza maksimum dla tego przelewu.';

  @override
  String get routeAmountLiquidity =>
      'Ta kwota przekracza obecne możliwości tej trasy. Spróbuj mniejszej kwoty.';

  @override
  String get settlementExpiredNothingSent =>
      'Ta cena wygasła, zanim cokolwiek wysłano. Nic nie opuściło twojego konta.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cena wygasła podczas zatwierdzania na Ledgerze. Nic nie zostało wysłane. Sprawdź nową cenę i zatwierdź ponownie.';

  @override
  String get settlementRegistering => 'Wysłano. Rejestrowanie przelewu.';

  @override
  String get settlementFundingUnknownBody =>
      'Nie udało się potwierdzić, czy przelew wyszedł. Sprawdzamy to i nie wyślemy go ponownie.';

  @override
  String get withdrawalStillSettlingBody =>
      'Wypłata została wysłana i wciąż jest rozliczana. Śledzimy ją i nie wyślemy jej ponownie.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Wcześniejsza wypłata wciąż jest rozliczana, więc nic nowego nie zostało wysłane. Spróbuj ponownie, gdy się zakończy.';

  @override
  String get settlementBlockedPending =>
      'Poprzedni przelew tą trasą wciąż jest sprawdzany. Spróbuj ponownie, gdy zostanie rozstrzygnięty.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cena zmieniła się, zanim cokolwiek wysłano. Nic nie opuściło twojego konta. Potwierdź ponownie, aby kontynuować.';

  @override
  String get ledgerFundInvestingTitle => 'Dodaj Bitcoin do Inwestowania';

  @override
  String get ledgerFundInvestingSubtitle => 'Z Ledgera';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger poprosi o potwierdzenia ($count): najpierw adresu zwrotu, potem transakcji Bitcoin.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Środków nie można użyć, dopóki sieć Bitcoin nie potwierdzi transakcji. Może to potrwać godzinę lub dłużej.';

  @override
  String get ledgerFundAmountLabel => 'Kwota do wysłania';

  @override
  String get ledgerFundConnectCta => 'Połącz Ledger, aby inwestować';

  @override
  String get ledgerFundApproveCta => 'Zatwierdź na Ledgerze';

  @override
  String get ledgerFundStepConnect =>
      'Połącz Ledgera i otwórz aplikację Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Sprawdź adres zwrotu na Ledgerze i zatwierdź';

  @override
  String get ledgerFundStepQuote => 'Pobieranie ceny';

  @override
  String get ledgerFundStepPrepare => 'Przygotowywanie transakcji';

  @override
  String get ledgerFundStepSign =>
      'Sprawdź kwotę i adres na Ledgerze i zatwierdź';

  @override
  String get ledgerFundStepBroadcast => 'Wysyłanie do sieci Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Adres zwrotu';

  @override
  String get ledgerFundReviewExpires => 'Cena ważna przez';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Przed zatwierdzeniem sprawdź, czy adres i kwota na Ledgerze zgadzają się z tym ekranem.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin wysłany';

  @override
  String get ledgerFundSentDetail => 'Oczekiwanie na potwierdzenia.';

  @override
  String get ledgerFundInvalidAmount => 'Wpisz prawidłową kwotę.';

  @override
  String get ledgerFundGenericError =>
      'Coś poszło nie tak. Nic nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nie udało się pobrać ceny. Nic nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get ledgerFundBuildFailed =>
      'Nie udało się przygotować tej transakcji. Nic nie zostało wysłane.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Podpisana transakcja nie zgadza się z tym, co przejrzano. Nic nie zostało wysłane.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adres na Ledgerze nie pasuje do tego konta. Nic nie zostało wysłane.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Zaimportuj tego Ledgera ponownie, zanim przeniesiesz nim środki.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Ten przelew jest teraz niedostępny. Nic nie zostało wysłane.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nie udało się potwierdzić, czy to zostało wysłane. Sprawdź konto na Ledgerze, zanim spróbujesz ponownie.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Wypłać na Bitcoin na Ledgerze';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Wypłaty na Ledgera nie są jeszcze dostępne.';

  @override
  String get ledgerWithdrawAmountLabel => 'Kwota do wypłaty';

  @override
  String get ledgerWithdrawBalanceUnavailable => 'Nie udało się wczytać salda.';

  @override
  String get ledgerWithdrawExceedsAvailable => 'To więcej, niż masz dostępne.';

  @override
  String get ledgerWithdrawConnectCta => 'Połącz Ledger, aby wypłacić';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Sprawdź adres odbioru na Ledgerze i zatwierdź';

  @override
  String get ledgerWithdrawStepSend => 'Zatwierdź przelew na Ledgerze';

  @override
  String get ledgerWithdrawReviewSend => 'Wypłacasz';

  @override
  String get ledgerWithdrawReviewReceive => 'Otrzymasz około';

  @override
  String get ledgerWithdrawReviewTo => 'Na Ledgera';

  @override
  String get ledgerWithdrawSentMessage => 'Wypłata wysłana';

  @override
  String get ledgerPmFundExplainerTitle => 'Dodaj bitcoin do Prognoz';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Zanim zaczniesz, zobacz, jak to działa z Ledgerem.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zatwierdzenia na Ledgerze',
      many: '$count zatwierdzeń na Ledgerze',
      few: '$count zatwierdzenia na Ledgerze',
      one: '1 zatwierdzenie na Ledgerze',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Najpierw zatwierdzasz transakcję bitcoin. Gdy dotrze, zatwierdzasz jeszcze raz, aby udostępnić środki.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin potrzebuje potwierdzeń';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Twój bitcoin dotrze po potwierdzeniu przez sieć. Zwykle trwa to od 10 do 60 minut.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Środków nie można użyć od razu';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Dopóki nie udostępnisz ich na Ledgerze, środków nie można użyć do prognoz.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Utwórz moje konto Prognoz';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Ten Ledger nie ma jeszcze konta Prognoz. Kute utworzy konto powiązane z Ledgerem. Nie jest potrzebne zatwierdzenie ani opłata.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Zaznacz pole powyżej, aby kontynuować.';

  @override
  String get ledgerPmExplainerContinue => 'Dalej';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Wypłać na Ledgera';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Dostępna gotówka zostanie zamieniona na bitcoin i wysłana na adres Ledgera, który potwierdzisz na urządzeniu.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Wypłaty na Ledgera nie są jeszcze dostępne.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Otwarte prognozy zostają';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Wypłacić można tylko dostępną gotówkę. Aby uwzględnić prognozę, najpierw ją sprzedaj lub odbierz.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Masz $count otwartej prognozy. Nie można ich wypłacić. Najpierw je sprzedaj lub odbierz.',
      many:
          'Masz $count otwartych prognoz. Nie można ich wypłacić. Najpierw je sprzedaj lub odbierz.',
      few:
          'Masz $count otwarte prognozy. Nie można ich wypłacić. Najpierw je sprzedaj lub odbierz.',
      one:
          'Masz 1 otwartą prognozę. Nie można jej wypłacić. Najpierw ją sprzedaj lub odbierz.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zatwierdzenia na Ledgerze',
      many: '$count zatwierdzeń na Ledgerze',
      few: '$count zatwierdzenia na Ledgerze',
      one: '1 zatwierdzenie na Ledgerze',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Jeśli część gotówki jest użyta w prognozach, najpierw zatwierdzasz jej zwolnienie. Potem zatwierdzasz przelew.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Ledger pokazuje kod';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Dotrze po potwierdzeniach';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin wysłany';

  @override
  String get ledgerPmFundSentDetail => 'Oczekiwanie na potwierdzenia.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Wymiana wysłana';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Środki będą dostępne po potwierdzeniu przez sieć.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Wypłata wysłana';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Dotrze po potwierdzeniu przez Orchestra i sieć.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger poprosi teraz o dwa zatwierdzenia: adresu zwrotu, a potem transakcji bitcoin. Gdy bitcoin dotrze, zatwierdzasz jeszcze raz, aby udostępnić środki.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Środków nie można użyć do prognoz, dopóki bitcoin nie zostanie potwierdzony, a ty ich nie udostępnisz.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Najpierw zostanie utworzone twoje konto Prognoz. Nie jest potrzebne zatwierdzenie ani opłata.';

  @override
  String get ledgerPmFundConnectCta => 'Połącz Ledger, aby kontynuować';

  @override
  String get ledgerPmFundStepPlan => 'Sprawdzanie konta Prognoz';

  @override
  String get ledgerPmFundStepQuote =>
      'Sprawdź adres zwrotu na Ledgerze i zatwierdź. Potem pobierzemy cenę.';

  @override
  String get ledgerPmFundReviewAccount => 'Konto Prognoz';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Gdy bitcoin dotrze, udostępnij środki w Prognozach jeszcze jednym zatwierdzeniem na Ledgerze.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'To konto Prognoz nie może przyjmować środków z Ledgera. Nic nie zostało wysłane.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Najpierw potwierdź utworzenie konta Prognoz. Nic nie zostało wysłane.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Konto Prognoz jest wciąż tworzone. Spróbuj ponownie za minutę. Nic nie zostało wysłane.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Jeden z adresów nie pasuje do tego Ledgera. Nic nie zostało wysłane.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nie udało się odczytać konta Prognoz. Nic nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get ledgerPmMakeAvailableCta => 'Udostępnij środki';

  @override
  String get ledgerPmMakeAvailableTitle => 'Udostępnij środki';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Użyj środków, które dotarły, do prognoz';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Część środków dotarła, ale nie można ich jeszcze użyć do prognoz.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Twój bitcoin dotarł na konto Prognoz. Jeszcze jeden krok zamieni go na gotówkę używaną w prognozach.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger poprosi o jedno zatwierdzenie. Pokaże kod, a nie szczegóły, więc najpierw sprawdź kwotę tutaj.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Kwota do udostępnienia';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Żadne środki nie czekają na udostępnienie.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Wciąż sprawdzamy tę wymianę. Nie musisz zatwierdzać jej ponownie.';

  @override
  String get settlementOpenLedgerAccount => 'Otwórz konto Ledger';

  @override
  String get routePausedBody =>
      'Ta akcja jest na razie wstrzymana. Nie wpływa to na salda ani oczekujące przelewy.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID jest teraz niedostępne. Wpisz PIN Kute, aby kontynuować.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Odcisk palca jest teraz niedostępny. Wpisz PIN Kute, aby kontynuować.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID na tym telefonie zostało zmienione. Wpisz PIN Kute, aby kontynuować.';

  @override
  String get stepUpDetailsChanged =>
      'Kwota, cena lub cel zmieniły się po potwierdzeniu. Sprawdź szczegóły i potwierdź ponownie.';

  @override
  String get stepUpReviewAgain => 'Przejrzyj ponownie';

  @override
  String stepUpReasonSend(String amount) {
    return 'Potwierdź wysłanie $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Potwierdź prognozę $amount';
  }

  @override
  String get stepUpReasonSell => 'Potwierdź sprzedaż pozycji';

  @override
  String stepUpReasonOrder(String market) {
    return 'Potwierdź zlecenie $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Potwierdź wpłatę $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Potwierdź wypłatę $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Pokaż frazę odzyskiwania';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Przełącz na $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Usuń ten portfel';

  @override
  String get stepUpReasonBiometrics => 'Zmień odblokowanie biometryczne';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Ten portfel nie ma kopii zapasowej';

  @override
  String get removeWalletNotBackedUpBody =>
      'Jeśli usuniesz go bez swoich 12 słów, nie odzyskasz go.';

  @override
  String get removeWalletBackUpFirst => 'Najpierw zrób kopię';

  @override
  String get removeWalletAnyway => 'Usuń mimo to';

  @override
  String get pendingIntentExpired =>
      'Zlecenie w kolejce wygasło. Potwierdź je ponownie, aby je złożyć.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Potwierdź $count zlecenia z portfolio',
      many: 'Potwierdź $count zleceń z portfolio',
      few: 'Potwierdź $count zlecenia z portfolio',
      one: 'Potwierdź zlecenie z portfolio',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Zatwierdzenie wygasło. Złóż to zlecenie ponownie.';

  @override
  String get stepUpApprovalExpired =>
      'Zatwierdzenie wygasło. Potwierdź ponownie, aby kontynuować.';

  @override
  String get feeUiEstimatedFee => 'Szacowana opłata';

  @override
  String get feeUiYouReceiveAtLeast => 'Otrzymasz co najmniej';

  @override
  String get feeUiShownBeforeYouConfirm => 'Pokazana przed potwierdzeniem';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Wliczona w otrzymywaną kwotę';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Szacunek. Dokładne opłaty zobaczysz przed potwierdzeniem.';

  @override
  String get feeUiTakenFromTheAmountYouSend => 'Pobierana z wysyłanej kwoty.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Opłata Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Obejmuje twoją zniżkę od znajomego $discount.';
  }

  @override
  String get feeUiUnavailable => 'Niedostępne';

  @override
  String get feeUiEnterAnAmount => 'Wpisz kwotę';

  @override
  String get feeUiCalculating => 'Obliczanie…';

  @override
  String get feeUiUnavailableRetry => 'Niedostępne · Ponów';

  @override
  String get feeUiTotalUnavailable => 'Suma niedostępna';

  @override
  String get feeUiExchangeFeeEstimate => 'Szacowana opłata giełdy';

  @override
  String get feeUiKuteFee => 'Opłata Kute';

  @override
  String get feeUiPolymarketFee => 'Opłata Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Szacowany przychód po opłatach';

  @override
  String get feeUiConversionFeeEstimate => 'Szacowana opłata za wymianę';

  @override
  String get feeUiBridgeWithdrawalFee => 'Opłata za wypłatę przez most';

  @override
  String get feeUiNetworkFee => 'Opłata sieciowa';

  @override
  String get feeUiBitcoinNetworkFee => 'Opłata sieci Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Pokazana na Ledgerze przed podpisaniem';

  @override
  String get feeUiCoveredByRelayer => 'Pokrywa relayer';

  @override
  String get feeUiPaidFee => 'Zapłacona opłata';

  @override
  String get feeUiFeeRebate => 'Zwrot opłaty';

  @override
  String get feeUiPaidTradingFee => 'Zapłacona opłata transakcyjna';

  @override
  String get feeUiNotReportedInActivity => 'Nie wykazano w aktywności';

  @override
  String get feeUiProviderQuote => 'Wycena dostawcy';

  @override
  String get feeUiEntryHistoryUnavailable => 'Historia wejścia niedostępna';

  @override
  String get feeUiEntryCapitalUnavailable => 'Kapitał wejścia niedostępny';

  @override
  String get feeUiAvailableAfterSelling => 'Dostępne po sprzedaży';

  @override
  String get feeUiVsHoldingBitcoin => 'vs trzymanie Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Pozycja vs trzymanie Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Szacunek · dzienne ceny Bitcoin · przed opłatami';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Bieżąca pozycja · dzienne ceny wejścia Bitcoin · przed opłatami';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Lepiej niż trzymanie Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Gorzej niż trzymanie Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Wliczona w wymianę. Mogą też obowiązywać opłaty sieciowe i spread kursowy.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Przy realizacji jako taker. Opłaty makera mogą być niższe.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Ostateczna opłata zależy od ceny realizacji.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Od wartości zrealizowanej transakcji. Ostateczne opłaty mogą się różnić. Zwroty nie są odliczane.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Opłata platformy zależy od rynku. Opłata Kute poniżej.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Obejmuje ewentualną opłatę buildera Kute.';

  @override
  String get feeUiTransferFee => 'Opłata za przelew';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma nie podała wyceny';

  @override
  String get coinLabelHint => 'Nadaj nazwę';

  @override
  String get coinBlockHeight => 'Wysokość bloku';

  @override
  String get coinsEmptyHint =>
      'Monety pojawią się tutaj po synchronizacji portfela.';

  @override
  String get coinLabelsLocal =>
      'Etykiety zostają na tym urządzeniu. Fraza odzyskiwania ich nie przywraca.';

  @override
  String get coinLabelInheritedHint =>
      'Zostaw puste, aby użyć etykiety transakcji.';

  @override
  String get coinLabelSaveFailed =>
      'Nie udało się zapisać etykiety. Spróbuj ponownie.';

  @override
  String get coinAddTransactionLabel => 'Oznacz transakcję';

  @override
  String get coinTransactionLabel => 'Etykieta transakcji';

  @override
  String get coinDetails => 'Szczegóły monety';

  @override
  String get coinAddLabel => 'Oznacz monetę';

  @override
  String get coinLabel => 'Etykieta monety';

  @override
  String get coinOutput => 'Wyjście';

  @override
  String get coinSelection => 'Wybór monet';

  @override
  String get coinSelectionAutomatic => 'Automatyczny';

  @override
  String get coinSelectionHelp =>
      'Wybierz monety do wydania. Nie zaznaczaj żadnej, aby wybrać automatycznie.';

  @override
  String get coinSelectionInsufficient =>
      'Wybrane monety muszą pokryć płatność i opłatę sieciową.';

  @override
  String get feeUiAddFundsToContinue => 'Dodaj środki, aby kontynuować';

  @override
  String get feeUiPriceUnavailable => 'Cena niedostępna';

  @override
  String get feeUiEstimateUnavailable => 'Szacunek niedostępny';

  @override
  String get feeUiVariesByMarket => 'Zależy od rynku';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Dostępne po konfiguracji konta';

  @override
  String get feeUiChooseALargerAmount => 'Wybierz większą kwotę';

  @override
  String get feeUiShownInCashApp => 'Pokazana w Cash App';

  @override
  String get feeUiInsufficientBalance => 'Niewystarczające saldo';

  @override
  String get feeUiUpdatingBalance => 'Aktualizowanie salda';

  @override
  String get feeUiBalanceUnavailable => 'Saldo niedostępne';

  @override
  String get walletImportedConfirmation => 'Portfel zaimportowany';

  @override
  String get errorCopyGeneric => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get errorCopyOffline =>
      'Wygląda na to, że nie masz połączenia. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get errorCopyTimeout => 'Trwało to za długo. Spróbuj ponownie.';

  @override
  String get errorCopyLocked =>
      'Najpierw odblokuj Kute, a potem spróbuj ponownie.';

  @override
  String get errorCopyBusy =>
      'Portfel wciąż się synchronizuje. Spróbuj ponownie za chwilę.';

  @override
  String get errorCopyInsufficientFunds =>
      'Za mało środków na tę kwotę i opłatę sieciową.';

  @override
  String get errorCopyInvalidInput =>
      'Sprawdź wpisane dane i spróbuj ponownie.';

  @override
  String get sendAmountUnitTitle => 'Kwota w';

  @override
  String get sendAmountUnitSubtitle =>
      'Wybierz jednostkę, w której chcesz wpisać kwotę.';

  @override
  String get sendUnitSats => 'Bitcoin, w sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Dolar amerykański';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Real brazylijski';

  @override
  String get currencyNameGbp => 'Funt brytyjski';

  @override
  String get currencyNameChf => 'Frank szwajcarski';

  @override
  String get chartToolTrendLine => 'Linia trendu';

  @override
  String get chartToolLevel => 'Poziom poziomy';

  @override
  String get chartToolRay => 'Promień';

  @override
  String get chartToolRectangle => 'Prostokąt';

  @override
  String get chartToolFibonacci => 'Zniesienie Fibonacciego';

  @override
  String get chartToolText => 'Notatka tekstowa';

  @override
  String get chartToolHorizontalRay => 'Promień poziomy';

  @override
  String get chartToolVerticalLine => 'Linia pionowa';

  @override
  String get chartToolExtendedLine => 'Linia przedłużona';

  @override
  String get chartToolParallelChannel => 'Kanał równoległy';

  @override
  String get chartToolLongPosition => 'Pozycja long';

  @override
  String get chartToolShortPosition => 'Pozycja short';

  @override
  String get chartToolPriceRange => 'Zakres cen';

  @override
  String get chartToolDateRange => 'Zakres dat';

  @override
  String get chartToolDateAndPriceRange => 'Zakres dat i cen';

  @override
  String get chartToolsButton => 'Narzędzia';

  @override
  String get chartStyleTitle => 'Styl wykresu';

  @override
  String get hlAdvancedChart => 'Wykres zaawansowany';

  @override
  String get optionAdvancedChartSub => 'Rysunki i wskaźniki';

  @override
  String get optionAboutMarketSub => 'Statystyki i arkusz zleceń';

  @override
  String get optionAddMarginSub => 'Dalej od likwidacji';

  @override
  String get optionPositionDetailsSub => 'Wielkość, wejście i funding';

  @override
  String optionEndsOn(String date) {
    return 'Koniec $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Zakończono $date';
  }

  @override
  String get optionHowItResolves => 'Jak jest rozstrzygany';

  @override
  String get optionViewMarketSub => 'Wykres i szanse';

  @override
  String get optionPredictionDetailsSub => 'Udziały i zapłacona cena';

  @override
  String get optionProtectSellSub => 'Sprzedaj po swojej cenie';

  @override
  String get chartStyleCandles => 'Świece';

  @override
  String get chartStyleHollow => 'Puste świece';

  @override
  String get chartStyleBars => 'Słupki';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linia';

  @override
  String get chartStyleArea => 'Obszar';

  @override
  String get chartStyleBaseline => 'Linia bazowa';

  @override
  String get chartToolGroupLines => 'Linie';

  @override
  String get chartToolGroupShapes => 'Kształty';

  @override
  String get chartToolGroupPositions => 'Pozycje';

  @override
  String get chartToolGroupMeasure => 'Pomiar';

  @override
  String get chartToolGroupNotes => 'Notatki';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Stuknij wykres, aby umieścić: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Przeciągnij po wykresie, aby narysować: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Przeciągnij uchwyt, aby dopasować. Przeciągnij linię, aby ją przesunąć.';

  @override
  String get chartHintPickTool =>
      'Wybierz narzędzie lub stuknij rysunek, aby go edytować.';

  @override
  String get chartMoveOrderTitle => 'Przesuń zlecenie';

  @override
  String get chartMoveOrderCta => 'Przesuń zlecenie';

  @override
  String chartOrderMoved(String price) {
    return 'Zlecenie przesunięte na $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Nie udało się przesunąć zlecenia. Zostało tam, gdzie było.';

  @override
  String get chartUndo => 'Cofnij';

  @override
  String get chartRedo => 'Ponów';

  @override
  String get chartDelete => 'Usuń rysunek';

  @override
  String get chartMagnet => 'Przyciągaj do cen świec';

  @override
  String get chartNoteHint => 'Dodaj notatkę do wykresu';

  @override
  String get chartEditNote => 'Edytuj notatkę';

  @override
  String get chartNeutralColor => 'Kolor neutralny';

  @override
  String get chartUpColor => 'Zielony';

  @override
  String get chartDownColor => 'Czerwony';

  @override
  String get chartHighlightColor => 'Bursztynowy';

  @override
  String get chartVolume => 'Wolumen';

  @override
  String get chartLogScale => 'Skala log.';

  @override
  String get chartVwapWindow => 'VWAP dla widocznych świec';

  @override
  String get chartIndicators => 'Wskaźniki';

  @override
  String get chartInterval => 'Interwał';

  @override
  String get chartIntervalMinute => '1 minuta';

  @override
  String get chartIntervalMinuteHint => 'Ruchy na żywo';

  @override
  String get chartIntervalFiveMinutes => '5 minut';

  @override
  String get chartIntervalFiveMinutesHint => 'Dzisiejsze wahania';

  @override
  String get chartIntervalFifteenMinutes => '15 minut';

  @override
  String get chartIntervalFifteenMinutesHint => 'Ostatni dzień';

  @override
  String get chartIntervalHour => '1 godzina';

  @override
  String get chartIntervalHourHint => 'Ostatnie kilka dni';

  @override
  String get chartIntervalFourHours => '4 godziny';

  @override
  String get chartIntervalFourHoursHint => 'Ostatnie tygodnie';

  @override
  String get chartIntervalDay => '1 dzień';

  @override
  String get chartIntervalDayHint => 'Ostatnie miesiące';

  @override
  String get chartIntervalWeek => '1 tydzień';

  @override
  String get chartIntervalWeekHint => 'W długim terminie';

  @override
  String get chartSelectTool => 'Zaznacz i edytuj rysunki';

  @override
  String get chartStopDrawing => 'Zakończ rysowanie';

  @override
  String get chartRemoveAllTitle => 'Usuń wszystkie rysunki';

  @override
  String get chartRemoveAllBody =>
      'Wszystkie rysunki na tym wykresie zostaną usunięte. Cofnij przywróci je, dopóki wykres jest otwarty.';

  @override
  String get chartRemoveAllCta => 'Usuń wszystkie';

  @override
  String get portfolioPerformanceUnavailable => 'Wyniki niedostępne';

  @override
  String get portfolioStatRealized => 'Zrealizowane zyski';

  @override
  String get portfolioStatAmountPredicted => 'Kwota prognoz';

  @override
  String get portfolioStatCount => 'Prognozy';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return 'Udziały: $shares po $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Przejrzyj prognozę';

  @override
  String get ledgerBetMaxSpend => 'Maksymalny wydatek';

  @override
  String get ledgerBetMinShares => 'Minimum udziałów przed opłatami';

  @override
  String get ledgerBetWorstPrice => 'Maksymalna cena';

  @override
  String get ledgerBetVerifyCash =>
      'Połącz Ledger, aby zweryfikować saldo Prognoz i otwarte zlecenia.';

  @override
  String get ledgerBetCashUnavailable =>
      'Nie udało się zweryfikować salda Prognoz i otwartych zleceń. Spróbuj ponownie.';

  @override
  String get ledgerBetInsufficientCash =>
      'Ta prognoza przekracza dostępną gotówkę. Najpierw wpłać środki lub udostępnij te, które dotarły.';

  @override
  String get ledgerBetPending =>
      'Poprzednia prognoza jest wciąż potwierdzana. Sprawdź jej status, zanim złożysz kolejną.';

  @override
  String get ledgerBetSubmitted => 'Prognoza wysłana';

  @override
  String get ledgerBetDetailsChanged =>
      'Dane rynku lub konta się zmieniły. Przejrzyj prognozę ponownie.';

  @override
  String get ledgerBetUnavailable =>
      'To konto Ledger nie może jeszcze składać prognoz.';

  @override
  String get ledgerBetCheckStatus => 'Sprawdź status prognozy';

  @override
  String get chartPriceDelayed => 'Cena opóźniona';

  @override
  String get chartMaxLeverage => 'Maksymalna dźwignia';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Twoja inwestycja';

  @override
  String get chartBoughtAt => 'Kupiono po';

  @override
  String get chartSoldAt => 'Sprzedano po';

  @override
  String get chartManage => 'Zarządzaj';

  @override
  String get chartPositionSize => 'Wielkość pozycji';

  @override
  String get chartLeverage => 'Dźwignia';

  @override
  String get chartLiquidationPrice => 'Cena likwidacji';

  @override
  String get chartYouHold => 'Posiadasz';

  @override
  String polyPosIfReaches(String side) {
    return 'Jeśli $side osiągnie';
  }

  @override
  String get polyPosWorthNow => 'Wartość teraz';

  @override
  String get polyPosWorthThen => 'Wartość wtedy';

  @override
  String get polyPosNow => 'Teraz';

  @override
  String polyPosIfWins(String side) {
    return 'Jeśli $side wygra';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Ustaw sprzedaż przy $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'od zakupu po $price';
  }

  @override
  String get polyPosDragHint =>
      'Przeciągnij wskazówkę, aby zobaczyć, ile byłoby warte';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent od $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Twoja śr. $price';
  }

  @override
  String get chartNoData => 'Brak danych wykresu';

  @override
  String get ledgerBetPrepared =>
      'Wydawanie włączone. Przejrzyj prognozę, aby kontynuować.';

  @override
  String get moveAddPredictions => 'Dodaj do Prognoz';

  @override
  String get moveAddInvesting => 'Dodaj do Inwestowania';

  @override
  String get moveWithdrawPredictions => 'Wypłać z Prognoz';

  @override
  String get moveWithdrawInvesting => 'Wypłać z Inwestowania';

  @override
  String get moveBuyBitcoin => 'Kup bitcoin';

  @override
  String get dollarDeposit => 'Wpłata do Dolarów';

  @override
  String get dollarWithdrawal => 'Wypłata dolarów';

  @override
  String get moveSellBitcoin => 'Sprzedaj bitcoin';

  @override
  String get moveTransfer => 'Przenieś pieniądze';

  @override
  String get moveVerb => 'Przenieś';

  @override
  String get moveToBitcoin => 'Przenieś do Bitcoina';

  @override
  String get moveAdd => 'Dodaj';

  @override
  String get moveWithdraw => 'Wypłać';

  @override
  String get moveBuy => 'Kup';

  @override
  String get moveSell => 'Sprzedaj';

  @override
  String get moveFailure =>
      'Nie udało się ukończyć przeniesienia. Sprawdź jego status, zanim spróbujesz ponownie.';

  @override
  String get moveInvestingBalance => 'Twoje saldo Inwestowania';

  @override
  String moveAmountArrived(String amount) {
    return '$amount dotarło na konto wydatków';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount wysłano do $name. Oczekiwanie na potwierdzenie.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcji',
      many: '$count transakcji',
      few: '$count transakcje',
      one: '1 transakcja',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Zezwól na wydatki na prognozy';

  @override
  String get ledgerSummaryContracts => 'Dozwolone kontrakty';

  @override
  String get ledgerPmEnableShareTrading =>
      'Zezwól na sprzedaż i odbiór wygranych';

  @override
  String get feeBitcoinNetwork => 'Sieć Bitcoin';

  @override
  String get feeLightningNetwork => 'Płatność Lightning';

  @override
  String get feePredictions => 'Handel prognozami';

  @override
  String get feeConversion => 'Wymiana walut';

  @override
  String get feeApp => 'Opłata aplikacji';

  @override
  String get feeNoHistory => 'Brak opłat w tym okresie';

  @override
  String get feeTotalPaid => 'Łączne opłaty';

  @override
  String feeShareOfTotal(String share) {
    return '$share% całości';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcji',
      many: '$count transakcji',
      few: '$count transakcje',
      one: '1 transakcja',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Ostatnie minuty: $count';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Poniżej minimalnej wielkości zlecenia.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum to $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Każde zlecenie musi wynosić co najmniej $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount zostanie pobrane z salda Inwestowania.';
  }

  @override
  String get investingThinMarket =>
      'Ten rynek ma teraz niską płynność. Cena może być gorsza od pokazanej.';

  @override
  String get investingFeeApprovalFailed =>
      'Zatwierdzenie opłaty nie zostało ukończone. Spróbuj ponownie.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Nie udało się zweryfikować ustawień opłat Inwestowania. Spróbuj ponownie.';

  @override
  String get investingViewOrders => 'Zobacz zlecenia';

  @override
  String get investingViewPositions => 'Zobacz pozycje';

  @override
  String get investingBought => 'Kupiono';

  @override
  String get investingSold => 'Sprzedano';

  @override
  String get investingBalanceUpdating => 'Saldo zaktualizuje się za chwilę.';

  @override
  String get investingNoFillConfirmed => 'Brak potwierdzonej realizacji';

  @override
  String get investingPartiallyClosed => 'Częściowo zamknięta';

  @override
  String get investingPositionClosed => 'Pozycja zamknięta';

  @override
  String get investingAmountClosed => 'Zamknięta kwota';

  @override
  String get investingExitPrice => 'Cena wyjścia';

  @override
  String get investingProfitBeforeCosts =>
      'Zysk / strata (przed opłatami i fundingiem)';

  @override
  String get investingStillOpen => 'Nadal otwarta';

  @override
  String get investingOrderAccepted => 'Zlecenie złożone';

  @override
  String get investingCloseOrderAccepted => 'Zlecenie zamknięcia złożone';

  @override
  String get investingOrderPendingFill =>
      'Zlecenie zostało przyjęte. Może być realizowane stopniowo. Możesz je przejrzeć lub anulować w Inwestowaniu.';

  @override
  String get investingCurrentPrice => 'Bieżąca cena';

  @override
  String get investingInsufficientBalance =>
      'Za mało środków na tę transakcję.';

  @override
  String get investingTradeRejected =>
      'Giełda odrzuciła to żądanie. Przejrzyj zlecenia, zanim spróbujesz ponownie.';

  @override
  String get investingSubmissionUnknown =>
      'Giełda nie potwierdziła wyniku. Sprawdź zlecenia i saldo, zanim spróbujesz ponownie.';

  @override
  String get betConfirmingWithVenue => 'Potwierdzanie w Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Potwierdzanie na giełdzie…';

  @override
  String get investingOrderNotPlaced =>
      'To zlecenie nie zostało zrealizowane. Nic nie zostało złożone.';

  @override
  String get investingApprovalExpired =>
      'Zatwierdzenie wygasło. Przejrzyj transakcję i zatwierdź ją ponownie.';

  @override
  String investingLeverageCapped(int max) {
    return 'W twoim regionie Kute ogranicza dźwignię do ${max}x.';
  }

  @override
  String get investingMarginMode => 'Tryb depozytu';

  @override
  String get investingCrossMargin => 'Wspólne saldo';

  @override
  String get investingIsolatedMargin => 'Osobne saldo';

  @override
  String get investingReturnOnInvestment => 'Zwrot z inwestycji';

  @override
  String get investingCollateral => 'Zabezpieczenie';

  @override
  String get investingFundingPaid => 'Zapłacony funding';

  @override
  String get investingFundingReceived => 'Otrzymany funding';

  @override
  String get investingDepositsUnavailable =>
      'Wpłaty do Inwestowania są chwilowo niedostępne';

  @override
  String get investingWithdrawalsUnavailable =>
      'Wypłaty z Inwestowania są chwilowo niedostępne';

  @override
  String get betReceiptCost => 'Koszt';

  @override
  String get betReceiptPayout => 'Wypłata w razie wygranej';

  @override
  String get betReceiptUpdating => 'Ostateczne kwoty są aktualizowane.';

  @override
  String get betViewPrediction => 'Zobacz prognozę';

  @override
  String get betSaleProceeds => 'Przychód przed opłatami';

  @override
  String get betSaleReturn => 'Szacowany zysk / strata przed opłatami';

  @override
  String get betAddFundsToPredict => 'Dodaj środki, aby prognozować';

  @override
  String get betMarketNotReady =>
      'Ten rynek nie jest jeszcze otwarty. Spróbuj ponownie za chwilę.';

  @override
  String get betSaleNoBuyers =>
      'Nikt teraz nie kupuje tego wyniku. Możesz poczekać lub zatrzymać udziały.';

  @override
  String get betSaleTooThin =>
      'Za mało kupujących po tej cenie. Spróbuj mniejszej kwoty lub poczekaj.';

  @override
  String get betSaleBalanceChanged =>
      'Dostępne udziały się zmieniły. Odśwież pozycję i przejrzyj ponownie.';

  @override
  String get betMarketEndedReview =>
      'Ten rynek się zakończył. Odśwież pozycję, aby zobaczyć dostępne akcje.';

  @override
  String get betApprovalRefresh =>
      'Nie udało się zweryfikować zatwierdzenia. Przejrzyj akcję ponownie.';

  @override
  String get betActionNotCompleted =>
      'Ta akcja nie została ukończona. Sprawdź saldo i aktywność, zanim spróbujesz ponownie.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Akcje';

  @override
  String get investingCommodities => 'Surowce';

  @override
  String get investingIndices => 'Indeksy';

  @override
  String get investingPrelaunch => 'Przed debiutem';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Niska płynność';

  @override
  String get investingStats => 'Statystyki';

  @override
  String investingAboutMarket(String name) {
    return 'O $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Przy obecnej stawce utrzymanie tej pozycji kosztuje około $amount dziennie.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Przy obecnej stawce ta pozycja otrzymuje około $amount dziennie, ale może to zmienić się w koszt.';
  }

  @override
  String get investingCancelled => 'Zlecenie anulowane';

  @override
  String get investingAllCancelled => 'Zlecenia anulowane';

  @override
  String get investingRecurringStopped => 'Zlecenie zatrzymane';

  @override
  String get investingCancelUnconfirmed =>
      'Anulowanie nie jest potwierdzone. Sprawdź otwarte zlecenia, zanim spróbujesz ponownie.';

  @override
  String get investingOrderType => 'Typ zlecenia';

  @override
  String get investingReference => 'Referencja zlecenia';

  @override
  String get investingCloseRemainderNote =>
      'Saldo zaktualizuje się za chwilę. Sprawdź otwarte zlecenia pod kątem pozostałego zlecenia zamknięcia.';

  @override
  String get betSalePending => 'Status sprzedaży oczekuje';

  @override
  String get betSalePendingDetail =>
      'Realizacja nie jest jeszcze potwierdzona. Sprawdź pozycje i otwarte zlecenia, zanim spróbujesz ponownie.';

  @override
  String get betClaimUpdating =>
      'Odbiór potwierdzony. Zaksięgowana kwota jest aktualizowana.';

  @override
  String get betClaimAdded => 'Dodano do salda Prognoz.';

  @override
  String get investingCancellationIncomplete =>
      'Nie udało się zidentyfikować części zleceń. Nic nie zostało anulowane. Odśwież zlecenia i spróbuj ponownie.';

  @override
  String get investingOrderCount => 'Zlecenia';

  @override
  String get investingCancellationDetails =>
      'Kwoty już zrealizowane pozostają na koncie.';

  @override
  String get betPreviousOrderChecked =>
      'Poprzednie zlecenie sprawdzone. Przejrzyj zlecenia i saldo, zanim przejdziesz dalej.';

  @override
  String get walletPortfolioAction => 'Portfolio';

  @override
  String get seeFullPortfolioAndActivity => 'Zobacz całe portfolio i aktywność';

  @override
  String get walletActionsWalletChanged =>
      'Portfel się zmienił. Otwórz menu akcji ponownie, aby kontynuować.';

  @override
  String get ledgerBuilderReviewEach =>
      'Przejrzyj każdą prognozę na Ledgerze. Konfiguracja lub niepewne wysłanie wstrzymuje portfolio.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Połącz Ledgera, aby zweryfikować dostępne środki.';

  @override
  String get builderRunPaused =>
      'Portfolio wstrzymane. Przejrzyj status powyżej, zanim przejdziesz dalej.';

  @override
  String get builderRunReviewRemaining => 'Przejrzyj pozostałe prognozy';

  @override
  String get builderRunSummary => 'Zlecenia z portfolio';

  @override
  String get builderOrderStatusPending =>
      'Status zlecenia oczekuje. Sprawdź go, zanim przejdziesz dalej.';

  @override
  String get investingTwapPending =>
      'Poprzednie zlecenie czasowe może już działać. Nowe zlecenia czasowe są zablokowane, dopóki jego status nie będzie znany. Sprawdź konto Hyperliquid, zanim przejdziesz dalej.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Poprzednie zlecenie czasowe zostało przyjęte. Nie wysłano nowego zlecenia. Przejrzyj konto, zanim złożysz kolejne.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Poprzednie zlecenie czasowe nie zostało przyjęte. Nie wysłano nowego zlecenia. Przejrzyj zlecenie, zanim spróbujesz ponownie.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Okno poprzedniego zlecenia czasowego się zakończyło, a jego wynik nie został potwierdzony. Nie wysłano nowego zlecenia. Sprawdź realizacje na koncie Hyperliquid, zanim złożysz kolejne.';

  @override
  String get investingTotal => 'Inwestowanie łącznie';

  @override
  String get predictionsTotal => 'Prognozy łącznie';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount w otwartych zleceniach';
  }

  @override
  String get portfolioTabOpen => 'Otwarte';

  @override
  String get portfolioTabOrders => 'Zlecenia';

  @override
  String get portfolioTabStatistics => 'Statystyki';

  @override
  String get portfolioBalanceDollars => 'Dolary';

  @override
  String get portfolioRebalance => 'Zrównoważ';

  @override
  String get portfolioRebalanceMoving => 'Przenoszenie do USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Przenoszenie do USDB… potrwa kilka minut';

  @override
  String get portfolioRebalanceHeldOrders =>
      'Zablokowane przez otwarte zlecenia';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Zatrzymane jako depozyt dla otwartych pozycji';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Poniżej minimum do przeniesienia';

  @override
  String get portfolioRebalanceNotNow =>
      'Nie udało się teraz przenieść. Stuknij Zrównoważ, aby spróbować ponownie.';

  @override
  String get sendMoreThanAvailable => 'To więcej, niż masz dostępne.';

  @override
  String get receiveRequestAmount => 'Poproś o kwotę';

  @override
  String get sendRecentRecipients => 'Ostatni';

  @override
  String get sendClipboardAddressFound =>
      'W schowku znaleziono adres. Użyć go?';

  @override
  String get useIt => 'Użyj';

  @override
  String get sendFailedTitle => 'Płatność nie została wysłana';

  @override
  String get scannerCameraAccessOff =>
      'Dostęp do aparatu jest wyłączony. Otwórz Ustawienia, aby go włączyć.';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get sendChooseAccountFirst =>
      'Przed wysłaniem wybierz dostępne konto.';

  @override
  String get sendWaitForFee =>
      'Poczekaj na opłatę sieciową, a potem przejrzyj płatność.';

  @override
  String get sendFeeEstimateFailed =>
      'Nie udało się oszacować opłaty sieciowej.';

  @override
  String get lightningInvoiceMemo => 'Płatność dla użytkownika Kute';

  @override
  String get sendEstimatedNetworkFee => 'Szacowana opłata sieciowa';

  @override
  String get searchInvestmentsHint => 'Szukaj inwestycji';

  @override
  String get searchPredictionsHint => 'Szukaj prognoz';

  @override
  String get assetDollars => 'Dolary';

  @override
  String get moveSourceDollarsSubtitle => 'Zapłać saldem w Dolarach';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Trzymaj $device w pobliżu i odblokowany.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Odblokuj Jade';

  @override
  String get hwSignUnlockJadeBody => 'Wpisz PIN na urządzeniu.';

  @override
  String get hwSignReadyTitle => 'Gotowe do wysłania';

  @override
  String get hwSignReadyBody =>
      'Urządzenie podpisało transakcję. Nic nie opuści portfela, dopóki nie wyślesz.';

  @override
  String get hwSignSendingTitle => 'Wysyłanie płatności';

  @override
  String get hwSignSendingBody =>
      'To potrwa kilka sekund. Nie zamykaj aplikacji.';

  @override
  String get usdSendTitle => 'Wyślij dolary';

  @override
  String get usdSendPickCoin =>
      'Wybierz, co otrzyma odbiorca. Twoje dolary zostaną zamienione przy wysyłce.';

  @override
  String get usdSendAddressHint => 'Wklej adres odbiorcy';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'To nie jest adres w sieci $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Cele wciąż się wczytują. Spróbuj ponownie za chwilę.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Brak dostępnych celów. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String usdSendMinimum(String amount) {
    return 'Najmniejsza kwota do wysłania to $amount.';
  }

  @override
  String get usdSendNotEnough => 'Nie masz tylu dolarów.';

  @override
  String get usdSendFailed =>
      'Nie udało się wysłać. Twoje dolary nie zostały przeniesione.';

  @override
  String get receiveOneOffTag => 'jedna płatność';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Wygasa za $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Spóźnione wpłaty mogą otrzymać inną cenę.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Zła moneta lub sieć? Możesz stracić pieniądze.';

  @override
  String get receiveOneOffNewAddress => 'Uzyskaj nowy adres';

  @override
  String get usdFlowStepCoin => 'Wybierz monetę';

  @override
  String get usdSendAmountSubtitle => 'Ile dolarów wysyłasz?';

  @override
  String get usdReceiveTitle => 'Odbierz dolary';

  @override
  String get usdReceivePickCoin =>
      'Wybierz, co ktoś ci wysyła. Trafi to do Dolarów.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Monety wciąż się wczytują. Spróbuj ponownie za chwilę.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Brak dostępnych monet. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get usdReceiveShareStep => 'Udostępnij';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Wysyłaj na ten adres tylko $asset w sieci $network.';
  }

  @override
  String get usdReceiveCreating => 'Konfigurowanie adresu.';

  @override
  String get receiveAlsoAccepts => 'Przyjmuje też';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Monety wciąż się wczytują. Spróbuj ponownie za chwilę.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Wybierz, co ktoś ci wysyła. Dotrze jako bitcoin.';

  @override
  String get receivePickNetwork => 'Jaka sieć?';

  @override
  String get betAdvancedSale => 'Sprzedaż zaawansowana';

  @override
  String get betSaleStatusChecked => 'Status sprzedaży sprawdzony';

  @override
  String get betSaleStatusCheckedDetail =>
      'Przejrzyj pozycje i otwarte zlecenia, aby zobaczyć wynik sprzedaży.';

  @override
  String get betSoldConfirming => 'Sprzedano · potwierdzanie';

  @override
  String get betSaleNotMatched =>
      'Po Twojej cenie nie było już kupujących, więc nic nie zostało sprzedane. Twoje udziały są bezpieczne.';

  @override
  String get betSaleFailedOnChain =>
      'Sprzedaż została dopasowana, ale nie przeszła w sieci. Udziały nadal należą do Ciebie.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Sprzedano $sold z $total udziałów po $price. $remaining udziałów nadal czeka na sprzedaż po Twojej cenie.';
  }

  @override
  String get betSaleSettlingNote =>
      'Rozliczanie w sieci. Saldo zaktualizuje się za chwilę.';

  @override
  String get betPlacingPrediction => 'Składanie prognozy…';

  @override
  String get betMatchedConfirming => 'Dopasowano · potwierdzanie';

  @override
  String get betSettingUpWallet => 'Konfigurowanie portfela prognoz…';

  @override
  String get betSetupSlow =>
      'Twoje konto Prognoz jest jeszcze konfigurowane. Może to potrwać minutę. Spróbuj ponownie za chwilę.';

  @override
  String get betSetupFailed =>
      'Nie udało się dokończyć konfiguracji konta Prognoz. Twoje pieniądze są bezpieczne. Spróbuj ponownie.';

  @override
  String get betVenueBalanceRefused =>
      'Za mało środków lub zgody dla tego rynku. Twoje pieniądze są bezpieczne. Spróbuj mniejszej kwoty.';

  @override
  String get betVenueSettling =>
      'Polymarket wciąż rozlicza wcześniejszą transakcję na twoim saldzie. Twoje pieniądze są bezpieczne. Spróbuj ponownie za chwilę.';

  @override
  String get betDepositStillConverting =>
      'Twoja wpłata jest jeszcze przygotowywana do użycia. Spróbuj ponownie za chwilę.';

  @override
  String get betPreviousStillPlacing =>
      'Twoja ostatnia prognoza jest jeszcze składana. Sprawdź jej status za chwilę.';

  @override
  String get betApprovingSpend => 'Zatwierdzanie…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Kupiono $bought z $total udziałów po $price. Po Twojej cenie nie było więcej sprzedających, więc reszty nie kupiono.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Sprzedano $sold z $total udziałów po $price. Po Twojej cenie nie było więcej kupujących, więc reszty nie sprzedano.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Kupiono $bought z $total udziałów po $price. Reszta czeka po Twojej cenie w Otwartych zleceniach.';
  }

  @override
  String get betBuyNotMatched =>
      'Po Twojej cenie nie było już sprzedających, więc nic nie kupiono. Twoje pieniądze nie zostały wydane.';

  @override
  String get betBuyFailedOnChain =>
      'Prognoza została dopasowana, ale nie przeszła w sieci. Twoje pieniądze nie zostały wydane.';

  @override
  String get sendAlsoSendsTo => 'Wysyła też do';

  @override
  String get ledgerSellOrderType => 'Typ zlecenia';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Te warunki są stałe. Ledger sprawdza i podpisuje dokładnie to zlecenie.';

  @override
  String get betSharesToSell => 'Udziały do sprzedaży';

  @override
  String get betPricePerShare => 'Cena za udział';

  @override
  String get betOrderDuration => 'Czas trwania';

  @override
  String get betUntilCanceled => 'Do anulowania';

  @override
  String get advancedFillsNow => 'Realizuje się od razu';

  @override
  String get advancedRests => 'Czeka w arkuszu';

  @override
  String get betLimitOrderFilled => 'Zlecenie z limitem zrealizowane';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Kupiono $shares udziałów $outcome po $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Wybierz cenę w krokach co $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Wybierz cenę od $low do $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Najmniejsze zlecenie tutaj to $count udziałów.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count udziałów w otwartych zleceniach';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Do sprzedaży wolnych jest tylko $count udziałów. Reszta jest w twoich otwartych zleceniach.';
  }

  @override
  String get ordersCancelAllTitle => 'Anulować wszystkie zlecenia?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To usunie otwarte zlecenia ($count):',
      one: 'To usunie 1 otwarte zlecenie:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Zachowaj zlecenia';

  @override
  String get betOrderTypeRow => 'Typ zlecenia';

  @override
  String get betReservedRow => 'Zarezerwowano';

  @override
  String get betProceedsToPredictions => 'Do Prognoz';

  @override
  String get betYourPosition => 'Twoja pozycja';

  @override
  String get betAdvancedSaleSellingAll => 'Sprzedajesz całą pozycję';

  @override
  String get moveWithdrawDestinationHint =>
      'Wybierz, co trafi na konto wydatków.';

  @override
  String get moveDestDollarsSubtitle => 'Na twoje saldo w Dolarach';

  @override
  String get moveConversionOngoing => 'Wymiana w toku';

  @override
  String get quotedReceiveExpired =>
      'Ten adres wygasł. Nie wysyłaj kolejnej płatności. Jeśli już zapłacono, sprawdź Aktywność.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Oczekiwana kwota do otrzymania: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Twoje konto się zmieniło. Zamknij to i zacznij od nowa.';

  @override
  String get onetimeRefundAddressTitle => 'Adres zwrotny';

  @override
  String get optionalLabel => 'Opcjonalnie';

  @override
  String get quotedReceiveReturnsTo => 'Zwrot na';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Zwrócono na $address w sieci $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Potwierdź wypłatę $amount z opłatą sieciową do $fee. Maksymalne obciążenie: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Nie udało się sprawdzić opłaty za aktywację w sieci. Spróbuj ponownie.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Opłata za aktywację w sieci się zmieniła. Przejrzyj tę wypłatę ponownie.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Zostaw 1 USDC na opłatę za aktywację w sieci i spróbuj ponownie.';

  @override
  String get salProgressPreparing => 'Przygotowuję odpowiedź…';

  @override
  String get salProgressReading => 'Czytam pytanie…';

  @override
  String get salProgressConnecting => 'Łączę szczegóły…';

  @override
  String get salProgressWriting => 'Ubieram to w słowa…';

  @override
  String get salProgressChecking => 'Sprawdzam szczegóły…';

  @override
  String get receiveOwnRefundAddress =>
      'Do zwrotów użyj adresu własnego portfela, który nie wymaga memo ani tagu.';

  @override
  String get standingDepositsRefund => 'Poproś o zwrot';

  @override
  String get standingDepositsRefundRequested =>
      'Zwrot zlecony. Jeszcze nie został wysłany.';

  @override
  String get standingDepositsRefundNote =>
      'Zwróć tę wpłatę na adres w sieci źródłowej, który kontrolujesz. Mogą obowiązywać opłaty sieciowe.';

  @override
  String get standingDepositsOperatorRefund =>
      'Zwrot tej wpłaty wymaga pomocy dostawcy.';

  @override
  String get standingDepositsUnknownRefund =>
      'Status zwrotu jest sprawdzany. Nie wysyłaj kolejnego żądania.';

  @override
  String get activityNeedsReturn => 'Wymaga zwrotu';

  @override
  String get activityReturnRequested => 'Zwrot zlecony';

  @override
  String get betOrderAcceptedPendingFill =>
      'Zlecenie przyjęte. Sprawdź realizację w pozycjach i otwartych zleceniach.';

  @override
  String get betAccountUnavailable =>
      'Nie udało się zweryfikować konta Prognoz. Odśwież Prognozy i spróbuj ponownie.';

  @override
  String get betConnectionUnavailable =>
      'Brak połączenia z Polymarket. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get betConnectionSlowNotSent =>
      'Twoje połączenie jest wolne i to zlecenie nie zostało złożone.';

  @override
  String get betFeesUnavailable =>
      'Nie udało się zweryfikować opłat transakcyjnych. Odśwież szacunek i spróbuj ponownie.';

  @override
  String get betMarketUnavailable =>
      'Ten rynek nie jest gotowy na to zlecenie. Odśwież rynek i spróbuj ponownie.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket odrzucił format zlecenia. Nie złożono zlecenia.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Za mało dostępnych udziałów po tej cenie. Spróbuj mniejszej kwoty lub poczekaj.';

  @override
  String get betSideMismatchStopped =>
      'Zlecenie nie zgadzało się z wybraną stroną, więc nic nie zostało złożone. Sprawdź swój wybór i spróbuj ponownie.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Po tej cenie można teraz zrealizować do $amount. Nic nie zostało kupione. Spróbuj tej kwoty lub mniejszej.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cena wzrosła do $price, powyżej twojego limitu $limit, więc nic nie zostało kupione. Spróbuj ponownie po nowej cenie.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Do $price za udział';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Ponów po $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cena spadła do $price, poniżej twojego limitu $limit, więc nic nie zostało sprzedane. Spróbuj ponownie po nowej cenie.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Inwestowanie i Prognozy';

  @override
  String get walletsEvmKey => 'Klucz Inwestowania i Prognoz';

  @override
  String get walletsInvestingAccount => 'Konto Inwestowania';

  @override
  String get walletsInvestingAccountNote =>
      'Twoje środki Inwestowania na Hyperliquid są pod tym adresem. To adres twojego klucza Inwestowania i Prognoz. Można go bezpiecznie udostępnić. Nie daje dostępu do środków.';

  @override
  String get walletsPredictionsWallet => 'Portfel Prognoz';

  @override
  String get walletsPredictionsWalletNote =>
      'Twoje środki Prognoz są w tym smart wallecie na Polymarket, kontrolowanym twoim kluczem Inwestowania i Prognoz. Można go bezpiecznie udostępnić. Nie daje dostępu do środków.';

  @override
  String get walletsEvmNotSetUp => 'Jeszcze nieskonfigurowane';

  @override
  String get walletsEvmFormatStandard => 'Standardowy format';

  @override
  String get walletsEvmFormatLegacy => 'Starszy format';

  @override
  String get walletsPrivateKey => 'Klucz prywatny';

  @override
  String get walletsPrivateKeyWarning =>
      'Każdy, kto ma ten klucz, kontroluje twoje środki Inwestowania i Prognoz. Nigdy go nie udostępniaj.';

  @override
  String get walletsShowPrivateKey => 'Pokaż klucz';

  @override
  String get walletsPrivateKeyCopied =>
      'Klucz skopiowany. Schowek zostanie wyczyszczony za 60 sekund.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Nie udało się odczytać klucza. Spróbuj ponownie.';

  @override
  String get settingsNotifications => 'Powiadomienia';

  @override
  String get settingsNotificationsOn => 'Włączone';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Wyłączone · Stuknij, aby włączyć';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Wyłączone · Włącz w Ustawieniach urządzenia';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Włącz powiadomienia dla Kute w aplikacji Ustawienia na urządzeniu.';

  @override
  String get buyUnavailableTitle => 'Zakup niedostępny';

  @override
  String get buyUnavailableBody =>
      'Obecnie żaden dostawca zakupu nie jest dostępny.';

  @override
  String get capabilityComingSoon => 'Już wkrótce.';

  @override
  String get capabilityRegionRestricted =>
      'Ta funkcja jest ograniczona w regionie, w którym wydaje się być twoje połączenie internetowe. Jeśli nie jesteś w tym miejscu, sprawdź ustawienia VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Zaktualizuj Kute do najnowszej wersji, aby korzystać z tej funkcji.';

  @override
  String get capabilityDeviceRestricted =>
      'Ta funkcja nie jest dostępna na tym urządzeniu.';

  @override
  String get capabilityAccountRestricted =>
      'Ta funkcja nie jest jeszcze dostępna dla twojego konta.';

  @override
  String get capabilityCountryUnknown =>
      'Kute nie może zweryfikować twojego regionu. Spróbuj ponownie.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute nie może sprawdzić dostępności. Spróbuj ponownie.';

  @override
  String get capabilityOfflineGrace =>
      'Nie można teraz połączyć się z Kute. To jest nadal dostępne na podstawie Twojego ostatniego sprawdzenia.';

  @override
  String get capabilityUnavailable =>
      'Ta funkcja jest obecnie niedostępna w Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Dźwignia powyżej ${maxLeverage}x nie jest dostępna w twoim regionie.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider jest ograniczony w regionie, w którym wydaje się być twoje połączenie internetowe. Jeśli nie jesteś w tym miejscu, sprawdź ustawienia VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Nie można zweryfikować dostępności u $provider. Spróbuj ponownie.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Handel nie jest dostępny w twoim regionie.';

  @override
  String get gateNotAvailableFromConnection =>
      'Niedostępne przy tym połączeniu';

  @override
  String get gatePredictionsUnavailable => 'Prognozy niedostępne';

  @override
  String get gateInvestingUnavailable => 'Inwestowanie niedostępne';

  @override
  String get capabilityRegionTitle => 'Niedostępne w twoim regionie';

  @override
  String get capabilityNotAvailableNow => 'Obecnie niedostępne';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Niedostępne w $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Jeśli nie jesteś w tym miejscu, sprawdź ustawienia VPN.';

  @override
  String get checkConnection => 'Sprawdź połączenie';

  @override
  String get gateUnavailableTitle => 'Niedostępne';

  @override
  String get ledgerInvestingUnavailable =>
      'Inwestowanie z Ledgerem jest obecnie niedostępne.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prognozy z Ledgerem są obecnie niedostępne.';

  @override
  String get salActionUnavailable => 'Ta akcja jest niedostępna.';

  @override
  String get salPredictionMarketUnavailable =>
      'Ten rynek prognoz jest niedostępny.';

  @override
  String get salMarketUnavailable => 'Ten rynek jest niedostępny.';

  @override
  String get salOpenFromOrder => 'Otwórz Sala ze zlecenia, aby użyć tej opcji.';

  @override
  String get salCouldNotOpenMarket =>
      'Nie udało się otworzyć rynku. Spróbuj ponownie.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nieobsługiwany lub nieprawidłowy format adresu';

  @override
  String get errorCopyDepositTermsChanged =>
      'Warunki wpłaty się zmieniły. Spróbuj ponownie.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Warunki wpłat wielokrotnych się zmieniły. Użyj jednorazowego adresu wpłaty.';

  @override
  String get errorCopyFeesUnavailable =>
      'Nie udało się wczytać opłat. Spróbuj ponownie.';

  @override
  String get errorCopyWalletNameLength =>
      'Wpisz nazwę portfela o długości do 60 znaków.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Wybierz obsługiwany typ adresu Bitcoin.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Wpisz prawidłową 12-wyrazową frazę odzyskiwania.';

  @override
  String get feeUiEstimatedFees => 'Szacowane opłaty';

  @override
  String get feeUiNetworkActivation => 'Aktywacja w sieci';

  @override
  String get feeUiNetworkActivationUpTo => 'Aktywacja w sieci (do)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Ustawienia opłat niedostępne';

  @override
  String get fillExecutionPrice => 'Cena realizacji';

  @override
  String get fillDirection => 'Kierunek';

  @override
  String get fillId => 'ID realizacji';

  @override
  String get ledgerTotalWithdrawal => 'Łączna wypłata';

  @override
  String get hlFillLiquidated => 'Pozycja zlikwidowana';

  @override
  String get hlFillBoughtAsset => 'Kupiono aktywo';

  @override
  String get hlFillSoldAsset => 'Sprzedano aktywo';

  @override
  String get hlFillOpened => 'Otwarto pozycję';

  @override
  String get hlFillClosed => 'Zamknięto pozycję';

  @override
  String get hlFillReversed => 'Odwrócono pozycję';

  @override
  String get hlFillAdded => 'Zwiększono pozycję';

  @override
  String get hlFillReduced => 'Zmniejszono pozycję';

  @override
  String get hlFillTradeFilled => 'Transakcja zrealizowana';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowego powiadomienia',
      many: '$count nowych powiadomień',
      few: '$count nowe powiadomienia',
      one: '1 nowe powiadomienie',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Twoje powiadomienia';

  @override
  String get notificationsLoadFailedRetry =>
      'Nie udało się wczytać powiadomień. Ponów';

  @override
  String get notificationsEmpty =>
      'Tu pojawią się rozliczone prognozy i zamknięte transakcje.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Nie udało się odświeżyć transakcji. Ponów';

  @override
  String poweredByProvider(String provider) {
    return 'Obsługiwane przez $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Ciężko pracujemy, aby $title trafiło do Kute. Bądź na bieżąco!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount w drodze · wpłata w toku';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount wychodzi · wypłata w toku';
  }

  @override
  String get btcPredictPriceToBeat => 'Cena do pobicia';

  @override
  String get liveBadge => 'Na żywo';

  @override
  String get addWalletCreateNew => 'Utwórz nowy portfel';

  @override
  String get addWalletCreateNewSubtitle =>
      'Natychmiastowa konfiguracja do codziennych wydatków.';

  @override
  String get addWalletRecover => 'Odzyskaj portfel';

  @override
  String get addWalletRecoverSubtitle => 'Przywróć za pomocą 12/24 słów seed.';

  @override
  String get addWalletSeedSignerSubtitle => 'Odizolowany sygnatariusz DIY';

  @override
  String get addWalletKruxSubtitle => 'Odizolowany sygnatariusz open source';

  @override
  String get addWalletOther => 'Inny portfel';

  @override
  String get addWalletOtherSubtitle => 'Kod QR, plik lub wklejenie';

  @override
  String get addWalletTrackSubtitle =>
      'Obserwuj dowolny adres Bitcoin (tylko podgląd).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importuj $device';
  }

  @override
  String get addWalletImportWallet => 'Importuj portfel';

  @override
  String get btcSetupSubtitle => 'Utwórz nowy portfel lub przywróć istniejący.';

  @override
  String get btcSetupCreateSubtitle =>
      'Osobny portfel z nową 12-wyrazową frazą odzyskiwania.';

  @override
  String get btcSetupRecoverTitle => 'Odzyskaj z 12 słów';

  @override
  String get btcSetupRecoverSubtitle =>
      'Przywróć portfel Bitcoin za pomocą jego frazy odzyskiwania.';

  @override
  String get btcSetupUnlockFirst => 'Odblokuj Kute, zanim dodasz portfel.';

  @override
  String get btcSetupCreateFailed =>
      'Nie udało się utworzyć portfela Bitcoin. Sprawdź nazwę i spróbuj ponownie.';

  @override
  String get btcSetupCreateTitle => 'Utwórz portfel Bitcoin';

  @override
  String get btcSetupCreateBody =>
      'Wysyłaj i odbieraj Bitcoin z osobną 12-wyrazową frazą odzyskiwania.';

  @override
  String get btcSetupBackupTitle => 'Zapisz swoje 12 słów';

  @override
  String get btcSetupBackupBody =>
      'Zapisz je w bezpiecznym miejscu. Są potrzebne do odzyskania tego portfela.';

  @override
  String get btcSetupCreateOrRecover => 'Utwórz lub odzyskaj z 12 słów';

  @override
  String get kuteTagline01 =>
      'Stary system nie powstał dla ciebie. Więc zbudowaliśmy nowy.';

  @override
  String get kuteTagline02 =>
      'Oni skomplikowali pieniądze. My je uprościliśmy.';

  @override
  String get kuteTagline03 =>
      'Nie potrzebujesz pozwolenia, by budować majątek.';

  @override
  String get kuteTagline04 =>
      'Twoje pieniądze. Twoja przyszłość. Twoje zasady.';

  @override
  String get kuteTagline05 =>
      'Posiadaj trochę dziś. Posiadaj swoją przyszłość jutro.';

  @override
  String get kuteTagline06 =>
      'Przestań wynajmować swoją przyszłość. Zacznij ją posiadać.';

  @override
  String get kuteTagline07 => 'Przyszłość należy do tych, którzy ją budują.';

  @override
  String get kuteTagline08 => 'Nie jesteś w tyle. Dopiero zaczynasz.';

  @override
  String get kuteTagline09 => 'Wielkie rzeczy zaczynają się od małych.';

  @override
  String get kuteTagline10 =>
      'Najtrudniej jest zacząć. Ten krok masz już za sobą.';

  @override
  String get kuteTagline11 => 'Lepsze dni nie przyjdą same. Ty je budujesz.';

  @override
  String get kuteTagline12 =>
      'Najlepszy moment na start był wczoraj. Drugi najlepszy jest teraz.';

  @override
  String get splashTagline => 'Zmiana zaczyna się od ciebie';

  @override
  String get shareCodeTitle => 'Zapraszaj znajomych, zarabiajcie razem';

  @override
  String get shareCodeStartUsing => 'Zacznij korzystać z Kute';

  @override
  String get shareCodeSettingUp => 'Tworzenie twojego kodu…';

  @override
  String get shareCodeTimedOut =>
      'Twój kod jest tworzony. Znajdziesz go w każdej chwili w Ustawienia → Program poleceń.';

  @override
  String get referrerCaptureInvalid =>
      'Nie udało się zweryfikować kodu zaproszenia. Wpisz go ręcznie, jeśli go masz.';

  @override
  String get referrerCodeNotFound =>
      'Nie znaleziono tego kodu. Sprawdź go ze znajomym.';

  @override
  String get referrerCodeNetwork =>
      'Nie udało się zweryfikować kodu. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Zaproszenie partnera $tier';
  }

  @override
  String get referrerGotCode => 'Masz kod od znajomego?';

  @override
  String get referrerCodeAdded => 'Kod dodany';

  @override
  String get referrerAddLater =>
      'Możesz go też dodać później w Ustawienia → Program poleceń (w ciągu 7 dni).';

  @override
  String get referrerSkip => 'Pomiń, nie mam kodu';

  @override
  String get recoverBtcFailed =>
      'Nie udało się odzyskać portfela Bitcoin. Sprawdź 12 słów i spróbuj ponownie.';

  @override
  String get recoverOriginalAddressType => 'Pierwotny typ adresu';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Wybierz typ używany przez przywracany portfel.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresy zaczynają się od $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Utworzono $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Znaleziono na tym urządzeniu. Przed przywróceniem sprawdź, czy saldo wygląda prawidłowo.';

  @override
  String get recoverOlderVersionSection =>
      'Ze starszej wersji na tym telefonie';

  @override
  String get recoverOlderVersionWallet => 'Portfel ze starszej wersji';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Otwiera się PIN-em używanym w tej wersji';

  @override
  String get recoverOlderVersionIcloud => 'Zapisane w pęku kluczy iCloud';

  @override
  String get recoverOlderVersionEnterPin => 'Wpisz PIN używany w tej wersji';

  @override
  String get recoverOlderVersionFailed => 'Nie udało się przywrócić tej kopii.';

  @override
  String get restoreRescueOfferBody =>
      'Kopie Twoich portfeli ze starszej wersji Kute wciąż są na tym telefonie. Użyć ich zamiast zaczynać od nowa?';

  @override
  String get restoreRescueOfferConfirm => 'Użyj zapisanych kopii';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Potwierdź, aby otworzyć $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Utwórz nowy portfel';

  @override
  String get btcSetupWalletNameHint => 'Nazwa portfela';

  @override
  String get salControlUnavailable =>
      'Ta opcja nie jest dostępna na tym ekranie.';

  @override
  String get salChatWith => 'Czat z Salem';

  @override
  String get salUnavailable => 'Sal jest teraz niedostępny.';

  @override
  String get salDisclaimer =>
      'Rzeczowe informacje AI. To nie jest porada inwestycyjna.';

  @override
  String get salAskQuestionHint => 'Zadaj pytanie';

  @override
  String get salStopResponse => 'Zatrzymaj odpowiedź';

  @override
  String get salSendQuestion => 'Wyślij pytanie';

  @override
  String get salPrivateDetailsRemoved => 'Usunięto dane prywatne';

  @override
  String get salPrivateInputBlocked =>
      'Usuń dane prywatne, takie jak adresy portfeli, frazy odzyskiwania, adresy e-mail czy kwoty na kontach, a potem zadaj ogólne pytanie.';

  @override
  String get salAlreadyAccepted =>
      'To pytanie zostało już przyjęte. Nie wykorzystało kolejnego pytania z dziennego limitu.';

  @override
  String get salResponseStopped => 'Odpowiedź zatrzymana.';

  @override
  String get salResponseStoppedEarly =>
      'Odpowiedź zatrzymana przed ukończeniem.';

  @override
  String get salResetNextDaily => 'przy następnym dziennym resecie';

  @override
  String salResetAt(String time, String day, String month) {
    return 'o $time dnia $day.$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Wykorzystano dzisiejsze pytania. Limit odnowi się $reset. Nadal możesz wyszukiwać rynki.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'za około $minutes min';
  }

  @override
  String get salRetryInAMinute => 'za około minutę';

  @override
  String get salRetryInAMoment => 'za chwilę';

  @override
  String salRateLimited(String when) {
    return 'Na razie osiągnięto limit pytań. Zapytaj ponownie $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Przepraszam, nie udało mi się tego teraz ułożyć. Możesz zapytać inaczej?';

  @override
  String get salStubReceiveLightning =>
      'W Kute stuknij Odbierz i wybierz portfel wydatków. Możesz udostępnić jego adres Lightning lub kod QR. Aby poprosić o konkretną kwotę, otwórz „Więcej opcji”, wybierz „Poproś o konkretną kwotę”, wpisz kwotę i stuknij „Utwórz żądanie”. Udostępnij żądanie lub kod QR nadawcy. Zwykłe konto Bitcoin, sprzętowe lub tylko do podglądu odbiera on-chain. Aby odbierać przez Lightning, wybierz portfel wydatków.';

  @override
  String get salStubReceiveBitcoin =>
      'W Kute stuknij Odbierz i wybierz konto, które ma otrzymać Bitcoin. Udostępnij nadawcy jego adres Bitcoin lub kod QR. Portfel wydatków obsługuje też Lightning. Zwykłe konto Bitcoin odbiera bezpośrednio on-chain.';

  @override
  String get salStubSendBuy =>
      'W Kute stuknij Odbierz, aby otrzymać Bitcoin z innego portfela. Aby kupić, stuknij Zakup na ekranie Start i przejdź proces zakupu przez Cash App. Aby wysłać, stuknij Wyślij, wybierz konto źródłowe, wpisz kwotę, a potem zeskanuj lub wklej odbiorcę w polu „Wyślij do”. Sprawdź cel i opłatę, a potem potwierdź płatność. Zwykłe konta Bitcoin wysyłają on-chain. Portfel wydatków obsługuje też Lightning. Otwarcie pozycji na bitcoinie w Inwestowaniu nie umieszcza Bitcoin w portfelu.';

  @override
  String get salStubWallets =>
      'Kute ma portfel wydatków dla Bitcoin i Lightning. W Dodaj portfel opcja „Portfel Bitcoin” tworzy osobne konto on-chain z nową 12-wyrazową frazą odzyskiwania lub odzyskuje istniejącą frazę. Jego kopia pojawia się osobno w sekcji fraz. Konta tylko do podglądu obserwują Bitcoin bez przechowywania kluczy podpisujących. Zachowaj wszystkie słowa odzyskiwania w tajemnicy i wpisuj je tylko na ekranie odzyskiwania portfela, nigdy w Salu.';

  @override
  String get salStubLimitOrder =>
      'Zlecenie z limitem ustala najwyższą cenę, jaką zapłacisz przy zakupie, lub najniższą, jaką przyjmiesz przy sprzedaży. Może zostać zrealizowane częściowo lub wcale, jeśli rynek nie osiągnie tej ceny.';

  @override
  String get salStubLeverage =>
      'Dźwignia tworzy ekspozycję większą niż depozyt zabezpieczający pozycję. Zwielokrotnia zyski i straty. Likwidacja może nastąpić, gdy depozyt przestaje spełniać wymóg depozytu podtrzymującego rynku.';

  @override
  String get salStubFunding =>
      'Kontrakty perpetual nie mają terminu wygaśnięcia. Płatności funding między pozycjami long i short pomagają utrzymać cenę kontraktu blisko ceny referencyjnej. Stawka i to, kto płaci, mogą się zmieniać.';

  @override
  String get salStubRecoveryPhrase =>
      'Fraza odzyskiwania może przywrócić dostęp do portfela. Każdy, kto ją ma, może przejąć kontrolę nad portfelem. Zachowaj ją w tajemnicy i nigdy nie wklejaj jej do Sala ani czatu pomocy.';

  @override
  String get salStubApy =>
      'APY opisuje roczną stopę zwrotu z uwzględnieniem kapitalizacji. Pokazana stopa może się zmienić i nie gwarantuje przyszłych zwrotów.';

  @override
  String get salStubPredictionMarket =>
      'Rynek prognoz obraca kontraktami powiązanymi z określonym zdarzeniem. Wynik ustalają opublikowane zasady rozstrzygania rynku. Ceny odzwierciedlają aktywność handlową i nie gwarantują wyniku.';

  @override
  String get salStubStocksPerps =>
      'Akcja oznacza udział we własności spółki. Kontrakt perpetual to instrument pochodny bez terminu wygaśnięcia, który może wiązać się z ryzykiem fundingu i likwidacji. Kontrakt perpetual powiązany z akcją nie daje własności akcji spółki.';

  @override
  String get salStubOffline =>
      'Sal nie może teraz pobrać aktualnych informacji publicznych. Spróbuj ponownie za chwilę. Nadal możesz zadać ogólne pytanie o typy zleceń, dźwignię lub rynki prognoz.';

  @override
  String get salStubLiveUnavailable => 'Informacje na żywo są niedostępne.';

  @override
  String searchNoResultsFor(String query) {
    return 'Brak wyników dla „$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Pisz, aby szukać rynków';

  @override
  String get searchMarketsHint => 'Szukaj rynków';

  @override
  String get searchYourWallet => 'Szukaj w portfelu';

  @override
  String get searchNoMatchingActivity => 'Brak pasującej aktywności';

  @override
  String searchYourPosition(String outcome) {
    return 'Twoja pozycja · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count sposobu handlu $ticker',
      many: 'Jeszcze $count sposobów handlu $ticker',
      few: 'Jeszcze $count sposoby handlu $ticker',
      one: 'Jeszcze 1 sposób handlu $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Wyszukiwanie rynków…';

  @override
  String get searchFilterAll => 'Wszystko';

  @override
  String get searchSearching => 'Wyszukiwanie…';

  @override
  String get salViewMarket => 'Zobacz rynek';

  @override
  String get salPredictionsMarket => 'Rynek Prognoz';

  @override
  String get salMarket => 'Rynek';

  @override
  String get salStockLinkedInvestingMarket =>
      'Rynek Inwestowania powiązany z akcjami';

  @override
  String get salCryptoInvestingMarket => 'Rynek Inwestowania krypto';

  @override
  String get salSpotMarket => 'Rynek spot';

  @override
  String get salStockLinkedSpotMarket => 'Rynek spot powiązany z akcjami';

  @override
  String get salInvestingMarket => 'Rynek Inwestowania';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Aktywność publiczna';

  @override
  String get salMarkPrice => 'Cena mark';

  @override
  String get salResolutionRules => 'Zasady rozstrzygania';

  @override
  String get salStockLinkedDisclaimer =>
      'Produkt powiązany z akcjami, a nie własność akcji bazowych.';

  @override
  String salAsOf(String date) {
    return 'Stan na $date';
  }

  @override
  String get salShowLess => 'Pokaż mniej';

  @override
  String salShowMore(int count) {
    return 'Pokaż więcej ($count)';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transakcja: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Ujawniono: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Nie udało się otworzyć tego źródła.';

  @override
  String get tnPredictionWon => 'Prognoza wygrana';

  @override
  String get tnPredictionLost => 'Prognoza przegrana';

  @override
  String get tnPredictionSettled => 'Prognoza rozliczona';

  @override
  String get tnPredictionBought => 'Prognoza kupiona';

  @override
  String get tnPredictionSold => 'Prognoza sprzedana';

  @override
  String get tnTradeClosedProfit => 'Transakcja zamknięta z zyskiem';

  @override
  String get tnTradeClosed => 'Transakcja zamknięta';

  @override
  String get tnClosingFill => 'Realizacja zamknięcia';

  @override
  String get tnSettlementPayout => 'Wypłata z rozliczenia';

  @override
  String get tnPositionCostBasis => 'Koszt nabycia pozycji';

  @override
  String get tnReturnLessCost => 'Zwrot minus koszt nabycia';

  @override
  String get tnProfitDetails => 'Szczegóły zysku';

  @override
  String get tnFeesMayAffect => 'Dodatkowe opłaty mogą wpłynąć na zysk netto';

  @override
  String get tnResult => 'Wynik';

  @override
  String get tnCheckClaimStatus =>
      'Otwórz Pozycje, aby sprawdzić status odbioru';

  @override
  String get tnNetProfit => 'Zysk netto';

  @override
  String get tnTradingPnl => 'Zyski z transakcji';

  @override
  String get tnAllTradingFees => 'Wszystkie opłaty transakcyjne';

  @override
  String get tnFunding => 'Funding otrzymany / zapłacony';

  @override
  String get tnIncludes => 'Obejmuje';

  @override
  String get tnIncludesAllCloses =>
      'Otwarcie, częściowe zamknięcia i końcowe zamknięcie';

  @override
  String get tnClosedPnlExchange => 'Zamknięte zyski (giełda)';

  @override
  String get tnFillFee => 'Opłata za realizację';

  @override
  String get tnFilledSize => 'Zrealizowana wielkość';

  @override
  String get tnFillPrice => 'Cena realizacji';

  @override
  String get tnAccounting => 'Rozliczenie';

  @override
  String get tnSeeTradeHistory =>
      'Wszystkie opłaty i funding znajdziesz w historii transakcji';

  @override
  String get tnClaimCredited => 'Odbiór zaksięgowany';

  @override
  String get tnAverageFillPrice => 'Średnia cena realizacji';

  @override
  String get tnTransaction => 'Transakcja';

  @override
  String get tnFullPosition => 'Cała pozycja';

  @override
  String get tnPrediction => 'Prognoza';

  @override
  String txValueAtTx(String value, String change) {
    return 'Wartość w chwili tx: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'Wypłata on-chain';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Nieznany';

  @override
  String get openInvestPlacementFailed => 'Złożenie nieudane';

  @override
  String get openInvestUpdatingPosition => 'Aktualizowanie pozycji…';

  @override
  String get openInvestOpenPredictions => 'Otwarte prognozy';

  @override
  String get openInvestPositionsUnavailable => 'Pozycje niedostępne';

  @override
  String get openInvestNoOpenPredictions => 'Brak otwartych prognoz';

  @override
  String get openInvestNoOpenInvestments => 'Brak otwartych inwestycji';

  @override
  String openInvestHeld(String amount) {
    return 'Posiadane: $amount';
  }

  @override
  String get walletNotFound => 'Nie znaleziono portfela';

  @override
  String get settingsSupportInfo => 'Informacje dla pomocy';

  @override
  String get settingsAppVersion => 'Wersja aplikacji';

  @override
  String get settingsAffiliateId => 'Numer użytkownika';

  @override
  String get settingsAffiliateIdNotRegistered => 'Jeszcze niezarejestrowany';

  @override
  String get feeVendorLightningRouting => 'Routing Lightning';

  @override
  String liveSince(String time) {
    return 'od $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Odmowa dostępu do Bluetooth. Włącz go w Ustawieniach.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth jest niedostępny. Włącz Bluetooth i spróbuj ponownie.';

  @override
  String get jadeScanFailed =>
      'Wyszukiwanie Bluetooth nieudane. Spróbuj ponownie.';

  @override
  String get jadeDisconnected =>
      'Jade rozłączony. Połącz ponownie i spróbuj jeszcze raz.';

  @override
  String get jadePinAuthFailed =>
      'Uwierzytelnianie PIN-em nieudane. Spróbuj ponownie.';

  @override
  String get jadeNotConnected => 'Jade nie jest połączony ani uwierzytelniony';

  @override
  String get jadeCancelledOnDevice =>
      'Operacja została anulowana na urządzeniu Jade.';

  @override
  String get jadeBadParams =>
      'Do Jade wysłano nieprawidłowe parametry. Spróbuj ponownie.';

  @override
  String get jadeCommunicationError =>
      'Błąd komunikacji z Jade. Połącz ponownie.';

  @override
  String get jadeLocked => 'Jade nie jest odblokowany. Wpisz PIN.';

  @override
  String get jadeWrongPin =>
      'Wpisano błędny PIN. Uwaga: 3 nieudane próby zresetują urządzenie.';

  @override
  String get jadeNotAJade =>
      'To urządzenie nie jest Blockstream Jade. Sprawdź urządzenie.';

  @override
  String get jadeNotFound =>
      'Nie znaleziono Jade. Sprawdź:\n1. Czy Jade jest włączony\n2. Czy Bluetooth jest włączony na Jade i telefonie\n\nWskazówka: możesz też użyć trybu QR, aby zeskanować xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Brak połączenia z serwerem PIN. Sprawdź internet lub użyj trybu QR.';

  @override
  String get jadePinServerEmpty =>
      'Serwer PIN zwrócił pustą odpowiedź. Sprawdź połączenie z internetem lub użyj trybu QR.';

  @override
  String get jadePinServerBlockstream =>
      'Brak połączenia z serwerem PIN Blockstream. Sprawdź połączenie z internetem lub użyj trybu QR.';

  @override
  String get betConfirmedAppearing =>
      'Potwierdzono. Pojawia się w twoich prognozach…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Wpłata dotarła. Ceny zmieniły się od potwierdzenia. Otwórz zlecenie ponownie, aby je złożyć.';

  @override
  String get hlFundsTimeout => 'Środki nie dotarły na czas. Spróbuj ponownie.';

  @override
  String get betAutofireFundsTimeout =>
      'Twoje środki są bezpieczne na saldzie Polymarket, ale prognozy nie udało się złożyć automatycznie. Otwórz Prognozy i stuknij, aby złożyć ją ponownie. Powinno to nastąpić natychmiast.';

  @override
  String get betAutofireBookUnavailable =>
      'Brak połączenia z Polymarket, aby złożyć prognozę. Twoje środki są bezpieczne na saldzie Polymarket. Spróbuj ponownie.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Wpłaty do Inwestowania są chwilowo niedostępne.';

  @override
  String get movePredictionsWalletNotReady =>
      'Portfel Prognoz nie jest jeszcze gotowy.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Nie można teraz połączyć się z Prognozami. Nic nie zostało wysłane. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get moveDepositRouteUnavailable =>
      'Ta trasa wpłaty jest chwilowo niedostępna. Spróbuj później.';

  @override
  String get moveWalletNotReady =>
      'Portfel nie jest jeszcze gotowy. Spróbuj ponownie za chwilę.';

  @override
  String get moveSelectCurrency => 'Wybierz walutę';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Otwórz Prognozy i wybierz Udostępnij środki, aby potwierdzić na Ledgerze.';

  @override
  String get moveEstimatedConversionCost => 'Szacowany koszt wymiany';

  @override
  String get moveNotQuoted => 'Brak wyceny';

  @override
  String get moveCashAppMayCharge => 'Cash App może pobrać dodatkowe opłaty.';

  @override
  String get moveAvailableCaption => 'dostępne';

  @override
  String moveFeeAbout(String amount) {
    return 'Opłata ok. $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount z $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount do $destination';
  }

  @override
  String get moveBankComingSoon => 'Przelewy bankowe już wkrótce.';

  @override
  String get moveShownBeforeSigning => 'Pokazane przed podpisaniem';

  @override
  String get movePurchaseFee => 'Opłata za zakup';

  @override
  String get moveAddFunds => 'Dodaj środki';

  @override
  String get moveHintAWallet => 'portfel';

  @override
  String moveHintTwo(String first, String second) {
    return '$first lub $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Wybierz, skąd pochodzą pieniądze: $list.';
  }

  @override
  String get moveBuyFrom => 'Kup z';

  @override
  String get moveMoveFrom => 'Przenieś z';

  @override
  String get moveMoveTo => 'Przenieś do';

  @override
  String get moveSelectedBadge => 'WYBRANE';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Runda na żywo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset w górę czy w dół $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cel $price';
  }

  @override
  String get predictPastRounds => 'Poprzednie rundy';

  @override
  String get predictNoOpenMarketsCategory =>
      'W tej kategorii nie ma teraz otwartych rynków';

  @override
  String predictSharesCount(String count) {
    return 'Udziały: $count';
  }

  @override
  String predictStartsIn(String time) {
    return 'Start za $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Na żywo · Koniec za $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Koniec za $time';
  }

  @override
  String get predictYesChance => 'Szansa na Tak';

  @override
  String predictOutcomeLeading(String outcome) {
    return 'Prowadzi: $outcome';
  }

  @override
  String get betSlipBalanceUpdating => 'Aktualizowanie salda…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Dostępne $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Prognoza zaawansowana';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Czeka po twojej cenie, aż zostanie zrealizowana lub ją anulujesz. Może nigdy nie zostać zrealizowana.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Realizuje się od razu po bieżącej cenie rynkowej, płacąc do $slippage% więcej, jeśli cena zmieni się przed realizacją.';
  }

  @override
  String get slipExpertSettings => 'Ustawienia eksperckie';

  @override
  String get betSlipEstimatedShares => 'Szacowane udziały';

  @override
  String get betSlipFromPredictions => 'Z Prognoz';

  @override
  String marketCardStartsIn(String time) {
    return 'Start za $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Start $date';
  }

  @override
  String get marketCardSoon => 'wkrótce';

  @override
  String get pmOrdersConnectLedger =>
      'Połącz handel Prognozami dla tego Ledgera, aby wczytać zlecenia.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nie udało się anulować wszystkich zleceń. Spróbuj ponownie.';

  @override
  String get ordersCancelAll => 'Anuluj wszystkie';

  @override
  String get betHistoryTitle => 'Historia prognoz';

  @override
  String get betHistoryEmpty => 'Brak prognoz';

  @override
  String get betHistoryEmptyBody =>
      'Tutaj pojawią się twoje złożone, wygrane i przegrane prognozy.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Brak wyników w $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Szukaj w $title';
  }

  @override
  String get clearRulesTitle => 'Zasady rynku';

  @override
  String get clearRulesUnavailable =>
      'Nie udało się teraz wczytać pełnych zasad rozstrzygania. Nadal możesz wyczyścić tę pozycję.';

  @override
  String get marketResolved => 'Rynek rozstrzygnięty';

  @override
  String get slipDependsOnPosition => 'Zależy od otwartej pozycji';

  @override
  String get slipEnterLimitPrice => 'Wpisz cenę limitu.';

  @override
  String get slipEnterStartEndPrices => 'Wpisz cenę początkową i końcową.';

  @override
  String get slipScaleMinOrders => 'Skalowanie wymaga co najmniej 2 zleceń.';

  @override
  String get slipTwapDurationRange =>
      'Czas trwania musi wynosić od 5 minut do 7 dni.';

  @override
  String get slipEnterTriggerPrice => 'Wpisz cenę aktywacji.';

  @override
  String get slipTpAboveEntry => 'Take-profit musi być powyżej wejścia.';

  @override
  String get slipTpBelowEntry => 'Take-profit musi być poniżej wejścia.';

  @override
  String get slipSlBelowEntry => 'Stop-loss musi być poniżej wejścia.';

  @override
  String get slipSlAboveEntry => 'Stop-loss musi być powyżej wejścia.';

  @override
  String get slipTrailingBelow100 => 'Wpisz dystans trailing poniżej 100%.';

  @override
  String get slipEnterTrailingDistance => 'Wpisz dystans trailing.';

  @override
  String get slipEnterActivationPrice => 'Wpisz cenę aktywacji.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Posiadasz $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nie masz $coin do sprzedaży.';
  }

  @override
  String get slipWaitingForPrice => 'Oczekiwanie na cenę…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Zaawansowane';
  }

  @override
  String get slipMarketOrder => 'Zlecenie rynkowe';

  @override
  String get slipLimitOrder => 'Zlecenie z limitem';

  @override
  String get slipReduceOnly => 'Tylko redukcja';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Post only';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Maks. poślizg $percent%';
  }

  @override
  String get slipScaleOrder => 'Zlecenie skalowane';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'Zlecenie TWAP';

  @override
  String get slipScale => 'Skalowanie';

  @override
  String get slipProtectPosition => 'Chroń tę pozycję';

  @override
  String get slipAttachTrailing => 'Dodaj trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Podąża za maksimum i sprzedaje pozycję, gdy cena spadnie o ustalony dystans. Składany zaraz po realizacji zlecenia.';

  @override
  String get slipTrailingExplainShort =>
      'Podąża za minimum i odkupuje pozycję, gdy cena wzrośnie o ustalony dystans. Składany zaraz po realizacji zlecenia.';

  @override
  String get slipPercent => 'Procent';

  @override
  String get slipDistancePercent => 'Dystans (%)';

  @override
  String get slipDistance => 'Dystans';

  @override
  String get slipActivationPrice => 'Cena aktywacji';

  @override
  String get slipStartFollowingAtPrice => 'Zacznij śledzić od ceny';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Zlecenie zostało zrealizowane, ale trailing stop nie został złożony: $reason';
  }

  @override
  String get slipCross => 'Krzyżowy';

  @override
  String get slipIsolated => 'Izolowany';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Maks. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Tylko depozyt izolowany. Ten rynek nie obsługuje depozytu krzyżowego.';

  @override
  String slipHeld(String amount) {
    return 'Posiadane: $amount';
  }

  @override
  String get slipTotalMargin => 'Łączny depozyt';

  @override
  String get slipStartPrice => 'Cena początkowa';

  @override
  String get slipEndPrice => 'Cena końcowa';

  @override
  String get slipNumberOfOrders => 'Liczba zleceń';

  @override
  String get slipTwapMinutes => 'Czas trwania (minuty, min. 5)';

  @override
  String get slipRandomizeTiming => 'Losowy czas zleceń częściowych';

  @override
  String get slipTriggerPrice => 'Cena aktywacji';

  @override
  String get slipPostOnlyOption => 'Post-only (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Tylko redukcja (nigdy nie otwiera nowej pozycji)';

  @override
  String get slipTimeInForce => 'Ważność zlecenia';

  @override
  String get slipAttachTpSl => 'Dodaj take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Cena take-profit';

  @override
  String get slipStopLossPrice => 'Cena stop-loss';

  @override
  String get slipVerbBuys => 'kupuje';

  @override
  String get slipVerbSells => 'sprzedaje';

  @override
  String get slipVerbGoesLong => 'otwiera long na';

  @override
  String get slipVerbGoesShort => 'otwiera short na';

  @override
  String get slipMarginCross => 'krzyżowy';

  @override
  String get slipMarginIsolated => 'izolowany';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' z dźwignią ${leverage}x, depozyt $mode';
  }

  @override
  String get slipReduceSentence =>
      ' Może tylko zmniejszyć pozycję, nigdy jej nie otwiera.';

  @override
  String get slipTpSlSentence =>
      ' Dołączone są take-profit i stop-loss, które zamykają pozycję po osiągnięciu poziomu.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb część $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Realizuje się teraz po najlepszej dostępnej cenie, do $slippage% od bieżącej ceny. Zlecenie $action.$extra';
  }

  @override
  String get slipTifIoc =>
      ' Wszystko, co nie zostanie zrealizowane od razu, jest anulowane.';

  @override
  String get slipTifAlo =>
      ' Zawsze tylko czeka w arkuszu (post-only), więc płaci opłatę makera.';

  @override
  String get slipTifGtc => ' Czeka w arkuszu do realizacji lub anulowania.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Czeka po $price i realizuje się tylko po tej cenie lub lepszej. Zlecenie $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Składa $count zleceń z limitem rozłożonych między $start a $end. Każde $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Dzieli zlecenie na małe zlecenia rynkowe przez $minutes min, aby uzyskać średnią cenę. Zlecenie $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Czeka, aż $coin osiągnie $trigger, a potem wysyła zlecenie rynkowe, które $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Czeka, aż $coin osiągnie $trigger, a potem składa zlecenie z limitem $limit, które $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Realizacja zysku: gdy $coin osiągnie $trigger, zlecenie rynkowe $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Realizacja zysku: gdy $coin osiągnie $trigger, zlecenie z limitem $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Wartość pozycji';

  @override
  String get slipEstLiquidation => 'Szac. likwidacja';

  @override
  String get slipNotional => 'Wartość nominalna';

  @override
  String get slipEstEntry => 'Szac. wejście';

  @override
  String get slipRange => 'Zakres';

  @override
  String slipLegsCount(int count) {
    return 'Części: $count';
  }

  @override
  String get slipOver => 'Przez';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Aktywacja';

  @override
  String get slipLiqNoteCross =>
      'Szacowana na podstawie kapitału konta, dźwigni i depozytu podtrzymującego Hyperliquid (połowa depozytu początkowego przy maks. dźwigni). Wpływają na nią inne pozycje, opłaty i funding. Ostateczną wartość ustala platforma po realizacji.';

  @override
  String get slipLiqNoteIsolated =>
      'Szacowana na podstawie depozytu, dźwigni i depozytu podtrzymującego Hyperliquid (połowa depozytu początkowego przy maks. dźwigni). Wpływają na nią opłaty, funding i progi dla dużych pozycji. Ostateczną wartość ustala platforma po realizacji.';

  @override
  String slipWideSpread(String percent) {
    return 'Szeroki spread: $percent%. Zlecenia rynkowe mogą tu zostać zrealizowane wyraźnie daleko od ceny środkowej.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Złóż limit $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Złóż zlecenia skalowane $side: $count';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Uruchom TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Złóż zlecenie stop';

  @override
  String get slipCtaTakeProfit => 'Złóż take-profit';

  @override
  String get closeMarketUnavailable => 'Rynek niedostępny. Spróbuj później.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Szczegóły zlecenia są niedostępne dla tego rynku.';

  @override
  String closeTitle(String coin) {
    return 'Zamknij $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Zamknij teraz $percent%';
  }

  @override
  String get closeMarketCta => 'Zamknij po cenie rynkowej';

  @override
  String get closeLimitCta => 'Zamknij zleceniem z limitem';

  @override
  String get closeStopMarketCta => 'Zamknij zleceniem stop market';

  @override
  String get closeStopLimitCta => 'Zamknij zleceniem stop limit';

  @override
  String get closeTakeMarketCta => 'Zamknij zleceniem take market';

  @override
  String get closeTakeLimitCta => 'Zamknij zleceniem take limit';

  @override
  String get closeTwapCta => 'Zamknij zleceniem TWAP';

  @override
  String get closeTwapMinutes => 'Czas trwania (minuty, 5–10080)';

  @override
  String get trailingClose => 'Zamknij';

  @override
  String get trailingFollowsLowBuys =>
      'Podąża za minimum, a potem kupuje, gdy cena wzrośnie o dystans trailing.';

  @override
  String get trailingFollowsHighSells =>
      'Podąża za maksimum, a potem sprzedaje, gdy cena spadnie o dystans trailing.';

  @override
  String get trailingDistance => 'Dystans trailing';

  @override
  String get trailingDistanceUsd => 'Dystans (USD)';

  @override
  String get trailingActivationPriceUsd => 'Cena aktywacji (USD)';

  @override
  String get trailingPlace => 'Złóż trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Brak oczekujących zleceń.\nZlecenia, które nie zostaną zrealizowane od razu, pojawią się tutaj.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Tylko redukcja';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Brak historii';

  @override
  String get hlClosePosition => 'Zamknij pozycję';

  @override
  String get hlLongsPayShorts => 'Longi płacą shortom';

  @override
  String get hlShortsPayLongs => 'Shorty płacą longom';

  @override
  String get hlChartEntry => 'Wejście';

  @override
  String get hlChartLiq => 'Likw.';

  @override
  String hlChartYourEntry(String price) {
    return 'Twoje wejście $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likwidacja $price';
  }

  @override
  String get hlPositionYouPutIn => 'Twój wkład';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Dźwignia ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Bez dźwigni';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Teraz warte $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Zysk $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Strata $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Trail';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Limit kupna';

  @override
  String get hlSellLimit => 'Limit sprzedaży';

  @override
  String get hlOrderBookUnavailable => 'Arkusz zleceń niedostępny';

  @override
  String get hlOrderBook => 'Arkusz zleceń';

  @override
  String get hlEmptyBook => 'Pusty arkusz';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Ostatnie transakcje';

  @override
  String get hlWaitingNextTrade => 'Oczekiwanie na następną transakcję';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Otwarte pozycje (OI)';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Kupiono $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Sprzedano $size';
  }

  @override
  String get hlChartYouTraded => 'Tu zawarto transakcję';

  @override
  String get hlChartYouBought => 'Tu kupiono';

  @override
  String get hlChartYouSold => 'Tu sprzedano';

  @override
  String hlChartOpenedLong(String size) {
    return 'Otwarto long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Otwarto short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Dodano do long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Dodano do short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Zmniejszono long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Zmniejszono short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Zamknięto long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Zamknięto short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Odwrócono na long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Odwrócono na short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Zlikwidowano $size';
  }

  @override
  String get hlChartYouWentLong => 'Tu otwarto long';

  @override
  String get hlChartYouWentShort => 'Tu otwarto short';

  @override
  String get hlChartYouClosedHere => 'Tu zamknięto';

  @override
  String get hlWithdrawalsUnavailable =>
      'Wypłaty są chwilowo niedostępne. Spróbuj później.';

  @override
  String get hlNoMarketsNow => 'Brak rynków do pokazania';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin po $price';
  }

  @override
  String get ledgerSummaryOrder => 'Zlecenie';

  @override
  String get ledgerSummaryReduceOnly => 'Tylko redukcja';

  @override
  String get ledgerSummaryTrailingDistance => 'Dystans trailing';

  @override
  String get ledgerSummaryActivation => 'Aktywacja';

  @override
  String get ledgerSummaryImmediately => 'Natychmiast';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Opłata za aktywację w sieci (maks.)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Udostępnij środki do wypłaty';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Wypłać do portfela Bitcoin na Ledgerze';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Rynki 5-minutowe';

  @override
  String get builderSetAmount => 'Ustaw kwotę';

  @override
  String get builderOrderNotPlaced => 'Nie udało się złożyć zlecenia.';

  @override
  String get builderBetNotPlaced => 'Nie udało się złożyć prognozy.';

  @override
  String get builderMarketGone => 'Ten rynek nie jest już dostępny.';

  @override
  String get builderStepBuild => 'Zbuduj portfolio';

  @override
  String get builderStepAmounts => 'Ustaw kwoty';

  @override
  String get builderStepReview => 'Przejrzyj i złóż';

  @override
  String get builderClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get builderSearchCoinsStocks => 'Szukaj monet i akcji';

  @override
  String get builderNoMarketsNow => 'Brak rynków.';

  @override
  String get builderNoMarketsFound => 'Nie znaleziono rynków.';

  @override
  String get builderMarketsLoadFailed =>
      'Nie udało się wczytać rynków. Spróbuj później.';

  @override
  String get builderSelectMarkets => 'Wybierz rynki';

  @override
  String builderContinueSelected(int count) {
    return 'Dalej · wybrano: $count';
  }

  @override
  String get builderChooseMarkets => 'Wybierz rynki, aby zbudować portfolio.';

  @override
  String get builderReviewPortfolio => 'Przejrzyj portfolio';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Edytuj kwotę, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Kup $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Usuń rynek';

  @override
  String builderFailedCount(int count) {
    return 'Nieudane: $count. Szczegóły powyżej.';
  }

  @override
  String get builderAllPlaced => 'Wszystko zostało złożone.';

  @override
  String builderAddToContinue(String amount) {
    return 'Dodaj $amount, aby kontynuować.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Składanie $done z $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done z $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Wpłać do $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Złóż $count prognozy',
      many: 'Złóż $count prognoz',
      few: 'Złóż $count prognozy',
      one: 'Złóż 1 prognozę',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Złóż $count zlecenia',
      many: 'Złóż $count zleceń',
      few: 'Złóż $count zlecenia',
      one: 'Złóż 1 zlecenie',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return 'Dostępne w $pool: $amount';
  }

  @override
  String get importEnterXpub => 'Wpisz xPub';

  @override
  String get importInvalidXpub =>
      'Nieprawidłowy format rozszerzonego klucza publicznego';

  @override
  String importAlreadyImported(String name) {
    return 'Ten portfel jest już zaimportowany jako \"$name\"';
  }

  @override
  String get importEnterAddress => 'Wpisz adres Bitcoin';

  @override
  String get importInvalidAddress => 'Nieprawidłowy format adresu Bitcoin';

  @override
  String get pdfNotTaxShort =>
      'To nie jest dokument podatkowy. Wyłącznie do orientacji.';

  @override
  String pdfPage(String number) {
    return 'Strona $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Strona $number z $count';
  }

  @override
  String get pdfTotalReceived => 'Łącznie otrzymano';

  @override
  String get pdfTotalSent => 'Łącznie wysłano';

  @override
  String get pdfNetFlow => 'Przepływ netto';

  @override
  String get pdfOpeningBalance => 'Saldo otwarcia';

  @override
  String pdfBefore(String date) {
    return 'Przed $date';
  }

  @override
  String get pdfStartOfHistory => 'Początek historii';

  @override
  String get pdfClosingBalance => 'Saldo zamknięcia';

  @override
  String get pdfOpeningPlusNet => 'Saldo otwarcia plus przepływ netto';

  @override
  String get pdfFeesPaid => 'Zapłacone opłaty';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount opłat platform';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Zrealizowany wynik Inwestowania';

  @override
  String get pdfPredictionsNet => 'Prognozy netto';

  @override
  String get pdfSellsClaimsMinusBets => 'Sprzedaże i odbiory minus prognozy';

  @override
  String get pdfPredictionsClaimed => 'Odebrane prognozy';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount w prognozach';
  }

  @override
  String get pdfLargestTransaction => 'Największa transakcja';

  @override
  String get pdfSummary => 'Podsumowanie';

  @override
  String get pdfSummaryDesc =>
      'Sumy za okres, salda, opłaty i zrealizowane wyniki';

  @override
  String get pdfYearlyBreakdown => 'Podział roczny';

  @override
  String get pdfYearlyDesc => 'Sumy roczne i kwartalne według kategorii';

  @override
  String get pdfPortfolioOverview => 'Przegląd portfolio';

  @override
  String get pdfPortfolioDesc => 'Alokacja portfeli i rozkład typów transakcji';

  @override
  String get pdfActivityAnalysis => 'Analiza aktywności';

  @override
  String get pdfActivityDesc => 'Wzorce wolumenu i kluczowe wskaźniki';

  @override
  String get pdfActivityLedger => 'Rejestr aktywności';

  @override
  String get pdfLedgerDesc =>
      'Tabele dla każdej platformy ze wszystkimi wpisami w okresie';

  @override
  String get pdfActivityReport => 'Raport aktywności';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from do $to';
  }

  @override
  String get pdfGenerated => 'Wygenerowano';

  @override
  String get pdfWallets => 'Portfele';

  @override
  String get pdfTransactions => 'Transakcje';

  @override
  String get pdfDays => 'Dni';

  @override
  String get pdfBtcPrice => 'Cena BTC';

  @override
  String get pdfExecutiveSummary => 'Streszczenie';

  @override
  String get pdfContents => 'Spis treści';

  @override
  String pdfCoversOne(String venue) {
    return 'Obejmuje $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Obejmuje $list i $last.';
  }

  @override
  String get pdfYear => 'Rok';

  @override
  String get pdfReceived => 'Otrzymano';

  @override
  String get pdfReceivedUsd => 'Otrzymano (USD)';

  @override
  String get pdfSent => 'Wysłano';

  @override
  String get pdfSentUsd => 'Wysłano (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategoria';

  @override
  String get pdfValueUsd => 'Wartość (USD)';

  @override
  String get pdfShare => 'Udział';

  @override
  String get pdfAnnualSummary => 'Podsumowanie roczne';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Podział kwartalny ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Podział na kategorie';

  @override
  String get pdfNotTaxTitle => 'To nie jest dokument podatkowy';

  @override
  String get pdfTaxAdvice =>
      'W sprawie wymogów sprawozdawczych w twojej jurysdykcji skonsultuj się z wykwalifikowanym doradcą podatkowym. Pokazane wartości transakcji mogą nie odpowiadać dokładnej wartości fiat w chwili każdej transakcji.';

  @override
  String get pdfNoActivity => 'Brak aktywności';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Portfel';

  @override
  String pdfAsOf(String date) {
    return 'Stan na $date';
  }

  @override
  String get pdfWalletAllocation => 'Alokacja portfeli';

  @override
  String get pdfTransactionTypes => 'Typy transakcji';

  @override
  String get pdfWalletBreakdown => 'Podział na portfele';

  @override
  String get pdfType => 'Typ';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Alokacja';

  @override
  String get pdfWalletTracked => 'Śledzony';

  @override
  String get pdfWalletHardware => 'Sprzętowy';

  @override
  String get pdfWalletWatchOnly => 'Tylko podgląd';

  @override
  String get pdfWalletStandard => 'Standardowy';

  @override
  String get pdfKeyMetrics => 'Kluczowe wskaźniki';

  @override
  String get pdfMostActiveWallet => 'Najaktywniejszy portfel';

  @override
  String get pdfMostActiveMonth => 'Najaktywniejszy miesiąc';

  @override
  String get pdfLargestReceive => 'Największy odbiór';

  @override
  String get pdfLargestSend => 'Największa wysyłka';

  @override
  String get pdfMedianTx => 'Mediana wielkości tx';

  @override
  String get pdfActiveMonths => 'Aktywne miesiące';

  @override
  String get pdfActivityByDay => 'Aktywność według dni';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from do $to. Zamiany i zlecenia bankowe pokazują oba aktywa. Ich przelewy rozliczeniowe pojawiają się osobno.';
  }

  @override
  String get pdfLedgerContinued => 'Rejestr aktywności (ciąg dalszy)';

  @override
  String get pdfDate => 'Data';

  @override
  String get pdfMarket => 'Rynek';

  @override
  String get pdfDetails => 'Szczegóły';

  @override
  String get pdfAmountUsd => 'Kwota (USD)';

  @override
  String get pdfAmount => 'Kwota';

  @override
  String get pdfRealizedPnl => 'Zrealizowany wynik';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Opłata';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Brak danych o saldzie';

  @override
  String get pdfWeekdaysShort => 'Pn,Wt,Śr,Cz,Pt,So,Nd';

  @override
  String get pdfVenueInvesting => 'Inwestowanie (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prognozy (Polymarket)';

  @override
  String get pdfOther => 'Inne';

  @override
  String pdfRowSent(String rail) {
    return '$rail: wysłano';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail: otrzymano';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Zakup $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Zamiana $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nieodebrana wpłata';

  @override
  String get pdfRowBankPurchase => 'Zakup bankowy';

  @override
  String get pdfRowBankWithdrawal => 'Wypłata bankowa';

  @override
  String get pdfRowBitcoinDeposit => 'Wpłata Bitcoin';

  @override
  String get pdfRowPredictionsReceived => 'Prognozy: otrzymano';

  @override
  String get pdfRowPredictionsDeposit => 'Prognozy: wpłata';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prognozy: wypłata';

  @override
  String get pdfRowPredictionsBuy => 'Prognozy: kupno';

  @override
  String get pdfRowPredictionsSell => 'Prognozy: sprzedaż';

  @override
  String get pdfRowPredictionsClaim => 'Prognozy: odbiór';

  @override
  String get pdfCatExchange => 'Wymiana';

  @override
  String get pdfStatusConfirmed => 'Potwierdzona';

  @override
  String get pdfStatusPending => 'Oczekuje';

  @override
  String get pdfStatusUnclaimed => 'Nieodebrana';

  @override
  String get pdfStatusCompleted => 'Zakończona';

  @override
  String get pdfStatusFilled => 'Zrealizowana';

  @override
  String get pdfStatusFailed => 'Nieudana';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count realizacji',
      many: '$count realizacji',
      few: '$count realizacje',
      one: '1 realizacja',
    );
    return '$_temp0, opłaty $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wpisu',
      many: '$count wpisów',
      few: '$count wpisy',
      one: '1 wpis',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Cena BTC $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tx',
      many: '$count tx',
      few: '$count tx',
      one: '1 tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, netto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Ten raport służy wyłącznie do orientacji. Nie jest dokumentem podatkowym i może być niepełny lub niedokładny.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'raport aktywności kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks.';

  @override
  String get hlBookPrice => 'Cena';

  @override
  String get hlBookSize => 'Wielkość';

  @override
  String get hl24hHigh => 'Maks. 24h';

  @override
  String get hl24hLow => 'Min. 24h';

  @override
  String get hl24hVolume => 'Wolumen 24h';

  @override
  String hlFundingIn(int minutes) {
    return 'za $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/godz. (≈ $annual w skali roku)';
  }

  @override
  String get chartIndFundingNote => 'Płatności między long i short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/godz. (≈ $annual w skali roku) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Łącznie $value';
  }

  @override
  String get chartFundingEmpty => 'Brak fundingu dla tych dat';

  @override
  String get chartFundingError => 'Nie udało się wczytać fundingu';

  @override
  String get hlWideSpreadAck =>
      'Rozumiem, że ten rynek ma teraz bardzo szeroki spread.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size przez $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Brak pozycji';

  @override
  String get pdfFooterTagline =>
      'kute. Portfel Bitcoin z samodzielnym przechowywaniem.';

  @override
  String get psbtShareText => 'Podpisz tę transakcję';

  @override
  String get usdSendAddressUnsupported =>
      'Na ten adres nie można wysłać dolarów.';

  @override
  String get usdSendConvertedFromDollars => 'Wymienione z twoich dolarów';

  @override
  String get polyPillTrending => 'Popularne';

  @override
  String get polyPillBreaking => 'Na czasie';

  @override
  String get polyPillNew => 'Nowe';

  @override
  String get polyPillLive => 'Na żywo';

  @override
  String get polyPillPolitics => 'Polityka';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Gospodarka';

  @override
  String get polyPillWorld => 'Świat';

  @override
  String get polyPillMore => 'Więcej';

  @override
  String get polySubAll => 'Wszystkie';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 godz.';

  @override
  String get polySub4h => '4 godz.';

  @override
  String get polySubDaily => 'Dzienne';

  @override
  String get polySubWeekly => 'Tygodniowe';

  @override
  String get polySubMonthly => 'Miesięczne';

  @override
  String get polySubYearly => 'Roczne';

  @override
  String get polySubPreMarket => 'Przed sesją';

  @override
  String get polySubFutures => 'Kontrakty terminowe';

  @override
  String get polySubFinance => 'Finanse';

  @override
  String get polyPillEsports => 'E-sport';

  @override
  String get polyPillGeopolitics => 'Geopolityka';

  @override
  String get polyPillTech => 'Technologia';

  @override
  String get polyPillCulture => 'Kultura';

  @override
  String get polyPillWeather => 'Pogoda';

  @override
  String get polyPillMentions => 'Wzmianki';

  @override
  String get polyPillElections => 'Wybory';

  @override
  String get polyPillArt => 'Sztuka';

  @override
  String get polySubTargets => 'Cele';

  @override
  String get polySubInstitutions => 'Instytucje';

  @override
  String get polySubIndustry => 'Branża';

  @override
  String get polySubProtocolMetrics => 'Metryki protokołów';

  @override
  String get polySubStocks => 'Akcje';

  @override
  String get polySubEarnings => 'Wyniki finansowe';

  @override
  String get polySubIndices => 'Indeksy';

  @override
  String get polySubCommodities => 'Surowce';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Spółki prywatne';

  @override
  String get polySubAcquisitions => 'Przejęcia';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Stopy Fed';

  @override
  String get polySubPredictionMarkets => 'Rynki prognoz';

  @override
  String get polySubTreasuries => 'Obligacje skarbowe';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Opady';

  @override
  String get polySubDrought => 'Susza';

  @override
  String get polySubGlobal => 'Globalne';

  @override
  String get polySubTornadoes => 'Tornada';

  @override
  String get polySubHurricanes => 'Huragany';

  @override
  String get polySubEarthquakes => 'Trzęsienia ziemi';

  @override
  String get polySubVolcanoes => 'Wulkany';

  @override
  String get polySubPandemics => 'Pandemie';

  @override
  String get polySportSoccer => 'Piłka nożna';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Krykiet';

  @override
  String get polySportBasketball => 'Koszykówka';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Futbol amerykański';

  @override
  String get polySportHockey => 'Hokej';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Tenis stołowy';

  @override
  String get polySportDarts => 'Rzutki';

  @override
  String get polySportVolleyball => 'Siatkówka';

  @override
  String get polySportHandball => 'Piłka ręczna';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Sporty walki';

  @override
  String get polySportMotorsports => 'Sporty motorowe';

  @override
  String get polySportCycling => 'Kolarstwo';

  @override
  String get polySportChess => 'Szachy';

  @override
  String get polyDayTomorrow => 'Jutro';

  @override
  String get polyMoreTitle => 'Wszystkie kategorie';

  @override
  String get polyStatsTitle => 'Statystyki';

  @override
  String get polyStatEnds => 'Koniec';

  @override
  String get polyStatEnded => 'Zakończono';

  @override
  String get polyRulesAndResolution => 'Zasady i rozstrzygnięcie';

  @override
  String polyCardMoveToday(String move) {
    return '$move dziś';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count więcej';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Rynki: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return 'Wol. $amount';
  }

  @override
  String get polyCountSoFar => 'Liczba dotąd';

  @override
  String get polyCountNow => 'Teraz';

  @override
  String get polyMapRepublican => 'Republikanie';

  @override
  String get polyMapDemocratic => 'Demokraci';

  @override
  String get polyMapIndependent => 'Niezależni';

  @override
  String get polyMapNotRepublican => 'Nie republikanie';

  @override
  String get polyMapNotDemocratic => 'Nie demokraci';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikanie prowadzą w $count z $total stanów';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraci prowadzą w $count z $total stanów';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Tak” prowadzi w $count z $total stanów';
  }

  @override
  String get polyMapNoMarket => 'Brak otwartego rynku';

  @override
  String get polyMapChanceOfYes => 'Szansa na „Tak”';

  @override
  String get polyMapTapToBuild => 'Stuknij stany, aby zbudować swoją mapę';

  @override
  String get polyMapMostLikely => 'Najbardziej prawdopodobna mapa';

  @override
  String get polyMapYourMap => 'Twoja mapa';

  @override
  String get polyMapNoSuchMap => 'Brak rynku dla tej mapy';

  @override
  String get polyMapBackToMostLikely =>
      'Wróć do najbardziej prawdopodobnej mapy';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side na Twojej mapie';
  }

  @override
  String get polyPillWatchlist => 'Obserwowane';

  @override
  String get polyWatchlistAdd => 'Dodaj do obserwowanych';

  @override
  String get polyWatchlistRemove => 'Usuń z obserwowanych';

  @override
  String get hlWatchlistCreate => 'Utwórz listę obserwowanych';

  @override
  String get hlWatchlistCreateHint =>
      'Wybierz rynki, które śledzisz. Inwestowanie będzie się na nich otwierać.';

  @override
  String get livestreamInMiniPlayer => 'Odtwarzanie w miniodtwarzaczu';

  @override
  String polyLivePossession(String team) {
    return '$team przy piłce';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Presja: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Odczyt wyłącznie z cen rynkowych: szansa na wygraną wzrosła o $points pkt w $minutes min bez zmiany wyniku.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Odczyt wyłącznie z cen rynkowych: szansa na wygraną wzrosła o $points pkt w $minutes min bez zmiany wyniku, a cena Powyżej też rośnie.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Wcześniejsze mapy $score';
  }

  @override
  String get polyGameMoneyline => 'Zwycięzca';

  @override
  String get polyGameSpread => 'Handicap';

  @override
  String get polyGameTotal => 'Suma';

  @override
  String get polyMoreMarkets => 'Więcej rynków';

  @override
  String get polyGroupHalves => 'Połowy';

  @override
  String get polyGroupQuarters => 'Kwarty';

  @override
  String get polySubStreams => 'Transmisje';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Podczas meczu na żywo zlecenia czekają $seconds s, zanim trafią do arkusza.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Punkty';

  @override
  String get polyMarkerCorrection => 'Wynik poprawiony';

  @override
  String get polyMarkerFinal => 'Koniec';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Koniec · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Dziś $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Jutro $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Koniec dziś o $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Koniec jutro o $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Start za $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Przerwa';

  @override
  String get polyMarkerSecondHalf => '2. połowa';

  @override
  String get polyMarkerFullTime => 'Koniec meczu';

  @override
  String polyMarkerSet(String number) {
    return 'Set $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Mapa $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Mapa $number wygrana';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number dla $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (czas przybliżony)';
  }

  @override
  String get livestreamMiniPlayer => 'Miniodtwarzacz';

  @override
  String livestreamOnHost(String host) {
    return 'Na żywo w $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Teraz odtwarzane: $title';
  }

  @override
  String get hlPillTrending => 'Popularne';

  @override
  String get hlKindAll => 'Wszystkie';

  @override
  String get comboCombineTitle => 'Połącz w jedną prognozę';

  @override
  String get comboCombineSubtitle =>
      'Jedna kwota. Każde zdarzenie musi wygrać, za to wypłata jest większa.';

  @override
  String get comboStake => 'Kwota';

  @override
  String get comboGettingPrice => 'Pobieranie ceny';

  @override
  String get comboPaysIfAllWin => 'Wypłata, jeśli wygrają wszystkie zdarzenia';

  @override
  String get comboMultiplier => 'Mnożnik';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cena ważna przez $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Odświeżanie ceny';

  @override
  String get comboGetNewPrice => 'Pobierz nową cenę';

  @override
  String get comboNoPrice =>
      'Brak ceny dla tej prognozy łączonej. Spróbuj innej kwoty lub innych zdarzeń.';

  @override
  String get comboPriceFailed => 'Nie udało się pobrać ceny. Spróbuj ponownie.';

  @override
  String get comboTooManyPrices =>
      'Za dużo zapytań o cenę. Poczekaj minutę i spróbuj ponownie.';

  @override
  String get comboPlace => 'Złóż prognozę łączoną';

  @override
  String get comboPlaced => 'Prognoza łączona złożona';

  @override
  String comboPlacedBody(String amount) {
    return 'Wypłaca $amount, jeśli wygrają wszystkie zdarzenia.';
  }

  @override
  String get comboSettling =>
      'Prognoza łączona jest rozliczana. Będziemy to sprawdzać.';

  @override
  String get comboDeclined =>
      'Cena została wycofana, zanim prognoza łączona została zrealizowana. Nic nie wydano.';

  @override
  String get comboPriceChanged =>
      'Cena się zmieniła. Sprawdź nową cenę i potwierdź ponownie.';

  @override
  String get comboStillSettling =>
      'Wcześniejsza prognoza łączona jest wciąż rozliczana. Spróbuj ponownie za chwilę.';

  @override
  String comboLegsLabel(int count) {
    return 'Prognoza łączona · zdarzenia: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Potwierdź prognozę łączoną (zdarzenia: $count)';
  }

  @override
  String get stepUpReasonComboClose => 'Potwierdź zamknięcie prognozy łączonej';

  @override
  String get combosTitle => 'Prognozy łączone';

  @override
  String get comboPotentialPayout => 'Możliwa wypłata';

  @override
  String get comboEstimatedValue => 'Szac. wartość';

  @override
  String get comboEstimateNote =>
      'Szacunek na podstawie cen zdarzeń. Dokładna cena pojawi się przy zamknięciu.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Rozliczono $settled z $total zdarzeń';
  }

  @override
  String get comboLegWon => 'Wygrane';

  @override
  String get comboLegLost => 'Przegrane';

  @override
  String get comboLegOpen => 'Otwarte';

  @override
  String get comboLegVoid => 'Unieważnione';

  @override
  String get comboLegs => 'Zdarzenia';

  @override
  String get comboChartEstimate => 'Szacowana wartość w czasie';

  @override
  String get comboChartUnavailable => 'Brak wykresu dla tej prognozy łączonej';

  @override
  String get comboClose => 'Zamknij prognozę łączoną';

  @override
  String comboCloseFor(String amount) {
    return 'Otrzymasz $amount';
  }

  @override
  String get comboCloseExact => 'Dokładna kwota po opłatach';

  @override
  String comboClosed(String amount) {
    return 'Prognoza łączona zamknięta za $amount';
  }

  @override
  String get comboNoBuyers =>
      'Nikt teraz nie kupuje tej prognozy łączonej. Spróbuj później.';

  @override
  String comboClaim(String amount) {
    return 'Odbierz $amount';
  }

  @override
  String get comboLost => 'Ta prognoza łączona przegrała';

  @override
  String get hlOrdersEndedTitle => 'Zakończone przez Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Anulowane: za mało depozytu, aby utrzymać zlecenie.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Anulowane: mogło tylko zmniejszyć pozycję, której już nie ma.';

  @override
  String get hlOrderEndedSibling =>
      'Anulowane: powiązany take-profit lub stop-loss został zrealizowany.';

  @override
  String get hlOrderEndedOiCap =>
      'Anulowane: ten rynek osiągnął limit otwartych pozycji.';

  @override
  String get hlOrderEndedDelisted => 'Anulowane: ten rynek został wycofany.';

  @override
  String get hlOrderEndedLiquidated =>
      'Anulowane: pozycja została zlikwidowana.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Anulowane: zostałoby zawarte z innym twoim zleceniem.';

  @override
  String get hlOrderEndedScheduled => 'Anulowane przez zaplanowane anulowanie.';

  @override
  String get hlOrderEndedTriggered =>
      'Aktywowane: cena została osiągnięta i zlecenie wysłano.';

  @override
  String get hlOrderEndedRejected => 'Odrzucone przez Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Zakończone przez Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Zlecenie $coin zrealizowane';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit $coin aktywowany';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss $coin aktywowany';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Zlecenie warunkowe $coin wysłane';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Twoja pozycja $coin została zlikwidowana';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin jest $distance od ceny likwidacji ($price). Dodaj depozyt lub zmniejsz pozycję.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Funding $coin jest wysoki: twoja pozycja płaci około $amount dziennie.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Zlecenie $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Następny funding za $time: zapłacisz około $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Następny funding za $time: otrzymasz około $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin jest $distance od ceny take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin jest $distance od ceny stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Presja kupna/sprzedaży';

  @override
  String get hlLayerPressureNote =>
      'Udział kupna i sprzedaży w ostatnich 5 minutach';

  @override
  String get hlLayerBigTrades => 'Duże transakcje';

  @override
  String get hlLayerBigTradesNote =>
      'Nietypowo duże transakcje od otwarcia wykresu';

  @override
  String get hlLayerOi => 'Sygnał otwartych pozycji';

  @override
  String get hlLayerOiNote =>
      'Pokazywany po 10 minutach na wykresie, gdy gwałtownie się zmienia';

  @override
  String get hlLayerCrowd => 'Poziomy z Prognoz';

  @override
  String get hlLayerCrowdNote => 'Szanse na osiągnięcie ceny według Prognoz';

  @override
  String get hlLayerMacro => 'Daty Fed i inflacji';

  @override
  String get hlLayerMacroNote =>
      'Następna decyzja Fed i raport o inflacji w USA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent do $date';
  }

  @override
  String get hlChartFedDecision => 'Decyzja Fed';

  @override
  String get hlChartUsInflation => 'Inflacja w USA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Otwarte pozycje rosną: $percent w $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Otwarte pozycje spadają: $percent w $minutes min';
  }

  @override
  String get hlMarginAdd => 'Dodaj depozyt';

  @override
  String get hlMarginRemove => 'Wycofaj depozyt';

  @override
  String get hlMarginAddExplain =>
      'Większy depozyt oddala cenę likwidacji. Pochodzi z dostępnej gotówki.';

  @override
  String get hlMarginRemoveExplain =>
      'Mniejszy depozyt przybliża cenę likwidacji. Wraca do dostępnej gotówki.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Dostępne: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Można wycofać: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Dźwignia po';

  @override
  String get hlMarginTooMuch => 'To więcej, niż możesz przenieść.';

  @override
  String get hlMarginAdded => 'Depozyt dodany';

  @override
  String get hlMarginRemoved => 'Depozyt wycofany';

  @override
  String hlMarginStepUp(String coin) {
    return 'Zmień depozyt dla $coin';
  }

  @override
  String get hlPositionMoney => 'Twoje pieniądze w pozycji';

  @override
  String get hlIfYouCloseNow => 'Jeśli zamkniesz teraz';

  @override
  String get hlMargin => 'Depozyt';

  @override
  String get hlPositionSizeExplain =>
      'Wielkość pozycji to kwota, którą kontroluje dźwignia, a nie twoje pieniądze. Po zamknięciu odzyskujesz depozyt plus zysk lub stratę.';

  @override
  String get hlLiquidation => 'Likwidacja';

  @override
  String hlLiqAway(String percent) {
    return 'w odległości $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Brak ceny likwidacji';

  @override
  String get hlMarginModeAdd => 'Dodaj';

  @override
  String get hlMarginModeRemove => 'Wycofaj';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Dodaj depozyt do $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Wycofaj depozyt z $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Dodaje $amount z salda Inwestowania do tej pozycji.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Przenosi $amount z tej pozycji z powrotem na saldo Inwestowania.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Cena likwidacji zmienia się z $from na $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Twoje saldo Inwestowania zmienia się z $from na $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'To zmienia też dźwignię i tryb depozytu otwartej pozycji $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin osiągnął limit otwartych pozycji. Zlecenia zwiększające pozycję mogą zostać odrzucone. Zmniejszanie lub zamykanie nadal działa.';
  }

  @override
  String get hlRejectTick =>
      'Cena nie pasuje do kroków cenowych tego rynku. Spróbuj bardziej zaokrąglonej ceny.';

  @override
  String get hlRejectMinNotional =>
      'Zlecenia muszą mieć wartość co najmniej 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'To zlecenie może tylko zmniejszyć pozycję, a zwiększyłoby ją. Pozycja mogła już zostać zamknięta.';

  @override
  String get hlRejectPostOnly =>
      'Zlecenie post-only nie może zostać zrealizowane od razu. Odsuń cenę od rynku.';

  @override
  String get hlRejectNoLiquidity =>
      'Po tej cenie nie było z kim zawrzeć transakcji. Spróbuj ponownie lub dopuść większy poślizg.';

  @override
  String get hlRejectTpsl =>
      'Cena take-profit lub stop-loss jest po złej stronie bieżącej ceny.';

  @override
  String get hlRejectOiCap =>
      'Ten rynek osiągnął limit otwartych pozycji, więc zwiększanie pozycji jest wstrzymane. Nadal możesz ją zmniejszyć lub zamknąć.';

  @override
  String get hlRejectOracle => 'Ta cena jest za daleko od ceny rynkowej.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Źródło';

  @override
  String get portfolioStatVolume => 'Wolumen obrotu';

  @override
  String get portfolioStatTrades => 'Transakcje';

  @override
  String get investingDeposit => 'Wpłata na Inwestowanie';

  @override
  String get predictionsDeposit => 'Wpłata na Prognozy';

  @override
  String get walletActionsTitle => 'Centrum finansowe';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent całości';
  }

  @override
  String get shareHeaderLabel => 'Wyślij znajomemu';

  @override
  String get bragPositionAction => 'Pochwal się tą pozycją';

  @override
  String get bragPositionActionSub => 'Karta z twoim wynikiem';

  @override
  String get bragPortfolioAction => 'Pochwal się swoim portfolio';

  @override
  String get bragBarLabel => 'Udostępnij i pochwal się';

  @override
  String get bragPortfolioBarLabel => 'Udostępnij portfolio';

  @override
  String get bragPnlBarLabel => 'Udostępnij zyski';

  @override
  String get bragMyPnl => 'Moje zyski';

  @override
  String bragShareText(String title, String link) {
    return '$title w Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Moje portfolio';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count więcej',
      one: '+$count więcej',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kod';

  @override
  String get bragSinceYouBought => 'Od zakupu';

  @override
  String get bragAboutIt => 'Pochwal się';

  @override
  String get positionShareCardSub => 'Wyślij rynek albo pochwal się wynikiem';

  @override
  String get recoverYourAccountTitle => 'Odzyskaj konto';

  @override
  String get barNeedAmount => 'Wpisz kwotę';

  @override
  String get barNeedLowerAmount => 'Zmniejsz kwotę';

  @override
  String get barNeedRaiseAmount => 'Zwiększ kwotę';

  @override
  String get barNeedRecipient => 'Dodaj odbiorcę';

  @override
  String get barNeedNetwork => 'Wybierz sieć';

  @override
  String get barNeedCoin => 'Wybierz monetę';

  @override
  String get barNeedAddress => 'Wklej adres';

  @override
  String get barNeedValidAddress => 'Sprawdź adres';

  @override
  String get barNeedTick => 'Zaznacz pole, aby kontynuować';

  @override
  String get barNeedPin => 'Wpisz 6-cyfrowy PIN';

  @override
  String get barNeedPinAgain => 'Wpisz PIN ponownie';

  @override
  String get barNeedPinCreate => 'Utwórz';

  @override
  String get barNeedName => 'Wpisz nazwę';

  @override
  String get barNeedCode => 'Wpisz kod';

  @override
  String get barNeedPhrase => 'Wpisz swoje 12 słów';

  @override
  String get passkeyChoiceHaveWallet => 'Mam już portfel';

  @override
  String get startLogIn => 'Zaloguj się';

  @override
  String get logInChoiceDescription => 'Wybierz, jak otworzysz swój portfel.';

  @override
  String get logInWithWords => 'Użyj swoich 12 słów';

  @override
  String get barNeedPublicKey => 'Wklej klucz publiczny';

  @override
  String get barNeedNote => 'Napisz notatkę';

  @override
  String get barNeedFee => 'Wybierz opłatę';

  @override
  String get barNeedPrice => 'Pobieranie ceny…';

  @override
  String get barNeedOption => 'Wybierz opcję';

  @override
  String get barNeedWallet => 'Wybierz portfel';

  @override
  String get barNeedCheckAmount => 'Sprawdź kwotę';

  @override
  String get barNeedWait => 'Chwileczkę…';

  @override
  String get searchPredictionsOrManageAi => 'Szukaj prognoz lub zarządzaj z AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Szukaj inwestycji lub zarządzaj z AI';

  @override
  String get searchOrManageAi => 'Szukaj lub zarządzaj z AI';

  @override
  String get connectOwnAiTitle => 'Połącz własne AI';

  @override
  String get connectOwnAiSubtitle =>
      'Pozwól Claude, ChatGPT lub Grokowi zarządzać twoim portfelem';

  @override
  String get financialHubAndSettings => 'Centrum finansowe i ustawienia';

  @override
  String get portfolioStatsActive => 'Aktywne';

  @override
  String get portfolioStatsHistoric => 'Historia';

  @override
  String get portfolioStatAtStake => 'Zaangażowana kwota';

  @override
  String get portfolioProfitLoss => 'Zyski';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zwiększ pozycję long · $amount',
        'other': 'Zwiększ pozycję short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zmniejsz pozycję long · $amount',
        'other': 'Zmniejsz pozycję short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zamknij pozycję long',
        'other': 'Zamknij pozycję short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Odwróć na long · $amount',
        'other': 'Odwróć na short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Masz pozycję long o wielkości $size $coin — to ją zwiększy',
        'other': 'Masz pozycję short o wielkości $size $coin — to ją zwiększy',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionReduces(
      String side, String size, String remaining, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long':
            'Masz pozycję long o wielkości $size $coin — to zmniejszy ją do $remaining $coin',
        'other':
            'Masz pozycję short o wielkości $size $coin — to zmniejszy ją do $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Masz pozycję long o wielkości $size $coin — to ją zamknie',
        'other': 'Masz pozycję short o wielkości $size $coin — to ją zamknie',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionFlips(
      String side, String size, String remainder, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long':
            'Masz pozycję long o wielkości $size $coin — to ją zamknie i otworzy pozycję short o wielkości $remainder $coin',
        'other':
            'Masz pozycję short o wielkości $size $coin — to ją zamknie i otworzy pozycję long o wielkości $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zwiększono pozycję long',
        'other': 'Zwiększono pozycję short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zmniejszono pozycję long · $size $coin',
        'other': 'Zmniejszono pozycję short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zamknięto pozycję long',
        'other': 'Zamknięto pozycję short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Odwrócono na long · $size $coin',
        'other': 'Odwrócono na short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Inwestycje łącznie';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount w drodze do $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount wraca z $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount niedostępne do końca równoważenia';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Przychodzi $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Dodaj $amount do Dolarów';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimum na $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Prognozuj minimum na $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount na $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Dodaj $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Do minimum brakuje $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zwiększa twoją pozycję Long',
        'other': 'Zwiększa twoją pozycję Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · wypłaca $amount w razie wygranej';
  }

  @override
  String get slipMoveFee => 'Opłata za przeniesienie';

  @override
  String get slipMoveFromDollars => 'Przeniesienie z Dolarów';

  @override
  String get slipMoveFromBitcoin => 'Przeniesienie z Bitcoina';

  @override
  String get slipMoveFromInvesting => 'Przeniesienie z Inwestowania';

  @override
  String get slipMoveFromPredictions => 'Przeniesienie z Prognoz';

  @override
  String get addMoneyToInvestments => 'Dodaj środki do Dolarów';

  @override
  String get depositFromSpendingWallet => 'Twój portfel wydatków';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Twój portfel wydatków · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Uzyskaj adres, na który wyślesz dolary';

  @override
  String get portfolioStatOpenPnl => 'Otwarte zyski';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Wyślij $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Przenieś $amount do $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered dostarczono · $remaining pozostało';
  }

  @override
  String get activityPartlyDone => 'Częściowo wykonano';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount nadal jest na koncie $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Twoje $amount jest w $balance. Dotknij, aby przenieść do Bitcoina';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Twoje $amount jest w $balance. Wysyłka nie została zrealizowana';
  }

  @override
  String get usdReceiveDepositNow => 'Wpłać teraz';

  @override
  String get usdReceiveFromYourWallet => 'Z twojego portfela';

  @override
  String get usdReceiveFromAnotherWallet => 'Z innego portfela lub giełdy';

  @override
  String get receiveAnotherCrypto => 'Inne krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins i inne';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first i $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Do twojego portfela';

  @override
  String get usdWithdrawToAnotherWallet => 'Do innego portfela lub na giełdę';

  @override
  String get usdWithdrawNow => 'Wypłać teraz';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Dodawanie $amount do Dolarów';
  }

  @override
  String get slipStepPreparingPrediction => 'Przygotowujemy Twoją prognozę';

  @override
  String get slipStepPreparingOrder => 'Przygotowujemy Twoje zlecenie';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Stawianie $amount na $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Otwieranie $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Trwa to dłużej, niż oczekiwano. Chwilę cierpliwości, prawie gotowe.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Twoje $amount jest w Dolarach. Stuknij, aby złożyć.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Dodanie do Dolarów nie powiodło się. Twój bitcoin wraca.';

  @override
  String get slipFundingPriceMoved => 'Cena zmieniła się zbyt szybko.';

  @override
  String get slipFundingRoundClosed =>
      'Ta runda zamknęła się, zanim dotarły Twoje pieniądze.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cena zmieniła się na $price, gdy Twoje pieniądze były w drodze.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Ta runda się skończyła, gdy Twoje pieniądze były w drodze. Twoje $amount jest w Prognozach.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Twoje $amount jest w Prognozach. Stuknij, aby spróbować ponownie.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Twoje $amount jest w Inwestowaniu. Stuknij, aby spróbować ponownie.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Dodawanie $amount depozytu do $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Twoje $amount jest w Dolarach. Stuknij, aby dodać depozyt.';
  }

  @override
  String get positionProtectIt => 'Zabezpiecz';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Jeśli $market spadnie do $price, ta pozycja zostanie zamknięta i stracisz $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Jeśli $market wzrośnie do $price, ta pozycja zostanie zamknięta i stracisz $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Jeśli $outcome przegra, stracisz $cost; jeśli wygra, dostaniesz $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Przenoszenie $amount z salda $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Przeniesiono $amount z salda $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Przenoszenie $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Przeniesiono $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return 'Nie przeniesiono $amount z salda $source';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Trasa $source zajęta, idziemy przez saldo $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Z salda $source idziemy przez saldo $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Trasa $source niedostępna, idziemy przez saldo $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Kwota za mała na bezpośrednią drogę z salda $source, idziemy przez saldo $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Twoje $amount jest w $balance. Zlecenie nie zostało zrealizowane';
  }

  @override
  String get moneyStepConverting => 'Zamiana na pUSD';

  @override
  String get moneyStepConverted => 'Zamieniono na pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Czekamy, aż dotrze wszystko',
      two: 'Czekamy, aż dotrą oba',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystko dotarło',
      two: 'Oba dotarły',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Przenosimy $amount1 z $source1 i $amount2 z $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Przenosimy $amount z $count sald';
  }

  @override
  String get moneyStepApproving => 'Zatwierdzanie wydatków';

  @override
  String get moneyStepApproved => 'Wydatki zatwierdzone';

  @override
  String get moneyStepConfirming => 'Potwierdzanie salda';

  @override
  String get moneyStepConfirmed => 'Saldo potwierdzone';

  @override
  String get moneyStepCrediting => 'Zasilanie salda handlowego';

  @override
  String get moneyStepCredited => 'Zasilono saldo handlowe';

  @override
  String moneyStepBuying(String amount) {
    return 'Przenoszenie $amount do Bitcoina';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Przeniesiono $amount do Bitcoina';
  }

  @override
  String get moneyStepArriving => 'Wpływa na saldo Bitcoin';

  @override
  String get moneyStepArrived => 'Wpłynęło na saldo Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Wysyłanie $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Wysłano $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'W $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count z $total dotarło';
  }

  @override
  String get moneyJourneyPlaced => 'Złożono!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Zwrócono na Twój adres w sieci $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Aby je przenieść, użyj portfela takiego jak MetaMask z tą samą frazą odzyskiwania.';

  @override
  String get cctpRefundContactSupport =>
      'Aby je przenieść, skontaktuj się z pomocą.';

  @override
  String get portfolioSectionPnlCharts => 'Zyski';

  @override
  String get portfolioSectionBalances => 'Pozycje';

  @override
  String balanceChangePastWeek(String change) {
    return '$change w ostatnim tygodniu';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change w ostatnim miesiącu';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change w ostatnich 3 miesiącach';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change w ostatnim roku';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change łącznie';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change od $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Bez zmian w ostatnim tygodniu';

  @override
  String get balanceNoChangePastMonth => 'Bez zmian w ostatnim miesiącu';

  @override
  String get balanceNoChangePast3Months => 'Bez zmian w ostatnich 3 miesiącach';

  @override
  String get balanceNoChangePastYear => 'Bez zmian w ostatnim roku';

  @override
  String balanceNoChangeSince(String date) {
    return 'Bez zmian od $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Bez zmian, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Gdy będziesz mieć bitcoiny, tu zobaczysz zmiany swojego salda';

  @override
  String get balanceChartEmptyDollars =>
      'Gdy będziesz mieć dolary, tu zobaczysz zmiany swojego salda';

  @override
  String get chartPeriodPastDay => 'Ostatnia doba';

  @override
  String get chartPeriodPastWeek => 'Ostatni tydzień';

  @override
  String get chartPeriodPastMonth => 'Ostatni miesiąc';

  @override
  String get chartPeriodPast3Months => 'Ostatnie 3 miesiące';

  @override
  String get chartPeriodPastYear => 'Ostatni rok';

  @override
  String get chartPeriodAllTime => 'Cały okres';

  @override
  String get chartNoChange => 'Bez zmian';

  @override
  String get pnlChartNoHistory =>
      'Twoje zyski pojawią się po pierwszej pozycji.';

  @override
  String get balanceChartNoHistory =>
      'Historia salda zaczyna się od pierwszej transakcji.';

  @override
  String get pnlChartEmpty =>
      'Gdy zaczniesz handlować lub przewidywać, tu zobaczysz swoje zyski';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji',
      many: '$count pozycji',
      few: '$count pozycje',
      one: '1 pozycja',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Dostępne do inwestowania';

  @override
  String get portfolioNoOpenPositions => 'Brak otwartych pozycji';

  @override
  String portfolioRowShares(String shares, String price) {
    return 'Udziały: $shares · śr. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'wejście $price';
  }

  @override
  String get activityOnItsWay => 'W drodze';

  @override
  String get investingTradfi => 'Tradycyjne';

  @override
  String get purchaseShort => 'Kup';

  @override
  String get categoryGroupDiscover => 'Odkrywaj';

  @override
  String get categoryGroupMarkets => 'Rynki';

  @override
  String get categoryGroupTopics => 'Tematy';

  @override
  String get categoryGroupTrendingNow => 'Na czasie';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rynku',
      many: '$count rynków',
      few: '$count rynki',
      one: '1 rynek',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Najaktywniejsze';

  @override
  String get categoryStatToday => 'dzisiaj';

  @override
  String categoryStatVolToday(String amount) {
    return 'Wol. $amount dzisiaj';
  }

  @override
  String categoryAllOf(String group) {
    return 'Wszystko: $group';
  }

  @override
  String get searchHomeMovingNow => 'Teraz w ruchu';

  @override
  String get searchHomeTrendingPredictions => 'Popularne prognozy';

  @override
  String get barPickMarketGroup => 'Wybierz grupę rynków';

  @override
  String get barPickMarketGroupSub => 'lub poproś Sala, by jakąś znalazł';

  @override
  String get barShareWithFriends => 'Wyślij znajomemu';

  @override
  String get barShareMarketSub => 'Wyślij rynek lub prognozę';

  @override
  String get barSharePositionSub => 'Wyślij rynek lub swoją pozycję';

  @override
  String get shareTheMarket => 'Wyślij rynek';

  @override
  String get shareTheMarketSub => 'Dostają link, żeby go obejrzeć';

  @override
  String get shareThisPosition => 'Wyślij tę pozycję';

  @override
  String get shareThisPositionSub => 'Rynek i jak ci idzie';

  @override
  String get sendThisPrediction => 'Wyślij tę prognozę';

  @override
  String get sendThisInvestment => 'Wyślij tę inwestycję';

  @override
  String get sendThisPickSub => 'Dostaną twój wybór gotowy do złożenia';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Zainwestowano';

  @override
  String get portfolioAvailableLabel => 'Dostępne';

  @override
  String get balanceNoHistoryTitle => 'Brak historii salda';

  @override
  String get balanceNoHistorySub => 'Zacznie się od pierwszej transakcji.';

  @override
  String balanceGoalLevel(int level) {
    return 'Poziom $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Drzemka';

  @override
  String get balanceLevelName1 => 'Kute Moneta';

  @override
  String get balanceLevelName2 => 'Kute Stosik';

  @override
  String get balanceLevelName3 => 'Kute Podium';

  @override
  String get balanceLevelName4 => 'Kute Teczka';

  @override
  String get balanceLevelName5 => 'Kute Skarbiec';

  @override
  String get balanceLevelName6 => 'Kute Wieża';

  @override
  String get balanceLevelName7 => 'Kute Sztabki';

  @override
  String get balanceLevelName8 => 'Kute Stos';

  @override
  String get balanceLevelName9 => 'Kute Korona';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Poza wykresami Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% do $goal';
  }

  @override
  String get balanceGoalsHeading => 'Cele';

  @override
  String get balanceGoalsTab => 'Cele';

  @override
  String get balanceLadderTitle => 'Poziomy';

  @override
  String balanceLadderFrom(String amount) {
    return 'Od $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Poniżej $amount';
  }

  @override
  String get balanceGoalNext => 'Następny cel';

  @override
  String balanceGoalToGo(String amount) {
    return 'Jeszcze $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Następny: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Przenieś $amount do Dolarów';
  }

  @override
  String get balanceGoalMovePlain => 'Przenieś do Dolarów';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Przekroczono $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin i dolary razem. Sal udaje, że to nic takiego.';

  @override
  String get pnlNoHistoryTitle => 'Brak zysków';

  @override
  String get pnlByVenue => 'Według platformy';

  @override
  String get portfolioPnlAllVenues => 'Wszystko';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozycji poza wykresem (brak historii)',
      many: '$count pozycji poza wykresem (brak historii)',
      few: '$count pozycje poza wykresem (brak historii)',
      one: '1 pozycja poza wykresem (brak historii)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Wzrost o $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Spadek o $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Jesteś na plusie $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Jesteś na minusie $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Z zamkniętych pozycji';

  @override
  String get portfolioPnlOnOpen => 'Na otwartych pozycjach';

  @override
  String get portfolioPnlByProduct => 'Według produktu';

  @override
  String get portfolioClosedPositions => 'Zamknięte pozycje';

  @override
  String get portfolioBrowseInvesting => 'Przeglądaj inwestycje';

  @override
  String get dollarsStartInvesting => 'Zacznij inwestować';

  @override
  String get activityFilterTrades => 'Transakcje';

  @override
  String get activityFilterPayouts => 'Wypłaty';

  @override
  String get activityFilterTransfers => 'Przelewy';

  @override
  String activityRowClosedLong(String coin) {
    return 'Zamknięto · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Zamknięto · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Zrealizowany, od początku';

  @override
  String get pnlStatUnrealisedAllTime => 'Niezrealizowany, od początku';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Zainwestowano w $venue';
  }

  @override
  String get pnlStatWinRate => 'Skuteczność';

  @override
  String get portfolioAllTime => 'Cały okres';

  @override
  String get barWhatIsThis => 'Co to jest?';

  @override
  String get barReceiveExplainSub => 'Sal wyjaśnia, jak działa odbieranie';

  @override
  String get barReceiveQuestion =>
      'Wyjaśnij ten ekran odbierania: kod QR, adres Lightning, Ujednolicony vs Tylko Bitcoin vs Tylko Lightning i co znaczy „Przyjmuje też”';

  @override
  String get barScannerLabel => 'Co mogę zeskanować?';

  @override
  String get barScannerQuestion =>
      'Co mogę zeskanować skanerem Kute: adresy, faktury, kody QR, i co się dzieje po skanowaniu?';

  @override
  String get barBackupLabel => 'Po co kopia zapasowa?';

  @override
  String get barBackupQuestion =>
      'Po co robić kopię zapasową portfela, czym jest fraza odzyskiwania i jak ją bezpiecznie przechowywać?';

  @override
  String get barReceiptLabel => 'Co tu się stało?';

  @override
  String get barReceiptQuestion =>
      'Wyjaśnij to potwierdzenie transakcji: co zostało przesłane, opłaty, status i co znaczy każda linia';

  @override
  String get barAskSalSub => 'Zapytaj Sala o ten ekran';

  @override
  String get barMoveMoney => 'Przenieś pieniądze';

  @override
  String get barMoveMoneySub => 'zapytaj Sala, gdzie je przenieść';

  @override
  String get barAskWhatNext => 'Zapytaj Sala, co dalej';

  @override
  String get barAskAboutKute => 'Zapytaj Sala o Kute';

  @override
  String get searchHomeRecent => 'Ostatnie';

  @override
  String get searchHomeClear => 'Wyczyść';

  @override
  String get searchScopeTitle => 'Szukaj w';

  @override
  String get searchShowMore => 'Pokaż więcej';

  @override
  String get shareSendToAnyone => 'Wyślij komukolwiek';

  @override
  String get shareSendToAnyoneSubtitle => 'Link do odebrania w Kute';

  @override
  String get shareWhoIsItFor => 'Dla kogo to jest?';

  @override
  String get shareFirstNameHint => 'Imię (opcjonalnie)';

  @override
  String get shareCreateLink => 'Utwórz link';

  @override
  String get shareCreatingLink => 'Tworzenie linku';

  @override
  String get shareCreateFailed =>
      'Nie udało się utworzyć linku. Spróbuj ponownie.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount w Bitcoinie';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, wysyłam ci $amount przez Kute. Odbierz tutaj: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Wysyłam ci $amount przez Kute. Odbierz tutaj: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, wysyłam ci prognozę w Kute: $title: $outcome, $amount. Odbierz: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Wysyłam ci prognozę w Kute: $title: $outcome, $amount. Odbierz: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, wysyłam ci inwestycję w Kute: $title: $outcome, $amount. Odbierz: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Wysyłam ci inwestycję w Kute: $title: $outcome, $amount. Odbierz: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link wysłany · czeka, aż $name odbierze';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Link wysłany · czeka na odbiór';

  @override
  String get shareLinkClaimedReady => 'Odebrano · gotowe do wysłania';

  @override
  String get shareLinkPaid => 'Wysłano';

  @override
  String get shareLinkCancelled => 'Anulowano';

  @override
  String get shareLinkExpired => 'Wygasło';

  @override
  String get shareLinkCancel => 'Anuluj link';

  @override
  String get shareLinkCancelFailed =>
      'Nie udało się anulować linku. Spróbuj ponownie.';

  @override
  String get shareLinkShareAgain => 'Udostępnij ponownie';

  @override
  String get sharePendingLinksTitle => 'Wysłane linki';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name odbiera twoje $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Odebrano twoje $amount';
  }

  @override
  String get shareClaimedPromptBody =>
      'Wyślij teraz, aby zakończyć. Środki opuszczą portfel dopiero po twoim potwierdzeniu.';

  @override
  String get shareSendNow => 'Wyślij teraz';

  @override
  String get shareLater => 'Później';

  @override
  String get storageWarningBackupTitle => 'Zapisz swoje 12 słów';

  @override
  String get storageWarningBackupBody =>
      'Ten portfel znajduje się w tej przeglądarce. Przeglądarka może usunąć dane witryny, jeśli nie otworzysz jej przez 7 dni. Twoje 12 słów to jedyny sposób, by go odzyskać.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Dodaj Kute do ekranu początkowego';

  @override
  String get storageWarningHomeScreenBody =>
      'Na ekranie początkowym Kute zachowuje swoje dane, nawet jeśli przez jakiś czas go nie otwierasz. Otwórz menu Udostępnij i wybierz Do ekranu początkowego. Tam Kute zaczyna od zera: stuknij Zaloguj się i wpisz swoje 12 słów.';

  @override
  String get storageWarningDockTitle => 'Dodaj Kute do Docka';

  @override
  String get storageWarningDockBody =>
      'W Safari wybierz Plik, a potem Dodaj do Docka. Kute otwiera się wtedy z Docka jako osobna aplikacja, oddzielnie od Safari. Zaczyna od zera: wybierz Zaloguj się i wpisz swoje 12 słów.';

  @override
  String get shareSendFailed =>
      'Nie udało się wysłać. Kute zapyta ponownie przy następnym otwarciu.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender wysyła ci $amount';
  }

  @override
  String get claimSomeone => 'Ktoś';

  @override
  String claimMarketLine(String market) {
    return 'na prognozę: $market';
  }

  @override
  String get claimButton => 'Odbierz';

  @override
  String get claimClaiming => 'Odbieranie';

  @override
  String get claimOnItsWay => 'W drodze';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Dotrze, gdy $sender otworzy Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender wysyła ci prognozę';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender wysyła ci inwestycję';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Czekamy, aż $sender to wyśle';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount jest w twoich Dolarach';
  }

  @override
  String get claimPlacePrediction => 'Złóż prognozę';

  @override
  String get claimPlaceInvestment => 'Złóż inwestycję';

  @override
  String get claimOpenMarket => 'Otwórz rynek';

  @override
  String get claimAlreadyClaimed => 'Ten link został już odebrany.';

  @override
  String get claimExpired => 'Ten link wygasł.';

  @override
  String get claimUnavailable => 'Ten link jest niedostępny.';

  @override
  String get claimFailed => 'Nie udało się odebrać. Spróbuj ponownie.';

  @override
  String get claimNeedsWallet =>
      'Twój portfel wciąż się przygotowuje. Spróbuj ponownie za chwilę.';

  @override
  String get shareMarketShareLink => 'Wyślij link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Zobacz to w Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% szans';
  }

  @override
  String get sendRecipientSearchHint =>
      'Imię, telefon lub dowolny adres krypto';

  @override
  String get sendRecipientSearchHintNoPhone => 'Imię lub dowolny adres krypto';

  @override
  String get sendMoveToYourDollars => 'Przenieś na twoje Dolary';

  @override
  String get sendMoveToYourBitcoin => 'Przenieś na twój Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Odbiorca: $name';
  }

  @override
  String get sendWhatSubtitle => 'Co wysyłasz?';

  @override
  String get sendWhatGift => 'Prognoza lub inwestycja';

  @override
  String get sendDollarsTitle => 'Wyślij dolary';

  @override
  String sendCoinTitle(String coin) {
    return 'Wyślij $coin';
  }

  @override
  String get sendContacts => 'Kontakty';

  @override
  String get sendToAFriend => 'Wyślij znajomemu';

  @override
  String get sendToAFriendSub => 'Odbiorą to w Kute, bez portfela';

  @override
  String get sendDollarsToAFriend => 'Wyślij dolary znajomemu';

  @override
  String get sendSomeoneElse => 'Ktoś inny';

  @override
  String get sendAllowContactsInSettings => 'Zezwól na kontakty w Ustawieniach';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute może pokazać tylko kontakty, na które zezwolisz';

  @override
  String get sendNoContactsMatch => 'Brak pasujących kontaktów';

  @override
  String get sendContactsSearchHint => 'Szukaj kontaktów';

  @override
  String get sendContactsSeeYours => 'Pokaż swoje kontakty';

  @override
  String get sendContactsSeeYoursSub =>
      'Wysyłaj znajomym z książki telefonicznej';

  @override
  String sendLinkToPhone(String phone) {
    return 'Wyślij link na $phone';
  }

  @override
  String get sendBadgeKute => 'W Kute';

  @override
  String get sendBadgeLightning => 'Adres Lightning';

  @override
  String get usdReceiveFromYourBitcoin => 'Z twojego Bitcoina';

  @override
  String get receiveFromYourDollars => 'Z twoich Dolarów';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount w Dolarach';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin i Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'To nie jest adres $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Wyślij prognozę lub inwestycję';

  @override
  String get sendPickMarketSub => 'Wyszukaj rynek, potem wybierz stronę';

  @override
  String get sendPickMarketSearchHint => 'Szukaj w prognozach i inwestowaniu';

  @override
  String get sendPickMarketNoResults => 'Brak wyników';

  @override
  String get sendPickSideSub => 'Wybierz stronę, którą dostaną';

  @override
  String get shareSendAgainWhatsApp => 'Wyślij ponownie przez WhatsApp';

  @override
  String get shareSendAgainSms => 'Wyślij ponownie SMS-em';

  @override
  String get sendToLabel => 'Odbiorca';

  @override
  String get predictionsChance => 'szansa';

  @override
  String get actionSoon => 'Wkrótce';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Kup dolary';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ten menedżer haseł nie może przechowywać Twojego portfela Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Nie obsługuje klucza, którego potrzebuje Kute, więc nic nie zostało utworzone.';

  @override
  String get passkeyPrfUseApplePasswords => 'Użyj aplikacji Hasła';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Użyj Menedżera haseł Google';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Wybierz Hasła, gdy pojawi się pytanie';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Wybierz Menedżera haseł Google, gdy pojawi się pytanie';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Użyj zamiast tego frazy odzyskiwania';

  @override
  String get passkeyPrfTryAgain => 'Spróbuj ponownie';

  @override
  String get passkeyPrfSignInTitle =>
      'Ten menedżer haseł nie zwrócił Twojego klucza Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nic nie zostało zmienione. Spróbuj ponownie i wybierz menedżer haseł, w którym jest Twój klucz dostępu Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Nie obsługuje klucza, którego Kute potrzebuje do otwarcia portfela. Przywróć go zamiast tego frazą odzyskiwania.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Przywróć frazą odzyskiwania';

  @override
  String get passkeyChoiceWorksWithApple => 'Działa z aplikacją Hasła';

  @override
  String get passkeyChoiceWorksWithGoogle => 'Działa z Menedżerem haseł Google';

  @override
  String get sendRecipientSendingTo => 'Wysyłasz do';

  @override
  String get sendRecipientChange => 'Zmień';

  @override
  String get sendOtherContacts => 'Inne kontakty';

  @override
  String get chartSheetTitle => 'Wykres';

  @override
  String get chartIndEmaNote => 'Trend krótkoterminowy, szybko się odwraca';

  @override
  String get chartIndBb => 'Wstęgi Bollingera';

  @override
  String get chartIndBbNote => 'Jak bardzo cena zwykle się waha';

  @override
  String get chartIndRsiNote => 'Czy kupno lub sprzedaż są przesadzone';

  @override
  String get chartIndMacdNote => 'Momentum skręca w górę lub w dół';

  @override
  String get chartIndVwapNote => 'Średnia zapłacona cena ważona wolumenem';

  @override
  String get chartIndVolumeNote => 'Ile handlowano w każdym okresie';

  @override
  String get chartReset => 'Resetuj';

  @override
  String chartPaneLimit(String name) {
    return '$name wyłączony: pod wykresem mieszczą się dwa';
  }

  @override
  String get chartToolCursor => 'Kursor';

  @override
  String get chartToolHorizontalLine => 'Linia pozioma';

  @override
  String get chartToolPriceLine => 'Linia ceny';

  @override
  String get chartPriceLines => 'Linie ceny';

  @override
  String get chartPriceLineNew => 'Nowa linia';

  @override
  String get chartPriceLineNewNote => 'Sprawdzana tylko przy otwartym Kute';

  @override
  String get chartPriceLineAbove => 'Powyżej ceny';

  @override
  String get chartPriceLineBelow => 'Poniżej ceny';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Osiągnięto $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin osiągnął $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Masz $count linii ceny. Usuń jedną, aby dodać kolejną.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'To obecna cena. Wybierz poziom powyżej lub poniżej niej.';

  @override
  String get chartPriceLineTooFar =>
      'To za daleko od ceny. Wybierz bliższy poziom.';

  @override
  String get chartPriceLineRemoveTitle => 'Usunąć tę linię ceny?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin przy $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Usuń';

  @override
  String get chartMoreTools => 'Więcej';

  @override
  String get chartColor => 'Kolor';

  @override
  String get chartBlueColor => 'Niebieski';

  @override
  String get chartLineSolid => 'Linia ciągła';

  @override
  String get chartLineDashed => 'Linia przerywana';

  @override
  String get chartExtendLine => 'Przedłuż w prawo';

  @override
  String get chartLock => 'Zablokuj';

  @override
  String get chartUnlock => 'Odblokuj';

  @override
  String get chartDuplicate => 'Duplikuj';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Stuknij pierwszy punkt: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Teraz stuknij drugi punkt.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool pozostaje włączone. Stuknij, aby zakończyć.';
  }

  @override
  String get chartHintLocked => 'Zablokowane. Odblokuj, aby przesunąć.';

  @override
  String get chartHintPickToolKeep =>
      'Wybierz narzędzie. Stuknij dwukrotnie, aby pozostało włączone.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Notowany na platformie $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind notowany na platformie $venue przez Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind notowany na Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'kontrakt wieczysty na token krypto';

  @override
  String get hlAboutKindStockPerp => 'kontrakt wieczysty powiązany z akcjami';

  @override
  String get hlAboutKindCommodityPerp =>
      'kontrakt wieczysty powiązany z surowcami';

  @override
  String get hlAboutKindIndexPerp => 'kontrakt wieczysty powiązany z indeksem';

  @override
  String get hlAboutKindFxPerp => 'kontrakt wieczysty na parę walutową';

  @override
  String get hlAboutKindPreIpoPerp =>
      'kontrakt wieczysty na prywatną spółkę przed IPO';

  @override
  String get hlAboutKindRatesPerp => 'kontrakt wieczysty na stopę procentową';

  @override
  String get hlAboutKindPerp => 'kontrakt wieczysty';

  @override
  String get hlAboutKindSpot => 'token spot';

  @override
  String get hlAboutKindStockSpot => 'token spot śledzący akcje';

  @override
  String get hlAboutKindCommoditySpot => 'token spot śledzący surowiec';

  @override
  String get hlAboutKindIndexSpot => 'token spot śledzący indeks';

  @override
  String get receiptAskWhatHappened => 'Co tu się stało?';

  @override
  String receiptCardOnSide(String side) {
    return 'Jestem za $side';
  }

  @override
  String get receiptCardEntryChance => 'Szansa przy moim wejściu';

  @override
  String get receiptCardCashedOut => 'Spieniężone';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Sprzedane za $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Nie tym razem';

  @override
  String get receiptCardPaidOut => 'Wypłacone';

  @override
  String get receiptCardMoved => 'Przeniesione';

  @override
  String get receiptEdgeNoBank =>
      'Przy tej płatności nie ucierpiał żaden bank.';

  @override
  String get receiptEdgeSentNext => 'Wysłane. Następne.';

  @override
  String get receiptEdgeLanded => 'Dotarło. Zero formularzy.';

  @override
  String get receiptEdgeIncoming => 'Jest w drodze. Cierpliwość to funkcja.';

  @override
  String get receiptEdgeMoved => 'Te same pieniądze. Lepsze miejsce.';

  @override
  String get receiptEdgeStacked => 'Odłożone trochę więcej.';

  @override
  String get receiptEdgeTookSome => 'Zdjąłem trochę ze stołu.';

  @override
  String get receiptEdgeLockedIn => 'Postanowione. Teraz czekamy.';

  @override
  String get receiptEdgeOnRecord => 'Moja prognoza. Oficjalnie.';

  @override
  String get receiptEdgeTookWin => 'Wziąłem zysk i wyszedłem.';

  @override
  String get receiptEdgeCutIt => 'Ucięte. Idę dalej.';

  @override
  String get receiptEdgeInAndOut => 'Wejście i wyjście.';

  @override
  String get receiptEdgeWrongToday => 'Dziś pudło. Jutro znowu.';

  @override
  String get receiptEdgeLesson => 'Lekcja opłacona w całości.';

  @override
  String get receiptEdgeCollected => 'Przewidziałem. Odebrałem.';

  @override
  String get receiptEdgeOpened => 'W środku. Teraz kolej rynku.';

  @override
  String get receiptResult => 'Wynik';

  @override
  String get categoryFilterPrompt => 'Filtr';

  @override
  String activityPaidFrom(String source) {
    return 'Opłacono z: $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Opłacono z: $first i $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Następna · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset w górę czy w dół · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset w górę czy w dół · $minutes min';
  }

  @override
  String get sendFrequent => 'Częste';

  @override
  String get sendAllContacts => 'Wszystkie kontakty';

  @override
  String get shareCardReadyTitle => 'Twoja karta jest gotowa';

  @override
  String shareCardToday(String change) {
    return '$change dziś';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, dla ciebie';
  }

  @override
  String get shareCardForYou => 'Dla ciebie';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, typ dla ciebie';
  }

  @override
  String get shareCardPickForYou => 'Typ dla ciebie';

  @override
  String get shareCardInvestmentForYou => 'Inwestycja dla ciebie';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, inwestycja dla ciebie';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome wygra';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'w bitcoinie · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Odbierz w Kute';

  @override
  String get shareEdgeStockEarly => 'Niektórzy kupują przed nagłówkami.';

  @override
  String shareEdgeStockWelcome(String change) {
    return '$change w górę. Nie ma za co.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Było mówione.';
  }

  @override
  String get shareEdgeStockDiscount => 'Promocja, nie katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Kupuję, gdy ty panikujesz.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance mówi, że jestem za wcześnie, a nie w błędzie.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance tłumu się myli.';
  }

  @override
  String get shareEdgePredictionDare => 'Wybierz drugą stronę. No dalej.';

  @override
  String get shareEdgePredictionPolitics =>
      'Sondaże to opinie. Tu chodzi o pieniądze.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome albo nic.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Wydaj z głową. Albo nie.';

  @override
  String get shareEdgeMoneyFlex => 'Potraktuj to jako flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Darmowy bitcoin. Rzadki widok.';

  @override
  String get shareEdgeBragPattern => 'To nie szczęście. To czytanie wzorców.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, a ty dalej scrollujesz.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Mocno na minusie, dalej handluję.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Budowanie charakteru, po $amount naraz.';
  }

  @override
  String get shareEdgePatience => 'Cierpliwość to też pozycja.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Szansa na $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount na $outcome';
  }

  @override
  String get bragMyPosition => 'Moja pozycja';

  @override
  String get shareCardOutcomeYes => 'Tak';

  @override
  String get shareCardOutcomeNo => 'Nie';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, dziś w górę o $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, dziś w dół o $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: cena implikowana $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price za baryłkę';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price za uncję';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: rynki dają $chance szans';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Rynki dają $chance szans';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Faworyt: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Faworyt: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance na wygraną';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance szans, że tak się stanie';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance szans';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance szans, że do tego dojdzie';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: $chance szans';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance na tak';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance na nie';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance szans';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, znajomy przesyła ci';
  }

  @override
  String get claimCardFromFriend => 'Znajomy przesyła ci';

  @override
  String claimCardPickNamed(String name) {
    return '$name, znajomy przesyła ci typ';
  }

  @override
  String get claimCardPick => 'Znajomy przesyła ci typ';

  @override
  String get claimCardTapClaim => 'To twoje. Stuknij Odbierz.';

  @override
  String get bragWonCaps => 'Trafione';

  @override
  String bragWonFrom(String entry) {
    return 'Wygrana od $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Zapłacono $paid · Wypłacono $payout';
  }

  @override
  String get bragWonAction => 'Pochwal się tą wygraną';

  @override
  String get bragEdgeWonReceipts => 'Rozstrzygnięte. Dowody w załączniku.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Wejście po $entry. Dobrze się zestarzało.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount za trafny typ.';
  }

  @override
  String get challengeToggle => 'Rzuć wyzwanie';

  @override
  String get challengeToggleSub => 'Rzuć wyzwanie, by wybrali drugą stronę';

  @override
  String get challengeCaps => 'Rzucam ci wyzwanie';

  @override
  String challengeCapsNamed(String name) {
    return '$name, wyzywam cię';
  }

  @override
  String get challengeCapsRecipient => 'Znajomy rzuca ci wyzwanie';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, masz wyzwanie';
  }

  @override
  String get challengeMySide => 'Moja strona';

  @override
  String get challengeFriendSide => 'Znajomy';

  @override
  String get challengeYourSide => 'Twoja strona?';

  @override
  String challengeStake(String amount) {
    return '$amount na grę, ja funduję';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Jestem za $side. Mylę się? Wybierz drugą stronę.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Mówię $side. Zmierzysz się?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Udowodnij, że się mylę.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Mój wybór: $side. Twój ruch.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Bez żadnych haczyków. Sprawdzone.';

  @override
  String get shareEdgeMoneyMakeItText => 'Kasa, ale jako wiadomość.';

  @override
  String get shareEdgeMoneyLowBar => 'Szybciej niż bank. Niska poprzeczka.';

  @override
  String get shareEdgeMoneyNoForms => 'Bez formularzy. Bez pogaduszek.';

  @override
  String get shareEdgeMoneyActNatural => 'Niespodzianka. Tylko naturalnie.';

  @override
  String get shareEdgeMoneyInAdvance => 'Nie ma za co. Z góry.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, bez zbędnych pytań.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Prezent. Nie pożyczka. Chyba.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Nie wydaj wszystkiego naraz.';

  @override
  String get shareEdgeMoneyGetUsed => 'Nie przyzwyczajaj się.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Wysłane z miłością. I odrobiną ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Banku nikt nie pytał o zdanie.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Obchodzić się cierpliwie.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Odkładaj odpowiedzialnie.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Bez wykładu w zestawie.';

  @override
  String get shareEdgeMoneyTinySats => 'Małe satsy. Wielka odpowiedzialność.';

  @override
  String get shareEdgeMoneySameDollars => 'Cyfrowe dolary. Te same dolary.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Gotówka, tylko bez koperty.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolary. Bez lotniskowego kursu.';

  @override
  String get shareEdgePickScreenshot => 'Mój typ. Zrób screena.';

  @override
  String get shareEdgePickSaidFirst => 'Kategoria: mówiłem to pierwszy.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Ostateczna odpowiedź.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'To nie porada. Tylko mocne zdanie.';

  @override
  String get shareEdgePickDidReading => 'Lekcje odrobione. Prawie.';

  @override
  String get shareEdgePickToldYouSo => 'Zachowuję na „a nie mówiłem”.';

  @override
  String get shareEdgePickConviction => 'Pewność siebie dobrze na mnie leży.';

  @override
  String get shareEdgePickNotFree => 'Opinie są darmowe. Ta nie.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount mówi: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Mało dramy. Dużo pewności.';

  @override
  String get shareEdgePickInsufferable => 'Jak trafię, będę nie do zniesienia.';

  @override
  String get shareEdgePickRevolutionary => 'Wybieram faworyta. Ale rewolucja.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance się zgadza. Mądry tłum.';
  }

  @override
  String get shareEdgePickSafePick => 'Bezpieczny typ. Ale wciąż typ.';

  @override
  String get shareEdgePickWithOdds => 'Idę za liczbami. Szokujące.';

  @override
  String get shareEdgePickOnPurpose => 'Outsider. I to celowo.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Tylko $chance to widzi. Pasuje mi.';
  }

  @override
  String get shareEdgePickLongShot => 'Szansa mała. Wyjaśnienie krótkie.';

  @override
  String get shareEdgePickContrarian => 'Pod prąd, nie na oślep.';

  @override
  String get shareEdgeTopicDebates => 'Debaty to szum. Szanse już nie.';

  @override
  String get shareEdgeTopicCoach => 'Dziś każdy jest trenerem.';

  @override
  String get shareEdgeTopicVolatility => 'Zmienność w cenie. Bez dopłat.';

  @override
  String get shareEdgeTopicMinutes => 'Przeczytaj protokół. Cały.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Wybierz stronę. Albo tylko patrz.';

  @override
  String get shareEdgeMarketHasOdds => 'Opinie są darmowe. Ta ma wycenę.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Każdy ekspertem. Do rozstrzygnięcia.';

  @override
  String get shareEdgeMarketGroupChat => 'Czat grupowy, poznaj szanse.';

  @override
  String get shareEdgeMarketHotTakes => 'Gorące opinie? Szanse w załączniku.';

  @override
  String get shareEdgeMarketJustMarket => 'To nie porada. Po prostu rynek.';

  @override
  String get shareEdgeMarketOddsMove => 'Szanse się zmieniają. Pytanie nie.';

  @override
  String get shareEdgeMarketYourCall => 'Twój wybór. Bez presji.';

  @override
  String get shareEdgeMarketDiscuss => 'Dyskutujcie. Spokojnie.';

  @override
  String get shareEdgeMarketWhereLand => 'A ty po której stronie?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance mówi: $side. Dyskutujcie.';
  }

  @override
  String get shareEdgeMarketHarder => 'Tak albo nie. Łatwo powiedzieć.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Jedno pytanie. Dwie odpowiedzi.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance to nie gwarancja.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Proste pytanie. Mieszane uczucia.';

  @override
  String get shareEdgeMarketLikely => 'Prawdopodobne to nie pewne.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader prowadzi. Gra trwa.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance to jeszcze nie koronacja.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Wykres: $leader. Historia: zaczekaj.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Dziś faworyt. Zapytaj jutro.';

  @override
  String get shareEdgeMarketCrowdedField => 'Wielu chętnych. Jedna odpowiedź.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Nie przełączaj.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Prowadzić to nie wygrać.';

  @override
  String get shareEdgeMarketNotSureThing => 'Faworyt to jeszcze nie pewność.';

  @override
  String get shareEdgeMarketUpsets => 'Sensacje się zdarzają. Faworyci też.';

  @override
  String get shareEdgeMarketGameDecides => 'Decyduje mecz. Nie komentarze.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Szanse nie wychodzą na boisko.';

  @override
  String get shareEdgeMarketScoreboard => 'Najpierw gadanie. Potem wynik.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Dawaj, śmiało.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Ja za $side. Miej się na baczności.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Gadać łatwo. Wybierz stronę.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Boisz się? Rozumiem.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Chyba że wiesz lepiej.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Ja: $side. Twoja kolej na pomyłkę.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side i wcale nie przepraszam.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Biorę $side. Druga strona twoja.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Przekonaj mnie, że nie.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Widzimy się przy wyniku.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Jestem za $side. Przynieś dowody.';
  }

  @override
  String get shareEdgeStockJustChart => 'To nie porada. Tylko wykres.';

  @override
  String get shareEdgeStockFeelings => 'Wykresy mają w nosie uczucia.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Może obiło ci się o uszy.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zielony dzień. Tylko spokojnie.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Spokojnie. To tylko $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nie mówię, że wiem. Ale wiem.';

  @override
  String get shareEdgeStockTomorrow => 'Dziś w górę. Jutro? Nie mój problem.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name na zielono. Do twarzy.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Wykres w górę. Ego bez zmian.';

  @override
  String get shareEdgeStockDontClap => 'Bez oklasków. Tylko popatrz.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dwucyfrowo. Niech będzie.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return '$change w górę. Jak tam shorty?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Czerwony dzień. Spokój jak zawsze.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return '$change w dół. Oddal wykres.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Spadki bywają. Panika opcjonalna.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return '$change w dół. Rozwój postaci.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Spadek, nie zwrot akcji.';

  @override
  String get shareEdgeStockStillHere => 'Dziś w dół. Wciąż tu jestem.';

  @override
  String get shareEdgeStockAsIntended => 'Zmienność: działa zgodnie z planem.';

  @override
  String get shareEdgeStockBadDay => 'Każdy wykres ma gorszy dzień.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return '$change w dół. Głęboki wdech.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nic się nie stało. Porywające.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Płasko. Nuda jest niedoceniana.';

  @override
  String get shareEdgeStockSideways => 'Bokiem to też kierunek.';

  @override
  String get shareEdgeStockSuspicious => 'Dziś bez dramy. Podejrzane.';

  @override
  String get shareEdgeStockNap => 'Wykres uciął sobie drzemkę.';

  @override
  String get shareEdgeStockPaintDry => 'Patrzę, jak schnie farba. Zawodowo.';

  @override
  String get shareEdgeStockUnchanged => 'Bez zmian. Bez stresu.';

  @override
  String get shareEdgeStockShortUnbothered => 'Na shorcie i na luzie.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Nie wszystko idzie w górę.';

  @override
  String get shareEdgeStockGravity => 'Grawitacja to też strategia.';

  @override
  String get shareEdgeStockShortHype => 'Shortuję hype. Uprzejmie.';

  @override
  String get shareEdgeStockShortContrarian => 'Pod prąd. Z wykresem.';

  @override
  String get shareEdgeStockFlipSide => 'Ktoś musi wziąć drugą stronę.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return '$change w dół. Zgodnie z planem.';
  }

  @override
  String get shareEdgeStockICanWait => 'Dziś w górę. Mogę poczekać.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Po cichu na plusie.';

  @override
  String get shareEdgeBragGreenSuits => 'W zielonym mi do twarzy.';

  @override
  String get shareEdgeBragCopyMe => 'Bez tłumaczenia. Jeszcze skopiujesz.';

  @override
  String get shareEdgeBragHumbleWorking => 'Skromność? Pracuję nad tym.';

  @override
  String get shareEdgeBragNotVibes => 'Wyniki, nie przeczucia.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Zaskoczenia brak. Lekka satysfakcja.';

  @override
  String get shareEdgeBragNotAPromise => 'Wyniki z przeszłości. Nie obietnica.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screen, zanim się zmieni.';

  @override
  String get shareEdgeBragMainCharacter => 'Energia głównego bohatera.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Teraz będę nie do zniesienia.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'To ja w wersji spokojnej.';

  @override
  String get shareEdgeBragAllegedly => 'Duża liczba. Małe ego. Podobno.';

  @override
  String get shareEdgeBragStillAWin => 'Mała wygrana. Ale wygrana.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Nie od razu Kraków zbudowano.';
  }

  @override
  String get shareEdgeBragModest => 'Skromnie. Jak ja.';

  @override
  String get shareEdgeBragHumbled => 'Chwilowa lekcja pokory.';

  @override
  String get shareEdgeBragRedPhase => 'Czerwień to tylko faza.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Minus $amount. Lekcje w cenie.';
  }

  @override
  String get shareEdgeBragNotOut => 'Nokdaun, nie nokaut.';

  @override
  String get shareEdgeBragGrowth => 'Wrzucam swoje straty. Rozwój.';

  @override
  String get shareEdgeBragHumbleEra => 'To moja era pokory.';

  @override
  String get shareEdgeBragOnTheChin => 'Przyjęte na klatę. Z gracją.';

  @override
  String get shareEdgeBragNotMyBest => 'Nie mój najlepszy. Nie mój ostatni.';

  @override
  String get shareEdgeBragDignified => 'Czerwono, ale z godnością.';

  @override
  String get shareEdgeBragTuition => 'Straty to czesne.';

  @override
  String get shareEdgeBragNetCalm => 'Na zero. Na spokojnie.';

  @override
  String get shareEdgeBragBalanced => 'Płasko. Idealna równowaga.';

  @override
  String get shareEdgeBragDidntPanic => 'Bez zysku. Bez straty. Bez paniki.';

  @override
  String get shareEdgeBragUndefeated => 'Wyjście na zero wciąż niepokonane.';

  @override
  String get shareEdgeBragWithStyle => 'Bokiem, ale ze stylem.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Nie ma na co patrzeć. Wrzucam i tak.';

  @override
  String get shareEdgeBragSteadyHands => 'Płaska linia. Pewna ręka.';

  @override
  String get shareEdgeBragBlinked => 'Rynek mrugnął. Ja nie.';

  @override
  String get shareEdgeBragEvenTemper => 'Na równo. Jak moje nerwy.';

  @override
  String get shareEdgeBragNoDrama => 'Zero dramy. Zero zmian.';

  @override
  String get bragEdgeWonToldPolitely => 'Było mówione. Grzecznie.';

  @override
  String get bragEdgeWonNormal => 'Miałem rację. Zachowam spokój.';

  @override
  String get bragEdgeWonMyFavour => 'Rozstrzygnięte na moją korzyść.';

  @override
  String get bragEdgeWonPaysSometimes => 'Racja się opłaca. Czasem.';

  @override
  String get bragEdgeWonAgreed => 'Rynek się zgodził. W końcu.';

  @override
  String get bragEdgeWonMySide => 'Moja strona dowiozła.';

  @override
  String get bragEdgeWonThenPayout => 'Najpierw cierpliwość, potem wypłata.';

  @override
  String get bragEdgeWonNoNotes => 'Bez uwag.';

  @override
  String get bragEdgeWonFutureSelf => 'Screen dla mnie z przyszłości.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Za wcześnie, a potem w punkt.';

  @override
  String get bragEdgeWonCollecting => 'Po cichu odbieram.';

  @override
  String get bragEdgeWonNotSurprised => 'Udawać zaskoczenie? Nie wychodzi mi.';

  @override
  String get receiptEdgeSentNoHold => 'Wysłane. Bez czekania na linii.';

  @override
  String get receiptEdgeSentBeforeBank => 'Zrobione, zanim bank otworzył.';

  @override
  String get receiptEdgeSentDrama => 'Pieniądze się ruszyły. Drama nie.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekundy, nie dni robocze.';

  @override
  String get receiptEdgeSentThankLater => 'Wysłane. Podziękujesz później.';

  @override
  String get receiptEdgeSentEfficient => 'Szczodrze i sprawnie.';

  @override
  String get receiptEdgeSentOneTap => 'Jedno stuknięcie. Zero formularzy.';

  @override
  String get receiptEdgeSentPaidUp => 'Spłacone. Idę dalej.';

  @override
  String get receiptEdgeSentAdult => 'Rozliczone. Po dorosłemu.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount poszło w kilka sekund.';
  }

  @override
  String get receiptEdgeSentSaga => 'Przelew to nie saga.';

  @override
  String get receiptEdgeReceivedCasual => 'Wpłynęło. Udaję, że nic.';

  @override
  String get receiptEdgeReceivedNoted => 'Odebrane. Odnotowane. Docenione.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount więcej. Na luzie.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Dotarło szybciej niż „dzięki”.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Kasa wpływa. Humor rośnie.';

  @override
  String get receiptEdgeReceivedGrace => 'Przyjęte z gracją.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Nie trzeba było prosić dwa razy.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Wypłata, nieplanowana.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Dotarło. Bez banku po drodze.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Przyjmuję komplementy i przelewy.';

  @override
  String get receiptEdgeIncomingAlmost => 'Już prawie. Nie stój nad głową.';

  @override
  String get receiptEdgeIncomingLoading => 'Ładuje się. Spokojnie.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Już leci. Odświeżanie nie pomoże.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Jest w drodze. Nie sprawdzam.';

  @override
  String get receiptEdgeIncomingPending => 'W toku. Jak wszystko, co dobre.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Leci. Tryb cierpliwości włączony.';

  @override
  String get receiptEdgeIncomingSnacks => 'W trasie. Przekąski nie w zestawie.';

  @override
  String get receiptEdgeIncomingMinute => 'Dobre rzeczy chwilę trwają.';

  @override
  String get receiptEdgeIncomingMotion => 'Pieniądze w ruchu.';

  @override
  String get receiptEdgeIncomingWatched =>
      'Gdy patrzysz, przelew nie dochodzi.';

  @override
  String get receiptEdgeMovedFurniture => 'Przestawiam meble.';

  @override
  String get receiptEdgeMovedDidntLose => 'Przeniesione. Nie zgubione.';

  @override
  String get receiptEdgeMovedPockets => 'Z lewej kieszeni do prawej.';

  @override
  String get receiptEdgeMovedRelocated => 'Pieniądze po przeprowadzce.';

  @override
  String get receiptEdgeMovedNewRoom => 'Ten sam właściciel. Nowy pokój.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Porządki, ale w finansach.';

  @override
  String get receiptEdgeMovedShuffle => 'Strategiczne przetasowanie.';

  @override
  String get receiptEdgeMovedGrownUp => 'Przesuwam pieniądze po dorosłemu.';

  @override
  String get receiptEdgeMovedOrganised => 'Uporządkowane. Na chwilę.';

  @override
  String get receiptEdgeMovedTidying => 'Tylko robię porządek.';

  @override
  String get receiptEdgeMovedAllocating => 'Alokuję. Bardzo spokojnie.';

  @override
  String get receiptEdgeBoughtOverthink => 'Bez przekombinowania.';

  @override
  String get receiptEdgeBoughtPile => 'Dorzucone do stosu.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Cicha akumulacja.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nikt nie wiedział. Aż do teraz.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kupuję, nie łapię dołka.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount czystego przekonania.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Najpierw kup. Potem cierpliwość.';

  @override
  String get receiptEdgeBoughtNoise => 'Kupuję. Ignoruję szum.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Kupione. Wracam do swoich spraw.';

  @override
  String get receiptEdgeBoughtShoes => 'Niektórzy kupują buty.';

  @override
  String get receiptEdgeSoldKeptCool => 'Trochę sprzedane. Zimna krew.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Zamienione. Bez żalu. Na razie.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Sprzedane. Ceny już nie sprawdzam.';

  @override
  String get receiptEdgeSoldLiquidity => 'Płynność pozyskana.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Pieniądze biorę. Dramę zostawiam.';

  @override
  String get receiptEdgeSoldSleeping => 'Sprzedane. Śpię spokojnie.';

  @override
  String get receiptEdgeSoldCashPosition => 'Gotówka to też pozycja.';

  @override
  String get receiptEdgeSoldDeliberately => 'Do gotówki. Świadomie.';

  @override
  String get receiptEdgeSoldPressed => '„Sprzedaj” wciśnięte. Spokojnie.';

  @override
  String get receiptEdgeSoldLittleCash => 'Trochę gotówki nigdy nie zaszkodzi.';

  @override
  String get receiptEdgePredictedCommitted => 'Decyzja podjęta. Prawie.';

  @override
  String get receiptEdgePredictedHardPart => 'Najtrudniejsze jest czekanie.';

  @override
  String get receiptEdgePredictedSkin => 'Opinia, teraz na własny rachunek.';

  @override
  String get receiptEdgePredictedNails => 'Złożone. Paznokcie całe.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Strona wybrana. Spokój zachowany.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'To nie porada. Tylko moja strona.';

  @override
  String get receiptEdgePredictedResolution =>
      'Do zobaczenia przy rozstrzygnięciu.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount na $side. To cały post.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Wejście. Zysk. Wyjście.';

  @override
  String get receiptEdgeUpEgo => 'Zysk biorę. Ego zostawiam.';

  @override
  String get receiptEdgeUpWhileGreen => 'Wyjście, póki było zielono.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Wiedzieć, kiedy wyjść, to sztuka.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tu skończone.';
  }

  @override
  String get receiptEdgeUpBooked => 'Zaksięgowane.';

  @override
  String get receiptEdgeUpNoEncore => 'Zielone wyjście. Bez bisów.';

  @override
  String get receiptEdgeUpGreed => 'Chciwość to nie strategia.';

  @override
  String get receiptEdgeUpDiscipline => 'Wyszło na plus. Rzadka dyscyplina.';

  @override
  String get receiptEdgeUpWinIsWin => 'Wygrana to wygrana.';

  @override
  String get receiptEdgeDownDignity => 'Strata ucięta. Godność zachowana.';

  @override
  String get receiptEdgeDownExits => 'Wychodzenie to też umiejętność.';

  @override
  String get receiptEdgeDownQuick => 'Pomyłka, ale szybko ogarnięta.';

  @override
  String get receiptEdgeDownLessonKept => 'Szybkie wyjście. Lekcja zostaje.';

  @override
  String get receiptEdgeDownStubborn => 'Lepiej wyjść niż się upierać.';

  @override
  String get receiptEdgeDownTookL => 'Strata przyjęta. Paragon zostaje.';

  @override
  String get receiptEdgeDownNotMyDay => 'Zamknięte. Nie mój dzień.';

  @override
  String get receiptEdgeDownZeroTears => 'Czerwone wyjście. Zero łez.';

  @override
  String get receiptEdgeDownHalfSkill => 'Przyznać się to połowa sukcesu.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Czesne opłacone.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Podróż w obie strony. Bez pamiątek.';

  @override
  String get receiptEdgeFlatWiser => 'Znowu na starcie. Z większą wiedzą.';

  @override
  String get receiptEdgeFlatZeroStress => 'Suma zerowa. Zero stresu.';

  @override
  String get receiptEdgeFlatNoHarm => 'Bez strat. Bez fauli.';

  @override
  String get receiptEdgeFlatShrugged => 'Rynek wzruszył ramionami. Ja też.';

  @override
  String get receiptEdgeFlatStory => 'Wynik netto: anegdota.';

  @override
  String get receiptEdgeLostNextQuestion => 'Następne pytanie.';

  @override
  String get receiptEdgeLostRudely => 'Rynek się nie zgodził. Niegrzecznie.';

  @override
  String get receiptEdgeLostHumour => 'Jedna stracona. Humor zostaje.';

  @override
  String get receiptEdgeLostCompany => 'Pudło, ale w dobrym towarzystwie.';

  @override
  String get receiptEdgeLostOnMe => 'To idzie na moje konto.';

  @override
  String get receiptEdgeLostConfidence => 'Lżejszy portfel. Ta sama pewność.';

  @override
  String get receiptEdgeLostWrongly => 'Przewidziane. Błędnie.';

  @override
  String get receiptEdgeLostGraceful => 'Przegrywać z klasą to flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Szanse były, jakie były.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Idę dalej. Właściwie już jestem.';

  @override
  String get receiptEdgeLostUpLesson => 'Prognoza w minus. Lekcja w plus.';

  @override
  String get receiptEdgePaidResolved => 'Rozstrzygnięte. Odebrane.';

  @override
  String get receiptEdgePaidNormal => 'Wypłata dotarła. Zachowuję spokój.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, wypłacone w całości.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Dzień wypłaty. Sponsor: racja.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozycja otwarta. Puls w normie.';

  @override
  String get receiptEdgeOpenedCalmly => 'Spokojne wejście. Spokojne wyjście.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Wejście po $price. Odnotowane.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'W środku. Nie odświeżam co minutę.';

  @override
  String get receiptEdgeOpenedSized => 'Przekonanie w rozsądnym rozmiarze.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nie porada. Tylko moja pozycja.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Wykres i ja się rozumiemy.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Moje wejście. Mój problem.';

  @override
  String get receiptEdgeOpenedEither => 'Oba kierunki? Bez problemu.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mój typ: $outcome na $title. Wybierz drugą stronę albo dołącz. $amount ja funduję: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mój typ: $outcome na $title. Wybierz drugą stronę albo dołącz. $amount ja funduję: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Wybierz drugą stronę';

  @override
  String get claimChallengeSameSide => 'Ta sama strona co znajomy';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Twój znajomy jest za $outcome';
  }

  @override
  String get activityLatest => 'Najnowsze';

  @override
  String get activityEarlier => 'Wcześniej';

  @override
  String polyRowLeads(String leader, String chance) {
    return 'Prowadzi $leader · $chance';
  }

  @override
  String get predictAboveTarget => 'powyżej celu';

  @override
  String get predictBelowTarget => 'poniżej celu';

  @override
  String get sendAPrediction => 'Wyślij prognozę';

  @override
  String get sendAnInvestment => 'Wyślij inwestycję';

  @override
  String get sendAPredictionSub => 'Dostają prognozę, którą wybierzesz';

  @override
  String get sendAnInvestmentSub => 'Dostają inwestycję, którą wybierzesz';

  @override
  String get sendPickOutcomeSub => 'Wybierz wynik, który dostaną';

  @override
  String get sendPickAmountSub => 'Ile dostaną?';

  @override
  String get sendToAFriendLabel => 'Do znajomego';

  @override
  String get sendPickRowSub => 'Lub inwestycję. Wyszukaj rynek, wybierz stronę';

  @override
  String get chartSheetChartType => 'Typ wykresu';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Zmienność';

  @override
  String get chartGroupDisplay => 'Widok';

  @override
  String get chartLogScaleNote => 'Ten sam % ruch, ta sama wysokość';

  @override
  String get chartYourTrades => 'Twoje transakcje';

  @override
  String get chartYourTradesNote => 'Twoje kupna i sprzedaże tutaj';

  @override
  String get chartIndSmaNote => 'Trend długoterminowy, wolno się odwraca';

  @override
  String get chartIndStNote => 'Kroczący stop, który odwraca się z trendem';

  @override
  String get chartIndSrsiNote => 'Szybkie wahania wykupienia i wyprzedania';

  @override
  String get chartIndAtrNote => 'Jak daleko zwykle porusza się jeden okres';

  @override
  String get chartIndIchimokuNote => 'Trend i poziomy w jednej chmurze';

  @override
  String get chartIndPivotNote => 'Dzisiejsze poziomy z wczorajszego zakresu';

  @override
  String get chartIndAdxNote => 'Jak silny jest trend';

  @override
  String get chartIndObvNote => 'Czy wolumen wspiera ruch';

  @override
  String get chartIndVp => 'Profil wolumenu';

  @override
  String get chartIndVpNote => 'Ceny, przy których handlowano najwięcej';

  @override
  String chartPriceLimit(String name) {
    return '$name wyłączony: na cenie mieszczą się cztery';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Ustawienia $name';
  }

  @override
  String get chartParamLength => 'Długość';

  @override
  String get chartParamFast => 'Szybka';

  @override
  String get chartParamSlow => 'Wolna';

  @override
  String get chartParamSignal => 'Sygnał';

  @override
  String get chartParamMultiplier => 'Mnożnik';

  @override
  String get chartParamRsiLength => 'Długość RSI';

  @override
  String get chartParamStochLength => 'Długość stochastyczna';

  @override
  String get chartParamSmoothK => 'Wygładzanie %K';

  @override
  String get chartParamSmoothD => 'Wygładzanie %D';

  @override
  String get chartParamRows => 'Wiersze';

  @override
  String get chartParamSmoothing => 'Wygładzanie';

  @override
  String get chartParamConversion => 'Linia konwersji';

  @override
  String get chartParamBase => 'Linia bazowa';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Przesunięcie';

  @override
  String get polyPeriodMatch => 'Mecz';

  @override
  String get polyPeriodFullGame => 'Cały mecz';

  @override
  String polyPeriodGame(int number) {
    return 'Gra $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Mapa $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Set $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. połowa';

  @override
  String get polyPeriodSecondHalf => '2. połowa';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. tercja';
  }

  @override
  String get polyPeriodFirstFive => 'Pierwsze 5 zmian';

  @override
  String get polyPeriodFirstInning => '1. zmiana';

  @override
  String get polyLineSetHandicap => 'Handicap setów';

  @override
  String get polyLineTotalGames => 'Łącznie gier';

  @override
  String get polyLineTotalSets => 'Łącznie setów';

  @override
  String get polyLineTotalKills => 'Łącznie zabójstw';

  @override
  String get polyLineTotalRounds => 'Łącznie rund';

  @override
  String get polyLineDuration => 'Czas trwania';

  @override
  String get polyLineTeamTotals => 'Sumy drużyn';

  @override
  String get polyLinePlayers => 'Zawodnicy';

  @override
  String polyLinesNotTrading(int count) {
    return 'Jeszcze bez obrotu · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Rozstrzygnięte · $count';
  }

  @override
  String get polySideOver => 'Powyżej';

  @override
  String get polySideUnder => 'Poniżej';

  @override
  String get sendPickCardSub => 'Wybierz rynek, stronę i kwotę';

  @override
  String get sendPredictionCta => 'Wyślij prognozę';

  @override
  String get sendInvestmentCta => 'Wyślij inwestycję';

  @override
  String get sendPickYourFriend => 'Twój znajomy';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who dostaje $amount na $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side przy $chance';
  }

  @override
  String get sendPickHowItWorks => 'Odbiera i składa jednym dotknięciem';

  @override
  String get shareCardPredictionForYou => 'Prognoza dla ciebie';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, prognoza dla ciebie';
  }

  @override
  String get slipShareEnterAmount => 'Wpisz kwotę do wysłania';

  @override
  String slipShareMinimum(String amount) {
    return 'Wpisz co najmniej $amount, aby wysłać';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Można wysłać tylko Tak na $outcome. Przełącz na Tak, aby wysłać.';
  }

  @override
  String get sendPickMarketHow =>
      'Znajdź rynek, wybierz stronę i kwotę, a potem dotknij Sal, aby wysłać';

  @override
  String slipSendCta(String amount, String side) {
    return 'Wyślij $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Można wysłać tylko Tak na $outcome';
  }

  @override
  String get sendPickChipFriend => 'Wysyłasz znajomemu';

  @override
  String get sendPickSearchHint => 'Szukaj prognoz i inwestycji';

  @override
  String get sendPickSheetTitle => 'Wybierz prezent';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Wybierz prezent dla odbiorcy: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Odbiorca: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Wyślij $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Wybierz wynik';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Kupujesz ty, a dostaje $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Kupujesz dla znajomego';

  @override
  String get inviteCardCaps => 'Masz zaproszenie';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount zniżki';
  }

  @override
  String get inviteCardFees => 'na opłaty Kute';

  @override
  String get inviteCardJoin => 'Dołącz do mnie w Kute';

  @override
  String get inviteCardUseCode => 'Użyj mojego kodu przy rejestracji';

  @override
  String get shareEdgeInviteWelcome => 'Przyprowadziłem cię tu. Nie ma za co.';

  @override
  String get shareEdgeInviteGroupChat => 'Twój czat grupowy tego potrzebował.';

  @override
  String get shareEdgeInviteSurprised => 'Masz polecenie. Udawaj zaskoczenie.';

  @override
  String get shareEdgeInviteTwice => 'Nie każ mi prosić dwa razy.';

  @override
  String get shareEdgeInviteChainLetter => 'To nie łańcuszek. Trochę lepiej.';

  @override
  String get shareEdgeInviteCut =>
      'Ja dostaję część. Ty zniżkę. Wszyscy zadowoleni.';

  @override
  String get shareEdgeInviteFees => 'Niższe opłaty. Tyle samo opinii.';

  @override
  String get shareEdgeInviteDog => 'Zniżka jest prawdziwa. Psa to nie rusza.';

  @override
  String get balanceGoalShareMyLevel => 'Udostępnij mój poziom';

  @override
  String get goalCardCaps => 'Mój poziom';

  @override
  String get shareEdgeGoalNotFlex => 'Bez przechwałek. Po prostu poziom.';

  @override
  String get shareEdgeGoalUnimpressed => 'Sal sprawdził. Nadal bez wrażenia.';

  @override
  String get shareEdgeGoalNoRush => 'Poziom po poziomie. Bez pośpiechu.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nikt nie pytał. Udostępniam mimo to.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal mówi, że to nic. Często tak mówi.';

  @override
  String get shareEdgeGoalOnPurpose => 'Powolna wspinaczka. Celowo.';

  @override
  String get shareEdgeGoalNoTrophy => 'Bez trofeum. Tylko pies i poziom.';

  @override
  String get shareEdgeGoalYourTurn => 'Twoja kolej. Sal poczeka.';

  @override
  String get receiveArrivesAsBitcoin => 'Dociera jako bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, brak adresu Lightning';

  @override
  String get barNeedLightningAddress => 'Brak adresu Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Składanie Twojej prognozy';

  @override
  String get orderNoticePlacingOrder => 'Składanie Twojego zlecenia';

  @override
  String get orderNoticeWaitingMoney => 'Czekamy, aż dotrą Twoje pieniądze';

  @override
  String get orderNoticeConverting => 'Wymiana Twoich dolarów';

  @override
  String get orderNoticeSettingUp => 'Konfigurowanie Twojego konta';

  @override
  String get orderNoticeSending => 'Wysyłanie Twojego zlecenia';

  @override
  String get orderNoticeConfirming => 'Potwierdzanie na platformie';

  @override
  String get orderNoticePredictionPlaced => 'Prognoza złożona';

  @override
  String get orderNoticeOrderPlaced => 'Zlecenie złożone';

  @override
  String get orderNoticePredictionNotPlaced => 'Prognoza nie została złożona';

  @override
  String get orderNoticeOrderNotPlaced => 'Zlecenie nie zostało złożone';

  @override
  String get orderNoticeNotConfirmed => 'Jeszcze niepotwierdzone';

  @override
  String get orderNoticeOpenToSee => 'Otwórz Kute, aby zobaczyć, co się stało.';

  @override
  String get orderNoticeProgressChannel => 'Zlecenia w toku';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Postęp prognozy lub zlecenia, gdy Kute działa w tle.';

  @override
  String get orderNoticeResultChannel => 'Wyniki zleceń';

  @override
  String get orderNoticeResultChannelDescription =>
      'Czy prognoza lub zlecenie złożone, gdy Kute działało w tle, przeszły.';

  @override
  String get predictionsInstant => 'Błyskawiczne';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 godzina · 4 godziny';

  @override
  String get categoryFiveMinuteMarkets => 'Rynki 5-minutowe';

  @override
  String predictRoundNow(String time) {
    return 'Teraz · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Brak cen';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · wygrana $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset w górę czy w dół · $length';
  }

  @override
  String get standingPlacingPrediction => 'Składamy Twoją prognozę';

  @override
  String get standingPlacingOrder => 'Składamy Twoje zlecenie';

  @override
  String get standingPlacingInvestment => 'Składamy Twoją inwestycję';

  @override
  String get standingPredictionPlaced => 'Prognoza złożona';

  @override
  String get standingOrderPlaced => 'Zlecenie złożone';

  @override
  String get standingPredictionFailed =>
      'Twoja prognoza nie została złożona. Pieniądze są w Prognozach, dostępne.';

  @override
  String get standingOrderFailed =>
      'Twoje zlecenie nie zostało złożone. Pieniądze są w Inwestowaniu, dostępne.';

  @override
  String get standingPredictionCancelled =>
      'Anulowano. Pieniądze zostają w Prognozach, dostępne.';

  @override
  String get standingOrderCancelled =>
      'Anulowano. Pieniądze zostają w Inwestowaniu, dostępne.';

  @override
  String standingPriceMoved(String price) {
    return 'Cena zmieniła się na $price. Dotknij, aby złożyć po nowej cenie.';
  }

  @override
  String get standingStagePlacing => 'Składamy';

  @override
  String get standingStageApproval => 'Wymaga Twojej zgody';

  @override
  String get activityDollarsYield => 'Zysk z Dolarów';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkt $current z $total: stuknij wykres.';
  }

  @override
  String get chartHintFinishShape =>
      'Stuknij ponownie ostatni punkt, aby zakończyć.';

  @override
  String get chartToolGroupChannels => 'Kanały';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozycje i pomiar';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Wszystkie narzędzia: $group';
  }

  @override
  String get chartLineWidth => 'Grubość linii';

  @override
  String get chartFillOpacity => 'Wypełnienie';

  @override
  String get chartDrawingLabels => 'Etykiety';

  @override
  String get chartTextSize => 'Rozmiar tekstu';

  @override
  String get chartFibLevels => 'Poziomy';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Cel $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'Stop $price  $change';
  }

  @override
  String chartPositionLong(String price, String ratio) {
    return 'Long $price · R/R $ratio';
  }

  @override
  String chartPositionShort(String price, String ratio) {
    return 'Short $price · R/R $ratio';
  }

  @override
  String chartRangeBars(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count świec',
      few: '$count świece',
      one: '1 świeca',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit nie został złożony.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss nie został złożony.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-profit i stop-loss nie zostały złożone.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Złożono tylko $placed z $total zleceń.';
  }

  @override
  String get hlAdvPartlyFilled => 'Zlecenie zrealizowane częściowo';

  @override
  String get hlAdvStillOpen => 'Wciąż otwarte';

  @override
  String get hlAdvRestStillOpen => 'Reszta zlecenia jest wciąż otwarta.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Zlecenie TWAP musi wynosić co najmniej $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Twoje zlecenie TWAP trwa $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Skalowanie przyjmuje od $min do $max zleceń.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Cena początkowa i końcowa muszą się różnić.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Obie ceny muszą być poniżej bieżącej ceny.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Obie ceny muszą być powyżej bieżącej ceny.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Ten stop-loss jest za szacowaną ceną likwidacji, więc pozycja może zostać zlikwidowana wcześniej.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Zlecenie zrealizowano, ale trailing stop nie został złożony, bo nie został zatwierdzony.';

  @override
  String get getAppBannerTitle => 'Pobierz aplikację Kute';

  @override
  String get getAppBannerSubtitle => 'Dostępna na iPhone\'a i Androida';

  @override
  String get chartPriceScale => 'Skala cen';

  @override
  String get shareOpenInBrowserSafari =>
      'Ta strona jest otwarta w innej aplikacji. Aby użyć Face ID i zachować portfel, otwórz ją w Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Ta strona jest otwarta w innej aplikacji. Aby użyć klucza dostępu i zachować portfel, otwórz ją w Chrome.';

  @override
  String get shareOpenInAppBody => 'Masz aplikację Kute? Otwórz to tam.';

  @override
  String get shareOpenInApp => 'Otwórz w aplikacji';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Zamknięcie z Ledgerem nie anuluje zleceń stop i take profit tej pozycji: każde anulowanie wymaga Twojego Ledgera. Anuluj je w Zleceniach, aby nie zamknęły nowej pozycji.';

  @override
  String get maxChoiceDollars => 'Dolary';

  @override
  String get maxChoiceWallet => 'Dolary i Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Twój Bitcoin zostanie wymieniony na dolary na potrzeby tego zlecenia.';

  @override
  String get passkeyFoundTitleOne => 'Znaleźliśmy Twój portfel';

  @override
  String get passkeyFoundTitleMany => 'Znaleźliśmy Twoje portfele';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Jest chroniony przez $method. Przywróć go lub utwórz nowy portfel.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Są chronione przez $method. Przywróć jeden z nich lub utwórz nowy portfel.';
  }

  @override
  String get passkeyFoundRestore => 'Przywróć';

  @override
  String get passkeyFoundCreateNew => 'Utwórz nowy portfel';

  @override
  String get passkeyFoundFindOlder => 'Znajdź starsze portfele';

  @override
  String get passkeyFoundFindNewer => 'Znajdź nowsze portfele';

  @override
  String get passkeyReadyTitle => 'Utwórz portfel';

  @override
  String passkeyReadyBody(String method) {
    return '$method jest gotowy. Utworzyć z nim portfel?';
  }

  @override
  String get orderWaiting => 'Oczekuje';

  @override
  String positionCardStopChip(String price) {
    return 'Stop $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Kup $outcome · po $price lub mniej';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Sprzedaj $outcome · po $price lub więcej';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Teraz $now · realizacja po $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Realizacja po $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'kup po $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'sprzedaj po $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Teraz $now · $percent powyżej Twojej ceny';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Teraz $now · $percent poniżej Twojej ceny';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Teraz $now · po Twojej cenie';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Upłynęło $percent%';
  }

  @override
  String get orderScreenYourPrice => 'Twoja cena';

  @override
  String get orderScreenNow => 'Teraz';

  @override
  String orderScreenAbove(String percent) {
    return '$percent wyżej';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent niżej';
  }

  @override
  String get orderScreenFilledSoFar => 'Zrealizowano dotąd';

  @override
  String get orderScreenChangePrice => 'Zmień cenę';

  @override
  String get orderScreenChangePriceSub =>
      'Przeciągnij linię swojej ceny na wykresie';

  @override
  String get orderScreenCancel => 'Anuluj zlecenie';

  @override
  String get orderScreenEnded => 'Już nie oczekuje';

  @override
  String get webMovedTitle => 'Kute Money się przeniosło';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money jest teraz pod adresem $address. Zaloguj się tam, używając: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money jest teraz pod adresem $address. Zapisz swoje 12 słów, a potem zaloguj się nimi tam.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Otwórz $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Przeglądarka lub menedżer haseł zapisuje Twój login jako klucz dostępu. Zachowaj ten klucz dostępu, a zawsze zalogujesz się ponownie.';

  @override
  String get restoreUsePasskeyWeb => 'Użyj klucza dostępu';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nie udało się przywrócić tego portfela za pomocą klucza dostępu. Spróbuj ponownie.';
}
