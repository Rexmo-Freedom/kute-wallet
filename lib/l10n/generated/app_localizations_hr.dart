// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Tvojih $amount je u Ulaganju. Obrazac je opet za običan nalog od 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Tvojih $amount je u Dolarima. Obrazac je opet za običan nalog od 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Vaš nalog iz Naprednog načina još je na putu. Novi nalog možete postaviti kad završi.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Nijedan nalog nije postavljen. Novac je na vašem saldu za ulaganje.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Ovaj nalog nije samo za smanjenje pa ga nije moguće pomaknuti dok vaša pozicija ovdje koristi polugu ili zajednički saldo. Otkažite ga i postavite nalog samo za smanjenje.';

  @override
  String get slipLiqDependsOnShared =>
      'Ovisi o drugim pozicijama koje dijele ovaj saldo';

  @override
  String get slipLiqNoteTiers =>
      'Velike pozicije likvidiraju se ranije (razine marže platforme).';

  @override
  String get hlExpoReductionNoBracket =>
      'Nalog koji smanjuje ovu poziciju šalje se samo za smanjenje pa ne može imati take profit ni stop loss. Uklonite ih da biste ga postavili.';

  @override
  String get hlLeverageNotAvailable => 'Poluga trenutačno nije dostupna.';

  @override
  String get hlExpoAboveOffer =>
      'Ova pozicija koristi veću polugu nego što se ovdje nudi pa je možete samo smanjiti ili zatvoriti.';

  @override
  String get hlExpoCloseFirst =>
      'Ova pozicija koristi polugu ili zajednički saldo. Zatvorite je prije otvaranja suprotne strane.';

  @override
  String get hlLeverageSettingGone =>
      'Pozicija ili nalozi za koje je ovaj nalog izračunat više ne postoje. Ponovno pregledajte nalog.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Vaša pozicija na ovom tržištu koristi $setting. Povećava se u Naprednom načinu.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Vaši otvoreni nalozi na ovom tržištu koriste $setting. Novi nalozi ovdje se postavljaju u Naprednom načinu.';
  }

  @override
  String get slipLiqNotEstimated => 'Nije procijenjeno';

  @override
  String get hlExpoCrossPosition =>
      'Ova pozicija koristi zajednički saldo pa je ovdje možete samo smanjiti ili zatvoriti.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ovo tržište dopušta polugu do $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Zajednički saldo nije dostupan za ovaj nalog.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Vaša pozicija na ovom tržištu koristi $setting. Nalog ovdje mora koristiti isto.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Vaši otvoreni nalozi na ovom tržištu koriste $setting. Nalog ovdje mora koristiti isto.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nismo mogli provjeriti polugu ovog tržišta. Pokušajte ponovno za trenutak.';

  @override
  String get hlLeverageSettingChecking => 'Provjeravamo polugu ovog tržišta.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Uz $leverage× pomak od oko $pct % protiv vas gubi cijeli iznos.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Uz zajednički saldo gubitak na ovoj poziciji može uzeti i ostatak vašeg novca u Ulaganju, ne samo ovaj iznos.';

  @override
  String get hlLeverageLockedPosition =>
      'Postavljeno vašom otvorenom pozicijom na ovom tržištu.';

  @override
  String get hlLeverageLockedOrders =>
      'Postavljeno vašim otvorenim nalozima na ovom tržištu.';

  @override
  String get hlExpoLeveragedPosition =>
      'Ova pozicija koristi financijsku polugu pa je ovdje možete samo smanjiti ili zatvoriti.';

  @override
  String get webBiometricOfferBody =>
      'Sljedeći put otvorite Kute bez upisivanja PIN-a. Vaš PIN i dalje radi.';

  @override
  String get webBiometricOfferFailed =>
      'U ovom pregledniku nije ga bilo moguće uključiti. Vaš PIN i dalje otvara Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Otvarajte Kute pomoću $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Umjesto PIN-a koristite isti $method kao za novčanik. Ne stvara se novi pristupni ključ.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Spremiti pristupni ključ za ovaj preglednik?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Uključivanjem se u vašem upravitelju lozinki sprema pristupni ključ za ovaj preglednik. Otvara Kute samo ovdje, a vaš PIN i dalje radi.';

  @override
  String get hlExpoNothingToReduce =>
      'Ovdje nema pozicije koju bi ovaj nalog mogao smanjiti.';

  @override
  String get hlRejectNoAccount =>
      'Još nema novca za trgovanje. Dodajte novac prije zadavanja ovog naloga.';

  @override
  String get hlExpoPositionUnknown =>
      'Nismo mogli provjeriti vašu poziciju na ovom tržištu. Pokušajte ponovno za trenutak.';

  @override
  String get hlProtectStopBelowPrice =>
      'Postavite stop loss ispod trenutne cijene, inače odmah zatvara poziciju.';

  @override
  String get hlProtectStopAbovePrice =>
      'Postavite stop loss iznad trenutne cijene, inače odmah zatvara poziciju.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Postavite take profit iznad trenutne cijene, inače odmah zatvara poziciju.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Postavite take profit ispod trenutne cijene, inače odmah zatvara poziciju.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Postavite limitnu cijenu na cijenu okidanja ili ispod nje.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Postavite limitnu cijenu na cijenu okidanja ili iznad nje.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Ovaj stop je iza cijene likvidacije: pozicija bi bila likvidirana prije nego što se okine.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ova cijena je iza tržišne cijene: izvršava se odmah, uz višu taker naknadu.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Zatvaranje cijele pozicije otkazuje i njezine stop i take profit naloge ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Otkazani zaštitni nalozi';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Zaštitni nalozi još otvoreni';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Njezine stop i take profit naloge nije bilo moguće otkazati. Otkažite ih u Nalozima da ne zatvore novu poziciju.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Novi stop loss je postavljen, ali stari nije bilo moguće otkazati. Otkažite ga u Nalozima.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Ova pozicija već ima stop loss na $price. Pri zamjeni stari se otkazuje tek kad je novi postavljen.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Ova pozicija već ima stop lossova: $count. Pri zamjeni stari se otkazuju tek kad je novi postavljen.';
  }

  @override
  String get hlProtectReplaceStop => 'Zamijeni';

  @override
  String get hlProtectAddStop => 'Dodaj još jedan';

  @override
  String get hlProtectCancelAllTitle => 'Otkazati sve naloge?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Time otkazujete sve otvorene naloge ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Time otkazujete sve otvorene naloge ($count), od toga zaštitnih: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Otkazuju se i vaši nalozi u Predictions.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Preostalo $left od $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Izvršeno $percent %';
  }

  @override
  String get hlProtectTrailPending =>
      'Vaš zadnji trailing stop na ovom tržištu još nije potvrđen. Provjerite otvorene naloge. Drugi nalog nije poslan.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop na $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Otkazati ovaj nalog?';

  @override
  String get totalBalance => 'Ukupni saldo';

  @override
  String get or => 'ili';

  @override
  String get recoverAccount => 'Oporavi račun';

  @override
  String get recoverPickWalletOne => 'Vratiti ovaj novčanik?';

  @override
  String get recoverPickWalletMany => 'Odaberi novčanik za vraćanje';

  @override
  String get setPin => 'Postavi PIN';

  @override
  String get unlock => 'Otključaj';

  @override
  String get exchange => 'Zamijeni';

  @override
  String get pay => 'Plati';

  @override
  String get home => 'Početna';

  @override
  String get analytics => 'Analitika';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Jezik';

  @override
  String get bitcoinUnit => 'Bitcoin jedinica';

  @override
  String get deleteWallet => 'Izbriši novčanik';

  @override
  String get receiving => 'Primanje';

  @override
  String get sending => 'Slanje';

  @override
  String get portuguese => 'Portugalski';

  @override
  String get english => 'Engleski';

  @override
  String get assets => 'Imovina';

  @override
  String get comingSoon => 'Uskoro';

  @override
  String get swap => 'Zamijeni';

  @override
  String get receive => 'Primi';

  @override
  String get fastest => 'Najbrže';

  @override
  String get paste => 'Zalijepi';

  @override
  String get flash => 'Flash';

  @override
  String get sent => 'Poslano';

  @override
  String get received => 'Primljeno';

  @override
  String get fee => 'Naknada';

  @override
  String get allTransactions => 'Sve transakcije';

  @override
  String get confirm => 'Potvrdi';

  @override
  String get cancel => 'Odustani';

  @override
  String get yes => 'Da';

  @override
  String get outgoing => 'Odlazno';

  @override
  String get incoming => 'Dolazno';

  @override
  String get multiple => 'Više';

  @override
  String get amount => 'Iznos';

  @override
  String get type => 'Vrsta';

  @override
  String get invoice => 'Račun';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Potvrdi identitet za otvaranje aplikacije';

  @override
  String get invalidAddress => 'Nevažeća adresa';

  @override
  String get transactionSent => 'Transakcija poslana';

  @override
  String get transactionReceived => 'Transakcija primljena';

  @override
  String get unconfirmed => 'Nepotvrđeno';

  @override
  String get confirmed => 'Potvrđeno';

  @override
  String get unknown => 'Nepoznato';

  @override
  String get burn => 'Spaljivanje';

  @override
  String get settings => 'Postavke';

  @override
  String get swaps => 'Zamjene';

  @override
  String get orderId => 'ID naloga';

  @override
  String get receivedAt => 'Primljeno';

  @override
  String get sendTransaction => 'Pošalji transakciju';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Potvrde';

  @override
  String get needed => 'Potrebno';

  @override
  String get processing => 'Obrada';

  @override
  String get done => 'Gotovo';

  @override
  String get error => 'Greška';

  @override
  String get details => 'Detalji';

  @override
  String get days => 'Dani';

  @override
  String get weeks => 'Tjedni';

  @override
  String get amountIsTooSmall => 'Iznos je premalen';

  @override
  String get deleted => 'Izbrisano';

  @override
  String get delete => 'Izbriši';

  @override
  String get claimed => 'Preuzeto';

  @override
  String get claim => 'Preuzmi';

  @override
  String get currentBalance => 'Trenutni saldo';

  @override
  String get addressCopiedToClipboard => 'Adresa kopirana u međuspremnik';

  @override
  String get refund => 'Povrat';

  @override
  String get custom => 'Prilagođeno';

  @override
  String get spending => 'Potrošnja';

  @override
  String get income => 'Prihod';

  @override
  String get words => 'riječi';

  @override
  String get word => 'Riječ';

  @override
  String get backupWallet => 'Sigurnosna kopija novčanika';

  @override
  String get verify => 'Provjeri';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Pogrešan odabir. Pokušaj ponovno.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' danas';

  @override
  String get skip => 'Preskoči';

  @override
  String get send => 'Pošalji';

  @override
  String get change => 'ostatak';

  @override
  String get services => 'Usluge';

  @override
  String get wallets => 'Novčanici';

  @override
  String get security => 'Sigurnost';

  @override
  String get logout => 'Odjava';

  @override
  String get networkFee => 'Mrežna naknada';

  @override
  String get failed => 'Neuspjelo';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get createWallet => 'Izradi novčanik';

  @override
  String get dashboards => 'Nadzorne ploče';

  @override
  String get charts => 'Grafikoni';

  @override
  String get history => 'povijest';

  @override
  String get transactionDetails => 'Detalji transakcije';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'Na čekanju';

  @override
  String get origin => 'Izvor';

  @override
  String get name => 'Naziv';

  @override
  String get completed => 'Dovršeno';

  @override
  String get instant => 'Trenutno';

  @override
  String get openSupportChat => 'Otvori chat s podrškom';

  @override
  String get paymentId => 'ID plaćanja';

  @override
  String get welcome => 'Dobro došli,';

  @override
  String get dailyLimit => 'Dnevni limit';

  @override
  String get recover => 'Oporavi';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Podijeli';

  @override
  String get copy => 'Kopiraj';

  @override
  String get silver => 'Srebro';

  @override
  String get gold => 'Zlato';

  @override
  String get registered => 'Registrirano:';

  @override
  String get submit => 'Pošalji';

  @override
  String get affiliateCode => 'Partnerski kod';

  @override
  String get close => 'Zatvori';

  @override
  String get insufficientFunds => 'Nedovoljno sredstava';

  @override
  String get waiting => 'Čekanje';

  @override
  String get amounts => 'Iznosi';

  @override
  String get fees => 'Naknade';

  @override
  String get awaitingPayment => 'Čeka se plaćanje';

  @override
  String get about => 'O aplikaciji ';

  @override
  String get paymentReceived => 'Plaćanje primljeno';

  @override
  String get totalFees => 'Ukupne naknade';

  @override
  String get confirmPin => 'Potvrdi PIN';

  @override
  String get pinsDoNotMatch => 'PIN-ovi se ne podudaraju';

  @override
  String get attemptsRemaining => 'preostalih pokušaja';

  @override
  String get support => 'Podrška';

  @override
  String get price => 'Cijena: ';

  @override
  String get register => 'Registriraj se';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Korisničko ime';

  @override
  String get payments => 'plaćanja';

  @override
  String get migrate => 'Premjesti';

  @override
  String get invalidInput => 'Nevažeći unos';

  @override
  String get warning => 'Upozorenje';

  @override
  String get information => 'Informacije';

  @override
  String get fromAsset => 'Iz imovine';

  @override
  String get toAsset => 'U imovinu';

  @override
  String get providerFee => 'Naknada pružatelja';

  @override
  String get networkFee2 => 'Mrežna naknada';

  @override
  String get minAmount => 'Min. iznos';

  @override
  String get price2 => 'Cijena';

  @override
  String get feeRate => 'Stopa naknade';

  @override
  String get loading => 'Učitavanje...';

  @override
  String get buy => 'Kupi';

  @override
  String get sell => 'Prodaj';

  @override
  String get deposit => 'Uplata';

  @override
  String get serviceFee => 'Naknada za uslugu';

  @override
  String get store => 'Trgovina';

  @override
  String get paymentStatus => 'Status plaćanja';

  @override
  String get paid => 'Plaćeno';

  @override
  String get asset => 'Imovina';

  @override
  String get recipient => 'Primatelj';

  @override
  String get confirmation => 'Potvrda';

  @override
  String get transactionId => 'ID transakcije';

  @override
  String get copied => 'Kopirano';

  @override
  String get blocks => 'blokova';

  @override
  String get purchase => 'Kupnja';

  @override
  String get purchaseBitcoin => 'Kupi Bitcoin';

  @override
  String get next => 'Dalje';

  @override
  String get accounts => 'Računi';

  @override
  String get searchAction => 'Traži';

  @override
  String get all => 'SVE';

  @override
  String get confirmTransaction => 'Potvrdi transakciju';

  @override
  String get syncing => 'Sinkronizacija';

  @override
  String get online => 'Na mreži';

  @override
  String get offline => 'Izvan mreže';

  @override
  String get transactions => 'Transakcije';

  @override
  String get optional => '(Neobavezno)';

  @override
  String get recipientAddress => 'Adresa primatelja';

  @override
  String get variation => 'Promjena';

  @override
  String get chatWithSupport => 'Razgovaraj s podrškom';

  @override
  String get id => 'ID';

  @override
  String get from => 'Od';

  @override
  String get to => 'Za';

  @override
  String get paymentMethod => 'Način plaćanja';

  @override
  String get provider => 'Pružatelj';

  @override
  String get sync => 'Sinkroniziraj';

  @override
  String get min => 'Min';

  @override
  String get max => 'Maks';

  @override
  String get amountUseMaximum => 'Koristi maksimum';

  @override
  String get serviceFee2 => 'Naknada za uslugu';

  @override
  String get backupCompleted => 'Sigurnosna kopija dovršena';

  @override
  String get waitingForDeposit => 'Čeka se uplata';

  @override
  String get refundInProgress => 'Povrat u tijeku';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Istječe';

  @override
  String get coin => 'Kovanica';

  @override
  String get network => 'Mreža';

  @override
  String get address => 'Adresa';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Mrežna naknada USD';

  @override
  String get save => 'Spremi';

  @override
  String get copiedToClipboard => 'Kopirano u međuspremnik';

  @override
  String get expired => 'Isteklo';

  @override
  String get receiveAddress => 'Adresa za primanje';

  @override
  String get mandatory => '(Obavezno)';

  @override
  String get refreshing => 'Osvježavanje';

  @override
  String get release => 'Izdanje';

  @override
  String get insufficientBalance => 'Nedovoljan saldo';

  @override
  String get welcomeBack => 'Dobro došli natrag';

  @override
  String get forgotPin2 => 'Zaboravljen PIN?';

  @override
  String get biometricUnlock => 'Biometrijsko otključavanje';

  @override
  String get createAPin => 'Izradi PIN';

  @override
  String get confirmYourPin => 'Potvrdi svoj PIN';

  @override
  String get depositAddress => 'Adresa za uplatu';

  @override
  String get rate => 'Tečaj';

  @override
  String get marketData => 'Tržišni podaci';

  @override
  String get swapInitiated => 'Zamjena pokrenuta';

  @override
  String get reverse => 'Obrni';

  @override
  String get refunded => 'Vraćeno';

  @override
  String get comment => 'Komentar';

  @override
  String get pleaseEnterAValidAmount => 'Unesi valjan iznos';

  @override
  String get usernameUpdatedSuccessfully => 'Korisničko ime je ažurirano!';

  @override
  String get editUsername => 'Uredi korisničko ime';

  @override
  String get editLightningAddress => 'Uredi Lightning adresu';

  @override
  String get pleaseEnterAUsername => 'Unesi korisničko ime.';

  @override
  String get saveChanges => 'Spremi promjene';

  @override
  String get usernameAlreadyExists => 'Korisničko ime već postoji';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Došlo je do greške. Pokušaj ponovno.';

  @override
  String get paymentPending => 'Plaćanje na čekanju';

  @override
  String get expires => 'Istječe';

  @override
  String get description => 'Opis';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Hash plaćanja';

  @override
  String get sendTx => 'Pošalji TX';

  @override
  String get verifyBackup => 'Provjeri sigurnosnu kopiju';

  @override
  String get slow => 'Sporo';

  @override
  String get fast => 'Brzo';

  @override
  String get edit => 'Uredi';

  @override
  String get transactionIdCopied => 'ID transakcije kopiran';

  @override
  String get quoting => 'Izračun ponude';

  @override
  String get valuation => 'Vrijednost';

  @override
  String get allocation => 'Raspodjela';

  @override
  String get checking => 'Provjera...';

  @override
  String get comingSoon2 => 'Uskoro';

  @override
  String get sendTo => 'Pošalji na';

  @override
  String get quoteExpired => 'Ponuda je istekla';

  @override
  String get account => 'Račun';

  @override
  String get actionRequired => 'Potrebna radnja';

  @override
  String get activeWallet => 'Aktivni novčanik';

  @override
  String get activity => 'Aktivnost';

  @override
  String get addressCopied => 'Adresa kopirana';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adrese se ne podudaraju! Adresa na tvom Jadeu nije ista.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adrese se ne podudaraju! Adresa na tvom Ledgeru nije ista.';

  @override
  String get addressVerifiedOnJade => 'Adresa provjerena na Jadeu';

  @override
  String get addressVerifiedOnLedger => 'Adresa provjerena na Ledgeru';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Nakon što uređaj potpiše transakciju, skeniraj potpisani QR kod koji prikaže.';

  @override
  String get appPin => 'PIN aplikacije';

  @override
  String get appearance => 'Izgled';

  @override
  String get available => 'Dostupno';

  @override
  String get avg => 'Prosj.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Natrag';

  @override
  String get bitcoinAddress => 'Bitcoin adresa';

  @override
  String get bitcoinNetwork => 'Bitcoin mreža';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning i Spark';

  @override
  String get blockHeight => 'Visina bloka';

  @override
  String get buys => 'Kupnje';

  @override
  String get changeUnlockCode => 'Promijeni kod za otključavanje';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Odaberi koje novčanike uključiti u izvješće.';

  @override
  String get claimDeposit => 'Preuzmi uplatu';

  @override
  String get clear => 'Očisti';

  @override
  String get confirmClaim => 'Potvrdi preuzimanje';

  @override
  String get connectSign => 'Poveži i potpiši';

  @override
  String get continueLabel => 'Nastavi';

  @override
  String get createdAt => 'Izrađeno';

  @override
  String get creatingWallet => 'Izrada novčanika...';

  @override
  String get currentWallet => 'Trenutni novčanik';

  @override
  String get darkMode => 'Tamni način';

  @override
  String get deselectAll => 'Poništi odabir';

  @override
  String get destinationNetwork => 'Odredišna mreža';

  @override
  String get displayCurrency => 'Valuta prikaza';

  @override
  String get electrumNode => 'Bitcoin poslužitelj';

  @override
  String get encrypted => 'Šifrirano';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Provjeri je li čvor aktivan. Pogrešni čvorovi mogu prikazivati netočan saldo.';

  @override
  String get enterAmount => 'Unesi iznos.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Unesi $assetCode adresu';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Unesi PIN na Jade uređaju...';

  @override
  String get errorLoadingUtxos => 'Nije moguće učitati kovanice';

  @override
  String get errorLoadingData => 'Greška pri učitavanju podataka';

  @override
  String get errorLoadingPriceData => 'Greška pri učitavanju cijena';

  @override
  String get export => 'Izvezi';

  @override
  String get exportPeriod => 'Razdoblje';

  @override
  String get exportPeriodAllTime => 'Cijelo vrijeme';

  @override
  String get exportPeriodThisYear => 'Ova godina';

  @override
  String get exportPeriodLastYear => 'Prošla godina';

  @override
  String get exportPeriodLast90Days => 'Zadnjih 90 dana';

  @override
  String get exportOrientationOnly =>
      'Ovo izvješće služi samo za osobnu orijentaciju. Nije porezni dokument i može biti nepotpuno ili netočno.';

  @override
  String get exportActivitySubtitle =>
      'PDF izvješće ili CSV tablica aktivnosti tvog novčanika, ulaganja i predviđanja';

  @override
  String get exportTransactionsSheetTitle => 'Izvezi transakcije';

  @override
  String get exported => 'Izvezeno';

  @override
  String get failedToGetAddress => 'Dohvaćanje adrese nije uspjelo';

  @override
  String get failedToLoadUtxos => 'Nije moguće učitati kovanice';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Brže je skuplje, sporije je jeftinije, ali traje dulje.';

  @override
  String get feeRate2 => 'Stopa naknade';

  @override
  String get hlMarketInvestCta => 'Uloži';

  @override
  String get financials => 'Financije';

  @override
  String get createAccount => 'Izradi račun';

  @override
  String get startTaglineLead => 'Promjena počinje ';

  @override
  String get startTaglineAccent => 's tobom.';

  @override
  String get goBack => 'Natrag';

  @override
  String get gotIt => 'U redu';

  @override
  String get howItWorks2 => 'Kako funkcionira';

  @override
  String get importSignedFile => 'Uvezi potpisanu datoteku';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Uvezi potpisanu datoteku natrag sa SD kartice.';

  @override
  String get incorrectPin => 'Pogrešan PIN';

  @override
  String get inputsOutputs => 'Ulazi / Izlazi';

  @override
  String get insufficientBalanceForFees => 'Nedovoljan saldo za naknade';

  @override
  String get invalidAddressOrAmount => 'Nevažeća adresa ili iznos';

  @override
  String get liquidity => 'LIKVIDNOST';

  @override
  String get lastUpdated => 'Zadnje ažuriranje';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Zadnji pokušaj. Novčanik će biti izbrisan.';

  @override
  String get lightMode => 'Svijetli način';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Učitaj datoteku na uređaj za potpisivanje i odobri transakciju.';

  @override
  String get mustBe6Digits => 'Mora imati 6 znamenki';

  @override
  String get netFlow => 'Neto tok';

  @override
  String get networkSpeed => 'Brzina mreže';

  @override
  String get feeEstimateUnavailable =>
      'Procjena naknade nije dostupna. Pokušaj ponovno ili postavi vlastitu naknadu.';

  @override
  String get feeRatesStale =>
      'Trenutne stope naknada trenutačno nisu dostupne. Ovo su nedavne procjene.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Napredno';

  @override
  String customFeeActive(String rate) {
    return 'Vlastita naknada: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kovanica odabrano',
      few: '$count kovanice odabrane',
      one: '$count kovanica odabrana',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Za slanje';

  @override
  String get coinSelectionEstimatedFee => 'Procijenjena naknada';

  @override
  String get coinSelectionEnough => 'Dovoljno za plaćanje i mrežnu naknadu.';

  @override
  String get coinSelectionNotEnough =>
      'Još nije dovoljno. Odaberi više kovanica.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatski odabir bira kovanice umjesto tebe.';

  @override
  String get coinSelectionDrainHint =>
      'Svaka odabrana kovanica bit će poslana u cijelosti.';

  @override
  String get noUtxosAvailable => 'Nema dostupnih kovanica';

  @override
  String get noActiveWalletFound => 'Nije pronađen aktivni novčanik.';

  @override
  String get noPriceDataForThisRange =>
      'Nema podataka o cijeni za ovo razdoblje';

  @override
  String get noResults => 'Nema rezultata';

  @override
  String get noTransactionSelected => 'Nije odabrana transakcija';

  @override
  String get noTransactionsToExport => 'Nema transakcija za izvoz';

  @override
  String get noWalletSelected => 'Nije odabran novčanik';

  @override
  String get nodeId => 'ID čvora';

  @override
  String get notAvailable => 'Nije dostupno';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Dopuštena su samo mala slova, brojevi i \"._-\".';

  @override
  String get out => 'Izlaz';

  @override
  String get overview => 'Pregled';

  @override
  String get pasteSignedTransactionHere =>
      'Ovdje zalijepi potpisanu transakciju...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Zalijepi potpisanu transakciju ispod i pošalji.';

  @override
  String get pleaseEnterAWalletName => 'Unesi naziv novčanika';

  @override
  String get pleaseEnterAnAddress => 'Unesi adresu.';

  @override
  String get pleaseSetUpYourPinFirst => 'Najprije postavi PIN';

  @override
  String get popular => 'Popularno';

  @override
  String get preferences => 'Postavke';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privatno';

  @override
  String get receiveBitcoin => 'Primi Bitcoin';

  @override
  String get refunding => 'Povrat u tijeku';

  @override
  String get refundingDeposit => 'Povrat uplate';

  @override
  String get rename => 'Preimenuj';

  @override
  String get renameWallet => 'Preimenuj novčanik';

  @override
  String get requirements => 'Zahtjevi:';

  @override
  String get scan => 'Skeniraj';

  @override
  String get scanSignedQr => 'Skeniraj potpisani QR';

  @override
  String get seeAll => 'Prikaži sve';

  @override
  String get selectAll => 'Odaberi sve';

  @override
  String get selectADateRange => 'Odaberi raspon datuma.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Odaberi točnu riječ za svaku poziciju';

  @override
  String get sells => 'Prodaje';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Potpisana transakcija ne odgovara izvornoj. Slanje je prekinuto radi sigurnosti.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Pokaži ovaj QR kod uređaju za potpisivanje i pusti ga da skenira sve okvire.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Potpiši transakciju vanjskim alatom ili uređajem.';

  @override
  String get sparkTransfer => 'Spark prijenos';

  @override
  String get split => 'Podijeli';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Dodirni ispod za povezivanje. Ako bude potrebno, zatražit će se da otvoriš Bitcoin aplikaciju.';

  @override
  String get technicalDetails => 'Tehnički detalji';

  @override
  String get timestamp => 'Vrijeme';

  @override
  String get total => 'Ukupno';

  @override
  String get totalFee => 'Ukupna naknada';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Dostupno: $amount';
  }

  @override
  String get trackAddress => 'Prati adresu';

  @override
  String get trading => 'Ulaganje';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Uključi Jade i omogući Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Nepreuzeta uplata';

  @override
  String get verifyYourBackup => 'Provjeri sigurnosnu kopiju';

  @override
  String get verifyOnJade => 'Provjeri na Jadeu';

  @override
  String get verifyOnLedger => 'Provjeri na Ledgeru';

  @override
  String get verifying => 'Provjera...';

  @override
  String get viewInMempool => 'Prikaži u Mempoolu';

  @override
  String get viewOnSparkScan => 'Prikaži na Spark Scanu';

  @override
  String get volume => 'Volumen';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Novčanik izrađen';

  @override
  String get walletName => 'Naziv novčanika';

  @override
  String get watchOnly => 'Samo praćenje';

  @override
  String get withdraw => 'Isplati';

  @override
  String get youReceive => 'Primaš';

  @override
  String get youSend => 'Šalješ';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Predviđanja';

  @override
  String get enterPinToContinue => 'Unesi PIN za nastavak';

  @override
  String get verifyYourIdentity => 'Potvrdi svoj identitet';

  @override
  String get restoreSecretsTitle => 'Vrati novčanike na ovaj telefon';

  @override
  String get restoreSecretsBody =>
      'Ključ tvog novčanika radi sigurnosti ostaje na starom telefonu, pa nije prenesen s podacima. Vrati svaki novčanik kako bi nastavio ovdje.';

  @override
  String get restoreNeedsRecovery => 'Potreban oporavak';

  @override
  String get restoreWalletRestored => 'Vraćeno';

  @override
  String get restoreEnterPhrase => 'Unesi frazu za oporavak';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Ove riječi odgovaraju novčaniku $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Ove riječi pripadaju drugom novčaniku. Provjeri ih i pokušaj ponovno.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName nema spremljenu provjeru. Na ovim riječima je $amount na Bitcoin mreži. Koristiti ih za ovaj novčanik?';
  }

  @override
  String get restoreBalanceUnknown => 'nepoznat iznos';

  @override
  String get restoreAddAsNewWallet => 'Dodaj kao novi novčanik';

  @override
  String get restoreUseLegacyCopy => 'Koristi spremljenu kopiju za oporavak';

  @override
  String restoreUsePasskey(String account) {
    return 'Koristi $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nije mogao vratiti ovaj novčanik pomoću $account. Pokušaj ponovno.';
  }

  @override
  String get restoreUsePhraseInstead => 'Umjesto toga koristi 12 riječi';

  @override
  String get restoreStartFresh => 'Počni ispočetka';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Upiši $word za uklanjanje svih novčanika s ovog telefona.';
  }

  @override
  String get restoreStartFreshWord => 'IZBRIŠI';

  @override
  String get restoreWalletsAction => 'Vrati novčanike';

  @override
  String get seedUnavailableBanner =>
      'Ovaj novčanik treba vratiti na ovaj telefon.';

  @override
  String get seedUnavailableAction => 'Vrati';

  @override
  String get storageUnavailableTitle =>
      'Kute trenutačno ne može pristupiti sigurnoj pohrani telefona.';

  @override
  String get storageUnavailableBody =>
      'Tvoji novčanici su sigurni. Pokušaj ponovno za trenutak.';

  @override
  String get storageUnavailableRetry => 'Pokušaj ponovno';

  @override
  String get pinSheetLocked =>
      'Previše pogrešnih PIN-ova. Kute je zasad zaključan.';

  @override
  String get changePinBlocked =>
      'Kute ne može promijeniti PIN dok se novčanik ne može pročitati. Pokušaj ponovno kasnije.';

  @override
  String get backupDoneDeviceBound =>
      'Pomoću 12 riječi vraćaš ovaj novčanik na novom telefonu. Sigurnosne kopije i prijenosi telefona ne prenose ključ novčanika.';

  @override
  String get walletsShowQr => 'Prikaži QR kod';

  @override
  String get seedHiddenWhileRecording =>
      'Fraza za oporavak skrivena je dok se zaslon snima.';

  @override
  String get seedScreenshotWarning =>
      'Snimio si zaslon fraze za oporavak. Izbriši snimku iz fotografija kako bi novčanik ostao siguran.';

  @override
  String lockedForTime(String time) {
    return 'Zaključano na $time';
  }

  @override
  String get customFee => 'Vlastita naknada';

  @override
  String get setLabel => 'Postavi';

  @override
  String get standard => 'Standardno';

  @override
  String get sendRouteDetails => 'Detalji rute';

  @override
  String get sendRouteDetailsSubtitle => 'Tko prenosi novac i kamo ide';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset na mreži $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn => 'Na kojoj je mreži ova adresa?';

  @override
  String get sendTapToChoose => 'Dodirni za odabir';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ovaj novčanik može slati samo Bitcoin.';

  @override
  String get sendWhereTo => 'Kamo?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Mrežna naknada: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Ovaj kod može se platiti samo iz novčanika za potrošnju.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Ova adresa je na drugoj mreži. Sljedeće odaberi na kojoj.';

  @override
  String get hwUnsignedTransactionCopied => 'Nepotpisana transakcija kopirana';

  @override
  String get hwApproveOnLedger => 'Odobri na Ledgeru';

  @override
  String get hwApproveOnJade => 'Odobri na Jadeu';

  @override
  String get hwOtherWaysToSign => 'Drugi načini potpisivanja';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Spremi datoteku nepotpisane transakcije na SD karticu ili u pohranu uređaja.';

  @override
  String get hwSaveUnsignedTransaction => 'Spremi nepotpisanu transakciju';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopiraj nepotpisanu transakciju i zalijepi je u alat za potpisivanje.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopiraj nepotpisanu transakciju';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Veličina';

  @override
  String hwNerdBytes(String count) {
    return '$count bajtova';
  }

  @override
  String get hwNerdFingerprint => 'Otisak novčanika';

  @override
  String get hwNerdUnsignedTransaction => 'Nepotpisana transakcija';

  @override
  String get qrHavingTroubleScanning => 'Problemi sa skeniranjem?';

  @override
  String get qrCouldNotBuild =>
      'Nije moguće izraditi QR kod za ovu transakciju.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Ova transakcija je prevelika za jedan QR kod. Prebaci na Animirano i uređaj za potpisivanje sam će skenirati svih $count okvira.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Ova transakcija je prevelika za jedan QR kod. Umjesto toga koristi Animirano.';

  @override
  String get sendApproveOnYourDeviceNext => 'Zatim to odobravaš na uređaju';

  @override
  String get sendPreparingTransaction => 'Priprema transakcije…';

  @override
  String get sendDetectedLightningPayment => 'Lightning plaćanje';

  @override
  String get sendDetectedLightningAddress => 'Lightning adresa';

  @override
  String get sendVerifiedByBranta => 'Potvrdio Branta';

  @override
  String get sendBrantaTampered =>
      'Branta javlja da je ova adresa zamijenjena. Provjeri je s primateljem prije slanja.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin adresa';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Adresa novčanika za potrošnju';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresa u Ethereum stilu';

  @override
  String get sendDetectedSolanaAddress => 'Solana adresa';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet sada se prikazuje uz tvoje ostale novčanike.';
  }

  @override
  String get sendCouldNotSend =>
      'Slanje nije uspjelo. Ništa nije napustilo novčanik.';

  @override
  String get sendCouldNotComplete =>
      'Ovo slanje nije dovršeno. Provjeri aktivnost prije novog pokušaja.';

  @override
  String get sendCouldNotEstimateFee =>
      'Nije moguće procijeniti naknadu. Pokušaj ponovno.';

  @override
  String get sendCouldNotPrepare =>
      'Nije moguće pripremiti ovo plaćanje. Provjeri iznos i adresu pa pokušaj ponovno.';

  @override
  String get scanCouldNotRead =>
      'Nije moguće pročitati taj kod. Pokušaj ponovno.';

  @override
  String get scanSecretRefused =>
      'Ovaj kod izgleda kao fraza za oporavak ili privatni ključ, a ne adresa. Čuvaj ga privatnim.';

  @override
  String get walletImportCouldNotImport =>
      'Nije moguće uvesti ovaj novčanik. Pokušaj ponovno.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Nije moguće preuzeti ovu isplatu. Pokušaj ponovno.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Nije moguće pročitati tu datoteku. Odaberi datoteku potpisane transakcije i pokušaj ponovno.';

  @override
  String get hwCouldNotSignWithJade =>
      'Potpisivanje s Jadeom nije uspjelo. Provjeri uređaj i pokušaj ponovno.';

  @override
  String get jadeErrorWrongDevice =>
      'Ovo nije Jade uparen s ovim novčanikom. Ništa nije potpisano. Poveži upareni Jade ili ponovno upari ovaj ažuriranjem glavnog otiska novčanika.';

  @override
  String get medium => 'Srednje';

  @override
  String get claimFeeWarning =>
      'Naknada je veća od polovice vrijednosti uplate';

  @override
  String get claimFeeExceedsDeposit => 'Naknada premašuje vrijednost uplate';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Gore';

  @override
  String get downLabel => 'Dolje';

  @override
  String get backUpBannerTitle => 'Napravi sigurnosnu kopiju novčanika';

  @override
  String get backUpBannerSubtitle => 'Za slučaj da izgubiš telefon';

  @override
  String get backUpBannerAction => 'Napravi kopiju';

  @override
  String get cancelOrder => 'Otkaži nalog';

  @override
  String get requestRefund => 'Zatraži povrat';

  @override
  String get unspent => 'NEPOTROŠENO';

  @override
  String get scanQrCode => 'Skeniraj QR kod';

  @override
  String get importFile => 'Uvezi datoteku';

  @override
  String get confirmImport => 'Potvrdi uvoz';

  @override
  String get openBitcoinApp => 'Otvori Bitcoin aplikaciju';

  @override
  String get addWallet => 'Dodaj račun';

  @override
  String get recoveryPhrase => 'Fraza za oporavak';

  @override
  String get qrError => 'Greška QR koda';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Način';

  @override
  String get payout => 'Isplata';

  @override
  String get maxSlippage => 'Maks. odstupanje';

  @override
  String get tapToRetry => 'Dodirni za ponovni pokušaj';

  @override
  String get resolved => 'Riješeno';

  @override
  String get bid => 'Bid';

  @override
  String get ask => 'Ask';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Greška: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Tvoj Ledger je povezan, ali Bitcoin aplikacija još nije otvorena.\\n\\nOtvori Bitcoin aplikaciju na Ledger uređaju, a zatim dodirni Pokušaj ponovno.';

  @override
  String get selectWalletType => 'Odaberi vrstu novčanika';

  @override
  String get chooseDeviceForXpub =>
      'Odaberi uređaj koji je generirao ovaj xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Poveži se s $device putem Bluetootha';
  }

  @override
  String get scanBitcoinAddressQr => 'Skeniraj QR kod Bitcoin adrese';

  @override
  String get findBitcoinAddressToTrack =>
      'Pronađi Bitcoin adresu koju želiš pratiti.';

  @override
  String get tapToScanQrCode => 'Dodirni ispod za skeniranje QR koda.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Zalijepi Bitcoin adresu iz međuspremnika';

  @override
  String get searchPredictions => 'Pretraži predviđanja...';

  @override
  String get labelOptional => 'Oznaka (neobavezno)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Poveži Jade';

  @override
  String get connectLedger => 'Poveži Ledger';

  @override
  String get target => 'Cilj';

  @override
  String get attention => 'Pažnja';

  @override
  String get sdCard => 'SD kartica';

  @override
  String get utxoDust => 'Prašina';

  @override
  String get coinMapAgeTitle => 'Starost';

  @override
  String get coinMapAgeDay => 'Manje od dana';

  @override
  String get coinMapAgeMonth => 'Manje od mjesec dana';

  @override
  String get coinMapAgeYear => 'Manje od godinu dana';

  @override
  String get coinMapAgeOlder => 'Više od godinu dana';

  @override
  String coinMapDustLegend(String sats) {
    return 'Prašina ispod $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Kovanice prašine';

  @override
  String get coinMapSmallCoins => 'Manje kovanice';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count h';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count mj';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count g';
  }

  @override
  String get pinsDoNotMatchRetry => 'Ne podudara se. Unesi ponovno.';

  @override
  String get referrerFriendInvitedYou => 'Prijatelj te pozvao';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Pozovi još $count prijatelja i zarađuj $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Ponovno poveži uređaj';

  @override
  String get restoreAddAddressAgainRow => 'Ponovno dodaj adresu';

  @override
  String get restoreImportWalletAgainRow => 'Ponovno uvezi novčanik';

  @override
  String removeWalletTitle(String name) {
    return 'Ukloniti $name s ovog telefona?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Tvoj bitcoin ostaje na uređaju. Možeš ga ponovno dodati bilo kada.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute prestaje prikazivati ovaj novčanik. Ništa se ne troši niti premješta.';

  @override
  String get removeWalletTrackedBody =>
      'Kute prestaje pratiti ovu adresu. Ništa se ne troši niti premješta.';

  @override
  String get removeWalletHotBody =>
      'Možeš ga vratiti samo pomoću njegove fraze za oporavak. Provjeri imaš li je zapisanu.';

  @override
  String get removeWalletPasskeyBody =>
      'Kasnije ga možeš ponovno dodati računom s kojim si ga izradio.';

  @override
  String get removeWalletAction => 'Ukloni';

  @override
  String get forgotPinTitle => 'Zaboravio si PIN?';

  @override
  String get forgotPinBody =>
      'Ponovno ga dodaj pristupnim ključem ili s 12 riječi.';

  @override
  String get forgotPinAction => 'Ukloni i počni ispočetka';

  @override
  String get walletTypeHardware => 'Hardverski novčanik';

  @override
  String get walletTypeViewOnly => 'Samo pregled';

  @override
  String get walletTypeTracked => 'Praćena adresa';

  @override
  String get walletTypeBitcoin => 'Bitcoin novčanik';

  @override
  String get walletTypeKute => 'Kute novčanik';

  @override
  String get walletPublicKey => 'Javni ključ novčanika';

  @override
  String get walletPublicKeyShowFull => 'Prikaži cijeli ključ';

  @override
  String get sparkRecoveryNote =>
      'Spark je brzi sloj iznad Bitcoina gdje Kute drži vaše stanje. Samo vi ga kontrolirate. Običan Bitcoin novčanik neće prikazati ovo stanje iz ovih riječi. Vratite ih u novčanik koji podržava Spark, poput Kute, Wallet of Satoshi ili Glow tvrtke Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nikad ne dijeli ove riječi. Tko ih ima, može uzeti sve iz ovog novčanika.';

  @override
  String get viewOnlyWalletTitle => 'Novčanik samo za pregled';

  @override
  String get seedWordsViewOnlyNote =>
      'Ovaj novčanik je samo za pregled. Njegovi ključevi nisu na ovom telefonu, pa nema fraze za oporavak za prikaz.';

  @override
  String get exportCollectingActivity => 'Prikupljanje aktivnosti';

  @override
  String get exportBuildingReport => 'Izrada izvješća';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Informacije za podršku i tehničke opcije';

  @override
  String get settingsServerDefault => 'Zadano';

  @override
  String get settingsServerCustom => 'Prilagođeno';

  @override
  String get settingsServerCustomSubtitle => 'Tvoj vlastiti poslužitelj';

  @override
  String get settingsMoreServers => 'Više poslužitelja';

  @override
  String get settingsServerAddress => 'Adresa poslužitelja';

  @override
  String get settingsServerAddressExample =>
      'Na primjer electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Unesi adresu poslužitelja poput electrum.example.com:50002 ili https adresu.';

  @override
  String get importScanQrDescription => 'Skeniraj QR kod prikazan na uređaju';

  @override
  String get importFileDescription => 'Učitaj datoteku koju je uređaj izvezao';

  @override
  String get importPasteDescription => 'Ovdje zalijepi ključ';

  @override
  String get importPasteHint => 'Zalijepi javni ključ s uređaja';

  @override
  String get importKeyLooksGood => 'Izgleda dobro';

  @override
  String get importCustomPath => 'Prilagođeno';

  @override
  String get importWhereIsQr => 'Gdje mogu pronaći QR kod?';

  @override
  String get scannerKeepInFrame => 'Drži kod unutar okvira';

  @override
  String get trackAddressPasteHint => 'Zalijepi Bitcoin adresu';

  @override
  String get trackAddressWatchOnlyNote =>
      'Ovu adresu možeš pratiti, ali s nje ne možeš slati.';

  @override
  String get trackAddressHeroTitle => 'Prati Bitcoin adresu';

  @override
  String get trackAddressHeroSubtitle =>
      'Pogledaj njezin saldo i aktivnost u Kuteu.';

  @override
  String get settingsBackupAndRecovery => 'Sigurnosna kopija i oporavak';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Prikaži frazu za oporavak';

  @override
  String get recoveryPhraseCopied =>
      'Fraza za oporavak kopirana. Međuspremnik se briše za 60 sekundi.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Nije moguće prikazati frazu za oporavak za $walletName. Pokušaj ponovno.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Nije moguće učitati frazu za oporavak. Pokušaj ponovno.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Unesi PIN za prikaz fraze za oporavak';

  @override
  String get recoveryPhraseInvalid =>
      'Ove riječi ne čine valjanu frazu za oporavak. Provjeri svaku riječ i pokušaj ponovno.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Unesi frazu za oporavak kako bi vratio novčanik.';

  @override
  String get recoveryPhraseSectionLabel => 'Fraza za oporavak';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Tvoj novčanik nije pronađen. Pokušaj ponovno ili se prijavi sa svojih 12 riječi.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Taj novčanik nije moguće otvoriti. Pokušaj ponovno ili se prijavi sa svojih 12 riječi.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Novčanik nije pronađen. Umjesto toga prijavi se sa svojih 12 riječi.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Otključaj s $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Postavi novčanik';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute koristi $method za zaštitu tvog novčanika. Ništa ne trebaš zapisivati.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Koristi $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Tvoja prijava spremljena je uz $account. Zadrži taj račun i moći ćeš se vratiti na novom telefonu.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple račun';

  @override
  String get passkeyChoiceGoogleAccount => 'Google račun';

  @override
  String get passkeyChoiceCancelled =>
      'Postavljanje otkazano. Ništa nije izrađeno.';

  @override
  String get passkeyBackupSyncing => 'Sinkronizacija sigurnosne kopije…';

  @override
  String get passkeyFinishBackupTitle => 'Dovrši spremanje ovog novčanika';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Sprema naziv, nikad privatne ključeve';

  @override
  String get passkeyFinishBackupBody =>
      'Potvrdi pristupnim ključem kako bi se spremio naziv ovog novčanika i novi ga telefon mogao pronaći. Tvoji privatni ključevi nikad se ne dijele.';

  @override
  String get passkeyFinishBackupFailed =>
      'Naziv ovog novčanika nije spremljen. Provjeri vezu i pokušaj ponovno.';

  @override
  String get passkeyCreateNewTitle => 'Pristupni ključ nije pronađen';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Ništa nije stvoreno. Želite li umjesto toga stvoriti novi pristupni ključ za ovaj novčanik pomoću $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Stvori novi pristupni ključ';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Nije moguće postaviti $method. Novčanik je umjesto toga izrađen s riječima za oporavak.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'otisak prsta';

  @override
  String get biometricFaceUnlock => 'otključavanje licem';

  @override
  String get confirmationAddressTracked => 'Adresa dodana';

  @override
  String get errorCopyCreateWallet =>
      'Nije moguće izraditi novčanik. Pokušaj ponovno.';

  @override
  String get errorCopySetPin => 'Nije moguće spremiti PIN. Pokušaj ponovno.';

  @override
  String get errorCopyUnlock => 'Nije moguće otključati Kute. Pokušaj ponovno.';

  @override
  String get errorCopyRecoverWallet =>
      'Nije moguće oporaviti ovaj novčanik. Provjeri riječi i pokušaj ponovno.';

  @override
  String get errorCopyImportWallet =>
      'Nije moguće dodati ovaj novčanik. Pokušaj ponovno.';

  @override
  String get errorCopyTrackAddress =>
      'Nije moguće dodati ovu adresu. Pokušaj ponovno.';

  @override
  String get errorCopyReadFile =>
      'Nije moguće pročitati tu datoteku. Pokušaj ponovno.';

  @override
  String get errorCopyExport =>
      'Nije moguće izraditi izvješće. Pokušaj ponovno.';

  @override
  String get errorCopyChangePin =>
      'Nije moguće ažurirati PIN. Pokušaj ponovno.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nije mogao spremiti ovaj novčanik na ovaj telefon. Ništa nije izbrisano. Pokušaj ponovno.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Ova ruta privremeno nije dostupna. Pokušaj ponovno kasnije.';

  @override
  String get pleaseSetUpPINFirst => 'Najprije postavi PIN';

  @override
  String connectingToDevice(String device) {
    return 'Povezivanje s $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Dohvaćanje podataka novčanika nije uspjelo.';

  @override
  String get enterPINOnJadeDevice => 'Unesi PIN na Jade uređaju...';

  @override
  String get orderCancelled => 'Nalog otkazan';

  @override
  String get cannotSellTokenUnavailable =>
      'Prodaja nije moguća: ID tokena nije dostupan';

  @override
  String soldShares(String shares, String outcome) {
    return 'Prodano $shares udjela za $outcome';
  }

  @override
  String get loadingAccount => 'Učitavanje računa...';

  @override
  String get outcomeNotAvailable => 'Ovaj ishod još nije dostupan.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Nalog postavljen: $shares udjela za $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Ova usluga je ograničena u regiji u kojoj se čini da je tvoja internetska veza. Ako nisi ondje, provjeri VPN postavke.';

  @override
  String get ohlcOpen => 'Otvaranje: ';

  @override
  String get ohlcHigh => 'Najviše: ';

  @override
  String get ohlcLow => 'Najniže: ';

  @override
  String get ohlcClose => 'Zatvaranje: ';

  @override
  String get ok => 'U redu';

  @override
  String get betaSurveyTitle => 'Reci nam nešto o sebi';

  @override
  String get betaSurveySubtitle =>
      'Tako možemo prilagoditi Kute ljudima poput tebe. Potpuno neobavezno.';

  @override
  String get betaSurveyGender => 'SPOL';

  @override
  String get betaSurveyMale => 'Muško';

  @override
  String get betaSurveyFemale => 'Žensko';

  @override
  String get betaSurveyAge => 'DOBNA SKUPINA';

  @override
  String get betaSurveyContinue => 'Nastavi';

  @override
  String get betaSurveySkip => 'Preskoči ovaj korak';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum je $amount po narudžbi.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimum je $amount po narudžbi.';
  }

  @override
  String get cashAppWaitingPayment => 'Čeka se tvoje plaćanje';

  @override
  String get cashAppScanInvoice =>
      'Ili skeniraj račun bilo kojim Lightning novčanikom.';

  @override
  String get cashAppCopyInvoice => 'Kopiraj račun';

  @override
  String get cashAppInvoiceCopied => 'Račun kopiran';

  @override
  String get cashAppWaitingForApp => 'Čeka se Cash App';

  @override
  String get cashAppOpenAgain => 'Ponovno otvori Cash App';

  @override
  String get cashAppRefundNote => 'Ako si već platio, iznos će biti vraćen.';

  @override
  String get cashAppPaymentWindowEnded => 'Rok za plaćanje je istekao';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Rok za plaćanje je istekao. Provjerava se konačni status.';

  @override
  String get cashAppCheckStatus => 'Provjeri status';

  @override
  String get cashAppCreateNewPurchase => 'Nova kupnja';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Prethodna kupnja ostaje u Aktivnosti. Svako već poslano plaćanje i dalje će se pratiti.';

  @override
  String get cashAppCancelPurchase => 'Otkaži kupnju';

  @override
  String get cashAppCancelPurchaseTitle => 'Otkazati ovu kupnju?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Račun se uklanja iz Aktivnosti i više se ne očekuje plaćanje. Otkaži samo ako nisi poslao plaćanje u Cash Appu. Već poslano plaćanje ipak stiže.';

  @override
  String get cashAppKeepPurchase => 'Zadrži';

  @override
  String get cashAppPurchaseCancelled => 'Kupnja otkazana';

  @override
  String get cashAppInvoice => 'Cash App račun';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin kupljen';

  @override
  String get cashAppDollarsPurchased => 'Dolari kupljeni';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nije moguće dobiti adresu za primanje za $name. Pokušaj ponovno.';
  }

  @override
  String get openCashApp => 'Otvori Cash App';

  @override
  String get purchaseProcessing => 'Obrada kupnje...';

  @override
  String get purchaseFailed => 'Kupnja nije uspjela';

  @override
  String get tryAgain => 'Pokušaj ponovno';

  @override
  String get shareLink => 'Podijeli';

  @override
  String get deletePayLink => 'Izbriši';

  @override
  String get receiveInto => 'Primi u';

  @override
  String get receiveScanOrShareSubtitle =>
      'Skeniraj ili podijeli ovaj kod da primiš uplatu.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sinkronizacija novčanika. Adresa će se uskoro pojaviti.';

  @override
  String get receiveBeneficiary => 'Korisnik';

  @override
  String get receiveFailedToGetRate => 'Dohvaćanje tečaja nije uspjelo';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Greška mreže. Dodirni za ponovni pokušaj.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Tvoj račun za Predviđanja još se postavlja. Pokušaj ponovno za trenutak.';

  @override
  String get receiveConnectionFailed => 'Povezivanje nije uspjelo.';

  @override
  String get receiveAuthenticationFailed => 'Provjera identiteta nije uspjela.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Provjera adrese na Jadeu nije uspjela.';

  @override
  String get receivePickANewHandle =>
      'Odaberi novo ime koje će ljudi koristiti za plaćanje tebi.';

  @override
  String get receiveQrFormatUnified => 'Objedinjeno';

  @override
  String get receiveQrFormatBitcoinOnly => 'Samo Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Samo Lightning';

  @override
  String get receiveQrCodeLabel => 'QR kod';

  @override
  String get receiveCopyAndPaste => 'Kopiraj i zalijepi';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Potpisivanje je otkazano ili nije uspjelo.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Provjeri odgovaraju li ovi podaci onima na uređaju.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Slanje $amount $unit Bitcoina na $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Koristiš QR PIN? Najprije ovdje otključaj Jade';

  @override
  String get receiveConnecting => 'Povezivanje...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Prije potvrde provjeri adresu i iznos na zaslonu Jadea.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Prije potvrde provjeri adresu i iznos na zaslonu Ledgera.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Ovaj zahtjev za isplatu nema dostupnog salda.';

  @override
  String get receiveLightningWithdrawal => 'Lightning isplata';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ova poveznica za isplatu već je iskorištena.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Ova poveznica za isplatu je istekla.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Usluga isplate nije dostupna. Provjeri vezu i pokušaj ponovno.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Na toj slici nije pronađen QR kod.';

  @override
  String get receiveCameraUnavailable => 'Kamera nije dostupna';

  @override
  String get receiveProcessing => 'Obrada...';

  @override
  String get receiveGallery => 'Galerija';

  @override
  String get walletsSpendingAccountSection => 'Račun za potrošnju';

  @override
  String get walletsHardwareWalletsSection => 'Hardverski novčanici';

  @override
  String get walletsWatchAnAddressSection => 'Prati adresu';

  @override
  String get walletsBank => 'Banka';

  @override
  String get walletsBankConnectionsComingSoon => 'Povezivanje banke. Uskoro.';

  @override
  String get walletsExchange => 'Mjenjačnica';

  @override
  String get walletsExchangeImportComingSoon => 'Uvoz iz mjenjačnice. Uskoro.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Uskoro.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Uskoro.';

  @override
  String get walletsSoon => 'Uskoro';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nismo se mogli povezati s uređajem $device.';
  }

  @override
  String get walletsConnectionFailed => 'Povezivanje nije uspjelo';

  @override
  String get walletsAuthenticationFailed => 'Provjera identiteta nije uspjela';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Otključaj Jade i idi na Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Koristiš QR PIN? Najprije ovdje otključaj Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Na zaslonu Jadea pojavit će se QR kod. Dodirni ispod za skeniranje.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Na uređaju $device idi na Export Xpub i prikaži QR kod.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Dodirni ispod za skeniranje QR koda s uređaja.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Uključi Jade i provjeri je li Bluetooth omogućen.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Dodirni ispod za povezivanje. Unesi PIN kad Jade to zatraži.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Potpuno zatvori Ledger Live na računalu i telefonu.';

  @override
  String get walletsTurnOnUnlockLedger => 'Uključi i otključaj Ledger uređaj.';

  @override
  String get walletsAdvanced => 'Napredno';

  @override
  String get walletsAddressType => 'Vrsta adrese';

  @override
  String get walletsAddressTypeHelper =>
      'Većina modernih novčanika koristi Native SegWit. Promijeni ovo samo ako ti to kaže uređaj.';

  @override
  String get walletsDerivationPath => 'Putanja derivacije';

  @override
  String get walletsUsingCustomPathWarning =>
      'Koristi se prilagođena putanja. Provjeri odgovara li hardverskom novčaniku.';

  @override
  String get walletsConnect => 'Poveži';

  @override
  String get walletsImportXpubExplainer =>
      'Poveži uređaj za uvoz njegovog javnog ključa. Kute može prikazivati saldo i primati sredstva, a ključevi ostaju na uređaju.';

  @override
  String get walletsInvalidKeyHint =>
      'Ovo još ne izgleda kao valjan javni ključ';

  @override
  String get walletsInvalidAddressHint =>
      'Ovo još ne izgleda kao valjana Bitcoin adresa';

  @override
  String get walletsOtherWaysToImport => 'Drugi načini uvoza';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Uključi Jade i otključaj ga PIN-om.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Provjeri je li Bluetooth uključen na oba uređaja.';

  @override
  String get walletsFixKeepJadeClose => 'Drži Jade blizu telefona.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Zatvori Ledger Live na računalu i telefonu.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Otključaj Ledger i otvori Bitcoin aplikaciju.';

  @override
  String get walletsTryAgain => 'Pokušaj ponovno';

  @override
  String get walletsSupportedModels => 'Podržani modeli';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Na uređaju $device izvezi novčanik u datoteku (SD kartica ili pohrana).';
  }

  @override
  String get walletsTapToImportFile => 'Dodirni ispod za uvoz datoteke.';

  @override
  String get walletsTrackedAddress => 'Praćena adresa';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Za ovaj novčanik nije spremljena fraza za oporavak.';

  @override
  String get walletsNoAddressStored =>
      'Za ovaj novčanik nije spremljena adresa.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Sigurno za dijeljenje. Tko ovo ima, vidi saldo i povijest novčanika, ali ne može trošiti.';

  @override
  String get walletsNoXpubStored => 'Za ovaj novčanik nije spremljen xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Sigurno za dijeljenje s aplikacijama za praćenje. Ne daje pristup trošenju.';

  @override
  String get accountName => 'Naziv računa';

  @override
  String get walletsCheckingYourDevice => 'Provjera uređaja…';

  @override
  String get walletsNotAvailableOnDevice => 'Nije dostupno na ovom uređaju.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nema fraze za oporavak za upravljanje.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Umjesto toga zapisat ćeš frazu za oporavak od 12 riječi.';

  @override
  String get walletsShown12WordsWarning =>
      'Prikazat će ti se fraza za oporavak od 12 riječi. Tko je ima, može pristupiti tvom novčaniku. Zapiši je na sigurno mjesto.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Podijeli svoj kod i zaradi do $rate od onoga što Kute zaradi od prijatelja koje pozoveš.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Podijeli svoj kod i zaradi dio onoga što Kute zaradi od prijatelja koje pozoveš.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Koristim Kute. Pridruži se preko moje poveznice i dobij $discount popusta na Kute naknade: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Koristim Kute. Pridruži se preko moje poveznice: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Koristim Kute. Pridruži se s mojim kodom $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Koristim Kute. Pridruži se s mojim kodom $code i dobij $discount popusta na Kute naknade.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Potvrdi prijateljev poziv i dobij $discount popusta na Kute naknade.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Potvrdi prijateljev poziv.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Ako te pozvao prijatelj, unesi njegov kod i dobij $discount popusta na Kute naknade.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Ako te pozvao prijatelj, unesi njegov kod.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Pozovi prijatelje i zaradi dio onoga što Kute zaradi od njih.';

  @override
  String get accountCouldntLoadEarnData =>
      'Nije moguće učitati podatke o Zaradi';

  @override
  String get accountTryAgain => 'Pokušaj ponovno';

  @override
  String get accountCopyLink => 'Kopiraj poveznicu';

  @override
  String get accountLinkCopied => 'Poveznica kopirana';

  @override
  String get accountCodeCopied => 'Kod kopiran';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Koristim Kute. Pridruži se preko moje poveznice i dobij $discount popusta na Kute naknade: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Koristim Kute. Pridruži se s mojim kodom $code i dobij $discount popusta na Kute naknade.';
  }

  @override
  String get accountPendingPayout => 'Isplata na čekanju';

  @override
  String get accountPaidToDate => 'Dosad isplaćeno';

  @override
  String get accountEarnings => 'Zarada';

  @override
  String get accountNotEnoughDataYet => 'Još nema dovoljno podataka';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate uz $count prijatelja';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Prijatelji dobivaju $discount popusta na Kute naknade dok su s tobom.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Zarađuj $rate od naknada svojih prijatelja';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Oni dobivaju $discount popusta na Kute naknade';
  }

  @override
  String get referralShareInvite => 'Podijeli pozivnicu';

  @override
  String get referralFriendsJoined => 'Pridruženi prijatelji';

  @override
  String get referralYourRate => 'Tvoja stopa';

  @override
  String get referralTopRate => 'Imaš najvišu stopu';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijatelja',
      few: '$count prijatelja',
      one: '$count prijatelj',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Podijeli svoju poveznicu';

  @override
  String get referralStepShareLine =>
      'Pošalji prijateljima svoju poveznicu ili kod.';

  @override
  String get referralStepJoin => 'Pridruže se i trguju';

  @override
  String referralStepEarn(String rate) {
    return 'Zarađuješ $rate od njihovih naknada';
  }

  @override
  String get accountPayments => 'Isplate';

  @override
  String get accountYourFriends => 'Tvoji prijatelji';

  @override
  String accountUserNumber(int number) {
    return 'Korisnik #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Imaš prijateljev kod?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Unesi ga kako bi prijatelj dobio zaslugu, a ti $discount popusta na Kute naknade.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Unesi ga kako bi prijatelj dobio zaslugu.';

  @override
  String get accountCodeHint => 'KOD';

  @override
  String get accountApplyCode => 'Primijeni kod';

  @override
  String accountCodeApplied(String discount) {
    return 'Kod primijenjen. Sada dobivaš $discount popusta na Kute naknade.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kod primijenjen.';

  @override
  String get accountCodeDoesntExist => 'Taj kod ne postoji.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Već imaš postavljen prijateljev kod.';

  @override
  String get accountCodeEntryClosed => 'Unos koda zatvara se nakon 7 dana.';

  @override
  String get accountCantUseOwnCode => 'Ne možeš koristiti vlastiti kod.';

  @override
  String get accountSomethingWentWrong =>
      'Nešto je pošlo po zlu. Pokušaj ponovno.';

  @override
  String get accountFollowSystemTheme => 'Prati temu sustava';

  @override
  String get accountThemeMatchesDevice => 'Tema prati tvoj uređaj';

  @override
  String get accountPreparingExport => 'Priprema izvoza...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Učitavanje $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Novčanik $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Nije moguće doći do $input. Provjeri host i port ili odaberi unaprijed postavljeni poslužitelj.';
  }

  @override
  String get accountWallet => 'Novčanik';

  @override
  String get accountHardwareWallets => 'Hardverski novčanici';

  @override
  String get accountWatchOnly => 'Samo praćenje';

  @override
  String get accountOpenPositions => 'Otvorene pozicije';

  @override
  String get accountSpendableBalance => 'Raspoloživi saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Nije moguće učitati ovu temu. Povuci za ponovni pokušaj.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Trenutačno nema otvorenih tržišta u ovoj temi.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitna cijena';

  @override
  String betMarketPrice(String price) {
    return 'Tržišna $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Može se odmah izvršiti po tvojoj ili boljoj cijeni. Neizvršeni udjeli ostaju u Otvorenim nalozima dok se ne izvrše ili otkažu.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Postavi limit $amount po $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Postavi $amount na $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Postavi $amount';
  }

  @override
  String get betPredictionPlaced => 'Predviđanje postavljeno';

  @override
  String get betCouldNotPlacePrediction => 'Nije moguće postaviti predviđanje';

  @override
  String get betFundsSafeRetryOrClose =>
      'Tvoja sredstva su sigurna. Pokušaj ponovno ili zatvori. Ništa nije zapelo.';

  @override
  String get betPlacingOrder => 'Postavljanje naloga';

  @override
  String get betSendingBitcoin => 'Slanje bitcoina';

  @override
  String get betContactingPolymarket => 'Povezivanje s Polymarketom';

  @override
  String get betSwitchToSpendingWallet => 'Prebaci na novčanik za potrošnju';

  @override
  String get betAddSpendingWallet => 'Dodaj novčanik za potrošnju';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Predviđanja se postavljaju iz novčanika za potrošnju. Tvoj trenutni račun služi samo za potpisivanje i ne može postavljati naloge.';

  @override
  String get betNeedSpendingWallet =>
      'Za predviđanja trebaš novčanik za potrošnju. Hardverski računi, računi samo za praćenje i praćene adrese ne mogu potpisivati naloge.';

  @override
  String get betSwitchWallet => 'Promijeni novčanik';

  @override
  String get betCreateSpendingWallet => 'Izradi novčanik za potrošnju';

  @override
  String betYesPrice(String price) {
    return 'Da $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ne $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Postavljanje naloga...';

  @override
  String get betCurrentValue => 'Trenutna vrijednost';

  @override
  String betPercentChance(String percent) {
    return '$percent% šanse';
  }

  @override
  String get betShares => 'Udjeli';

  @override
  String get betInvested => 'Uloženo';

  @override
  String betEndsDate(String date) {
    return 'Završava $date';
  }

  @override
  String get betNoHistoryYet => 'Još nema povijesti';

  @override
  String get betClosingConditions => 'Uvjeti zatvaranja';

  @override
  String get betMarketCategory => 'Tržište';

  @override
  String get betLiveUpper => 'UŽIVO';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Završava za';

  @override
  String get betYesChance => 'Šansa za Da';

  @override
  String get betAwaitingLiquidity => 'Još nije otvoreno';

  @override
  String get betNoPricesYet => 'Još nema cijena';

  @override
  String get betTapMarketToPredict => 'Dodirni tržište za predviđanje';

  @override
  String get betMarketsSuffix => 'tržišta';

  @override
  String get betNo => 'Ne';

  @override
  String get betDraw => 'Neriješeno';

  @override
  String get bet24hVolume => 'Volumen 24 h';

  @override
  String get betTotalVolume => 'Ukupni volumen';

  @override
  String get betLiquidity => 'Likvidnost';

  @override
  String get betMarketInfo => 'O tržištu';

  @override
  String get betLivestream => 'Prijenos uživo';

  @override
  String get betAbout => 'O tržištu';

  @override
  String get betResolution => 'Razrješenje';

  @override
  String get betMarketCreated => 'Tržište otvoreno';

  @override
  String get betTradingIsOpen => 'Trgovanje je otvoreno';

  @override
  String get betTradingActive => 'Trgovanje aktivno';

  @override
  String get betBuyAndSellShares => 'Kupuj i prodaj udjele';

  @override
  String get betMarketCloses => 'Tržište se zatvara';

  @override
  String get betDateTbd => 'Datum nije određen';

  @override
  String get betWinnersPaid => 'Dobitnici dobivaju 1,00 \$ po udjelu';

  @override
  String get betGroupMoneyline => 'Pobjednik';

  @override
  String get betGroupSpread => 'Hendikep';

  @override
  String get betGroupTotals => 'Više-manje';

  @override
  String get betGroupProps => 'Ostala predviđanja';

  @override
  String get betGroupOther => 'Ostalo';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitna prodaja postavljena po $price. Neizvršene udjele prati u Otvorenim nalozima.';
  }

  @override
  String get betPositionSold => 'Pozicija prodana';

  @override
  String get betCouldNotSell => 'Prodaja nije uspjela';

  @override
  String get betSharesSafeRetryOrClose =>
      'Tvoji udjeli su sigurni. Pokušaj ponovno ili zatvori. Ništa nije zapelo.';

  @override
  String get betSellAt => 'Prodaj po';

  @override
  String betSharesCount(String count) {
    return '$count udjela';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Prosj. $avg  ·  Sada $now';
  }

  @override
  String get betSellingEllipsis => 'Prodaja...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Prodaj po $price · limit';
  }

  @override
  String get betPlaceLimit => 'Postavi limitnu cijenu';

  @override
  String get sellNow => 'Prodaj odmah';

  @override
  String get betPositionCleared => 'Pozicija uklonjena';

  @override
  String get predictDustSellError =>
      'Nitko više ne kupuje ovaj ishod. Cijena mu je praktički 0 \$, pa se ovi udjeli ne mogu prodati. Kad se tržište razriješi, možeš ukloniti poziciju.';

  @override
  String get betAlreadyClaimedRefreshing => 'Već preuzeto. Osvježavanje…';

  @override
  String get betClaimNothingHeld =>
      'Već prodano ili preuzeto. Na ovom predviđanju nema više ništa za preuzeti.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket još bilježi ovaj rezultat. Tvojih $amount bit će spremno za preuzimanje za nekoliko minuta.';
  }

  @override
  String get betNoPayout => 'Nema isplate';

  @override
  String betClaimAmount(String amount) {
    return 'Preuzmi $amount';
  }

  @override
  String get betClearPosition => 'Ukloni poziciju';

  @override
  String get betOpenOrders => 'Otvoreni nalozi';

  @override
  String get betLoadingEllipsis => 'Učitavanje…';

  @override
  String get betNoRestingOrders =>
      'Nema naloga na čekanju.\nOvdje se prikazuju limitni nalozi koje postaviš.';

  @override
  String get betCouldNotCancel => 'Otkazivanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get betBuyUpper => 'KUPNJA';

  @override
  String get betSellUpper => 'PRODAJA';

  @override
  String get betOrder => 'Nalog';

  @override
  String get betLimitPending => 'Limit · na čekanju';

  @override
  String betExecutesAt(String price) {
    return 'Izvršava se po $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Kupuje kad cijena padne na $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Kupuje kad cijena dosegne $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Prodaje kad cijena naraste na $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Prodaje kad cijena dosegne $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Kupi $count udjela · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Prodaj $count udjela · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% izvršeno, djelomično upareno';
  }

  @override
  String get betRestingBuyNote =>
      'Čeka u knjizi naloga. Neće se prikazati u pozicijama dok se ne izvrši.';

  @override
  String get betRestingSellNote =>
      'Čeka u knjizi naloga. Tvoji udjeli ostaju zadržani dok se ne izvrši.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Usmjeravanje u tvoj Bitcoin novčanik…';

  @override
  String betEndsCountdown(String time) {
    return 'ZAVRŠAVA $time';
  }

  @override
  String get depositToPickerTitle => 'Uplati na';

  @override
  String get depositPickHowYouWantToPay => 'Odaberi način plaćanja.';

  @override
  String get homeNavConversionStarted => 'Pretvorba pokrenuta';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning ili Spark adresa';

  @override
  String get sendAutoSwapFromBitcoin => 'Iz tvog Bitcoina';

  @override
  String get sendAddressNotIdentified => 'Adresa nije prepoznata';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Za nastavak odaberi mrežu s popisa';

  @override
  String get sendOtherCrypto => 'Druge kriptovalute';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kamo da stigne novac?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Novčanik se promijenio tijekom pripreme. Dodirni Pokušaj ponovno za izradu s trenutnim novčanikom.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ovaj iznos je ispod mrežnog minimuma za on-chain transakciju. Pokušaj s većim iznosom ili odaberi nižu naknadu.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldo nije dovoljan za iznos i mrežnu naknadu. Smanji iznos ili dodirni 100% za slanje svega.';

  @override
  String get sendFeeChangedTryAgain =>
      'Mrežna naknada promijenila se nakon pregleda. Ništa nije napustilo novčanik. Pokušaj ponovno za novi iznos.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Odredišna adresa nije valjana.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ovaj novčanik šalje on-chain Bitcoin. Za Lightning plaćanje prebaci na novčanik za potrošnju.';

  @override
  String get sendFromPickerTitle => 'Pošalji iz';

  @override
  String get sendHowMuchBitcoin => 'Koliko Bitcoina?';

  @override
  String get sendHowMuch => 'Koliko?';

  @override
  String get sendWhereShouldItLand => 'Kamo da stigne?';

  @override
  String get sendReview => 'Pregled';

  @override
  String get sendConfirmTheDetails => 'Potvrdi podatke.';

  @override
  String get sendSign => 'Potpiši';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Potpiši transakciju na uređaju.';

  @override
  String get sendCalculatingEllipsis => 'Izračun…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Ponuda uživo · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Ponuda uživo · $provider · naknada $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Dostupno · $balance';
  }

  @override
  String get sendEstimatedTime => 'Procijenjeno vrijeme';

  @override
  String get sendNetworkSpeed => 'Brzina mreže';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Potrebno ₿$needed · imaš ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Iznos je premalen za on-chain slanje. Povećaj iznos.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Iznos je ispod mrežnog minimuma. Povećaj iznos.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Odredišna adresa nije valjana.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Naknada za usmjeravanje';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Ovaj zahtjev za plaćanje podržava samo Lightning. Za plaćanje prebaci na novčanik koji podržava Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Zalijepi Bitcoin adresu';

  @override
  String get sendPasteAddressOrLightning => 'Zalijepi adresu ili @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ovaj novčanik šalje on-chain Bitcoin. Za Lightning plaćanje prebaci na novčanik za potrošnju.';

  @override
  String get sendSendingEllipsis => 'Slanje…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Sredstva odmah napuštaju novčanik';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Izrada nepotpisane transakcije…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Nije moguće pripremiti transakciju';

  @override
  String get sendUnknownError => 'Nepoznata greška';

  @override
  String get sendSendFailed => 'Slanje nije uspjelo';

  @override
  String get sendReadyToSend => 'Spremno za slanje';

  @override
  String get sendSteps => 'Koraci';

  @override
  String get sendProgress => 'Napredak';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Ne zatvaraj aplikaciju dok se ovo ne završi.';

  @override
  String get activityTracked => 'Praćeno';

  @override
  String get activitySignerDevices => 'Uređaji za potpisivanje';

  @override
  String get activityNoAccountsMatchAction =>
      'Nijedan račun ne odgovara ovoj radnji.';

  @override
  String get activityUtxos => 'Kovanice';

  @override
  String get activityBitcoinWaiting => 'Bitcoin na čekanju';

  @override
  String get activityTapToAddToWallet => 'Dodirni za dodavanje u novčanik';

  @override
  String get activityDepositWaiting => 'Uplata na čekanju';

  @override
  String get activityTapToAddToBalance => 'Dodirni da je dodaš u saldo';

  @override
  String get activityAddingToBalance => 'Dodaje se u saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'Potvrđuje se · $current od 3';
  }

  @override
  String get depositStatusWaitingFee => 'Čeka nižu naknadu';

  @override
  String get depositStatusFailed => 'Još nije dodano';

  @override
  String get depositAutoAfterConfirmations =>
      'Dodaje se automatski, često u nekoliko minuta, a najkasnije nakon 3 potvrde. Od prve potvrde možda ga možeš preuzeti ranije, uz naknadu.';

  @override
  String get activityClaimNowAvailable => 'Može se preuzeti sada';

  @override
  String get depositReasonFeeHigh =>
      'Naknada za dodavanje trenutačno je neuobičajeno visoka. Dodat će se automatski čim padne, ili ga možeš preuzeti sada.';

  @override
  String get depositReasonFailed =>
      'Još se nije moglo dodati. Pokušaj ponovno.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Preuzmi sada · naknada $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Naknada za preuzimanje sada';

  @override
  String get depositWaitForLowerFee => 'Pričekaj nižu naknadu';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount čeka da bude dodano u saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Potvrdi naknadu do $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Tvoj bitcoin nije moguće dodati';

  @override
  String get activityAddToWallet => 'Dodaj u novčanik';

  @override
  String get activityArriving => 'Stiže';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current od 3 potvrde';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current od 3 potvrde. Tvoj bitcoin je spreman za korištenje do treće, često i prije.';
  }

  @override
  String get activityFeeLimit => 'Limit naknade';

  @override
  String activityUpToAmount(String amount) {
    return 'Do $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Izračunava se pri dodavanju';

  @override
  String get activityBitcoinAdded => 'Bitcoin dodan u novčanik';

  @override
  String get activityBitcoinAddedPending =>
      'Može proći nekoliko minuta dok se ne prikaže u saldu.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Za dodavanje ovog bitcoina potrebna je mrežna naknada od $amount, što je iznad tvog limita. Povećaj limit pod Napredno i pokušaj ponovno.';
  }

  @override
  String get receiveMoreOptions => 'Više opcija';

  @override
  String get investingTrailingStop => 'Pomični stop';

  @override
  String get receiveCreateRequest => 'Izradi zahtjev';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Pošalji USDC na Polygonu. Pretvara se u bitcoin kad stigne.';

  @override
  String get receiveSendUsdcOnPolygon => 'Pošalji USDC na Polygonu.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Prihvaća se i premošteni USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Ostatak';

  @override
  String get activityNetworkFee => 'Mrežna naknada';

  @override
  String get activityOtherOutputs => 'Ostali';

  @override
  String get activityNeedsAttention => 'Treba pažnju';

  @override
  String get activityStatusCode => 'Statusni kod';

  @override
  String get activityNoLongerTracked => 'Više se ne prati';

  @override
  String get activityLegacyOrderNote =>
      'Kute više ne podržava ovog pružatelja, pa se ova narudžba ne ažurira. Podaci prikazuju zadnji status koji je Kute vidio.';

  @override
  String get activityTrackExchange => 'Prati ovu zamjenu';

  @override
  String get activityViewOnBlockchain => 'Prikaži na blockchainu';

  @override
  String get searchIdlePrompt => 'Pretraži transakcije, Predviđanja i Ulaganje';

  @override
  String get searchInvestingMarket => 'Tržište Ulaganja';

  @override
  String get searchCryptoMarkets => 'Kripto tržišta';

  @override
  String get activitySender => 'Pošiljatelj';

  @override
  String get depositAddFailed =>
      'Nije moguće dodati ovaj bitcoin u novčanik. Pokušaj ponovno.';

  @override
  String get receiveRequestFailed =>
      'Nije moguće izraditi zahtjev za plaćanje. Pokušaj ponovno.';

  @override
  String get receiveDepositAddressFailed =>
      'Nije moguće izraditi adresu za uplatu. Pokušaj ponovno.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Druge kovanice mogu stići samo u novčanik za potrošnju. Prebaci na njega i pokušaj ponovno.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Ova kovanica i mreža još nisu dostupne za uplate. Odaberi drugu.';

  @override
  String get activityStables => 'Stablecoini';

  @override
  String get activityBitcoinWallet => 'Bitcoin novčanik';

  @override
  String get activityNoBalancesYet => 'Još nema salda';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kovanica',
      few: '$count kovanice',
      one: '$count kovanica',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'linija uživo';

  @override
  String get activityToday => 'Danas';

  @override
  String get activityYesterday => 'Jučer';

  @override
  String activityRowBought(String name) {
    return 'Kupljeno · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Prodano · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Dobitak · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Gubitak · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Predviđanje · $name';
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
    return 'Smanjeno · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvidirano · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'u: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'iz: $name';
  }

  @override
  String get activityRowDeposit => 'Uplata';

  @override
  String get activityRowWithdraw => 'Isplata';

  @override
  String get activityNoTransactionsYet => 'Još nema transakcija';

  @override
  String get activityDollar => 'Dolar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Tx hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Čeka se uplata';

  @override
  String get activityDepositReceived => 'Uplata primljena';

  @override
  String get activityApproved => 'Odobreno';

  @override
  String get activityProcessingEllipsis => 'Obrada…';

  @override
  String get usdAccountTab => 'Dolari';

  @override
  String activityFromAmount(String amount) {
    return 'od $amount';
  }

  @override
  String get activityUnclaimed => 'Nepreuzeto';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Tvoj novčanik';

  @override
  String get activityReference => 'Referenca';

  @override
  String get activityDepositNetwork => 'Mreža uplate';

  @override
  String get activityReceiveNetwork => 'Mreža primanja';

  @override
  String get activityWithdrawalAddress => 'Adresa isplate';

  @override
  String get activityExchangeId => 'ID zamjene';

  @override
  String get activityInvoicePaidByCashApp => 'Račun plaćen putem Cash Appa';

  @override
  String get activityDeliveredTo => 'Isporučeno na';

  @override
  String get activityRefundAddress => 'Adresa za povrat';

  @override
  String get predictionsCryptoMarkets => 'Kripto tržišta';

  @override
  String get activitySettling => 'Namira u tijeku';

  @override
  String get activitySettled => 'Namireno';

  @override
  String activityAmountProfit(String amount) {
    return 'Dobit $amount';
  }

  @override
  String activityAmountLoss(String amount) {
    return 'Gubitak $amount';
  }

  @override
  String get activitySharesLowercase => 'udjela';

  @override
  String get activityTrade => 'Transakcija';

  @override
  String get activityOutcome => 'Ishod';

  @override
  String get activityBacked => 'Podržano';

  @override
  String get activityProfit => 'Dobit';

  @override
  String get activityLoss => 'Gubitak';

  @override
  String get activityValueThen => 'Vrijednost tada';

  @override
  String get activityChangeSince => 'Promjena od tada';

  @override
  String get activityNerdData => 'Tehnički podaci';

  @override
  String activityInputIndex(String index) {
    return 'Ulaz #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Izlaz #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain uplata';

  @override
  String get predictOrderBookUnavailable => 'Knjiga naloga nije dostupna';

  @override
  String predictTradeYes(String price) {
    return 'Da $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Ne $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Vijesti';

  @override
  String get predictEndDate => 'Datum završetka';

  @override
  String get predictTbd => 'Nije određeno';

  @override
  String get predictPayoutPerShare => '1,00 \$ / udio';

  @override
  String get predictJustNow => 'upravo sada';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'prije $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'prije $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'prije $days d';
  }

  @override
  String get predictNoCommentsYet => 'Još nema komentara';

  @override
  String get predictAnonymousUser => 'Anonimno';

  @override
  String get betPlacedJustNow => 'postavljeno upravo sada';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'postavljeno prije $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'postavljeno prije $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'postavljeno prije $days d';
  }

  @override
  String get polyChartBought => 'Kupljeno';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change u zadnjih $span';
  }

  @override
  String get betTbd => 'Nije određeno';

  @override
  String get betClosed => 'Zatvoreno';

  @override
  String get betNow => 'Sada';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Novčanik za Predviđanja još nije spreman. Pokušaj ponovno za trenutak.';

  @override
  String get homeNavPredictionsBalance => 'Saldo Predviđanja';

  @override
  String get homeNavMasterFingerprint => 'Glavni otisak';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Zalijepi otisak hardverskog novčanika od 8 znakova. Pronaći ćeš ga u postavkama uređaja ili izborniku identiteta.';

  @override
  String get homeNavDerivationPath => 'Putanja derivacije';

  @override
  String get homeNavEnter8HexCharacters => 'Unesi 8 heksadecimalnih znakova';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Mora imati točno 8 heksadecimalnih znakova (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankovni račun';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Predviđanja ovdje nisu dostupna';

  @override
  String get hwScanningForDevices => 'Traženje uređaja...';

  @override
  String get hwNoDevicesFound => 'Nije pronađen nijedan uređaj';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pronađeno $count uređaja',
      few: 'Pronađena $count uređaja',
      one: 'Pronađen $count uređaj',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Traženje $brand uređaja...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Nije pronađen nijedan $brand uređaj';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Provjeri je li Jade uključen i je li Bluetooth omogućen.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Provjeri je li Ledger otključan i je li Bluetooth omogućen.';

  @override
  String get hwJadeDevice => 'Jade uređaj';

  @override
  String get hwLedgerDevice => 'Ledger uređaj';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animirano';

  @override
  String get qrModeStatic => 'Statično';

  @override
  String get qrSingleCode => 'Jedan QR kod';

  @override
  String qrDensityBytes(int bytes) {
    return 'Gustoća: $bytes bajtova';
  }

  @override
  String qrFrameCount(int count) {
    return 'QR kodova: $count';
  }

  @override
  String get milestones => 'Prekretnice';

  @override
  String get milestoneFirstSatTitle => 'Tvoj prvi sat';

  @override
  String get milestoneFirstSatSubtitle => 'Primio si svoj prvi bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Tvoj saldo premašio je 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Tvoj saldo premašio je 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Prvo Lightning plaćanje';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Prvi put si platio putem Lightninga.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Prva uplata u štednju';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Napravio si prvu uplatu u štednju.';

  @override
  String get milestoneFirstPredictionTitle => 'Prvo predviđanje';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Napravio si prvo predviđanje.';

  @override
  String get milestoneFirstWinTitle => 'Prvo dobitno predviđanje';

  @override
  String get milestoneFirstWinSubtitle =>
      'Tvoje prvo predviđanje donijelo je isplatu.';

  @override
  String get accountYourCode => 'Tvoj kod';

  @override
  String get revealYourRecoveryPhrase => 'Otkrij frazu za oporavak';

  @override
  String get recoveryPhraseTitle => 'Fraza za oporavak';

  @override
  String get writeTheseDown => 'Zapiši ove riječi';

  @override
  String wordsInOrderWarning(int count) {
    return '$count riječi redom. Tko ih ima, upravlja tvojim novčanikom.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Zapisao sam frazu za oporavak.';

  @override
  String get selectWallet => 'Odaberi novčanik';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Nije moguće učitati frazu za oporavak.';

  @override
  String get settingsSupportAndFeedback => 'Podrška i povratne informacije';

  @override
  String get settingsRateTheApp => 'Ocijeni aplikaciju';

  @override
  String get settingsLeaveAReview => 'Ostavi recenziju';

  @override
  String get getHelpFromKuteTeam => 'Zatraži pomoć od Kute tima';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Otključaj s Face ID ili Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Dijeli analitiku korištenja';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Pomozi poboljšati Kute podacima o tome kako koristiš aplikaciju';

  @override
  String get settingsPickLightOrDarkBelow => 'Ispod odaberi svijetlo ili tamno';

  @override
  String get settingsReferralProgram => 'Program preporuka';

  @override
  String get hubReferrals => 'Preporuke';

  @override
  String get hubReferralsSubtitle => 'Pozovi prijatelje';

  @override
  String get hubSupportSubtitle => 'Zatraži pomoć';

  @override
  String get hubSettingsSubtitle => 'Sigurnost i više';

  @override
  String get settingsEarnAShareOfFees =>
      'Zaradi dio onoga što Kute zaradi od tvojih prijatelja';

  @override
  String get settingsExportTransactions => 'Izvezi transakcije';

  @override
  String get settingsGeneratingReport => 'Izrada izvješća';

  @override
  String get settingsDone => 'Gotovo';

  @override
  String get autoLock => 'Automatsko zaključavanje';

  @override
  String get autoLockImmediately => 'Odmah';

  @override
  String get autoLockAfterOneMinute => 'Nakon 1 minute';

  @override
  String get autoLockAfterFiveMinutes => 'Nakon 5 minuta';

  @override
  String get changePinEnterCurrent => 'Unesi trenutni PIN';

  @override
  String get changePinCreateNew => 'Izradi PIN od 6 znamenki';

  @override
  String get changePinConfirmNew => 'Potvrdi PIN od 6 znamenki';

  @override
  String get settingsCustomElectrumNode => 'Vlastiti Bitcoin poslužitelj';

  @override
  String get maximumClaimFee => 'Maksimalna naknada za preuzimanje';

  @override
  String get maximumClaimFeeExplanation =>
      'Postavi najviše koliko ovo preuzimanje smije koštati, u sats. Ovo je limit naknade, a ne brzina potvrde. Ako je potrebna naknada viša, preuzimanje će se zaustaviti.';

  @override
  String get depositActionWalletChanged =>
      'Novčanik se promijenio. Ponovno otvori uplatu za nastavak.';

  @override
  String get depositActionBusy => 'Za ovu uplatu već je u tijeku jedna radnja.';

  @override
  String get depositActionWalletUnavailable =>
      'Novčanik nije spreman. Otključaj aplikaciju, pričekaj trenutak i pokušaj ponovno.';

  @override
  String get depositActionInvalidDeposit =>
      'Ovu uplatu nije moguće pročitati. Osvježi i pokušaj ponovno.';

  @override
  String get depositActionImmature => 'Ova uplata još čeka potvrde.';

  @override
  String get depositActionRefundInProgress =>
      'Za ovu uplatu već je u tijeku povrat.';

  @override
  String get depositActionInvalidFee =>
      'Maksimalna naknada za preuzimanje mora biti veća od nule i manja od uplate.';

  @override
  String get depositAlreadyReceived =>
      'Ova uplata je već primljena. Ažuriranje salda.';

  @override
  String get depositNoLongerPending =>
      'Ova uplata više nije na čekanju. Osvježavanje statusa.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Predloženo prema zadnjoj ponudi od $sats sats, uz malu rezervu.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Zadnja ponuda za preuzimanje bila je $sats sats, što bi potrošilo cijelu uplatu. Možeš pričekati niže naknade ili zatražiti povrat.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Tvoje preuzimanje je možda poslano. Provjera statusa uplate.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin poslan';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Za $recipient';
  }

  @override
  String get confirmationWalletBackedUp =>
      'Sigurnosna kopija novčanika napravljena';

  @override
  String get confirmationPinUpdated => 'PIN ažuriran';

  @override
  String get confirmationWalletRecovered => 'Novčanik oporavljen';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Poslano u $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Premješteno u $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Zamijenjeno za $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Nalog izvršen';

  @override
  String get confirmationWinningsClaimed => 'Dobitak preuzet';

  @override
  String get guardQuoteRejected =>
      'Nismo mogli provjeriti ovaj prijenos, pa ništa nije poslano. Pokušaj ponovno.';

  @override
  String get guardAmountTooSmall =>
      'Ovaj prijenos izgubio bi previše na naknadama, pa ništa nije poslano. Pokušaj s većim iznosom.';

  @override
  String get guardQuoteExpired =>
      'Ova cijena je istekla. Provjeri ažurirani iznos i ponovno potvrdi.';

  @override
  String get guardDepositTermsRejected =>
      'Uplate u Ulaganje trenutačno nisu dostupne. Ništa nije poslano.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Ovu adresu za isplatu nije moguće provjeriti, pa ništa nije isplaćeno.';

  @override
  String get investingAccountNotReady =>
      'Tvoj račun za Ulaganje još nije spreman. Jednom otvori Ulaganje pa pokušaj ponovno.';

  @override
  String get invalidRecipientNothingSent =>
      'Nevažeća adresa primatelja. Ništa nije poslano.';

  @override
  String get walletSessionUnavailable =>
      'Trenutačno ne možemo provjeriti tvoj novčanik, pa ništa nije poslano. Pokušaj ponovno za trenutak.';

  @override
  String get ledgerErrorLocked =>
      'Tvoj Ledger je zaključan. Otključaj ga i pokušaj ponovno.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Otvori aplikaciju $app na Ledgeru i pokušaj ponovno.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Instaliraj aplikaciju $app na Ledger putem Ledger Livea.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Ažuriraj aplikaciju $app na Ledgeru putem Ledger Livea.';
  }

  @override
  String get ledgerErrorRejected =>
      'Odbio si zahtjev na Ledgeru. Ništa nije poslano.';

  @override
  String get ledgerErrorDataRejected =>
      'Tvoj Ledger je odbio ove podatke. Provjeri vrstu adrese novčanika ili postavke aplikacije na Ledgeru.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Ovaj zahtjev je prevelik za tvoj Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Tvoj Ledger se odspojio prije odobrenja. Ništa nije poslano.';

  @override
  String get ledgerErrorWrongDevice => 'Ovaj Ledger ne odgovara ovom računu.';

  @override
  String get ledgerErrorWrongSigner =>
      'Potpis s tvog Ledgera ne odgovara ovom računu. Ništa nije poslano.';

  @override
  String get ledgerErrorTimeout =>
      'Tvoj Ledger nije odgovorio na vrijeme. Pokušaj ponovno.';

  @override
  String get ledgerErrorBusy =>
      'Tvoj Ledger još obrađuje drugi zahtjev. Najprije ga završi.';

  @override
  String get ledgerErrorPermission =>
      'U Postavkama dopusti Kuteu pristup Bluetoothu za povezivanje Ledgera.';

  @override
  String get ledgerErrorUnknown =>
      'Nešto nije u redu s tvojim Ledgerom. Pokušaj ponovno.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Nešto nije u redu s tvojim Ledgerom (kod $code). Pokušaj ponovno.';
  }

  @override
  String get ledgerTransportLabel => 'Poveži putem';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Provjeri je li Ledger otključan i povezan USB kabelom.';

  @override
  String get ledgerVenueIconsLabel => 'Radi s Hyperliquidom i Polymarketom';

  @override
  String get ledgerConnectTitle => 'Poveži Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Ulaganje';

  @override
  String get ledgerTabInvestingSemantics => 'Ulaganje, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Predviđanja';

  @override
  String get ledgerTabPredictionsSemantics => 'Predviđanja, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Koristi ovaj Ledger za ulaganje';

  @override
  String get ledgerPartialLoad => 'Neki saldi nisu se mogli učitati';

  @override
  String get ledgerRetry => 'Pokušaj ponovno';

  @override
  String get ledgerBalanceUnavailable => 'Nije dostupno';

  @override
  String get ledgerInvestCta => 'Poveži Ledger za ulaganje';

  @override
  String get ledgerSetupTurnOnCta => 'Uključi ulaganje';

  @override
  String get ledgerSetupTurnedOnTitle => 'Ulaganje uključeno';

  @override
  String get ledgerSetupBodyPlain =>
      'Tvoj Ledger može držati i račune za Ulaganje i Predviđanja. Potvrdi jednom na uređaju. Nakon toga svako ulaganje i predviđanje treba tvoje odobrenje na njemu.';

  @override
  String get ledgerSetupStepCheck => 'Provjeri ovaj Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Potvrdi na Ledgeru';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Potvrdi jednom na Ledgeru da ovdje vidiš Ulaganje i Predviđanja. Svaka radnja i dalje treba tvoje odobrenje na uređaju.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Najprije uključi ulaganje za ovaj Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Premjesti novac između gotovine i salda za ulaganje.';

  @override
  String get ledgerTransferToInvesting => 'U saldo za ulaganje';

  @override
  String get ledgerTransferToCash => 'U gotovinu';

  @override
  String get ledgerHlCash => 'Gotovina';

  @override
  String get ledgerHlInvestingBalance => 'Saldo za ulaganje';

  @override
  String get ledgerActivityMergedShares => 'Spojeni udjeli';

  @override
  String get ledgerActivitySplitShares => 'Podijeljeni udjeli';

  @override
  String get ledgerFeeFree => 'Besplatno';

  @override
  String get ledgerFeeRelayerNote =>
      'Kuteov relayer plaća mrežnu naknadu na Polygonu. Ništa se ne uzima od ovog iznosa.';

  @override
  String get ledgerHowThisWorks => 'Kako ovo funkcionira';

  @override
  String get ledgerFundIntroLine =>
      'Na Ledgeru odobravaš dvaput. Sredstva su spremna nakon potvrde mreže, obično unutar sat vremena.';

  @override
  String get ledgerPmFundIntroLine =>
      'Na Ledgeru odobravaš sada dvaput, a još jednom kad bitcoin stigne.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Na Ledgeru potvrđuješ adresu primanja i isplatu. Bitcoin stiže nakon potvrde mreže.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Na Ledgeru potvrdi svoju Bitcoin adresu za primanje i isplatu. Za premještanje novca iz salda za ulaganje možda će trebati još jedna potvrda.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin stiže na tvoj Ledger nakon potvrde mreže.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Novac stiže kao gotovina na tvoj račun za Ulaganje. Premještanje u saldo za ulaganje zaseban je korak.';

  @override
  String get ledgerArrivesAfterNetwork => 'Stiže nakon potvrde mreže.';

  @override
  String get ledgerSubmitPendingPlain => 'Poslano. Još potvrđujemo.';

  @override
  String get ledgerFundReviewProvider => 'Pružatelj';

  @override
  String get ledgerPmFundGasTitlePlain => 'Mrežne naknade su pokrivene';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute plaća mrežnu naknadu za ovaj korak. Naknada za pretvorbu prikazana je u ponudi prije odobrenja.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute plaća mrežnu naknadu za ovaj korak.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin stiže nakon potvrde mreže. To može potrajati do sat vremena.';

  @override
  String get ledgerWithdrawSentPlain => 'Poslano. Stiže nakon potvrde mreže.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger kod $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Napredno';

  @override
  String get ledgerActivityEmpty => 'Još nema aktivnosti';

  @override
  String get ledgerSetupStepSave => 'Spremi račun';

  @override
  String get ledgerSetupCompareAddress =>
      'Usporedi ovu adresu s onom na zaslonu Ledgera. Odobri na uređaju samo ako se podudaraju.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin provjere prije i poslije potvrđuju da isti Ledger i ista lozinka drže oba računa.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Pozicije';

  @override
  String get ledgerInvestingEmpty => 'Još nema ulaganja';

  @override
  String get ledgerSideBuy => 'Kupnja';

  @override
  String get ledgerSideSell => 'Prodaja';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size po $price';
  }

  @override
  String get ledgerClaimCta => 'Poveži Ledger za preuzimanje';

  @override
  String get ledgerSellCta => 'Poveži Ledger za prodaju';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Ovaj račun za Predviđanja još nije podržan u Kuteu. Ovdje ga možeš vidjeti, ali ne i koristiti.';

  @override
  String get ledgerPmClaimable => 'Spremno za preuzimanje';

  @override
  String get polyAwaitingResult => 'Završeno · Rezultat za nekoliko minuta';

  @override
  String get polyAwaitingWon => 'Dobio si';

  @override
  String get polyAwaitingLost => 'Završeno · Izgubljeno';

  @override
  String get polyAwaitingResultSoon => 'Završeno · Čeka se rezultat';

  @override
  String get polyAwaitingWonSoon => 'Dobio si';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Završeno · Rezultat za otprilike $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Završeno · Rezultat za otprilike $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Završeno · Rezultat za manje od minute';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Dobio si · Spremno za preuzimanje za otprilike $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Dobio si · Spremno za preuzimanje za otprilike $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Dobio si · Spremno za preuzimanje za manje od minute';

  @override
  String get ledgerSetupTitle => 'Ulaži s Ledgerom';

  @override
  String get ledgerSetupTryAgainCta => 'Pokušaj ponovno';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Zadrži samo Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Povezivanje s Ledgerom';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Otvori Bitcoin aplikaciju na Ledgeru';

  @override
  String get ledgerSetupStepCheckingAccount => 'Provjera računa';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Otvori Ethereum aplikaciju na Ledgeru';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Provjeri adresu na Ledgeru i odobri';

  @override
  String get ledgerSetupStepSaving => 'Spremanje';

  @override
  String get ledgerAppAuthReason =>
      'Potvrdi da si to ti za odobrenje s Ledgerom';

  @override
  String get ledgerApprovalConnectTitle => 'Poveži Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Odaberi kako se Ledger povezuje s ovim telefonom.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Traženje Ledgera';

  @override
  String get ledgerApprovalScanningBody =>
      'Uključi Ledger, otključaj ga i drži blizu telefona.';

  @override
  String get ledgerApprovalNoDevices => 'Ledger još nije pronađen';

  @override
  String get ledgerApprovalScanAgain => 'Traži ponovno';

  @override
  String get ledgerApprovalConnectingTitle => 'Povezivanje';

  @override
  String get ledgerApprovalConnectingBody =>
      'Drži Ledger otključan i u blizini.';

  @override
  String get ledgerUnlockStep => 'Otključaj Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Unesi PIN na Ledgeru, a zatim dodirni Pokušaj ponovno.';

  @override
  String get ledgerOpenAppStep => 'Otvori Ethereum aplikaciju na Ledgeru';

  @override
  String get ledgerOpenAppStepBody =>
      'Potvrdi na Ledgeru ako zatraži otvaranje aplikacije.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Otvori Ethereum aplikaciju na Ledgeru, a zatim dodirni Pokušaj ponovno.';

  @override
  String get ledgerInstallAppStep =>
      'Instaliraj Ethereum aplikaciju na Ledger putem Ledger Livea';

  @override
  String get ledgerUpdateAppStep =>
      'Ažuriraj Ethereum aplikaciju na Ledgeru putem Ledger Livea';

  @override
  String get ledgerAppStoreRetryBody => 'Kad završi, dodirni Pokušaj ponovno.';

  @override
  String get ledgerCheckingAccountStep => 'Provjera računa';

  @override
  String get ledgerCheckingAccountBody =>
      'Provjeravamo odgovara li ovaj Ledger ovom računu.';

  @override
  String get ledgerReviewTitle => 'Pregled';

  @override
  String get ledgerReviewBody =>
      'Provjeri podatke. Ništa se ne događa dok ne odobriš na Ledgeru.';

  @override
  String get ledgerReadableNote =>
      'Tvoj Ledger prikazuje ove podatke. Provjeri podudaraju li se prije odobrenja.';

  @override
  String get ledgerOpaqueNote =>
      'Tvoj Ledger prikazuje kod, a ne podatke. Prije odobrenja provjeri podatke ovdje.';

  @override
  String get ledgerApproveStep => 'Odobri na Ledgeru';

  @override
  String get ledgerApproveStepBody =>
      'Provjeri zahtjev na Ledgeru i ondje ga odobri.';

  @override
  String get ledgerSubmittingStep => 'Slanje';

  @override
  String get ledgerSubmittingBody =>
      'Tvoj Ledger je odobrio. Sada šaljemo zahtjev.';

  @override
  String get ledgerPendingStatus => 'Poslano. Čeka se potvrda.';

  @override
  String get ledgerPendingBody =>
      'Ovo možeš zatvoriti. Nastavljamo provjeravati i nikad ne šaljemo dvaput.';

  @override
  String get ledgerCheckStatus => 'Provjeri status';

  @override
  String get ledgerApprovalFailedTitle => 'Nije dovršeno';

  @override
  String get ledgerApproveAgain => 'Odobri ponovno';

  @override
  String get ledgerApprovalClose => 'Zatvori';

  @override
  String get ledgerRejectedAfterSignature =>
      'Odbio si zahtjev na Ledgeru. Provjeri aktivnost prije novog pokušaja.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Tvoj Ledger se odspojio nakon odobrenja. Provjeri aktivnost prije novog pokušaja.';

  @override
  String get ledgerErrorCheckActivity =>
      'Nešto je pošlo po zlu nakon odobrenja na Ledgeru. Provjeri aktivnost prije novog pokušaja.';

  @override
  String get ledgerErrorAppAuthDeclined => 'Potvrdi da si to ti za nastavak.';

  @override
  String get ledgerErrorActionBlocked =>
      'Ova radnja još nije dostupna za Ledger račune.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Ulaganje je ograničeno u regiji u kojoj se čini da je tvoja internetska veza. Ako nisi ondje, provjeri VPN postavke.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Ulaganje privremeno nije dostupno. Pokušaj ponovno kasnije.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Ovaj račun za predviđanja još nije podržan u Kuteu.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Podaci su se promijenili. Ponovno pregledaj prije odobrenja.';

  @override
  String get ledgerErrorNonceRejected =>
      'Zahtjev je istekao prije prihvaćanja. Odobri ponovno za novi pokušaj.';

  @override
  String get ledgerErrorVenueRejected =>
      'Zahtjev nije prihvaćen. Na tvom računu ništa se nije promijenilo.';

  @override
  String get ledgerPriceUnavailable => 'Cijena nije dostupna';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Dostupno: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Radnja';

  @override
  String get ledgerSummaryAmount => 'Iznos';

  @override
  String get ledgerSummaryMarket => 'Tržište';

  @override
  String get ledgerSummaryOutcome => 'Ishod';

  @override
  String get ledgerSummaryShares => 'Udjeli';

  @override
  String get ledgerSummaryMinProceeds => 'Primaš najmanje';

  @override
  String get ledgerSummaryDestination => 'Odredište';

  @override
  String get ledgerSummaryFrom => 'Od';

  @override
  String get ledgerSummaryTo => 'Za';

  @override
  String get ledgerSummarySide => 'Strana';

  @override
  String get ledgerSummarySize => 'Veličina';

  @override
  String get ledgerSummaryLeverage => 'Poluga';

  @override
  String get ledgerSummaryPriceType => 'Cijena';

  @override
  String get ledgerSummaryLimitPrice => 'Najlošija cijena';

  @override
  String get ledgerSummaryFeeRate => 'Stopa naknade';

  @override
  String get ledgerSummaryBuilder => 'Primatelj naknade';

  @override
  String get ledgerSellSlippageNote =>
      'Prodaje odmah po najboljoj dostupnoj cijeni, najviše 5% ispod trenutne ponude za kupnju.';

  @override
  String get ledgerSellTooSmall => 'Ovaj iznos je premalen za prodaju.';

  @override
  String get ledgerSold => 'Prodano';

  @override
  String get ledgerClaimTitle => 'Preuzmi dobitak';

  @override
  String get ledgerClaimSubtitle => 'Svako preuzimanje odobrava se na Ledgeru.';

  @override
  String get ledgerClaimOneAtATime =>
      'Preuzimanja se odobravaju jedno po jedno tržište.';

  @override
  String get ledgerClaimNotReady =>
      'Ovaj rezultat još nije konačan. Pokušaj ponovno kasnije.';

  @override
  String get ledgerClaimRowSubmitted => 'Poslano';

  @override
  String get ledgerClaimRowPending => 'Na čekanju';

  @override
  String get ledgerClaimSubmitted =>
      'Preuzimanje poslano. Sredstva stižu nakon potvrde mreže.';

  @override
  String get ledgerWithdrawTitle => 'Isplati u Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Šalje gotovinu iz predviđanja na tvoj Ledger Bitcoin račun.';

  @override
  String get ledgerWithdrawDestination => 'Tvoj Ledger Bitcoin račun';

  @override
  String get ledgerWithdrawCta => 'Poveži Ledger za isplatu';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Najprije omogući isplatu ovih sredstava. To je zasebno odobrenje na Ledgeru.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Omogući isplatu sredstava';

  @override
  String get ledgerWithdrawNotEnough =>
      'Na ovom računu nema dovoljno gotovine za ovaj iznos.';

  @override
  String get ledgerUnwrapSummary => 'Omogući isplatu sredstava';

  @override
  String get ledgerUnwrapDone => 'Sredstva su spremna za isplatu';

  @override
  String get ledgerTransferTitle => 'Premjesti sredstva';

  @override
  String get ledgerMoveCta => 'Poveži Ledger za premještanje';

  @override
  String get ledgerTransferDone => 'Sredstva premještena';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Ulaganje s Ledgerom još nije dostupno. Tvoj Ledger prikazao bi kod umjesto podataka, pa je ovo zasad isključeno.';

  @override
  String get depositToTrade => 'Uplati za ulaganje';

  @override
  String get depositToPredict => 'Uplati za predviđanja';

  @override
  String slipDepositIncoming(String amount) {
    return 'Uplata stiže · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Tvoj novac je na putu. Gumb će se otključati kad stigne.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tvoj drugi nalog još se postavlja. Ovaj možeš postaviti kad on bude gotov.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tvoje drugo predviđanje još se postavlja. Ovo možeš postaviti kad ono bude gotovo.';

  @override
  String get slipDepositAddMore => 'Dodaj još';

  @override
  String get slipDepositFailedNote =>
      'Tvoja uplata nije prošla. Možeš uplatiti ponovno.';

  @override
  String get ledgerOrderStepsNote =>
      'Tvoj Ledger može tražiti do tri odobrenja: jednokratno odobrenje naknade, polugu i nalog.';

  @override
  String get ledgerOrderMarketPrice => 'Tržišna';

  @override
  String get ledgerOrderTooSmall =>
      'Ovaj iznos je ispod minimalne veličine naloga.';

  @override
  String get ledgerOrderFilled => 'Izvršeno';

  @override
  String get ledgerOrderPlaced => 'Nalog postavljen';

  @override
  String get ledgerOrderCancelled => 'Nalog otkazan';

  @override
  String get ledgerCancelOrderSummary => 'Otkaži nalog';

  @override
  String get ledgerCancelOrderCta => 'Poveži Ledger za otkazivanje';

  @override
  String get ledgerVerifyAddressTitle => 'Provjeri adresu na Ledgeru';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Tvoj bitcoin ide na ovu adresu na $name. Odobri na Ledgeru samo ako prikazuje istu adresu.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Adresa isporuke';

  @override
  String get ledgerVerifyAddressButton => 'Provjeri na Ledgeru';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Provjeri Ledger. Odobri samo ako se adresa podudara.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adresa na Ledgeru se ne podudara. Ništa nije kupljeno.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Ovaj Ledger račun ne može prikazati svoju adresu. Ništa nije kupljeno.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Potvrdi adresu na Ledgeru za kupnju putem Cash Appa.';

  @override
  String get routeUnavailableNothingSent =>
      'Ovaj prijenos trenutačno nije dostupan. Ništa nije poslano.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum za ovaj prijenos je $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maksimum za ovaj prijenos je $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ovaj iznos je ispod minimuma za ovaj prijenos.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ovaj iznos je iznad maksimuma za ovaj prijenos.';

  @override
  String get routeAmountLiquidity =>
      'Ovaj iznos je veći od onoga što ruta trenutačno može primiti. Pokušaj s manjim iznosom.';

  @override
  String get settlementExpiredNothingSent =>
      'Ova cijena je istekla prije slanja. Ništa nije napustilo tvoj račun.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cijena je istekla dok si odobravao na Ledgeru. Ništa nije poslano. Pregledaj novu cijenu i ponovno odobri.';

  @override
  String get settlementRegistering => 'Poslano. Registriramo tvoj prijenos.';

  @override
  String get settlementFundingUnknownBody =>
      'Nismo mogli potvrditi je li prijenos otišao. Provjeravamo i nećemo ga poslati ponovno.';

  @override
  String get withdrawalStillSettlingBody =>
      'Tvoja isplata je poslana i još se namiruje. Pratimo je i nećemo je poslati ponovno.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Ranija isplata još se namiruje, pa ništa novo nije poslano. Pokušaj ponovno kad završi.';

  @override
  String get settlementBlockedPending =>
      'Prethodni prijenos na ovoj ruti još se provjerava. Pokušaj ponovno kad se riješi.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cijena se promijenila prije slanja. Ništa nije napustilo tvoj račun. Ponovno potvrdi za nastavak.';

  @override
  String get ledgerFundInvestingTitle => 'Dodaj Bitcoin u Ulaganje';

  @override
  String get ledgerFundInvestingSubtitle => 'S tvog Ledgera';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger će tražiti potvrdu ovoliko puta: $count. Najprije adresu za povrat, zatim Bitcoin transakciju.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Sredstva se ne mogu koristiti dok Bitcoin mreža ne potvrdi transakciju. To može potrajati sat vremena ili dulje.';

  @override
  String get ledgerFundAmountLabel => 'Iznos za slanje';

  @override
  String get ledgerFundConnectCta => 'Poveži Ledger za ulaganje';

  @override
  String get ledgerFundApproveCta => 'Odobri na Ledgeru';

  @override
  String get ledgerFundStepConnect =>
      'Poveži Ledger i otvori Bitcoin aplikaciju';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Provjeri adresu za povrat na Ledgeru i odobri je';

  @override
  String get ledgerFundStepQuote => 'Dohvaćanje cijene';

  @override
  String get ledgerFundStepPrepare => 'Priprema transakcije';

  @override
  String get ledgerFundStepSign =>
      'Provjeri iznos i adresu na Ledgeru i odobri';

  @override
  String get ledgerFundStepBroadcast => 'Slanje na Bitcoin mrežu';

  @override
  String get ledgerFundReviewRefund => 'Adresa za povrat';

  @override
  String get ledgerFundReviewExpires => 'Cijena vrijedi još';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Prije odobrenja provjeri odgovaraju li adresa i iznos na Ledgeru ovom zaslonu.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin poslan';

  @override
  String get ledgerFundSentDetail => 'Čekaju se potvrde.';

  @override
  String get ledgerFundInvalidAmount => 'Unesi valjan iznos.';

  @override
  String get ledgerFundGenericError =>
      'Nešto je pošlo po zlu. Ništa nije poslano. Pokušaj ponovno.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nismo mogli dobiti cijenu. Ništa nije poslano. Pokušaj ponovno.';

  @override
  String get ledgerFundBuildFailed =>
      'Nismo mogli pripremiti ovu transakciju. Ništa nije poslano.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Potpisana transakcija ne odgovara onoj koju si pregledao. Ništa nije poslano.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adresa na Ledgeru ne odgovara ovom računu. Ništa nije poslano.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Ponovno uvezi ovaj Ledger prije premještanja sredstava s njim.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Ovaj prijenos trenutačno nije dostupan. Ništa nije poslano.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nismo mogli potvrditi je li ovo poslano. Provjeri Ledger račun prije novog pokušaja.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Isplati na Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Isplate na Ledger još nisu dostupne.';

  @override
  String get ledgerWithdrawAmountLabel => 'Iznos za isplatu';

  @override
  String get ledgerWithdrawBalanceUnavailable => 'Saldo se nije mogao učitati.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'To je više nego što imaš na raspolaganju.';

  @override
  String get ledgerWithdrawConnectCta => 'Poveži Ledger za isplatu';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Provjeri adresu primanja na Ledgeru i odobri je';

  @override
  String get ledgerWithdrawStepSend => 'Odobri prijenos na Ledgeru';

  @override
  String get ledgerWithdrawReviewSend => 'Isplaćuješ';

  @override
  String get ledgerWithdrawReviewReceive => 'Primaš otprilike';

  @override
  String get ledgerWithdrawReviewTo => 'Na tvoj Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Isplata poslana';

  @override
  String get ledgerPmFundExplainerTitle => 'Dodaj bitcoin u Predviđanja';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Prije početka, evo kako ovo funkcionira s Ledgerom.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odobrenja na Ledgeru',
      few: '$count odobrenja na Ledgeru',
      one: '$count odobrenje na Ledgeru',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Najprije odobravaš bitcoin transakciju. Kad stigne, odobravaš još jednom kako bi sredstva postala dostupna.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoinu trebaju potvrde';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Tvoj bitcoin stiže nakon što ga mreža potvrdi. To obično traje 10 do 60 minuta.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Sredstva se ne mogu odmah koristiti';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Dok ih ne učiniš dostupnima na Ledgeru, sredstva se ne mogu koristiti za predviđanja.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Izradi moj račun za predviđanja';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Ovaj Ledger još nema račun za predviđanja. Kute izrađuje račun povezan s tvojim Ledgerom. Nije potrebno odobrenje ni naknada.';

  @override
  String get ledgerPmDeployConfirmHint => 'Za nastavak označi okvir iznad.';

  @override
  String get ledgerPmExplainerContinue => 'Nastavi';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Isplati na Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Tvoja dostupna gotovina pretvara se u bitcoin i šalje na Ledger adresu koju potvrdiš na uređaju.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Isplate na Ledger još nisu dostupne.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Otvorena predviđanja ostaju';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Može se isplatiti samo dostupna gotovina. Da bi uključio predviđanje, najprije ga prodaj ili preuzmi.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Imaš $count otvorenih predviđanja. Ne mogu se isplatiti. Najprije ih prodaj ili preuzmi.',
      few:
          'Imaš $count otvorena predviđanja. Ne mogu se isplatiti. Najprije ih prodaj ili preuzmi.',
      one:
          'Imaš $count otvoreno predviđanje. Ne može se isplatiti. Najprije ga prodaj ili preuzmi.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odobrenja na Ledgeru',
      few: '$count odobrenja na Ledgeru',
      one: '$count odobrenje na Ledgeru',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Ako se dio gotovine koristi za predviđanja, najprije odobravaš njezino oslobađanje. Zatim odobravaš prijenos.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Tvoj Ledger prikazuje kod';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Stiže nakon potvrda';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin poslan';

  @override
  String get ledgerPmFundSentDetail => 'Čekaju se potvrde.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Pretvorba poslana';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Sredstva su dostupna nakon potvrde mreže.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Isplata poslana';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Stiže nakon potvrde Orchestre i mreže.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger sada traži da odobriš dvaput: adresu za povrat, zatim bitcoin transakciju. Kad bitcoin stigne, odobravaš još jednom kako bi sredstva postala dostupna.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Sredstva se ne mogu koristiti za predviđanja dok se bitcoin ne potvrdi i dok ih ne učiniš dostupnima.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Najprije se izrađuje tvoj račun za predviđanja. Nije potrebno odobrenje ni naknada.';

  @override
  String get ledgerPmFundConnectCta => 'Poveži Ledger za nastavak';

  @override
  String get ledgerPmFundStepPlan => 'Provjera računa za predviđanja';

  @override
  String get ledgerPmFundStepQuote =>
      'Provjeri adresu za povrat na Ledgeru i odobri je. Zatim dohvaćamo cijenu.';

  @override
  String get ledgerPmFundReviewAccount => 'Račun za predviđanja';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Kad bitcoin stigne, učini sredstva dostupnima u Predviđanjima još jednim odobrenjem na Ledgeru.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Ovaj račun za predviđanja ne može primiti sredstva s tvog Ledgera. Ništa nije poslano.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Najprije potvrdi izradu računa za predviđanja. Ništa nije poslano.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Tvoj račun za predviđanja još se izrađuje. Pokušaj ponovno za minutu. Ništa nije poslano.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Jedna adresa ne odgovara ovom Ledgeru. Ništa nije poslano.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nismo mogli pročitati tvoj račun za predviđanja. Ništa nije poslano. Pokušaj ponovno.';

  @override
  String get ledgerPmMakeAvailableCta => 'Učini sredstva dostupnima';

  @override
  String get ledgerPmMakeAvailableTitle => 'Učini sredstva dostupnima';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Koristi pristigla sredstva za predviđanja';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Neka sredstva su stigla, ali se još ne mogu koristiti za predviđanja.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Tvoj bitcoin stigao je na račun za predviđanja. Još jedan korak pretvara ga u gotovinu koju predviđanja koriste.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger traži jedno odobrenje. Prikazuje kod, a ne podatke, pa najprije ovdje provjeri iznos.';

  @override
  String get ledgerPmMakeAvailableAmountLabel =>
      'Iznos koji treba učiniti dostupnim';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nema pristiglih sredstava koja čekaju da postanu dostupna.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Još provjeravamo ovu pretvorbu. Ne trebaš je ponovno odobriti.';

  @override
  String get settlementOpenLedgerAccount => 'Otvori Ledger račun';

  @override
  String get routePausedBody =>
      'Ova radnja je zasad pauzirana. Tvoji saldi i prijenosi na čekanju nisu pogođeni.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID trenutačno nije dostupan. Za nastavak unesi Kute PIN.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Otisak prsta trenutačno nije dostupan. Za nastavak unesi Kute PIN.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID na ovom telefonu je promijenjen. Za nastavak unesi Kute PIN.';

  @override
  String get stepUpDetailsChanged =>
      'Iznos, cijena ili odredište promijenili su se nakon potvrde. Provjeri podatke i ponovno potvrdi.';

  @override
  String get stepUpReviewAgain => 'Ponovno pregledaj';

  @override
  String stepUpReasonSend(String amount) {
    return 'Potvrdi slanje $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Potvrdi predviđanje od $amount';
  }

  @override
  String get stepUpReasonSell => 'Potvrdi prodaju pozicije';

  @override
  String stepUpReasonOrder(String market) {
    return 'Potvrdi nalog za $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Potvrdi uplatu od $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Potvrdi isplatu od $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Prikaži frazu za oporavak';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Prebaci na $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Ukloni ovaj novčanik';

  @override
  String get stepUpReasonBiometrics => 'Promijeni biometrijsko otključavanje';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Ovaj novčanik nema sigurnosnu kopiju';

  @override
  String get removeWalletNotBackedUpBody =>
      'Ako ga ukloniš bez svojih 12 riječi, ne možeš ga vratiti.';

  @override
  String get removeWalletBackUpFirst => 'Najprije napravi kopiju';

  @override
  String get removeWalletAnyway => 'Ipak ukloni';

  @override
  String get pendingIntentExpired =>
      'Tvoj nalog u redu čekanja je istekao. Ponovno ga potvrdi za postavljanje.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Potvrdi $count naloga portfelja',
      few: 'Potvrdi $count naloga portfelja',
      one: 'Potvrdi $count nalog portfelja',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Tvoje odobrenje je isteklo. Ponovno postavi ovaj nalog.';

  @override
  String get stepUpApprovalExpired =>
      'Tvoje odobrenje je isteklo. Ponovno potvrdi za nastavak.';

  @override
  String get feeUiEstimatedFee => 'Procijenjena naknada';

  @override
  String get feeUiYouReceiveAtLeast => 'Primaš najmanje';

  @override
  String get feeUiShownBeforeYouConfirm => 'Prikazuje se prije potvrde';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Uključeno u iznos koji primaš';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Procjena. Točne naknade prikazuju se prije potvrde.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Uzima se od iznosa koji šalješ.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute naknada ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Uključuje tvoj prijateljski popust od $discount.';
  }

  @override
  String get feeUiUnavailable => 'Nije dostupno';

  @override
  String get feeUiEnterAnAmount => 'Unesi iznos';

  @override
  String get feeUiCalculating => 'Izračun…';

  @override
  String get feeUiUnavailableRetry => 'Nije dostupno · Pokušaj ponovno';

  @override
  String get feeUiTotalUnavailable => 'Ukupno nije dostupno';

  @override
  String get feeUiExchangeFeeEstimate => 'Procjena naknade mjenjačnice';

  @override
  String get feeUiKuteFee => 'Kute naknada';

  @override
  String get feeUiPolymarketFee => 'Polymarket naknada';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Procijenjeni prihod nakon naknada';

  @override
  String get feeUiConversionFeeEstimate => 'Procjena naknade za pretvorbu';

  @override
  String get feeUiBridgeWithdrawalFee => 'Naknada za isplatu preko mosta';

  @override
  String get feeUiNetworkFee => 'Mrežna naknada';

  @override
  String get feeUiBitcoinNetworkFee => 'Naknada Bitcoin mreže';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Prikazuje se na Ledgeru prije potpisivanja';

  @override
  String get feeUiCoveredByRelayer => 'Pokriva relayer';

  @override
  String get feeUiPaidFee => 'Plaćena naknada';

  @override
  String get feeUiFeeRebate => 'Povrat naknade';

  @override
  String get feeUiPaidTradingFee => 'Plaćena naknada za transakciju';

  @override
  String get feeUiNotReportedInActivity => 'Nije prikazano u aktivnosti';

  @override
  String get feeUiProviderQuote => 'Ponuda pružatelja';

  @override
  String get feeUiEntryHistoryUnavailable => 'Povijest ulaza nije dostupna';

  @override
  String get feeUiEntryCapitalUnavailable => 'Ulazni kapital nije dostupan';

  @override
  String get feeUiAvailableAfterSelling => 'Dostupno nakon prodaje';

  @override
  String get feeUiVsHoldingBitcoin => 'u odnosu na držanje Bitcoina';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Pozicija u odnosu na držanje Bitcoina';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Procjena · dnevne cijene Bitcoina · prije naknada';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Trenutna pozicija · dnevne ulazne cijene Bitcoina · prije naknada';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Bolje od držanja Bitcoina.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Lošije od držanja Bitcoina.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Uključeno u pretvorbu. Mogu se primijeniti i mrežne naknade i tečajna razlika.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Ako se izvrši kao taker. Maker naknade mogu biti niže.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Konačna naknada ovisi o cijeni izvršenja.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Na vrijednost izvršene transakcije. Konačne naknade mogu se razlikovati. Povrati se ne oduzimaju.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Naknada platforme ovisi o tržištu. Kute naknada prikazana je ispod.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Uključuje eventualnu Kute builder naknadu.';

  @override
  String get feeUiTransferFee => 'Naknada za prijenos';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma je ne navodi';

  @override
  String get coinLabelHint => 'Daj ovome naziv';

  @override
  String get coinBlockHeight => 'Visina bloka';

  @override
  String get coinsEmptyHint =>
      'Kovanice se ovdje prikazuju nakon sinkronizacije novčanika.';

  @override
  String get coinLabelsLocal =>
      'Oznake ostaju na ovom uređaju. Fraza za oporavak ih ne vraća.';

  @override
  String get coinLabelInheritedHint =>
      'Ostavi prazno za korištenje oznake transakcije.';

  @override
  String get coinLabelSaveFailed =>
      'Nije moguće spremiti oznaku. Pokušaj ponovno.';

  @override
  String get coinAddTransactionLabel => 'Označi transakciju';

  @override
  String get coinTransactionLabel => 'Oznaka transakcije';

  @override
  String get coinDetails => 'Detalji kovanice';

  @override
  String get coinAddLabel => 'Označi kovanicu';

  @override
  String get coinLabel => 'Oznaka kovanice';

  @override
  String get coinOutput => 'Izlaz';

  @override
  String get coinSelection => 'Odabir kovanica';

  @override
  String get coinSelectionAutomatic => 'Automatski';

  @override
  String get coinSelectionHelp =>
      'Odaberi kovanice za trošenje. Ostavi sve neodabrano za automatski odabir.';

  @override
  String get coinSelectionInsufficient =>
      'Odabrane kovanice moraju pokriti plaćanje i mrežnu naknadu.';

  @override
  String get feeUiAddFundsToContinue => 'Dodaj sredstva za nastavak';

  @override
  String get feeUiPriceUnavailable => 'Cijena nije dostupna';

  @override
  String get feeUiEstimateUnavailable => 'Procjena nije dostupna';

  @override
  String get feeUiVariesByMarket => 'Ovisi o tržištu';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Dostupno nakon postavljanja računa';

  @override
  String get feeUiChooseALargerAmount => 'Odaberi veći iznos';

  @override
  String get feeUiShownInCashApp => 'Prikazano u Cash Appu';

  @override
  String get feeUiInsufficientBalance => 'Nedovoljan saldo';

  @override
  String get feeUiUpdatingBalance => 'Ažuriranje salda';

  @override
  String get feeUiBalanceUnavailable => 'Saldo nije dostupan';

  @override
  String get walletImportedConfirmation => 'Novčanik uvezen';

  @override
  String get errorCopyGeneric => 'Nešto je pošlo po zlu. Pokušaj ponovno.';

  @override
  String get errorCopyOffline =>
      'Čini se da nisi na mreži. Provjeri vezu i pokušaj ponovno.';

  @override
  String get errorCopyTimeout => 'To je trajalo predugo. Pokušaj ponovno.';

  @override
  String get errorCopyLocked =>
      'Najprije otključaj Kute, a zatim pokušaj ponovno.';

  @override
  String get errorCopyBusy =>
      'Tvoj novčanik se još sinkronizira. Pokušaj ponovno za trenutak.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nema dovoljno sredstava za ovaj iznos i mrežnu naknadu.';

  @override
  String get errorCopyInvalidInput => 'Provjeri što si unio i pokušaj ponovno.';

  @override
  String get sendAmountUnitTitle => 'Iznos u';

  @override
  String get sendAmountUnitSubtitle =>
      'Odaberi jedinicu u kojoj želiš upisati iznos.';

  @override
  String get sendUnitSats => 'Bitcoin, u sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Američki dolar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brazilski real';

  @override
  String get currencyNameGbp => 'Britanska funta';

  @override
  String get currencyNameChf => 'Švicarski franak';

  @override
  String get chartToolTrendLine => 'Linija trenda';

  @override
  String get chartToolLevel => 'Vodoravna razina';

  @override
  String get chartToolRay => 'Zraka';

  @override
  String get chartToolRectangle => 'Pravokutnik';

  @override
  String get chartToolFibonacci => 'Fibonaccijev povrat';

  @override
  String get chartToolText => 'Tekstualna bilješka';

  @override
  String get chartToolHorizontalRay => 'Vodoravna zraka';

  @override
  String get chartToolVerticalLine => 'Okomita linija';

  @override
  String get chartToolExtendedLine => 'Produžena linija';

  @override
  String get chartToolParallelChannel => 'Paralelni kanal';

  @override
  String get chartToolLongPosition => 'Long pozicija';

  @override
  String get chartToolShortPosition => 'Short pozicija';

  @override
  String get chartToolPriceRange => 'Raspon cijene';

  @override
  String get chartToolDateRange => 'Raspon datuma';

  @override
  String get chartToolDateAndPriceRange => 'Raspon datuma i cijene';

  @override
  String get chartToolsButton => 'Alati';

  @override
  String get chartStyleTitle => 'Stil grafikona';

  @override
  String get hlAdvancedChart => 'Napredni grafikon';

  @override
  String get optionAdvancedChartSub => 'Crteži i indikatori';

  @override
  String get optionAboutMarketSub => 'Statistika i knjiga naloga';

  @override
  String get optionAddMarginSub => 'Dalje od likvidacije';

  @override
  String get optionPositionDetailsSub => 'Veličina, ulaz i financiranje';

  @override
  String optionEndsOn(String date) {
    return 'Završava $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Završeno $date';
  }

  @override
  String get optionHowItResolves => 'Kako se razrješava';

  @override
  String get optionViewMarketSub => 'Grafikon i izgledi';

  @override
  String get optionPredictionDetailsSub => 'Udjeli i plaćena cijena';

  @override
  String get optionProtectSellSub => 'Prodaj po svojoj cijeni';

  @override
  String get chartStyleCandles => 'Svijeće';

  @override
  String get chartStyleHollow => 'Šuplje svijeće';

  @override
  String get chartStyleBars => 'Stupci';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linija';

  @override
  String get chartStyleArea => 'Površina';

  @override
  String get chartStyleBaseline => 'Osnovna linija';

  @override
  String get chartToolGroupLines => 'Linije';

  @override
  String get chartToolGroupShapes => 'Oblici';

  @override
  String get chartToolGroupPositions => 'Pozicije';

  @override
  String get chartToolGroupMeasure => 'Mjerenje';

  @override
  String get chartToolGroupNotes => 'Bilješke';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Dodirni grafikon za postavljanje: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Povuci po grafikonu za crtanje: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Povuci hvatište za prilagodbu, povuci liniju za pomicanje.';

  @override
  String get chartHintPickTool =>
      'Odaberi alat ili dodirni crtež za uređivanje.';

  @override
  String get chartMoveOrderTitle => 'Pomakni nalog';

  @override
  String get chartMoveOrderCta => 'Pomakni nalog';

  @override
  String chartOrderMoved(String price) {
    return 'Nalog pomaknut na $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Nalog nije moguće pomaknuti. I dalje je gdje je bio.';

  @override
  String get chartUndo => 'Poništi';

  @override
  String get chartRedo => 'Ponovi';

  @override
  String get chartDelete => 'Izbriši crtež';

  @override
  String get chartMagnet => 'Prianjanje uz cijene svijeća';

  @override
  String get chartNoteHint => 'Dodaj bilješku ovom grafikonu';

  @override
  String get chartEditNote => 'Uredi bilješku';

  @override
  String get chartNeutralColor => 'Neutralna boja';

  @override
  String get chartUpColor => 'Zelena';

  @override
  String get chartDownColor => 'Crvena';

  @override
  String get chartHighlightColor => 'Jantarna';

  @override
  String get chartVolume => 'Volumen';

  @override
  String get chartLogScale => 'Logaritamska skala';

  @override
  String get chartVwapWindow => 'VWAP za prikazane svijeće';

  @override
  String get chartIndicators => 'Indikatori';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minuta';

  @override
  String get chartIntervalMinuteHint => 'Kretanja uživo';

  @override
  String get chartIntervalFiveMinutes => '5 minuta';

  @override
  String get chartIntervalFiveMinutesHint => 'Današnja kolebanja';

  @override
  String get chartIntervalFifteenMinutes => '15 minuta';

  @override
  String get chartIntervalFifteenMinutesHint => 'Zadnji dan';

  @override
  String get chartIntervalHour => '1 sat';

  @override
  String get chartIntervalHourHint => 'Zadnjih nekoliko dana';

  @override
  String get chartIntervalFourHours => '4 sata';

  @override
  String get chartIntervalFourHoursHint => 'Zadnjih par tjedana';

  @override
  String get chartIntervalDay => '1 dan';

  @override
  String get chartIntervalDayHint => 'Zadnji mjeseci';

  @override
  String get chartIntervalWeek => '1 tjedan';

  @override
  String get chartIntervalWeekHint => 'Dugoročno';

  @override
  String get chartSelectTool => 'Odaberi i uredi crteže';

  @override
  String get chartStopDrawing => 'Prestani crtati';

  @override
  String get chartRemoveAllTitle => 'Ukloni sve crteže';

  @override
  String get chartRemoveAllBody =>
      'Svi crteži na ovom grafikonu bit će uklonjeni. Poništi ih vraća dok je grafikon otvoren.';

  @override
  String get chartRemoveAllCta => 'Ukloni sve';

  @override
  String get portfolioPerformanceUnavailable => 'Uspješnost nije dostupna';

  @override
  String get portfolioStatRealized => 'Ostvarena dobit';

  @override
  String get portfolioStatAmountPredicted => 'Iznos u predviđanjima';

  @override
  String get portfolioStatCount => 'Predviđanja';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares udjela po $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Pregledaj predviđanje';

  @override
  String get ledgerBetMaxSpend => 'Najveći iznos';

  @override
  String get ledgerBetMinShares => 'Najmanje udjela prije naknada';

  @override
  String get ledgerBetWorstPrice => 'Najviša cijena';

  @override
  String get ledgerBetVerifyCash =>
      'Poveži Ledger za provjeru salda Predviđanja i otvorenih naloga.';

  @override
  String get ledgerBetCashUnavailable =>
      'Saldo Predviđanja i otvoreni nalozi nisu se mogli provjeriti. Pokušaj ponovno.';

  @override
  String get ledgerBetInsufficientCash =>
      'Ovo predviđanje premašuje tvoju dostupnu gotovinu. Najprije uplati ili učini pristigla sredstva dostupnima.';

  @override
  String get ledgerBetPending =>
      'Prethodno predviđanje još se potvrđuje. Provjeri njegov status prije postavljanja novog.';

  @override
  String get ledgerBetSubmitted => 'Predviđanje poslano';

  @override
  String get ledgerBetDetailsChanged =>
      'Podaci o tržištu ili računu su se promijenili. Ponovno pregledaj predviđanje.';

  @override
  String get ledgerBetUnavailable =>
      'Ovaj Ledger račun još ne može postavljati predviđanja.';

  @override
  String get ledgerBetCheckStatus => 'Provjeri status predviđanja';

  @override
  String get chartPriceDelayed => 'Cijena s odgodom';

  @override
  String get chartMaxLeverage => 'Maksimalna poluga';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Tvoje ulaganje';

  @override
  String get chartBoughtAt => 'Kupljeno po';

  @override
  String get chartSoldAt => 'Prodano po';

  @override
  String get chartManage => 'Upravljaj';

  @override
  String get chartPositionSize => 'Veličina pozicije';

  @override
  String get chartLeverage => 'Poluga';

  @override
  String get chartLiquidationPrice => 'Cijena likvidacije';

  @override
  String get chartYouHold => 'Imaš';

  @override
  String polyPosIfReaches(String side) {
    return 'Ako $side dosegne';
  }

  @override
  String get polyPosWorthNow => 'Vrijedi sada';

  @override
  String get polyPosWorthThen => 'Vrijedilo bi';

  @override
  String get polyPosNow => 'Sada';

  @override
  String polyPosIfWins(String side) {
    return 'Ako $side pobijedi';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Postavi prodaju na $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'od kupnje po $price';
  }

  @override
  String get polyPosDragHint => 'Povuci kazaljku da vidiš koliko bi vrijedilo';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent od $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tvoj prosjek $price';
  }

  @override
  String get chartNoData => 'Nema podataka za grafikon';

  @override
  String get ledgerBetPrepared =>
      'Trošenje omogućeno. Za nastavak pregledaj predviđanje.';

  @override
  String get moveAddPredictions => 'Dodaj u Predviđanja';

  @override
  String get moveAddInvesting => 'Dodaj u Ulaganje';

  @override
  String get moveWithdrawPredictions => 'Isplati iz Predviđanja';

  @override
  String get moveWithdrawInvesting => 'Isplati iz Ulaganja';

  @override
  String get moveBuyBitcoin => 'Kupi bitcoin';

  @override
  String get dollarDeposit => 'Uplata u Dolare';

  @override
  String get dollarWithdrawal => 'Isplata dolara';

  @override
  String get moveSellBitcoin => 'Prodaj bitcoin';

  @override
  String get moveTransfer => 'Premjesti novac';

  @override
  String get moveVerb => 'Premjesti';

  @override
  String get moveToBitcoin => 'Premjesti u Bitcoin';

  @override
  String get moveAdd => 'Dodaj';

  @override
  String get moveWithdraw => 'Isplati';

  @override
  String get moveBuy => 'Kupi';

  @override
  String get moveSell => 'Prodaj';

  @override
  String get moveFailure =>
      'Premještanje nije dovršeno. Provjeri status prije novog pokušaja.';

  @override
  String get moveInvestingBalance => 'Tvoj saldo Ulaganja';

  @override
  String moveAmountArrived(String amount) {
    return '$amount stiglo je na tvoj račun za potrošnju';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount poslano u $name. Čeka se potvrda.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcija',
      few: '$count transakcije',
      one: '$count transakcija',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Dopusti trošenje za predviđanja';

  @override
  String get ledgerSummaryContracts => 'Dopušteni ugovori';

  @override
  String get ledgerPmEnableShareTrading =>
      'Dopusti prodaju i preuzimanje dobitaka';

  @override
  String get feeBitcoinNetwork => 'Bitcoin mreža';

  @override
  String get feeLightningNetwork => 'Lightning plaćanje';

  @override
  String get feePredictions => 'Transakcije predviđanja';

  @override
  String get feeConversion => 'Pretvorba valute';

  @override
  String get feeApp => 'Naknada aplikacije';

  @override
  String get feeNoHistory => 'Nema naknada u ovom razdoblju';

  @override
  String get feeTotalPaid => 'Ukupne naknade';

  @override
  String feeShareOfTotal(String share) {
    return '$share% ukupnog';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcija',
      few: '$count transakcije',
      one: '$count transakcija',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Zadnjih $count min';
  }

  @override
  String get investingMinimumOrderUnknown => 'Ispod minimalne veličine naloga.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum je $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Svaki nalog mora iznositi najmanje $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount uzet će se iz tvog salda Ulaganja.';
  }

  @override
  String get investingThinMarket =>
      'Ovo tržište je trenutačno slabo likvidno. Možeš dobiti lošiju cijenu od prikazane.';

  @override
  String get investingFeeApprovalFailed =>
      'Odobrenje naknade nije dovršeno. Pokušaj ponovno.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Postavke naknada Ulaganja nisu se mogle provjeriti. Pokušaj ponovno.';

  @override
  String get investingViewOrders => 'Prikaži naloge';

  @override
  String get investingViewPositions => 'Prikaži pozicije';

  @override
  String get investingBought => 'Kupljeno';

  @override
  String get investingSold => 'Prodano';

  @override
  String get investingBalanceUpdating => 'Tvoj saldo će se uskoro ažurirati.';

  @override
  String get investingNoFillConfirmed => 'Izvršenje nije potvrđeno';

  @override
  String get investingPartiallyClosed => 'Djelomično zatvoreno';

  @override
  String get investingPositionClosed => 'Pozicija zatvorena';

  @override
  String get investingAmountClosed => 'Zatvoreni iznos';

  @override
  String get investingExitPrice => 'Izlazna cijena';

  @override
  String get investingProfitBeforeCosts =>
      'Dobit / gubitak (prije naknada i financiranja)';

  @override
  String get investingStillOpen => 'Još otvoreno';

  @override
  String get investingOrderAccepted => 'Nalog postavljen';

  @override
  String get investingCloseOrderAccepted => 'Nalog za zatvaranje postavljen';

  @override
  String get investingOrderPendingFill =>
      'Tvoj nalog je prihvaćen. Može se izvršavati postupno. Možeš ga pregledati ili otkazati u Ulaganju.';

  @override
  String get investingCurrentPrice => 'Trenutna cijena';

  @override
  String get investingInsufficientBalance =>
      'Nema dovoljno salda za ovu transakciju.';

  @override
  String get investingTradeRejected =>
      'Burza je odbila ovaj zahtjev. Pregledaj naloge prije novog pokušaja.';

  @override
  String get investingSubmissionUnknown =>
      'Burza nije potvrdila rezultat. Provjeri naloge i saldo prije novog pokušaja.';

  @override
  String get betConfirmingWithVenue => 'Potvrđuje se s Polymarketom…';

  @override
  String get investingConfirmingWithExchange => 'Potvrđuje se s burzom…';

  @override
  String get investingOrderNotPlaced =>
      'Ovaj nalog nije prošao. Ništa nije postavljeno.';

  @override
  String get investingApprovalExpired =>
      'Odobrenje je isteklo. Pregledaj transakciju i ponovno je odobri.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute u tvojoj regiji ograničava polugu na ${max}x.';
  }

  @override
  String get investingMarginMode => 'Način margine';

  @override
  String get investingCrossMargin => 'Zajednički saldo';

  @override
  String get investingIsolatedMargin => 'Zasebni saldo';

  @override
  String get investingReturnOnInvestment => 'Povrat ulaganja';

  @override
  String get investingCollateral => 'Kolateral';

  @override
  String get investingFundingPaid => 'Plaćeno financiranje';

  @override
  String get investingFundingReceived => 'Primljeno financiranje';

  @override
  String get investingDepositsUnavailable =>
      'Uplate u Ulaganje privremeno nisu dostupne';

  @override
  String get investingWithdrawalsUnavailable =>
      'Isplate iz Ulaganja privremeno nisu dostupne';

  @override
  String get betReceiptCost => 'Trošak';

  @override
  String get betReceiptPayout => 'Isplata ako dobiješ';

  @override
  String get betReceiptUpdating => 'Konačni iznosi se ažuriraju.';

  @override
  String get betViewPrediction => 'Prikaži predviđanje';

  @override
  String get betSaleProceeds => 'Prihod prije naknada';

  @override
  String get betSaleReturn => 'Procijenjena dobit / gubitak prije naknada';

  @override
  String get betAddFundsToPredict => 'Dodaj sredstva za predviđanje';

  @override
  String get betMarketNotReady =>
      'Ovo tržište još nije otvoreno. Pokušaj ponovno za trenutak.';

  @override
  String get betSaleNoBuyers =>
      'Trenutačno nitko ne kupuje ovaj ishod. Možeš pričekati ili zadržati udjele.';

  @override
  String get betSaleTooThin =>
      'Nema dovoljno kupaca po ovoj cijeni. Pokušaj s manjim iznosom ili pričekaj.';

  @override
  String get betSaleBalanceChanged =>
      'Tvoji dostupni udjeli su se promijenili. Osvježi poziciju i ponovno pregledaj.';

  @override
  String get betMarketEndedReview =>
      'Ovo tržište je završilo. Osvježi poziciju za prikaz dostupnih radnji.';

  @override
  String get betApprovalRefresh =>
      'Tvoje odobrenje nije se moglo provjeriti. Ponovno pregledaj radnju.';

  @override
  String get betActionNotCompleted =>
      'Ova radnja nije dovršena. Provjeri saldo i aktivnost prije novog pokušaja.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Kripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Dionice';

  @override
  String get investingCommodities => 'Robe';

  @override
  String get investingIndices => 'Indeksi';

  @override
  String get investingPrelaunch => 'Prije lansiranja';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Niska likvidnost';

  @override
  String get investingStats => 'Statistika';

  @override
  String investingAboutMarket(String name) {
    return 'O tržištu $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Držanje ovoga po trenutnoj stopi košta oko $amount dnevno.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Po trenutnoj stopi ova pozicija prima oko $amount dnevno, a to se može pretvoriti u trošak.';
  }

  @override
  String get investingCancelled => 'Nalog otkazan';

  @override
  String get investingAllCancelled => 'Nalozi otkazani';

  @override
  String get investingRecurringStopped => 'Nalog zaustavljen';

  @override
  String get investingCancelUnconfirmed =>
      'Otkazivanje nije potvrđeno. Provjeri otvorene naloge prije novog pokušaja.';

  @override
  String get investingOrderType => 'Vrsta naloga';

  @override
  String get investingReference => 'Referenca naloga';

  @override
  String get investingCloseRemainderNote =>
      'Tvoj saldo će se uskoro ažurirati. U otvorenim nalozima provjeri preostale naloge za zatvaranje.';

  @override
  String get betSalePending => 'Status prodaje na čekanju';

  @override
  String get betSalePendingDetail =>
      'Izvršenje još nije potvrđeno. Provjeri pozicije i otvorene naloge prije novog pokušaja.';

  @override
  String get betClaimUpdating =>
      'Preuzimanje potvrđeno. Uplaćeni iznos se ažurira.';

  @override
  String get betClaimAdded => 'Dodano u tvoj saldo Predviđanja.';

  @override
  String get investingCancellationIncomplete =>
      'Neki nalozi nisu se mogli prepoznati. Ništa nije otkazano. Osvježi naloge i pokušaj ponovno.';

  @override
  String get investingOrderCount => 'Nalozi';

  @override
  String get investingCancellationDetails =>
      'Već izvršeni iznosi ostaju na tvom računu.';

  @override
  String get betPreviousOrderChecked =>
      'Prethodni nalog je provjeren. Pregledaj naloge i saldo prije nastavka.';

  @override
  String get walletPortfolioAction => 'Portfelj';

  @override
  String get seeFullPortfolioAndActivity =>
      'Prikaži cijeli portfelj i aktivnost';

  @override
  String get walletActionsWalletChanged =>
      'Novčanik se promijenio. Ponovno otvori izbornik radnji za nastavak.';

  @override
  String get ledgerBuilderReviewEach =>
      'Pregledaj svako predviđanje na Ledgeru. Postavljanje ili nesigurno slanje pauzira portfelj.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Poveži Ledger za provjeru dostupnih sredstava.';

  @override
  String get builderRunPaused =>
      'Portfelj pauziran. Pregledaj status iznad prije nastavka.';

  @override
  String get builderRunReviewRemaining => 'Pregledaj preostala predviđanja';

  @override
  String get builderRunSummary => 'Slanja portfelja';

  @override
  String get builderOrderStatusPending =>
      'Status naloga na čekanju. Provjeri status prije nastavka.';

  @override
  String get investingTwapPending =>
      'Tvoj prethodni vremenski nalog možda se već izvršava. Novi vremenski nalozi blokirani su dok njegov status nije poznat. Provjeri Hyperliquid račun prije nastavka.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Prethodni vremenski nalog je prihvaćen. Novi nalog nije poslan. Pregledaj račun prije postavljanja novog.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Prethodni vremenski nalog nije prihvaćen. Novi nalog nije poslan. Pregledaj nalog prije novog pokušaja.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Razdoblje prethodnog vremenskog naloga je završilo, a njegov rezultat nikad nije potvrđen. Novi nalog nije poslan. Provjeri izvršenja na Hyperliquid računu prije postavljanja novog.';

  @override
  String get investingTotal => 'Ukupno Ulaganje';

  @override
  String get predictionsTotal => 'Ukupno Predviđanja';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount u otvorenim nalozima';
  }

  @override
  String get portfolioTabOpen => 'Otvoreno';

  @override
  String get portfolioTabOrders => 'Nalozi';

  @override
  String get portfolioTabStatistics => 'Statistika';

  @override
  String get portfolioBalanceDollars => 'Dolari';

  @override
  String get portfolioRebalance => 'Uravnoteži';

  @override
  String get portfolioRebalanceMoving => 'Prebacuje se u USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Prebacuje se u USDB… traje nekoliko minuta';

  @override
  String get portfolioRebalanceHeldOrders => 'Zadržano otvorenim nalozima';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Zadržano kao marža za otvorene pozicije';

  @override
  String get portfolioRebalanceBelowMinimum => 'Ispod minimuma za prijenos';

  @override
  String get portfolioRebalanceNotNow =>
      'Sada se ne može prebaciti. Dodirnite Uravnoteži za ponovni pokušaj.';

  @override
  String get sendMoreThanAvailable =>
      'To je više nego što imaš na raspolaganju.';

  @override
  String get receiveRequestAmount => 'Zatraži iznos';

  @override
  String get sendRecentRecipients => 'Nedavno';

  @override
  String get sendClipboardAddressFound =>
      'U međuspremniku je pronađena adresa. Koristiti je?';

  @override
  String get useIt => 'Koristi';

  @override
  String get sendFailedTitle => 'Plaćanje nije poslano';

  @override
  String get scannerCameraAccessOff =>
      'Pristup kameri je isključen. Otvori Postavke da ga dopustiš.';

  @override
  String get openSettings => 'Otvori Postavke';

  @override
  String get sendChooseAccountFirst => 'Prije slanja odaberi dostupan račun.';

  @override
  String get sendWaitForFee =>
      'Pričekaj mrežnu naknadu, a zatim pregledaj plaćanje.';

  @override
  String get sendFeeEstimateFailed => 'Nije moguće procijeniti mrežnu naknadu.';

  @override
  String get lightningInvoiceMemo => 'Plaćanje Kute korisniku';

  @override
  String get sendEstimatedNetworkFee => 'Procijenjena mrežna naknada';

  @override
  String get searchInvestmentsHint => 'Pretraži ulaganja';

  @override
  String get searchPredictionsHint => 'Pretraži predviđanja';

  @override
  String get assetDollars => 'Dolari';

  @override
  String get moveSourceDollarsSubtitle => 'Plati svojim saldom u Dolarima';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Drži $device u blizini i otključan.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Otključaj Jade';

  @override
  String get hwSignUnlockJadeBody => 'Unesi PIN na uređaju.';

  @override
  String get hwSignReadyTitle => 'Spremno za slanje';

  @override
  String get hwSignReadyBody =>
      'Tvoj uređaj je potpisao. Ništa ne napušta novčanik dok ne pošalješ.';

  @override
  String get hwSignSendingTitle => 'Slanje plaćanja';

  @override
  String get hwSignSendingBody =>
      'Ovo traje nekoliko sekundi. Drži aplikaciju otvorenom.';

  @override
  String get usdSendTitle => 'Pošalji dolare';

  @override
  String get usdSendPickCoin =>
      'Odaberi što primatelj prima. Tvoji dolari pretvaraju se pri slanju.';

  @override
  String get usdSendAddressHint => 'Zalijepi adresu primatelja';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'To nije adresa mreže $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Odredišta se još učitavaju. Pokušaj ponovno za trenutak.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Trenutačno nema dostupnih odredišta. Provjeri vezu i pokušaj ponovno.';

  @override
  String usdSendMinimum(String amount) {
    return 'Najmanje što možeš poslati je $amount.';
  }

  @override
  String get usdSendNotEnough => 'Nemaš toliko dolara.';

  @override
  String get usdSendFailed =>
      'Slanje nije uspjelo. Tvoji dolari nisu premješteni.';

  @override
  String get receiveOneOffTag => 'jedno plaćanje';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Istječe za $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Zakašnjele uplate mogu dobiti drugu cijenu.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Pogrešna kovanica ili mreža? Novac se može izgubiti.';

  @override
  String get receiveOneOffNewAddress => 'Nova adresa';

  @override
  String get usdFlowStepCoin => 'Odaberi kovanicu';

  @override
  String get usdSendAmountSubtitle => 'Koliko dolara šalješ?';

  @override
  String get usdReceiveTitle => 'Primi dolare';

  @override
  String get usdReceivePickCoin =>
      'Odaberi što ti se šalje. Stiže u tvoje dolare.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Kovanice se još učitavaju. Pokušaj ponovno za trenutak.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Trenutačno nema dostupnih kovanica. Provjeri vezu i pokušaj ponovno.';

  @override
  String get usdReceiveShareStep => 'Podijeli ovo';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Na ovu adresu šalji samo $asset na mreži $network.';
  }

  @override
  String get usdReceiveCreating => 'Postavljanje adrese.';

  @override
  String get receiveAlsoAccepts => 'Prihvaća i';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Kovanice se još učitavaju. Pokušaj ponovno za trenutak.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Odaberi što ti se šalje. Stiže kao bitcoin.';

  @override
  String get receivePickNetwork => 'Koja mreža?';

  @override
  String get betAdvancedSale => 'Napredna prodaja';

  @override
  String get betSaleStatusChecked => 'Status prodaje provjeren';

  @override
  String get betSaleStatusCheckedDetail =>
      'Pregledaj pozicije i otvorene naloge da vidiš ishod prodaje.';

  @override
  String get betSoldConfirming => 'Prodano · potvrđuje se';

  @override
  String get betSaleNotMatched =>
      'Po tvojoj cijeni nije ostalo kupaca pa ništa nije prodano. Tvoji udjeli su sigurni.';

  @override
  String get betSaleFailedOnChain =>
      'Prodaja je uparena, ali nije prošla na mreži. Udjeli su i dalje tvoji.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Prodano $sold od $total udjela po $price. $remaining udjela još je na prodaju po tvojoj cijeni.';
  }

  @override
  String get betSaleSettlingNote =>
      'Namiruje se na mreži. Stanje će se ažurirati za trenutak.';

  @override
  String get betPlacingPrediction => 'Postavljanje predviđanja…';

  @override
  String get betMatchedConfirming => 'Upareno · potvrđuje se';

  @override
  String get betSettingUpWallet =>
      'Postavljanje tvog novčanika za predviđanja…';

  @override
  String get betSetupSlow =>
      'Tvoj račun za Predviđanja još se postavlja. To može potrajati minutu. Pokušaj ponovno uskoro.';

  @override
  String get betSetupFailed =>
      'Postavljanje tvog računa za Predviđanja nije dovršeno. Tvoj novac je siguran. Pokušaj ponovno.';

  @override
  String get betVenueBalanceRefused =>
      'Nema dovoljno stanja ili odobrenja za ovo tržište. Tvoj je novac siguran. Pokušaj s manjim iznosom.';

  @override
  String get betVenueSettling =>
      'Polymarket još podmiruje raniju trgovinu na tvom stanju. Tvoj je novac siguran. Pokušaj ponovno za trenutak.';

  @override
  String get betDepositStillConverting =>
      'Tvoj polog se još priprema za korištenje. Pokušaj ponovno za trenutak.';

  @override
  String get betPreviousStillPlacing =>
      'Tvoje posljednje predviđanje još se postavlja. Provjeri njegov status za trenutak.';

  @override
  String get betApprovingSpend => 'Odobravanje…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Kupljeno $bought od $total udjela po $price. Po tvojoj cijeni nije bilo više prodavatelja pa ostatak nije kupljen.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Prodano $sold od $total udjela po $price. Po tvojoj cijeni nije bilo više kupaca pa ostatak nije prodan.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Kupljeno $bought od $total udjela po $price. Ostatak čeka po tvojoj cijeni u Otvorenim nalozima.';
  }

  @override
  String get betBuyNotMatched =>
      'Po tvojoj cijeni nije ostalo prodavatelja pa ništa nije kupljeno. Tvoj novac nije potrošen.';

  @override
  String get betBuyFailedOnChain =>
      'Predviđanje je upareno, ali nije prošlo na mreži. Tvoj novac nije potrošen.';

  @override
  String get sendAlsoSendsTo => 'Šalje i na';

  @override
  String get ledgerSellOrderType => 'Vrsta naloga';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Ovi uvjeti su fiksni. Tvoj Ledger pregledava i potpisuje točno ovaj nalog.';

  @override
  String get betSharesToSell => 'Udjeli za prodaju';

  @override
  String get betPricePerShare => 'Cijena po udjelu';

  @override
  String get betOrderDuration => 'Trajanje';

  @override
  String get betUntilCanceled => 'Do otkazivanja';

  @override
  String get advancedFillsNow => 'Izvršava se odmah';

  @override
  String get advancedRests => 'Čeka u knjizi';

  @override
  String get betLimitOrderFilled => 'Limitni nalog izvršen';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Kupljeno $shares udjela $outcome po $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Odaberite cijenu u koracima od $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Odaberite cijenu od $low do $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Najmanji nalog ovdje je $count udjela.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count udjela u otvorenim nalozima';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Samo $count udjela slobodno je za prodaju. Ostatak je u vašim otvorenim nalozima.';
  }

  @override
  String get ordersCancelAllTitle => 'Otkazati sve naloge?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ovime se uklanja $count otvorenih naloga:',
      one: 'Ovime se uklanja 1 otvoreni nalog:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Zadrži naloge';

  @override
  String get betOrderTypeRow => 'Vrsta naloga';

  @override
  String get betReservedRow => 'Rezervirano';

  @override
  String get betProceedsToPredictions => 'U Predviđanja';

  @override
  String get betYourPosition => 'Tvoja pozicija';

  @override
  String get betAdvancedSaleSellingAll => 'Prodaješ cijelu poziciju';

  @override
  String get moveWithdrawDestinationHint =>
      'Odaberi što stiže na tvoj račun za potrošnju.';

  @override
  String get moveDestDollarsSubtitle => 'Na tvoj saldo u Dolarima';

  @override
  String get moveConversionOngoing => 'Pretvorba u tijeku';

  @override
  String get quotedReceiveExpired =>
      'Ova adresa je istekla. Ne šalji novo plaćanje. Ako si već platio, provjeri Aktivnost.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Očekuje se primitak od $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tvoj račun se promijenio. Zatvori ovo i počni ispočetka.';

  @override
  String get onetimeRefundAddressTitle => 'Adresa za povrat';

  @override
  String get optionalLabel => 'Neobavezno';

  @override
  String get quotedReceiveReturnsTo => 'Vraća se na';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Vraćeno na $address na mreži $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Potvrdi isplatu od $amount, uz mrežnu naknadu do $fee. Najveće terećenje: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Nije moguće provjeriti naknadu za aktivaciju mreže. Pokušaj ponovno.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Naknada za aktivaciju mreže se promijenila. Ponovno pregledaj ovu isplatu.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Ostavi 1 USDC dostupan za naknadu za aktivaciju mreže pa pokušaj ponovno.';

  @override
  String get salProgressPreparing => 'Pripremam odgovor…';

  @override
  String get salProgressReading => 'Čitam tvoje pitanje…';

  @override
  String get salProgressConnecting => 'Povezujem podatke…';

  @override
  String get salProgressWriting => 'Sastavljam odgovor…';

  @override
  String get salProgressChecking => 'Provjeravam podatke…';

  @override
  String get receiveOwnRefundAddress =>
      'Za povrate koristi adresu vlastitog novčanika koja ne zahtijeva memo ili oznaku.';

  @override
  String get standingDepositsRefund => 'Zatraži povrat';

  @override
  String get standingDepositsRefundRequested =>
      'Povrat zatražen. Još nije poslan.';

  @override
  String get standingDepositsRefundNote =>
      'Vrati ovu uplatu na adresu koju kontroliraš na izvornoj mreži. Mogu se primijeniti mrežne naknade.';

  @override
  String get standingDepositsOperatorRefund =>
      'Za povrat ove uplate potrebna je podrška pružatelja.';

  @override
  String get standingDepositsUnknownRefund =>
      'Status povrata se provjerava. Ne šalji novi zahtjev.';

  @override
  String get activityNeedsReturn => 'Treba povrat';

  @override
  String get activityReturnRequested => 'Povrat zatražen';

  @override
  String get betOrderAcceptedPendingFill =>
      'Nalog prihvaćen. Izvršenje provjeri u pozicijama i otvorenim nalozima.';

  @override
  String get betAccountUnavailable =>
      'Nije moguće provjeriti tvoj račun za Predviđanja. Osvježi Predviđanja i pokušaj ponovno.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket nije dostupan. Provjeri vezu i pokušaj ponovno.';

  @override
  String get betConnectionSlowNotSent =>
      'Tvoja veza je spora i ovaj nalog nije prošao.';

  @override
  String get betFeesUnavailable =>
      'Nije moguće provjeriti naknade. Osvježi procjenu i pokušaj ponovno.';

  @override
  String get betMarketUnavailable =>
      'Ovo tržište nije spremno prihvatiti ovaj nalog. Osvježi tržište i pokušaj ponovno.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket je odbio format naloga. Nalog nije postavljen.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Po ovoj cijeni nema dovoljno dostupnih udjela. Pokušaj s manjim iznosom ili pričekaj.';

  @override
  String get betSideMismatchStopped =>
      'Nalog se nije podudarao s odabranom stranom, pa ništa nije postavljeno. Provjerite svoj odabir i pokušajte ponovno.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Po ovoj cijeni sada se može izvršiti do $amount. Ništa nije kupljeno. Pokušajte s tim iznosom ili manjim.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cijena je porasla na $price, iznad vašeg limita od $limit, pa ništa nije kupljeno. Pokušajte ponovno po novoj cijeni.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Do $price po udjelu';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Pokušaj ponovno po $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cijena je pala na $price, ispod vašeg limita od $limit, pa ništa nije prodano. Pokušajte ponovno po novoj cijeni.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Ulaganje i Predviđanja';

  @override
  String get walletsEvmKey => 'Ključ za Ulaganje i Predviđanja';

  @override
  String get walletsInvestingAccount => 'Račun za Ulaganje';

  @override
  String get walletsInvestingAccountNote =>
      'Tvoja sredstva za Ulaganje na Hyperliquidu nalaze se na ovoj adresi. To je adresa tvog ključa za Ulaganje i Predviđanja. Sigurno za dijeljenje. Ne daje pristup tvojim sredstvima.';

  @override
  String get walletsPredictionsWallet => 'Novčanik za Predviđanja';

  @override
  String get walletsPredictionsWalletNote =>
      'Tvoja sredstva za Predviđanja nalaze se u ovom pametnom novčaniku na Polymarketu, pod kontrolom tvog ključa za Ulaganje i Predviđanja. Sigurno za dijeljenje. Ne daje pristup tvojim sredstvima.';

  @override
  String get walletsEvmNotSetUp => 'Još nije postavljeno';

  @override
  String get walletsEvmFormatStandard => 'Standardni format';

  @override
  String get walletsEvmFormatLegacy => 'Stariji format';

  @override
  String get walletsPrivateKey => 'Privatni ključ';

  @override
  String get walletsPrivateKeyWarning =>
      'Tko ima ovaj ključ, upravlja tvojim sredstvima za Ulaganje i Predviđanja. Nikad ga ne dijeli.';

  @override
  String get walletsShowPrivateKey => 'Prikaži ključ';

  @override
  String get walletsPrivateKeyCopied =>
      'Ključ kopiran. Međuspremnik se briše za 60 sekundi.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Nije moguće pročitati ovaj ključ. Pokušaj ponovno.';

  @override
  String get settingsNotifications => 'Obavijesti';

  @override
  String get settingsNotificationsOn => 'Uključeno';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Isključeno · Dodirni za uključivanje';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Isključeno · Uključi u Postavkama uređaja';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Uključi obavijesti za Kute u aplikaciji Postavke na uređaju.';

  @override
  String get buyUnavailableTitle => 'Kupnja nije dostupna';

  @override
  String get buyUnavailableBody =>
      'Trenutačno nema dostupnih pružatelja kupnje.';

  @override
  String get capabilityComingSoon => 'Uskoro.';

  @override
  String get capabilityRegionRestricted =>
      'Ova značajka je ograničena u regiji u kojoj se čini da je tvoja internetska veza. Ako nisi ondje, provjeri VPN postavke.';

  @override
  String get capabilityUpdateRequired =>
      'Ažuriraj Kute na najnoviju verziju za korištenje ove značajke.';

  @override
  String get capabilityDeviceRestricted =>
      'Ova značajka nije dostupna na ovom uređaju.';

  @override
  String get capabilityAccountRestricted =>
      'Ova značajka još nije dostupna za tvoj račun.';

  @override
  String get capabilityCountryUnknown =>
      'Kute ne može provjeriti tvoju regiju. Pokušaj ponovno.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute ne može provjeriti dostupnost. Pokušaj ponovno.';

  @override
  String get capabilityOfflineGrace =>
      'Kute trenutačno nije dostupan. Ovo je i dalje dostupno prema vašoj posljednjoj provjeri.';

  @override
  String get capabilityUnavailable =>
      'Ova značajka trenutačno nije dostupna u Kuteu.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Poluga iznad ${maxLeverage}x nije dostupna u tvojoj regiji.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider je ograničen u regiji u kojoj se čini da je tvoja internetska veza. Ako nisi ondje, provjeri VPN postavke.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Nije moguće provjeriti dostupnost kod pružatelja $provider. Pokušaj ponovno.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Ova usluga nije dostupna u tvojoj regiji.';

  @override
  String get gateNotAvailableFromConnection => 'Nije dostupno s ove veze';

  @override
  String get gatePredictionsUnavailable => 'Predviđanja nisu dostupna';

  @override
  String get gateInvestingUnavailable => 'Ulaganje nije dostupno';

  @override
  String get capabilityRegionTitle => 'Nije dostupno u tvojoj regiji';

  @override
  String get capabilityNotAvailableNow => 'Trenutačno nije dostupno';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nije dostupno u $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ako nisi ondje, provjeri VPN postavke.';

  @override
  String get checkConnection => 'Provjeri vezu';

  @override
  String get gateUnavailableTitle => 'Nije dostupno';

  @override
  String get ledgerInvestingUnavailable =>
      'Ulaganje s Ledgerom trenutačno nije dostupno.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Predviđanja s Ledgerom trenutačno nisu dostupna.';

  @override
  String get salActionUnavailable => 'Ta radnja nije dostupna.';

  @override
  String get salPredictionMarketUnavailable =>
      'Ovo tržište predviđanja nije dostupno.';

  @override
  String get salMarketUnavailable => 'Ovo tržište nije dostupno.';

  @override
  String get salOpenFromOrder =>
      'Otvori Pitaj Sala iz naloga za korištenje te kontrole.';

  @override
  String get salCouldNotOpenMarket =>
      'Nije moguće otvoriti to tržište. Pokušaj ponovno.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nepodržan ili nevažeći format adrese';

  @override
  String get errorCopyDepositTermsChanged =>
      'Uvjeti uplate su se promijenili. Pokušaj ponovno.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Uvjeti višekratne uplate su se promijenili. Koristi jednokratnu adresu za uplatu.';

  @override
  String get errorCopyFeesUnavailable =>
      'Nije moguće učitati naknade. Pokušaj ponovno.';

  @override
  String get errorCopyWalletNameLength =>
      'Unesi naziv novčanika od najviše 60 znakova.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Odaberi podržanu vrstu Bitcoin adrese.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Unesi valjanu frazu za oporavak od 12 riječi.';

  @override
  String get feeUiEstimatedFees => 'Procijenjene naknade';

  @override
  String get feeUiNetworkActivation => 'Aktivacija mreže';

  @override
  String get feeUiNetworkActivationUpTo => 'Aktivacija mreže (do)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Postavke naknada nisu dostupne';

  @override
  String get fillExecutionPrice => 'Cijena izvršenja';

  @override
  String get fillDirection => 'Smjer';

  @override
  String get fillId => 'ID izvršenja';

  @override
  String get ledgerTotalWithdrawal => 'Ukupna isplata';

  @override
  String get hlFillLiquidated => 'Pozicija likvidirana';

  @override
  String get hlFillBoughtAsset => 'Imovina kupljena';

  @override
  String get hlFillSoldAsset => 'Imovina prodana';

  @override
  String get hlFillOpened => 'Pozicija otvorena';

  @override
  String get hlFillClosed => 'Pozicija zatvorena';

  @override
  String get hlFillReversed => 'Pozicija obrnuta';

  @override
  String get hlFillAdded => 'Pozicija povećana';

  @override
  String get hlFillReduced => 'Pozicija smanjena';

  @override
  String get hlFillTradeFilled => 'Transakcija izvršena';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novih obavijesti',
      few: '$count nove obavijesti',
      one: '$count nova obavijest',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Tvoje obavijesti';

  @override
  String get notificationsLoadFailedRetry =>
      'Nije moguće učitati obavijesti. Pokušaj ponovno';

  @override
  String get notificationsEmpty =>
      'Ovdje se prikazuju namirena predviđanja i zatvorene transakcije.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Nije moguće osvježiti transakcije. Pokušaj ponovno';

  @override
  String poweredByProvider(String provider) {
    return 'Pokreće $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Naporno radimo da $title stigne u Kute. Prati nas!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount stiže · uplata se obrađuje';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount odlazi · isplata se obrađuje';
  }

  @override
  String get btcPredictPriceToBeat => 'Cijena za nadmašiti';

  @override
  String get liveBadge => 'Uživo';

  @override
  String get addWalletCreateNew => 'Izradi novi novčanik';

  @override
  String get addWalletCreateNewSubtitle =>
      'Trenutno postavljanje za svakodnevnu potrošnju.';

  @override
  String get addWalletRecover => 'Oporavi novčanik';

  @override
  String get addWalletRecoverSubtitle => 'Vrati pomoću 12/24 riječi.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Air-gapped DIY uređaj za potpisivanje';

  @override
  String get addWalletKruxSubtitle =>
      'Air-gapped uređaj za potpisivanje otvorenog koda';

  @override
  String get addWalletOther => 'Drugi novčanik';

  @override
  String get addWalletOtherSubtitle => 'QR kod, datoteka ili lijepljenje';

  @override
  String get addWalletTrackSubtitle =>
      'Prati bilo koju Bitcoin adresu (samo pregled).';

  @override
  String addWalletImportDevice(String device) {
    return 'Uvezi $device';
  }

  @override
  String get addWalletImportWallet => 'Uvezi novčanik';

  @override
  String get btcSetupSubtitle => 'Izradi novi novčanik ili vrati postojeći.';

  @override
  String get btcSetupCreateSubtitle =>
      'Zaseban novčanik s novom frazom za oporavak od 12 riječi.';

  @override
  String get btcSetupRecoverTitle => 'Oporavi s 12 riječi';

  @override
  String get btcSetupRecoverSubtitle =>
      'Vrati Bitcoin novčanik pomoću njegove fraze za oporavak.';

  @override
  String get btcSetupUnlockFirst => 'Otključaj Kute prije dodavanja novčanika.';

  @override
  String get btcSetupCreateFailed =>
      'Nije moguće izraditi Bitcoin novčanik. Provjeri naziv i pokušaj ponovno.';

  @override
  String get btcSetupCreateTitle => 'Izradi Bitcoin novčanik';

  @override
  String get btcSetupCreateBody =>
      'Šalji i primaj Bitcoin sa zasebnom frazom za oporavak od 12 riječi.';

  @override
  String get btcSetupBackupTitle => 'Spremi svojih 12 riječi';

  @override
  String get btcSetupBackupBody =>
      'Zapiši ih na sigurno mjesto. Trebaju ti za oporavak ovog novčanika.';

  @override
  String get btcSetupCreateOrRecover => 'Izradi ili oporavi s 12 riječi';

  @override
  String get kuteTagline01 =>
      'Stari sustav nije stvoren za tebe. Zato smo stvorili novi.';

  @override
  String get kuteTagline02 =>
      'Novac su učinili kompliciranim. Mi smo ga učinili jednostavnim.';

  @override
  String get kuteTagline03 => 'Ne treba ti dopuštenje da gradiš bogatstvo.';

  @override
  String get kuteTagline04 => 'Tvoj novac. Tvoja budućnost. Tvoji uvjeti.';

  @override
  String get kuteTagline05 =>
      'Posjeduj malo danas. Posjeduj svoju budućnost sutra.';

  @override
  String get kuteTagline06 =>
      'Prestani iznajmljivati svoju budućnost. Počni je posjedovati.';

  @override
  String get kuteTagline07 => 'Budućnost pripada onima koji je grade.';

  @override
  String get kuteTagline08 => 'Nisi zaostao. Tek počinješ.';

  @override
  String get kuteTagline09 => 'Velike stvari počinju malo.';

  @override
  String get kuteTagline10 => 'Najteže je započeti. Ti si već započeo.';

  @override
  String get kuteTagline11 => 'Bolji dani neće doći sami. Ti ih gradiš.';

  @override
  String get kuteTagline12 =>
      'Najbolje vrijeme za početak bilo je jučer. Drugo najbolje je sada.';

  @override
  String get splashTagline => 'Promjena počinje s tobom';

  @override
  String get shareCodeTitle => 'Pozovi prijatelje, zarađujte zajedno';

  @override
  String get shareCodeStartUsing => 'Počni koristiti Kute';

  @override
  String get shareCodeSettingUp => 'Postavljanje tvog koda…';

  @override
  String get shareCodeTimedOut =>
      'Tvoj kod se izrađuje. Uvijek ga možeš pronaći u Postavke → Program preporuka.';

  @override
  String get referrerCaptureInvalid =>
      'Nismo mogli provjeriti tvoj kod pozivnice. Ako ga imaš, unesi ga ručno.';

  @override
  String get referrerCodeNotFound =>
      'Nismo pronašli taj kod. Provjeri s prijateljem.';

  @override
  String get referrerCodeNetwork =>
      'Nije moguće provjeriti kod. Provjeri vezu i pokušaj ponovno.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Partnerska pozivnica $tier';
  }

  @override
  String get referrerGotCode => 'Imaš prijateljev kod?';

  @override
  String get referrerCodeAdded => 'Kod dodan';

  @override
  String get referrerAddLater =>
      'Možeš ga dodati i kasnije u Postavke → Program preporuka (u roku od 7 dana).';

  @override
  String get referrerSkip => 'Preskoči, nemam kod';

  @override
  String get recoverBtcFailed =>
      'Nije moguće oporaviti Bitcoin novčanik. Provjeri 12 riječi i pokušaj ponovno.';

  @override
  String get recoverOriginalAddressType => 'Izvorna vrsta adrese';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Odaberi vrstu koju koristi novčanik koji vraćaš.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adrese počinju s $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Izrađeno $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Pronađeno na ovom uređaju. Prije vraćanja provjeri je li saldo točan.';

  @override
  String get recoverOlderVersionSection =>
      'Iz starije verzije na ovom telefonu';

  @override
  String get recoverOlderVersionWallet => 'Novčanik iz starije verzije';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Otvara se PIN-om koji je ta verzija koristila';

  @override
  String get recoverOlderVersionIcloud => 'Spremljeno u iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Unesite PIN koji je ta verzija koristila';

  @override
  String get recoverOlderVersionFailed =>
      'Ovu kopiju nije bilo moguće vratiti.';

  @override
  String get restoreRescueOfferBody =>
      'Kopije vaših novčanika iz starije verzije Kutea još su na ovom telefonu. Želite li ih upotrijebiti umjesto da počnete iznova?';

  @override
  String get restoreRescueOfferConfirm => 'Upotrijebi spremljene kopije';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Potvrdi za otvaranje novčanika $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Izradi novi novčanik';

  @override
  String get btcSetupWalletNameHint => 'Naziv novčanika';

  @override
  String get salControlUnavailable =>
      'Ta kontrola nije dostupna na ovom zaslonu.';

  @override
  String get salChatWith => 'Razgovaraj sa Salom';

  @override
  String get salUnavailable => 'Sal trenutačno nije dostupan.';

  @override
  String get salDisclaimer =>
      'Činjenične AI informacije. Nije savjet za ulaganje.';

  @override
  String get salAskQuestionHint => 'Postavi pitanje';

  @override
  String get salStopResponse => 'Zaustavi odgovor';

  @override
  String get salSendQuestion => 'Pošalji pitanje';

  @override
  String get salPrivateDetailsRemoved => 'Privatni podaci uklonjeni';

  @override
  String get salPrivateInputBlocked =>
      'Ukloni privatne podatke poput adresa novčanika, fraza za oporavak, e-mail adresa ili iznosa na osobnim računima, a zatim postavi opće pitanje.';

  @override
  String get salAlreadyAccepted =>
      'Ovo pitanje je već prihvaćeno. Nije potrošilo još jedno pitanje iz tvoje dnevne kvote.';

  @override
  String get salResponseStopped => 'Odgovor zaustavljen.';

  @override
  String get salResponseStoppedEarly => 'Odgovor zaustavljen prije dovršetka.';

  @override
  String get salResetNextDaily => 'pri sljedećem dnevnom resetiranju';

  @override
  String salResetAt(String time, String day, String month) {
    return 'u $time, $day.$month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Iskoristio si današnja pitanja. Kvota se resetira $reset. I dalje možeš pretraživati tržišta.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'za otprilike $minutes min';
  }

  @override
  String get salRetryInAMinute => 'za otprilike minutu';

  @override
  String get salRetryInAMoment => 'za trenutak';

  @override
  String salRateLimited(String when) {
    return 'Zasad si dosegnuo ograničenje pitanja. Pitaj ponovno $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Nažalost, trenutačno to nisam uspio sastaviti. Možeš li preformulirati?';

  @override
  String get salStubReceiveLightning =>
      'U Kuteu dodirni Primi i odaberi novčanik za potrošnju. Možeš podijeliti njegovu Lightning adresu ili QR. Za određeni iznos otvori „Više opcija”, odaberi „Zatraži određeni iznos”, unesi iznos i dodirni „Izradi zahtjev”. Podijeli zahtjev ili QR s pošiljateljem. Običan Bitcoin, hardverski račun ili račun samo za praćenje prima on-chain. Za primanje putem Lightninga odaberi novčanik za potrošnju.';

  @override
  String get salStubReceiveBitcoin =>
      'U Kuteu dodirni Primi i odaberi račun koji treba primiti Bitcoin. Podijeli njegovu Bitcoin adresu ili QR s pošiljateljem. Novčanik za potrošnju podržava i Lightning. Običan Bitcoin račun prima izravno on-chain.';

  @override
  String get salStubSendBuy =>
      'U Kuteu dodirni Primi za primanje Bitcoina iz drugog novčanika. Za kupnju dodirni Kupnja na Početnoj i slijedi postupak kupnje putem Cash Appa. Za slanje dodirni Pošalji, odaberi izvorni račun, unesi iznos, zatim skeniraj ili zalijepi primatelja u „Pošalji na”. Pregledaj odredište i naknadu, a zatim potvrdi plaćanje. Obični Bitcoin računi šalju on-chain. Novčanik za potrošnju podržava i Lightning. Otvaranje pozicije na bitcoin u Ulaganju ne stavlja Bitcoin u novčanik.';

  @override
  String get salStubWallets =>
      'Kute ima novčanik za potrošnju za Bitcoin i Lightning. U Dodaj novčanik, „Bitcoin novčanik” izrađuje zaseban on-chain račun s novom frazom za oporavak od 12 riječi ili oporavlja postojeću frazu. Njegova sigurnosna kopija prikazuje se zasebno u Frazama. Računi samo za praćenje prate Bitcoin bez pohrane ključeva za potpisivanje. Sve riječi za oporavak čuvaj privatnima i unosi ih samo na zaslonu za oporavak novčanika, nikad u Sala.';

  @override
  String get salStubLimitOrder =>
      'Limitni nalog određuje najvišu cijenu koju ćeš platiti pri kupnji ili najnižu cijenu koju ćeš prihvatiti pri prodaji. Može se izvršiti djelomično ili ostati neizvršen ako tržište ne dosegne tu cijenu.';

  @override
  String get salStubLeverage =>
      'Poluga stvara izloženost veću od margine koja podržava poziciju. Uvećava dobitke i gubitke. Likvidacija može nastupiti kad margina više ne zadovoljava zahtjev održavanja tržišta.';

  @override
  String get salStubFunding =>
      'Perpetualni ugovori nemaju dospijeće. Plaćanja financiranja između long i short pozicija pomažu da cijena ugovora ostane blizu referentne cijene. Stopa i strana koja plaća mogu se mijenjati.';

  @override
  String get salStubRecoveryPhrase =>
      'Fraza za oporavak može vratiti pristup novčaniku. Tko je ima, može upravljati novčanikom. Čuvaj je privatnom i nikad je ne lijepi u Sala ili chat podrške.';

  @override
  String get salStubApy =>
      'APY opisuje godišnji prinos koji uključuje složeno ukamaćivanje. Prikazana stopa može se promijeniti i ne jamči buduće prinose.';

  @override
  String get salStubPredictionMarket =>
      'Tržište predviđanja trguje ugovorima vezanima uz navedeni događaj. Objavljena pravila razrješenja tržišta određuju ishod. Cijene odražavaju aktivnost trgovanja i ne jamče ishod.';

  @override
  String get salStubStocksPerps =>
      'Dionica predstavlja vlasništvo u tvrtki. Perpetualni ugovor je izvedenica bez dospijeća i može uključivati financiranje i rizik likvidacije. Perpetualni ugovor vezan uz dionicu ne daje vlasništvo nad dionicama tvrtke.';

  @override
  String get salStubOffline =>
      'Sal trenutačno ne može dohvatiti aktualne javne informacije. Pokušaj ponovno uskoro. I dalje možeš postaviti opće pitanje o vrstama naloga, polugi ili tržištima predviđanja.';

  @override
  String get salStubLiveUnavailable => 'Informacije uživo nisu dostupne.';

  @override
  String searchNoResultsFor(String query) {
    return 'Nema rezultata za „$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Upiši za pretraživanje tržišta';

  @override
  String get searchMarketsHint => 'Pretraži tržišta';

  @override
  String get searchYourWallet => 'Pretraži novčanik';

  @override
  String get searchNoMatchingActivity => 'Nema odgovarajuće aktivnosti';

  @override
  String searchYourPosition(String outcome) {
    return 'Tvoja pozicija · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count načina trgovanja za $ticker',
      few: 'Još $count načina trgovanja za $ticker',
      one: 'Još $count način trgovanja za $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Pretraživanje tržišta…';

  @override
  String get searchFilterAll => 'Sve';

  @override
  String get searchSearching => 'Pretraživanje…';

  @override
  String get salViewMarket => 'Prikaži tržište';

  @override
  String get salPredictionsMarket => 'Tržište predviđanja';

  @override
  String get salMarket => 'Tržište';

  @override
  String get salStockLinkedInvestingMarket =>
      'Tržište Ulaganja vezano uz dionicu';

  @override
  String get salCryptoInvestingMarket => 'Kripto tržište Ulaganja';

  @override
  String get salSpotMarket => 'Spot tržište';

  @override
  String get salStockLinkedSpotMarket => 'Spot tržište vezano uz dionicu';

  @override
  String get salInvestingMarket => 'Tržište Ulaganja';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Javna aktivnost';

  @override
  String get salMarkPrice => 'Oznaka cijene';

  @override
  String get salResolutionRules => 'Pravila razrješenja';

  @override
  String get salStockLinkedDisclaimer =>
      'Proizvod vezan uz dionicu, a ne vlasništvo nad temeljnim dionicama.';

  @override
  String salAsOf(String date) {
    return 'Stanje na $date';
  }

  @override
  String get salShowLess => 'Prikaži manje';

  @override
  String salShowMore(int count) {
    return 'Prikaži još $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transakcija: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Objavljeno: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Nije moguće otvoriti ovaj izvor.';

  @override
  String get tnPredictionWon => 'Predviđanje dobitno';

  @override
  String get tnPredictionLost => 'Predviđanje izgubljeno';

  @override
  String get tnPredictionSettled => 'Predviđanje namireno';

  @override
  String get tnPredictionBought => 'Predviđanje kupljeno';

  @override
  String get tnPredictionSold => 'Predviđanje prodano';

  @override
  String get tnTradeClosedProfit => 'Transakcija zatvorena s dobiti';

  @override
  String get tnTradeClosed => 'Transakcija zatvorena';

  @override
  String get tnClosingFill => 'Izvršenje zatvaranja';

  @override
  String get tnSettlementPayout => 'Isplata namire';

  @override
  String get tnPositionCostBasis => 'Nabavna vrijednost pozicije';

  @override
  String get tnReturnLessCost => 'Povrat umanjen za nabavnu vrijednost';

  @override
  String get tnProfitDetails => 'Detalji dobiti';

  @override
  String get tnFeesMayAffect => 'Dodatne naknade mogu utjecati na neto dobit';

  @override
  String get tnResult => 'Rezultat';

  @override
  String get tnCheckClaimStatus =>
      'Otvori Pozicije za provjeru statusa preuzimanja';

  @override
  String get tnNetProfit => 'Neto dobit';

  @override
  String get tnTradingPnl => 'Dobit od transakcija';

  @override
  String get tnAllTradingFees => 'Sve naknade transakcija';

  @override
  String get tnFunding => 'Primljeno / plaćeno financiranje';

  @override
  String get tnIncludes => 'Uključuje';

  @override
  String get tnIncludesAllCloses =>
      'Otvaranje, djelomična zatvaranja i konačno zatvaranje';

  @override
  String get tnClosedPnlExchange => 'Zatvorena dobit (burza)';

  @override
  String get tnFillFee => 'Naknada izvršenja';

  @override
  String get tnFilledSize => 'Izvršena veličina';

  @override
  String get tnFillPrice => 'Cijena izvršenja';

  @override
  String get tnAccounting => 'Obračun';

  @override
  String get tnSeeTradeHistory =>
      'Sve naknade i financiranje pogledaj u povijesti transakcija';

  @override
  String get tnClaimCredited => 'Preuzimanje uplaćeno';

  @override
  String get tnAverageFillPrice => 'Prosječna cijena izvršenja';

  @override
  String get tnTransaction => 'Transakcija';

  @override
  String get tnFullPosition => 'Cijela pozicija';

  @override
  String get tnPrediction => 'Predviđanje';

  @override
  String txValueAtTx(String value, String change) {
    return 'Vrijednost pri transakciji: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain isplata';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Nepoznato';

  @override
  String get openInvestPlacementFailed => 'Postavljanje nije uspjelo';

  @override
  String get openInvestUpdatingPosition => 'Ažuriranje pozicije…';

  @override
  String get openInvestOpenPredictions => 'Otvorena predviđanja';

  @override
  String get openInvestPositionsUnavailable => 'Pozicije nisu dostupne';

  @override
  String get openInvestNoOpenPredictions => 'Nema otvorenih predviđanja';

  @override
  String get openInvestNoOpenInvestments => 'Nema otvorenih ulaganja';

  @override
  String openInvestHeld(String amount) {
    return '$amount u posjedu';
  }

  @override
  String get walletNotFound => 'Novčanik nije pronađen';

  @override
  String get settingsSupportInfo => 'Informacije za podršku';

  @override
  String get settingsAppVersion => 'Verzija aplikacije';

  @override
  String get settingsAffiliateId => 'Broj korisnika';

  @override
  String get settingsAffiliateIdNotRegistered => 'Još nije registrirano';

  @override
  String get feeVendorLightningRouting => 'Lightning usmjeravanje';

  @override
  String liveSince(String time) {
    return 'od $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Dopuštenje za Bluetooth je odbijeno. Omogući ga u Postavkama.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth nije dostupan. Uključi Bluetooth i pokušaj ponovno.';

  @override
  String get jadeScanFailed =>
      'Bluetooth pretraga nije uspjela. Pokušaj ponovno.';

  @override
  String get jadeDisconnected =>
      'Jade je odspojen. Ponovno ga poveži i pokušaj ponovno.';

  @override
  String get jadePinAuthFailed =>
      'Provjera PIN-a nije uspjela. Pokušaj ponovno.';

  @override
  String get jadeNotConnected => 'Jade nije povezan ili provjeren';

  @override
  String get jadeCancelledOnDevice => 'Radnja je otkazana na Jade uređaju.';

  @override
  String get jadeBadParams =>
      'Jadeu su poslani nevažeći parametri. Pokušaj ponovno.';

  @override
  String get jadeCommunicationError =>
      'Greška u komunikaciji s Jadeom. Ponovno ga poveži.';

  @override
  String get jadeLocked => 'Jade nije otključan. Unesi PIN.';

  @override
  String get jadeWrongPin =>
      'Unesen je pogrešan PIN. Napomena: 3 neuspjela pokušaja resetiraju uređaj.';

  @override
  String get jadeNotAJade => 'Uređaj nije Blockstream Jade. Provjeri uređaj.';

  @override
  String get jadeNotFound =>
      'Jade nije pronađen. Provjeri:\n1. Je li Jade uključen\n2. Je li Bluetooth omogućen na Jadeu i telefonu\n\nSavjet: Za skeniranje xpuba možeš koristiti i QR način.';

  @override
  String get jadePinServerUnreachable =>
      'PIN poslužitelj nije dostupan. Provjeri internet ili koristi QR način.';

  @override
  String get jadePinServerEmpty =>
      'PIN poslužitelj vratio je prazan odgovor. Provjeri internetsku vezu ili pokušaj QR način.';

  @override
  String get jadePinServerBlockstream =>
      'Blockstream PIN poslužitelj nije dostupan. Provjeri internetsku vezu ili umjesto toga koristi QR način.';

  @override
  String get betConfirmedAppearing =>
      'Potvrđeno. Pojavljuje se u tvojim predviđanjima…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Tvoja uplata je stigla. Cijene su se promijenile od potvrde. Ponovno otvori nalog za postavljanje.';

  @override
  String get hlFundsTimeout =>
      'Sredstva nisu stigla na vrijeme. Pokušaj ponovno.';

  @override
  String get betAutofireFundsTimeout =>
      'Tvoja sredstva su sigurna u Polymarket saldu, ali predviđanje nije moguće automatski postaviti. Otvori Predviđanja i dodirni za ponovno postavljanje. Trebalo bi biti trenutno.';

  @override
  String get betAutofireBookUnavailable =>
      'Polymarket nije dostupan za postavljanje predviđanja. Tvoja sredstva su sigurna u Polymarket saldu. Pokušaj ponovno.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Uplate u Ulaganje privremeno nisu dostupne.';

  @override
  String get movePredictionsWalletNotReady =>
      'Novčanik za Predviđanja još nije spreman.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Predviđanja trenutačno nisu dostupna. Ništa nije poslano. Provjerite vezu i pokušajte ponovno.';

  @override
  String get moveDepositRouteUnavailable =>
      'Ova ruta uplate privremeno nije dostupna. Pokušaj ponovno kasnije.';

  @override
  String get moveWalletNotReady =>
      'Novčanik još nije spreman. Pokušaj ponovno za trenutak.';

  @override
  String get moveSelectCurrency => 'Odaberi valutu';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Otvori Predviđanja i odaberi Učini sredstva dostupnima za potvrdu na Ledgeru.';

  @override
  String get moveEstimatedConversionCost => 'Procijenjeni trošak pretvorbe';

  @override
  String get moveNotQuoted => 'Nije navedeno';

  @override
  String get moveCashAppMayCharge => 'Cash App može naplatiti dodatne naknade.';

  @override
  String get moveAvailableCaption => 'dostupno';

  @override
  String moveFeeAbout(String amount) {
    return 'Naknada oko $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount iz $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount u $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankovni prijenosi stižu uskoro.';

  @override
  String get moveShownBeforeSigning => 'Prikazuje se prije potpisivanja';

  @override
  String get movePurchaseFee => 'Naknada za kupnju';

  @override
  String get moveAddFunds => 'Dodaj sredstva';

  @override
  String get moveHintAWallet => 'novčanik';

  @override
  String moveHintTwo(String first, String second) {
    return '$first ili $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Odaberi odakle dolazi novac: $list.';
  }

  @override
  String get moveBuyFrom => 'Kupi iz';

  @override
  String get moveMoveFrom => 'Premjesti iz';

  @override
  String get moveMoveTo => 'Premjesti u';

  @override
  String get moveSelectedBadge => 'ODABRANO';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Runda uživo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset gore ili dolje $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cilj $price';
  }

  @override
  String get predictPastRounds => 'Prethodne runde';

  @override
  String get predictNoOpenMarketsCategory =>
      'Trenutačno nema otvorenih tržišta u ovoj kategoriji';

  @override
  String predictSharesCount(String count) {
    return '$count udjela';
  }

  @override
  String predictStartsIn(String time) {
    return 'Počinje za $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Uživo · Završava za $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Završava za $time';
  }

  @override
  String get predictYesChance => 'Šansa za Da';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome vodi';
  }

  @override
  String get betSlipBalanceUpdating => 'Ažuriranje salda…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Dostupno $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Napredno predviđanje';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Čeka po tvojoj cijeni dok se ne izvrši ili ga ne otkažeš. Možda se nikad ne izvrši.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Izvršava se odmah po trenutnoj tržišnoj cijeni, uz plaćanje do $slippage% više ako se cijena promijeni prije izvršenja.';
  }

  @override
  String get slipExpertSettings => 'Stručne postavke';

  @override
  String get betSlipEstimatedShares => 'Procijenjeni udjeli';

  @override
  String get betSlipFromPredictions => 'Iz Predviđanja';

  @override
  String marketCardStartsIn(String time) {
    return 'Počinje za $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Počinje $date';
  }

  @override
  String get marketCardSoon => 'uskoro';

  @override
  String get pmOrdersConnectLedger =>
      'Poveži trgovanje Predviđanjima za ovaj Ledger kako bi se učitali nalozi.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nije moguće otkazati sve naloge. Pokušaj ponovno.';

  @override
  String get ordersCancelAll => 'Otkaži sve';

  @override
  String get betHistoryTitle => 'Povijest predviđanja';

  @override
  String get betHistoryEmpty => 'Još nema predviđanja';

  @override
  String get betHistoryEmptyBody =>
      'Ovdje će se prikazati tvoja postavljena, dobitna i izgubljena predviđanja.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Nema rezultata u $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Pretraži $title';
  }

  @override
  String get clearRulesTitle => 'Pravila tržišta';

  @override
  String get clearRulesUnavailable =>
      'Potpuna pravila razrješenja trenutačno se ne mogu učitati. I dalje možeš ukloniti ovu poziciju.';

  @override
  String get marketResolved => 'Tržište razriješeno';

  @override
  String get slipDependsOnPosition => 'Ovisi o tvojoj otvorenoj poziciji';

  @override
  String get slipEnterLimitPrice => 'Unesi limitnu cijenu.';

  @override
  String get slipEnterStartEndPrices => 'Unesi početnu i završnu cijenu.';

  @override
  String get slipScaleMinOrders =>
      'Za skaliranje potrebna su najmanje 2 naloga.';

  @override
  String get slipTwapDurationRange =>
      'Trajanje mora biti između 5 minuta i 7 dana.';

  @override
  String get slipEnterTriggerPrice => 'Unesi okidnu cijenu.';

  @override
  String get slipTpAboveEntry => 'Take-profit mora biti iznad ulazne cijene.';

  @override
  String get slipTpBelowEntry => 'Take-profit mora biti ispod ulazne cijene.';

  @override
  String get slipSlBelowEntry => 'Stop-loss mora biti ispod ulazne cijene.';

  @override
  String get slipSlAboveEntry => 'Stop-loss mora biti iznad ulazne cijene.';

  @override
  String get slipTrailingBelow100 => 'Unesi pomičnu udaljenost manju od 100%.';

  @override
  String get slipEnterTrailingDistance => 'Unesi pomičnu udaljenost.';

  @override
  String get slipEnterActivationPrice => 'Unesi aktivacijsku cijenu.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Imaš $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nemaš $coin za prodaju.';
  }

  @override
  String get slipWaitingForPrice => 'Čeka se cijena…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Napredno';
  }

  @override
  String get slipMarketOrder => 'Tržišni nalog';

  @override
  String get slipLimitOrder => 'Limitni nalog';

  @override
  String get slipReduceOnly => 'Samo smanjenje';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Samo post';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Maks. odstupanje $percent%';
  }

  @override
  String get slipScaleOrder => 'Skalirani nalog';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP nalog';

  @override
  String get slipScale => 'Skaliranje';

  @override
  String get slipProtectPosition => 'Zaštiti ovu poziciju';

  @override
  String get slipAttachTrailing => 'Dodaj pomični stop';

  @override
  String get slipTrailingExplainLong =>
      'Prati najvišu cijenu i prodaje poziciju kad cijena padne za tvoju udaljenost. Postavlja se čim se nalog izvrši.';

  @override
  String get slipTrailingExplainShort =>
      'Prati najnižu cijenu i otkupljuje poziciju kad cijena naraste za tvoju udaljenost. Postavlja se čim se nalog izvrši.';

  @override
  String get slipPercent => 'Postotak';

  @override
  String get slipDistancePercent => 'Udaljenost (%)';

  @override
  String get slipDistance => 'Udaljenost';

  @override
  String get slipActivationPrice => 'Aktivacijska cijena';

  @override
  String get slipStartFollowingAtPrice => 'Počni pratiti od cijene';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Nalog je izvršen, ali pomični stop nije postavljen: $reason';
  }

  @override
  String get slipCross => 'Unakrsna';

  @override
  String get slipIsolated => 'Izolirana';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Maks. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Samo izolirana margina. Ovo tržište ne podržava unakrsnu marginu.';

  @override
  String slipHeld(String amount) {
    return 'U posjedu: $amount';
  }

  @override
  String get slipTotalMargin => 'Ukupna margina';

  @override
  String get slipStartPrice => 'Početna cijena';

  @override
  String get slipEndPrice => 'Završna cijena';

  @override
  String get slipNumberOfOrders => 'Broj naloga';

  @override
  String get slipTwapMinutes => 'Trajanje (minute, min. 5)';

  @override
  String get slipRandomizeTiming => 'Nasumično vrijeme podnaloga';

  @override
  String get slipTriggerPrice => 'Okidna cijena';

  @override
  String get slipPostOnlyOption => 'Samo post (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Samo smanjenje (nikad ne otvara novu poziciju)';

  @override
  String get slipTimeInForce => 'Trajanje valjanosti';

  @override
  String get slipAttachTpSl => 'Dodaj take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Take-profit cijena';

  @override
  String get slipStopLossPrice => 'Stop-loss cijena';

  @override
  String get slipVerbBuys => 'kupuje';

  @override
  String get slipVerbSells => 'prodaje';

  @override
  String get slipVerbGoesLong => 'otvara long';

  @override
  String get slipVerbGoesShort => 'otvara short';

  @override
  String get slipMarginCross => 'unakrsnom';

  @override
  String get slipMarginIsolated => 'izoliranom';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' uz polugu ${leverage}x s $mode marginom';
  }

  @override
  String get slipReduceSentence =>
      ' Može samo smanjiti tvoju poziciju, nikad je otvoriti.';

  @override
  String get slipTpSlSentence =>
      ' Dodani su take-profit i stop-loss koji zatvaraju poziciju kad se dosegnu.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb dio $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Izvršava se odmah po najboljoj dostupnoj cijeni, do $slippage% od trenutne cijene, i $action.$extra';
  }

  @override
  String get slipTifIoc => ' Sve što se ne izvrši odmah otkazuje se.';

  @override
  String get slipTifAlo =>
      ' Uvijek samo čeka u knjizi naloga (samo post), pa plaća maker naknadu.';

  @override
  String get slipTifGtc => ' Čeka u knjizi naloga dok se ne izvrši ili otkaže.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Čeka na $price i izvršava se samo po toj ili boljoj cijeni te $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Postavlja $count limitnih naloga raspoređenih između $start i $end. Svaki $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Dijeli nalog na male tržišne naloge tijekom $minutes min kako bi pratio prosječnu cijenu i $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Čeka dok $coin ne dosegne $trigger, a zatim šalje tržišni nalog koji $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Čeka dok $coin ne dosegne $trigger, a zatim postavlja limitni nalog na $limit koji $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Uzima dobit: kad $coin dosegne $trigger, tržišni nalog $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Uzima dobit: kad $coin dosegne $trigger, limitni nalog na $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Vrijednost pozicije';

  @override
  String get slipEstLiquidation => 'Proc. likvidacija';

  @override
  String get slipNotional => 'Nominalna vrijednost';

  @override
  String get slipEstEntry => 'Proc. ulaz';

  @override
  String get slipRange => 'Raspon';

  @override
  String slipLegsCount(int count) {
    return 'Dijelova: $count';
  }

  @override
  String get slipOver => 'Tijekom';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Okidač';

  @override
  String get slipLiqNoteCross =>
      'Procjena na temelju kapitala računa, tvoje poluge i Hyperliquidove margine održavanja (pola početne margine pri maksimalnoj polugi). Druge pozicije, naknade i financiranje je mijenjaju. Platforma određuje konačni iznos nakon izvršenja.';

  @override
  String get slipLiqNoteIsolated =>
      'Procjena na temelju tvoje margine, tvoje poluge i Hyperliquidove margine održavanja (pola početne margine pri maksimalnoj polugi). Naknade, financiranje i razine za velike pozicije je mijenjaju. Platforma određuje konačni iznos nakon izvršenja.';

  @override
  String slipWideSpread(String percent) {
    return 'Velik raspon: $percent%. Tržišni nalozi ovdje se mogu izvršiti znatno daleko od srednje cijene.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Postavi $side $coin limit';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Postavi $count skaliranih $side naloga';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Pokreni TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Postavi stop nalog';

  @override
  String get slipCtaTakeProfit => 'Postavi take-profit';

  @override
  String get closeMarketUnavailable =>
      'Tržište nije dostupno. Pokušaj ponovno kasnije.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Detalji naloga nisu dostupni za ovo tržište.';

  @override
  String closeTitle(String coin) {
    return 'Zatvori $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Zatvori $percent% odmah';
  }

  @override
  String get closeMarketCta => 'Zatvori tržišnim nalogom';

  @override
  String get closeLimitCta => 'Zatvori limitnim nalogom';

  @override
  String get closeStopMarketCta => 'Zatvori stop market nalogom';

  @override
  String get closeStopLimitCta => 'Zatvori stop limit nalogom';

  @override
  String get closeTakeMarketCta => 'Zatvori take market nalogom';

  @override
  String get closeTakeLimitCta => 'Zatvori take limit nalogom';

  @override
  String get closeTwapCta => 'Zatvori TWAP nalogom';

  @override
  String get closeTwapMinutes => 'Trajanje (minute, 5–10080)';

  @override
  String get trailingClose => 'Zatvori';

  @override
  String get trailingFollowsLowBuys =>
      'Prati najnižu cijenu, a zatim kupuje kad cijena naraste za pomičnu udaljenost.';

  @override
  String get trailingFollowsHighSells =>
      'Prati najvišu cijenu, a zatim prodaje kad cijena padne za pomičnu udaljenost.';

  @override
  String get trailingDistance => 'Pomična udaljenost';

  @override
  String get trailingDistanceUsd => 'Udaljenost (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivacijska cijena (USD)';

  @override
  String get trailingPlace => 'Postavi pomični stop';

  @override
  String get hlOrdersEmpty =>
      'Nema naloga na čekanju.\nOvdje se prikazuju nalozi koji se ne izvrše odmah.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Samo smanjenje';

  @override
  String get hlOrdersTrailingStopMarket => 'Pomični stop market';

  @override
  String get hlNoHistoryYet => 'Još nema povijesti';

  @override
  String get hlClosePosition => 'Zatvori poziciju';

  @override
  String get hlLongsPayShorts => 'Longovi plaćaju shortovima';

  @override
  String get hlShortsPayLongs => 'Shortovi plaćaju longovima';

  @override
  String get hlChartEntry => 'Ulaz';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tvoj ulaz $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidacija $price';
  }

  @override
  String get hlPositionYouPutIn => 'Tvoj ulog';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Poluga ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Bez poluge';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Sada vrijedi $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Dobit $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Gubitak $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Pomični';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Limit kupnje';

  @override
  String get hlSellLimit => 'Limit prodaje';

  @override
  String get hlOrderBookUnavailable => 'Knjiga naloga nije dostupna';

  @override
  String get hlOrderBook => 'Knjiga naloga';

  @override
  String get hlEmptyBook => 'Prazna knjiga';

  @override
  String get hlSpread => 'Raspon';

  @override
  String get hlRecentTrades => 'Nedavne transakcije';

  @override
  String get hlWaitingNextTrade => 'Čeka se sljedeća transakcija';

  @override
  String get hlMark => 'Oznaka';

  @override
  String get hlOpenInterest => 'Otvoreni interes';

  @override
  String get hlFunding => 'Financiranje';

  @override
  String hlChartBoughtSize(String size) {
    return 'Kupljeno $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Prodano $size';
  }

  @override
  String get hlChartYouTraded => 'Ovdje si trgovao';

  @override
  String get hlChartYouBought => 'Ovdje si kupio';

  @override
  String get hlChartYouSold => 'Ovdje si prodao';

  @override
  String hlChartOpenedLong(String size) {
    return 'Otvoren long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Otvoren short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Dodano u long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Dodano u short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Smanjen long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Smanjen short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Zatvoren long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Zatvoren short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Okrenuto u long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Okrenuto u short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvidirano $size';
  }

  @override
  String get hlChartYouWentLong => 'Ovdje si otvorio long';

  @override
  String get hlChartYouWentShort => 'Ovdje si otvorio short';

  @override
  String get hlChartYouClosedHere => 'Ovdje si zatvorio';

  @override
  String get hlWithdrawalsUnavailable =>
      'Isplate privremeno nisu dostupne. Pokušaj ponovno kasnije.';

  @override
  String get hlNoMarketsNow => 'Trenutačno nema tržišta za prikaz';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin po $price';
  }

  @override
  String get ledgerSummaryOrder => 'Nalog';

  @override
  String get ledgerSummaryReduceOnly => 'Samo smanjenje';

  @override
  String get ledgerSummaryTrailingDistance => 'Pomična udaljenost';

  @override
  String get ledgerSummaryActivation => 'Aktivacija';

  @override
  String get ledgerSummaryImmediately => 'Odmah';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Naknada za aktivaciju mreže (maksimalno)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Omogući isplatu sredstava';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Isplati u Ledger Bitcoin novčanik';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Pomični stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => 'Tržišta od 5 minuta';

  @override
  String get builderSetAmount => 'Postavi iznos';

  @override
  String get builderOrderNotPlaced => 'Nalog nije moguće postaviti.';

  @override
  String get builderBetNotPlaced => 'Predviđanje nije moguće postaviti.';

  @override
  String get builderMarketGone => 'Ovo tržište više nije dostupno.';

  @override
  String get builderStepBuild => 'Izradi portfelj';

  @override
  String get builderStepAmounts => 'Postavi iznose';

  @override
  String get builderStepReview => 'Pregledaj i postavi';

  @override
  String get builderClearSearch => 'Očisti pretragu';

  @override
  String get builderSearchCoinsStocks => 'Pretraži kovanice i dionice';

  @override
  String get builderNoMarketsNow => 'Trenutačno nema tržišta.';

  @override
  String get builderNoMarketsFound => 'Nisu pronađena tržišta.';

  @override
  String get builderMarketsLoadFailed =>
      'Tržišta se nisu mogla učitati. Pokušaj ponovno kasnije.';

  @override
  String get builderSelectMarkets => 'Odaberi tržišta';

  @override
  String builderContinueSelected(int count) {
    return 'Nastavi · odabrano $count';
  }

  @override
  String get builderChooseMarkets => 'Odaberi tržišta za izradu portfelja.';

  @override
  String get builderReviewPortfolio => 'Pregledaj portfelj';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Uredi iznos, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Kupi $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Ukloni tržište';

  @override
  String builderFailedCount(int count) {
    return 'Neuspjelo: $count. Pogledaj detalje iznad.';
  }

  @override
  String get builderAllPlaced => 'Sve je postavljeno.';

  @override
  String builderAddToContinue(String amount) {
    return 'Dodaj $amount za nastavak.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Postavljanje $done od $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done od $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Uplati u $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Postavi $count predviđanja',
      few: 'Postavi $count predviđanja',
      one: 'Postavi $count predviđanje',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Postavi $count naloga',
      few: 'Postavi $count naloga',
      one: 'Postavi $count nalog',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount dostupno u $pool';
  }

  @override
  String get importEnterXpub => 'Unesi xPub';

  @override
  String get importInvalidXpub => 'Nevažeći format proširenog javnog ključa';

  @override
  String importAlreadyImported(String name) {
    return 'Ovaj novčanik je već uvezen kao \"$name\"';
  }

  @override
  String get importEnterAddress => 'Unesi Bitcoin adresu';

  @override
  String get importInvalidAddress => 'Nevažeći format Bitcoin adrese';

  @override
  String get pdfNotTaxShort =>
      'Nije porezni dokument. Samo za osobnu orijentaciju.';

  @override
  String pdfPage(String number) {
    return 'Stranica $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Stranica $number od $count';
  }

  @override
  String get pdfTotalReceived => 'Ukupno primljeno';

  @override
  String get pdfTotalSent => 'Ukupno poslano';

  @override
  String get pdfNetFlow => 'Neto tok';

  @override
  String get pdfOpeningBalance => 'Početni saldo';

  @override
  String pdfBefore(String date) {
    return 'Prije $date';
  }

  @override
  String get pdfStartOfHistory => 'Početak povijesti';

  @override
  String get pdfClosingBalance => 'Završni saldo';

  @override
  String get pdfOpeningPlusNet => 'Početni saldo plus neto tok';

  @override
  String get pdfFeesPaid => 'Plaćene naknade';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount naknada platformi';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Ostvarena dobit/gubitak Ulaganja';

  @override
  String get pdfPredictionsNet => 'Neto Predviđanja';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Prodaje i preuzimanja umanjeni za predviđanja';

  @override
  String get pdfPredictionsClaimed => 'Preuzeta predviđanja';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount uloženo u predviđanja';
  }

  @override
  String get pdfLargestTransaction => 'Najveća transakcija';

  @override
  String get pdfSummary => 'Sažetak';

  @override
  String get pdfSummaryDesc =>
      'Ukupni iznosi razdoblja, saldi, naknade i ostvareni rezultati';

  @override
  String get pdfYearlyBreakdown => 'Godišnji pregled';

  @override
  String get pdfYearlyDesc => 'Godišnji i tromjesečni iznosi po kategoriji';

  @override
  String get pdfPortfolioOverview => 'Pregled portfelja';

  @override
  String get pdfPortfolioDesc =>
      'Raspodjela po novčanicima i vrstama transakcija';

  @override
  String get pdfActivityAnalysis => 'Analiza aktivnosti';

  @override
  String get pdfActivityDesc => 'Obrasci volumena i ključni pokazatelji';

  @override
  String get pdfActivityLedger => 'Dnevnik aktivnosti';

  @override
  String get pdfLedgerDesc =>
      'Tablice po platformama sa svim stavkama u razdoblju';

  @override
  String get pdfActivityReport => 'Izvješće o aktivnosti';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from do $to';
  }

  @override
  String get pdfGenerated => 'Izrađeno';

  @override
  String get pdfWallets => 'Novčanici';

  @override
  String get pdfTransactions => 'Transakcije';

  @override
  String get pdfDays => 'Dani';

  @override
  String get pdfBtcPrice => 'Cijena BTC-a';

  @override
  String get pdfExecutiveSummary => 'Sažetak';

  @override
  String get pdfContents => 'Sadržaj';

  @override
  String pdfCoversOne(String venue) {
    return 'Obuhvaća $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Obuhvaća $list i $last.';
  }

  @override
  String get pdfYear => 'Godina';

  @override
  String get pdfReceived => 'Primljeno';

  @override
  String get pdfReceivedUsd => 'Primljeno (USD)';

  @override
  String get pdfSent => 'Poslano';

  @override
  String get pdfSentUsd => 'Poslano (USD)';

  @override
  String get pdfTxs => 'Tx';

  @override
  String get pdfCategory => 'Kategorija';

  @override
  String get pdfValueUsd => 'Vrijednost (USD)';

  @override
  String get pdfShare => 'Udio';

  @override
  String get pdfAnnualSummary => 'Godišnji sažetak';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Tromjesečni pregled ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Pregled po kategorijama';

  @override
  String get pdfNotTaxTitle => 'Nije porezni dokument';

  @override
  String get pdfTaxAdvice =>
      'Za upute o obvezama prijave u tvojoj jurisdikciji obrati se kvalificiranom poreznom savjetniku. Prikazane vrijednosti transakcija možda ne odražavaju točnu fiat vrijednost u trenutku svake transakcije.';

  @override
  String get pdfNoActivity => 'Nema aktivnosti';

  @override
  String get pdfNet => 'Neto';

  @override
  String get pdfWallet => 'Novčanik';

  @override
  String pdfAsOf(String date) {
    return 'Stanje na $date';
  }

  @override
  String get pdfWalletAllocation => 'Raspodjela po novčanicima';

  @override
  String get pdfTransactionTypes => 'Vrste transakcija';

  @override
  String get pdfWalletBreakdown => 'Pregled po novčanicima';

  @override
  String get pdfType => 'Vrsta';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Raspodjela';

  @override
  String get pdfWalletTracked => 'Praćeno';

  @override
  String get pdfWalletHardware => 'Hardverski';

  @override
  String get pdfWalletWatchOnly => 'Samo praćenje';

  @override
  String get pdfWalletStandard => 'Standardni';

  @override
  String get pdfKeyMetrics => 'Ključni pokazatelji';

  @override
  String get pdfMostActiveWallet => 'Najaktivniji novčanik';

  @override
  String get pdfMostActiveMonth => 'Najaktivniji mjesec';

  @override
  String get pdfLargestReceive => 'Najveće primanje';

  @override
  String get pdfLargestSend => 'Najveće slanje';

  @override
  String get pdfMedianTx => 'Medijan veličine tx';

  @override
  String get pdfActiveMonths => 'Aktivni mjeseci';

  @override
  String get pdfActivityByDay => 'Aktivnost po danima';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from do $to. Nalozi za zamjenu i bankovni nalozi prikazuju obje imovine. Njihovi prijenosi namire prikazuju se zasebno.';
  }

  @override
  String get pdfLedgerContinued => 'Dnevnik aktivnosti (nastavak)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Tržište';

  @override
  String get pdfDetails => 'Detalji';

  @override
  String get pdfAmountUsd => 'Iznos (USD)';

  @override
  String get pdfAmount => 'Iznos';

  @override
  String get pdfRealizedPnl => 'Ostvarena dobit/gubitak';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Naknada';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Nema podataka o saldu';

  @override
  String get pdfWeekdaysShort => 'Pon,Uto,Sri,Čet,Pet,Sub,Ned';

  @override
  String get pdfVenueInvesting => 'Ulaganje (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Predviđanja (Polymarket)';

  @override
  String get pdfOther => 'Ostalo';

  @override
  String pdfRowSent(String rail) {
    return '$rail poslano';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail primljeno';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider kupnja';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider zamjena';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nepreuzeta uplata';

  @override
  String get pdfRowBankPurchase => 'Bankovna kupnja';

  @override
  String get pdfRowBankWithdrawal => 'Bankovna isplata';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin uplata';

  @override
  String get pdfRowPredictionsReceived => 'Predviđanja primljeno';

  @override
  String get pdfRowPredictionsDeposit => 'Predviđanja uplata';

  @override
  String get pdfRowPredictionsWithdrawal => 'Predviđanja isplata';

  @override
  String get pdfRowPredictionsBuy => 'Predviđanja kupnja';

  @override
  String get pdfRowPredictionsSell => 'Predviđanja prodaja';

  @override
  String get pdfRowPredictionsClaim => 'Predviđanja preuzimanje';

  @override
  String get pdfCatExchange => 'Zamjena';

  @override
  String get pdfStatusConfirmed => 'Potvrđeno';

  @override
  String get pdfStatusPending => 'Na čekanju';

  @override
  String get pdfStatusUnclaimed => 'Nepreuzeto';

  @override
  String get pdfStatusCompleted => 'Dovršeno';

  @override
  String get pdfStatusFilled => 'Izvršeno';

  @override
  String get pdfStatusFailed => 'Neuspjelo';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izvršenja',
      few: '$count izvršenja',
      one: '$count izvršenje',
    );
    return '$_temp0, naknade $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. Cijena BTC-a $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tx',
      few: '$count tx',
      one: '$count tx',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, neto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Ovo izvješće služi samo za osobnu orijentaciju. Nije porezni dokument i može biti nepotpuno ili netočno.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute izvješće o aktivnosti. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks';

  @override
  String get hlBookPrice => 'Cijena';

  @override
  String get hlBookSize => 'Veličina';

  @override
  String get hl24hHigh => 'Najviše 24 h';

  @override
  String get hl24hLow => 'Najniže 24 h';

  @override
  String get hl24hVolume => 'Volumen 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'za $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual godišnje)';
  }

  @override
  String get chartIndFundingNote => 'Plaćanja između long i short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual godišnje) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kumulativno $value';
  }

  @override
  String get chartFundingEmpty => 'Nema financiranja za ove datume';

  @override
  String get chartFundingError => 'Financiranje se nije moglo učitati';

  @override
  String get hlWideSpreadAck =>
      'Razumijem da ovo tržište trenutačno ima vrlo velik raspon.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size tijekom $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Još nema pozicija';

  @override
  String get pdfFooterTagline => 'kute. Bitcoin novčanik u vlastitoj skrbi.';

  @override
  String get psbtShareText => 'Potpiši ovu transakciju';

  @override
  String get usdSendAddressUnsupported =>
      'Dolari se ne mogu poslati na ovu adresu.';

  @override
  String get usdSendConvertedFromDollars => 'Pretvoreno iz tvojih dolara';

  @override
  String get polyPillTrending => 'U trendu';

  @override
  String get polyPillBreaking => 'Najnovije';

  @override
  String get polyPillNew => 'Novo';

  @override
  String get polyPillLive => 'Uživo';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Kripto';

  @override
  String get polyPillEconomy => 'Ekonomija';

  @override
  String get polyPillWorld => 'Svijet';

  @override
  String get polyPillMore => 'Više';

  @override
  String get polySubAll => 'Sve';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 sat';

  @override
  String get polySub4h => '4 sata';

  @override
  String get polySubDaily => 'Dnevno';

  @override
  String get polySubWeekly => 'Tjedno';

  @override
  String get polySubMonthly => 'Mjesečno';

  @override
  String get polySubYearly => 'Godišnje';

  @override
  String get polySubPreMarket => 'Prije otvaranja';

  @override
  String get polySubFutures => 'Futuresi';

  @override
  String get polySubFinance => 'Financije';

  @override
  String get polyPillEsports => 'Esport';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Tehnologija';

  @override
  String get polyPillCulture => 'Kultura';

  @override
  String get polyPillWeather => 'Vrijeme';

  @override
  String get polyPillMentions => 'Spominjanja';

  @override
  String get polyPillElections => 'Izbori';

  @override
  String get polyPillArt => 'Umjetnost';

  @override
  String get polySubTargets => 'Ciljevi';

  @override
  String get polySubInstitutions => 'Institucije';

  @override
  String get polySubIndustry => 'Industrija';

  @override
  String get polySubProtocolMetrics => 'Metrike protokola';

  @override
  String get polySubStocks => 'Dionice';

  @override
  String get polySubEarnings => 'Zarade';

  @override
  String get polySubIndices => 'Indeksi';

  @override
  String get polySubCommodities => 'Robe';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Privatne tvrtke';

  @override
  String get polySubAcquisitions => 'Akvizicije';

  @override
  String get polySubIpos => 'IPO-i';

  @override
  String get polySubFedRates => 'Kamate Feda';

  @override
  String get polySubPredictionMarkets => 'Tržišta predviđanja';

  @override
  String get polySubTreasuries => 'Trezorski zapisi';

  @override
  String get polySubKpis => 'KPI-jevi';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Oborine';

  @override
  String get polySubDrought => 'Suša';

  @override
  String get polySubGlobal => 'Globalno';

  @override
  String get polySubTornadoes => 'Tornada';

  @override
  String get polySubHurricanes => 'Uragani';

  @override
  String get polySubEarthquakes => 'Potresi';

  @override
  String get polySubVolcanoes => 'Vulkani';

  @override
  String get polySubPandemics => 'Pandemije';

  @override
  String get polySportSoccer => 'Nogomet';

  @override
  String get polySportTennis => 'Tenis';

  @override
  String get polySportCricket => 'Kriket';

  @override
  String get polySportBasketball => 'Košarka';

  @override
  String get polySportBaseball => 'Bejzbol';

  @override
  String get polySportFootball => 'Američki nogomet';

  @override
  String get polySportHockey => 'Hokej';

  @override
  String get polySportRugby => 'Ragbi';

  @override
  String get polySportTableTennis => 'Stolni tenis';

  @override
  String get polySportDarts => 'Pikado';

  @override
  String get polySportVolleyball => 'Odbojka';

  @override
  String get polySportHandball => 'Rukomet';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Borilački sportovi';

  @override
  String get polySportMotorsports => 'Moto sportovi';

  @override
  String get polySportCycling => 'Biciklizam';

  @override
  String get polySportChess => 'Šah';

  @override
  String get polyDayTomorrow => 'Sutra';

  @override
  String get polyMoreTitle => 'Sve kategorije';

  @override
  String get polyStatsTitle => 'Statistika';

  @override
  String get polyStatEnds => 'Završava';

  @override
  String get polyStatEnded => 'Završeno';

  @override
  String get polyRulesAndResolution => 'Pravila i razrješenje';

  @override
  String polyCardMoveToday(String move) {
    return '$move danas';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count više';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Tržišta: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Dosadašnji broj';

  @override
  String get polyCountNow => 'Sada';

  @override
  String get polyMapRepublican => 'Republikanci';

  @override
  String get polyMapDemocratic => 'Demokrati';

  @override
  String get polyMapIndependent => 'Nezavisni';

  @override
  String get polyMapNotRepublican => 'Ne republikanci';

  @override
  String get polyMapNotDemocratic => 'Ne demokrati';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikanci vode u $count od $total saveznih država';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokrati vode u $count od $total saveznih država';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Da” vodi u $count od $total saveznih država';
  }

  @override
  String get polyMapNoMarket => 'Nema otvorenog tržišta';

  @override
  String get polyMapChanceOfYes => 'Šansa za „Da”';

  @override
  String get polyMapTapToBuild => 'Dodirni savezne države i složi svoju kartu';

  @override
  String get polyMapMostLikely => 'Najvjerojatnija karta';

  @override
  String get polyMapYourMap => 'Tvoja karta';

  @override
  String get polyMapNoSuchMap => 'Nema tržišta za ovu kartu';

  @override
  String get polyMapBackToMostLikely => 'Natrag na najvjerojatniju kartu';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side na tvojoj karti';
  }

  @override
  String get polyPillWatchlist => 'Popis praćenja';

  @override
  String get polyWatchlistAdd => 'Dodaj na popis praćenja';

  @override
  String get polyWatchlistRemove => 'Ukloni s popisa praćenja';

  @override
  String get hlWatchlistCreate => 'Izradi popis praćenja';

  @override
  String get hlWatchlistCreateHint =>
      'Odaberite tržišta koja pratite. Ulaganje će se otvarati na njima.';

  @override
  String get livestreamInMiniPlayer => 'Reproducira se u mini playeru';

  @override
  String polyLivePossession(String team) {
    return '$team ima loptu';
  }

  @override
  String get polyMomentumTitle => 'Zamah';

  @override
  String polyPressureLabel(String team) {
    return 'Pritisak: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Samo prema tržišnim cijenama: šansa za pobjedu porasla je $points bodova u $minutes min bez promjene rezultata.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Samo prema tržišnim cijenama: šansa za pobjedu porasla je $points bodova u $minutes min bez promjene rezultata, a raste i cijena za Više.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Ranije mape $score';
  }

  @override
  String get polyGameMoneyline => 'Pobjednik';

  @override
  String get polyGameSpread => 'Hendikep';

  @override
  String get polyGameTotal => 'Ukupno';

  @override
  String get polyMoreMarkets => 'Više tržišta';

  @override
  String get polyGroupHalves => 'Poluvremena';

  @override
  String get polyGroupQuarters => 'Četvrtine';

  @override
  String get polySubStreams => 'Prijenosi';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Dok utakmica traje, nalozi čekaju $seconds s prije nego što stignu u knjigu.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Pogodak';

  @override
  String get polyMarkerCorrection => 'Rezultat ispravljen';

  @override
  String get polyMarkerFinal => 'Kraj';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Kraj · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Danas $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Sutra $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Završava danas u $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Završava sutra u $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Počinje za $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Poluvrijeme';

  @override
  String get polyMarkerSecondHalf => '2. poluvrijeme';

  @override
  String get polyMarkerFullTime => 'Kraj utakmice';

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
    return 'Mapa $number osvojena';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (približno vrijeme)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini player';

  @override
  String livestreamOnHost(String host) {
    return 'Uživo na $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Sada se reproducira: $title';
  }

  @override
  String get hlPillTrending => 'U trendu';

  @override
  String get hlKindAll => 'Sve';

  @override
  String get comboCombineTitle => 'Spoji u jednu kombinaciju';

  @override
  String get comboCombineSubtitle =>
      'Jedan iznos. Svaki dio mora dobiti, za veću isplatu.';

  @override
  String get comboStake => 'Iznos';

  @override
  String get comboGettingPrice => 'Dohvaćanje cijene';

  @override
  String get comboPaysIfAllWin => 'Isplaćuje ako svaki dio dobije';

  @override
  String get comboMultiplier => 'Množitelj';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cijena vrijedi $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Osvježavanje cijene';

  @override
  String get comboGetNewPrice => 'Nova cijena';

  @override
  String get comboNoPrice =>
      'Trenutačno nema cijene za ovu kombinaciju. Pokušaj s drugim iznosom ili drugim dijelovima.';

  @override
  String get comboPriceFailed => 'Nije moguće dobiti cijenu. Pokušaj ponovno.';

  @override
  String get comboTooManyPrices =>
      'Zatraženo je previše cijena. Pričekaj minutu i pokušaj ponovno.';

  @override
  String get comboPlace => 'Postavi kombinaciju';

  @override
  String get comboPlaced => 'Kombinacija postavljena';

  @override
  String comboPlacedBody(String amount) {
    return 'Isplaćuje $amount ako svaki dio dobije.';
  }

  @override
  String get comboSettling =>
      'Tvoja kombinacija se namiruje. Nastavit ćemo provjeravati.';

  @override
  String get comboDeclined =>
      'Cijena je povučena prije izvršenja kombinacije. Ništa nije potrošeno.';

  @override
  String get comboPriceChanged =>
      'Cijena se promijenila. Provjeri novu cijenu i ponovno potvrdi.';

  @override
  String get comboStillSettling =>
      'Ranija kombinacija još se namiruje. Pokušaj ponovno za trenutak.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombinacija · dijelova: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Potvrdi kombinaciju (dijelova: $count)';
  }

  @override
  String get stepUpReasonComboClose => 'Potvrdi zatvaranje kombinacije';

  @override
  String get combosTitle => 'Kombinacije';

  @override
  String get comboPotentialPayout => 'Moguća isplata';

  @override
  String get comboEstimatedValue => 'Proc. vrijednost';

  @override
  String get comboEstimateNote =>
      'Procjena iz cijena dijelova. Točna cijena prikazuje se pri zatvaranju.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Namireno $settled od $total dijelova';
  }

  @override
  String get comboLegWon => 'Dobitno';

  @override
  String get comboLegLost => 'Izgubljeno';

  @override
  String get comboLegOpen => 'Otvoreno';

  @override
  String get comboLegVoid => 'Poništeno';

  @override
  String get comboLegs => 'Dijelovi';

  @override
  String get comboChartEstimate => 'Procijenjena vrijednost kroz vrijeme';

  @override
  String get comboChartUnavailable => 'Još nema grafikona za ovu kombinaciju';

  @override
  String get comboClose => 'Zatvori kombinaciju';

  @override
  String comboCloseFor(String amount) {
    return 'Primaš $amount';
  }

  @override
  String get comboCloseExact => 'Točan iznos nakon naknada';

  @override
  String comboClosed(String amount) {
    return 'Kombinacija zatvorena za $amount';
  }

  @override
  String get comboNoBuyers =>
      'Trenutačno nitko ne kupuje ovu kombinaciju. Pokušaj ponovno kasnije.';

  @override
  String comboClaim(String amount) {
    return 'Preuzmi $amount';
  }

  @override
  String get comboLost => 'Ova kombinacija je izgubila';

  @override
  String get hlOrdersEndedTitle => 'Završio Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Otkazano: nije bilo dovoljno margine da ostane otvoren.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Otkazano: mogao je samo smanjiti poziciju koja više ne postoji.';

  @override
  String get hlOrderEndedSibling =>
      'Otkazano: povezani take-profit ili stop-loss je izvršen.';

  @override
  String get hlOrderEndedOiCap =>
      'Otkazano: ovo tržište doseglo je limit otvorenog interesa.';

  @override
  String get hlOrderEndedDelisted =>
      'Otkazano: ovo tržište je uklonjeno s liste.';

  @override
  String get hlOrderEndedLiquidated => 'Otkazano: pozicija je likvidirana.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Otkazano: trgovao bi protiv drugog tvog naloga.';

  @override
  String get hlOrderEndedScheduled => 'Otkazano zakazanim otkazivanjem.';

  @override
  String get hlOrderEndedTriggered =>
      'Aktivirano: cijena je dosegnuta i nalog je poslan.';

  @override
  String get hlOrderEndedRejected => 'Hyperliquid je odbio.';

  @override
  String get hlOrderEndedOther => 'Završio Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin nalog izvršen';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit aktiviran';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss aktiviran';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin okidni nalog poslan';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Tvoja $coin pozicija je likvidirana';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin je $distance od cijene likvidacije ($price). Dodaj marginu ili smanji poziciju.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin financiranje je visoko: tvoja pozicija plaća oko $amount dnevno.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin nalog: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Sljedeće financiranje za $time: plaćaš oko $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Sljedeće financiranje za $time: primaš oko $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin je $distance od tvoje take-profit cijene ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin je $distance od tvoje stop-loss cijene ($price).';
  }

  @override
  String get hlLayerPressure => 'Pritisak kupnje/prodaje';

  @override
  String get hlLayerPressureNote =>
      'Udio kupljenog i prodanog u zadnjih 5 minuta';

  @override
  String get hlLayerBigTrades => 'Velike transakcije';

  @override
  String get hlLayerBigTradesNote =>
      'Neobično velike transakcije otkad si otvorio grafikon';

  @override
  String get hlLayerOi => 'Signal otvorenog interesa';

  @override
  String get hlLayerOiNote =>
      'Prikazuje se nakon 10 minuta na grafikonu, kad se naglo promijeni';

  @override
  String get hlLayerCrowd => 'Razine Predviđanja';

  @override
  String get hlLayerCrowdNote => 'Šansa za dosezanje cijene, iz Predviđanja';

  @override
  String get hlLayerMacro => 'Datumi Feda i inflacije';

  @override
  String get hlLayerMacroNote =>
      'Sljedeća odluka Feda i izvješće o inflaciji u SAD-u';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent do $date';
  }

  @override
  String get hlChartFedDecision => 'Odluka Feda';

  @override
  String get hlChartUsInflation => 'Inflacija u SAD-u';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Otvoreni interes raste: $percent u $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Otvoreni interes pada: $percent u $minutes min';
  }

  @override
  String get hlMarginAdd => 'Dodaj marginu';

  @override
  String get hlMarginRemove => 'Ukloni marginu';

  @override
  String get hlMarginAddExplain =>
      'Više margine udaljava cijenu likvidacije. Uzima se iz tvoje dostupne gotovine.';

  @override
  String get hlMarginRemoveExplain =>
      'Manje margine približava cijenu likvidacije. Vraća se u tvoju dostupnu gotovinu.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Dostupno: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Može se ukloniti: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Poluga nakon';

  @override
  String get hlMarginTooMuch => 'To je više nego što možeš premjestiti.';

  @override
  String get hlMarginAdded => 'Margina dodana';

  @override
  String get hlMarginRemoved => 'Margina uklonjena';

  @override
  String hlMarginStepUp(String coin) {
    return 'Promijeni marginu za $coin';
  }

  @override
  String get hlPositionMoney => 'Tvoj novac u poziciji';

  @override
  String get hlIfYouCloseNow => 'Ako zatvoriš sada';

  @override
  String get hlMargin => 'Margina';

  @override
  String get hlPositionSizeExplain =>
      'Veličina pozicije je iznos kojim upravljaš uz polugu, a ne tvoj novac. Zatvaranjem dobivaš natrag marginu plus dobit ili gubitak.';

  @override
  String get hlLiquidation => 'Likvidacija';

  @override
  String hlLiqAway(String percent) {
    return 'udaljeno $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Nema cijene likvidacije';

  @override
  String get hlMarginModeAdd => 'Dodaj';

  @override
  String get hlMarginModeRemove => 'Ukloni';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Dodaj marginu na $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Ukloni marginu s $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Dodaje $amount iz tvog salda Ulaganja ovoj poziciji.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Vraća $amount iz ove pozicije u tvoj saldo Ulaganja.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Cijena likvidacije mijenja se s $from na $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Tvoj saldo Ulaganja mijenja se s $from na $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Ovo mijenja i polugu i način margine tvoje otvorene $coin pozicije.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin je na limitu otvorenog interesa. Nalozi koji povećavaju poziciju mogu biti odbijeni. Smanjivanje ili zatvaranje i dalje radi.';
  }

  @override
  String get hlRejectTick =>
      'Cijena ne odgovara cjenovnim koracima ovog tržišta. Pokušaj s okruglijom cijenom.';

  @override
  String get hlRejectMinNotional => 'Nalozi moraju vrijediti najmanje 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Ovaj nalog može samo smanjiti poziciju, a povećao bi je. Pozicija je možda već zatvorena.';

  @override
  String get hlRejectPostOnly =>
      'Post-only nalog ne može se odmah izvršiti. Pomakni cijenu dalje od tržišne.';

  @override
  String get hlRejectNoLiquidity =>
      'Po toj cijeni nije bilo druge strane. Pokušaj ponovno ili dopusti veće odstupanje.';

  @override
  String get hlRejectTpsl =>
      'Take-profit ili stop-loss cijena je na pogrešnoj strani trenutne cijene.';

  @override
  String get hlRejectOiCap =>
      'Ovo tržište je na limitu otvorenog interesa, pa je povećanje pozicije pauzirano. I dalje možeš smanjiti ili zatvoriti.';

  @override
  String get hlRejectOracle => 'Ta cijena je predaleko od tržišne cijene.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Izvor';

  @override
  String get portfolioStatVolume => 'Trgovani volumen';

  @override
  String get portfolioStatTrades => 'Transakcije';

  @override
  String get investingDeposit => 'Uplata za Ulaganje';

  @override
  String get predictionsDeposit => 'Uplata za Predviđanja';

  @override
  String get walletActionsTitle => 'Financijsko središte';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent ukupnog iznosa';
  }

  @override
  String get shareHeaderLabel => 'Pošalji prijatelju';

  @override
  String get bragPositionAction => 'Pohvali se ovom pozicijom';

  @override
  String get bragPositionActionSub => 'Kartica s tvojim rezultatom';

  @override
  String get bragPortfolioAction => 'Pohvali se portfeljem';

  @override
  String get bragBarLabel => 'Podijeli i pohvali se';

  @override
  String get bragPortfolioBarLabel => 'Podijeli portfelj';

  @override
  String get bragPnlBarLabel => 'Podijeli dobit';

  @override
  String get bragMyPnl => 'Moja dobit';

  @override
  String bragShareText(String title, String link) {
    return '$title na Kuteu $link';
  }

  @override
  String get bragMyPortfolio => 'Moj portfelj';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count više',
      one: '+$count više',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kod';

  @override
  String get bragSinceYouBought => 'Od kupnje';

  @override
  String get bragAboutIt => 'Pohvali se';

  @override
  String get positionShareCardSub =>
      'Pošalji tržište ili se pohvali rezultatom';

  @override
  String get recoverYourAccountTitle => 'Oporavi svoj račun';

  @override
  String get barNeedAmount => 'Unesi iznos';

  @override
  String get barNeedLowerAmount => 'Smanji iznos';

  @override
  String get barNeedRaiseAmount => 'Povećaj iznos';

  @override
  String get barNeedRecipient => 'Dodaj primatelja';

  @override
  String get barNeedNetwork => 'Odaberi mrežu';

  @override
  String get barNeedCoin => 'Odaberi kovanicu';

  @override
  String get barNeedAddress => 'Zalijepi adresu';

  @override
  String get barNeedValidAddress => 'Provjeri adresu';

  @override
  String get barNeedTick => 'Označi okvir za nastavak';

  @override
  String get barNeedPin => 'Unesi svoj 6-znamenkasti PIN';

  @override
  String get barNeedPinAgain => 'Ponovno unesi PIN';

  @override
  String get barNeedPinCreate => 'Izradi';

  @override
  String get barNeedName => 'Unesi ime';

  @override
  String get barNeedCode => 'Unesi kod';

  @override
  String get barNeedPhrase => 'Unesi svojih 12 riječi';

  @override
  String get passkeyChoiceHaveWallet => 'Već imam novčanik';

  @override
  String get startLogIn => 'Prijava';

  @override
  String get logInChoiceDescription => 'Odaberi kako otvaraš svoj novčanik.';

  @override
  String get logInWithWords => 'Koristi svojih 12 riječi';

  @override
  String get barNeedPublicKey => 'Zalijepi javni ključ';

  @override
  String get barNeedNote => 'Napiši bilješku';

  @override
  String get barNeedFee => 'Odaberi naknadu';

  @override
  String get barNeedPrice => 'Dohvaćanje cijene…';

  @override
  String get barNeedOption => 'Odaberi opciju';

  @override
  String get barNeedWallet => 'Odaberi novčanik';

  @override
  String get barNeedCheckAmount => 'Provjeri iznos';

  @override
  String get barNeedWait => 'Trenutak…';

  @override
  String get searchPredictionsOrManageAi =>
      'Pretraži predviđanja ili upravljaj s AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Pretraži ulaganja ili upravljaj s AI';

  @override
  String get searchOrManageAi => 'Pretraži ili upravljaj s AI';

  @override
  String get connectOwnAiTitle => 'Poveži vlastiti AI';

  @override
  String get connectOwnAiSubtitle =>
      'Neka Claude, ChatGPT ili Grok upravljaju tvojim novčanikom';

  @override
  String get financialHubAndSettings => 'Financijsko središte i postavke';

  @override
  String get portfolioStatsActive => 'Aktivno';

  @override
  String get portfolioStatsHistoric => 'Povijest';

  @override
  String get portfolioStatAtStake => 'Uloženi iznos';

  @override
  String get portfolioProfitLoss => 'Dobit';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Povećaj long poziciju · $amount',
        'other': 'Povećaj short poziciju · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Smanji long poziciju · $amount',
        'other': 'Smanji short poziciju · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zatvori long poziciju',
        'other': 'Zatvori short poziciju',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Okreni u long · $amount',
        'other': 'Okreni u short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Imate long poziciju od $size $coin — ovo je povećava',
        'other': 'Imate short poziciju od $size $coin — ovo je povećava',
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
            'Imate long poziciju od $size $coin — ovo je smanjuje na $remaining $coin',
        'other':
            'Imate short poziciju od $size $coin — ovo je smanjuje na $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Imate long poziciju od $size $coin — ovo je zatvara',
        'other': 'Imate short poziciju od $size $coin — ovo je zatvara',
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
            'Imate long poziciju od $size $coin — ovo je zatvara i otvara short poziciju od $remainder $coin',
        'other':
            'Imate short poziciju od $size $coin — ovo je zatvara i otvara long poziciju od $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija povećana',
        'other': 'Short pozicija povećana',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija smanjena · $size $coin',
        'other': 'Short pozicija smanjena · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija zatvorena',
        'other': 'Short pozicija zatvorena',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Okrenuto u long · $size $coin',
        'other': 'Okrenuto u short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Ukupno ulaganja';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount se prenosi na $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount se vraća s platforme $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nedostupno dok se uravnoteženje ne završi';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Dolazi $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Dodaj $amount u Dolare';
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
    return 'Postavi minimum na $side';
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
    return 'Do minimuma nedostaje $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Povećava tvoj Long',
        'other': 'Povećava tvoj Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · isplaćuje $amount ako dobiješ';
  }

  @override
  String get slipMoveFee => 'Naknada za prijenos';

  @override
  String get slipMoveFromDollars => 'Prijenos iz Dolara';

  @override
  String get slipMoveFromBitcoin => 'Prijenos iz Bitcoina';

  @override
  String get slipMoveFromInvesting => 'Prijenos iz Ulaganja';

  @override
  String get slipMoveFromPredictions => 'Prijenos iz Predviđanja';

  @override
  String get addMoneyToInvestments => 'Dodaj novac u Dolare';

  @override
  String get depositFromSpendingWallet => 'Vaš novčanik za potrošnju';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Vaš novčanik za potrošnju · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Dobijte adresu na koju šaljete dolare';

  @override
  String get portfolioStatOpenPnl => 'Otvorena dobit';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Pošalji $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Premjesti $amount u $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered isporučeno · $remaining preostalo';
  }

  @override
  String get activityPartlyDone => 'Djelomično obavljeno';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount je i dalje na računu $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Vaših $amount je u $balance. Dodirnite da ih prebacite u Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Vaših $amount je u $balance. Slanje nije uspjelo';
  }

  @override
  String get usdReceiveDepositNow => 'Uplati sada';

  @override
  String get usdReceiveFromYourWallet => 'Iz tvog novčanika';

  @override
  String get usdReceiveFromAnotherWallet =>
      'Iz drugog novčanika ili mjenjačnice';

  @override
  String get receiveAnotherCrypto => 'Druga kriptovaluta';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins i druge';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first i $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'U tvoj novčanik';

  @override
  String get usdWithdrawToAnotherWallet => 'U drugi novčanik ili mjenjačnicu';

  @override
  String get usdWithdrawNow => 'Isplati sada';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Dodavanje $amount u Dolare';
  }

  @override
  String get slipStepPreparingPrediction => 'Pripremamo tvoje predviđanje';

  @override
  String get slipStepPreparingOrder => 'Pripremamo tvoj nalog';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Ulaganje $amount na $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Otvaranje $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Traje dulje nego što je očekivano. Malo strpljenja, skoro je gotovo.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Tvojih $amount je u Dolarima. Dodirni za postavljanje.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Dodavanje u Dolare nije uspjelo. Tvoj bitcoin se vraća.';

  @override
  String get slipFundingPriceMoved => 'Cijena se promijenila prebrzo.';

  @override
  String get slipFundingRoundClosed =>
      'Ova runda zatvorila se prije nego što je tvoj novac stigao.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cijena se promijenila na $price dok se tvoj novac prenosio.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Ova runda je završila dok se tvoj novac prenosio. Tvojih $amount je u Predviđanjima.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Tvojih $amount je u Predviđanjima. Dodirni za ponovni pokušaj.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Tvojih $amount je u Ulaganju. Dodirni za ponovni pokušaj.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Dodavanje margine od $amount na $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Tvojih $amount je u Dolarima. Dodirni za dodavanje margine.';
  }

  @override
  String get positionProtectIt => 'Zaštiti je';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Ako $market padne na $price, ova se pozicija zatvara i gubiš $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Ako $market poraste na $price, ova se pozicija zatvara i gubiš $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Ako $outcome izgubi, gubiš $cost; ako pobijedi, dobivaš $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Prebacujemo $amount sa salda $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Prebačeno $amount sa salda $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Prebacujemo $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Prebačeno $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount sa salda $source nije prebačeno';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Ruta $source je zauzeta, idemo preko salda $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Iz salda $source idemo preko salda $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Ruta $source nije dostupna, idemo preko salda $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Iznos je premalen za izravan put iz salda $source, idemo preko salda $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Vaših $amount je u $balance. Nalog nije izvršen';
  }

  @override
  String get moneyStepConverting => 'Pretvaranje u pUSD';

  @override
  String get moneyStepConverted => 'Pretvoreno u pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čekamo da sve stigne',
      two: 'Čekamo da stigne oboje',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sve je stiglo',
      two: 'Oboje je stiglo',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Premještamo $amount1 iz $source1 i $amount2 iz $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Premještamo $amount s $count stanja';
  }

  @override
  String get moneyStepApproving => 'Odobravanje potrošnje';

  @override
  String get moneyStepApproved => 'Potrošnja odobrena';

  @override
  String get moneyStepConfirming => 'Potvrđivanje salda';

  @override
  String get moneyStepConfirmed => 'Saldo potvrđen';

  @override
  String get moneyStepCrediting => 'Knjiženje na saldo za trgovanje';

  @override
  String get moneyStepCredited => 'Knjiženo na saldo za trgovanje';

  @override
  String moneyStepBuying(String amount) {
    return 'Prebacujemo $amount u Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Prebačeno $amount u Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Stiže na saldo Bitcoin';

  @override
  String get moneyStepArrived => 'Stiglo na saldo Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Šaljemo $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Poslano $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'U $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count od $total stiglo';
  }

  @override
  String get moneyJourneyPlaced => 'Postavljeno!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Vraćeno na tvoju $network adresu $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Da ga premjestiš, koristi novčanik poput MetaMaska s istom frazom za oporavak.';

  @override
  String get cctpRefundContactSupport => 'Da ga premjestiš, javi se podršci.';

  @override
  String get portfolioSectionPnlCharts => 'Dobit';

  @override
  String get portfolioSectionBalances => 'Pozicije';

  @override
  String balanceChangePastWeek(String change) {
    return '$change u posljednjih tjedan dana';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change u posljednjih mjesec dana';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change u posljednja 3 mjeseca';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change u posljednjih godinu dana';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change ukupno';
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
  String get balanceNoChangePastWeek =>
      'Bez promjene u posljednjih tjedan dana';

  @override
  String get balanceNoChangePastMonth =>
      'Bez promjene u posljednjih mjesec dana';

  @override
  String get balanceNoChangePast3Months =>
      'Bez promjene u posljednja 3 mjeseca';

  @override
  String get balanceNoChangePastYear =>
      'Bez promjene u posljednjih godinu dana';

  @override
  String balanceNoChangeSince(String date) {
    return 'Bez promjene od $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Bez promjene, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Kretanje vašeg salda prikazat će se ovdje kad budete imali bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Kretanje vašeg salda prikazat će se ovdje kad budete imali dolare';

  @override
  String get chartPeriodPastDay => 'Protekli dan';

  @override
  String get chartPeriodPastWeek => 'Prošli tjedan';

  @override
  String get chartPeriodPastMonth => 'Prošli mjesec';

  @override
  String get chartPeriodPast3Months => 'Prošla 3 mjeseca';

  @override
  String get chartPeriodPastYear => 'Prošla godina';

  @override
  String get chartPeriodAllTime => 'Cijelo vrijeme';

  @override
  String get chartNoChange => 'Bez promjene';

  @override
  String get pnlChartNoHistory =>
      'Tvoja dobit prikazuje se nakon prve pozicije.';

  @override
  String get balanceChartNoHistory =>
      'Povijest stanja počinje tvojom prvom transakcijom.';

  @override
  String get pnlChartEmpty =>
      'Vaša dobit prikazat će se ovdje kad počnete trgovati ili predviđati';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicija',
      few: '$count pozicije',
      one: '$count pozicija',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Dostupno za ulaganje';

  @override
  String get portfolioNoOpenPositions => 'Nema otvorenih pozicija';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares udjela · prosj. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'ulaz $price';
  }

  @override
  String get activityOnItsWay => 'Na putu';

  @override
  String get investingTradfi => 'Tradicionalno';

  @override
  String get purchaseShort => 'Kupi';

  @override
  String get categoryGroupDiscover => 'Otkrij';

  @override
  String get categoryGroupMarkets => 'Tržišta';

  @override
  String get categoryGroupTopics => 'Teme';

  @override
  String get categoryGroupTrendingNow => 'Trenutno popularno';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tržišta',
      few: '$count tržišta',
      one: '$count tržište',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Najaktivnije';

  @override
  String get categoryStatToday => 'danas';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. danas';
  }

  @override
  String categoryAllOf(String group) {
    return 'Sve: $group';
  }

  @override
  String get searchHomeMovingNow => 'Sada u pokretu';

  @override
  String get searchHomeTrendingPredictions => 'Predviđanja u trendu';

  @override
  String get barPickMarketGroup => 'Odaberi skupinu tržišta';

  @override
  String get barPickMarketGroupSub => 'ili zamoli Sala da je pronađe';

  @override
  String get barShareWithFriends => 'Pošalji prijatelju';

  @override
  String get barShareMarketSub => 'Pošalji tržište ili predviđanje';

  @override
  String get barSharePositionSub => 'Pošalji tržište ili svoju poziciju';

  @override
  String get shareTheMarket => 'Pošalji tržište';

  @override
  String get shareTheMarketSub => 'Dobivaju poveznicu da ga pogledaju';

  @override
  String get shareThisPosition => 'Pošalji ovu poziciju';

  @override
  String get shareThisPositionSub => 'Tržište i kako ti ide';

  @override
  String get sendThisPrediction => 'Pošalji ovo predviđanje';

  @override
  String get sendThisInvestment => 'Pošalji ovo ulaganje';

  @override
  String get sendThisPickSub => 'Dobivaju tvoj odabir spreman za postavljanje';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Uloženo';

  @override
  String get portfolioAvailableLabel => 'Dostupno';

  @override
  String get balanceNoHistoryTitle => 'Još nema povijesti stanja';

  @override
  String get balanceNoHistorySub => 'Počinje tvojom prvom transakcijom.';

  @override
  String balanceGoalLevel(int level) {
    return 'Razina $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Drijemež';

  @override
  String get balanceLevelName1 => 'Kute Kovanica';

  @override
  String get balanceLevelName2 => 'Kute Hrpica';

  @override
  String get balanceLevelName3 => 'Kute Podij';

  @override
  String get balanceLevelName4 => 'Kute Aktovka';

  @override
  String get balanceLevelName5 => 'Kute Trezor';

  @override
  String get balanceLevelName6 => 'Kute Toranj';

  @override
  String get balanceLevelName7 => 'Kute Poluge';

  @override
  String get balanceLevelName8 => 'Kute Hrpa';

  @override
  String get balanceLevelName9 => 'Kute Kruna';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Izvan Kute grafikona';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % do $goal';
  }

  @override
  String get balanceGoalsHeading => 'Ciljevi';

  @override
  String get balanceGoalsTab => 'Ciljevi';

  @override
  String get balanceLadderTitle => 'Razine';

  @override
  String balanceLadderFrom(String amount) {
    return 'Od $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Ispod $amount';
  }

  @override
  String get balanceGoalNext => 'Sljedeći cilj';

  @override
  String balanceGoalToGo(String amount) {
    return 'Još $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Sljedeće: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Premjesti $amount u Dolare';
  }

  @override
  String get balanceGoalMovePlain => 'Premjesti u Dolare';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Iza tebe je $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin i dolari zajedno. Sal se pravi da nije ništa.';

  @override
  String get pnlNoHistoryTitle => 'Još nema dobiti';

  @override
  String get pnlByVenue => 'Po platformi';

  @override
  String get portfolioPnlAllVenues => 'Sve';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicija nije na grafikonu (povijest nedostupna)',
      few: '$count pozicije nisu na grafikonu (povijest nedostupna)',
      one: '$count pozicija nije na grafikonu (povijest nedostupna)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Gore $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Dolje $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'U plusu si $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'U minusu si $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Iz zatvorenih pozicija';

  @override
  String get portfolioPnlOnOpen => 'Na otvorenim pozicijama';

  @override
  String get portfolioPnlByProduct => 'Po proizvodu';

  @override
  String get portfolioClosedPositions => 'Zatvorene pozicije';

  @override
  String get portfolioBrowseInvesting => 'Pregledaj ulaganja';

  @override
  String get dollarsStartInvesting => 'Započni ulaganje';

  @override
  String get activityFilterTrades => 'Trgovanja';

  @override
  String get activityFilterPayouts => 'Isplate';

  @override
  String get activityFilterTransfers => 'Prijenosi';

  @override
  String activityRowClosedLong(String coin) {
    return 'Zatvoreno · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Zatvoreno · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Ostvareno ukupno';

  @override
  String get pnlStatUnrealisedAllTime => 'Neostvareno ukupno';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Uloženo: $venue';
  }

  @override
  String get pnlStatWinRate => 'Stopa uspješnosti';

  @override
  String get portfolioAllTime => 'Cijelo vrijeme';

  @override
  String get barWhatIsThis => 'Što je ovo?';

  @override
  String get barReceiveExplainSub => 'Sal objašnjava kako funkcionira primanje';

  @override
  String get barReceiveQuestion =>
      'Objasni mi ovaj zaslon za primanje: QR kod, Lightning adresu, Objedinjeno vs Samo Bitcoin vs Samo Lightning i što znači „Prihvaća i”';

  @override
  String get barScannerLabel => 'Što mogu skenirati?';

  @override
  String get barScannerQuestion =>
      'Što mogu skenirati Kute skenerom: adrese, račune, QR kodove, i što se događa nakon skeniranja?';

  @override
  String get barBackupLabel => 'Zašto sigurnosna kopija?';

  @override
  String get barBackupQuestion =>
      'Zašto napraviti sigurnosnu kopiju novčanika, što je fraza za oporavak i kako je sigurno čuvati?';

  @override
  String get barReceiptLabel => 'Što se ovdje dogodilo?';

  @override
  String get barReceiptQuestion =>
      'Objasni mi ovu potvrdu transakcije: što je premješteno, naknade, status i što znači svaki redak';

  @override
  String get barAskSalSub => 'Pitaj Sala o ovom zaslonu';

  @override
  String get barMoveMoney => 'Premjesti novac';

  @override
  String get barMoveMoneySub => 'pitaj Sala kamo ga poslati';

  @override
  String get barAskWhatNext => 'Pitaj Sala što slijedi';

  @override
  String get barAskAboutKute => 'Pitaj Sala o Kuteu';

  @override
  String get searchHomeRecent => 'Nedavno';

  @override
  String get searchHomeClear => 'Očisti';

  @override
  String get searchScopeTitle => 'Traži u';

  @override
  String get searchShowMore => 'Prikaži više';

  @override
  String get shareSendToAnyone => 'Pošalji bilo kome';

  @override
  String get shareSendToAnyoneSubtitle => 'Poveznica koju preuzimaju u Kuteu';

  @override
  String get shareWhoIsItFor => 'Za koga je?';

  @override
  String get shareFirstNameHint => 'Ime (neobavezno)';

  @override
  String get shareCreateLink => 'Izradi poveznicu';

  @override
  String get shareCreatingLink => 'Izrada poveznice';

  @override
  String get shareCreateFailed =>
      'Nije moguće izraditi poveznicu. Pokušaj ponovno.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount u Bitcoinu';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, šaljem ti $amount preko Kutea. Preuzmi ovdje: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Šaljem ti $amount preko Kutea. Preuzmi ovdje: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, šaljem ti predviđanje na Kuteu: $title: $outcome, $amount. Preuzmi ga: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Šaljem ti predviđanje na Kuteu: $title: $outcome, $amount. Preuzmi ga: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, šaljem ti ulaganje na Kuteu: $title: $outcome, $amount. Preuzmi ga: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Šaljem ti ulaganje na Kuteu: $title: $outcome, $amount. Preuzmi ga: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Poveznica poslana · čeka se da $name preuzme';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Poveznica poslana · čeka preuzimanje';

  @override
  String get shareLinkClaimedReady => 'Preuzeto · spremno za slanje';

  @override
  String get shareLinkPaid => 'Poslano';

  @override
  String get shareLinkCancelled => 'Otkazano';

  @override
  String get shareLinkExpired => 'Isteklo';

  @override
  String get shareLinkCancel => 'Otkaži poveznicu';

  @override
  String get shareLinkCancelFailed =>
      'Nije moguće otkazati poveznicu. Pokušaj ponovno.';

  @override
  String get shareLinkShareAgain => 'Podijeli ponovno';

  @override
  String get sharePendingLinksTitle => 'Poslane poveznice';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name preuzima tvoj iznos od $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Tvoj iznos od $amount je preuzet';
  }

  @override
  String get shareClaimedPromptBody =>
      'Pošalji sada da završiš. Iz novčanika izlazi tek kad potvrdiš.';

  @override
  String get shareSendNow => 'Pošalji sada';

  @override
  String get shareLater => 'Kasnije';

  @override
  String get storageWarningBackupTitle => 'Zapiši svojih 12 riječi';

  @override
  String get storageWarningBackupBody =>
      'Ovaj novčanik nalazi se u ovom pregledniku. Preglednik može izbrisati podatke web-mjesta ako ga ne otvoriš 7 dana. Tvojih 12 riječi jedini je način da ga vratiš.';

  @override
  String get storageWarningHomeScreenTitle => 'Dodaj Kute na početni zaslon';

  @override
  String get storageWarningHomeScreenBody =>
      'Na početnom zaslonu Kute čuva svoje podatke čak i ako ga neko vrijeme ne otvoriš. Otvori izbornik Dijeli i odaberi Dodaj na početni zaslon. Ondje Kute kreće prazan: dodirni Prijava i unesi svojih 12 riječi.';

  @override
  String get storageWarningDockTitle => 'Dodaj Kute u Dock';

  @override
  String get storageWarningDockBody =>
      'U Safariju odaberi Datoteka, zatim Dodaj u Dock. Kute se tada otvara iz Docka kao zasebna aplikacija, odvojeno od Safarija. Kreće prazan: odaberi Prijava i unesi svojih 12 riječi.';

  @override
  String get shareSendFailed =>
      'Slanje nije uspjelo. Kute će ponovno pitati pri sljedećem otvaranju.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender ti šalje $amount';
  }

  @override
  String get claimSomeone => 'Netko';

  @override
  String claimMarketLine(String market) {
    return 'za predviđanje na $market';
  }

  @override
  String get claimButton => 'Preuzmi';

  @override
  String get claimClaiming => 'Preuzimanje';

  @override
  String get claimOnItsWay => 'Na putu';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Stiže kad $sender otvori Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender ti šalje predviđanje';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender ti šalje ulaganje';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Čeka se da $sender pošalje';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount je u tvojim Dolarima';
  }

  @override
  String get claimPlacePrediction => 'Postavi predviđanje';

  @override
  String get claimPlaceInvestment => 'Postavi ulaganje';

  @override
  String get claimOpenMarket => 'Otvori tržište';

  @override
  String get claimAlreadyClaimed => 'Ova poveznica je već preuzeta.';

  @override
  String get claimExpired => 'Ova poveznica je istekla.';

  @override
  String get claimUnavailable => 'Ova poveznica nije dostupna.';

  @override
  String get claimFailed => 'Preuzimanje nije uspjelo. Pokušaj ponovno.';

  @override
  String get claimNeedsWallet =>
      'Tvoj novčanik se još priprema. Pokušaj ponovno za trenutak.';

  @override
  String get shareMarketShareLink => 'Pošalji poveznicu';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Pogledaj ovo na Kuteu: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return 'Šansa $chance %';
  }

  @override
  String get sendRecipientSearchHint =>
      'Ime, telefon ili bilo koja kripto adresa';

  @override
  String get sendRecipientSearchHintNoPhone =>
      'Ime ili bilo koja kripto adresa';

  @override
  String get sendMoveToYourDollars => 'Premjesti u tvoje Dolare';

  @override
  String get sendMoveToYourBitcoin => 'Premjesti na tvoj Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Primatelj: $name';
  }

  @override
  String get sendWhatSubtitle => 'Što šalješ?';

  @override
  String get sendWhatGift => 'Predviđanje ili ulaganje';

  @override
  String get sendDollarsTitle => 'Pošalji dolare';

  @override
  String sendCoinTitle(String coin) {
    return 'Pošalji $coin';
  }

  @override
  String get sendContacts => 'Kontakti';

  @override
  String get sendToAFriend => 'Pošalji prijatelju';

  @override
  String get sendToAFriendSub => 'Preuzimaju u Kuteu, novčanik nije potreban';

  @override
  String get sendDollarsToAFriend => 'Pošalji dolare prijatelju';

  @override
  String get sendSomeoneElse => 'Netko drugi';

  @override
  String get sendAllowContactsInSettings => 'Dopusti kontakte u Postavkama';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute može prikazati samo kontakte koje dopustiš';

  @override
  String get sendNoContactsMatch => 'Nema odgovarajućih kontakata';

  @override
  String get sendContactsSearchHint => 'Pretraži kontakte';

  @override
  String get sendContactsSeeYours => 'Pogledaj svoje kontakte';

  @override
  String get sendContactsSeeYoursSub => 'Šalji prijateljima iz imenika';

  @override
  String sendLinkToPhone(String phone) {
    return 'Pošalji poveznicu na $phone';
  }

  @override
  String get sendBadgeKute => 'Na Kuteu';

  @override
  String get sendBadgeLightning => 'Lightning adresa';

  @override
  String get usdReceiveFromYourBitcoin => 'Iz tvog Bitcoina';

  @override
  String get receiveFromYourDollars => 'Iz tvojih Dolara';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount u Dolarima';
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
    return 'Nije $network adresa';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Pošalji predviđanje ili ulaganje';

  @override
  String get sendPickMarketSub => 'Potraži tržište, zatim odaberi stranu';

  @override
  String get sendPickMarketSearchHint => 'Pretraži predviđanja i ulaganja';

  @override
  String get sendPickMarketNoResults => 'Nema rezultata';

  @override
  String get sendPickSideSub => 'Odaberi stranu koju dobivaju';

  @override
  String get shareSendAgainWhatsApp => 'Pošalji ponovno putem WhatsAppa';

  @override
  String get shareSendAgainSms => 'Pošalji ponovno SMS-om';

  @override
  String get sendToLabel => 'Primatelj';

  @override
  String get predictionsChance => 'šansa';

  @override
  String get actionSoon => 'Uskoro';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Kupi dolare';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ovaj upravitelj lozinki ne može čuvati tvoj Kute novčanik';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Ne podržava ključ koji Kute treba, pa ništa nije stvoreno.';

  @override
  String get passkeyPrfUseApplePasswords =>
      'Koristi Appleovu aplikaciju Lozinke';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Koristi Google Password Manager';

  @override
  String get passkeyPrfPickApplePasswords => 'Odaberi Lozinke kad se zatraži';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Odaberi Google Password Manager kad se zatraži';

  @override
  String get passkeyPrfUsePhraseInstead =>
      'Umjesto toga koristi frazu za oporavak';

  @override
  String get passkeyPrfTryAgain => 'Pokušaj ponovno';

  @override
  String get passkeyPrfSignInTitle =>
      'Ovaj upravitelj lozinki nije vratio tvoj Kute ključ';

  @override
  String get passkeyPrfSignInBody =>
      'Ništa nije promijenjeno. Pokušaj ponovno i odaberi upravitelja lozinki u kojem je tvoj Kute pristupni ključ.';

  @override
  String get passkeyPrfRestoreBody =>
      'Ne podržava ključ koji Kute treba za otvaranje tvog novčanika. Umjesto toga vrati ga frazom za oporavak.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Vrati pomoću fraze za oporavak';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Radi s Appleovom aplikacijom Lozinke';

  @override
  String get passkeyChoiceWorksWithGoogle => 'Radi s Google Password Managerom';

  @override
  String get sendRecipientSendingTo => 'Primatelj';

  @override
  String get sendRecipientChange => 'Promijeni';

  @override
  String get sendOtherContacts => 'Ostali kontakti';

  @override
  String get chartSheetTitle => 'Grafikon';

  @override
  String get chartIndEmaNote => 'Kratkoročni trend koji se brzo okreće';

  @override
  String get chartIndBb => 'Bollingerove vrpce';

  @override
  String get chartIndBbNote => 'Koliko cijena obično oscilira';

  @override
  String get chartIndRsiNote => 'Jesu li kupnja ili prodaja pretjerane';

  @override
  String get chartIndMacdNote => 'Zamah se okreće gore ili dolje';

  @override
  String get chartIndVwapNote =>
      'Prosječna plaćena cijena ponderirana volumenom';

  @override
  String get chartIndVolumeNote => 'Koliko se trgovalo u svakom razdoblju';

  @override
  String get chartReset => 'Vrati zadano';

  @override
  String chartPaneLimit(String name) {
    return '$name je isključen: ispod grafikona stanu dva';
  }

  @override
  String get chartToolCursor => 'Pokazivač';

  @override
  String get chartToolHorizontalLine => 'Vodoravna linija';

  @override
  String get chartToolPriceLine => 'Linija cijene';

  @override
  String get chartPriceLines => 'Linije cijene';

  @override
  String get chartPriceLineNew => 'Nova linija';

  @override
  String get chartPriceLineNewNote => 'Provjerava se samo dok je Kute otvoren';

  @override
  String get chartPriceLineAbove => 'Iznad cijene';

  @override
  String get chartPriceLineBelow => 'Ispod cijene';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Dosegnuto $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin je dosegnuo $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Imate $count linija cijene. Uklonite jednu da biste dodali drugu.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'To je trenutna cijena. Odaberite razinu iznad ili ispod nje.';

  @override
  String get chartPriceLineTooFar =>
      'To je predaleko od cijene. Odaberite bližu razinu.';

  @override
  String get chartPriceLineRemoveTitle => 'Ukloniti ovu liniju cijene?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin na $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Ukloni';

  @override
  String get chartMoreTools => 'Više';

  @override
  String get chartColor => 'Boja';

  @override
  String get chartBlueColor => 'Plava';

  @override
  String get chartLineSolid => 'Puna linija';

  @override
  String get chartLineDashed => 'Isprekidana linija';

  @override
  String get chartExtendLine => 'Produži udesno';

  @override
  String get chartLock => 'Zaključaj';

  @override
  String get chartUnlock => 'Otključaj';

  @override
  String get chartDuplicate => 'Dupliciraj';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Dodirni prvu točku: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Sad dodirni drugu točku.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool ostaje uključen. Dodirni ga za prekid.';
  }

  @override
  String get chartHintLocked => 'Zaključano. Otključaj za pomicanje.';

  @override
  String get chartHintPickToolKeep =>
      'Odaberi alat. Dodirni dvaput da ostane uključen.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Trguje se na $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind kojim se trguje na $venue putem Hyperliquida.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind kojim se trguje na Hyperliquidu.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'perpetualni ugovor na kripto token';

  @override
  String get hlAboutKindStockPerp => 'perpetualni ugovor vezan uz dionicu';

  @override
  String get hlAboutKindCommodityPerp => 'perpetualni ugovor vezan uz robu';

  @override
  String get hlAboutKindIndexPerp => 'perpetualni ugovor vezan uz indeks';

  @override
  String get hlAboutKindFxPerp => 'perpetualni ugovor na valutni par';

  @override
  String get hlAboutKindPreIpoPerp =>
      'perpetualni ugovor na privatnu tvrtku prije njezina IPO-a';

  @override
  String get hlAboutKindRatesPerp => 'perpetualni ugovor na kamatne stope';

  @override
  String get hlAboutKindPerp => 'perpetualni ugovor';

  @override
  String get hlAboutKindSpot => 'spot token';

  @override
  String get hlAboutKindStockSpot => 'spot token koji prati dionicu';

  @override
  String get hlAboutKindCommoditySpot => 'spot token koji prati robu';

  @override
  String get hlAboutKindIndexSpot => 'spot token koji prati indeks';

  @override
  String get receiptAskWhatHappened => 'Što se ovdje dogodilo?';

  @override
  String receiptCardOnSide(String side) {
    return 'Ja sam za $side';
  }

  @override
  String get receiptCardEntryChance => 'Šansa pri mom ulasku';

  @override
  String get receiptCardCashedOut => 'Unovčeno';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Prodano za $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Ne ovaj put';

  @override
  String get receiptCardPaidOut => 'Isplaćeno';

  @override
  String get receiptCardMoved => 'Premješteno';

  @override
  String get receiptEdgeNoBank =>
      'Nijedna banka nije stradala u ovom plaćanju.';

  @override
  String get receiptEdgeSentNext => 'Poslano. Sljedeće.';

  @override
  String get receiptEdgeLanded => 'Stiglo. Bez ispunjavanja obrazaca.';

  @override
  String get receiptEdgeIncoming => 'Na putu je. Strpljenje je značajka.';

  @override
  String get receiptEdgeMoved => 'Isti novac. Bolje mjesto.';

  @override
  String get receiptEdgeStacked => 'Skupio sam još malo.';

  @override
  String get receiptEdgeTookSome => 'Uzeo sam malo sa stola.';

  @override
  String get receiptEdgeLockedIn => 'Odlučeno. Sad čekamo.';

  @override
  String get receiptEdgeOnRecord => 'Moja prognoza. Službeno.';

  @override
  String get receiptEdgeTookWin => 'Uzeo dobit i otišao.';

  @override
  String get receiptEdgeCutIt => 'Presjekao. Idem dalje.';

  @override
  String get receiptEdgeInAndOut => 'Unutra i van.';

  @override
  String get receiptEdgeWrongToday => 'Danas promašaj. Sutra opet.';

  @override
  String get receiptEdgeLesson => 'Lekcija plaćena u cijelosti.';

  @override
  String get receiptEdgeCollected => 'Predvidio. Naplatio.';

  @override
  String get receiptEdgeOpened => 'Unutra. Sad je na tržištu.';

  @override
  String get receiptResult => 'Rezultat';

  @override
  String get categoryFilterPrompt => 'Filtriraj';

  @override
  String activityPaidFrom(String source) {
    return 'Plaćeno s računa $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Plaćeno s računa $first i $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Sljedeći · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset gore ili dolje · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset gore ili dolje · $minutes min';
  }

  @override
  String get sendFrequent => 'Česti';

  @override
  String get sendAllContacts => 'Svi kontakti';

  @override
  String get shareCardReadyTitle => 'Tvoja kartica je spremna';

  @override
  String shareCardToday(String change) {
    return '$change danas';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, za tebe';
  }

  @override
  String get shareCardForYou => 'Za tebe';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, tip za tebe';
  }

  @override
  String get shareCardPickForYou => 'Tip za tebe';

  @override
  String get shareCardInvestmentForYou => 'Ulaganje za tebe';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, ulaganje za tebe';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome pobjeđuje';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'u bitcoinu · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Preuzmi na Kuteu';

  @override
  String get shareEdgeStockEarly => 'Neki od nas kupuju prije naslova.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Gore $change. Nema na čemu.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Tko je slušao, zaradio je.';
  }

  @override
  String get shareEdgeStockDiscount => 'Popust, ne katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Kupujem dok ti paničariš.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance kaže: prerano, ne pogrešno.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance mase griješi.';
  }

  @override
  String get shareEdgePredictionDare => 'Uzmi drugu stranu. Usudi se.';

  @override
  String get shareEdgePredictionPolitics =>
      'Ankete su mišljenja. Ovo je novac.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome ili ništa.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Potroši pametno. Ili nemoj.';

  @override
  String get shareEdgeMoneyFlex => 'Shvati ovo kao flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Besplatni bitcoin. Rijedak prizor.';

  @override
  String get shareEdgeBragPattern => 'Nije sreća. Prepoznavanje uzoraka.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, a ti još skrolaš.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Duboko u minusu, i dalje trgujem.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Izgradnja karaktera, po $amount.';
  }

  @override
  String get shareEdgePatience => 'Strpljenje je pozicija.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Šansa za $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount na $outcome';
  }

  @override
  String get bragMyPosition => 'Moja pozicija';

  @override
  String get shareCardOutcomeYes => 'Da';

  @override
  String get shareCardOutcomeNo => 'Ne';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, danas raste $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, danas pada $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implicirana cijena $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price po barelu';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price po unci';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: šanse $chance prema tržištima';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Šanse prema tržištima: $chance';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorit: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorit: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance za pobjedu';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return 'Šansa da se dogodi: $chance';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: šansa $chance';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return 'Šansa da se dogodi: $chance';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: šansa $chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance kaže da';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance kaže ne';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: šansa $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, prijatelj ti je poslao';
  }

  @override
  String get claimCardFromFriend => 'Prijatelj ti je poslao';

  @override
  String claimCardPickNamed(String name) {
    return '$name, prijatelj ti je poslao tip';
  }

  @override
  String get claimCardPick => 'Prijatelj ti je poslao tip';

  @override
  String get claimCardTapClaim => 'Tvoje je. Dodirni Preuzmi.';

  @override
  String get bragWonCaps => 'Pogođeno';

  @override
  String bragWonFrom(String entry) {
    return 'Dobiveno, ulaz po $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Plaćeno $paid · Isplaćeno $payout';
  }

  @override
  String get bragWonAction => 'Pohvali se ovim dobitkom';

  @override
  String get bragEdgeWonReceipts => 'Riješeno. Dokazi u prilogu.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Ulaz po $entry. Dobro je ostarjelo.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount za točnu procjenu.';
  }

  @override
  String get challengeToggle => 'Izazovi';

  @override
  String get challengeToggleSub => 'Izazovi ih da uzmu drugu stranu';

  @override
  String get challengeCaps => 'Izazivam te';

  @override
  String challengeCapsNamed(String name) {
    return '$name, izazivam te';
  }

  @override
  String get challengeCapsRecipient => 'Prijatelj te izaziva';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, izazov za tebe';
  }

  @override
  String get challengeMySide => 'Moja strana';

  @override
  String get challengeFriendSide => 'Prijatelj';

  @override
  String get challengeYourSide => 'Tvoja strana?';

  @override
  String challengeStake(String amount) {
    return '$amount za igru, častim ja';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Ja sam za $side. Misliš da griješim? Uzmi drugu stranu.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Kažem $side. Usudiš se?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Dokaži da griješim.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Moj izbor: $side. Ti si na potezu.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Bez skrivenih uvjeta. Provjereno.';

  @override
  String get shareEdgeMoneyMakeItText => 'Novac, ali kao poruka.';

  @override
  String get shareEdgeMoneyLowBar => 'Brže od banke. Letvica je niska.';

  @override
  String get shareEdgeMoneyNoForms => 'Bez obrazaca. Bez čavrljanja.';

  @override
  String get shareEdgeMoneyActNatural => 'Iznenađenje. Ponašaj se normalno.';

  @override
  String get shareEdgeMoneyInAdvance => 'Nema na čemu. Unaprijed.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, bez pitanja.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Poklon, ne pozajmica. Vjerojatno.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Nemoj sve potrošiti odjednom.';

  @override
  String get shareEdgeMoneyGetUsed => 'Nemoj se naviknuti.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Poslano s ljubavlju. I malo ega.';

  @override
  String get shareEdgeMoneyNoBank => 'Banku nitko nije pitao.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Rukovati strpljivo.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Skupljaj odgovorno.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Bez predavanja.';

  @override
  String get shareEdgeMoneyTinySats => 'Mali satsi. Velika odgovornost.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitalni dolari. Isti dolari.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Gotovina, samo bez kuverte.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolari. Bez tečaja s aerodroma.';

  @override
  String get shareEdgePickScreenshot => 'Moja prognoza. Uslikaj ekran.';

  @override
  String get shareEdgePickSaidFirst => 'Rubrika: prvo čuto od mene.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Konačan odgovor.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Nije savjet. Samo čvrst stav.';

  @override
  String get shareEdgePickDidReading => 'Zadaća odrađena. Uglavnom.';

  @override
  String get shareEdgePickToldYouSo => 'Čuvam ovo za „rekoh ti”.';

  @override
  String get shareEdgePickConviction => 'Uvjerenje mi lijepo stoji.';

  @override
  String get shareEdgePickNotFree => 'Mišljenja su besplatna. Ovo nije.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount kaže $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Malo drame. Puno uvjerenja.';

  @override
  String get shareEdgePickInsufferable =>
      'Ako pogodim, neću biti za podnijeti.';

  @override
  String get shareEdgePickRevolutionary => 'Biram favorita. Revolucionarno.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance se slaže. Pametna ekipa.';
  }

  @override
  String get shareEdgePickSafePick => 'Siguran izbor. I dalje izbor.';

  @override
  String get shareEdgePickWithOdds => 'Slijedim izglede. Šokantno.';

  @override
  String get shareEdgePickOnPurpose => 'Autsajder. Namjerno.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Samo $chance to vidi. Meni paše.';
  }

  @override
  String get shareEdgePickLongShot => 'Mala šansa. Bez dugih objašnjenja.';

  @override
  String get shareEdgePickContrarian => 'Protiv struje. Svjesno.';

  @override
  String get shareEdgeTopicDebates => 'Debate su buka. Šanse nisu.';

  @override
  String get shareEdgeTopicCoach => 'Danas su svi izbornici.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilnost uključena. Bez doplate.';

  @override
  String get shareEdgeTopicMinutes => 'Pročitaj zapisnik. Cijeli.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Izaberi stranu. Ili samo gledaj.';

  @override
  String get shareEdgeMarketHasOdds => 'Mišljenja su džaba. Ovo ima brojke.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Svi su stručnjaci dok se ne riješi.';

  @override
  String get shareEdgeMarketGroupChat => 'Za grupni chat: evo šansi.';

  @override
  String get shareEdgeMarketHotTakes => 'Vruće teze? Šanse su u prilogu.';

  @override
  String get shareEdgeMarketJustMarket => 'Nije savjet. Samo tržište.';

  @override
  String get shareEdgeMarketOddsMove => 'Šanse se mijenjaju. Pitanje ne.';

  @override
  String get shareEdgeMarketYourCall => 'Ti odlučuješ. Bez pritiska.';

  @override
  String get shareEdgeMarketDiscuss => 'Raspravi. Ali mirno.';

  @override
  String get shareEdgeMarketWhereLand => 'Na kojoj si ti strani?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance kaže $side. Komentari?';
  }

  @override
  String get shareEdgeMarketHarder => 'Da ili ne. Teže nego što zvuči.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Jedno pitanje. Dva odgovora.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance nije jamstvo.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Lako pitanje. Složeni osjećaji.';

  @override
  String get shareEdgeMarketLikely => 'Vjerojatno nije sigurno.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader vodi. Ništa nije gotovo.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance nije krunidba.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graf kaže $leader. Povijest: polako.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Danas favorit. Pitaj opet sutra.';

  @override
  String get shareEdgeMarketCrowdedField => 'Gužva na startu. Jedan odgovor.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader na $chance. Ostani na vezi.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Vodstvo nije pobjeda.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, ne gotova stvar.';

  @override
  String get shareEdgeMarketUpsets => 'Iznenađenja se događaju. I favoriti.';

  @override
  String get shareEdgeMarketGameDecides => 'Odlučuje teren. Ne komentari.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Šanse ne igraju utakmicu.';

  @override
  String get shareEdgeMarketScoreboard => 'Pričaj sad. Rezultat poslije.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Samo izvoli.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Za $side sam. Ovo je upozorenje.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Priče su jeftine. Biraj.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Strah te? Razumljivo.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Osim ako znaš bolje.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Za $side sam. Tvoj red da griješiš.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, i nije mi žao.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Biram $side. Druga strana je tvoja.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Uvjeri me u suprotno.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Vidimo se kad se riješi.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Za $side sam. Donesi dokaze.';
  }

  @override
  String get shareEdgeStockJustChart => 'Nije savjet. Samo graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafove nije briga za osjećaje.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Možda ti zvuči poznato.';
  }

  @override
  String get shareEdgeStockActNormal => 'Danas zeleno. Ponašaj se normalno.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Smiri se. To je samo $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nije bilo očito. Osim meni.';

  @override
  String get shareEdgeStockTomorrow => 'Danas gore. Sutra nije moj problem.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name u zelenom. Dobro izgleda.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graf gore. Ego miran.';

  @override
  String get shareEdgeStockDontClap => 'Ne plješći. Samo gledaj.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dvoznamenkasto. Dopuštam.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Gore $change. Kako su shortovi?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Danas crveno. Mirno kao uvijek.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Dolje $change. Gledaj širu sliku.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Pad? Normalno. Panika nije obavezna.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Dolje $change. Razvoj lika.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Pad, a ne filmski obrat.';

  @override
  String get shareEdgeStockStillHere => 'Danas dolje. I dalje tu.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilnost: radi kako treba.';

  @override
  String get shareEdgeStockBadDay => 'Svaki graf ima loš dan.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Dolje $change. Duboko udahni.';
  }

  @override
  String get shareEdgeStockRiveting => 'Ništa se nije dogodilo. Napeto.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Ravan dan. Dosadno je podcijenjeno.';

  @override
  String get shareEdgeStockSideways => 'I postrance je smjer.';

  @override
  String get shareEdgeStockSuspicious => 'Danas bez drame. Sumnjivo.';

  @override
  String get shareEdgeStockNap => 'Graf je malo odrijemao.';

  @override
  String get shareEdgeStockPaintDry => 'Gledam boju kako se suši. Stručno.';

  @override
  String get shareEdgeStockUnchanged => 'Bez promjene. Bez brige.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short. Bez stresa.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ne raste baš sve.';

  @override
  String get shareEdgeStockGravity => 'I gravitacija je strategija.';

  @override
  String get shareEdgeStockShortHype => 'Shortam hype. Pristojno.';

  @override
  String get shareEdgeStockShortContrarian => 'Protiv struje, s grafom.';

  @override
  String get shareEdgeStockFlipSide => 'Netko mora uzeti drugu stranu.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Dolje $change. Po planu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Danas gore. Mogu čekati.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Tiho u plusu.';

  @override
  String get shareEdgeBragGreenSuits => 'Zelena mi stoji.';

  @override
  String get shareEdgeBragCopyMe => 'Objašnjenje? Pa da me kopiraš?';

  @override
  String get shareEdgeBragHumbleWorking => 'Skromnost? Radim na tome.';

  @override
  String get shareEdgeBragNotVibes => 'Rezultati, a ne vajb.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Bez iznenađenja. Blago zadovoljstvo.';

  @override
  String get shareEdgeBragNotAPromise => 'Prošli rezultati. Nije obećanje.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Uslikaj prije nego se promijeni.';

  @override
  String get shareEdgeBragMainCharacter => 'Energija glavnog lika.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Sad neću biti za podnijeti.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Ovako izgleda moj mir.';

  @override
  String get shareEdgeBragAllegedly => 'Velik broj. Mali ego. Navodno.';

  @override
  String get shareEdgeBragStillAWin => 'Mala pobjeda. Ipak pobjeda.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Polako se daleko stiže.';
  }

  @override
  String get shareEdgeBragModest => 'Skromno. Kao i ja.';

  @override
  String get shareEdgeBragHumbled => 'Lekcija poniznosti. Privremena.';

  @override
  String get shareEdgeBragRedPhase => 'Crveno je samo faza.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Minus $amount. Lekcije uključene.';
  }

  @override
  String get shareEdgeBragNotOut => 'U minusu, ne i izvan igre.';

  @override
  String get shareEdgeBragGrowth => 'Objavljujem gubitke. To je rast.';

  @override
  String get shareEdgeBragHumbleEra => 'Ovo je moja era poniznosti.';

  @override
  String get shareEdgeBragOnTheChin => 'Udarac primljen. Elegantno.';

  @override
  String get shareEdgeBragNotMyBest => 'Nije mi najbolji potez. Ni zadnji.';

  @override
  String get shareEdgeBragDignified => 'Crveno, ali dostojanstveno.';

  @override
  String get shareEdgeBragTuition => 'Gubici su školarina.';

  @override
  String get shareEdgeBragNetCalm => 'Neto nula. Neto mir.';

  @override
  String get shareEdgeBragBalanced => 'Ravno. Savršeno uravnoteženo.';

  @override
  String get shareEdgeBragDidntPanic => 'Bez dobitka. Bez gubitka. Bez panike.';

  @override
  String get shareEdgeBragUndefeated => 'Nula: i dalje neporažena.';

  @override
  String get shareEdgeBragWithStyle => 'Postrance, sa stilom.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nema se što vidjeti. Ipak dijelim.';

  @override
  String get shareEdgeBragSteadyHands => 'Ravna crta. Mirne ruke.';

  @override
  String get shareEdgeBragBlinked => 'Tržište je trepnulo. Ja nisam.';

  @override
  String get shareEdgeBragEvenTemper => 'Mirno. Kao moja narav.';

  @override
  String get shareEdgeBragNoDrama => 'Nula drame. Nula promjene.';

  @override
  String get bragEdgeWonToldPolitely => 'Rekoh ti. Pristojno.';

  @override
  String get bragEdgeWonNormal => 'U pravu. Ponašam se normalno.';

  @override
  String get bragEdgeWonMyFavour => 'Riješeno u moju korist.';

  @override
  String get bragEdgeWonPaysSometimes => 'Biti u pravu se isplati. Ponekad.';

  @override
  String get bragEdgeWonAgreed => 'Tržište se složilo. Na kraju.';

  @override
  String get bragEdgeWonMySide => 'Moja strana je odradila svoje.';

  @override
  String get bragEdgeWonThenPayout => 'Strpljenje, pa isplata.';

  @override
  String get bragEdgeWonNoNotes => 'Bez primjedbi.';

  @override
  String get bragEdgeWonFutureSelf => 'Spremljeno za buduće ja.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Prvo rano, onda točno.';

  @override
  String get bragEdgeWonCollecting => 'Tiho naplaćujem.';

  @override
  String get bragEdgeWonNotSurprised => 'Mogu glumiti iznenađenje. Ali neću.';

  @override
  String get receiptEdgeSentNoHold => 'Poslano. Bez glazbe na čekanju.';

  @override
  String get receiptEdgeSentBeforeBank => 'Gotovo prije otvaranja banke.';

  @override
  String get receiptEdgeSentDrama => 'Novac krenuo. Drama nije.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunde, ne radni dani.';

  @override
  String get receiptEdgeSentThankLater => 'Poslano. Zahvali mi kasnije.';

  @override
  String get receiptEdgeSentEfficient => 'Velikodušno i učinkovito.';

  @override
  String get receiptEdgeSentOneTap => 'Jedan dodir. Bez obrazaca.';

  @override
  String get receiptEdgeSentPaidUp => 'Plaćeno. Idemo dalje.';

  @override
  String get receiptEdgeSentAdult => 'Podmireno. Kao odrasla osoba.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, otišlo u sekundi.';
  }

  @override
  String get receiptEdgeSentSaga => 'Slanje novca ne treba biti saga.';

  @override
  String get receiptEdgeReceivedCasual => 'Stigla lova. Glumim ležernost.';

  @override
  String get receiptEdgeReceivedNoted => 'Primljeno. Zabilježeno. Cijenjeno.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount u džepu. Nonšalantno.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Stiglo prije poruke zahvale.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Novac stigao. Raspoloženje raste.';

  @override
  String get receiptEdgeReceivedGrace => 'Primljeno. S klasom.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Nije trebalo ni dvaput pitati.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Izvanredni dan plaće.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Stiglo. Bez banke između.';

  @override
  String get receiptEdgeReceivedCompliments => 'Primam komplimente i uplate.';

  @override
  String get receiptEdgeIncomingAlmost => 'Samo što nije. Ne stoj nad tim.';

  @override
  String get receiptEdgeIncomingLoading => 'Učitava se. Bez panike.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Na putu je. Osvježavanje ne pomaže.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Na putu je. Ne provjeravam.';

  @override
  String get receiptEdgeIncomingPending => 'Na čekanju. Kao sve dobre stvari.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Stiže. Način strpljenja: uključen.';

  @override
  String get receiptEdgeIncomingSnacks => 'Na putu. Grickalice nisu uključene.';

  @override
  String get receiptEdgeIncomingMinute => 'Dobre stvari malo potraju.';

  @override
  String get receiptEdgeIncomingMotion => 'Novac u pokretu.';

  @override
  String get receiptEdgeIncomingWatched => 'Uplata koju gledaš nikad ne stiže.';

  @override
  String get receiptEdgeMovedFurniture => 'Premještam namještaj.';

  @override
  String get receiptEdgeMovedDidntLose => 'Premješteno. Ne izgubljeno.';

  @override
  String get receiptEdgeMovedPockets => 'Lijevi džep, desni džep.';

  @override
  String get receiptEdgeMovedRelocated => 'Novac, preseljen.';

  @override
  String get receiptEdgeMovedNewRoom => 'Isti vlasnik. Nova soba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Pospremanje, ali za novac.';

  @override
  String get receiptEdgeMovedShuffle => 'Strateška rokada.';

  @override
  String get receiptEdgeMovedGrownUp => 'Premještam novac kao odrasla osoba.';

  @override
  String get receiptEdgeMovedOrganised => 'Organizirano. Nakratko.';

  @override
  String get receiptEdgeMovedTidying => 'Samo malo pospremam.';

  @override
  String get receiptEdgeMovedAllocating => 'Raspoređujem. Vrlo mirno.';

  @override
  String get receiptEdgeBoughtOverthink => 'Bez previše razmišljanja.';

  @override
  String get receiptEdgeBoughtPile => 'Dodano na hrpu.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tiho gomilanje.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nitko nije znao. Do sad.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kupujem, ne tempiram.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount uvjerenja.';
  }

  @override
  String get receiptEdgeBoughtPatience =>
      'Prvi korak: kupi. Drugi: strpljenje.';

  @override
  String get receiptEdgeBoughtNoise => 'Kupujem. Ignoriram buku.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Kupljeno. Nastavljam dan.';

  @override
  String get receiptEdgeBoughtShoes => 'Neki kupuju tenisice.';

  @override
  String get receiptEdgeSoldKeptCool => 'Malo prodano. Živci na mjestu.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Pretvoreno. Bez žaljenja. Zasad.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Prodano. Cijenu više ne gledam.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likvidnost: osigurana.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Novac uzet. Drama ostavljena.';

  @override
  String get receiptEdgeSoldSleeping => 'Prodano. Spavam mirno.';

  @override
  String get receiptEdgeSoldCashPosition => 'I gotovina je pozicija.';

  @override
  String get receiptEdgeSoldDeliberately => 'Prebačeno u gotovinu. Namjerno.';

  @override
  String get receiptEdgeSoldPressed => 'Gumb za prodaju: pritisnut. Mirno.';

  @override
  String get receiptEdgeSoldLittleCash => 'Malo gotovine nikad nije škodilo.';

  @override
  String get receiptEdgePredictedCommitted => 'Odlučeno. Uglavnom.';

  @override
  String get receiptEdgePredictedHardPart => 'Čekanje je najteži dio.';

  @override
  String get receiptEdgePredictedSkin => 'Mišljenje, sad podržano novcem.';

  @override
  String get receiptEdgePredictedNails => 'Gotovo. Nokti još cijeli.';

  @override
  String get receiptEdgePredictedTookSide => 'Strana izabrana. Hladna glava.';

  @override
  String get receiptEdgePredictedJustMySide => 'Nije savjet. Samo moja strana.';

  @override
  String get receiptEdgePredictedResolution => 'Vidimo se kad se riješi.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount na $side. To je to.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Unutra. Gore. Van.';

  @override
  String get receiptEdgeUpEgo => 'Dobit uzeta. Ego ostavljen.';

  @override
  String get receiptEdgeUpWhileGreen => 'Izlaz dok je bilo zeleno.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Znati kad otići je vještina.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Kraj priče.';
  }

  @override
  String get receiptEdgeUpBooked => 'Proknjiženo.';

  @override
  String get receiptEdgeUpNoEncore => 'Zeleni izlaz. Bez bisa.';

  @override
  String get receiptEdgeUpGreed => 'Pohlepa nije strategija.';

  @override
  String get receiptEdgeUpDiscipline => 'Izlaz u plusu. Rijetka disciplina.';

  @override
  String get receiptEdgeUpWinIsWin => 'Pobjeda je pobjeda.';

  @override
  String get receiptEdgeDownDignity => 'Gubitak rezan. Dostojanstvo ne.';

  @override
  String get receiptEdgeDownExits => 'I izlazak je vještina.';

  @override
  String get receiptEdgeDownQuick => 'Krivo, ali barem brzo.';

  @override
  String get receiptEdgeDownLessonKept => 'Rano van. Lekcija ostaje.';

  @override
  String get receiptEdgeDownStubborn => 'Bolje van nego tvrdoglavo.';

  @override
  String get receiptEdgeDownTookL => 'Poraz primljen. Račun sačuvan.';

  @override
  String get receiptEdgeDownNotMyDay => 'Zatvoreno. Nije moj dan.';

  @override
  String get receiptEdgeDownZeroTears => 'Crveni izlaz. Nula suza.';

  @override
  String get receiptEdgeDownHalfSkill => 'Priznati je pola vještine.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Školarina plaćena.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Tamo i natrag. Bez suvenira.';

  @override
  String get receiptEdgeFlatWiser => 'Opet na startu. S više iskustva.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nula dobit. Nula stresa.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ni luk jeo, ni luk mirisao.';

  @override
  String get receiptEdgeFlatShrugged => 'Tržište je slegnulo ramenima. I ja.';

  @override
  String get receiptEdgeFlatStory => 'Neto rezultat: priča.';

  @override
  String get receiptEdgeLostNextQuestion => 'Sljedeće pitanje.';

  @override
  String get receiptEdgeLostRudely => 'Tržište se nije složilo. Grubo.';

  @override
  String get receiptEdgeLostHumour => 'Jedan promašaj. Humor ostaje.';

  @override
  String get receiptEdgeLostCompany => 'Krivo, ali u dobrom društvu.';

  @override
  String get receiptEdgeLostOnMe => 'Ta ide na moj račun.';

  @override
  String get receiptEdgeLostConfidence => 'Lakši novčanik. Isto samopouzdanje.';

  @override
  String get receiptEdgeLostWrongly => 'Točno predviđeno. Obrnuto.';

  @override
  String get receiptEdgeLostGraceful => 'Gubiti s klasom je flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Šanse su bile šanse.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Idem dalje. Zapravo, već jesam.';

  @override
  String get receiptEdgeLostUpLesson => 'Prognoza manje. Lekcija više.';

  @override
  String get receiptEdgePaidResolved => 'Riješeno. Primljeno.';

  @override
  String get receiptEdgePaidNormal => 'Isplata stigla. Ponašam se normalno.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, isplaćeno u cijelosti.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Isplata. Sponzor: točna procjena.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozicija otvorena. Puls normalan.';

  @override
  String get receiptEdgeOpenedCalmly => 'Mirno unutra. Mirno i van.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Ulaz po $price. Zabilježeno.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Unutra. Ne osvježavam svaku minutu.';

  @override
  String get receiptEdgeOpenedSized => 'Uvjerenje, odgovorno odmjereno.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nije savjet. Samo moja pozicija.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Graf i ja se razumijemo.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Moj ulaz. Moj problem.';

  @override
  String get receiptEdgeOpenedEither => 'Gore ili dolje. Bez panike.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, moj izbor: $outcome na $title. Uzmi drugu stranu ili mi se pridruži. $amount častim ja: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Moj izbor: $outcome na $title. Uzmi drugu stranu ili mi se pridruži. $amount častim ja: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Uzmi drugu stranu';

  @override
  String get claimChallengeSameSide => 'Ista strana kao prijatelj';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Tvoj prijatelj je za $outcome';
  }

  @override
  String get activityLatest => 'Najnovije';

  @override
  String get activityEarlier => 'Ranije';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader vodi · $chance';
  }

  @override
  String get predictAboveTarget => 'iznad cilja';

  @override
  String get predictBelowTarget => 'ispod cilja';

  @override
  String get sendAPrediction => 'Pošalji predviđanje';

  @override
  String get sendAnInvestment => 'Pošalji ulaganje';

  @override
  String get sendAPredictionSub => 'Dobivaju predviđanje koje odabereš';

  @override
  String get sendAnInvestmentSub => 'Dobivaju ulaganje koje odabereš';

  @override
  String get sendPickOutcomeSub => 'Odaberi ishod koji dobivaju';

  @override
  String get sendPickAmountSub => 'Koliko dobivaju?';

  @override
  String get sendToAFriendLabel => 'Prijatelju';

  @override
  String get sendPickRowSub => 'Ili ulaganje. Potraži tržište, odaberi stranu';

  @override
  String get chartSheetChartType => 'Vrsta grafikona';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Zamah';

  @override
  String get chartGroupVolatility => 'Volatilnost';

  @override
  String get chartGroupDisplay => 'Prikaz';

  @override
  String get chartLogScaleNote => 'Isti % pomak, ista visina';

  @override
  String get chartYourTrades => 'Tvoje transakcije';

  @override
  String get chartYourTradesNote => 'Tvoje kupnje i prodaje ovdje';

  @override
  String get chartIndSmaNote => 'Dugoročni trend koji se sporo okreće';

  @override
  String get chartIndStNote => 'Pomični stop koji se okreće s trendom';

  @override
  String get chartIndSrsiNote => 'Brze izmjene prekupljenosti i preprodanosti';

  @override
  String get chartIndAtrNote => 'Koliko se jedno razdoblje obično pomakne';

  @override
  String get chartIndIchimokuNote => 'Trend i razine u jednom oblaku';

  @override
  String get chartIndPivotNote => 'Današnje razine iz jučerašnjeg raspona';

  @override
  String get chartIndAdxNote => 'Koliko je trend snažan';

  @override
  String get chartIndObvNote => 'Podržava li volumen kretanje';

  @override
  String get chartIndVp => 'Profil volumena';

  @override
  String get chartIndVpNote => 'Cijene na kojima se najviše trgovalo';

  @override
  String chartPriceLimit(String name) {
    return '$name je isključen: na cijenu stanu četiri';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Postavke za $name';
  }

  @override
  String get chartParamLength => 'Duljina';

  @override
  String get chartParamFast => 'Brza';

  @override
  String get chartParamSlow => 'Spora';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Množitelj';

  @override
  String get chartParamRsiLength => 'Duljina RSI-ja';

  @override
  String get chartParamStochLength => 'Duljina stohastike';

  @override
  String get chartParamSmoothK => 'Izglađivanje %K';

  @override
  String get chartParamSmoothD => 'Izglađivanje %D';

  @override
  String get chartParamRows => 'Redovi';

  @override
  String get chartParamSmoothing => 'Zaglađivanje';

  @override
  String get chartParamConversion => 'Linija konverzije';

  @override
  String get chartParamBase => 'Bazna linija';

  @override
  String get chartParamSpanB => 'Raspon B';

  @override
  String get chartParamDisplacement => 'Pomak';

  @override
  String get polyPeriodMatch => 'Utakmica';

  @override
  String get polyPeriodFullGame => 'Cijela utakmica';

  @override
  String polyPeriodGame(int number) {
    return 'Igra $number';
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
  String get polyPeriodFirstHalf => '1. poluvrijeme';

  @override
  String get polyPeriodSecondHalf => '2. poluvrijeme';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. trećina';
  }

  @override
  String get polyPeriodFirstFive => 'Prvih 5 izmjena';

  @override
  String get polyPeriodFirstInning => '1. izmjena';

  @override
  String get polyLineSetHandicap => 'Hendikep setova';

  @override
  String get polyLineTotalGames => 'Ukupno igara';

  @override
  String get polyLineTotalSets => 'Ukupno setova';

  @override
  String get polyLineTotalKills => 'Ukupno ubojstava';

  @override
  String get polyLineTotalRounds => 'Ukupno rundi';

  @override
  String get polyLineDuration => 'Trajanje';

  @override
  String get polyLineTeamTotals => 'Ukupno po momčadi';

  @override
  String get polyLinePlayers => 'Igrači';

  @override
  String polyLinesNotTrading(int count) {
    return 'Još se ne trguje · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Riješeno · $count';
  }

  @override
  String get polySideOver => 'Više';

  @override
  String get polySideUnder => 'Manje';

  @override
  String get sendPickCardSub => 'Odaberi tržište, stranu i iznos';

  @override
  String get sendPredictionCta => 'Pošalji predviđanje';

  @override
  String get sendInvestmentCta => 'Pošalji ulaganje';

  @override
  String get sendPickYourFriend => 'Tvoj prijatelj';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who dobiva $amount na $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side uz $chance';
  }

  @override
  String get sendPickHowItWorks => 'Preuzme ga i postavi jednim dodirom';

  @override
  String get shareCardPredictionForYou => 'Predviđanje za tebe';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, predviđanje za tebe';
  }

  @override
  String get slipShareEnterAmount => 'Unesi iznos za slanje';

  @override
  String slipShareMinimum(String amount) {
    return 'Unesi barem $amount za slanje';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Može se poslati samo Da na $outcome. Prebaci na Da da ga pošalješ.';
  }

  @override
  String get sendPickMarketHow =>
      'Pronađi tržište, odaberi stranu i iznos, pa dodirni Sala za slanje';

  @override
  String slipSendCta(String amount, String side) {
    return 'Pošalji $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Može se poslati samo Da na $outcome';
  }

  @override
  String get sendPickChipFriend => 'Šalješ prijatelju';

  @override
  String get sendPickSearchHint => 'Pretraži predviđanja i ulaganja';

  @override
  String get sendPickSheetTitle => 'Odaberi poklon';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Odaberi poklon za primatelja: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Primatelj: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Pošalji $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Odaberi ishod';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Kupuješ ti, a dobiva $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Kupuješ za prijatelja';

  @override
  String get inviteCardCaps => 'Pozvan si';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount popusta';
  }

  @override
  String get inviteCardFees => 'na Kute naknade';

  @override
  String get inviteCardJoin => 'Pridruži mi se na Kuteu';

  @override
  String get inviteCardUseCode => 'Pri prijavi upotrijebi moj kod';

  @override
  String get shareEdgeInviteWelcome => 'Doveo sam te ovamo. Nema na čemu.';

  @override
  String get shareEdgeInviteGroupChat => 'Tvom grupnom chatu ovo je trebalo.';

  @override
  String get shareEdgeInviteSurprised => 'Preporučen si. Glumi iznenađenje.';

  @override
  String get shareEdgeInviteTwice => 'Nemoj me tjerati da pitam dvaput.';

  @override
  String get shareEdgeInviteChainLetter => 'Nije lančano pismo. Malo je bolje.';

  @override
  String get shareEdgeInviteCut => 'Ja dobivam udio. Ti popust. Svi su dobro.';

  @override
  String get shareEdgeInviteFees => 'Niže naknade. Jednako mišljenja.';

  @override
  String get shareEdgeInviteDog => 'Popust je stvaran. Pas je nezainteresiran.';

  @override
  String get balanceGoalShareMyLevel => 'Podijeli moju razinu';

  @override
  String get goalCardCaps => 'Moja razina';

  @override
  String get shareEdgeGoalNotFlex => 'Nije hvalisanje. Samo razina.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal je provjerio. I dalje nije impresioniran.';

  @override
  String get shareEdgeGoalNoRush => 'Razinu po razinu. Bez žurbe.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nitko nije pitao. Dijelim svejedno.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal kaže da to nije ništa. Često to kaže.';

  @override
  String get shareEdgeGoalOnPurpose => 'Spor uspon. Namjerno.';

  @override
  String get shareEdgeGoalNoTrophy => 'Nema trofeja. Samo pas i razina.';

  @override
  String get shareEdgeGoalYourTurn => 'Ti si na redu. Sal će čekati.';

  @override
  String get receiveArrivesAsBitcoin => 'Stiže kao bitcoin';

  @override
  String get sendEmailNoLightning => 'E-pošta, bez Lightning adrese';

  @override
  String get barNeedLightningAddress => 'Nema Lightning adrese';

  @override
  String get orderNoticePlacingPrediction => 'Vaše predviđanje se postavlja';

  @override
  String get orderNoticePlacingOrder => 'Vaš nalog se postavlja';

  @override
  String get orderNoticeWaitingMoney => 'Čekamo da vaš novac stigne';

  @override
  String get orderNoticeConverting => 'Mijenjamo vaše dolare';

  @override
  String get orderNoticeSettingUp => 'Postavljamo vaš račun';

  @override
  String get orderNoticeSending => 'Šaljemo vaš nalog';

  @override
  String get orderNoticeConfirming => 'Potvrđuje se s platformom';

  @override
  String get orderNoticePredictionPlaced => 'Predviđanje postavljeno';

  @override
  String get orderNoticeOrderPlaced => 'Nalog postavljen';

  @override
  String get orderNoticePredictionNotPlaced => 'Predviđanje nije postavljeno';

  @override
  String get orderNoticeOrderNotPlaced => 'Nalog nije postavljen';

  @override
  String get orderNoticeNotConfirmed => 'Još nije potvrđeno';

  @override
  String get orderNoticeOpenToSee => 'Otvorite Kute da vidite što se dogodilo.';

  @override
  String get orderNoticeProgressChannel => 'Nalozi u tijeku';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Napredak predviđanja ili naloga dok je Kute u pozadini.';

  @override
  String get orderNoticeResultChannel => 'Rezultati naloga';

  @override
  String get orderNoticeResultChannelDescription =>
      'Je li predviđanje ili nalog postavljen dok je Kute bio u pozadini prošao.';

  @override
  String get predictionsInstant => 'Trenutačne';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 sat · 4 sata';

  @override
  String get categoryFiveMinuteMarkets => 'Tržišta od 5 minuta';

  @override
  String predictRoundNow(String time) {
    return 'Sada · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Još nema cijena';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · dobitak $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset gore ili dolje · $length';
  }

  @override
  String get standingPlacingPrediction => 'Postavljamo tvoju prognozu';

  @override
  String get standingPlacingOrder => 'Postavljamo tvoj nalog';

  @override
  String get standingPlacingInvestment => 'Postavljamo tvoje ulaganje';

  @override
  String get standingPredictionPlaced => 'Prognoza postavljena';

  @override
  String get standingOrderPlaced => 'Nalog postavljen';

  @override
  String get standingPredictionFailed =>
      'Tvoja prognoza nije postavljena. Novac je u Prognozama, dostupan.';

  @override
  String get standingOrderFailed =>
      'Tvoj nalog nije postavljen. Novac je u Ulaganju, dostupan.';

  @override
  String get standingPredictionCancelled =>
      'Otkazano. Novac ostaje u Prognozama, dostupan.';

  @override
  String get standingOrderCancelled =>
      'Otkazano. Novac ostaje u Ulaganju, dostupan.';

  @override
  String standingPriceMoved(String price) {
    return 'Cijena je prešla na $price. Dodirni za postavljanje po novoj cijeni.';
  }

  @override
  String get standingStagePlacing => 'Postavljamo';

  @override
  String get standingStageApproval => 'Treba tvoje odobrenje';

  @override
  String get activityDollarsYield => 'Prinos na Dolare';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Točka $current od $total: dodirni grafikon.';
  }

  @override
  String get chartHintFinishShape =>
      'Ponovno dodirni zadnju točku za završetak.';

  @override
  String get chartToolGroupChannels => 'Kanali';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozicije i mjerenje';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Svi alati: $group';
  }

  @override
  String get chartLineWidth => 'Debljina linije';

  @override
  String get chartFillOpacity => 'Ispuna';

  @override
  String get chartDrawingLabels => 'Oznake';

  @override
  String get chartTextSize => 'Veličina teksta';

  @override
  String get chartFibLevels => 'Razine';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Cilj $price  $change';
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
      other: '$count svijeća',
      few: '$count svijeće',
      one: '1 svijeća',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit nije postavljen.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss nije postavljen.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit i stop-loss nisu postavljeni.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Postavljeno je samo $placed od $total naloga.';
  }

  @override
  String get hlAdvPartlyFilled => 'Nalog djelomično izvršen';

  @override
  String get hlAdvStillOpen => 'Još otvoreno';

  @override
  String get hlAdvRestStillOpen => 'Ostatak naloga još je otvoren.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP nalog mora biti najmanje $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Vaš TWAP nalog traje $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Skaliranje prima od $min do $max naloga.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Početna i završna cijena moraju se razlikovati.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Obje cijene moraju biti ispod trenutne cijene.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Obje cijene moraju biti iznad trenutne cijene.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Ovaj stop-loss je iza procijenjene cijene likvidacije, pa bi pozicija mogla biti likvidirana prije.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Nalog je izvršen, ali trailing stop nije postavljen jer nije odobren.';

  @override
  String get getAppBannerTitle => 'Preuzmi aplikaciju Kute';

  @override
  String get getAppBannerSubtitle => 'Dostupno za iPhone i Android';

  @override
  String get chartPriceScale => 'Cjenovna skala';

  @override
  String get shareOpenInBrowserSafari =>
      'Ova stranica otvorena je unutar druge aplikacije. Za Face ID i da zadržite novčanik, otvorite je u Safariju.';

  @override
  String get shareOpenInBrowserChrome =>
      'Ova stranica otvorena je unutar druge aplikacije. Za korištenje pristupnog ključa i da zadržite novčanik, otvorite je u Chromeu.';

  @override
  String get shareOpenInAppBody => 'Imate aplikaciju Kute? Otvorite ovo ondje.';

  @override
  String get shareOpenInApp => 'Otvori u aplikaciji';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Zatvaranje Ledgerom ne otkazuje stop i take profit naloge pozicije: svako otkazivanje traži vaš Ledger. Otkažite ih u Nalozima da ne zatvore novu poziciju.';

  @override
  String get maxChoiceDollars => 'Dolari';

  @override
  String get maxChoiceWallet => 'Dolari i Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Vaš Bitcoin mijenja se u dolare za ovaj nalog.';

  @override
  String get passkeyFoundTitleOne => 'Pronašli smo tvoj novčanik';

  @override
  String get passkeyFoundTitleMany => 'Pronašli smo tvoje novčanike';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Spremljen je pomoću $method. Vrati ga ili izradi novi novčanik.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Spremljeni su pomoću $method. Vrati jedan od njih ili izradi novi novčanik.';
  }

  @override
  String get passkeyFoundRestore => 'Vrati';

  @override
  String get passkeyFoundCreateNew => 'Izradi novi novčanik';

  @override
  String get passkeyFoundFindOlder => 'Pronađi starije novčanike';

  @override
  String get passkeyFoundFindNewer => 'Pronađi novije novčanike';

  @override
  String get passkeyReadyTitle => 'Izradi novčanik';

  @override
  String passkeyReadyBody(String method) {
    return '$method je spreman. Izraditi novčanik s njim?';
  }

  @override
  String get orderWaiting => 'Na čekanju';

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
    return 'Kupnja $outcome · po $price ili manje';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Prodaja $outcome · po $price ili više';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Sada $now · izvršava se po $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Izvršava se po $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'kupnja po $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'prodaja po $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Sada $now · $percent iznad vaše cijene';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Sada $now · $percent ispod vaše cijene';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Sada $now · na vašoj cijeni';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Proteklo $percent %';
  }

  @override
  String get orderScreenYourPrice => 'Vaša cijena';

  @override
  String get orderScreenNow => 'Sada';

  @override
  String orderScreenAbove(String percent) {
    return '$percent iznad';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent ispod';
  }

  @override
  String get orderScreenFilledSoFar => 'Dosad izvršeno';

  @override
  String get orderScreenChangePrice => 'Promijeni cijenu';

  @override
  String get orderScreenChangePriceSub =>
      'Povucite liniju svoje cijene na grafikonu';

  @override
  String get orderScreenCancel => 'Otkaži nalog';

  @override
  String get orderScreenEnded => 'Više nije na čekanju';

  @override
  String get webMovedTitle => 'Kute Money se preselio';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money je sada na $address. Ondje se prijavi pomoću: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money je sada na $address. Zapiši svojih 12 riječi, a zatim se njima prijavi ondje.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Otvori $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Tvoju prijavu preglednik ili upravitelj lozinki sprema kao pristupni ključ. Zadrži taj pristupni ključ i uvijek ćeš se moći vratiti.';

  @override
  String get restoreUsePasskeyWeb => 'Koristi svoj pristupni ključ';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nije mogao vratiti ovaj novčanik pomoću tvog pristupnog ključa. Pokušaj ponovno.';
}
