// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Vaših $amount je v Investiranju. Obrazec je spet za običajen nalog 1x.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Vaših $amount je v Dolarjih. Obrazec je spet za običajen nalog 1x.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Vaš nalog iz Naprednega načina je še na poti. Nov nalog lahko oddate, ko se konča.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Noben nalog ni bil oddan. Denar je na vašem stanju za investiranje.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Ta nalog ni samo za zmanjšanje, zato ga ni mogoče premakniti, dokler vaša pozicija tukaj uporablja vzvod ali skupno stanje. Prekličite ga in oddajte nalog samo za zmanjšanje.';

  @override
  String get slipLiqDependsOnShared =>
      'Odvisno od drugih pozicij, ki si delijo to stanje';

  @override
  String get slipLiqNoteTiers =>
      'Velike pozicije so likvidirane prej (stopnje kritja platforme).';

  @override
  String get hlExpoReductionNoBracket =>
      'Nalog, ki zmanjšuje to pozicijo, se pošlje samo za zmanjšanje, zato ne more imeti take profit ali stop loss. Odstranite ju, da ga oddate.';

  @override
  String get hlLeverageNotAvailable => 'Vzvod trenutno ni na voljo.';

  @override
  String get hlExpoAboveOffer =>
      'Ta pozicija uporablja večji vzvod, kot je tukaj na voljo, zato jo lahko le zmanjšate ali zaprete.';

  @override
  String get hlExpoCloseFirst =>
      'Ta pozicija uporablja vzvod ali skupno stanje. Zaprite jo, preden odprete nasprotno stran.';

  @override
  String get hlLeverageSettingGone =>
      'Pozicije ali nalogov, za katere je bil ta nalog izračunan, ni več. Ponovno preglejte nalog.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Vaša pozicija na tem trgu uporablja $setting. Povečate jo v Naprednem načinu.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Vaši odprti nalogi na tem trgu uporabljajo $setting. Nove naloge tukaj oddate v Naprednem načinu.';
  }

  @override
  String get slipLiqNotEstimated => 'Ni ocenjeno';

  @override
  String get hlExpoCrossPosition =>
      'Ta pozicija uporablja skupno stanje, zato jo lahko tukaj le zmanjšate ali zaprete.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ta trg dovoljuje vzvod do $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Skupno stanje za ta nalog ni na voljo.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Vaša pozicija na tem trgu uporablja $setting. Nalog tukaj mora uporabiti enako.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Vaši odprti nalogi na tem trgu uporabljajo $setting. Nalog tukaj mora uporabiti enako.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Vzvoda tega trga ni bilo mogoče preveriti. Poskusite znova čez trenutek.';

  @override
  String get hlLeverageSettingChecking => 'Preverjanje vzvoda tega trga.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Pri $leverage× gibanje za približno $pct % v vašo škodo izgubi celoten znesek.';
  }

  @override
  String get hlLeverageSharedLine =>
      'S skupnim stanjem lahko izguba na tej poziciji vzame tudi preostanek vašega denarja v Investiranju, ne le tega zneska.';

  @override
  String get hlLeverageLockedPosition =>
      'Nastavljeno z vašo odprto pozicijo na tem trgu.';

  @override
  String get hlLeverageLockedOrders =>
      'Nastavljeno z vašimi odprtimi nalogi na tem trgu.';

  @override
  String get hlExpoLeveragedPosition =>
      'Ta pozicija uporablja finančni vzvod, zato jo lahko tukaj le zmanjšate ali zaprete.';

  @override
  String get webBiometricOfferBody =>
      'Naslednjič odprite Kute brez vnosa kode PIN. Vaša koda PIN še vedno deluje.';

  @override
  String get webBiometricOfferFailed =>
      'V tem brskalniku tega ni bilo mogoče vklopiti. Vaša koda PIN še vedno odpre Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Odpirajte Kute z $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Namesto kode PIN uporabite isti $method kot za denarnico. Nov ključ za dostop se ne ustvari.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Shranim ključ za dostop za ta brskalnik?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Ko to vklopite, se v upravitelju gesel shrani ključ za dostop za ta brskalnik. Kute odpira samo tukaj, vaša koda PIN pa še vedno deluje.';

  @override
  String get hlExpoNothingToReduce =>
      'Tukaj ni pozicije, ki bi jo to naročilo lahko zmanjšalo.';

  @override
  String get hlRejectNoAccount =>
      'Za trgovanje še ni denarja. Pred oddajo tega naročila dodajte denar.';

  @override
  String get hlExpoPositionUnknown =>
      'Vaše pozicije na tem trgu ni bilo mogoče preveriti. Poskusite znova čez trenutek.';

  @override
  String get hlProtectStopBelowPrice =>
      'Stop loss nastavite pod trenutno ceno, sicer pozicijo takoj zapre.';

  @override
  String get hlProtectStopAbovePrice =>
      'Stop loss nastavite nad trenutno ceno, sicer pozicijo takoj zapre.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Take profit nastavite nad trenutno ceno, sicer pozicijo takoj zapre.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Take profit nastavite pod trenutno ceno, sicer pozicijo takoj zapre.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Limitno ceno nastavite na sprožilno ceno ali pod njo.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Limitno ceno nastavite na sprožilno ceno ali nad njo.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Ta stop je onkraj likvidacijske cene: pozicija bi bila likvidirana, preden se sproži.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ta cena je onkraj tržne cene: izvede se takoj, z višjo provizijo takerja.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Zaprtje celotne pozicije prekliče tudi njena naročila stop in take profit ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Preklicana zaščitna naročila';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Še odprta zaščitna naročila';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Njenih naročil stop in take profit ni bilo mogoče preklicati. Prekličite jih v Naročilih, da ne zaprejo nove pozicije.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Novi stop loss je oddan, starega pa ni bilo mogoče preklicati. Prekličite ga v Naročilih.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Ta pozicija že ima stop loss pri $price. Ob zamenjavi se stari prekliče šele, ko je novi oddan.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Ta pozicija že ima toliko stop lossov: $count. Ob zamenjavi se stari prekličejo šele, ko je novi oddan.';
  }

  @override
  String get hlProtectReplaceStop => 'Zamenjaj';

  @override
  String get hlProtectAddStop => 'Dodaj še enega';

  @override
  String get hlProtectCancelAllTitle => 'Prekličem vsa naročila?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'S tem prekličete vsa odprta naročila ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'S tem prekličete vsa odprta naročila ($count), od tega zaščitnih: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Preklicana bodo tudi vaša naročila v Predictions.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Ostane $left od $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Izvršeno $percent %';
  }

  @override
  String get hlProtectTrailPending =>
      'Vaš zadnji trailing stop na tem trgu še ni potrjen. Preverite odprta naročila. Drugo naročilo ni bilo poslano.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop pri $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Prekličem to naročilo?';

  @override
  String get totalBalance => 'Skupno stanje';

  @override
  String get or => 'ali';

  @override
  String get recoverAccount => 'Obnovi račun';

  @override
  String get recoverPickWalletOne => 'Obnovim to denarnico?';

  @override
  String get recoverPickWalletMany => 'Izberite denarnico za obnovo';

  @override
  String get setPin => 'Nastavi PIN';

  @override
  String get unlock => 'Odkleni';

  @override
  String get exchange => 'Menjava';

  @override
  String get pay => 'Plačaj';

  @override
  String get home => 'Domov';

  @override
  String get analytics => 'Analitika';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Jezik';

  @override
  String get bitcoinUnit => 'Enota za Bitcoin';

  @override
  String get deleteWallet => 'Izbriši denarnico';

  @override
  String get receiving => 'Prejemanje';

  @override
  String get sending => 'Pošiljanje';

  @override
  String get portuguese => 'Portugalščina';

  @override
  String get english => 'Angleščina';

  @override
  String get assets => 'Sredstva';

  @override
  String get comingSoon => 'Kmalu';

  @override
  String get swap => 'Zamenjaj';

  @override
  String get receive => 'Prejmi';

  @override
  String get fastest => 'Najhitreje';

  @override
  String get paste => 'Prilepi';

  @override
  String get flash => 'Bliskavica';

  @override
  String get sent => 'Poslano';

  @override
  String get received => 'Prejeto';

  @override
  String get fee => 'Provizija';

  @override
  String get allTransactions => 'Vse transakcije';

  @override
  String get confirm => 'Potrdi';

  @override
  String get cancel => 'Prekliči';

  @override
  String get yes => 'Da';

  @override
  String get outgoing => 'Odhodno';

  @override
  String get incoming => 'Dohodno';

  @override
  String get multiple => 'Več';

  @override
  String get amount => 'Znesek';

  @override
  String get type => 'Vrsta';

  @override
  String get invoice => 'Račun';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Za odprtje aplikacije potrdite svojo identiteto';

  @override
  String get invalidAddress => 'Neveljaven naslov';

  @override
  String get transactionSent => 'Transakcija poslana';

  @override
  String get transactionReceived => 'Transakcija prejeta';

  @override
  String get unconfirmed => 'Nepotrjeno';

  @override
  String get confirmed => 'Potrjeno';

  @override
  String get unknown => 'Neznano';

  @override
  String get burn => 'Uniči';

  @override
  String get settings => 'Nastavitve';

  @override
  String get swaps => 'Zamenjave';

  @override
  String get orderId => 'ID naročila';

  @override
  String get receivedAt => 'Prejeto ob';

  @override
  String get sendTransaction => 'Pošlji transakcijo';

  @override
  String get status => 'Stanje';

  @override
  String get confirmations => 'Potrditve';

  @override
  String get needed => 'Potrebno';

  @override
  String get processing => 'V obdelavi';

  @override
  String get done => 'Končano';

  @override
  String get error => 'Napaka';

  @override
  String get details => 'Podrobnosti';

  @override
  String get days => 'Dnevi';

  @override
  String get weeks => 'Tedni';

  @override
  String get amountIsTooSmall => 'Znesek je premajhen';

  @override
  String get deleted => 'Izbrisano';

  @override
  String get delete => 'Izbriši';

  @override
  String get claimed => 'Prevzeto';

  @override
  String get claim => 'Prevzemi';

  @override
  String get currentBalance => 'Trenutno stanje';

  @override
  String get addressCopiedToClipboard => 'Naslov kopiran v odložišče';

  @override
  String get refund => 'Vračilo';

  @override
  String get custom => 'Po meri';

  @override
  String get spending => 'Porabljeno';

  @override
  String get income => 'Prihodki';

  @override
  String get words => 'besed';

  @override
  String get word => 'Beseda';

  @override
  String get backupWallet => 'Varnostno kopiraj denarnico';

  @override
  String get verify => 'Preveri';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Napačna izbira. Poskusite znova.';

  @override
  String get balance => 'Stanje';

  @override
  String get today => ' danes';

  @override
  String get skip => 'Preskoči';

  @override
  String get send => 'Pošlji';

  @override
  String get change => 'vračilo';

  @override
  String get services => 'Storitve';

  @override
  String get wallets => 'Denarnice';

  @override
  String get security => 'Varnost';

  @override
  String get logout => 'Odjava';

  @override
  String get networkFee => 'Omrežna provizija';

  @override
  String get failed => 'Ni uspelo';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get createWallet => 'Ustvari denarnico';

  @override
  String get dashboards => 'Nadzorne plošče';

  @override
  String get charts => 'Grafi';

  @override
  String get history => 'zgodovina';

  @override
  String get transactionDetails => 'Podrobnosti transakcije';

  @override
  String get date => 'Datum';

  @override
  String get pending => 'V teku';

  @override
  String get origin => 'Izvor';

  @override
  String get name => 'Ime';

  @override
  String get completed => 'Zaključeno';

  @override
  String get instant => 'Takoj';

  @override
  String get openSupportChat => 'Odpri klepet s podporo';

  @override
  String get paymentId => 'ID plačila';

  @override
  String get welcome => 'Pozdravljeni,';

  @override
  String get dailyLimit => 'Dnevni limit';

  @override
  String get recover => 'Obnovi';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Deli';

  @override
  String get copy => 'Kopiraj';

  @override
  String get silver => 'Srebrni';

  @override
  String get gold => 'Zlati';

  @override
  String get registered => 'Registrirano:';

  @override
  String get submit => 'Pošlji';

  @override
  String get affiliateCode => 'Partnerska koda';

  @override
  String get close => 'Zapri';

  @override
  String get insufficientFunds => 'Premalo sredstev';

  @override
  String get waiting => 'Čakanje';

  @override
  String get amounts => 'Zneski';

  @override
  String get fees => 'Provizije';

  @override
  String get awaitingPayment => 'Čakanje na plačilo';

  @override
  String get about => 'O ';

  @override
  String get paymentReceived => 'Plačilo prejeto';

  @override
  String get totalFees => 'Skupne provizije';

  @override
  String get confirmPin => 'Potrdi PIN';

  @override
  String get pinsDoNotMatch => 'PIN-a se ne ujemata';

  @override
  String get attemptsRemaining => 'preostalih poskusov';

  @override
  String get support => 'Podpora';

  @override
  String get price => 'Cena: ';

  @override
  String get register => 'Registracija';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Uporabniško ime';

  @override
  String get payments => 'plačila';

  @override
  String get migrate => 'Preseli';

  @override
  String get invalidInput => 'Neveljaven vnos';

  @override
  String get warning => 'Opozorilo';

  @override
  String get information => 'Informacije';

  @override
  String get fromAsset => 'Iz sredstva';

  @override
  String get toAsset => 'V sredstvo';

  @override
  String get providerFee => 'Provizija ponudnika';

  @override
  String get networkFee2 => 'Omrežna provizija';

  @override
  String get minAmount => 'Najmanjši znesek';

  @override
  String get price2 => 'Cena';

  @override
  String get feeRate => 'Stopnja provizije';

  @override
  String get loading => 'Nalaganje ...';

  @override
  String get buy => 'Kupi';

  @override
  String get sell => 'Prodaj';

  @override
  String get deposit => 'Polog';

  @override
  String get serviceFee => 'Provizija storitve';

  @override
  String get store => 'Trgovina';

  @override
  String get paymentStatus => 'Stanje plačila';

  @override
  String get paid => 'Plačano';

  @override
  String get asset => 'Sredstvo';

  @override
  String get recipient => 'Prejemnik';

  @override
  String get confirmation => 'Potrditev';

  @override
  String get transactionId => 'ID transakcije';

  @override
  String get copied => 'Kopirano';

  @override
  String get blocks => 'blokov';

  @override
  String get purchase => 'Nakup';

  @override
  String get purchaseBitcoin => 'Kupi Bitcoin';

  @override
  String get next => 'Naprej';

  @override
  String get accounts => 'Računi';

  @override
  String get searchAction => 'Iskanje';

  @override
  String get all => 'VSE';

  @override
  String get confirmTransaction => 'Potrdi transakcijo';

  @override
  String get syncing => 'Sinhronizacija';

  @override
  String get online => 'Povezano';

  @override
  String get offline => 'Brez povezave';

  @override
  String get transactions => 'Transakcije';

  @override
  String get optional => '(Neobvezno)';

  @override
  String get recipientAddress => 'Naslov prejemnika';

  @override
  String get variation => 'Sprememba';

  @override
  String get chatWithSupport => 'Klepet s podporo';

  @override
  String get id => 'ID';

  @override
  String get from => 'Od';

  @override
  String get to => 'Za';

  @override
  String get paymentMethod => 'Način plačila';

  @override
  String get provider => 'Ponudnik';

  @override
  String get sync => 'Sinhroniziraj';

  @override
  String get min => 'Min';

  @override
  String get max => 'Maks';

  @override
  String get amountUseMaximum => 'Uporabi največ';

  @override
  String get serviceFee2 => 'Provizija storitve';

  @override
  String get backupCompleted => 'Varnostna kopija končana';

  @override
  String get waitingForDeposit => 'Čakanje na polog';

  @override
  String get refundInProgress => 'Vračilo v teku';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Poteče';

  @override
  String get coin => 'Kovanec';

  @override
  String get network => 'Omrežje';

  @override
  String get address => 'Naslov';

  @override
  String get memo => 'Opomba';

  @override
  String get networkFeeUsd => 'Omrežna provizija v USD';

  @override
  String get save => 'Shrani';

  @override
  String get copiedToClipboard => 'Kopirano v odložišče';

  @override
  String get expired => 'Poteklo';

  @override
  String get receiveAddress => 'Naslov za prejem';

  @override
  String get mandatory => '(Obvezno)';

  @override
  String get refreshing => 'Osveževanje';

  @override
  String get release => 'Sprosti';

  @override
  String get insufficientBalance => 'Premalo sredstev na stanju';

  @override
  String get welcomeBack => 'Dobrodošli nazaj';

  @override
  String get forgotPin2 => 'Ste pozabili PIN?';

  @override
  String get biometricUnlock => 'Biometrično odklepanje';

  @override
  String get createAPin => 'Ustvarite PIN';

  @override
  String get confirmYourPin => 'Potrdite PIN';

  @override
  String get depositAddress => 'Naslov za polog';

  @override
  String get rate => 'Tečaj';

  @override
  String get marketData => 'Tržni podatki';

  @override
  String get swapInitiated => 'Zamenjava začeta';

  @override
  String get reverse => 'Obrni';

  @override
  String get refunded => 'Vrnjeno';

  @override
  String get comment => 'Komentar';

  @override
  String get pleaseEnterAValidAmount => 'Vnesite veljaven znesek';

  @override
  String get usernameUpdatedSuccessfully => 'Uporabniško ime posodobljeno.';

  @override
  String get editUsername => 'Uredi uporabniško ime';

  @override
  String get editLightningAddress => 'Uredi Lightning naslov';

  @override
  String get pleaseEnterAUsername => 'Vnesite uporabniško ime.';

  @override
  String get saveChanges => 'Shrani spremembe';

  @override
  String get usernameAlreadyExists => 'Uporabniško ime že obstaja';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Prišlo je do napake. Poskusite znova.';

  @override
  String get paymentPending => 'Plačilo v teku';

  @override
  String get expires => 'Poteče';

  @override
  String get description => 'Opis';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Payment hash';

  @override
  String get sendTx => 'Pošlji TX';

  @override
  String get verifyBackup => 'Preveri varnostno kopijo';

  @override
  String get slow => 'Počasi';

  @override
  String get fast => 'Hitro';

  @override
  String get edit => 'Uredi';

  @override
  String get transactionIdCopied => 'ID transakcije kopiran';

  @override
  String get quoting => 'Pridobivanje ponudbe';

  @override
  String get valuation => 'Vrednotenje';

  @override
  String get allocation => 'Razporeditev';

  @override
  String get checking => 'Preverjanje ...';

  @override
  String get comingSoon2 => 'Kmalu';

  @override
  String get sendTo => 'Pošlji na';

  @override
  String get quoteExpired => 'Ponudba je potekla';

  @override
  String get account => 'Račun';

  @override
  String get actionRequired => 'Potrebno je ukrepanje';

  @override
  String get activeWallet => 'Aktivna denarnica';

  @override
  String get activity => 'Dejavnost';

  @override
  String get addressCopied => 'Naslov kopiran';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Naslova se ne ujemata. Naslov na vaši napravi Jade se ne ujema.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Naslova se ne ujemata. Naslov na vaši napravi Ledger se ne ujema.';

  @override
  String get addressVerifiedOnJade => 'Naslov preverjen na napravi Jade';

  @override
  String get addressVerifiedOnLedger => 'Naslov preverjen na napravi Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Ko naprava podpiše transakcijo, skenirajte podpisano kodo QR, ki jo prikaže.';

  @override
  String get appPin => 'PIN aplikacije';

  @override
  String get appearance => 'Videz';

  @override
  String get available => 'Na voljo';

  @override
  String get avg => 'Povpr.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Nazaj';

  @override
  String get bitcoinAddress => 'Bitcoin naslov';

  @override
  String get bitcoinNetwork => 'Bitcoin omrežje';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning in Spark';

  @override
  String get blockHeight => 'Višina bloka';

  @override
  String get buys => 'Nakupi';

  @override
  String get changeUnlockCode => 'Spremeni kodo za odklepanje';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Izberite denarnice, ki naj bodo vključene v poročilo.';

  @override
  String get claimDeposit => 'Prevzemi polog';

  @override
  String get clear => 'Počisti';

  @override
  String get confirmClaim => 'Potrdi prevzem';

  @override
  String get connectSign => 'Poveži in podpiši';

  @override
  String get continueLabel => 'Nadaljuj';

  @override
  String get createdAt => 'Ustvarjeno';

  @override
  String get creatingWallet => 'Ustvarjanje denarnice ...';

  @override
  String get currentWallet => 'Trenutna denarnica';

  @override
  String get darkMode => 'Temni način';

  @override
  String get deselectAll => 'Počisti izbiro';

  @override
  String get destinationNetwork => 'Ciljno omrežje';

  @override
  String get displayCurrency => 'Prikazna valuta';

  @override
  String get electrumNode => 'Bitcoin strežnik';

  @override
  String get encrypted => 'Šifrirano';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Preverite, ali je vozlišče aktivno. Napačna vozlišča lahko prikažejo napačna stanja.';

  @override
  String get enterAmount => 'Vnesite znesek.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Vnesite naslov $assetCode';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Vnesite PIN na napravi Jade ...';

  @override
  String get errorLoadingUtxos => 'Kovancev ni bilo mogoče naložiti';

  @override
  String get errorLoadingData => 'Napaka pri nalaganju podatkov';

  @override
  String get errorLoadingPriceData => 'Napaka pri nalaganju cen';

  @override
  String get export => 'Izvozi';

  @override
  String get exportPeriod => 'Obdobje';

  @override
  String get exportPeriodAllTime => 'Vse';

  @override
  String get exportPeriodThisYear => 'Letos';

  @override
  String get exportPeriodLastYear => 'Lani';

  @override
  String get exportPeriodLast90Days => 'Zadnjih 90 dni';

  @override
  String get exportOrientationOnly =>
      'To poročilo je zgolj za osebno orientacijo. Ni davčni dokument in je lahko nepopolno ali netočno.';

  @override
  String get exportActivitySubtitle =>
      'Poročilo PDF ali preglednica CSV z dejavnostjo vaše denarnice, investiranja in napovedi';

  @override
  String get exportTransactionsSheetTitle => 'Izvozi transakcije';

  @override
  String get exported => 'Izvoženo';

  @override
  String get failedToGetAddress => 'Naslova ni bilo mogoče pridobiti';

  @override
  String get failedToLoadUtxos => 'Kovancev ni bilo mogoče naložiti';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Hitreje je dražje, počasneje je ceneje, a traja dlje.';

  @override
  String get feeRate2 => 'Stopnja provizije';

  @override
  String get hlMarketInvestCta => 'Investiraj';

  @override
  String get financials => 'Finance';

  @override
  String get createAccount => 'Ustvari račun';

  @override
  String get startTaglineLead => 'Sprememba se začne pri ';

  @override
  String get startTaglineAccent => 'vas.';

  @override
  String get goBack => 'Nazaj';

  @override
  String get gotIt => 'Razumem';

  @override
  String get howItWorks2 => 'Kako deluje';

  @override
  String get importSignedFile => 'Uvozi podpisano datoteko';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Podpisano datoteko uvozite nazaj s kartice SD.';

  @override
  String get incorrectPin => 'Napačen PIN';

  @override
  String get inputsOutputs => 'Vhodi / izhodi';

  @override
  String get insufficientBalanceForFees => 'Premalo sredstev za provizije';

  @override
  String get invalidAddressOrAmount => 'Neveljaven naslov ali znesek';

  @override
  String get liquidity => 'LIKVIDNOST';

  @override
  String get lastUpdated => 'Zadnja posodobitev';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Zadnji poskus. Denarnica bo izbrisana.';

  @override
  String get lightMode => 'Svetli način';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Naložite datoteko na napravo za podpisovanje in odobrite transakcijo.';

  @override
  String get mustBe6Digits => 'Imeti mora 6 števk';

  @override
  String get netFlow => 'Neto tok';

  @override
  String get networkSpeed => 'Hitrost omrežja';

  @override
  String get feeEstimateUnavailable =>
      'Ocena provizije ni na voljo. Poskusite znova ali nastavite provizijo po meri.';

  @override
  String get feeRatesStale =>
      'Trenutne stopnje provizij niso na voljo. To so nedavne ocene.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Napredno';

  @override
  String customFeeActive(String rate) {
    return 'Provizija po meri: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbranih $count kovancev',
      few: 'Izbrani $count kovanci',
      two: 'Izbrana $count kovanca',
      one: 'Izbran $count kovanec',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Za pošiljanje';

  @override
  String get coinSelectionEstimatedFee => 'Ocenjena provizija';

  @override
  String get coinSelectionEnough => 'Dovolj za plačilo in omrežno provizijo.';

  @override
  String get coinSelectionNotEnough => 'Še ni dovolj. Izberite več kovancev.';

  @override
  String get coinSelectionAutomaticHint =>
      'Samodejna izbira izbere kovance namesto vas.';

  @override
  String get coinSelectionDrainHint =>
      'Vsak izbrani kovanec bo poslan v celoti.';

  @override
  String get noUtxosAvailable => 'Ni razpoložljivih kovancev';

  @override
  String get noActiveWalletFound => 'Ni aktivne denarnice.';

  @override
  String get noPriceDataForThisRange => 'Za to obdobje ni podatkov o ceni';

  @override
  String get noResults => 'Ni rezultatov';

  @override
  String get noTransactionSelected => 'Ni izbrane transakcije';

  @override
  String get noTransactionsToExport => 'Ni transakcij za izvoz';

  @override
  String get noWalletSelected => 'Ni izbrane denarnice';

  @override
  String get nodeId => 'ID vozlišča';

  @override
  String get notAvailable => 'Ni na voljo';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Dovoljene so samo male črke, številke in \"._-\".';

  @override
  String get out => 'Izhod';

  @override
  String get overview => 'Pregled';

  @override
  String get pasteSignedTransactionHere =>
      'Sem prilepite podpisano transakcijo ...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Spodaj prilepite podpisano transakcijo in jo pošljite.';

  @override
  String get pleaseEnterAWalletName => 'Vnesite ime denarnice';

  @override
  String get pleaseEnterAnAddress => 'Vnesite naslov.';

  @override
  String get pleaseSetUpYourPinFirst => 'Najprej nastavite PIN';

  @override
  String get popular => 'Priljubljeno';

  @override
  String get preferences => 'Nastavitve';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Zasebno';

  @override
  String get receiveBitcoin => 'Prejmi Bitcoin';

  @override
  String get refunding => 'Vračanje';

  @override
  String get refundingDeposit => 'Vračanje pologa';

  @override
  String get rename => 'Preimenuj';

  @override
  String get renameWallet => 'Preimenuj denarnico';

  @override
  String get requirements => 'Zahteve:';

  @override
  String get scan => 'Skeniraj';

  @override
  String get scanSignedQr => 'Skeniraj podpisano kodo QR';

  @override
  String get seeAll => 'Prikaži vse';

  @override
  String get selectAll => 'Izberi vse';

  @override
  String get selectADateRange => 'Izberite časovno obdobje.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Izberite pravo besedo za vsako mesto';

  @override
  String get sells => 'Prodaje';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Podpisana transakcija se ne ujema z izvirno. Oddaja je bila zaradi varnosti prekinjena.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'To kodo QR pokažite napravi za podpisovanje in pustite, da skenira vse sličice.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Transakcijo podpišite z zunanjim orodjem ali napravo.';

  @override
  String get sparkTransfer => 'Spark prenos';

  @override
  String get split => 'Razdeli';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Za povezavo tapnite spodaj. Po potrebi boste pozvani, da odprete aplikacijo Bitcoin.';

  @override
  String get technicalDetails => 'Tehnične podrobnosti';

  @override
  String get timestamp => 'Časovni žig';

  @override
  String get total => 'Skupaj';

  @override
  String get totalFee => 'Skupna provizija';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Na voljo: $amount';
  }

  @override
  String get trackAddress => 'Spremljaj naslov';

  @override
  String get trading => 'Investiranje';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Vklopite napravo Jade in omogočite Bluetooth.';

  @override
  String get txId => 'ID trans.';

  @override
  String get unclaimedDeposit => 'Neprevzet polog';

  @override
  String get verifyYourBackup => 'Preverite varnostno kopijo';

  @override
  String get verifyOnJade => 'Preveri na napravi Jade';

  @override
  String get verifyOnLedger => 'Preveri na napravi Ledger';

  @override
  String get verifying => 'Preverjanje ...';

  @override
  String get viewInMempool => 'Prikaži v Mempoolu';

  @override
  String get viewOnSparkScan => 'Prikaži na Spark Scan';

  @override
  String get volume => 'Obseg';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Denarnica ustvarjena';

  @override
  String get walletName => 'Ime denarnice';

  @override
  String get watchOnly => 'Samo ogled';

  @override
  String get withdraw => 'Dvigni';

  @override
  String get youReceive => 'Prejmete';

  @override
  String get youSend => 'Pošljete';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Napovedi';

  @override
  String get enterPinToContinue => 'Za nadaljevanje vnesite PIN';

  @override
  String get verifyYourIdentity => 'Potrdite svojo identiteto';

  @override
  String get restoreSecretsTitle => 'Obnovite denarnice na tem telefonu';

  @override
  String get restoreSecretsBody =>
      'Ključ vaše denarnice zaradi varnosti ostane na starem telefonu, zato se ni prenesel s podatki. Obnovite vsako denarnico, da nadaljujete tukaj.';

  @override
  String get restoreNeedsRecovery => 'Potrebna obnova';

  @override
  String get restoreWalletRestored => 'Obnovljeno';

  @override
  String get restoreEnterPhrase => 'Vnesite obnovitveno frazo';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Te besede se ujemajo z denarnico $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Te besede pripadajo drugi denarnici. Preverite jih in poskusite znova.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Za $walletName ni shranjenega preverjanja. Te besede imajo $amount v omrežju Bitcoin. Jih uporabim za to denarnico?';
  }

  @override
  String get restoreBalanceUnknown => 'neznan znesek';

  @override
  String get restoreAddAsNewWallet => 'Dodaj kot novo denarnico';

  @override
  String get restoreUseLegacyCopy => 'Uporabi shranjeno obnovitveno kopijo';

  @override
  String restoreUsePasskey(String account) {
    return 'Uporabi $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute te denarnice ni mogel obnoviti z $account. Poskusite znova.';
  }

  @override
  String get restoreUsePhraseInstead => 'Raje uporabi 12 besed';

  @override
  String get restoreStartFresh => 'Začni znova';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Vnesite $word, da s tega telefona odstranite vse denarnice.';
  }

  @override
  String get restoreStartFreshWord => 'IZBRIŠI';

  @override
  String get restoreWalletsAction => 'Obnovi denarnice';

  @override
  String get seedUnavailableBanner =>
      'To denarnico je treba obnoviti na tem telefonu.';

  @override
  String get seedUnavailableAction => 'Obnovi';

  @override
  String get storageUnavailableTitle =>
      'Kute trenutno ne more dostopati do varne shrambe telefona.';

  @override
  String get storageUnavailableBody =>
      'Vaše denarnice so varne. Poskusite znova čez trenutek.';

  @override
  String get storageUnavailableRetry => 'Poskusi znova';

  @override
  String get pinSheetLocked =>
      'Preveč napačnih PIN-ov. Kute je zaenkrat zaklenjen.';

  @override
  String get changePinBlocked =>
      'Kute ne more spremeniti PIN-a, dokler ene od denarnic ni mogoče prebrati. Poskusite znova pozneje.';

  @override
  String get backupDoneDeviceBound =>
      'Z 12 besedami obnovite to denarnico na novem telefonu. Varnostne kopije in prenosi telefona ne prenesejo ključa denarnice.';

  @override
  String get walletsShowQr => 'Prikaži kodo QR';

  @override
  String get seedHiddenWhileRecording =>
      'Obnovitvena fraza je skrita, dokler se zaslon snema.';

  @override
  String get seedScreenshotWarning =>
      'Naredili ste posnetek zaslona obnovitvene fraze. Izbrišite ga iz fotografij, da bo denarnica varna.';

  @override
  String lockedForTime(String time) {
    return 'Zaklenjeno za $time';
  }

  @override
  String get customFee => 'Provizija po meri';

  @override
  String get setLabel => 'Nastavi';

  @override
  String get standard => 'Standardno';

  @override
  String get sendRouteDetails => 'Podrobnosti poti';

  @override
  String get sendRouteDetailsSubtitle => 'Kdo prenese denar in kam gre';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset v omrežju $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'V katerem omrežju je ta naslov?';

  @override
  String get sendTapToChoose => 'Tapnite za izbiro';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ta denarnica lahko pošilja samo Bitcoin.';

  @override
  String get sendWhereTo => 'Kam?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Omrežna provizija: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'To kodo lahko plačate samo iz denarnice za porabo.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Ta naslov je v drugem omrežju. Izberite katerem.';

  @override
  String get hwUnsignedTransactionCopied => 'Nepodpisana transakcija kopirana';

  @override
  String get hwApproveOnLedger => 'Odobrite na napravi Ledger';

  @override
  String get hwApproveOnJade => 'Odobrite na napravi Jade';

  @override
  String get hwOtherWaysToSign => 'Drugi načini podpisa';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Shranite datoteko nepodpisane transakcije na kartico SD ali v shrambo naprave.';

  @override
  String get hwSaveUnsignedTransaction => 'Shrani nepodpisano transakcijo';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopirajte nepodpisano transakcijo in jo prilepite v orodje za podpisovanje.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopiraj nepodpisano transakcijo';

  @override
  String get hwNerdFormat => 'Oblika';

  @override
  String get hwNerdSize => 'Velikost';

  @override
  String hwNerdBytes(String count) {
    return '$count bajtov';
  }

  @override
  String get hwNerdFingerprint => 'Prstni odtis denarnice';

  @override
  String get hwNerdUnsignedTransaction => 'Nepodpisana transakcija';

  @override
  String get qrHavingTroubleScanning => 'Težave s skeniranjem?';

  @override
  String get qrCouldNotBuild =>
      'Kode QR za to transakcijo ni bilo mogoče ustvariti.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Ta transakcija je prevelika za eno kodo QR. Preklopite na animirano in naprava za podpisovanje bo sama skenirala vseh $count sličic.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Ta transakcija je prevelika za eno kodo QR. Uporabite animirano.';

  @override
  String get sendApproveOnYourDeviceNext => 'Nato jo odobrite na napravi';

  @override
  String get sendPreparingTransaction => 'Pripravljanje transakcije …';

  @override
  String get sendDetectedLightningPayment => 'Lightning plačilo';

  @override
  String get sendDetectedLightningAddress => 'Lightning naslov';

  @override
  String get sendVerifiedByBranta => 'Preveril Branta';

  @override
  String get sendBrantaTampered =>
      'Branta sporoča, da je bil ta naslov zamenjan. Pred pošiljanjem ga preveri s prejemnikom.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin naslov';

  @override
  String get sendDetectedSpendingWalletAddress => 'Naslov denarnice za porabo';

  @override
  String get sendDetectedEthereumStyleAddress => 'Naslov v slogu Ethereum';

  @override
  String get sendDetectedSolanaAddress => 'Solana naslov';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet je zdaj prikazana skupaj z ostalimi denarnicami.';
  }

  @override
  String get sendCouldNotSend =>
      'Pošiljanje ni uspelo. Iz denarnice ni odšlo nič.';

  @override
  String get sendCouldNotComplete =>
      'Tega pošiljanja ni bilo mogoče dokončati. Preden poskusite znova, preverite dejavnost.';

  @override
  String get sendCouldNotEstimateFee =>
      'Provizije ni bilo mogoče oceniti. Poskusite znova.';

  @override
  String get sendCouldNotPrepare =>
      'Tega plačila ni bilo mogoče pripraviti. Preverite znesek in naslov ter poskusite znova.';

  @override
  String get scanCouldNotRead =>
      'Kode ni bilo mogoče prebrati. Poskusite znova.';

  @override
  String get scanSecretRefused =>
      'Ta koda je videti kot obnovitvena fraza ali zasebni ključ, ne kot naslov. Ohranite jo zasebno.';

  @override
  String get walletImportCouldNotImport =>
      'Te denarnice ni bilo mogoče uvoziti. Poskusite znova.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Tega dviga ni bilo mogoče prevzeti. Poskusite znova.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Datoteke ni bilo mogoče prebrati. Izberite datoteko s podpisano transakcijo in poskusite znova.';

  @override
  String get hwCouldNotSignWithJade =>
      'Podpis z napravo Jade ni uspel. Preverite napravo in poskusite znova.';

  @override
  String get jadeErrorWrongDevice =>
      'Ta Jade ni seznanjen s to denarnico. Nič ni bilo podpisano. Povežite seznanjeno napravo Jade ali znova seznanite to tako, da posodobite glavni prstni odtis denarnice.';

  @override
  String get medium => 'Srednje';

  @override
  String get claimFeeWarning => 'Provizija presega polovico vrednosti pologa';

  @override
  String get claimFeeExceedsDeposit => 'Provizija presega vrednost pologa';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Gor';

  @override
  String get downLabel => 'Dol';

  @override
  String get backUpBannerTitle => 'Varnostno kopirajte denarnico';

  @override
  String get backUpBannerSubtitle => 'Za primer, da izgubite telefon';

  @override
  String get backUpBannerAction => 'Shrani kopijo';

  @override
  String get cancelOrder => 'Prekliči naročilo';

  @override
  String get requestRefund => 'Zahtevaj vračilo';

  @override
  String get unspent => 'NEPORABLJENO';

  @override
  String get scanQrCode => 'Skeniraj kodo QR';

  @override
  String get importFile => 'Uvozi datoteko';

  @override
  String get confirmImport => 'Potrdi uvoz';

  @override
  String get openBitcoinApp => 'Odpri aplikacijo Bitcoin';

  @override
  String get addWallet => 'Dodaj račun';

  @override
  String get recoveryPhrase => 'Obnovitvena fraza';

  @override
  String get qrError => 'Napaka QR';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Način';

  @override
  String get payout => 'Izplačilo';

  @override
  String get maxSlippage => 'Najv. zdrs cene';

  @override
  String get tapToRetry => 'Tapnite za ponovni poskus';

  @override
  String get resolved => 'Razrešeno';

  @override
  String get bid => 'Nakup';

  @override
  String get ask => 'Prodaja';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Napaka: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Ledger je povezan, vendar aplikacija Bitcoin še ni odprta.\\n\\nOdprite aplikacijo Bitcoin na napravi Ledger in tapnite Poskusi znova.';

  @override
  String get selectWalletType => 'Izberite vrsto denarnice';

  @override
  String get chooseDeviceForXpub => 'Izberite napravo, ki je ustvarila ta xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Poveži z $device prek Bluetootha';
  }

  @override
  String get scanBitcoinAddressQr => 'Skenirajte kodo QR Bitcoin naslova';

  @override
  String get findBitcoinAddressToTrack =>
      'Poiščite Bitcoin naslov, ki ga želite spremljati.';

  @override
  String get tapToScanQrCode => 'Za skeniranje kode QR tapnite spodaj.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Prilepi Bitcoin naslov iz odložišča';

  @override
  String get searchPredictions => 'Iskanje napovedi ...';

  @override
  String get labelOptional => 'Oznaka (neobvezno)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Poveži Jade';

  @override
  String get connectLedger => 'Poveži Ledger';

  @override
  String get target => 'Cilj';

  @override
  String get attention => 'Pozor';

  @override
  String get sdCard => 'Kartica SD';

  @override
  String get utxoDust => 'Prah';

  @override
  String get coinMapAgeTitle => 'Starost';

  @override
  String get coinMapAgeDay => 'Manj kot dan';

  @override
  String get coinMapAgeMonth => 'Manj kot mesec';

  @override
  String get coinMapAgeYear => 'Manj kot leto';

  @override
  String get coinMapAgeOlder => 'Več kot leto';

  @override
  String coinMapDustLegend(String sats) {
    return 'Prah pod $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Kovanci prahu';

  @override
  String get coinMapSmallCoins => 'Manjši kovanci';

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
    return '$count mes.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count l';
  }

  @override
  String get pinsDoNotMatchRetry => 'Ni se ujemalo. Vnesite znova.';

  @override
  String get referrerFriendInvitedYou => 'Prijatelj vas je povabil';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Povabite še $count prijateljev in zaslužite $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Znova povežite napravo';

  @override
  String get restoreAddAddressAgainRow => 'Znova dodajte naslov';

  @override
  String get restoreImportWalletAgainRow => 'Znova uvozite denarnico';

  @override
  String removeWalletTitle(String name) {
    return 'Odstranim $name s tega telefona?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Vaš bitcoin ostane na napravi. Kadar koli ga lahko znova dodate.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute te denarnice ne bo več prikazoval. Nič ni porabljeno ali premaknjeno.';

  @override
  String get removeWalletTrackedBody =>
      'Kute tega naslova ne bo več spremljal. Nič ni porabljeno ali premaknjeno.';

  @override
  String get removeWalletHotBody =>
      'Povrnete jo lahko samo z njeno obnovitveno frazo. Prepričajte se, da jo imate zapisano.';

  @override
  String get removeWalletPasskeyBody =>
      'Pozneje jo lahko znova dodate z računom, s katerim ste jo ustvarili.';

  @override
  String get removeWalletAction => 'Odstrani';

  @override
  String get forgotPinTitle => 'Ste pozabili PIN?';

  @override
  String get forgotPinBody =>
      'Znova jo dodajte s ključem za dostop ali z 12 besedami.';

  @override
  String get forgotPinAction => 'Odstrani in začni znova';

  @override
  String get walletTypeHardware => 'Strojna denarnica';

  @override
  String get walletTypeViewOnly => 'Samo ogled';

  @override
  String get walletTypeTracked => 'Spremljan naslov';

  @override
  String get walletTypeBitcoin => 'Bitcoin denarnica';

  @override
  String get walletTypeKute => 'Kute denarnica';

  @override
  String get walletPublicKey => 'Javni ključ denarnice';

  @override
  String get walletPublicKeyShowFull => 'Prikaži celoten ključ';

  @override
  String get sparkRecoveryNote =>
      'Spark je hitra plast nad Bitcoinom, kjer Kute hrani vaše stanje. Nadzorujete ga samo vi. Običajna denarnica Bitcoin s temi besedami tega stanja ne bo pokazala. Obnovite jih v denarnici, ki podpira Spark, na primer Kute, Wallet of Satoshi ali Glow podjetja Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Teh besed nikoli ne delite. Kdor jih ima, lahko vzame vse iz te denarnice.';

  @override
  String get viewOnlyWalletTitle => 'Denarnica samo za ogled';

  @override
  String get seedWordsViewOnlyNote =>
      'Ta denarnica je samo za ogled. Njeni ključi niso na tem telefonu, zato ni obnovitvene fraze za prikaz.';

  @override
  String get exportCollectingActivity => 'Zbiranje dejavnosti';

  @override
  String get exportBuildingReport => 'Pripravljanje poročila';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Podatki za podporo in tehnične možnosti';

  @override
  String get settingsServerDefault => 'Privzeto';

  @override
  String get settingsServerCustom => 'Po meri';

  @override
  String get settingsServerCustomSubtitle => 'Vaš lastni strežnik';

  @override
  String get settingsMoreServers => 'Več strežnikov';

  @override
  String get settingsServerAddress => 'Naslov strežnika';

  @override
  String get settingsServerAddressExample =>
      'Na primer electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Vnesite naslov strežnika, kot je electrum.example.com:50002, ali naslov https.';

  @override
  String get importScanQrDescription =>
      'Skenirajte kodo QR, prikazano na napravi';

  @override
  String get importFileDescription =>
      'Naložite datoteko, ki jo je izvozila naprava';

  @override
  String get importPasteDescription => 'Sem prilepite ključ';

  @override
  String get importPasteHint => 'Prilepite javni ključ iz naprave';

  @override
  String get importKeyLooksGood => 'Videti je v redu';

  @override
  String get importCustomPath => 'Po meri';

  @override
  String get importWhereIsQr => 'Kje najdem kodo QR?';

  @override
  String get scannerKeepInFrame => 'Kodo držite v okvirju';

  @override
  String get trackAddressPasteHint => 'Prilepite Bitcoin naslov';

  @override
  String get trackAddressWatchOnlyNote =>
      'Ta naslov lahko spremljate, ne morete pa pošiljati z njega.';

  @override
  String get trackAddressHeroTitle => 'Spremljajte Bitcoin naslov';

  @override
  String get trackAddressHeroSubtitle =>
      'Oglejte si njegovo stanje in dejavnost v Kute.';

  @override
  String get settingsBackupAndRecovery => 'Varnostna kopija in obnova';

  @override
  String get settingsBackupAndRecoverySubtitle =>
      'Oglejte si obnovitveno frazo';

  @override
  String get recoveryPhraseCopied =>
      'Obnovitvena fraza kopirana. Odložišče se počisti čez 60 sekund.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Obnovitvene fraze za $walletName ni bilo mogoče prikazati. Poskusite znova.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Obnovitvene fraze ni bilo mogoče naložiti. Poskusite znova.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Za ogled obnovitvene fraze vnesite PIN';

  @override
  String get recoveryPhraseInvalid =>
      'Te besede ne tvorijo veljavne obnovitvene fraze. Preverite vsako besedo in poskusite znova.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Vnesite obnovitveno frazo, da povrnete denarnico.';

  @override
  String get recoveryPhraseSectionLabel => 'Obnovitvena fraza';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Vaše denarnice ni bilo mogoče najti. Poskusite znova ali se prijavite s svojimi 12 besedami.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Te denarnice ni bilo mogoče odpreti. Poskusite znova ali se prijavite s svojimi 12 besedami.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Denarnica ni bila najdena. Prijavite se s svojimi 12 besedami.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Odklepanje z $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Nastavite denarnico';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute za zaščito denarnice uporablja $method. Ničesar vam ni treba zapisati.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Uporabi $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Vaša prijava je shranjena v: $account. Ohranite ta račun in na novem telefonu se boste lahko znova prijavili.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'račun Apple';

  @override
  String get passkeyChoiceGoogleAccount => 'račun Google';

  @override
  String get passkeyChoiceCancelled =>
      'Nastavitev preklicana. Nič ni bilo ustvarjeno.';

  @override
  String get passkeyBackupSyncing => 'Sinhronizacija varnostne kopije…';

  @override
  String get passkeyFinishBackupTitle => 'Dokončajte shranjevanje te denarnice';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Shrani ime, nikoli zasebnih ključev';

  @override
  String get passkeyFinishBackupBody =>
      'Potrdite s ključem za dostop, da se shrani ime te denarnice in jo nov telefon najde. Vaši zasebni ključi se nikoli ne delijo.';

  @override
  String get passkeyFinishBackupFailed =>
      'Imena te denarnice ni bilo mogoče shraniti. Preverite povezavo in poskusite znova.';

  @override
  String get passkeyCreateNewTitle => 'Ključ za dostop ni bil najden';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nič ni bilo ustvarjeno. Želite namesto tega ustvariti nov ključ za dostop za to denarnico z $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Ustvari nov ključ za dostop';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return '$method ni bilo mogoče nastaviti. Vaša denarnica je bila namesto tega ustvarjena z obnovitvenimi besedami.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'prstni odtis';

  @override
  String get biometricFaceUnlock => 'odklepanje z obrazom';

  @override
  String get confirmationAddressTracked => 'Naslov dodan';

  @override
  String get errorCopyCreateWallet =>
      'Denarnice ni bilo mogoče ustvariti. Poskusite znova.';

  @override
  String get errorCopySetPin =>
      'PIN-a ni bilo mogoče shraniti. Poskusite znova.';

  @override
  String get errorCopyUnlock =>
      'Kute ni bilo mogoče odkleniti. Poskusite znova.';

  @override
  String get errorCopyRecoverWallet =>
      'Te denarnice ni bilo mogoče obnoviti. Preverite besede in poskusite znova.';

  @override
  String get errorCopyImportWallet =>
      'Te denarnice ni bilo mogoče dodati. Poskusite znova.';

  @override
  String get errorCopyTrackAddress =>
      'Tega naslova ni bilo mogoče dodati. Poskusite znova.';

  @override
  String get errorCopyReadFile =>
      'Datoteke ni bilo mogoče prebrati. Poskusite znova.';

  @override
  String get errorCopyExport =>
      'Poročila ni bilo mogoče pripraviti. Poskusite znova.';

  @override
  String get errorCopyChangePin =>
      'PIN-a ni bilo mogoče posodobiti. Poskusite znova.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute te denarnice ni mogel shraniti na ta telefon. Nič ni bilo izbrisano. Poskusite znova.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Ta pot začasno ni na voljo. Poskusite znova pozneje.';

  @override
  String get pleaseSetUpPINFirst => 'Najprej nastavite PIN';

  @override
  String connectingToDevice(String device) {
    return 'Povezovanje z $device ...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Podatkov denarnice ni bilo mogoče pridobiti.';

  @override
  String get enterPINOnJadeDevice => 'Vnesite PIN na napravi Jade ...';

  @override
  String get orderCancelled => 'Naročilo preklicano';

  @override
  String get cannotSellTokenUnavailable =>
      'Prodaja ni mogoča: ID žetona ni na voljo';

  @override
  String soldShares(String shares, String outcome) {
    return 'Prodani deleži za $outcome: $shares';
  }

  @override
  String get loadingAccount => 'Nalaganje računa ...';

  @override
  String get outcomeNotAvailable => 'Ta izid še ni na voljo za trgovanje.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Naročilo oddano: $shares deležev za $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Ta funkcija je omejena v regiji, v kateri je videti vaša internetna povezava. Če niste tam, preverite nastavitve VPN.';

  @override
  String get ohlcOpen => 'Odpiranje: ';

  @override
  String get ohlcHigh => 'Najvišja: ';

  @override
  String get ohlcLow => 'Najnižja: ';

  @override
  String get ohlcClose => 'Zapiranje: ';

  @override
  String get ok => 'V redu';

  @override
  String get betaSurveyTitle => 'Povejte nam nekaj o sebi';

  @override
  String get betaSurveySubtitle =>
      'Tako lahko Kute prilagodimo ljudem, kot ste vi. Povsem neobvezno.';

  @override
  String get betaSurveyGender => 'SPOL';

  @override
  String get betaSurveyMale => 'Moški';

  @override
  String get betaSurveyFemale => 'Ženski';

  @override
  String get betaSurveyAge => 'STAROSTNA SKUPINA';

  @override
  String get betaSurveyContinue => 'Nadaljuj';

  @override
  String get betaSurveySkip => 'Preskoči ta korak';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Najmanjši znesek na naročilo je $amount.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Največji znesek na naročilo je $amount.';
  }

  @override
  String get cashAppWaitingPayment => 'Čakanje na vaše plačilo';

  @override
  String get cashAppScanInvoice =>
      'Ali pa račun skenirajte s katero koli Lightning denarnico.';

  @override
  String get cashAppCopyInvoice => 'Kopiraj račun';

  @override
  String get cashAppInvoiceCopied => 'Račun kopiran';

  @override
  String get cashAppWaitingForApp => 'Čakanje na Cash App';

  @override
  String get cashAppOpenAgain => 'Znova odpri Cash App';

  @override
  String get cashAppRefundNote => 'Če ste že plačali, vam bo znesek vrnjen.';

  @override
  String get cashAppPaymentWindowEnded => 'Čas za plačilo je potekel';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Čas za plačilo je potekel. Preverjanje končnega stanja.';

  @override
  String get cashAppCheckStatus => 'Preveri stanje';

  @override
  String get cashAppCreateNewPurchase => 'Ustvari nov nakup';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Prejšnji nakup ostane v Dejavnosti. Vsako že poslano plačilo se bo še naprej spremljalo.';

  @override
  String get cashAppCancelPurchase => 'Prekliči nakup';

  @override
  String get cashAppCancelPurchaseTitle => 'Prekličem ta nakup?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Račun bo odstranjen iz Dejavnosti in od njega ne bo pričakovano nič več. Prekličite samo, če plačila v Cash App še niste poslali. Že poslano plačilo bo vseeno prispelo.';

  @override
  String get cashAppKeepPurchase => 'Obdrži';

  @override
  String get cashAppPurchaseCancelled => 'Nakup preklican';

  @override
  String get cashAppInvoice => 'Račun Cash App';

  @override
  String get cashAppBitcoinPurchased => 'Kupljen Bitcoin';

  @override
  String get cashAppDollarsPurchased => 'Kupljeni dolarji';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Naslova za prejem za $name ni bilo mogoče pridobiti. Poskusite znova.';
  }

  @override
  String get openCashApp => 'Odpri Cash App';

  @override
  String get purchaseProcessing => 'Obdelava nakupa ...';

  @override
  String get purchaseFailed => 'Nakup ni uspel';

  @override
  String get tryAgain => 'Poskusi znova';

  @override
  String get shareLink => 'Deli';

  @override
  String get deletePayLink => 'Izbriši';

  @override
  String get receiveInto => 'Prejmi v';

  @override
  String get receiveScanOrShareSubtitle =>
      'Skenirajte ali delite to kodo, da prejmete plačilo.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sinhronizacija denarnice. Naslov se bo prikazal čez trenutek.';

  @override
  String get receiveBeneficiary => 'Prejemnik';

  @override
  String get receiveFailedToGetRate => 'Tečaja ni bilo mogoče pridobiti';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Napaka omrežja. Tapnite za ponovni poskus.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Vaš račun za Napovedi se še nastavlja. Poskusite znova čez trenutek.';

  @override
  String get receiveConnectionFailed => 'Povezava ni uspela.';

  @override
  String get receiveAuthenticationFailed => 'Preverjanje pristnosti ni uspelo.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Naslova na napravi Jade ni bilo mogoče preveriti.';

  @override
  String get receivePickANewHandle =>
      'Izberite novo ime, s katerim vam bodo ljudje plačevali.';

  @override
  String get receiveQrFormatUnified => 'Poenoteno';

  @override
  String get receiveQrFormatBitcoinOnly => 'Samo Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Samo Lightning';

  @override
  String get receiveQrCodeLabel => 'Koda QR';

  @override
  String get receiveCopyAndPaste => 'Kopiraj in prilepi';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Podpisovanje je bilo preklicano ali ni uspelo.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Preverite, ali se ti podatki ujemajo s prikazom na napravi.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Pošiljanje $amount $unit Bitcoina na $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Uporabljate PIN prek QR? Najprej tukaj odklenite Jade';

  @override
  String get receiveConnecting => 'Povezovanje ...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Pred potrditvijo preverite naslov in znesek na zaslonu naprave Jade.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Pred potrditvijo preverite naslov in znesek na zaslonu naprave Ledger.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Ta zahteva za dvig nima razpoložljivega stanja.';

  @override
  String get receiveLightningWithdrawal => 'Lightning dvig';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ta povezava za dvig je že bila uporabljena.';

  @override
  String get receiveWithdrawalLinkExpired => 'Ta povezava za dvig je potekla.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Storitve za dvig ni bilo mogoče doseči. Preverite povezavo in poskusite znova.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Na tej sliki ni kode QR.';

  @override
  String get receiveCameraUnavailable => 'Kamera ni na voljo';

  @override
  String get receiveProcessing => 'Obdelava ...';

  @override
  String get receiveGallery => 'Galerija';

  @override
  String get walletsSpendingAccountSection => 'Račun za porabo';

  @override
  String get walletsHardwareWalletsSection => 'Strojne denarnice';

  @override
  String get walletsWatchAnAddressSection => 'Spremljaj naslov';

  @override
  String get walletsBank => 'Banka';

  @override
  String get walletsBankConnectionsComingSoon => 'Povezave z bankami. Kmalu.';

  @override
  String get walletsExchange => 'Borza';

  @override
  String get walletsExchangeImportComingSoon => 'Uvoz iz borze. Kmalu.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Kmalu.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Kmalu.';

  @override
  String get walletsSoon => 'Kmalu';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Povezava z vašo napravo $device ni uspela.';
  }

  @override
  String get walletsConnectionFailed => 'Povezava ni uspela';

  @override
  String get walletsAuthenticationFailed => 'Preverjanje pristnosti ni uspelo';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Odklenite Jade in pojdite na Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Uporabljate PIN prek QR? Najprej tukaj odklenite Jade';

  @override
  String get walletsJadeQrAppearScan =>
      'Na zaslonu naprave Jade se bo prikazala koda QR. Za skeniranje tapnite spodaj.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Na napravi $device pojdite na Export Xpub in prikažite kodo QR.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tapnite spodaj, da skenirate kodo QR z naprave.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Vklopite Jade in preverite, ali je Bluetooth vklopljen.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Za povezavo tapnite spodaj. Ko vas Jade pozove, vnesite PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'V računalniku in telefonu popolnoma zaprite Ledger Live.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Vklopite in odklenite napravo Ledger.';

  @override
  String get walletsAdvanced => 'Napredno';

  @override
  String get walletsAddressType => 'Vrsta naslova';

  @override
  String get walletsAddressTypeHelper =>
      'Večina sodobnih denarnic uporablja Native SegWit. To spremenite samo, če vam to naroči naprava.';

  @override
  String get walletsDerivationPath => 'Pot izpeljave';

  @override
  String get walletsUsingCustomPathWarning =>
      'Uporabljate pot po meri. Prepričajte se, da se ujema s strojno denarnico.';

  @override
  String get walletsConnect => 'Poveži';

  @override
  String get walletsImportXpubExplainer =>
      'Povežite napravo, da uvozite njen javni ključ. Kute lahko prikazuje stanje in prejema sredstva, ključi pa ostanejo na napravi.';

  @override
  String get walletsInvalidKeyHint =>
      'To še ni videti kot veljaven javni ključ';

  @override
  String get walletsInvalidAddressHint =>
      'To še ni videti kot veljaven Bitcoin naslov';

  @override
  String get walletsOtherWaysToImport => 'Drugi načini uvoza';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Vklopite Jade in ga odklenite s PIN-om.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Prepričajte se, da je Bluetooth vklopljen na obeh napravah.';

  @override
  String get walletsFixKeepJadeClose => 'Jade držite blizu telefona.';

  @override
  String get walletsFixCloseLedgerLive =>
      'V računalniku in telefonu zaprite Ledger Live.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Odklenite Ledger in odprite aplikacijo Bitcoin.';

  @override
  String get walletsTryAgain => 'Poskusi znova';

  @override
  String get walletsSupportedModels => 'Podprti modeli';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Na napravi $device izvozite denarnico v datoteko (kartica SD ali shramba).';
  }

  @override
  String get walletsTapToImportFile => 'Za uvoz datoteke tapnite spodaj.';

  @override
  String get walletsTrackedAddress => 'Spremljan naslov';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Za to denarnico ni shranjene obnovitvene fraze.';

  @override
  String get walletsNoAddressStored =>
      'Za to denarnico ni shranjenega naslova.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Varno za deljenje. Kdor ima to, lahko vidi stanje in zgodovino te denarnice, ne more pa porabljati.';

  @override
  String get walletsNoXpubStored => 'Za to denarnico ni shranjenega xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Varno za deljenje z aplikacijami samo za ogled. Ne omogoča porabe.';

  @override
  String get accountName => 'Ime računa';

  @override
  String get walletsCheckingYourDevice => 'Preverjanje naprave …';

  @override
  String get walletsNotAvailableOnDevice => 'Ni na voljo v tej napravi.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Ni obnovitvene fraze za upravljanje.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Namesto tega boste zapisali obnovitveno frazo iz 12 besed.';

  @override
  String get walletsShown12WordsWarning =>
      'Prikazana vam bo obnovitvena fraza iz 12 besed. Kdor jo ima, lahko dostopa do vaše denarnice. Zapišite jo na varno mesto.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Delite svojo kodo in zaslužite do $rate tega, kar Kute zasluži s prijatelji, ki jih povabite.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Delite svojo kodo in zaslužite delež tega, kar Kute zasluži s prijatelji, ki jih povabite.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Uporabljam Kute. Pridruži se prek moje povezave in dobi $discount popusta pri provizijah Kute: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Uporabljam Kute. Pridruži se prek moje povezave: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Uporabljam Kute. Pridruži se z mojo kodo $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Uporabljam Kute. Pridruži se z mojo kodo $code in dobi $discount popusta pri provizijah Kute.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Potrdite povabilo prijatelja in dobite $discount popusta pri provizijah Kute.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Potrdite povabilo prijatelja.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Če vas je povabil prijatelj, vnesite njegovo kodo in dobite $discount popusta pri provizijah Kute.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Če vas je povabil prijatelj, vnesite njegovo kodo.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Povabite prijatelje in zaslužite delež tega, kar Kute zasluži z njimi.';

  @override
  String get accountCouldntLoadEarnData =>
      'Podatkov o zaslužku ni bilo mogoče naložiti';

  @override
  String get accountTryAgain => 'Poskusi znova';

  @override
  String get accountCopyLink => 'Kopiraj povezavo';

  @override
  String get accountLinkCopied => 'Povezava kopirana';

  @override
  String get accountCodeCopied => 'Koda kopirana';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Uporabljam Kute. Pridruži se prek moje povezave in dobi $discount popusta pri provizijah Kute: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Uporabljam Kute. Pridruži se z mojo kodo $code in dobi $discount popusta pri provizijah Kute.';
  }

  @override
  String get accountPendingPayout => 'Izplačilo v teku';

  @override
  String get accountPaidToDate => 'Doslej izplačano';

  @override
  String get accountEarnings => 'Zaslužek';

  @override
  String get accountNotEnoughDataYet => 'Še ni dovolj podatkov';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate pri $count prijateljih';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Prijatelji imajo $discount popusta pri provizijah Kute, dokler so z vami.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Zaslužite $rate provizij svojih prijateljev';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Oni imajo $discount popusta pri provizijah Kute';
  }

  @override
  String get referralShareInvite => 'Deli povabilo';

  @override
  String get referralFriendsJoined => 'Pridruženi prijatelji';

  @override
  String get referralYourRate => 'Vaša stopnja';

  @override
  String get referralTopRate => 'Imate najvišjo stopnjo';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prijateljev',
      few: '$count prijatelji',
      two: '$count prijatelja',
      one: '$count prijatelj',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Delite svojo povezavo';

  @override
  String get referralStepShareLine =>
      'Prijateljem pošljite svojo povezavo ali kodo.';

  @override
  String get referralStepJoin => 'Pridružijo se in trgujejo';

  @override
  String referralStepEarn(String rate) {
    return 'Zaslužite $rate njihovih provizij';
  }

  @override
  String get accountPayments => 'Izplačila';

  @override
  String get accountYourFriends => 'Vaši prijatelji';

  @override
  String accountUserNumber(int number) {
    return 'Uporabnik #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Imate kodo prijatelja?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Vnesite jo, da prijatelju pripišete zaslugo in dobite $discount popusta pri provizijah Kute.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Vnesite jo, da prijatelju pripišete zaslugo.';

  @override
  String get accountCodeHint => 'KODA';

  @override
  String get accountApplyCode => 'Uporabi kodo';

  @override
  String accountCodeApplied(String discount) {
    return 'Koda uporabljena. Zdaj imate $discount popusta pri provizijah Kute.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Koda uporabljena.';

  @override
  String get accountCodeDoesntExist => 'Ta koda ne obstaja.';

  @override
  String get accountFriendCodeAlreadySet => 'Kodo prijatelja ste že nastavili.';

  @override
  String get accountCodeEntryClosed => 'Vnos kode se zapre po 7 dneh.';

  @override
  String get accountCantUseOwnCode => 'Svoje kode ne morete uporabiti.';

  @override
  String get accountSomethingWentWrong =>
      'Prišlo je do napake. Poskusite znova.';

  @override
  String get accountFollowSystemTheme => 'Sledi sistemski temi';

  @override
  String get accountThemeMatchesDevice => 'Tema se ujema z napravo';

  @override
  String get accountPreparingExport => 'Pripravljanje izvoza ...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Nalaganje $walletName ...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Denarnica $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return '$input ni dosegljiv. Preverite gostitelja in vrata ali izberite prednastavljeni strežnik.';
  }

  @override
  String get accountWallet => 'Denarnica';

  @override
  String get accountHardwareWallets => 'Strojne denarnice';

  @override
  String get accountWatchOnly => 'Samo ogled';

  @override
  String get accountOpenPositions => 'Odprte pozicije';

  @override
  String get accountSpendableBalance => 'Razpoložljivo stanje';

  @override
  String get betCouldNotLoadTopic =>
      'Te teme ni bilo mogoče naložiti. Povlecite za ponovni poskus.';

  @override
  String get betNoOpenMarketsInTopic => 'V tej temi trenutno ni odprtih trgov.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimalni znesek je $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitna cena';

  @override
  String betMarketPrice(String price) {
    return 'Trg $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Lahko se izvrši takoj po vaši ceni ali boljši. Neizvršeni deleži ostanejo v Odprtih naročilih, dokler niso izvršeni ali preklicani.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Oddaj $amount z limitom $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Napovej $side za $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Napovej za $amount';
  }

  @override
  String get betPredictionPlaced => 'Napoved oddana';

  @override
  String get betCouldNotPlacePrediction => 'Napovedi ni bilo mogoče oddati';

  @override
  String get betFundsSafeRetryOrClose =>
      'Vaša sredstva so varna. Poskusite znova ali zaprite. Nič se ni zataknilo.';

  @override
  String get betPlacingOrder => 'Oddajanje naročila';

  @override
  String get betSendingBitcoin => 'Pošiljanje bitcoina';

  @override
  String get betContactingPolymarket => 'Povezovanje s Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Preklopite na denarnico za porabo';

  @override
  String get betAddSpendingWallet => 'Dodaj denarnico za porabo';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Napovedi se oddajo iz denarnice za porabo. Vaš trenutni račun je samo za podpisovanje in ne more oddajati naročil.';

  @override
  String get betNeedSpendingWallet =>
      'Za oddajo napovedi potrebujete denarnico za porabo. Strojni računi, računi samo za ogled in spremljani računi ne morejo podpisovati naročil.';

  @override
  String get betSwitchWallet => 'Zamenjaj denarnico';

  @override
  String get betCreateSpendingWallet => 'Ustvari denarnico za porabo';

  @override
  String betYesPrice(String price) {
    return 'Da $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ne $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Oddajanje naročila ...';

  @override
  String get betCurrentValue => 'Trenutna vrednost';

  @override
  String betPercentChance(String percent) {
    return '$percent % verjetnost';
  }

  @override
  String get betShares => 'Deleži';

  @override
  String get betInvested => 'Vloženo';

  @override
  String betEndsDate(String date) {
    return 'Konec $date';
  }

  @override
  String get betNoHistoryYet => 'Še ni zgodovine';

  @override
  String get betClosingConditions => 'Pogoji zaključka';

  @override
  String get betMarketCategory => 'Trg';

  @override
  String get betLiveUpper => 'V ŽIVO';

  @override
  String get betVersus => 'proti';

  @override
  String get betEndsIn => 'Konec čez';

  @override
  String get betYesChance => 'Verjetnost za Da';

  @override
  String get betAwaitingLiquidity => 'Še ni odprto';

  @override
  String get betNoPricesYet => 'Še ni cen';

  @override
  String get betTapMarketToPredict => 'Tapnite trg za napoved';

  @override
  String get betMarketsSuffix => 'trgov';

  @override
  String get betNo => 'Ne';

  @override
  String get betDraw => 'Neodločeno';

  @override
  String get bet24hVolume => 'Obseg 24 h';

  @override
  String get betTotalVolume => 'Skupni obseg';

  @override
  String get betLiquidity => 'Likvidnost';

  @override
  String get betMarketInfo => 'Podatki o trgu';

  @override
  String get betLivestream => 'Prenos v živo';

  @override
  String get betAbout => 'O trgu';

  @override
  String get betResolution => 'Razrešitev';

  @override
  String get betMarketCreated => 'Trg ustvarjen';

  @override
  String get betTradingIsOpen => 'Trgovanje je odprto';

  @override
  String get betTradingActive => 'Trgovanje aktivno';

  @override
  String get betBuyAndSellShares => 'Kupujte in prodajajte deleže';

  @override
  String get betMarketCloses => 'Trg se zapre';

  @override
  String get betDateTbd => 'Datum bo določen';

  @override
  String get betWinnersPaid => 'Zmagovalci prejmejo 1,00 \$ na delež';

  @override
  String get betGroupMoneyline => 'Zmagovalec';

  @override
  String get betGroupSpread => 'Hendikep';

  @override
  String get betGroupTotals => 'Več/manj';

  @override
  String get betGroupProps => 'Druge napovedi';

  @override
  String get betGroupOther => 'Drugo';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitna prodaja oddana po $price. Neizvršene deleže spremljajte v Odprtih naročilih.';
  }

  @override
  String get betPositionSold => 'Pozicija prodana';

  @override
  String get betCouldNotSell => 'Prodaja ni uspela';

  @override
  String get betSharesSafeRetryOrClose =>
      'Vaši deleži so varni. Poskusite znova ali zaprite. Nič se ni zataknilo.';

  @override
  String get betSellAt => 'Prodaj po';

  @override
  String betSharesCount(String count) {
    return 'Deleži: $count';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Povpr. $avg  ·  Zdaj $now';
  }

  @override
  String get betSellingEllipsis => 'Prodajanje ...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Prodaj po $price · limit';
  }

  @override
  String get betPlaceLimit => 'Nastavi limitno ceno';

  @override
  String get sellNow => 'Prodaj zdaj';

  @override
  String get betPositionCleared => 'Pozicija počiščena';

  @override
  String get predictDustSellError =>
      'Tega izida nihče več ne kupuje. Njegova cena je praktično 0 \$, zato teh deležev ni mogoče prodati. Ko bo trg razrešen, lahko pozicijo počistite.';

  @override
  String get betAlreadyClaimedRefreshing => 'Že prevzeto. Osveževanje …';

  @override
  String get betClaimNothingHeld =>
      'Že prodano ali prevzeto. Pri tej napovedi ni več ničesar za prevzem.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket ta rezultat še beleži. Vaših $amount bo za prevzem čez nekaj minut.';
  }

  @override
  String get betNoPayout => 'Brez izplačila';

  @override
  String betClaimAmount(String amount) {
    return 'Prevzemi $amount';
  }

  @override
  String get betClearPosition => 'Počisti pozicijo';

  @override
  String get betOpenOrders => 'Odprta naročila';

  @override
  String get betLoadingEllipsis => 'Nalaganje …';

  @override
  String get betNoRestingOrders =>
      'Ni čakajočih naročil.\nTukaj se prikažejo limitna naročila, ki jih oddate.';

  @override
  String get betCouldNotCancel => 'Preklic ni uspel. Poskusite znova.';

  @override
  String get betBuyUpper => 'NAKUP';

  @override
  String get betSellUpper => 'PRODAJA';

  @override
  String get betOrder => 'Naročilo';

  @override
  String get betLimitPending => 'Limit · v čakanju';

  @override
  String betExecutesAt(String price) {
    return 'Izvrši se po $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Kupi, ko cena pade na $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Kupi, ko cena doseže $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Proda, ko cena zraste na $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Proda, ko cena doseže $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Nakup deležev: $count · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Prodaja deležev: $count · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % izvršeno, delno ujemanje';
  }

  @override
  String get betRestingBuyNote =>
      'Čaka v knjigi naročil. V vaših pozicijah se ne prikaže, dokler se ne izvrši.';

  @override
  String get betRestingSellNote =>
      'Čaka v knjigi naročil. Vaši deleži ostanejo zadržani, dokler se ne izvrši.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Usmerjanje v vašo Bitcoin denarnico …';

  @override
  String betEndsCountdown(String time) {
    return 'KONEC $time';
  }

  @override
  String get depositToPickerTitle => 'Polog v';

  @override
  String get depositPickHowYouWantToPay => 'Izberite, kako želite plačati.';

  @override
  String get homeNavConversionStarted => 'Pretvorba začeta';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning ali Spark naslov';

  @override
  String get sendAutoSwapFromBitcoin => 'Iz vašega Bitcoina';

  @override
  String get sendAddressNotIdentified => 'Naslov ni prepoznan';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Za nadaljevanje izberite omrežje na seznamu';

  @override
  String get sendOtherCrypto => 'Druge kriptovalute';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kam naj prispe denar?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Denarnica se je med pripravo spremenila. Tapnite Poskusi znova, da pripravite znova s trenutno denarnico.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ta znesek je pod minimumom omrežja za on-chain transakcijo. Poskusite z večjim zneskom ali izberite nižjo provizijo.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Stanje ne zadošča za znesek in omrežno provizijo. Znižajte znesek ali tapnite 100 %, da pošljete vse.';

  @override
  String get sendFeeChangedTryAgain =>
      'Omrežna provizija se je od pregleda spremenila. Iz denarnice ni odšlo nič. Poskusite znova, da vidite novi znesek.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Ciljni naslov je neveljaven.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ta denarnica pošilja on-chain Bitcoin. Za plačilo prek Lightning preklopite na denarnico za porabo.';

  @override
  String get sendFromPickerTitle => 'Pošlji iz';

  @override
  String get sendHowMuchBitcoin => 'Koliko Bitcoina?';

  @override
  String get sendHowMuch => 'Koliko?';

  @override
  String get sendWhereShouldItLand => 'Kam naj prispe?';

  @override
  String get sendReview => 'Pregled';

  @override
  String get sendConfirmTheDetails => 'Potrdite podrobnosti.';

  @override
  String get sendSign => 'Podpiši';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Transakcijo podpišite na napravi.';

  @override
  String get sendCalculatingEllipsis => 'Izračunavanje …';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Trenutna ponudba · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Trenutna ponudba · $provider · provizija $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Na voljo · $balance';
  }

  @override
  String get sendEstimatedTime => 'Ocenjeni čas';

  @override
  String get sendNetworkSpeed => 'Hitrost omrežja';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Potrebno ₿$needed · na voljo ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Znesek je premajhen za on-chain pošiljanje. Povečajte znesek.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Znesek je pod minimumom omrežja. Povečajte znesek.';

  @override
  String get sendDestinationAddressIsInvalid => 'Ciljni naslov je neveljaven.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Provizija za usmerjanje';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Ta zahteva za plačilo podpira samo Lightning. Za plačilo preklopite na denarnico, ki podpira Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Prilepite Bitcoin naslov';

  @override
  String get sendPasteAddressOrLightning => 'Prilepite naslov ali @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ta denarnica pošilja on-chain Bitcoin. Za plačilo prek Lightning preklopite na denarnico za porabo.';

  @override
  String get sendSendingEllipsis => 'Pošiljanje …';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Sredstva takoj zapustijo vašo denarnico';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Pripravljanje nepodpisane transakcije …';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Transakcije ni bilo mogoče pripraviti';

  @override
  String get sendUnknownError => 'Neznana napaka';

  @override
  String get sendSendFailed => 'Pošiljanje ni uspelo';

  @override
  String get sendReadyToSend => 'Pripravljeno za pošiljanje';

  @override
  String get sendSteps => 'Koraki';

  @override
  String get sendProgress => 'Napredek';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Ne zapirajte aplikacije, dokler se to ne konča.';

  @override
  String get activityTracked => 'Spremljano';

  @override
  String get activitySignerDevices => 'Naprave za podpisovanje';

  @override
  String get activityNoAccountsMatchAction =>
      'Nobeden od računov ne ustreza temu dejanju.';

  @override
  String get activityUtxos => 'Kovanci';

  @override
  String get activityBitcoinWaiting => 'Bitcoin čaka';

  @override
  String get activityTapToAddToWallet => 'Tapnite za dodajanje v denarnico';

  @override
  String get activityDepositWaiting => 'Polog čaka';

  @override
  String get activityTapToAddToBalance => 'Tapnite, da ga dodate v stanje';

  @override
  String get activityAddingToBalance => 'Dodaja se v stanje…';

  @override
  String depositStatusConfirming(String current) {
    return 'Potrjevanje · $current od 3';
  }

  @override
  String get depositStatusWaitingFee => 'Čaka na nižjo provizijo';

  @override
  String get depositStatusFailed => 'Še ni bilo mogoče dodati';

  @override
  String get depositAutoAfterConfirmations =>
      'Doda se samodejno, pogosto v nekaj minutah in najpozneje po 3 potrditvah. Od prve potrditve ga boste morda lahko prevzeli prej, proti plačilu provizije.';

  @override
  String get activityClaimNowAvailable => 'Na voljo za prevzem zdaj';

  @override
  String get depositReasonFeeHigh =>
      'Provizija za dodajanje je trenutno nenavadno visoka. Doda se samodejno, ko pade, lahko pa ga prevzamete zdaj.';

  @override
  String get depositReasonFailed =>
      'Še ga ni bilo mogoče dodati. Poskusite znova.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Prevzemi zdaj · provizija $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Provizija za takojšen prevzem';

  @override
  String get depositWaitForLowerFee => 'Počakaj na nižjo provizijo';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount čaka na dodajanje v stanje';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Potrdite provizijo do $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Vašega bitcoina ni bilo mogoče dodati';

  @override
  String get activityAddToWallet => 'Dodaj v denarnico';

  @override
  String get activityArriving => 'Prihaja';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current od 3 potrditev';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current od 3 potrditev. Vaš bitcoin je pripravljen za uporabo najpozneje po tretji, pogosto prej.';
  }

  @override
  String get activityFeeLimit => 'Omejitev provizije';

  @override
  String activityUpToAmount(String amount) {
    return 'Do $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Izračunana ob dodajanju';

  @override
  String get activityBitcoinAdded => 'Bitcoin dodan v denarnico';

  @override
  String get activityBitcoinAddedPending =>
      'Prikaz v stanju lahko traja nekaj minut.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Za dodajanje tega bitcoina je potrebna omrežna provizija $amount, kar presega vašo omejitev. Omejitev zvišajte v razdelku Napredno in poskusite znova.';
  }

  @override
  String get receiveMoreOptions => 'Več možnosti';

  @override
  String get investingTrailingStop => 'Drseči stop';

  @override
  String get receiveCreateRequest => 'Ustvari zahtevo';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Pošljite USDC v omrežju Polygon. Ob prejemu se pretvori v bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Pošljite USDC v omrežju Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Sprejet je tudi premoščeni USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Vračilo';

  @override
  String get activityNetworkFee => 'Omrežna provizija';

  @override
  String get activityOtherOutputs => 'Drugo';

  @override
  String get activityNeedsAttention => 'Potrebna pozornost';

  @override
  String get activityStatusCode => 'Koda stanja';

  @override
  String get activityNoLongerTracked => 'Ni več spremljano';

  @override
  String get activityLegacyOrderNote =>
      'Kute tega ponudnika ne podpira več, zato se to naročilo ne posodablja. Podrobnosti prikazujejo zadnje stanje, ki ga je Kute videl.';

  @override
  String get activityTrackExchange => 'Spremljaj to menjavo';

  @override
  String get activityViewOnBlockchain => 'Prikaži v verigi blokov';

  @override
  String get searchIdlePrompt => 'Iščite transakcije, Napovedi in Investiranje';

  @override
  String get searchInvestingMarket => 'Trg Investiranja';

  @override
  String get searchCryptoMarkets => 'Kripto trgi';

  @override
  String get activitySender => 'Pošiljatelj';

  @override
  String get depositAddFailed =>
      'Tega bitcoina ni bilo mogoče dodati v denarnico. Poskusite znova.';

  @override
  String get receiveRequestFailed =>
      'Zahteve za plačilo ni bilo mogoče ustvariti. Poskusite znova.';

  @override
  String get receiveDepositAddressFailed =>
      'Naslova za polog ni bilo mogoče ustvariti. Poskusite znova.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Druge kriptovalute lahko prispejo samo v denarnico za porabo. Preklopite nanjo in poskusite znova.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Ta kriptovaluta in omrežje še nista na voljo za pologe. Izberite drugo.';

  @override
  String get activityStables => 'Stabilni';

  @override
  String get activityBitcoinWallet => 'Bitcoin denarnica';

  @override
  String get activityNoBalancesYet => 'Še ni stanj';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kovancev',
      few: '$count kovanci',
      two: '$count kovanca',
      one: '$count kovanec',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'črta v živo';

  @override
  String get activityToday => 'Danes';

  @override
  String get activityYesterday => 'Včeraj';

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
    return 'Dobljeno · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Izgubljeno · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Napoved · $name';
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
    return 'Zmanjšano · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvidirano · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'v: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'iz: $name';
  }

  @override
  String get activityRowDeposit => 'Polog';

  @override
  String get activityRowWithdraw => 'Dvig';

  @override
  String get activityNoTransactionsYet => 'Še ni transakcij';

  @override
  String get activityDollar => 'Dolar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Hash transakcije';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Čakanje na polog';

  @override
  String get activityDepositReceived => 'Polog prejet';

  @override
  String get activityApproved => 'Odobreno';

  @override
  String get activityProcessingEllipsis => 'Obdelava …';

  @override
  String get usdAccountTab => 'Dolarji';

  @override
  String activityFromAmount(String amount) {
    return 'od $amount';
  }

  @override
  String get activityUnclaimed => 'Neprevzeto';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Vaša denarnica';

  @override
  String get activityReference => 'Sklic';

  @override
  String get activityDepositNetwork => 'Omrežje pologa';

  @override
  String get activityReceiveNetwork => 'Omrežje prejema';

  @override
  String get activityWithdrawalAddress => 'Naslov za dvig';

  @override
  String get activityExchangeId => 'ID menjave';

  @override
  String get activityInvoicePaidByCashApp => 'Račun plačan prek Cash App';

  @override
  String get activityDeliveredTo => 'Dostavljeno na';

  @override
  String get activityRefundAddress => 'Naslov za vračilo';

  @override
  String get predictionsCryptoMarkets => 'Kripto trgi';

  @override
  String get activitySettling => 'Poravnava';

  @override
  String get activitySettled => 'Poravnano';

  @override
  String activityAmountProfit(String amount) {
    return '$amount dobička';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount izgube';
  }

  @override
  String get activitySharesLowercase => 'deleži';

  @override
  String get activityTrade => 'Posel';

  @override
  String get activityOutcome => 'Izid';

  @override
  String get activityBacked => 'Napovedano';

  @override
  String get activityProfit => 'Dobiček';

  @override
  String get activityLoss => 'Izguba';

  @override
  String get activityValueThen => 'Takratna vrednost';

  @override
  String get activityChangeSince => 'Sprememba od takrat';

  @override
  String get activityNerdData => 'Tehnični podatki';

  @override
  String activityInputIndex(String index) {
    return 'Vhod #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Izhod #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain polog';

  @override
  String get predictOrderBookUnavailable => 'Knjiga naročil ni na voljo';

  @override
  String predictTradeYes(String price) {
    return 'Kupi Da $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Kupi Ne $price';
  }

  @override
  String get predictInfoTab => 'Podatki';

  @override
  String get predictNewsTab => 'Novice';

  @override
  String get predictEndDate => 'Datum konca';

  @override
  String get predictTbd => 'Še ni določeno';

  @override
  String get predictPayoutPerShare => '1,00 \$ / delež';

  @override
  String get predictJustNow => 'pravkar';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'pred $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'pred $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'pred $days d';
  }

  @override
  String get predictNoCommentsYet => 'Še ni komentarjev';

  @override
  String get predictAnonymousUser => 'Anonimno';

  @override
  String get betPlacedJustNow => 'oddano pravkar';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'oddano pred $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'oddano pred $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'oddano pred $days d';
  }

  @override
  String get polyChartBought => 'Kupljeno';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change v zadnjih $span';
  }

  @override
  String get betTbd => 'Še ni določeno';

  @override
  String get betClosed => 'Zaprto';

  @override
  String get betNow => 'Zdaj';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Denarnica za Napovedi še ni pripravljena. Poskusite znova čez trenutek.';

  @override
  String get homeNavPredictionsBalance => 'Stanje Napovedi';

  @override
  String get homeNavMasterFingerprint => 'Glavni prstni odtis';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Prilepite 8-mestni prstni odtis strojne denarnice. Najdete ga v nastavitvah naprave ali v meniju identitete.';

  @override
  String get homeNavDerivationPath => 'Pot izpeljave';

  @override
  String get homeNavEnter8HexCharacters => 'Vnesite 8 šestnajstiških znakov';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Biti mora natanko 8 šestnajstiških znakov (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bančni račun';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Napovedi tukaj niso na voljo';

  @override
  String get hwScanningForDevices => 'Iskanje naprav ...';

  @override
  String get hwNoDevicesFound => 'Ni najdenih naprav';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Najdenih $count naprav',
      few: 'Najdene $count naprave',
      two: 'Najdeni $count napravi',
      one: 'Najdena $count naprava',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Iskanje naprav $brand ...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Ni najdenih naprav $brand';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Prepričajte se, da je Jade vklopljen in ima omogočen Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Prepričajte se, da je Ledger odklenjen in ima omogočen Bluetooth.';

  @override
  String get hwJadeDevice => 'Naprava Jade';

  @override
  String get hwLedgerDevice => 'Naprava Ledger';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animirano';

  @override
  String get qrModeStatic => 'Statično';

  @override
  String get qrSingleCode => 'Ena koda QR';

  @override
  String qrDensityBytes(int bytes) {
    return 'Gostota: $bytes bajtov';
  }

  @override
  String qrFrameCount(int count) {
    return 'Kode QR: $count';
  }

  @override
  String get milestones => 'Mejniki';

  @override
  String get milestoneFirstSatTitle => 'Vaš prvi sat';

  @override
  String get milestoneFirstSatSubtitle => 'Prejeli ste svoj prvi bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Vaše stanje je preseglo 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Vaše stanje je preseglo 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Prvo Lightning plačilo';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Prvič ste plačali prek Lightning.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Prvi polog v varčevanje';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Opravili ste svoj prvi polog v varčevanje.';

  @override
  String get milestoneFirstPredictionTitle => 'Prva napoved';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Oddali ste svojo prvo napoved.';

  @override
  String get milestoneFirstWinTitle => 'Prva dobljena napoved';

  @override
  String get milestoneFirstWinSubtitle => 'Vaša prva napoved se je izplačala.';

  @override
  String get accountYourCode => 'Vaša koda';

  @override
  String get revealYourRecoveryPhrase => 'Razkrijte obnovitveno frazo';

  @override
  String get recoveryPhraseTitle => 'Obnovitvena fraza';

  @override
  String get writeTheseDown => 'Zapišite si jih';

  @override
  String wordsInOrderWarning(int count) {
    return '$count besed po vrstnem redu. Kdor jih ima, upravlja vašo denarnico.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Obnovitveno frazo imam zapisano.';

  @override
  String get selectWallet => 'Izberite denarnico';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Obnovitvene fraze ni bilo mogoče naložiti.';

  @override
  String get settingsSupportAndFeedback => 'Podpora in povratne informacije';

  @override
  String get settingsRateTheApp => 'Ocenite aplikacijo';

  @override
  String get settingsLeaveAReview => 'Pustite oceno';

  @override
  String get getHelpFromKuteTeam => 'Pomoč ekipe Kute';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Odklepanje s Face ID ali Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Deli analitiko uporabe';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Pomagajte izboljšati Kute s podatki o tem, kako uporabljate aplikacijo';

  @override
  String get settingsPickLightOrDarkBelow => 'Spodaj izberite svetlo ali temno';

  @override
  String get settingsReferralProgram => 'Program priporočil';

  @override
  String get hubReferrals => 'Priporočila';

  @override
  String get hubReferralsSubtitle => 'Povabite prijatelje';

  @override
  String get hubSupportSubtitle => 'Poiščite pomoč';

  @override
  String get hubSettingsSubtitle => 'Varnost in več';

  @override
  String get settingsEarnAShareOfFees =>
      'Zaslužite delež tega, kar Kute zasluži z vašimi prijatelji';

  @override
  String get settingsExportTransactions => 'Izvozi transakcije';

  @override
  String get settingsGeneratingReport => 'Pripravljanje poročila';

  @override
  String get settingsDone => 'Končano';

  @override
  String get autoLock => 'Samodejno zaklepanje';

  @override
  String get autoLockImmediately => 'Takoj';

  @override
  String get autoLockAfterOneMinute => 'Po 1 minuti';

  @override
  String get autoLockAfterFiveMinutes => 'Po 5 minutah';

  @override
  String get changePinEnterCurrent => 'Vnesite trenutni PIN';

  @override
  String get changePinCreateNew => 'Ustvarite 6-mestni PIN';

  @override
  String get changePinConfirmNew => 'Potrdite 6-mestni PIN';

  @override
  String get settingsCustomElectrumNode => 'Bitcoin strežnik po meri';

  @override
  String get maximumClaimFee => 'Najvišja provizija za prevzem';

  @override
  String get maximumClaimFeeExplanation =>
      'Nastavite največ, kolikor sme ta prevzem stati, v sats. To je omejitev provizije, ne hitrost potrditve. Če je potrebna provizija višja, se prevzem ustavi.';

  @override
  String get depositActionWalletChanged =>
      'Denarnica se je spremenila. Za nadaljevanje znova odprite polog.';

  @override
  String get depositActionBusy => 'Za ta polog je dejanje že v teku.';

  @override
  String get depositActionWalletUnavailable =>
      'Denarnica ni pripravljena. Odklenite aplikacijo, počakajte trenutek in poskusite znova.';

  @override
  String get depositActionInvalidDeposit =>
      'Tega pologa ni bilo mogoče prebrati. Osvežite in poskusite znova.';

  @override
  String get depositActionImmature => 'Ta polog še čaka na potrditve.';

  @override
  String get depositActionRefundInProgress =>
      'Za ta polog je vračilo že v teku.';

  @override
  String get depositActionInvalidFee =>
      'Najvišja provizija za prevzem mora biti večja od nič in manjša od pologa.';

  @override
  String get depositAlreadyReceived =>
      'Ta polog je že bil prejet. Posodabljanje stanja.';

  @override
  String get depositNoLongerPending =>
      'Ta polog ni več v čakanju. Osveževanje stanja.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Predlog na podlagi zadnje ponudbe $sats sats, z nekaj rezerve.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Zadnja ponudba za prevzem je bila $sats sats, kar bi porabilo ta polog. Lahko počakate na nižje provizije ali ga vrnete.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Vaš prevzem je bil morda oddan. Preverjanje stanja pologa.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin poslan';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Za $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Denarnica varnostno kopirana';

  @override
  String get confirmationPinUpdated => 'PIN posodobljen';

  @override
  String get confirmationWalletRecovered => 'Denarnica obnovljena';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Poslano v $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Premaknjeno v $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Zamenjano za $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Naročilo izvršeno';

  @override
  String get confirmationWinningsClaimed => 'Dobitek prevzet';

  @override
  String get guardQuoteRejected =>
      'Tega prenosa nismo mogli preveriti, zato ni bilo poslano nič. Poskusite znova.';

  @override
  String get guardAmountTooSmall =>
      'Pri tem prenosu bi bilo izgubljenega preveč za provizije, zato ni bilo poslano nič. Poskusite z večjim zneskom.';

  @override
  String get guardQuoteExpired =>
      'Ta cena je potekla. Preverite posodobljeni znesek in znova potrdite.';

  @override
  String get guardDepositTermsRejected =>
      'Pologi v Investiranje trenutno niso na voljo. Nič ni bilo poslano.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Tega naslova za dvig ni bilo mogoče preveriti, zato ni bilo dvignjeno nič.';

  @override
  String get investingAccountNotReady =>
      'Vaš račun za Investiranje še ni pripravljen. Enkrat odprite Investiranje in poskusite znova.';

  @override
  String get invalidRecipientNothingSent =>
      'Neveljaven naslov prejemnika. Nič ni bilo poslano.';

  @override
  String get walletSessionUnavailable =>
      'Vaše denarnice trenutno nismo mogli preveriti, zato ni bilo poslano nič. Poskusite znova čez trenutek.';

  @override
  String get ledgerErrorLocked =>
      'Vaš Ledger je zaklenjen. Odklenite ga in poskusite znova.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Na Ledgerju odprite aplikacijo $app in poskusite znova.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Z Ledger Live namestite aplikacijo $app na Ledger.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Z Ledger Live posodobite aplikacijo $app na Ledgerju.';
  }

  @override
  String get ledgerErrorRejected =>
      'Zahtevo ste zavrnili na Ledgerju. Nič ni bilo poslano.';

  @override
  String get ledgerErrorDataRejected =>
      'Vaš Ledger je zavrnil te podatke. Preverite vrsto naslova denarnice ali nastavitve aplikacije na Ledgerju.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Ta zahteva je prevelika za vaš Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Vaš Ledger je prekinil povezavo pred odobritvijo. Nič ni bilo poslano.';

  @override
  String get ledgerErrorWrongDevice => 'Ta Ledger se ne ujema s tem računom.';

  @override
  String get ledgerErrorWrongSigner =>
      'Podpis z vašega Ledgerja se ne ujema s tem računom. Nič ni bilo poslano.';

  @override
  String get ledgerErrorTimeout =>
      'Vaš Ledger se ni odzval pravočasno. Poskusite znova.';

  @override
  String get ledgerErrorBusy =>
      'Vaš Ledger še obdeluje drugo zahtevo. Najprej jo dokončajte.';

  @override
  String get ledgerErrorPermission =>
      'V Nastavitvah dovolite Kute dostop do Bluetootha, da povežete Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Z vašim Ledgerjem je prišlo do napake. Poskusite znova.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Z vašim Ledgerjem je prišlo do napake (koda $code). Poskusite znova.';
  }

  @override
  String get ledgerTransportLabel => 'Poveži prek';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Prepričajte se, da je Ledger odklenjen in povezan s kablom USB.';

  @override
  String get ledgerVenueIconsLabel => 'Deluje s Hyperliquid in Polymarket';

  @override
  String get ledgerConnectTitle => 'Poveži Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investiranje';

  @override
  String get ledgerTabInvestingSemantics => 'Investiranje, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Napovedi';

  @override
  String get ledgerTabPredictionsSemantics => 'Napovedi, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Uporabi ta Ledger za investiranje';

  @override
  String get ledgerPartialLoad => 'Nekaterih stanj ni bilo mogoče naložiti';

  @override
  String get ledgerRetry => 'Poskusi znova';

  @override
  String get ledgerBalanceUnavailable => 'Ni na voljo';

  @override
  String get ledgerInvestCta => 'Povežite Ledger za investiranje';

  @override
  String get ledgerSetupTurnOnCta => 'Vklopi investiranje';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investiranje vklopljeno';

  @override
  String get ledgerSetupBodyPlain =>
      'Vaš Ledger lahko hrani tudi račune za Investiranje in Napovedi. Enkrat potrdite na napravi. Nato vsaka naložba in napoved potrebuje vašo odobritev na napravi.';

  @override
  String get ledgerSetupStepCheck => 'Preveri ta Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Potrdi na Ledgerju';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Enkrat potrdite na Ledgerju, da tukaj vidite Investiranje in Napovedi. Vsako dejanje še vedno potrebuje vašo odobritev na napravi.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Najprej vklopite investiranje za ta Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Premikajte denar med gotovino in stanjem za investiranje.';

  @override
  String get ledgerTransferToInvesting => 'Na stanje za investiranje';

  @override
  String get ledgerTransferToCash => 'V gotovino';

  @override
  String get ledgerHlCash => 'Gotovina';

  @override
  String get ledgerHlInvestingBalance => 'Stanje za investiranje';

  @override
  String get ledgerActivityMergedShares => 'Združeni deleži';

  @override
  String get ledgerActivitySplitShares => 'Razdeljeni deleži';

  @override
  String get ledgerFeeFree => 'Brezplačno';

  @override
  String get ledgerFeeRelayerNote =>
      'Kutejev posrednik plača omrežno provizijo Polygon. Od tega zneska se ne odšteje nič.';

  @override
  String get ledgerHowThisWorks => 'Kako deluje';

  @override
  String get ledgerFundIntroLine =>
      'Na Ledgerju odobrite dvakrat. Sredstva so pripravljena, ko omrežje potrdi, običajno v eni uri.';

  @override
  String get ledgerPmFundIntroLine =>
      'Na Ledgerju zdaj odobrite dvakrat in še enkrat, ko prispe bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Na Ledgerju potrdite naslov za prejem in dvig. Bitcoin prispe, ko omrežje potrdi.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Na Ledgerju potrdite svoj Bitcoin naslov za prejem in dvig. Za premik denarja s stanja za investiranje bo morda potrebna še ena potrditev.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin prispe na Ledger, ko omrežje potrdi.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Denar prispe kot gotovina na vaš račun za Investiranje. Premik na stanje za investiranje je ločen korak.';

  @override
  String get ledgerArrivesAfterNetwork => 'Prispe, ko omrežje potrdi.';

  @override
  String get ledgerSubmitPendingPlain => 'Poslano. Še potrjujemo.';

  @override
  String get ledgerFundReviewProvider => 'Ponudnik';

  @override
  String get ledgerPmFundGasTitlePlain => 'Omrežne provizije so pokrite';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute plača omrežno provizijo za ta korak. Provizija za pretvorbo je prikazana v ponudbi, preden odobrite.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute plača omrežno provizijo za ta korak.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin prispe, ko omrežje potrdi. To lahko traja do ene ure.';

  @override
  String get ledgerWithdrawSentPlain => 'Poslano. Prispe, ko omrežje potrdi.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Koda Ledger $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Napredno';

  @override
  String get ledgerActivityEmpty => 'Še ni dejavnosti';

  @override
  String get ledgerSetupStepSave => 'Shrani račun';

  @override
  String get ledgerSetupCompareAddress =>
      'Ta naslov primerjajte z naslovom na zaslonu Ledgerja. Na napravi odobrite samo, če se ujemata.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Preverjanji Bitcoin pred tem in po tem potrdita, da isti Ledger in isto geslo hranita oba računa.';

  @override
  String get ledgerFundBalanceLabel => 'Stanje';

  @override
  String get ledgerPositionsTitle => 'Pozicije';

  @override
  String get ledgerInvestingEmpty => 'Še ni naložb';

  @override
  String get ledgerSideBuy => 'Nakup';

  @override
  String get ledgerSideSell => 'Prodaja';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size po $price';
  }

  @override
  String get ledgerClaimCta => 'Povežite Ledger za prevzem';

  @override
  String get ledgerSellCta => 'Povežite Ledger za prodajo';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Ta račun za Napovedi v Kute še ni podprt. Tukaj ga lahko vidite, ne morete pa z njim upravljati.';

  @override
  String get ledgerPmClaimable => 'Pripravljeno za prevzem';

  @override
  String get polyAwaitingResult => 'Končano · Rezultat čez nekaj minut';

  @override
  String get polyAwaitingWon => 'Zmagali ste';

  @override
  String get polyAwaitingLost => 'Končano · Izgubljeno';

  @override
  String get polyAwaitingResultSoon => 'Končano · Čaka na rezultat';

  @override
  String get polyAwaitingWonSoon => 'Zmagali ste';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Končano · Rezultat čez približno $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Končano · Rezultat čez približno $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Končano · Rezultat v manj kot minuti';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Zmagali ste · Za prevzem čez približno $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Zmagali ste · Za prevzem čez približno $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Zmagali ste · Za prevzem v manj kot minuti';

  @override
  String get ledgerSetupTitle => 'Investirajte z Ledgerjem';

  @override
  String get ledgerSetupTryAgainCta => 'Poskusi znova';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Obdrži samo Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Povezovanje z Ledgerjem';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Na Ledgerju odprite aplikacijo Bitcoin';

  @override
  String get ledgerSetupStepCheckingAccount => 'Preverjanje računa';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Na Ledgerju odprite aplikacijo Ethereum';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Preverite naslov na Ledgerju in odobrite';

  @override
  String get ledgerSetupStepSaving => 'Shranjevanje';

  @override
  String get ledgerAppAuthReason =>
      'Potrdite, da ste to vi, za odobritev z Ledgerjem';

  @override
  String get ledgerApprovalConnectTitle => 'Povežite Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Izberite, kako se Ledger poveže s tem telefonom.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'Kabel USB';

  @override
  String get ledgerApprovalScanningTitle => 'Iskanje Ledgerja';

  @override
  String get ledgerApprovalScanningBody =>
      'Vklopite Ledger, ga odklenite in ga držite blizu telefona.';

  @override
  String get ledgerApprovalNoDevices => 'Ledger še ni najden';

  @override
  String get ledgerApprovalScanAgain => 'Išči znova';

  @override
  String get ledgerApprovalConnectingTitle => 'Povezovanje';

  @override
  String get ledgerApprovalConnectingBody =>
      'Ledger naj ostane odklenjen in v bližini.';

  @override
  String get ledgerUnlockStep => 'Odklenite Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Na Ledgerju vnesite PIN in tapnite Poskusi znova.';

  @override
  String get ledgerOpenAppStep => 'Na Ledgerju odprite aplikacijo Ethereum';

  @override
  String get ledgerOpenAppStepBody =>
      'Če Ledger vpraša, ali naj odpre aplikacijo, potrdite.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Na Ledgerju odprite aplikacijo Ethereum in tapnite Poskusi znova.';

  @override
  String get ledgerInstallAppStep =>
      'Z Ledger Live namestite aplikacijo Ethereum na Ledger';

  @override
  String get ledgerUpdateAppStep =>
      'Z Ledger Live posodobite aplikacijo Ethereum na Ledgerju';

  @override
  String get ledgerAppStoreRetryBody => 'Ko končate, tapnite Poskusi znova.';

  @override
  String get ledgerCheckingAccountStep => 'Preverjanje računa';

  @override
  String get ledgerCheckingAccountBody =>
      'Preverjamo, ali se ta Ledger ujema s tem računom.';

  @override
  String get ledgerReviewTitle => 'Pregled';

  @override
  String get ledgerReviewBody =>
      'Preverite podrobnosti. Nič se ne zgodi, dokler ne odobrite na Ledgerju.';

  @override
  String get ledgerReadableNote =>
      'Vaš Ledger prikazuje te podrobnosti. Pred odobritvijo preverite, ali se ujemajo.';

  @override
  String get ledgerOpaqueNote =>
      'Vaš Ledger prikazuje kodo, ne podrobnosti. Pred odobritvijo preverite podrobnosti tukaj.';

  @override
  String get ledgerApproveStep => 'Odobrite na Ledgerju';

  @override
  String get ledgerApproveStepBody =>
      'Preverite zahtevo na Ledgerju in jo tam odobrite.';

  @override
  String get ledgerSubmittingStep => 'Pošiljanje';

  @override
  String get ledgerSubmittingBody =>
      'Vaš Ledger je odobril. Zahtevo zdaj pošiljamo.';

  @override
  String get ledgerPendingStatus => 'Poslano. Čakanje na potrditev.';

  @override
  String get ledgerPendingBody =>
      'To lahko zaprete. Še naprej preverjamo in nikoli ne pošljemo dvakrat.';

  @override
  String get ledgerCheckStatus => 'Preveri stanje';

  @override
  String get ledgerApprovalFailedTitle => 'Ni dokončano';

  @override
  String get ledgerApproveAgain => 'Odobri znova';

  @override
  String get ledgerApprovalClose => 'Zapri';

  @override
  String get ledgerRejectedAfterSignature =>
      'Zahtevo ste zavrnili na Ledgerju. Pred ponovnim poskusom preverite dejavnost.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Vaš Ledger je po odobritvi prekinil povezavo. Pred ponovnim poskusom preverite dejavnost.';

  @override
  String get ledgerErrorCheckActivity =>
      'Po odobritvi na Ledgerju je prišlo do napake. Pred ponovnim poskusom preverite dejavnost.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Za nadaljevanje potrdite, da ste to vi.';

  @override
  String get ledgerErrorActionBlocked =>
      'To dejanje za račune Ledger še ni na voljo.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investiranje je omejeno v regiji, v kateri je videti vaša internetna povezava. Če niste tam, preverite nastavitve VPN.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investiranje začasno ni na voljo. Poskusite znova pozneje.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Ta račun za napovedi v Kute še ni podprt.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Podrobnosti so se spremenile. Pred odobritvijo jih znova preglejte.';

  @override
  String get ledgerErrorNonceRejected =>
      'Zahteva je potekla, preden je bila sprejeta. Za ponovni poskus znova odobrite.';

  @override
  String get ledgerErrorVenueRejected =>
      'Zahteva ni bila sprejeta. Na vašem računu se ni nič spremenilo.';

  @override
  String get ledgerPriceUnavailable => 'Cena ni na voljo';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Na voljo: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Dejanje';

  @override
  String get ledgerSummaryAmount => 'Znesek';

  @override
  String get ledgerSummaryMarket => 'Trg';

  @override
  String get ledgerSummaryOutcome => 'Izid';

  @override
  String get ledgerSummaryShares => 'Deleži';

  @override
  String get ledgerSummaryMinProceeds => 'Prejmete najmanj';

  @override
  String get ledgerSummaryDestination => 'Cilj';

  @override
  String get ledgerSummaryFrom => 'Od';

  @override
  String get ledgerSummaryTo => 'Za';

  @override
  String get ledgerSummarySide => 'Stran';

  @override
  String get ledgerSummarySize => 'Velikost';

  @override
  String get ledgerSummaryLeverage => 'Vzvod';

  @override
  String get ledgerSummaryPriceType => 'Cena';

  @override
  String get ledgerSummaryLimitPrice => 'Najslabša cena';

  @override
  String get ledgerSummaryFeeRate => 'Stopnja provizije';

  @override
  String get ledgerSummaryBuilder => 'Prejemnik provizije';

  @override
  String get ledgerSellSlippageNote =>
      'Proda takoj po najboljši razpoložljivi ceni, največ 5 % pod trenutno nakupno ponudbo.';

  @override
  String get ledgerSellTooSmall => 'Ta znesek je premajhen za prodajo.';

  @override
  String get ledgerSold => 'Prodano';

  @override
  String get ledgerClaimTitle => 'Prevzemi dobitek';

  @override
  String get ledgerClaimSubtitle => 'Vsak prevzem se odobri na Ledgerju.';

  @override
  String get ledgerClaimOneAtATime =>
      'Prevzemi se odobrijo za vsak trg posebej.';

  @override
  String get ledgerClaimNotReady =>
      'Ta izid še ni dokončen. Poskusite znova pozneje.';

  @override
  String get ledgerClaimRowSubmitted => 'Poslano';

  @override
  String get ledgerClaimRowPending => 'Čaka';

  @override
  String get ledgerClaimSubmitted =>
      'Prevzem poslan. Sredstva prispejo, ko omrežje potrdi.';

  @override
  String get ledgerWithdrawTitle => 'Dvig v Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Gotovino iz napovedi pošlje na Bitcoin račun vašega Ledgerja.';

  @override
  String get ledgerWithdrawDestination => 'Bitcoin račun vašega Ledgerja';

  @override
  String get ledgerWithdrawCta => 'Povežite Ledger za dvig';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Najprej omogočite dvig teh sredstev. To je ločena odobritev na Ledgerju.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Omogoči dvig sredstev';

  @override
  String get ledgerWithdrawNotEnough =>
      'Na tem računu ni dovolj gotovine za ta znesek.';

  @override
  String get ledgerUnwrapSummary => 'Omogoči dvig sredstev';

  @override
  String get ledgerUnwrapDone => 'Sredstva so pripravljena za dvig';

  @override
  String get ledgerTransferTitle => 'Premakni sredstva';

  @override
  String get ledgerMoveCta => 'Povežite Ledger za premik';

  @override
  String get ledgerTransferDone => 'Sredstva premaknjena';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investiranje z Ledgerjem še ni na voljo. Vaš Ledger bi namesto podrobnosti prikazal kodo, zato je to zaenkrat izklopljeno.';

  @override
  String get depositToTrade => 'Položite za investiranje';

  @override
  String get depositToPredict => 'Položite za napovedi';

  @override
  String slipDepositIncoming(String amount) {
    return 'Polog je na poti · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Vaš denar je na poti. Gumb se odklene, ko prispe.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tvoje drugo naročilo se še oddaja. To lahko oddaš, ko bo končano.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tvoja druga napoved se še oddaja. To lahko oddaš, ko bo končana.';

  @override
  String get slipDepositAddMore => 'Dodaj več';

  @override
  String get slipDepositFailedNote =>
      'Vaš polog ni uspel. Lahko položite znova.';

  @override
  String get ledgerOrderStepsNote =>
      'Vaš Ledger lahko zahteva do tri odobritve: enkratno odobritev provizije, vzvod in naročilo.';

  @override
  String get ledgerOrderMarketPrice => 'Tržna';

  @override
  String get ledgerOrderTooSmall =>
      'Ta znesek je pod najmanjšo velikostjo naročila.';

  @override
  String get ledgerOrderFilled => 'Izvršeno';

  @override
  String get ledgerOrderPlaced => 'Naročilo oddano';

  @override
  String get ledgerOrderCancelled => 'Naročilo preklicano';

  @override
  String get ledgerCancelOrderSummary => 'Prekliči naročilo';

  @override
  String get ledgerCancelOrderCta => 'Povežite Ledger za preklic';

  @override
  String get ledgerVerifyAddressTitle => 'Preverite naslov na Ledgerju';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Vaš bitcoin gre na ta naslov na $name. Na Ledgerju odobrite samo, če prikazuje enak naslov.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Naslov za dostavo';

  @override
  String get ledgerVerifyAddressButton => 'Preveri na Ledgerju';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Poglejte Ledger. Odobrite samo, če se naslov ujema.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Naslov na Ledgerju se ne ujema. Nič ni bilo kupljeno.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Ta račun Ledger ne more prikazati svojega naslova. Nič ni bilo kupljeno.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Za nakup prek Cash App potrdite naslov na Ledgerju.';

  @override
  String get routeUnavailableNothingSent =>
      'Ta prenos trenutno ni na voljo. Nič ni bilo poslano.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Najmanjši znesek za ta prenos je $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Največji znesek za ta prenos je $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ta znesek je pod minimumom za ta prenos.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ta znesek presega maksimum za ta prenos.';

  @override
  String get routeAmountLiquidity =>
      'Ta znesek je večji, kot ga pot trenutno lahko sprejme. Poskusite z manjšim zneskom.';

  @override
  String get settlementExpiredNothingSent =>
      'Ta cena je potekla, preden je bilo karkoli poslano. Z vašega računa ni odšlo nič.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cena je potekla, medtem ko ste odobravali na Ledgerju. Nič ni bilo poslano. Preglejte novo ceno in znova odobrite.';

  @override
  String get settlementRegistering => 'Poslano. Beleženje vašega prenosa.';

  @override
  String get settlementFundingUnknownBody =>
      'Nismo mogli potrditi, ali je vaš prenos odšel. Preverjamo in ga ne bomo poslali znova.';

  @override
  String get withdrawalStillSettlingBody =>
      'Vaš dvig je bil poslan in se še poravnava. Spremljamo ga in ga ne bomo poslali znova.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Prejšnji dvig se še poravnava, zato ni bilo poslano nič novega. Poskusite znova, ko se konča.';

  @override
  String get settlementBlockedPending =>
      'Prejšnji prenos na tej poti se še preverja. Poskusite znova, ko bo razrešen.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cena se je spremenila, preden je bilo karkoli poslano. Z vašega računa ni odšlo nič. Za nadaljevanje znova potrdite.';

  @override
  String get ledgerFundInvestingTitle => 'Dodaj Bitcoin v Investiranje';

  @override
  String get ledgerFundInvestingSubtitle => 'Z vašega Ledgerja';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Ledger vas bo prosil za potrditev $count-krat: najprej naslov za vračilo, nato Bitcoin transakcijo.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Sredstev ni mogoče uporabiti, dokler omrežje Bitcoin ne potrdi transakcije. To lahko traja eno uro ali več.';

  @override
  String get ledgerFundAmountLabel => 'Znesek za pošiljanje';

  @override
  String get ledgerFundConnectCta => 'Povežite Ledger za investiranje';

  @override
  String get ledgerFundApproveCta => 'Odobri na Ledgerju';

  @override
  String get ledgerFundStepConnect =>
      'Povežite Ledger in odprite aplikacijo Bitcoin';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Preverite naslov za vračilo na Ledgerju in ga odobrite';

  @override
  String get ledgerFundStepQuote => 'Pridobivanje cene';

  @override
  String get ledgerFundStepPrepare => 'Pripravljanje transakcije';

  @override
  String get ledgerFundStepSign =>
      'Preverite znesek in naslov na Ledgerju in odobrite';

  @override
  String get ledgerFundStepBroadcast => 'Pošiljanje v omrežje Bitcoin';

  @override
  String get ledgerFundReviewRefund => 'Naslov za vračilo';

  @override
  String get ledgerFundReviewExpires => 'Cena velja še';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Pred odobritvijo preverite, ali se naslov in znesek na Ledgerju ujemata s tem zaslonom.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin poslan';

  @override
  String get ledgerFundSentDetail => 'Čakanje na potrditve.';

  @override
  String get ledgerFundInvalidAmount => 'Vnesite veljaven znesek.';

  @override
  String get ledgerFundGenericError =>
      'Prišlo je do napake. Nič ni bilo poslano. Poskusite znova.';

  @override
  String get ledgerFundQuoteFailed =>
      'Cene nismo mogli pridobiti. Nič ni bilo poslano. Poskusite znova.';

  @override
  String get ledgerFundBuildFailed =>
      'Te transakcije nismo mogli pripraviti. Nič ni bilo poslano.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Podpisana transakcija se ne ujema s tem, kar ste pregledali. Nič ni bilo poslano.';

  @override
  String get ledgerFundAddressMismatch =>
      'Naslov na Ledgerju se ne ujema s tem računom. Nič ni bilo poslano.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Preden s tem Ledgerjem premikate sredstva, ga znova uvozite.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Ta prenos trenutno ni na voljo. Nič ni bilo poslano.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nismo mogli potrditi, ali je bilo to poslano. Pred ponovnim poskusom preverite račun Ledger.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Dvig na Bitcoin v Ledgerju';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Dvigi na vaš Ledger še niso na voljo.';

  @override
  String get ledgerWithdrawAmountLabel => 'Znesek za dvig';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Stanja ni bilo mogoče naložiti.';

  @override
  String get ledgerWithdrawExceedsAvailable => 'To je več, kot imate na voljo.';

  @override
  String get ledgerWithdrawConnectCta => 'Povežite Ledger za dvig';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Preverite naslov za prejem na Ledgerju in ga odobrite';

  @override
  String get ledgerWithdrawStepSend => 'Odobrite prenos na Ledgerju';

  @override
  String get ledgerWithdrawReviewSend => 'Dvignete';

  @override
  String get ledgerWithdrawReviewReceive => 'Prejmete približno';

  @override
  String get ledgerWithdrawReviewTo => 'Na vaš Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Dvig poslan';

  @override
  String get ledgerPmFundExplainerTitle => 'Dodajte bitcoin v Napovedi';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Preden začnete, poglejte, kako to deluje z Ledgerjem.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odobritev na Ledgerju',
      few: '$count odobritve na Ledgerju',
      two: '$count odobritvi na Ledgerju',
      one: '$count odobritev na Ledgerju',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Najprej odobrite bitcoin transakcijo. Ko prispe, odobrite še enkrat, da sredstva postanejo razpoložljiva.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin potrebuje potrditve';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Vaš bitcoin prispe, ko ga omrežje potrdi. To običajno traja od 10 do 60 minut.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Sredstva niso takoj uporabna';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Dokler jih ne omogočite na Ledgerju, sredstev ni mogoče uporabiti za napovedi.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Ustvari moj račun za napovedi';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Ta Ledger še nima računa za napovedi. Kute ustvari račun, povezan z vašim Ledgerjem. Odobritev ali provizija ni potrebna.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Za nadaljevanje označite polje zgoraj.';

  @override
  String get ledgerPmExplainerContinue => 'Nadaljuj';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Dvig na vaš Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Vaša razpoložljiva gotovina se pretvori v bitcoin in pošlje na naslov Ledgerja, ki ga potrdite na napravi.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Dvigi na vaš Ledger še niso na voljo.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Odprte napovedi ostanejo';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Dvigniti je mogoče samo razpoložljivo gotovino. Če želite vključiti napoved, jo najprej prodajte ali prevzemite.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Imate $count odprtih napovedi. Ni jih mogoče dvigniti. Najprej jih prodajte ali prevzemite.',
      few:
          'Imate $count odprte napovedi. Ni jih mogoče dvigniti. Najprej jih prodajte ali prevzemite.',
      two:
          'Imate $count odprti napovedi. Ni ju mogoče dvigniti. Najprej ju prodajte ali prevzemite.',
      one:
          'Imate $count odprto napoved. Ni je mogoče dvigniti. Najprej jo prodajte ali prevzemite.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odobritev na Ledgerju',
      few: '$count odobritve na Ledgerju',
      two: '$count odobritvi na Ledgerju',
      one: '$count odobritev na Ledgerju',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Če je del gotovine v uporabi za napovedi, najprej odobrite njeno sprostitev. Nato odobrite prenos.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Vaš Ledger prikazuje kodo';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Prispe po potrditvah';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin poslan';

  @override
  String get ledgerPmFundSentDetail => 'Čakanje na potrditve.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Pretvorba oddana';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Vaša sredstva so na voljo, ko omrežje potrdi.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Dvig poslan';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Prispe, ko Orchestra in omrežje potrdita.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Ledger vas zdaj prosi za dve odobritvi: naslov za vračilo in nato bitcoin transakcijo. Ko bitcoin prispe, odobrite še enkrat, da sredstva postanejo razpoložljiva.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Sredstev ni mogoče uporabiti za napovedi, dokler bitcoin ni potrjen in jih ne omogočite.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Najprej se ustvari vaš račun za napovedi. Odobritev ali provizija ni potrebna.';

  @override
  String get ledgerPmFundConnectCta => 'Povežite Ledger za nadaljevanje';

  @override
  String get ledgerPmFundStepPlan => 'Preverjanje računa za napovedi';

  @override
  String get ledgerPmFundStepQuote =>
      'Preverite naslov za vračilo na Ledgerju in ga odobrite. Nato pridobimo ceno.';

  @override
  String get ledgerPmFundReviewAccount => 'Račun za napovedi';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Ko bitcoin prispe, z eno dodatno odobritvijo na Ledgerju omogočite sredstva v Napovedih.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Ta račun za napovedi ne more prejemati sredstev z vašega Ledgerja. Nič ni bilo poslano.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Najprej potrdite ustvarjanje računa za napovedi. Nič ni bilo poslano.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Vaš račun za napovedi se še ustvarja. Poskusite znova čez minuto. Nič ni bilo poslano.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Naslov se ni ujemal s tem Ledgerjem. Nič ni bilo poslano.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Vašega računa za napovedi nismo mogli prebrati. Nič ni bilo poslano. Poskusite znova.';

  @override
  String get ledgerPmMakeAvailableCta => 'Omogoči sredstva';

  @override
  String get ledgerPmMakeAvailableTitle => 'Omogoči sredstva';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Uporabite prispela sredstva za napovedi';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Nekaj sredstev je prispelo, a še niso uporabna za napovedi.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Vaš bitcoin je prispel na račun za napovedi. Še en korak ga pretvori v gotovino, ki jo uporabljajo napovedi.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Ledger vas prosi za eno odobritev. Prikazuje kodo, ne podrobnosti, zato najprej tukaj preverite znesek.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Znesek za omogočanje';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Ni prispelih sredstev, ki čakajo na omogočanje.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'To pretvorbo še preverjamo. Ni je treba znova odobriti.';

  @override
  String get settlementOpenLedgerAccount => 'Odpri račun Ledger';

  @override
  String get routePausedBody =>
      'To dejanje je zaenkrat začasno ustavljeno. Vaša stanja in prenosi v teku niso prizadeti.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID trenutno ni na voljo. Za nadaljevanje vnesite PIN za Kute.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Prstni odtis trenutno ni na voljo. Za nadaljevanje vnesite PIN za Kute.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID se je na tem telefonu spremenil. Za nadaljevanje vnesite PIN za Kute.';

  @override
  String get stepUpDetailsChanged =>
      'Znesek, cena ali cilj se je po vaši potrditvi spremenil. Preverite podrobnosti in znova potrdite.';

  @override
  String get stepUpReviewAgain => 'Preglej znova';

  @override
  String stepUpReasonSend(String amount) {
    return 'Potrdite pošiljanje $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Potrdite napoved $amount';
  }

  @override
  String get stepUpReasonSell => 'Potrdite prodajo pozicije';

  @override
  String stepUpReasonOrder(String market) {
    return 'Potrdite naročilo za $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Potrdite polog $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Potrdite dvig $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Prikaz obnovitvene fraze';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Preklop na $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Odstranitev te denarnice';

  @override
  String get stepUpReasonBiometrics => 'Sprememba biometričnega odklepanja';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Ta denarnica ni varnostno kopirana';

  @override
  String get removeWalletNotBackedUpBody =>
      'Če jo odstranite brez 12 besed, je ne morete več povrniti.';

  @override
  String get removeWalletBackUpFirst => 'Najprej kopiraj';

  @override
  String get removeWalletAnyway => 'Vseeno odstrani';

  @override
  String get pendingIntentExpired =>
      'Vaše naročilo v čakalni vrsti je poteklo. Za oddajo ga znova potrdite.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Potrdite $count naročil portfelja',
      few: 'Potrdite $count naročila portfelja',
      two: 'Potrdite $count naročili portfelja',
      one: 'Potrdite $count naročilo portfelja',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Vaša odobritev je potekla. To naročilo oddajte znova.';

  @override
  String get stepUpApprovalExpired =>
      'Vaša odobritev je potekla. Za nadaljevanje znova potrdite.';

  @override
  String get feeUiEstimatedFee => 'Ocenjena provizija';

  @override
  String get feeUiYouReceiveAtLeast => 'Prejmete najmanj';

  @override
  String get feeUiShownBeforeYouConfirm => 'Prikazano pred potrditvijo';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Vključeno v znesek, ki ga prejmete';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Ocena. Točne provizije so prikazane pred potrditvijo.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Odšteto od zneska, ki ga pošljete.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Provizija Kute ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Vključuje vaš popust prijatelja $discount.';
  }

  @override
  String get feeUiUnavailable => 'Ni na voljo';

  @override
  String get feeUiEnterAnAmount => 'Vnesite znesek';

  @override
  String get feeUiCalculating => 'Izračunavanje …';

  @override
  String get feeUiUnavailableRetry => 'Ni na voljo · Poskusi znova';

  @override
  String get feeUiTotalUnavailable => 'Skupni znesek ni na voljo';

  @override
  String get feeUiExchangeFeeEstimate => 'Ocena provizije platforme';

  @override
  String get feeUiKuteFee => 'Provizija Kute';

  @override
  String get feeUiPolymarketFee => 'Provizija Polymarket';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Ocenjeni izkupiček po provizijah';

  @override
  String get feeUiConversionFeeEstimate => 'Ocena provizije za pretvorbo';

  @override
  String get feeUiBridgeWithdrawalFee => 'Provizija mostu za dvig';

  @override
  String get feeUiNetworkFee => 'Omrežna provizija';

  @override
  String get feeUiBitcoinNetworkFee => 'Provizija omrežja Bitcoin';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Prikazano na Ledgerju pred podpisom';

  @override
  String get feeUiCoveredByRelayer => 'Krije posrednik';

  @override
  String get feeUiPaidFee => 'Plačana provizija';

  @override
  String get feeUiFeeRebate => 'Povračilo provizije';

  @override
  String get feeUiPaidTradingFee => 'Plačana provizija za posel';

  @override
  String get feeUiNotReportedInActivity => 'Ni prikazano v dejavnosti';

  @override
  String get feeUiProviderQuote => 'Ponudba ponudnika';

  @override
  String get feeUiEntryHistoryUnavailable => 'Zgodovina vstopa ni na voljo';

  @override
  String get feeUiEntryCapitalUnavailable => 'Vstopni kapital ni na voljo';

  @override
  String get feeUiAvailableAfterSelling => 'Na voljo po prodaji';

  @override
  String get feeUiVsHoldingBitcoin => 'proti držanju Bitcoina';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Pozicija proti držanju Bitcoina';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Ocena · dnevne cene Bitcoina · pred provizijami';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Trenutna pozicija · dnevne vstopne cene Bitcoina · pred provizijami';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Bolje od držanja Bitcoina.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Slabše od držanja Bitcoina.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Vključeno v pretvorbo. Zaračunajo se lahko tudi omrežne provizije in razlika v menjalnem tečaju.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Če je izvršeno kot taker. Provizije za makerja so lahko nižje.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Končna provizija je odvisna od cene izvršitve.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Na izvršeno vrednost posla. Končne provizije se lahko razlikujejo. Povračila niso odšteta.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Provizija platforme se razlikuje glede na trg. Provizija Kute je prikazana spodaj.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Vključuje morebitno provizijo Kute.';

  @override
  String get feeUiTransferFee => 'Provizija za prenos';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma je ne navaja';

  @override
  String get coinLabelHint => 'Poimenujte ga';

  @override
  String get coinBlockHeight => 'Višina bloka';

  @override
  String get coinsEmptyHint =>
      'Kovanci se prikažejo tukaj, ko se denarnica sinhronizira.';

  @override
  String get coinLabelsLocal =>
      'Oznake ostanejo v tej napravi. Obnovitvena fraza jih ne obnovi.';

  @override
  String get coinLabelInheritedHint =>
      'Pustite prazno, da uporabite oznako transakcije.';

  @override
  String get coinLabelSaveFailed =>
      'Oznake ni bilo mogoče shraniti. Poskusite znova.';

  @override
  String get coinAddTransactionLabel => 'Označi transakcijo';

  @override
  String get coinTransactionLabel => 'Oznaka transakcije';

  @override
  String get coinDetails => 'Podrobnosti kovanca';

  @override
  String get coinAddLabel => 'Označi kovanec';

  @override
  String get coinLabel => 'Oznaka kovanca';

  @override
  String get coinOutput => 'Izhod';

  @override
  String get coinSelection => 'Izbira kovancev';

  @override
  String get coinSelectionAutomatic => 'Samodejno';

  @override
  String get coinSelectionHelp =>
      'Izberite kovance za porabo. Če ne izberete nobenega, je izbira samodejna.';

  @override
  String get coinSelectionInsufficient =>
      'Izbrani kovanci morajo pokriti plačilo in omrežno provizijo.';

  @override
  String get feeUiAddFundsToContinue => 'Za nadaljevanje dodajte sredstva';

  @override
  String get feeUiPriceUnavailable => 'Cena ni na voljo';

  @override
  String get feeUiEstimateUnavailable => 'Ocena ni na voljo';

  @override
  String get feeUiVariesByMarket => 'Odvisno od trga';

  @override
  String get feeUiAvailableAfterAccountSetup => 'Na voljo po nastavitvi računa';

  @override
  String get feeUiChooseALargerAmount => 'Izberite večji znesek';

  @override
  String get feeUiShownInCashApp => 'Prikazano v Cash App';

  @override
  String get feeUiInsufficientBalance => 'Premalo sredstev';

  @override
  String get feeUiUpdatingBalance => 'Posodabljanje stanja';

  @override
  String get feeUiBalanceUnavailable => 'Stanje ni na voljo';

  @override
  String get walletImportedConfirmation => 'Denarnica uvožena';

  @override
  String get errorCopyGeneric => 'Prišlo je do napake. Poskusite znova.';

  @override
  String get errorCopyOffline =>
      'Videti je, da nimate povezave. Preverite povezavo in poskusite znova.';

  @override
  String get errorCopyTimeout => 'To je trajalo predolgo. Poskusite znova.';

  @override
  String get errorCopyLocked => 'Najprej odklenite Kute in poskusite znova.';

  @override
  String get errorCopyBusy =>
      'Vaša denarnica se še sinhronizira. Poskusite znova čez trenutek.';

  @override
  String get errorCopyInsufficientFunds =>
      'Ni dovolj sredstev za ta znesek in omrežno provizijo.';

  @override
  String get errorCopyInvalidInput => 'Preverite vnos in poskusite znova.';

  @override
  String get sendAmountUnitTitle => 'Znesek v';

  @override
  String get sendAmountUnitSubtitle =>
      'Izberite enoto, v kateri želite vnesti znesek.';

  @override
  String get sendUnitSats => 'Bitcoin, v sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Ameriški dolar';

  @override
  String get currencyNameEur => 'Evro';

  @override
  String get currencyNameBrl => 'Brazilski real';

  @override
  String get currencyNameGbp => 'Britanski funt';

  @override
  String get currencyNameChf => 'Švicarski frank';

  @override
  String get chartToolTrendLine => 'Črta trenda';

  @override
  String get chartToolLevel => 'Vodoravna raven';

  @override
  String get chartToolRay => 'Žarek';

  @override
  String get chartToolRectangle => 'Pravokotnik';

  @override
  String get chartToolFibonacci => 'Fibonaccijev popravek';

  @override
  String get chartToolText => 'Besedilna opomba';

  @override
  String get chartToolHorizontalRay => 'Vodoravni žarek';

  @override
  String get chartToolVerticalLine => 'Navpična črta';

  @override
  String get chartToolExtendedLine => 'Podaljšana črta';

  @override
  String get chartToolParallelChannel => 'Vzporedni kanal';

  @override
  String get chartToolLongPosition => 'Pozicija long';

  @override
  String get chartToolShortPosition => 'Pozicija short';

  @override
  String get chartToolPriceRange => 'Cenovni razpon';

  @override
  String get chartToolDateRange => 'Časovni razpon';

  @override
  String get chartToolDateAndPriceRange => 'Časovni in cenovni razpon';

  @override
  String get chartToolsButton => 'Orodja';

  @override
  String get chartStyleTitle => 'Slog grafa';

  @override
  String get hlAdvancedChart => 'Napredni graf';

  @override
  String get optionAdvancedChartSub => 'Risbe in indikatorji';

  @override
  String get optionAboutMarketSub => 'Statistika in knjiga naročil';

  @override
  String get optionAddMarginSub => 'Dlje od likvidacije';

  @override
  String get optionPositionDetailsSub => 'Velikost, vstop in financiranje';

  @override
  String optionEndsOn(String date) {
    return 'Konec $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Končano $date';
  }

  @override
  String get optionHowItResolves => 'Kako se razreši';

  @override
  String get optionViewMarketSub => 'Graf in verjetnosti';

  @override
  String get optionPredictionDetailsSub => 'Deleži in plačana cena';

  @override
  String get optionProtectSellSub => 'Prodaj po svoji ceni';

  @override
  String get chartStyleCandles => 'Sveče';

  @override
  String get chartStyleHollow => 'Votle sveče';

  @override
  String get chartStyleBars => 'Stolpci';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Črta';

  @override
  String get chartStyleArea => 'Območje';

  @override
  String get chartStyleBaseline => 'Osnovna črta';

  @override
  String get chartToolGroupLines => 'Črte';

  @override
  String get chartToolGroupShapes => 'Oblike';

  @override
  String get chartToolGroupPositions => 'Pozicije';

  @override
  String get chartToolGroupMeasure => 'Merjenje';

  @override
  String get chartToolGroupNotes => 'Opombe';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tapnite graf, da postavite: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Povlecite po grafu, da narišete: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Povlecite ročico za prilagoditev, povlecite črto za premik.';

  @override
  String get chartHintPickTool =>
      'Izberite orodje ali tapnite risbo, da jo uredite.';

  @override
  String get chartMoveOrderTitle => 'Premakni naročilo';

  @override
  String get chartMoveOrderCta => 'Premakni naročilo';

  @override
  String chartOrderMoved(String price) {
    return 'Naročilo premaknjeno na $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Naročila ni bilo mogoče premakniti. Ostaja tam, kjer je bilo.';

  @override
  String get chartUndo => 'Razveljavi';

  @override
  String get chartRedo => 'Uveljavi znova';

  @override
  String get chartDelete => 'Izbriši risbo';

  @override
  String get chartMagnet => 'Pripni na cene sveč';

  @override
  String get chartNoteHint => 'Dodajte opombo temu grafu';

  @override
  String get chartEditNote => 'Uredi opombo';

  @override
  String get chartNeutralColor => 'Nevtralna barva';

  @override
  String get chartUpColor => 'Zelena';

  @override
  String get chartDownColor => 'Rdeča';

  @override
  String get chartHighlightColor => 'Jantarna';

  @override
  String get chartVolume => 'Obseg';

  @override
  String get chartLogScale => 'Logaritemska lestvica';

  @override
  String get chartVwapWindow => 'VWAP prikazanih sveč';

  @override
  String get chartIndicators => 'Indikatorji';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minuta';

  @override
  String get chartIntervalMinuteHint => 'Gibanja v živo';

  @override
  String get chartIntervalFiveMinutes => '5 minut';

  @override
  String get chartIntervalFiveMinutesHint => 'Današnja nihanja';

  @override
  String get chartIntervalFifteenMinutes => '15 minut';

  @override
  String get chartIntervalFifteenMinutesHint => 'Zadnji dan';

  @override
  String get chartIntervalHour => '1 ura';

  @override
  String get chartIntervalHourHint => 'Zadnjih nekaj dni';

  @override
  String get chartIntervalFourHours => '4 ure';

  @override
  String get chartIntervalFourHoursHint => 'Zadnji tedni';

  @override
  String get chartIntervalDay => '1 dan';

  @override
  String get chartIntervalDayHint => 'Zadnji meseci';

  @override
  String get chartIntervalWeek => '1 teden';

  @override
  String get chartIntervalWeekHint => 'Dolgoročno';

  @override
  String get chartSelectTool => 'Izberi in uredi risbe';

  @override
  String get chartStopDrawing => 'Ustavi risanje';

  @override
  String get chartRemoveAllTitle => 'Odstrani vse risbe';

  @override
  String get chartRemoveAllBody =>
      'Vse risbe na tem grafu bodo odstranjene. Dokler je graf odprt, jih Razveljavi vrne.';

  @override
  String get chartRemoveAllCta => 'Odstrani vse';

  @override
  String get portfolioPerformanceUnavailable => 'Uspešnost ni na voljo';

  @override
  String get portfolioStatRealized => 'Realizirani dobički';

  @override
  String get portfolioStatAmountPredicted => 'Znesek v napovedih';

  @override
  String get portfolioStatCount => 'Napovedi';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return 'Deleži: $shares po $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Pregled napovedi';

  @override
  String get ledgerBetMaxSpend => 'Največja poraba';

  @override
  String get ledgerBetMinShares => 'Najmanj deležev pred provizijami';

  @override
  String get ledgerBetWorstPrice => 'Najvišja cena';

  @override
  String get ledgerBetVerifyCash =>
      'Povežite Ledger, da preverite stanje Napovedi in odprta naročila.';

  @override
  String get ledgerBetCashUnavailable =>
      'Stanja Napovedi in odprtih naročil ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String get ledgerBetInsufficientCash =>
      'Ta napoved presega vašo razpoložljivo gotovino. Najprej položite sredstva ali omogočite prispela sredstva.';

  @override
  String get ledgerBetPending =>
      'Prejšnja napoved se še potrjuje. Pred oddajo nove preverite njeno stanje.';

  @override
  String get ledgerBetSubmitted => 'Napoved poslana';

  @override
  String get ledgerBetDetailsChanged =>
      'Podrobnosti trga ali računa so se spremenile. Znova preglejte napoved.';

  @override
  String get ledgerBetUnavailable =>
      'Ta račun Ledger še ne more oddajati napovedi.';

  @override
  String get ledgerBetCheckStatus => 'Preveri stanje napovedi';

  @override
  String get chartPriceDelayed => 'Cena z zamikom';

  @override
  String get chartMaxLeverage => 'Največji vzvod';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Vaša naložba';

  @override
  String get chartBoughtAt => 'Kupljeno po';

  @override
  String get chartSoldAt => 'Prodano po';

  @override
  String get chartManage => 'Upravljaj';

  @override
  String get chartPositionSize => 'Velikost pozicije';

  @override
  String get chartLeverage => 'Vzvod';

  @override
  String get chartLiquidationPrice => 'Likvidacijska cena';

  @override
  String get chartYouHold => 'Imate';

  @override
  String polyPosIfReaches(String side) {
    return 'Če $side doseže';
  }

  @override
  String get polyPosWorthNow => 'Vredno zdaj';

  @override
  String get polyPosWorthThen => 'Vredno takrat';

  @override
  String get polyPosNow => 'Zdaj';

  @override
  String polyPosIfWins(String side) {
    return 'Če $side zmaga';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Nastavi prodajo pri $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'od nakupa po $price';
  }

  @override
  String get polyPosDragHint =>
      'Povlecite kazalec, da vidite, koliko bi bilo vredno';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent od $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Vaše povp. $price';
  }

  @override
  String get chartNoData => 'Ni podatkov za graf';

  @override
  String get ledgerBetPrepared =>
      'Poraba omogočena. Za nadaljevanje preglejte napoved.';

  @override
  String get moveAddPredictions => 'Dodaj v Napovedi';

  @override
  String get moveAddInvesting => 'Dodaj v Investiranje';

  @override
  String get moveWithdrawPredictions => 'Dvigni iz Napovedi';

  @override
  String get moveWithdrawInvesting => 'Dvigni iz Investiranja';

  @override
  String get moveBuyBitcoin => 'Kupi bitcoin';

  @override
  String get dollarDeposit => 'Polog v Dolarje';

  @override
  String get dollarWithdrawal => 'Dvig dolarjev';

  @override
  String get moveSellBitcoin => 'Prodaj bitcoin';

  @override
  String get moveTransfer => 'Premakni denar';

  @override
  String get moveVerb => 'Premakni';

  @override
  String get moveToBitcoin => 'Premaknite v Bitcoin';

  @override
  String get moveAdd => 'Dodaj';

  @override
  String get moveWithdraw => 'Dvigni';

  @override
  String get moveBuy => 'Kupi';

  @override
  String get moveSell => 'Prodaj';

  @override
  String get moveFailure =>
      'Premika ni bilo mogoče dokončati. Pred ponovnim poskusom preverite njegovo stanje.';

  @override
  String get moveInvestingBalance => 'Vaše stanje Investiranja';

  @override
  String moveAmountArrived(String amount) {
    return '$amount je prispelo na vaš račun za porabo';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount poslano v $name. Čakanje na potrditev.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcij',
      few: '$count transakcije',
      two: '$count transakciji',
      one: '$count transakcija',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Dovoli porabo za napovedi';

  @override
  String get ledgerSummaryContracts => 'Dovoljene pogodbe';

  @override
  String get ledgerPmEnableShareTrading => 'Dovoli prodajo in prevzem dobitkov';

  @override
  String get feeBitcoinNetwork => 'Omrežje Bitcoin';

  @override
  String get feeLightningNetwork => 'Lightning plačilo';

  @override
  String get feePredictions => 'Trgovanje z napovedmi';

  @override
  String get feeConversion => 'Pretvorba valute';

  @override
  String get feeApp => 'Provizija aplikacije';

  @override
  String get feeNoHistory => 'V tem obdobju ni provizij';

  @override
  String get feeTotalPaid => 'Skupne provizije';

  @override
  String feeShareOfTotal(String share) {
    return '$share % vseh';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcij',
      few: '$count transakcije',
      two: '$count transakciji',
      one: '$count transakcija',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Zadnjih $count min';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Pod najmanjšo velikostjo naročila.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimalni znesek je $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Vsako naročilo mora biti najmanj $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount bo odvzetih s stanja Investiranja.';
  }

  @override
  String get investingThinMarket =>
      'Ta trg je trenutno plitek. Morda boste dobili slabšo ceno od prikazane.';

  @override
  String get investingFeeApprovalFailed =>
      'Odobritev provizije ni bila dokončana. Poskusite znova.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Nastavitev provizij za Investiranje ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String get investingViewOrders => 'Prikaži naročila';

  @override
  String get investingViewPositions => 'Prikaži pozicije';

  @override
  String get investingBought => 'Kupljeno';

  @override
  String get investingSold => 'Prodano';

  @override
  String get investingBalanceUpdating =>
      'Vaše stanje se bo posodobilo čez trenutek.';

  @override
  String get investingNoFillConfirmed => 'Izvršitev ni potrjena';

  @override
  String get investingPartiallyClosed => 'Delno zaprto';

  @override
  String get investingPositionClosed => 'Pozicija zaprta';

  @override
  String get investingAmountClosed => 'Zaprti znesek';

  @override
  String get investingExitPrice => 'Izstopna cena';

  @override
  String get investingProfitBeforeCosts =>
      'Dobiček / izguba (pred provizijami in financiranjem)';

  @override
  String get investingStillOpen => 'Še odprto';

  @override
  String get investingOrderAccepted => 'Naročilo oddano';

  @override
  String get investingCloseOrderAccepted => 'Naročilo za zaprtje oddano';

  @override
  String get investingOrderPendingFill =>
      'Vaše naročilo je bilo sprejeto. Izvršitev lahko traja. Pregledate ali prekličete ga lahko v Investiranju.';

  @override
  String get investingCurrentPrice => 'Trenutna cena';

  @override
  String get investingInsufficientBalance => 'Stanje ne zadošča za ta posel.';

  @override
  String get investingTradeRejected =>
      'Borza je zavrnila to zahtevo. Pred ponovnim poskusom preglejte svoja naročila.';

  @override
  String get investingSubmissionUnknown =>
      'Borza še ni potrdila izida. Pred ponovnim poskusom preverite naročila in stanje.';

  @override
  String get betConfirmingWithVenue => 'Potrjevanje pri Polymarketu…';

  @override
  String get investingConfirmingWithExchange => 'Potrjevanje pri borzi…';

  @override
  String get investingOrderNotPlaced =>
      'To naročilo ni bilo izvedeno. Nič ni bilo oddano.';

  @override
  String get investingApprovalExpired =>
      'Odobritev je potekla. Preglejte posel in ga znova odobrite.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute v vaši regiji omejuje vzvod na ${max}x.';
  }

  @override
  String get investingMarginMode => 'Način kritja';

  @override
  String get investingCrossMargin => 'Skupno stanje';

  @override
  String get investingIsolatedMargin => 'Ločeno stanje';

  @override
  String get investingReturnOnInvestment => 'Donosnost naložbe';

  @override
  String get investingCollateral => 'Zavarovanje';

  @override
  String get investingFundingPaid => 'Plačano financiranje';

  @override
  String get investingFundingReceived => 'Prejeto financiranje';

  @override
  String get investingDepositsUnavailable =>
      'Pologi v Investiranje začasno niso na voljo';

  @override
  String get investingWithdrawalsUnavailable =>
      'Dvigi iz Investiranja začasno niso na voljo';

  @override
  String get betReceiptCost => 'Strošek';

  @override
  String get betReceiptPayout => 'Izplačilo ob zmagi';

  @override
  String get betReceiptUpdating => 'Končni zneski se posodabljajo.';

  @override
  String get betViewPrediction => 'Prikaži napoved';

  @override
  String get betSaleProceeds => 'Izkupiček pred provizijami';

  @override
  String get betSaleReturn => 'Ocenjeni dobiček / izguba pred provizijami';

  @override
  String get betAddFundsToPredict => 'Dodajte sredstva za napovedi';

  @override
  String get betMarketNotReady =>
      'Ta trg še ni odprt. Poskusite znova čez trenutek.';

  @override
  String get betSaleNoBuyers =>
      'Tega izida trenutno nihče ne kupuje. Lahko počakate ali obdržite svoje deleže.';

  @override
  String get betSaleTooThin =>
      'Po tej ceni ni dovolj kupcev. Poskusite z manjšim zneskom ali počakajte.';

  @override
  String get betSaleBalanceChanged =>
      'Vaši razpoložljivi deleži so se spremenili. Osvežite pozicijo in jo znova preglejte.';

  @override
  String get betMarketEndedReview =>
      'Ta trg se je končal. Osvežite pozicijo, da vidite razpoložljiva dejanja.';

  @override
  String get betApprovalRefresh =>
      'Vaše odobritve ni bilo mogoče preveriti. Znova preglejte dejanje.';

  @override
  String get betActionNotCompleted =>
      'To dejanje ni bilo dokončano. Pred ponovnim poskusom preverite stanje in dejavnost.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Kripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Delnice';

  @override
  String get investingCommodities => 'Surovine';

  @override
  String get investingIndices => 'Indeksi';

  @override
  String get investingPrelaunch => 'Pred lansiranjem';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Nizka likvidnost';

  @override
  String get investingStats => 'Statistika';

  @override
  String investingAboutMarket(String name) {
    return 'O $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Držanje te pozicije po trenutni stopnji stane približno $amount na dan.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Po trenutni stopnji ta pozicija prejema približno $amount na dan, kar se lahko spremeni v strošek.';
  }

  @override
  String get investingCancelled => 'Naročilo preklicano';

  @override
  String get investingAllCancelled => 'Naročila preklicana';

  @override
  String get investingRecurringStopped => 'Naročilo ustavljeno';

  @override
  String get investingCancelUnconfirmed =>
      'Preklic ni potrjen. Pred ponovnim poskusom preverite odprta naročila.';

  @override
  String get investingOrderType => 'Vrsta naročila';

  @override
  String get investingReference => 'Sklic naročila';

  @override
  String get investingCloseRemainderNote =>
      'Vaše stanje se bo posodobilo čez trenutek. V odprtih naročilih preverite, ali je ostalo kakšno naročilo za zaprtje.';

  @override
  String get betSalePending => 'Stanje prodaje v čakanju';

  @override
  String get betSalePendingDetail =>
      'Izvršitev še ni potrjena. Pred ponovnim poskusom preverite pozicije in odprta naročila.';

  @override
  String get betClaimUpdating =>
      'Prevzem potrjen. Pripisani znesek se posodablja.';

  @override
  String get betClaimAdded => 'Dodano na vaše stanje Napovedi.';

  @override
  String get investingCancellationIncomplete =>
      'Nekaterih naročil ni bilo mogoče prepoznati. Nič ni bilo preklicano. Osvežite naročila in poskusite znova.';

  @override
  String get investingOrderCount => 'Naročila';

  @override
  String get investingCancellationDetails =>
      'Že izvršeni zneski ostanejo na vašem računu.';

  @override
  String get betPreviousOrderChecked =>
      'Prejšnje naročilo preverjeno. Pred nadaljevanjem preglejte naročila in stanje.';

  @override
  String get walletPortfolioAction => 'Portfelj';

  @override
  String get seeFullPortfolioAndActivity =>
      'Prikaži celoten portfelj in dejavnost';

  @override
  String get walletActionsWalletChanged =>
      'Denarnica se je spremenila. Za nadaljevanje znova odprite meni dejanj.';

  @override
  String get ledgerBuilderReviewEach =>
      'Vsako napoved preglejte na Ledgerju. Nastavitev ali negotova oddaja začasno ustavi portfelj.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Povežite Ledger, da preverite razpoložljiva sredstva.';

  @override
  String get builderRunPaused =>
      'Portfelj začasno ustavljen. Pred nadaljevanjem preglejte stanje zgoraj.';

  @override
  String get builderRunReviewRemaining => 'Preglej preostale napovedi';

  @override
  String get builderRunSummary => 'Oddaje portfelja';

  @override
  String get builderOrderStatusPending =>
      'Stanje naročila v čakanju. Pred nadaljevanjem preverite njegovo stanje.';

  @override
  String get investingTwapPending =>
      'Vaše prejšnje časovno naročilo se morda že izvaja. Nova časovna naročila so blokirana, dokler njegovo stanje ni znano. Pred nadaljevanjem preverite račun Hyperliquid.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Prejšnje časovno naročilo je bilo sprejeto. Novo naročilo ni bilo poslano. Preden oddate novo, preglejte račun.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Prejšnje časovno naročilo ni bilo sprejeto. Novo naročilo ni bilo poslano. Pred ponovnim poskusom preglejte naročilo.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Okno prejšnjega časovnega naročila se je končalo, njegov izid pa ni bil nikoli potrjen. Novo naročilo ni bilo poslano. Preden oddate novo, preverite izvršitve na računu Hyperliquid.';

  @override
  String get investingTotal => 'Skupaj Investiranje';

  @override
  String get predictionsTotal => 'Skupaj Napovedi';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount v odprtih naročilih';
  }

  @override
  String get portfolioTabOpen => 'Odprto';

  @override
  String get portfolioTabOrders => 'Naročila';

  @override
  String get portfolioTabStatistics => 'Statistika';

  @override
  String get portfolioBalanceDollars => 'Dolarji';

  @override
  String get portfolioRebalance => 'Uravnoteži';

  @override
  String get portfolioRebalanceMoving => 'Prenaša se v USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Prenaša se v USDB… traja nekaj minut';

  @override
  String get portfolioRebalanceHeldOrders => 'Zadržano z odprtimi naročili';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Ohranjeno kot marža za odprte pozicije';

  @override
  String get portfolioRebalanceBelowMinimum => 'Pod minimumom za prenos';

  @override
  String get portfolioRebalanceNotNow =>
      'Zdaj ni mogoče prenesti. Za ponovni poskus tapnite Uravnoteži.';

  @override
  String get sendMoreThanAvailable => 'To je več, kot imate na voljo.';

  @override
  String get receiveRequestAmount => 'Zahtevaj znesek';

  @override
  String get sendRecentRecipients => 'Nedavni';

  @override
  String get sendClipboardAddressFound => 'V odložišču je naslov. Ga uporabim?';

  @override
  String get useIt => 'Uporabi';

  @override
  String get sendFailedTitle => 'Plačilo ni poslano';

  @override
  String get scannerCameraAccessOff =>
      'Dostop do kamere je izklopljen. Odprite Nastavitve in ga dovolite.';

  @override
  String get openSettings => 'Odpri Nastavitve';

  @override
  String get sendChooseAccountFirst =>
      'Pred pošiljanjem izberite razpoložljiv račun.';

  @override
  String get sendWaitForFee =>
      'Počakajte na omrežno provizijo in nato preglejte plačilo.';

  @override
  String get sendFeeEstimateFailed =>
      'Omrežne provizije ni bilo mogoče oceniti.';

  @override
  String get lightningInvoiceMemo => 'Plačilo uporabniku Kute';

  @override
  String get sendEstimatedNetworkFee => 'Ocenjena omrežna provizija';

  @override
  String get searchInvestmentsHint => 'Iskanje naložb';

  @override
  String get searchPredictionsHint => 'Iskanje napovedi';

  @override
  String get assetDollars => 'Dolarji';

  @override
  String get moveSourceDollarsSubtitle => 'Plačajte s stanjem v Dolarjih';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return '$device naj bo v bližini in odklenjen.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Odklenite Jade';

  @override
  String get hwSignUnlockJadeBody => 'Na napravi vnesite PIN.';

  @override
  String get hwSignReadyTitle => 'Pripravljeno za pošiljanje';

  @override
  String get hwSignReadyBody =>
      'Vaša naprava je podpisala. Nič ne zapusti denarnice, dokler ne pošljete.';

  @override
  String get hwSignSendingTitle => 'Pošiljanje plačila';

  @override
  String get hwSignSendingBody =>
      'To traja nekaj sekund. Aplikacija naj ostane odprta.';

  @override
  String get usdSendTitle => 'Pošlji dolarje';

  @override
  String get usdSendPickCoin =>
      'Izberite, kaj prejme prejemnik. Vaši dolarji se pretvorijo ob odhodu.';

  @override
  String get usdSendAddressHint => 'Prilepite naslov prejemnika';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'To ni naslov v omrežju $network.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Cilji se še nalagajo. Poskusite znova čez trenutek.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Trenutno ni razpoložljivih ciljev. Preverite povezavo in poskusite znova.';

  @override
  String usdSendMinimum(String amount) {
    return 'Najmanj, kar lahko pošljete, je $amount.';
  }

  @override
  String get usdSendNotEnough => 'Toliko dolarjev nimate.';

  @override
  String get usdSendFailed =>
      'Pošiljanje ni uspelo. Vaši dolarji se niso premaknili.';

  @override
  String get receiveOneOffTag => 'eno plačilo';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Poteče čez $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Zapozneli pologi lahko dobijo drugačno ceno.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Napačen kovanec ali omrežje? Denar se lahko izgubi.';

  @override
  String get receiveOneOffNewAddress => 'Pridobi nov naslov';

  @override
  String get usdFlowStepCoin => 'Izberite kriptovaluto';

  @override
  String get usdSendAmountSubtitle => 'Koliko dolarjev pošiljate?';

  @override
  String get usdReceiveTitle => 'Prejmi dolarje';

  @override
  String get usdReceivePickCoin =>
      'Izberite, kaj vam pošiljajo. Prispe med vaše dolarje.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Kriptovalute se še nalagajo. Poskusite znova čez trenutek.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Trenutno ni razpoložljivih kriptovalut. Preverite povezavo in poskusite znova.';

  @override
  String get usdReceiveShareStep => 'Delite to';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Na ta naslov pošljite samo $asset v omrežju $network.';
  }

  @override
  String get usdReceiveCreating => 'Pripravljanje naslova.';

  @override
  String get receiveAlsoAccepts => 'Sprejema tudi';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Kriptovalute se še nalagajo. Poskusite znova čez trenutek.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Izberite, kaj vam pošiljajo. Prispe kot bitcoin.';

  @override
  String get receivePickNetwork => 'Katero omrežje?';

  @override
  String get betAdvancedSale => 'Napredna prodaja';

  @override
  String get betSaleStatusChecked => 'Stanje prodaje preverjeno';

  @override
  String get betSaleStatusCheckedDetail =>
      'Preglejte pozicije in odprta naročila, da vidite izid prodaje.';

  @override
  String get betSoldConfirming => 'Prodano · potrjevanje';

  @override
  String get betSaleNotMatched =>
      'Po vaši ceni ni ostalo kupcev, zato ni bilo nič prodano. Vaši deleži so varni.';

  @override
  String get betSaleFailedOnChain =>
      'Prodaja je bila usklajena, a v omrežju ni uspela. Deleži so še vedno vaši.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Prodanih $sold od $total deležev po $price. $remaining deležev je še vedno naprodaj po vaši ceni.';
  }

  @override
  String get betSaleSettlingNote =>
      'Poravnava v omrežju. Stanje se bo kmalu posodobilo.';

  @override
  String get betPlacingPrediction => 'Oddajanje napovedi…';

  @override
  String get betMatchedConfirming => 'Usklajeno · potrjevanje';

  @override
  String get betSettingUpWallet => 'Nastavljanje vaše denarnice za napovedi…';

  @override
  String get betSetupSlow =>
      'Vaš račun za Napovedi se še nastavlja. To lahko traja minuto. Kmalu poskusite znova.';

  @override
  String get betSetupFailed =>
      'Nastavitve vašega računa za Napovedi ni bilo mogoče dokončati. Vaš denar je varen. Poskusite znova.';

  @override
  String get betVenueBalanceRefused =>
      'Za ta trg ni dovolj stanja ali odobritve. Tvoj denar je varen. Poskusi z manjšim zneskom.';

  @override
  String get betVenueSettling =>
      'Polymarket še poravnava prejšnje trgovanje na tvojem stanju. Tvoj denar je varen. Poskusi znova čez trenutek.';

  @override
  String get betDepositStillConverting =>
      'Vaš polog se še pripravlja za uporabo. Poskusite znova čez trenutek.';

  @override
  String get betPreviousStillPlacing =>
      'Vaša zadnja napoved se še oddaja. Čez trenutek preverite njeno stanje.';

  @override
  String get betApprovingSpend => 'Odobravanje…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Kupljenih $bought od $total deležev po $price. Po vaši ceni ni bilo več prodajalcev, zato preostanek ni bil kupljen.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Prodanih $sold od $total deležev po $price. Po vaši ceni ni bilo več kupcev, zato preostanek ni bil prodan.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Kupljenih $bought od $total deležev po $price. Preostanek čaka po vaši ceni v Odprtih naročilih.';
  }

  @override
  String get betBuyNotMatched =>
      'Po vaši ceni ni ostalo prodajalcev, zato ni bilo nič kupljeno. Vaš denar ni bil porabljen.';

  @override
  String get betBuyFailedOnChain =>
      'Napoved je bila usklajena, a v omrežju ni uspela. Vaš denar ni bil porabljen.';

  @override
  String get sendAlsoSendsTo => 'Pošilja tudi na';

  @override
  String get ledgerSellOrderType => 'Vrsta naročila';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Ti pogoji so fiksni. Vaš Ledger pregleda in podpiše natanko to naročilo.';

  @override
  String get betSharesToSell => 'Deleži za prodajo';

  @override
  String get betPricePerShare => 'Cena na delež';

  @override
  String get betOrderDuration => 'Trajanje';

  @override
  String get betUntilCanceled => 'Do preklica';

  @override
  String get advancedFillsNow => 'Izvrši se takoj';

  @override
  String get advancedRests => 'Čaka v knjigi';

  @override
  String get betLimitOrderFilled => 'Limitni nalog izvršen';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Kupljenih $shares deležev $outcome po $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Izberite ceno v korakih po $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Izberite ceno od $low do $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Najmanjši nalog tukaj je $count deležev.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count deležev v odprtih nalogih';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Za prodajo je prostih le $count deležev. Ostalo je v vaših odprtih nalogih.';
  }

  @override
  String get ordersCancelAllTitle => 'Prekličem vse naloge?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S tem odstranite odprte naloge ($count):',
      one: 'S tem odstranite 1 odprt nalog:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Obdrži naloge';

  @override
  String get betOrderTypeRow => 'Vrsta naloga';

  @override
  String get betReservedRow => 'Rezervirano';

  @override
  String get betProceedsToPredictions => 'V Napovedi';

  @override
  String get betYourPosition => 'Vaša pozicija';

  @override
  String get betAdvancedSaleSellingAll => 'Prodajate celotno pozicijo';

  @override
  String get moveWithdrawDestinationHint =>
      'Izberite, kaj prispe na vaš račun za porabo.';

  @override
  String get moveDestDollarsSubtitle => 'Na vaše stanje v Dolarjih';

  @override
  String get moveConversionOngoing => 'Pretvorba v teku';

  @override
  String get quotedReceiveExpired =>
      'Ta naslov je potekel. Ne pošiljajte novega plačila. Če ste že plačali, preverite Dejavnost.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Pričakovani prejem: $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Vaš račun se je spremenil. Zaprite to in začnite znova.';

  @override
  String get onetimeRefundAddressTitle => 'Naslov za vračilo';

  @override
  String get optionalLabel => 'Neobvezno';

  @override
  String get quotedReceiveReturnsTo => 'Vrne se na';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Vrnjeno na $address v omrežju $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Potrdite dvig $amount z omrežno provizijo do $fee. Največja bremenitev: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Omrežne provizije za aktivacijo ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Omrežna provizija za aktivacijo se je spremenila. Znova preglejte ta dvig.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Za omrežno provizijo za aktivacijo pustite na voljo 1 USDC in poskusite znova.';

  @override
  String get salProgressPreparing => 'Pripravljanje odgovora …';

  @override
  String get salProgressReading => 'Branje vašega vprašanja …';

  @override
  String get salProgressConnecting => 'Povezovanje podrobnosti …';

  @override
  String get salProgressWriting => 'Oblikovanje odgovora …';

  @override
  String get salProgressChecking => 'Preverjanje podrobnosti …';

  @override
  String get receiveOwnRefundAddress =>
      'Za vračila uporabite naslov svoje denarnice, ki ne zahteva opombe ali oznake.';

  @override
  String get standingDepositsRefund => 'Zahtevaj vračilo';

  @override
  String get standingDepositsRefundRequested =>
      'Vračilo zahtevano. Še ni bilo poslano.';

  @override
  String get standingDepositsRefundNote =>
      'Ta polog vrnite na naslov v izvornem omrežju, ki ga nadzorujete. Zaračunajo se lahko omrežne provizije.';

  @override
  String get standingDepositsOperatorRefund =>
      'Za vračilo tega pologa je potrebna podpora ponudnika.';

  @override
  String get standingDepositsUnknownRefund =>
      'Stanje vračila se preverja. Ne oddajte nove zahteve.';

  @override
  String get activityNeedsReturn => 'Potrebno vračilo';

  @override
  String get activityReturnRequested => 'Vračilo zahtevano';

  @override
  String get betOrderAcceptedPendingFill =>
      'Naročilo sprejeto. Izvršitev spremljajte v pozicijah in odprtih naročilih.';

  @override
  String get betAccountUnavailable =>
      'Vašega računa za Napovedi ni bilo mogoče preveriti. Osvežite Napovedi in poskusite znova.';

  @override
  String get betConnectionUnavailable =>
      'Polymarket ni dosegljiv. Preverite povezavo in poskusite znova.';

  @override
  String get betConnectionSlowNotSent =>
      'Vaša povezava je počasna in to naročilo ni bilo oddano.';

  @override
  String get betFeesUnavailable =>
      'Provizij za trgovanje ni bilo mogoče preveriti. Osvežite oceno in poskusite znova.';

  @override
  String get betMarketUnavailable =>
      'Ta trg še ni pripravljen sprejeti tega naročila. Osvežite trg in poskusite znova.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket je zavrnil obliko naročila. Nobeno naročilo ni bilo oddano.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Po tej ceni ni na voljo dovolj deležev. Poskusite z manjšim zneskom ali počakajte.';

  @override
  String get betSideMismatchStopped =>
      'Naročilo se ni ujemalo z izbrano stranjo, zato ni bilo oddano nič. Preverite svojo izbiro in poskusite znova.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Po tej ceni je zdaj mogoče izvršiti do $amount. Nič ni bilo kupljeno. Poskusite s tem zneskom ali manj.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cena se je premaknila na $price, nad vašo mejo $limit, zato ni bilo kupljeno nič. Poskusite znova po novi ceni.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Do $price na delež';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Poskusi znova po $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cena se je premaknila na $price, pod vašo mejo $limit, zato ni bilo prodano nič. Poskusite znova po novi ceni.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investiranje in Napovedi';

  @override
  String get walletsEvmKey => 'Ključ za Investiranje in Napovedi';

  @override
  String get walletsInvestingAccount => 'Račun za Investiranje';

  @override
  String get walletsInvestingAccountNote =>
      'Vaša sredstva za Investiranje na Hyperliquid so na tem naslovu. To je naslov vašega ključa za Investiranje in Napovedi. Varno za deljenje. Ne omogoča dostopa do vaših sredstev.';

  @override
  String get walletsPredictionsWallet => 'Denarnica za Napovedi';

  @override
  String get walletsPredictionsWalletNote =>
      'Vaša sredstva za Napovedi so v tej pametni denarnici na Polymarket, ki jo nadzoruje vaš ključ za Investiranje in Napovedi. Varno za deljenje. Ne omogoča dostopa do vaših sredstev.';

  @override
  String get walletsEvmNotSetUp => 'Še ni nastavljeno';

  @override
  String get walletsEvmFormatStandard => 'Standardna oblika';

  @override
  String get walletsEvmFormatLegacy => 'Starejša oblika';

  @override
  String get walletsPrivateKey => 'Zasebni ključ';

  @override
  String get walletsPrivateKeyWarning =>
      'Kdor ima ta ključ, nadzoruje vaša sredstva za Investiranje in Napovedi. Nikoli ga ne delite.';

  @override
  String get walletsShowPrivateKey => 'Prikaži ključ';

  @override
  String get walletsPrivateKeyCopied =>
      'Ključ kopiran. Odložišče se počisti čez 60 sekund.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Tega ključa ni bilo mogoče prebrati. Poskusite znova.';

  @override
  String get settingsNotifications => 'Obvestila';

  @override
  String get settingsNotificationsOn => 'Vklopljena';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Izklopljena · Tapnite za vklop';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Izklopljena · Vklopite jih v Nastavitvah naprave';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Obvestila za Kute vklopite v aplikaciji Nastavitve na napravi.';

  @override
  String get buyUnavailableTitle => 'Nakup ni na voljo';

  @override
  String get buyUnavailableBody =>
      'Trenutno ni na voljo nobenega ponudnika za nakup.';

  @override
  String get capabilityComingSoon => 'Kmalu.';

  @override
  String get capabilityRegionRestricted =>
      'Ta funkcija je omejena v regiji, v kateri je videti vaša internetna povezava. Če niste tam, preverite nastavitve VPN.';

  @override
  String get capabilityUpdateRequired =>
      'Za uporabo te funkcije posodobite Kute na najnovejšo različico.';

  @override
  String get capabilityDeviceRestricted =>
      'Ta funkcija v tej napravi ni na voljo.';

  @override
  String get capabilityAccountRestricted =>
      'Ta funkcija za vaš račun še ni na voljo.';

  @override
  String get capabilityCountryUnknown =>
      'Vaše regije pri Kute ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String get capabilityPolicyUnavailable =>
      'Razpoložljivosti pri Kute ni bilo mogoče preveriti. Poskusite znova.';

  @override
  String get capabilityOfflineGrace =>
      'Kute trenutno ni dosegljiv. To je še vedno na voljo glede na vaše zadnje preverjanje.';

  @override
  String get capabilityUnavailable =>
      'Ta funkcija v Kute trenutno ni na voljo.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Vzvod nad ${maxLeverage}x v vaši regiji ni na voljo.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider je omejen v regiji, v kateri je videti vaša internetna povezava. Če niste tam, preverite nastavitve VPN.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Razpoložljivosti pri $provider ni bilo mogoče preveriti. Poskusite znova.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Ta storitev v vaši regiji ni na voljo.';

  @override
  String get gateNotAvailableFromConnection => 'Ni na voljo prek te povezave';

  @override
  String get gatePredictionsUnavailable => 'Napovedi niso na voljo';

  @override
  String get gateInvestingUnavailable => 'Investiranje ni na voljo';

  @override
  String get capabilityRegionTitle => 'Ni na voljo v vaši regiji';

  @override
  String get capabilityNotAvailableNow => 'Trenutno ni na voljo';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Ni na voljo v $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Če niste tam, preverite nastavitve VPN.';

  @override
  String get checkConnection => 'Preveri povezavo';

  @override
  String get gateUnavailableTitle => 'Ni na voljo';

  @override
  String get ledgerInvestingUnavailable =>
      'Investiranje z Ledgerjem trenutno ni na voljo.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Napovedi z Ledgerjem trenutno niso na voljo.';

  @override
  String get salActionUnavailable => 'To dejanje ni na voljo.';

  @override
  String get salPredictionMarketUnavailable => 'Ta trg napovedi ni na voljo.';

  @override
  String get salMarketUnavailable => 'Ta trg ni na voljo.';

  @override
  String get salOpenFromOrder =>
      'Za uporabo tega kontrolnika odprite Sala iz naročila.';

  @override
  String get salCouldNotOpenMarket =>
      'Tega trga ni bilo mogoče odpreti. Poskusite znova.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nepodprta ali neveljavna oblika naslova';

  @override
  String get errorCopyDepositTermsChanged =>
      'Pogoji pologa so se spremenili. Poskusite znova.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Pogoji večkratnega pologa so se spremenili. Uporabite enkratni naslov za polog.';

  @override
  String get errorCopyFeesUnavailable =>
      'Provizij ni bilo mogoče naložiti. Poskusite znova.';

  @override
  String get errorCopyWalletNameLength =>
      'Vnesite ime denarnice z največ 60 znaki.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Izberite podprto vrsto Bitcoin naslova.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Vnesite veljavno obnovitveno frazo iz 12 besed.';

  @override
  String get feeUiEstimatedFees => 'Ocenjene provizije';

  @override
  String get feeUiNetworkActivation => 'Aktivacija v omrežju';

  @override
  String get feeUiNetworkActivationUpTo => 'Aktivacija v omrežju (do)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Nastavitve provizij niso na voljo';

  @override
  String get fillExecutionPrice => 'Cena izvršitve';

  @override
  String get fillDirection => 'Smer';

  @override
  String get fillId => 'ID izvršitve';

  @override
  String get ledgerTotalWithdrawal => 'Skupni dvig';

  @override
  String get hlFillLiquidated => 'Pozicija likvidirana';

  @override
  String get hlFillBoughtAsset => 'Kupljeno sredstvo';

  @override
  String get hlFillSoldAsset => 'Prodano sredstvo';

  @override
  String get hlFillOpened => 'Odprta pozicija';

  @override
  String get hlFillClosed => 'Zaprta pozicija';

  @override
  String get hlFillReversed => 'Obrnjena pozicija';

  @override
  String get hlFillAdded => 'Povečana pozicija';

  @override
  String get hlFillReduced => 'Zmanjšana pozicija';

  @override
  String get hlFillTradeFilled => 'Posel izvršen';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novih obvestil',
      few: '$count nova obvestila',
      two: '$count novi obvestili',
      one: '$count novo obvestilo',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Vaša obvestila';

  @override
  String get notificationsLoadFailedRetry =>
      'Obvestil ni bilo mogoče naložiti. Poskusi znova';

  @override
  String get notificationsEmpty =>
      'Tukaj se prikažejo poravnane napovedi in zaprti posli.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Poslov ni bilo mogoče osvežiti. Poskusi znova';

  @override
  String poweredByProvider(String provider) {
    return 'Omogoča $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Trdo delamo, da $title pripeljemo v Kute. Ostanite z nami!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount prihaja · polog v obdelavi';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount odhaja · dvig v obdelavi';
  }

  @override
  String get btcPredictPriceToBeat => 'Cena, ki jo je treba preseči';

  @override
  String get liveBadge => 'V živo';

  @override
  String get addWalletCreateNew => 'Ustvari novo denarnico';

  @override
  String get addWalletCreateNewSubtitle =>
      'Takojšnja nastavitev za vsakodnevno porabo.';

  @override
  String get addWalletRecover => 'Obnovi denarnico';

  @override
  String get addWalletRecoverSubtitle =>
      'Obnovite z 12/24 obnovitvenimi besedami.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Podpisnik brez povezave, sestavite ga sami';

  @override
  String get addWalletKruxSubtitle => 'Odprtokodni podpisnik brez povezave';

  @override
  String get addWalletOther => 'Druga denarnica';

  @override
  String get addWalletOtherSubtitle => 'Koda QR, datoteka ali lepljenje';

  @override
  String get addWalletTrackSubtitle =>
      'Spremljajte kateri koli Bitcoin naslov (samo ogled).';

  @override
  String addWalletImportDevice(String device) {
    return 'Uvozi $device';
  }

  @override
  String get addWalletImportWallet => 'Uvozi denarnico';

  @override
  String get btcSetupSubtitle =>
      'Ustvarite novo denarnico ali obnovite obstoječo.';

  @override
  String get btcSetupCreateSubtitle =>
      'Ločena denarnica z novo obnovitveno frazo iz 12 besed.';

  @override
  String get btcSetupRecoverTitle => 'Obnovi z 12 besedami';

  @override
  String get btcSetupRecoverSubtitle =>
      'Obnovite Bitcoin denarnico z njeno obnovitveno frazo.';

  @override
  String get btcSetupUnlockFirst => 'Pred dodajanjem denarnice odklenite Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoin denarnice ni bilo mogoče ustvariti. Preverite ime in poskusite znova.';

  @override
  String get btcSetupCreateTitle => 'Ustvari Bitcoin denarnico';

  @override
  String get btcSetupCreateBody =>
      'Pošiljajte in prejemajte Bitcoin z ločeno obnovitveno frazo iz 12 besed.';

  @override
  String get btcSetupBackupTitle => 'Shranite svojih 12 besed';

  @override
  String get btcSetupBackupBody =>
      'Zapišite jih na varno mesto. Potrebujete jih za obnovo te denarnice.';

  @override
  String get btcSetupCreateOrRecover => 'Ustvari ali obnovi z 12 besedami';

  @override
  String get kuteTagline01 =>
      'Stari sistem ni bil zgrajen za vas. Zato smo zgradili novega.';

  @override
  String get kuteTagline02 =>
      'Denar so naredili zapleten. Mi smo ga naredili preprost.';

  @override
  String get kuteTagline03 =>
      'Za ustvarjanje premoženja ne potrebujete dovoljenja.';

  @override
  String get kuteTagline04 => 'Vaš denar. Vaša prihodnost. Vaši pogoji.';

  @override
  String get kuteTagline05 =>
      'Danes imejte malo. Jutri imejte svojo prihodnost.';

  @override
  String get kuteTagline06 =>
      'Nehajte najemati svojo prihodnost. Začnite jo imeti v lasti.';

  @override
  String get kuteTagline07 => 'Prihodnost pripada tistim, ki jo gradijo.';

  @override
  String get kuteTagline08 => 'Niste v zaostanku. Šele začenjate.';

  @override
  String get kuteTagline09 => 'Velike stvari se začnejo majhne.';

  @override
  String get kuteTagline10 => 'Najtežje je začeti. To ste že naredili.';

  @override
  String get kuteTagline11 => 'Lepši dnevi ne pridejo sami. Gradite jih vi.';

  @override
  String get kuteTagline12 =>
      'Najboljši čas za začetek je bil včeraj. Drugi najboljši je zdaj.';

  @override
  String get splashTagline => 'Sprememba se začne pri vas';

  @override
  String get shareCodeTitle => 'Povabite prijatelje in zaslužite skupaj';

  @override
  String get shareCodeStartUsing => 'Začnite uporabljati Kute';

  @override
  String get shareCodeSettingUp => 'Pripravljanje vaše kode …';

  @override
  String get shareCodeTimedOut =>
      'Vaša koda se ustvarja. Kadar koli jo najdete v Nastavitve → Program priporočil.';

  @override
  String get referrerCaptureInvalid =>
      'Vaše kode povabila nismo mogli preveriti. Če jo imate, jo vnesite ročno.';

  @override
  String get referrerCodeNotFound =>
      'Te kode nismo našli. Preverite jo pri prijatelju.';

  @override
  String get referrerCodeNetwork =>
      'Kode ni bilo mogoče preveriti. Preverite povezavo in poskusite znova.';

  @override
  String referrerPartnerInvite(String tier) {
    return 'Povabilo partnerja $tier';
  }

  @override
  String get referrerGotCode => 'Imate kodo prijatelja?';

  @override
  String get referrerCodeAdded => 'Koda dodana';

  @override
  String get referrerAddLater =>
      'Dodate jo lahko tudi pozneje v Nastavitve → Program priporočil (v 7 dneh).';

  @override
  String get referrerSkip => 'Preskoči, nimam kode';

  @override
  String get recoverBtcFailed =>
      'Bitcoin denarnice ni bilo mogoče obnoviti. Preverite 12 besed in poskusite znova.';

  @override
  String get recoverOriginalAddressType => 'Izvirna vrsta naslova';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Izberite vrsto, ki jo uporablja denarnica, ki jo obnavljate.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Naslovi se začnejo s $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Ustvarjeno $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Najdeno v tej napravi. Pred obnovo preverite, ali je stanje pravilno.';

  @override
  String get recoverOlderVersionSection =>
      'Iz starejše različice v tem telefonu';

  @override
  String get recoverOlderVersionWallet => 'Denarnica iz starejše različice';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Odpre se s PIN-om, ki ga je uporabljala ta različica';

  @override
  String get recoverOlderVersionIcloud => 'Shranjeno v iCloud Keychain';

  @override
  String get recoverOlderVersionEnterPin =>
      'Vnesite PIN, ki ga je uporabljala ta različica';

  @override
  String get recoverOlderVersionFailed => 'Te kopije ni bilo mogoče obnoviti.';

  @override
  String get restoreRescueOfferBody =>
      'Kopije vaših denarnic iz starejše različice Kute so še vedno v tem telefonu. Jih uporabite, namesto da začnete znova?';

  @override
  String get restoreRescueOfferConfirm => 'Uporabi shranjene kopije';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Potrdite za odprtje denarnice $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Ustvari novo denarnico';

  @override
  String get btcSetupWalletNameHint => 'Ime denarnice';

  @override
  String get salControlUnavailable =>
      'Ta kontrolnik na tem zaslonu ni na voljo.';

  @override
  String get salChatWith => 'Klepet s Salom';

  @override
  String get salUnavailable => 'Sal trenutno ni na voljo.';

  @override
  String get salDisclaimer =>
      'Dejanske informacije, ki jih ustvari UI. To ni naložbeni nasvet.';

  @override
  String get salAskQuestionHint => 'Zastavite vprašanje';

  @override
  String get salStopResponse => 'Ustavi odgovor';

  @override
  String get salSendQuestion => 'Pošlji vprašanje';

  @override
  String get salPrivateDetailsRemoved => 'Zasebni podatki odstranjeni';

  @override
  String get salPrivateInputBlocked =>
      'Odstranite zasebne podatke, kot so naslovi denarnic, obnovitvene fraze, e-poštni naslovi ali zneski na osebnih računih, in zastavite splošno vprašanje.';

  @override
  String get salAlreadyAccepted =>
      'To vprašanje je bilo že sprejeto. Ni porabilo dodatnega vprašanja iz vaše dnevne kvote.';

  @override
  String get salResponseStopped => 'Odgovor ustavljen.';

  @override
  String get salResponseStoppedEarly => 'Odgovor ustavljen pred dokončanjem.';

  @override
  String get salResetNextDaily => 'ob naslednji dnevni ponastavitvi';

  @override
  String salResetAt(String time, String day, String month) {
    return 'ob $time, $day. $month.';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Porabili ste današnja vprašanja. Vaša kvota se ponastavi $reset. Trge lahko še vedno iščete.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'čez približno $minutes min';
  }

  @override
  String get salRetryInAMinute => 'čez približno minuto';

  @override
  String get salRetryInAMoment => 'čez trenutek';

  @override
  String salRateLimited(String when) {
    return 'Zaenkrat ste dosegli omejitev vprašanj. Vprašajte znova $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Žal tega trenutno nisem mogel sestaviti. Lahko vprašanje preoblikujete?';

  @override
  String get salStubReceiveLightning =>
      'V Kute tapnite Prejmi in izberite denarnico za porabo. Delite lahko njen Lightning naslov ali kodo QR. Za določen znesek odprite »Več možnosti«, izberite »Zahtevaj določen znesek«, vnesite znesek in tapnite »Ustvari zahtevo«. Zahtevo ali kodo QR delite s pošiljateljem. Običajni Bitcoin, strojni račun ali račun samo za ogled prejema on-chain. Za prejem prek Lightning izberite denarnico za porabo.';

  @override
  String get salStubReceiveBitcoin =>
      'V Kute tapnite Prejmi in izberite račun, ki naj prejme Bitcoin. Njegov Bitcoin naslov ali kodo QR delite s pošiljateljem. Denarnica za porabo podpira tudi Lightning. Običajni Bitcoin račun prejema neposredno on-chain.';

  @override
  String get salStubSendBuy =>
      'V Kute tapnite Prejmi, da prejmete Bitcoin iz druge denarnice. Za nakup na začetnem zaslonu tapnite Nakup in sledite postopku nakupa prek Cash App. Za pošiljanje tapnite Pošlji, izberite izvorni račun, vnesite znesek ter v polju »Pošlji na« skenirajte ali prilepite prejemnika. Preglejte cilj in provizijo, nato potrdite plačilo. Običajni Bitcoin računi pošiljajo on-chain. Denarnica za porabo podpira tudi Lightning. Odprtje pozicije na bitcoin v Investiranju ne doda Bitcoina v denarnico.';

  @override
  String get salStubWallets =>
      'Kute ima denarnico za porabo za Bitcoin in Lightning. V Dodaj denarnico »Bitcoin denarnica« ustvari ločen on-chain račun z novo obnovitveno frazo iz 12 besed ali obnovi obstoječo frazo. Njena varnostna kopija je prikazana ločeno med obnovitvenimi frazami. Računi samo za ogled spremljajo Bitcoin brez shranjevanja ključev za podpisovanje. Vse obnovitvene besede ohranite zasebne in jih vnašajte samo na zaslonu za obnovo denarnice, nikoli v Sala.';

  @override
  String get salStubLimitOrder =>
      'Limitno naročilo določa najvišjo ceno, ki jo plačate pri nakupu, ali najnižjo ceno, ki jo sprejmete pri prodaji. Lahko se izvrši delno ali ostane neizvršeno, če trg te cene ne doseže.';

  @override
  String get salStubLeverage =>
      'Vzvod ustvari izpostavljenost, večjo od kritja, ki podpira pozicijo. Poveča dobičke in izgube. Do likvidacije lahko pride, ko kritje ne izpolnjuje več zahteve trga za vzdrževalno kritje.';

  @override
  String get salStubFunding =>
      'Trajne pogodbe nimajo zapadlosti. Plačila financiranja med pozicijami long in short pomagajo ohranjati ceno pogodbe blizu referenčne cene. Stopnja in to, kdo plača, se lahko spremenita.';

  @override
  String get salStubRecoveryPhrase =>
      'Obnovitvena fraza lahko obnovi dostop do denarnice. Kdor jo ima, lahko morda nadzoruje denarnico. Ohranite jo zasebno in je nikoli ne prilepite v Sala ali klepet s podporo.';

  @override
  String get salStubApy =>
      'APY opisuje letni donos, ki vključuje obrestovanje obresti. Prikazana stopnja se lahko spremeni in ne zagotavlja prihodnjih donosov.';

  @override
  String get salStubPredictionMarket =>
      'Na trgu napovedi se trguje s pogodbami, vezanimi na določen dogodek. Izid določajo objavljena pravila razrešitve trga. Cene odražajo trgovalno dejavnost in ne zagotavljajo izida.';

  @override
  String get salStubStocksPerps =>
      'Delnica predstavlja lastništvo v podjetju. Trajna pogodba je izvedeni finančni instrument brez zapadlosti in lahko vključuje financiranje in tveganje likvidacije. Trajna pogodba, vezana na delnico, ne daje lastništva delnic podjetja.';

  @override
  String get salStubOffline =>
      'Sal trenutno ne more pridobiti aktualnih javnih informacij. Poskusite znova čez kratek čas. Še vedno lahko zastavite splošno vprašanje o vrstah naročil, vzvodu ali trgih napovedi.';

  @override
  String get salStubLiveUnavailable => 'Informacije v živo niso na voljo.';

  @override
  String searchNoResultsFor(String query) {
    return 'Ni rezultatov za »$query«';
  }

  @override
  String get searchTypeToSearchMarkets => 'Tipkajte za iskanje trgov';

  @override
  String get searchMarketsHint => 'Iskanje trgov';

  @override
  String get searchYourWallet => 'Iskanje po denarnici';

  @override
  String get searchNoMatchingActivity => 'Ni ustrezne dejavnosti';

  @override
  String searchYourPosition(String outcome) {
    return 'Vaša pozicija · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$ticker: še $count načinov trgovanja',
      few: '$ticker: še $count načini trgovanja',
      two: '$ticker: še $count načina trgovanja',
      one: '$ticker: še $count način trgovanja',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Iskanje trgov …';

  @override
  String get searchFilterAll => 'Vse';

  @override
  String get searchSearching => 'Iskanje…';

  @override
  String get salViewMarket => 'Prikaži trg';

  @override
  String get salPredictionsMarket => 'Trg Napovedi';

  @override
  String get salMarket => 'Trg';

  @override
  String get salStockLinkedInvestingMarket =>
      'Trg Investiranja, vezan na delnice';

  @override
  String get salCryptoInvestingMarket => 'Kripto trg Investiranja';

  @override
  String get salSpotMarket => 'Promptni trg';

  @override
  String get salStockLinkedSpotMarket => 'Promptni trg, vezan na delnice';

  @override
  String get salInvestingMarket => 'Trg Investiranja';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Javna dejavnost';

  @override
  String get salMarkPrice => 'Referenčna cena';

  @override
  String get salResolutionRules => 'Pravila razrešitve';

  @override
  String get salStockLinkedDisclaimer =>
      'Produkt, vezan na delnice, ne lastništvo osnovnih delnic.';

  @override
  String salAsOf(String date) {
    return 'Stanje na dan $date';
  }

  @override
  String get salShowLess => 'Prikaži manj';

  @override
  String salShowMore(int count) {
    return 'Prikaži še $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transakcija: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Razkrito: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Tega vira ni bilo mogoče odpreti.';

  @override
  String get tnPredictionWon => 'Napoved dobljena';

  @override
  String get tnPredictionLost => 'Napoved izgubljena';

  @override
  String get tnPredictionSettled => 'Napoved poravnana';

  @override
  String get tnPredictionBought => 'Napoved kupljena';

  @override
  String get tnPredictionSold => 'Napoved prodana';

  @override
  String get tnTradeClosedProfit => 'Posel zaprt z dobičkom';

  @override
  String get tnTradeClosed => 'Posel zaprt';

  @override
  String get tnClosingFill => 'Zaključna izvršitev';

  @override
  String get tnSettlementPayout => 'Izplačilo poravnave';

  @override
  String get tnPositionCostBasis => 'Nabavna vrednost pozicije';

  @override
  String get tnReturnLessCost => 'Donos, zmanjšan za nabavno vrednost';

  @override
  String get tnProfitDetails => 'Podrobnosti dobička';

  @override
  String get tnFeesMayAffect =>
      'Dodatne provizije lahko vplivajo na čisti dobiček';

  @override
  String get tnResult => 'Izid';

  @override
  String get tnCheckClaimStatus => 'Stanje prevzema preverite v Pozicijah';

  @override
  String get tnNetProfit => 'Čisti dobiček';

  @override
  String get tnTradingPnl => 'Dobički poslov';

  @override
  String get tnAllTradingFees => 'Vse provizije za posle';

  @override
  String get tnFunding => 'Prejeto / plačano financiranje';

  @override
  String get tnIncludes => 'Vključuje';

  @override
  String get tnIncludesAllCloses => 'Odprtje, delna zaprtja in končno zaprtje';

  @override
  String get tnClosedPnlExchange => 'Zaprti dobički (borza)';

  @override
  String get tnFillFee => 'Provizija za izvršitev';

  @override
  String get tnFilledSize => 'Izvršena velikost';

  @override
  String get tnFillPrice => 'Cena izvršitve';

  @override
  String get tnAccounting => 'Obračun';

  @override
  String get tnSeeTradeHistory =>
      'Vse provizije in financiranje si oglejte v zgodovini poslov';

  @override
  String get tnClaimCredited => 'Prevzem pripisan';

  @override
  String get tnAverageFillPrice => 'Povprečna cena izvršitve';

  @override
  String get tnTransaction => 'Transakcija';

  @override
  String get tnFullPosition => 'Celotna pozicija';

  @override
  String get tnPrediction => 'Napoved';

  @override
  String txValueAtTx(String value, String change) {
    return 'Vrednost ob transakciji: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Žeton';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain dvig';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Neznano';

  @override
  String get openInvestPlacementFailed => 'Oddaja ni uspela';

  @override
  String get openInvestUpdatingPosition => 'Posodabljanje pozicije …';

  @override
  String get openInvestOpenPredictions => 'Odprte napovedi';

  @override
  String get openInvestPositionsUnavailable => 'Pozicije niso na voljo';

  @override
  String get openInvestNoOpenPredictions => 'Ni odprtih napovedi';

  @override
  String get openInvestNoOpenInvestments => 'Ni odprtih naložb';

  @override
  String openInvestHeld(String amount) {
    return 'V lasti $amount';
  }

  @override
  String get walletNotFound => 'Denarnice ni mogoče najti';

  @override
  String get settingsSupportInfo => 'Podatki za podporo';

  @override
  String get settingsAppVersion => 'Različica aplikacije';

  @override
  String get settingsAffiliateId => 'Številka uporabnika';

  @override
  String get settingsAffiliateIdNotRegistered => 'Še ni registrirano';

  @override
  String get feeVendorLightningRouting => 'Lightning usmerjanje';

  @override
  String liveSince(String time) {
    return 'od $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Dovoljenje za Bluetooth je zavrnjeno. Omogočite ga v Nastavitvah.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth ni na voljo. Vklopite Bluetooth in poskusite znova.';

  @override
  String get jadeScanFailed =>
      'Iskanje prek Bluetootha ni uspelo. Poskusite znova.';

  @override
  String get jadeDisconnected =>
      'Jade je prekinil povezavo. Znova se povežite in poskusite znova.';

  @override
  String get jadePinAuthFailed =>
      'Preverjanje PIN-a ni uspelo. Poskusite znova.';

  @override
  String get jadeNotConnected => 'Jade ni povezan ali preverjen';

  @override
  String get jadeCancelledOnDevice =>
      'Postopek je bil preklican na napravi Jade.';

  @override
  String get jadeBadParams =>
      'Napravi Jade so bili poslani neveljavni parametri. Poskusite znova.';

  @override
  String get jadeCommunicationError =>
      'Napaka pri komunikaciji z napravo Jade. Znova se povežite.';

  @override
  String get jadeLocked => 'Jade ni odklenjen. Vnesite PIN.';

  @override
  String get jadeWrongPin =>
      'Vnesen je napačen PIN. Opomba: po 3 neuspešnih poskusih se naprava ponastavi.';

  @override
  String get jadeNotAJade => 'Naprava ni Blockstream Jade. Preverite napravo.';

  @override
  String get jadeNotFound =>
      'Jade ni najden. Preverite:\n1. Ali je Jade vklopljen\n2. Ali je Bluetooth omogočen na napravi Jade in telefonu\n\nNamig: xpub lahko skenirate tudi v načinu QR.';

  @override
  String get jadePinServerUnreachable =>
      'Strežnik PIN ni dosegljiv. Preverite internet ali uporabite način QR.';

  @override
  String get jadePinServerEmpty =>
      'Strežnik PIN je vrnil prazen odgovor. Preverite internetno povezavo ali poskusite način QR.';

  @override
  String get jadePinServerBlockstream =>
      'Strežnik PIN Blockstream ni dosegljiv. Preverite internetno povezavo ali uporabite način QR.';

  @override
  String get betConfirmedAppearing =>
      'Potrjeno. Prikazuje se med vašimi napovedmi …';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Vaš polog je prispel. Cene so se od potrditve spremenile. Za oddajo znova odprite naročilo.';

  @override
  String get hlFundsTimeout =>
      'Sredstva niso prispela pravočasno. Poskusite znova.';

  @override
  String get betAutofireFundsTimeout =>
      'Vaša sredstva so varna na stanju Polymarket, vendar napovedi ni bilo mogoče oddati samodejno. Odprite Napovedi in tapnite, da jo oddate znova. To bi moralo biti takojšnje.';

  @override
  String get betAutofireBookUnavailable =>
      'Za oddajo napovedi Polymarket ni bil dosegljiv. Vaša sredstva so varna na stanju Polymarket. Poskusite znova.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Pologi v Investiranje začasno niso na voljo.';

  @override
  String get movePredictionsWalletNotReady =>
      'Denarnica za Napovedi še ni pripravljena.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Napovedi trenutno niso dosegljive. Nič ni bilo poslano. Preverite povezavo in poskusite znova.';

  @override
  String get moveDepositRouteUnavailable =>
      'Ta pot pologa začasno ni na voljo. Poskusite znova pozneje.';

  @override
  String get moveWalletNotReady =>
      'Denarnica še ni pripravljena. Poskusite znova čez trenutek.';

  @override
  String get moveSelectCurrency => 'Izberite valuto';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Odprite Napovedi in izberite Omogoči sredstva, da potrdite na Ledgerju.';

  @override
  String get moveEstimatedConversionCost => 'Ocenjeni strošek pretvorbe';

  @override
  String get moveNotQuoted => 'Brez ponudbe';

  @override
  String get moveCashAppMayCharge =>
      'Cash App lahko zaračuna dodatne provizije.';

  @override
  String get moveAvailableCaption => 'na voljo';

  @override
  String moveFeeAbout(String amount) {
    return 'Provizija približno $amount';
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
    return '$amount v $destination';
  }

  @override
  String get moveBankComingSoon => 'Bančna nakazila bodo kmalu na voljo.';

  @override
  String get moveShownBeforeSigning => 'Prikazano pred podpisom';

  @override
  String get movePurchaseFee => 'Provizija za nakup';

  @override
  String get moveAddFunds => 'Dodaj sredstva';

  @override
  String get moveHintAWallet => 'denarnica';

  @override
  String moveHintTwo(String first, String second) {
    return '$first ali $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Izberite, od kod prihaja denar: $list.';
  }

  @override
  String get moveBuyFrom => 'Kupi iz';

  @override
  String get moveMoveFrom => 'Premakni iz';

  @override
  String get moveMoveTo => 'Premakni v';

  @override
  String get moveSelectedBadge => 'IZBRANO';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Krog v živo';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset gor ali dol $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Cilj $price';
  }

  @override
  String get predictPastRounds => 'Prejšnji krogi';

  @override
  String get predictNoOpenMarketsCategory =>
      'V tej kategoriji trenutno ni odprtih trgov';

  @override
  String predictSharesCount(String count) {
    return 'Deleži: $count';
  }

  @override
  String predictStartsIn(String time) {
    return 'Začetek čez $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'V živo · Konec čez $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Konec čez $time';
  }

  @override
  String get predictYesChance => 'Verjetnost za Da';

  @override
  String predictOutcomeLeading(String outcome) {
    return 'Vodi $outcome';
  }

  @override
  String get betSlipBalanceUpdating => 'Posodabljanje stanja …';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Na voljo $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Napredna napoved';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Čaka pri vaši ceni, dokler se ne izvrši ali ga ne prekličete. Morda se ne izvrši nikoli.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Izvrši se takoj po trenutni tržni ceni in plača do $slippage % več, če se cena spremeni pred izvršitvijo.';
  }

  @override
  String get slipExpertSettings => 'Strokovne nastavitve';

  @override
  String get betSlipEstimatedShares => 'Ocenjeni deleži';

  @override
  String get betSlipFromPredictions => 'Iz Napovedi';

  @override
  String marketCardStartsIn(String time) {
    return 'Začetek čez $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Začetek $date';
  }

  @override
  String get marketCardSoon => 'kmalu';

  @override
  String get pmOrdersConnectLedger =>
      'Za nalaganje naročil povežite trgovanje v Napovedih za ta Ledger.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Vseh naročil ni bilo mogoče preklicati. Poskusite znova.';

  @override
  String get ordersCancelAll => 'Prekliči vse';

  @override
  String get betHistoryTitle => 'Zgodovina napovedi';

  @override
  String get betHistoryEmpty => 'Še ni napovedi';

  @override
  String get betHistoryEmptyBody =>
      'Tukaj se prikažejo vaše oddane, dobljene in izgubljene napovedi.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Ni zadetkov v $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Iskanje v $title';
  }

  @override
  String get clearRulesTitle => 'Pravila trga';

  @override
  String get clearRulesUnavailable =>
      'Celotnih pravil razrešitve trenutno ni bilo mogoče naložiti. To pozicijo lahko vseeno počistite.';

  @override
  String get marketResolved => 'Trg razrešen';

  @override
  String get slipDependsOnPosition => 'Odvisno od vaše odprte pozicije';

  @override
  String get slipEnterLimitPrice => 'Vnesite limitno ceno.';

  @override
  String get slipEnterStartEndPrices => 'Vnesite začetno in končno ceno.';

  @override
  String get slipScaleMinOrders =>
      'Lestvično naročilo potrebuje vsaj 2 naročili.';

  @override
  String get slipTwapDurationRange =>
      'Trajanje mora biti med 5 minutami in 7 dnevi.';

  @override
  String get slipEnterTriggerPrice => 'Vnesite sprožilno ceno.';

  @override
  String get slipTpAboveEntry => 'Take-profit mora biti nad vstopno ceno.';

  @override
  String get slipTpBelowEntry => 'Take-profit mora biti pod vstopno ceno.';

  @override
  String get slipSlBelowEntry => 'Stop-loss mora biti pod vstopno ceno.';

  @override
  String get slipSlAboveEntry => 'Stop-loss mora biti nad vstopno ceno.';

  @override
  String get slipTrailingBelow100 => 'Vnesite drsno razdaljo pod 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Vnesite drsno razdaljo.';

  @override
  String get slipEnterActivationPrice => 'Vnesite aktivacijsko ceno.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Imate $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Nimate $coin za prodajo.';
  }

  @override
  String get slipWaitingForPrice => 'Čakanje na ceno …';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Napredno';
  }

  @override
  String get slipMarketOrder => 'Tržno naročilo';

  @override
  String get slipLimitOrder => 'Limitno naročilo';

  @override
  String get slipReduceOnly => 'Samo zmanjšanje';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Samo maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Najv. zdrs cene $percent %';
  }

  @override
  String get slipScaleOrder => 'Lestvično naročilo';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'Naročilo TWAP';

  @override
  String get slipScale => 'Lestvično';

  @override
  String get slipProtectPosition => 'Zaščitite to pozicijo';

  @override
  String get slipAttachTrailing => 'Dodaj drseči stop';

  @override
  String get slipTrailingExplainLong =>
      'Sledi najvišji ceni in proda pozicijo, ko cena pade za vašo razdaljo. Postavi se takoj, ko se naročilo izvrši.';

  @override
  String get slipTrailingExplainShort =>
      'Sledi najnižji ceni in pozicijo odkupi nazaj, ko cena zraste za vašo razdaljo. Postavi se takoj, ko se naročilo izvrši.';

  @override
  String get slipPercent => 'Odstotek';

  @override
  String get slipDistancePercent => 'Razdalja (%)';

  @override
  String get slipDistance => 'Razdalja';

  @override
  String get slipActivationPrice => 'Aktivacijska cena';

  @override
  String get slipStartFollowingAtPrice => 'Začni slediti pri ceni';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Naročilo je bilo izvršeno, drseči stop pa ni bil postavljen: $reason';
  }

  @override
  String get slipCross => 'Skupno';

  @override
  String get slipIsolated => 'Ločeno';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Najv. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Samo ločeno kritje. Ta trg ne podpira skupnega kritja.';

  @override
  String slipHeld(String amount) {
    return 'V lasti: $amount';
  }

  @override
  String get slipTotalMargin => 'Skupno kritje';

  @override
  String get slipStartPrice => 'Začetna cena';

  @override
  String get slipEndPrice => 'Končna cena';

  @override
  String get slipNumberOfOrders => 'Število naročil';

  @override
  String get slipTwapMinutes => 'Trajanje (minute, najmanj 5)';

  @override
  String get slipRandomizeTiming => 'Naključni čas delnih naročil';

  @override
  String get slipTriggerPrice => 'Sprožilna cena';

  @override
  String get slipPostOnlyOption => 'Samo maker (ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Samo zmanjšanje (nikoli ne odpre nove pozicije)';

  @override
  String get slipTimeInForce => 'Veljavnost naročila';

  @override
  String get slipAttachTpSl => 'Dodaj take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Cena take-profit';

  @override
  String get slipStopLossPrice => 'Cena stop-loss';

  @override
  String get slipVerbBuys => 'kupi';

  @override
  String get slipVerbSells => 'proda';

  @override
  String get slipVerbGoesLong => 'odpre long na';

  @override
  String get slipVerbGoesShort => 'odpre short na';

  @override
  String get slipMarginCross => 'skupnem';

  @override
  String get slipMarginIsolated => 'ločenem';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' z vzvodom ${leverage}x na $mode kritju';
  }

  @override
  String get slipReduceSentence =>
      ' Pozicijo lahko samo zmanjša, nikoli je ne odpre.';

  @override
  String get slipTpSlSentence =>
      ' Dodana sta take-profit in stop-loss, ki zapreta pozicijo, ko je dosežena njuna cena.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb del $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Izvrši se takoj po najboljši razpoložljivi ceni, največ $slippage % od trenutne cene. Naročilo $action.$extra';
  }

  @override
  String get slipTifIoc => ' Kar se ne izvrši takoj, se prekliče.';

  @override
  String get slipTifAlo =>
      ' Vedno samo čaka v knjigi naročil (samo maker), zato plača provizijo za makerja.';

  @override
  String get slipTifGtc =>
      ' Čaka v knjigi naročil, dokler se ne izvrši ali prekliče.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Čaka pri $price in se izvrši samo po tej ceni ali boljši. Naročilo $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Postavi limitna naročila ($count), razporejena med $start in $end. Vsako $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Naročilo razdeli na majhna tržna naročila v $minutes min, da sledi povprečni ceni. Naročilo $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Počaka, da se $coin trguje po $trigger, nato pošlje tržno naročilo, ki $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Počaka, da se $coin trguje po $trigger, nato postavi limitno naročilo po $limit, ki $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Realizira dobiček: ko $coin doseže $trigger, tržno naročilo $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Realizira dobiček: ko $coin doseže $trigger, limitno naročilo po $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Vrednost pozicije';

  @override
  String get slipEstLiquidation => 'Ocenj. likvidacija';

  @override
  String get slipNotional => 'Nominalna vrednost';

  @override
  String get slipEstEntry => 'Ocenj. vstop';

  @override
  String get slipRange => 'Razpon';

  @override
  String slipLegsCount(int count) {
    return 'Naročila: $count';
  }

  @override
  String get slipOver => 'V času';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Sprožilec';

  @override
  String get slipLiqNoteCross =>
      'Ocenjeno iz kapitala vašega računa, vašega vzvoda in vzdrževalnega kritja Hyperliquid (polovica začetnega kritja pri največjem vzvodu). Nanjo vplivajo druge pozicije, provizije in financiranje. Končno vrednost po izvršitvi določi platforma.';

  @override
  String get slipLiqNoteIsolated =>
      'Ocenjeno iz vašega kritja, vašega vzvoda in vzdrževalnega kritja Hyperliquid (polovica začetnega kritja pri največjem vzvodu). Nanjo vplivajo provizije, financiranje in razredi velikih pozicij. Končno vrednost po izvršitvi določi platforma.';

  @override
  String slipWideSpread(String percent) {
    return 'Širok razpon: $percent %. Tržna naročila se lahko tukaj izvršijo opazno stran od srednje cene.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return '$side $coin z limitom';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Oddaj lestvična naročila $side ($count)';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Začni TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Oddaj stop naročilo';

  @override
  String get slipCtaTakeProfit => 'Oddaj take-profit';

  @override
  String get closeMarketUnavailable =>
      'Trg ni na voljo. Poskusite znova pozneje.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Podrobnosti naročila za ta trg niso na voljo.';

  @override
  String closeTitle(String coin) {
    return 'Zapri $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Zapri $percent % zdaj';
  }

  @override
  String get closeMarketCta => 'Tržno zaprtje';

  @override
  String get closeLimitCta => 'Limitno zaprtje';

  @override
  String get closeStopMarketCta => 'Zaprtje s stop market';

  @override
  String get closeStopLimitCta => 'Zaprtje s stop limit';

  @override
  String get closeTakeMarketCta => 'Zaprtje s take market';

  @override
  String get closeTakeLimitCta => 'Zaprtje s take limit';

  @override
  String get closeTwapCta => 'Zaprtje s TWAP';

  @override
  String get closeTwapMinutes => 'Trajanje (minute, 5–10080)';

  @override
  String get trailingClose => 'Zapri';

  @override
  String get trailingFollowsLowBuys =>
      'Sledi najnižji ceni in kupi, ko cena zraste za vašo drsno razdaljo.';

  @override
  String get trailingFollowsHighSells =>
      'Sledi najvišji ceni in proda, ko cena pade za vašo drsno razdaljo.';

  @override
  String get trailingDistance => 'Drsna razdalja';

  @override
  String get trailingDistanceUsd => 'Razdalja (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivacijska cena (USD)';

  @override
  String get trailingPlace => 'Postavi drseči stop';

  @override
  String get hlOrdersEmpty =>
      'Ni čakajočih naročil.\nTukaj se prikažejo naročila, ki se ne izvršijo takoj.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Samo zmanjšanje';

  @override
  String get hlOrdersTrailingStopMarket => 'Drseči stop market';

  @override
  String get hlNoHistoryYet => 'Še ni zgodovine';

  @override
  String get hlClosePosition => 'Zapri pozicijo';

  @override
  String get hlLongsPayShorts => 'Long plača short';

  @override
  String get hlShortsPayLongs => 'Short plača long';

  @override
  String get hlChartEntry => 'Vstop';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Vaš vstop $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidacija $price';
  }

  @override
  String get hlPositionYouPutIn => 'Vaš vložek';

  @override
  String hlPositionLeverage(String leverage) {
    return 'Vzvod ${leverage}x';
  }

  @override
  String get hlPositionNoLeverage => 'Brez vzvoda';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Zdaj vredno $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Dobiček $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Izguba $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Drseči';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Nakupni limit';

  @override
  String get hlSellLimit => 'Prodajni limit';

  @override
  String get hlOrderBookUnavailable => 'Knjiga naročil ni na voljo';

  @override
  String get hlOrderBook => 'Knjiga naročil';

  @override
  String get hlEmptyBook => 'Prazna knjiga';

  @override
  String get hlSpread => 'Razpon';

  @override
  String get hlRecentTrades => 'Nedavni posli';

  @override
  String get hlWaitingNextTrade => 'Čakanje na naslednji posel';

  @override
  String get hlMark => 'Referenčna';

  @override
  String get hlOpenInterest => 'Odprte pozicije';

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
  String get hlChartYouTraded => 'Tukaj ste trgovali';

  @override
  String get hlChartYouBought => 'Tukaj ste kupili';

  @override
  String get hlChartYouSold => 'Tukaj ste prodali';

  @override
  String hlChartOpenedLong(String size) {
    return 'Odprt long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Odprt short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Dodano k long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Dodano k short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Zmanjšan long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Zmanjšan short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Zaprt long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Zaprt short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Obrnjeno v long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Obrnjeno v short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvidirano $size';
  }

  @override
  String get hlChartYouWentLong => 'Tukaj ste šli long';

  @override
  String get hlChartYouWentShort => 'Tukaj ste šli short';

  @override
  String get hlChartYouClosedHere => 'Tukaj ste zaprli';

  @override
  String get hlWithdrawalsUnavailable =>
      'Dvigi začasno niso na voljo. Poskusite znova pozneje.';

  @override
  String get hlNoMarketsNow => 'Trenutno ni trgov za prikaz';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin po $price';
  }

  @override
  String get ledgerSummaryOrder => 'Naročilo';

  @override
  String get ledgerSummaryReduceOnly => 'Samo zmanjšanje';

  @override
  String get ledgerSummaryTrailingDistance => 'Drsna razdalja';

  @override
  String get ledgerSummaryActivation => 'Aktivacija';

  @override
  String get ledgerSummaryImmediately => 'Takoj';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Omrežna provizija za aktivacijo (največ)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Omogoči dvig sredstev';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Dvig v Bitcoin denarnico na Ledgerju';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Drseči stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minutni trgi';

  @override
  String get builderSetAmount => 'Nastavi znesek';

  @override
  String get builderOrderNotPlaced => 'Naročila ni bilo mogoče oddati.';

  @override
  String get builderBetNotPlaced => 'Napovedi ni bilo mogoče oddati.';

  @override
  String get builderMarketGone => 'Ta trg ni več na voljo.';

  @override
  String get builderStepBuild => 'Sestavi portfelj';

  @override
  String get builderStepAmounts => 'Nastavi zneske';

  @override
  String get builderStepReview => 'Preglej in oddaj';

  @override
  String get builderClearSearch => 'Počisti iskanje';

  @override
  String get builderSearchCoinsStocks => 'Iskanje kriptovalut in delnic';

  @override
  String get builderNoMarketsNow => 'Trenutno ni trgov.';

  @override
  String get builderNoMarketsFound => 'Ni najdenih trgov.';

  @override
  String get builderMarketsLoadFailed =>
      'Trgov ni bilo mogoče naložiti. Poskusite znova pozneje.';

  @override
  String get builderSelectMarkets => 'Izberite trge';

  @override
  String builderContinueSelected(int count) {
    return 'Nadaljuj · izbrano: $count';
  }

  @override
  String get builderChooseMarkets => 'Izberite trge za sestavo portfelja.';

  @override
  String get builderReviewPortfolio => 'Preglej portfelj';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Uredi znesek, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Kupi $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Odstrani trg';

  @override
  String builderFailedCount(int count) {
    return 'Neuspešno: $count. Podrobnosti so zgoraj.';
  }

  @override
  String get builderAllPlaced => 'Vse je bilo oddano.';

  @override
  String builderAddToContinue(String amount) {
    return 'Za nadaljevanje dodajte $amount.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Oddajanje $done od $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done od $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Polog v $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oddaj $count napovedi',
      few: 'Oddaj $count napovedi',
      two: 'Oddaj $count napovedi',
      one: 'Oddaj $count napoved',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oddaj $count naročil',
      few: 'Oddaj $count naročila',
      two: 'Oddaj $count naročili',
      one: 'Oddaj $count naročilo',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount na voljo v $pool';
  }

  @override
  String get importEnterXpub => 'Vnesite xPub';

  @override
  String get importInvalidXpub =>
      'Neveljavna oblika razširjenega javnega ključa';

  @override
  String importAlreadyImported(String name) {
    return 'Ta denarnica je že uvožena kot \"$name\"';
  }

  @override
  String get importEnterAddress => 'Vnesite Bitcoin naslov';

  @override
  String get importInvalidAddress => 'Neveljavna oblika Bitcoin naslova';

  @override
  String get pdfNotTaxShort =>
      'Ni davčni dokument. Samo za osebno orientacijo.';

  @override
  String pdfPage(String number) {
    return 'Stran $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Stran $number od $count';
  }

  @override
  String get pdfTotalReceived => 'Skupaj prejeto';

  @override
  String get pdfTotalSent => 'Skupaj poslano';

  @override
  String get pdfNetFlow => 'Neto tok';

  @override
  String get pdfOpeningBalance => 'Začetno stanje';

  @override
  String pdfBefore(String date) {
    return 'Pred $date';
  }

  @override
  String get pdfStartOfHistory => 'Začetek zgodovine';

  @override
  String get pdfClosingBalance => 'Končno stanje';

  @override
  String get pdfOpeningPlusNet => 'Začetno stanje plus neto tok';

  @override
  String get pdfFeesPaid => 'Plačane provizije';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount provizij platform';
  }

  @override
  String get pdfInvestingRealizedPnl =>
      'Realiziran dobiček/izguba Investiranja';

  @override
  String get pdfPredictionsNet => 'Neto Napovedi';

  @override
  String get pdfSellsClaimsMinusBets => 'Prodaje in prevzemi minus napovedi';

  @override
  String get pdfPredictionsClaimed => 'Prevzete napovedi';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount v napovedih';
  }

  @override
  String get pdfLargestTransaction => 'Največja transakcija';

  @override
  String get pdfSummary => 'Povzetek';

  @override
  String get pdfSummaryDesc =>
      'Skupni zneski obdobja, stanja, provizije in realizirani rezultati';

  @override
  String get pdfYearlyBreakdown => 'Letni pregled';

  @override
  String get pdfYearlyDesc => 'Letni in četrtletni zneski po kategorijah';

  @override
  String get pdfPortfolioOverview => 'Pregled portfelja';

  @override
  String get pdfPortfolioDesc =>
      'Razporeditev po denarnicah in vrstah transakcij';

  @override
  String get pdfActivityAnalysis => 'Analiza dejavnosti';

  @override
  String get pdfActivityDesc => 'Vzorci obsega in ključni kazalniki';

  @override
  String get pdfActivityLedger => 'Dnevnik dejavnosti';

  @override
  String get pdfLedgerDesc => 'Tabele vseh vnosov v obdobju po platformah';

  @override
  String get pdfActivityReport => 'Poročilo o dejavnosti';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from do $to';
  }

  @override
  String get pdfGenerated => 'Ustvarjeno';

  @override
  String get pdfWallets => 'Denarnice';

  @override
  String get pdfTransactions => 'Transakcije';

  @override
  String get pdfDays => 'Dnevi';

  @override
  String get pdfBtcPrice => 'Cena BTC';

  @override
  String get pdfExecutiveSummary => 'Povzetek za vodstvo';

  @override
  String get pdfContents => 'Vsebina';

  @override
  String pdfCoversOne(String venue) {
    return 'Vključuje $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Vključuje $list in $last.';
  }

  @override
  String get pdfYear => 'Leto';

  @override
  String get pdfReceived => 'Prejeto';

  @override
  String get pdfReceivedUsd => 'Prejeto (USD)';

  @override
  String get pdfSent => 'Poslano';

  @override
  String get pdfSentUsd => 'Poslano (USD)';

  @override
  String get pdfTxs => 'Trans.';

  @override
  String get pdfCategory => 'Kategorija';

  @override
  String get pdfValueUsd => 'Vrednost (USD)';

  @override
  String get pdfShare => 'Delež';

  @override
  String get pdfAnnualSummary => 'Letni povzetek';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Četrtletni pregled ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Pregled po kategorijah';

  @override
  String get pdfNotTaxTitle => 'Ni davčni dokument';

  @override
  String get pdfTaxAdvice =>
      'Za napotke o obveznostih poročanja v vaši jurisdikciji se posvetujte z usposobljenim davčnim strokovnjakom. Prikazane vrednosti transakcij morda ne odražajo natančne fiat vrednosti ob vsaki transakciji.';

  @override
  String get pdfNoActivity => 'Ni dejavnosti';

  @override
  String get pdfNet => 'Neto';

  @override
  String get pdfWallet => 'Denarnica';

  @override
  String pdfAsOf(String date) {
    return 'Na dan $date';
  }

  @override
  String get pdfWalletAllocation => 'Razporeditev po denarnicah';

  @override
  String get pdfTransactionTypes => 'Vrste transakcij';

  @override
  String get pdfWalletBreakdown => 'Pregled po denarnicah';

  @override
  String get pdfType => 'Vrsta';

  @override
  String get pdfBalance => 'Stanje';

  @override
  String get pdfAllocation => 'Razporeditev';

  @override
  String get pdfWalletTracked => 'Spremljana';

  @override
  String get pdfWalletHardware => 'Strojna';

  @override
  String get pdfWalletWatchOnly => 'Samo ogled';

  @override
  String get pdfWalletStandard => 'Standardna';

  @override
  String get pdfKeyMetrics => 'Ključni kazalniki';

  @override
  String get pdfMostActiveWallet => 'Najbolj dejavna denarnica';

  @override
  String get pdfMostActiveMonth => 'Najbolj dejaven mesec';

  @override
  String get pdfLargestReceive => 'Največji prejem';

  @override
  String get pdfLargestSend => 'Največje pošiljanje';

  @override
  String get pdfMedianTx => 'Mediana transakcije';

  @override
  String get pdfActiveMonths => 'Dejavni meseci';

  @override
  String get pdfActivityByDay => 'Dejavnost po dnevih';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from do $to. Zamenjave in bančna naročila prikazujejo obe sredstvi. Njihovi poravnalni prenosi so prikazani ločeno.';
  }

  @override
  String get pdfLedgerContinued => 'Dnevnik dejavnosti (nadaljevanje)';

  @override
  String get pdfDate => 'Datum';

  @override
  String get pdfMarket => 'Trg';

  @override
  String get pdfDetails => 'Podrobnosti';

  @override
  String get pdfAmountUsd => 'Znesek (USD)';

  @override
  String get pdfAmount => 'Znesek';

  @override
  String get pdfRealizedPnl => 'Realiziran dobiček/izguba';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Provizija';

  @override
  String get pdfStatus => 'Stanje';

  @override
  String get pdfNoBalanceData => 'Ni podatkov o stanju';

  @override
  String get pdfWeekdaysShort => 'Pon,Tor,Sre,Čet,Pet,Sob,Ned';

  @override
  String get pdfVenueInvesting => 'Investiranje (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Napovedi (Polymarket)';

  @override
  String get pdfOther => 'Drugo';

  @override
  String pdfRowSent(String rail) {
    return '$rail poslano';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail prejeto';
  }

  @override
  String pdfRowPurchase(String provider) {
    return 'Nakup $provider';
  }

  @override
  String pdfRowSwap(String provider) {
    return 'Zamenjava $provider';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Neprevzet polog';

  @override
  String get pdfRowBankPurchase => 'Bančni nakup';

  @override
  String get pdfRowBankWithdrawal => 'Bančni dvig';

  @override
  String get pdfRowBitcoinDeposit => 'Polog Bitcoina';

  @override
  String get pdfRowPredictionsReceived => 'Prejeto v Napovedih';

  @override
  String get pdfRowPredictionsDeposit => 'Polog v Napovedi';

  @override
  String get pdfRowPredictionsWithdrawal => 'Dvig iz Napovedi';

  @override
  String get pdfRowPredictionsBuy => 'Nakup v Napovedih';

  @override
  String get pdfRowPredictionsSell => 'Prodaja v Napovedih';

  @override
  String get pdfRowPredictionsClaim => 'Prevzem v Napovedih';

  @override
  String get pdfCatExchange => 'Menjava';

  @override
  String get pdfStatusConfirmed => 'Potrjeno';

  @override
  String get pdfStatusPending => 'V čakanju';

  @override
  String get pdfStatusUnclaimed => 'Neprevzeto';

  @override
  String get pdfStatusCompleted => 'Zaključeno';

  @override
  String get pdfStatusFilled => 'Izvršeno';

  @override
  String get pdfStatusFailed => 'Ni uspelo';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izvršitev',
      few: '$count izvršitve',
      two: '$count izvršitvi',
      one: '$count izvršitev',
    );
    return '$_temp0, provizije $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vnosov',
      few: '$count vnosi',
      two: '$count vnosa',
      one: '$count vnos',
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
      other: '$count transakcij',
      few: '$count transakcije',
      two: '$count transakciji',
      one: '$count transakcija',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, neto $net';
  }

  @override
  String get pdfDisclaimer =>
      'To poročilo je zgolj za osebno orientacijo. Ni davčni dokument in je lahko nepopolno ali netočno.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'Poročilo o dejavnosti kute. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks.';

  @override
  String get hlBookPrice => 'Cena';

  @override
  String get hlBookSize => 'Velikost';

  @override
  String get hl24hHigh => 'Najvišja 24 h';

  @override
  String get hl24hLow => 'Najnižja 24 h';

  @override
  String get hl24hVolume => 'Obseg 24 h';

  @override
  String hlFundingIn(int minutes) {
    return 'čez $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual letno)';
  }

  @override
  String get chartIndFundingNote => 'Plačila med long in short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual letno) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Skupaj $value';
  }

  @override
  String get chartFundingEmpty => 'Za te datume ni financiranja';

  @override
  String get chartFundingError => 'Financiranja ni bilo mogoče naložiti';

  @override
  String get hlWideSpreadAck =>
      'Razumem, da ima ta trg trenutno zelo širok razpon.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size v $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Še ni pozicij';

  @override
  String get pdfFooterTagline =>
      'kute. Bitcoin denarnica v lastnem skrbništvu.';

  @override
  String get psbtShareText => 'Podpišite to transakcijo';

  @override
  String get usdSendAddressUnsupported =>
      'Na ta naslov dolarjev ni mogoče poslati.';

  @override
  String get usdSendConvertedFromDollars => 'Pretvorjeno iz vaših dolarjev';

  @override
  String get polyPillTrending => 'Priljubljeno';

  @override
  String get polyPillBreaking => 'Najnovejše';

  @override
  String get polyPillNew => 'Novo';

  @override
  String get polyPillLive => 'V živo';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Šport';

  @override
  String get polyPillCrypto => 'Kripto';

  @override
  String get polyPillEconomy => 'Gospodarstvo';

  @override
  String get polyPillWorld => 'Svet';

  @override
  String get polyPillMore => 'Več';

  @override
  String get polySubAll => 'Vse';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 ura';

  @override
  String get polySub4h => '4 ure';

  @override
  String get polySubDaily => 'Dnevno';

  @override
  String get polySubWeekly => 'Tedensko';

  @override
  String get polySubMonthly => 'Mesečno';

  @override
  String get polySubYearly => 'Letno';

  @override
  String get polySubPreMarket => 'Pred trgom';

  @override
  String get polySubFutures => 'Terminske pogodbe';

  @override
  String get polySubFinance => 'Finance';

  @override
  String get polyPillEsports => 'E-šport';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Tehnologija';

  @override
  String get polyPillCulture => 'Kultura';

  @override
  String get polyPillWeather => 'Vreme';

  @override
  String get polyPillMentions => 'Omembe';

  @override
  String get polyPillElections => 'Volitve';

  @override
  String get polyPillArt => 'Umetnost';

  @override
  String get polySubTargets => 'Ciljne cene';

  @override
  String get polySubInstitutions => 'Institucije';

  @override
  String get polySubIndustry => 'Industrija';

  @override
  String get polySubProtocolMetrics => 'Metrike protokolov';

  @override
  String get polySubStocks => 'Delnice';

  @override
  String get polySubEarnings => 'Poslovni rezultati';

  @override
  String get polySubIndices => 'Indeksi';

  @override
  String get polySubCommodities => 'Surovine';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Zasebna podjetja';

  @override
  String get polySubAcquisitions => 'Prevzemi podjetij';

  @override
  String get polySubIpos => 'IPO-ji';

  @override
  String get polySubFedRates => 'Obrestne mere Fed';

  @override
  String get polySubPredictionMarkets => 'Trgi napovedi';

  @override
  String get polySubTreasuries => 'Državne obveznice';

  @override
  String get polySubKpis => 'KPI-ji';

  @override
  String get polySubTemperature => 'Temperatura';

  @override
  String get polySubPrecipitation => 'Padavine';

  @override
  String get polySubDrought => 'Suša';

  @override
  String get polySubGlobal => 'Globalno';

  @override
  String get polySubTornadoes => 'Tornadi';

  @override
  String get polySubHurricanes => 'Orkani';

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
  String get polySportFootball => 'Ameriški nogomet';

  @override
  String get polySportHockey => 'Hokej';

  @override
  String get polySportRugby => 'Ragbi';

  @override
  String get polySportTableTennis => 'Namizni tenis';

  @override
  String get polySportDarts => 'Pikado';

  @override
  String get polySportVolleyball => 'Odbojka';

  @override
  String get polySportHandball => 'Rokomet';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Borilni športi';

  @override
  String get polySportMotorsports => 'Motošport';

  @override
  String get polySportCycling => 'Kolesarstvo';

  @override
  String get polySportChess => 'Šah';

  @override
  String get polyDayTomorrow => 'Jutri';

  @override
  String get polyMoreTitle => 'Vse kategorije';

  @override
  String get polyStatsTitle => 'Statistika';

  @override
  String get polyStatEnds => 'Konec';

  @override
  String get polyStatEnded => 'Končano';

  @override
  String get polyRulesAndResolution => 'Pravila in razrešitev';

  @override
  String polyCardMoveToday(String move) {
    return '$move danes';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count več';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Trgi: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount obseg';
  }

  @override
  String get polyCountSoFar => 'Dosedanje štetje';

  @override
  String get polyCountNow => 'Zdaj';

  @override
  String get polyMapRepublican => 'Republikanci';

  @override
  String get polyMapDemocratic => 'Demokrati';

  @override
  String get polyMapIndependent => 'Neodvisni';

  @override
  String get polyMapNotRepublican => 'Ne republikanci';

  @override
  String get polyMapNotDemocratic => 'Ne demokrati';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikanci vodijo v $count od $total zveznih držav';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokrati vodijo v $count od $total zveznih držav';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '»Da« vodi v $count od $total zveznih držav';
  }

  @override
  String get polyMapNoMarket => 'Ni odprtega trga';

  @override
  String get polyMapChanceOfYes => 'Možnost za »Da«';

  @override
  String get polyMapTapToBuild =>
      'Tapnite zvezne države in sestavite svoj zemljevid';

  @override
  String get polyMapMostLikely => 'Najverjetnejši zemljevid';

  @override
  String get polyMapYourMap => 'Vaš zemljevid';

  @override
  String get polyMapNoSuchMap => 'Za ta zemljevid ni trga';

  @override
  String get polyMapBackToMostLikely => 'Nazaj na najverjetnejši zemljevid';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side na vašem zemljevidu';
  }

  @override
  String get polyPillWatchlist => 'Spremljam';

  @override
  String get polyWatchlistAdd => 'Dodaj na seznam spremljanja';

  @override
  String get polyWatchlistRemove => 'Odstrani s seznama spremljanja';

  @override
  String get hlWatchlistCreate => 'Ustvari seznam spremljanja';

  @override
  String get hlWatchlistCreateHint =>
      'Izberite trge, ki jih spremljate. Investiranje se bo odpiralo z njimi.';

  @override
  String get livestreamInMiniPlayer => 'Predvajanje v mini predvajalniku';

  @override
  String polyLivePossession(String team) {
    return '$team ima žogo';
  }

  @override
  String get polyMomentumTitle => 'Zagon';

  @override
  String polyPressureLabel(String team) {
    return 'Pritisk: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Razbrano samo iz tržnih cen: verjetnost zmage je v $minutes min zrasla za $points točk brez spremembe rezultata.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Razbrano samo iz tržnih cen: verjetnost zmage je v $minutes min zrasla za $points točk brez spremembe rezultata, raste pa tudi cena za Več.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Prejšnje mape $score';
  }

  @override
  String get polyGameMoneyline => 'Zmagovalec';

  @override
  String get polyGameSpread => 'Hendikep';

  @override
  String get polyGameTotal => 'Skupaj';

  @override
  String get polyMoreMarkets => 'Več trgov';

  @override
  String get polyGroupHalves => 'Polčasi';

  @override
  String get polyGroupQuarters => 'Četrtine';

  @override
  String get polySubStreams => 'Prenosi';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Med tekmo naročila čakajo $seconds s, preden pridejo v knjigo naročil.';
  }

  @override
  String get polyMarkerGoal => 'Gol';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Rezultat';

  @override
  String get polyMarkerCorrection => 'Rezultat popravljen';

  @override
  String get polyMarkerFinal => 'Končni';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Končni · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Danes $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Jutri $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Konec danes ob $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Konec jutri ob $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Začetek čez $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Polčas';

  @override
  String get polyMarkerSecondHalf => '2. polčas';

  @override
  String get polyMarkerFullTime => 'Konec tekme';

  @override
  String polyMarkerSet(String number) {
    return 'Niz $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Mapa $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Mapa $number dobljena';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Mapa $number za $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (približen čas)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini predvajalnik';

  @override
  String livestreamOnHost(String host) {
    return 'V živo na $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Predvaja se: $title';
  }

  @override
  String get hlPillTrending => 'Priljubljeno';

  @override
  String get hlKindAll => 'Vse';

  @override
  String get comboCombineTitle => 'Združi v eno napoved';

  @override
  String get comboCombineSubtitle =>
      'En znesek. Vse izbire morajo zmagati, za večje izplačilo.';

  @override
  String get comboStake => 'Znesek';

  @override
  String get comboGettingPrice => 'Pridobivanje cene';

  @override
  String get comboPaysIfAllWin => 'Izplača, če zmagajo vse izbire';

  @override
  String get comboMultiplier => 'Množitelj';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cena velja $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Osveževanje cene';

  @override
  String get comboGetNewPrice => 'Pridobi novo ceno';

  @override
  String get comboNoPrice =>
      'Za to kombinacijo trenutno ni cene. Poskusite z drugim zneskom ali drugimi izbirami.';

  @override
  String get comboPriceFailed =>
      'Cene ni bilo mogoče pridobiti. Poskusite znova.';

  @override
  String get comboTooManyPrices =>
      'Zahtevali ste preveč cen. Počakajte minuto in poskusite znova.';

  @override
  String get comboPlace => 'Oddaj kombinacijo';

  @override
  String get comboPlaced => 'Kombinacija oddana';

  @override
  String comboPlacedBody(String amount) {
    return 'Izplača $amount, če zmagajo vse izbire.';
  }

  @override
  String get comboSettling =>
      'Vaša kombinacija se poravnava. Še naprej bomo preverjali.';

  @override
  String get comboDeclined =>
      'Cena je bila umaknjena, preden se je kombinacija izvršila. Nič ni bilo porabljeno.';

  @override
  String get comboPriceChanged =>
      'Cena se je spremenila. Preverite novo ceno in znova potrdite.';

  @override
  String get comboStillSettling =>
      'Prejšnja kombinacija se še poravnava. Poskusite znova čez trenutek.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombinacija · izbire: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Potrdite kombinacijo · izbire: $count';
  }

  @override
  String get stepUpReasonComboClose => 'Potrdite zaprtje kombinacije';

  @override
  String get combosTitle => 'Kombinacije';

  @override
  String get comboPotentialPayout => 'Možno izplačilo';

  @override
  String get comboEstimatedValue => 'Ocenj. vrednost';

  @override
  String get comboEstimateNote =>
      'Ocena iz cen izbir. Točna cena se prikaže ob zaprtju.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Razrešene izbire: $settled od $total';
  }

  @override
  String get comboLegWon => 'Dobljeno';

  @override
  String get comboLegLost => 'Izgubljeno';

  @override
  String get comboLegOpen => 'Odprto';

  @override
  String get comboLegVoid => 'Razveljavljeno';

  @override
  String get comboLegs => 'Izbire';

  @override
  String get comboChartEstimate => 'Ocenjena vrednost skozi čas';

  @override
  String get comboChartUnavailable => 'Za to kombinacijo še ni grafa';

  @override
  String get comboClose => 'Zapri kombinacijo';

  @override
  String comboCloseFor(String amount) {
    return 'Prejmete $amount';
  }

  @override
  String get comboCloseExact => 'Točen znesek po provizijah';

  @override
  String comboClosed(String amount) {
    return 'Kombinacija zaprta za $amount';
  }

  @override
  String get comboNoBuyers =>
      'Te kombinacije trenutno nihče ne kupuje. Poskusite znova pozneje.';

  @override
  String comboClaim(String amount) {
    return 'Prevzemi $amount';
  }

  @override
  String get comboLost => 'Ta kombinacija je izgubila';

  @override
  String get hlOrdersEndedTitle => 'Končal Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Preklicano: ni bilo dovolj kritja, da bi ostalo odprto.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Preklicano: lahko je samo zmanjšalo pozicijo, ki je ni več.';

  @override
  String get hlOrderEndedSibling =>
      'Preklicano: povezani take-profit ali stop-loss je bil izvršen.';

  @override
  String get hlOrderEndedOiCap =>
      'Preklicano: ta trg je dosegel omejitev odprtih pozicij.';

  @override
  String get hlOrderEndedDelisted => 'Preklicano: ta trg je bil umaknjen.';

  @override
  String get hlOrderEndedLiquidated =>
      'Preklicano: pozicija je bila likvidirana.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Preklicano: trgovalo bi proti drugemu vašemu naročilu.';

  @override
  String get hlOrderEndedScheduled => 'Preklicano z načrtovanim preklicem.';

  @override
  String get hlOrderEndedTriggered =>
      'Sproženo: cena je bila dosežena in naročilo je bilo poslano.';

  @override
  String get hlOrderEndedRejected => 'Zavrnil Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Končal Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return 'Naročilo $coin izvršeno';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return 'Take-profit za $coin sprožen';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return 'Stop-loss za $coin sprožen';
  }

  @override
  String hlBannerTriggered(String coin) {
    return 'Pogojno naročilo za $coin poslano';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Vaša pozicija $coin je bila likvidirana';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin je $distance od likvidacijske cene ($price). Dodajte kritje ali zmanjšajte pozicijo.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return 'Financiranje za $coin je visoko: vaša pozicija plača približno $amount na dan.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return 'Naročilo $coin: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Naslednje financiranje čez $time: plačate približno $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Naslednje financiranje čez $time: prejmete približno $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin je $distance od vaše cene take-profit ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin je $distance od vaše cene stop-loss ($price).';
  }

  @override
  String get hlLayerPressure => 'Nakupni/prodajni pritisk';

  @override
  String get hlLayerPressureNote =>
      'Delež kupljenega in prodanega v zadnjih 5 minutah';

  @override
  String get hlLayerBigTrades => 'Veliki posli';

  @override
  String get hlLayerBigTradesNote =>
      'Nenavadno veliki posli, odkar ste odprli graf';

  @override
  String get hlLayerOi => 'Signal odprtih pozicij';

  @override
  String get hlLayerOiNote =>
      'Prikaže se po 10 minutah na grafu, ko se močno spremeni';

  @override
  String get hlLayerCrowd => 'Ravni iz Napovedi';

  @override
  String get hlLayerCrowdNote => 'Verjetnost, da bo cena dosežena, iz Napovedi';

  @override
  String get hlLayerMacro => 'Datumi Fed in inflacije';

  @override
  String get hlLayerMacroNote =>
      'Naslednja odločitev Fed in poročilo o inflaciji v ZDA';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent do $date';
  }

  @override
  String get hlChartFedDecision => 'Odločitev Fed';

  @override
  String get hlChartUsInflation => 'Inflacija v ZDA';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Odprte pozicije rastejo: $percent v $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Odprte pozicije padajo: $percent v $minutes min';
  }

  @override
  String get hlMarginAdd => 'Dodaj kritje';

  @override
  String get hlMarginRemove => 'Odstrani kritje';

  @override
  String get hlMarginAddExplain =>
      'Več kritja odmakne likvidacijsko ceno. Kritje se vzame iz vaše razpoložljive gotovine.';

  @override
  String get hlMarginRemoveExplain =>
      'Manj kritja približa likvidacijsko ceno. Kritje se vrne v vašo razpoložljivo gotovino.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Na voljo: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Lahko odstranite: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Vzvod po spremembi';

  @override
  String get hlMarginTooMuch => 'To je več, kot lahko premaknete.';

  @override
  String get hlMarginAdded => 'Kritje dodano';

  @override
  String get hlMarginRemoved => 'Kritje odstranjeno';

  @override
  String hlMarginStepUp(String coin) {
    return 'Sprememba kritja za $coin';
  }

  @override
  String get hlPositionMoney => 'Vaš denar v poziciji';

  @override
  String get hlIfYouCloseNow => 'Če zaprete zdaj';

  @override
  String get hlMargin => 'Kritje';

  @override
  String get hlPositionSizeExplain =>
      'Velikost pozicije je znesek, ki ga upravlja vzvod, ne vaš denar. Ob zaprtju dobite nazaj kritje skupaj z dobičkom ali izgubo.';

  @override
  String get hlLiquidation => 'Likvidacija';

  @override
  String hlLiqAway(String percent) {
    return 'oddaljeno $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Brez likvidacijske cene';

  @override
  String get hlMarginModeAdd => 'Dodaj';

  @override
  String get hlMarginModeRemove => 'Odstrani';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Dodaj kritje za $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Odstrani kritje za $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Doda $amount s stanja Investiranja tej poziciji.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Vrne $amount iz te pozicije na stanje Investiranja.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidacijska cena se spremeni: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Vaše stanje Investiranja se spremeni: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'To spremeni tudi vzvod in način kritja vaše odprte pozicije $coin.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin je dosegel omejitev odprtih pozicij. Naročila, ki povečajo pozicijo, so lahko zavrnjena. Zmanjšanje ali zaprtje še deluje.';
  }

  @override
  String get hlRejectTick =>
      'Cena se ne ujema s cenovnimi koraki tega trga. Poskusite z bolj zaokroženo ceno.';

  @override
  String get hlRejectMinNotional =>
      'Naročila morajo biti vredna najmanj 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'To naročilo lahko vašo pozicijo samo zmanjša, a bi jo povečalo. Pozicija je morda že zaprta.';

  @override
  String get hlRejectPostOnly =>
      'Naročilo samo maker ne more trgovati takoj. Odmaknite ceno od trga.';

  @override
  String get hlRejectNoLiquidity =>
      'Po tej ceni ni bilo nasprotne strani. Poskusite znova ali dovolite večji zdrs cene.';

  @override
  String get hlRejectTpsl =>
      'Cena take-profit ali stop-loss je na napačni strani trenutne cene.';

  @override
  String get hlRejectOiCap =>
      'Ta trg je dosegel omejitev odprtih pozicij, zato je povečevanje pozicij začasno ustavljeno. Še vedno lahko zmanjšate ali zaprete.';

  @override
  String get hlRejectOracle => 'Ta cena je preveč oddaljena od tržne cene.';

  @override
  String amountMinimumInline(String amount) {
    return 'Najmanj $amount';
  }

  @override
  String get salSource => 'Vir';

  @override
  String get portfolioStatVolume => 'Trgovani obseg';

  @override
  String get portfolioStatTrades => 'Posli';

  @override
  String get investingDeposit => 'Polog v Investiranje';

  @override
  String get predictionsDeposit => 'Polog v Napovedi';

  @override
  String get walletActionsTitle => 'Finančno središče';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent skupnega zneska';
  }

  @override
  String get shareHeaderLabel => 'Pošlji prijatelju';

  @override
  String get bragPositionAction => 'Pobahajte se s to pozicijo';

  @override
  String get bragPositionActionSub => 'Kartica z vašim rezultatom';

  @override
  String get bragPortfolioAction => 'Pobahajte se s portfeljem';

  @override
  String get bragBarLabel => 'Deli in se pobahaj';

  @override
  String get bragPortfolioBarLabel => 'Deli portfelj';

  @override
  String get bragPnlBarLabel => 'Deli dobičke';

  @override
  String get bragMyPnl => 'Moji dobički';

  @override
  String bragShareText(String title, String link) {
    return '$title v Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Moj portfelj';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count več',
      one: '+$count več',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Koda';

  @override
  String get bragSinceYouBought => 'Od nakupa';

  @override
  String get bragAboutIt => 'Pobahajte se';

  @override
  String get positionShareCardSub =>
      'Pošljite trg ali se pobahajte z rezultatom';

  @override
  String get recoverYourAccountTitle => 'Obnovite svoj račun';

  @override
  String get barNeedAmount => 'Vnesite znesek';

  @override
  String get barNeedLowerAmount => 'Znižajte znesek';

  @override
  String get barNeedRaiseAmount => 'Zvišajte znesek';

  @override
  String get barNeedRecipient => 'Dodajte prejemnika';

  @override
  String get barNeedNetwork => 'Izberite omrežje';

  @override
  String get barNeedCoin => 'Izberite kovanec';

  @override
  String get barNeedAddress => 'Prilepite naslov';

  @override
  String get barNeedValidAddress => 'Preverite naslov';

  @override
  String get barNeedTick => 'Za nadaljevanje označite polje';

  @override
  String get barNeedPin => 'Vnesite 6-mestni PIN';

  @override
  String get barNeedPinAgain => 'Znova vnesite PIN';

  @override
  String get barNeedPinCreate => 'Ustvarite';

  @override
  String get barNeedName => 'Vnesite ime';

  @override
  String get barNeedCode => 'Vnesite kodo';

  @override
  String get barNeedPhrase => 'Vnesite svojih 12 besed';

  @override
  String get passkeyChoiceHaveWallet => 'Že imam denarnico';

  @override
  String get startLogIn => 'Prijava';

  @override
  String get logInChoiceDescription =>
      'Izberite, kako odprete svojo denarnico.';

  @override
  String get logInWithWords => 'Uporabite svojih 12 besed';

  @override
  String get barNeedPublicKey => 'Prilepite javni ključ';

  @override
  String get barNeedNote => 'Napišite opombo';

  @override
  String get barNeedFee => 'Izberite provizijo';

  @override
  String get barNeedPrice => 'Pridobivanje cene…';

  @override
  String get barNeedOption => 'Izberite možnost';

  @override
  String get barNeedWallet => 'Izberite denarnico';

  @override
  String get barNeedCheckAmount => 'Preverite znesek';

  @override
  String get barNeedWait => 'Trenutek…';

  @override
  String get searchPredictionsOrManageAi =>
      'Iščite napovedi ali upravljajte z UI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Iščite naložbe ali upravljajte z UI';

  @override
  String get searchOrManageAi => 'Iščite ali upravljajte z UI';

  @override
  String get connectOwnAiTitle => 'Povežite svojo UI';

  @override
  String get connectOwnAiSubtitle =>
      'Naj vašo denarnico upravljajo Claude, ChatGPT ali Grok';

  @override
  String get financialHubAndSettings => 'Finančno središče in nastavitve';

  @override
  String get portfolioStatsActive => 'Aktivno';

  @override
  String get portfolioStatsHistoric => 'Zgodovina';

  @override
  String get portfolioStatAtStake => 'Vloženi znesek';

  @override
  String get portfolioProfitLoss => 'Dobički';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Povečaj pozicijo long · $amount',
        'other': 'Povečaj pozicijo short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zmanjšaj pozicijo long · $amount',
        'other': 'Zmanjšaj pozicijo short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Zapri pozicijo long',
        'other': 'Zapri pozicijo short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Obrni v long · $amount',
        'other': 'Obrni v short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Imate pozicijo long velikosti $size $coin — to jo poveča',
        'other': 'Imate pozicijo short velikosti $size $coin — to jo poveča',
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
            'Imate pozicijo long velikosti $size $coin — to jo zmanjša na $remaining $coin',
        'other':
            'Imate pozicijo short velikosti $size $coin — to jo zmanjša na $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Imate pozicijo long velikosti $size $coin — to jo zapre',
        'other': 'Imate pozicijo short velikosti $size $coin — to jo zapre',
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
            'Imate pozicijo long velikosti $size $coin — to jo zapre in odpre pozicijo short velikosti $remainder $coin',
        'other':
            'Imate pozicijo short velikosti $size $coin — to jo zapre in odpre pozicijo long velikosti $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozicija long povečana',
        'other': 'Pozicija short povečana',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozicija long zmanjšana · $size $coin',
        'other': 'Pozicija short zmanjšana · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pozicija long zaprta',
        'other': 'Pozicija short zaprta',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Obrnjeno v long · $size $coin',
        'other': 'Obrnjeno v short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Naložbe skupaj';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount se prenaša na $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount se vrača s platforme $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount ni na voljo do konca uravnoteženja';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Prihaja $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Dodaj $amount v Dolarje';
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
    return 'Napovej minimum za $side';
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
    return 'Do minimuma manjka $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Poveča tvojo pozicijo Long',
        'other': 'Poveča tvojo pozicijo Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · izplača $amount ob zmagi';
  }

  @override
  String get slipMoveFee => 'Provizija za prenos';

  @override
  String get slipMoveFromDollars => 'Prenos iz Dolarjev';

  @override
  String get slipMoveFromBitcoin => 'Prenos iz Bitcoina';

  @override
  String get slipMoveFromInvesting => 'Prenos iz Investiranja';

  @override
  String get slipMoveFromPredictions => 'Prenos iz Napovedi';

  @override
  String get addMoneyToInvestments => 'Dodaj denar v Dolarje';

  @override
  String get depositFromSpendingWallet => 'Vaša denarnica za porabo';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Vaša denarnica za porabo · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Pridobite naslov, na katerega pošljete dolarje';

  @override
  String get portfolioStatOpenPnl => 'Odprti dobički';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Pošlji $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Premakni $amount v $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered dostavljeno · $remaining preostane';
  }

  @override
  String get activityPartlyDone => 'Delno opravljeno';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount je še vedno na računu $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Vaših $amount je v $balance. Tapnite, da jih prenesete v Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Vaših $amount je v $balance. Pošiljanje ni bilo izvedeno';
  }

  @override
  String get usdReceiveDepositNow => 'Položi zdaj';

  @override
  String get usdReceiveFromYourWallet => 'Iz vaše denarnice';

  @override
  String get usdReceiveFromAnotherWallet => 'Iz druge denarnice ali borze';

  @override
  String get receiveAnotherCrypto => 'Druga kriptovaluta';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins in druge';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first in $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'V vašo denarnico';

  @override
  String get usdWithdrawToAnotherWallet => 'V drugo denarnico ali borzo';

  @override
  String get usdWithdrawNow => 'Dvigni zdaj';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Dodajanje $amount v Dolarje';
  }

  @override
  String get slipStepPreparingPrediction => 'Pripravljamo vašo napoved';

  @override
  String get slipStepPreparingOrder => 'Pripravljamo vaše naročilo';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Stava $amount na $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Odpiranje $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Traja dlje od pričakovanega. Še malo potrpljenja, skoraj končano.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Vaših $amount je v Dolarjih. Tapnite za oddajo.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Dodajanje v Dolarje ni uspelo. Vaš bitcoin se vrača.';

  @override
  String get slipFundingPriceMoved => 'Cena se je premaknila prehitro.';

  @override
  String get slipFundingRoundClosed =>
      'Ta krog se je zaprl, preden je prispel vaš denar.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cena se je spremenila na $price, medtem ko se je vaš denar premikal.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Ta krog se je končal, medtem ko se je vaš denar premikal. Vaših $amount je v Napovedih.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Vaših $amount je v Napovedih. Tapnite za ponoven poskus.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Vaših $amount je v Investiranju. Tapnite za ponoven poskus.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Dodajanje kritja $amount za $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Vaših $amount je v Dolarjih. Tapnite za dodajanje kritja.';
  }

  @override
  String get positionProtectIt => 'Zaščiti jo';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Če $market pade na $price, se ta pozicija zapre in izgubiš $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Če $market zraste na $price, se ta pozicija zapre in izgubiš $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Če $outcome izgubi, izgubiš $cost; če zmaga, dobiš $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Prenašanje $amount s stanja $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Preneseno $amount s stanja $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Prenašanje $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Preneseno $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount s stanja $source ni bilo preneseno';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Pot $source je zasedena, gremo prek stanja $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Iz stanja $source gremo prek stanja $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Pot $source ni na voljo, gremo prek stanja $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Znesek je premajhen za neposredno pot iz stanja $source, gremo prek stanja $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Vaših $amount je v $balance. Naročilo ni bilo izvedeno';
  }

  @override
  String get moneyStepConverting => 'Pretvarjanje v pUSD';

  @override
  String get moneyStepConverted => 'Pretvorjeno v pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Čakamo, da prispe vse',
      two: 'Čakamo, da prispe oboje',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vse je prispelo',
      two: 'Oboje je prispelo',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Premikamo $amount1 iz $source1 in $amount2 iz $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Premikamo $amount iz $count stanj';
  }

  @override
  String get moneyStepApproving => 'Odobritev porabe';

  @override
  String get moneyStepApproved => 'Poraba odobrena';

  @override
  String get moneyStepConfirming => 'Potrjevanje stanja';

  @override
  String get moneyStepConfirmed => 'Stanje potrjeno';

  @override
  String get moneyStepCrediting => 'Knjiženje na stanje za trgovanje';

  @override
  String get moneyStepCredited => 'Knjiženo na stanje za trgovanje';

  @override
  String moneyStepBuying(String amount) {
    return 'Prenašanje $amount v Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Preneseno $amount v Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Prihaja na stanje Bitcoin';

  @override
  String get moneyStepArrived => 'Prispelo na stanje Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Pošiljanje $amount';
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
    return 'V $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count od $total prispelo';
  }

  @override
  String get moneyJourneyPlaced => 'Oddano!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Vrnjeno na vaš naslov v omrežju $network $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Če jih želite premakniti, uporabite denarnico, kot je MetaMask, z isto obnovitveno frazo.';

  @override
  String get cctpRefundContactSupport =>
      'Če jih želite premakniti, se obrnite na podporo.';

  @override
  String get portfolioSectionPnlCharts => 'Dobički';

  @override
  String get portfolioSectionBalances => 'Pozicije';

  @override
  String balanceChangePastWeek(String change) {
    return '$change v zadnjem tednu';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change v zadnjem mesecu';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change v zadnjih 3 mesecih';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change v zadnjem letu';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change skupaj';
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
  String get balanceNoChangePastWeek => 'Brez spremembe v zadnjem tednu';

  @override
  String get balanceNoChangePastMonth => 'Brez spremembe v zadnjem mesecu';

  @override
  String get balanceNoChangePast3Months => 'Brez spremembe v zadnjih 3 mesecih';

  @override
  String get balanceNoChangePastYear => 'Brez spremembe v zadnjem letu';

  @override
  String balanceNoChangeSince(String date) {
    return 'Brez spremembe od $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Brez spremembe, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Ko boste imeli bitcoin, bo tukaj prikazano gibanje vašega stanja';

  @override
  String get balanceChartEmptyDollars =>
      'Ko boste imeli dolarje, bo tukaj prikazano gibanje vašega stanja';

  @override
  String get chartPeriodPastDay => 'Zadnji dan';

  @override
  String get chartPeriodPastWeek => 'Zadnji teden';

  @override
  String get chartPeriodPastMonth => 'Zadnji mesec';

  @override
  String get chartPeriodPast3Months => 'Zadnji 3 meseci';

  @override
  String get chartPeriodPastYear => 'Zadnje leto';

  @override
  String get chartPeriodAllTime => 'Vse';

  @override
  String get chartNoChange => 'Brez spremembe';

  @override
  String get pnlChartNoHistory => 'Vaši dobički se prikažejo po prvi poziciji.';

  @override
  String get balanceChartNoHistory =>
      'Zgodovina stanja se začne z vašo prvo transakcijo.';

  @override
  String get pnlChartEmpty =>
      'Ko boste trgovali ali napovedovali, bodo tukaj prikazani vaši dobički';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicij',
      few: '$count pozicije',
      two: '$count poziciji',
      one: '$count pozicija',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Na voljo za vlaganje';

  @override
  String get portfolioNoOpenPositions => 'Ni odprtih pozicij';

  @override
  String portfolioRowShares(String shares, String price) {
    return 'Deleži: $shares · povpr. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'vstop $price';
  }

  @override
  String get activityOnItsWay => 'Na poti';

  @override
  String get investingTradfi => 'Tradicionalno';

  @override
  String get purchaseShort => 'Kupi';

  @override
  String get categoryGroupDiscover => 'Odkrijte';

  @override
  String get categoryGroupMarkets => 'Trgi';

  @override
  String get categoryGroupTopics => 'Teme';

  @override
  String get categoryGroupTrendingNow => 'Trenutno v trendu';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trgov',
      few: '$count trgi',
      two: '$count trga',
      one: '$count trg',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Najbolj dejavni';

  @override
  String get categoryStatToday => 'danes';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount obseg danes';
  }

  @override
  String categoryAllOf(String group) {
    return 'Vse: $group';
  }

  @override
  String get searchHomeMovingNow => 'Zdaj v gibanju';

  @override
  String get searchHomeTrendingPredictions => 'Priljubljene napovedi';

  @override
  String get barPickMarketGroup => 'Izberite skupino trgov';

  @override
  String get barPickMarketGroupSub => 'ali prosite Sala, naj jo poišče';

  @override
  String get barShareWithFriends => 'Pošlji prijatelju';

  @override
  String get barShareMarketSub => 'Pošljite trg ali napoved';

  @override
  String get barSharePositionSub => 'Pošljite trg ali svojo pozicijo';

  @override
  String get shareTheMarket => 'Pošlji trg';

  @override
  String get shareTheMarketSub => 'Prejmejo povezavo, da si ga ogledajo';

  @override
  String get shareThisPosition => 'Pošlji to pozicijo';

  @override
  String get shareThisPositionSub => 'Trg in kako vam gre';

  @override
  String get sendThisPrediction => 'Pošlji to napoved';

  @override
  String get sendThisInvestment => 'Pošlji to naložbo';

  @override
  String get sendThisPickSub => 'Prejmejo vašo izbiro, pripravljeno za oddajo';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Vloženo';

  @override
  String get portfolioAvailableLabel => 'Na voljo';

  @override
  String get balanceNoHistoryTitle => 'Še ni zgodovine stanja';

  @override
  String get balanceNoHistorySub => 'Začne se z vašo prvo transakcijo.';

  @override
  String balanceGoalLevel(int level) {
    return 'Raven $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Dremež';

  @override
  String get balanceLevelName1 => 'Kute Kovanec';

  @override
  String get balanceLevelName2 => 'Kute Kupček';

  @override
  String get balanceLevelName3 => 'Kute Oder';

  @override
  String get balanceLevelName4 => 'Kute Aktovka';

  @override
  String get balanceLevelName5 => 'Kute Trezor';

  @override
  String get balanceLevelName6 => 'Kute Stolp';

  @override
  String get balanceLevelName7 => 'Kute Palice';

  @override
  String get balanceLevelName8 => 'Kute Kup';

  @override
  String get balanceLevelName9 => 'Kute Krona';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Zunaj grafov Kute';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % do $goal';
  }

  @override
  String get balanceGoalsHeading => 'Cilji';

  @override
  String get balanceGoalsTab => 'Cilji';

  @override
  String get balanceLadderTitle => 'Ravni';

  @override
  String balanceLadderFrom(String amount) {
    return 'Od $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Pod $amount';
  }

  @override
  String get balanceGoalNext => 'Naslednji cilj';

  @override
  String balanceGoalToGo(String amount) {
    return 'Še $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Naslednji: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Premaknite $amount v Dolarje';
  }

  @override
  String get balanceGoalMovePlain => 'Premaknite v Dolarje';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Presegli ste $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin in dolarji skupaj. Sal se dela, kot da ni nič.';

  @override
  String get pnlNoHistoryTitle => 'Še ni dobičkov';

  @override
  String get pnlByVenue => 'Po platformah';

  @override
  String get portfolioPnlAllVenues => 'Vse';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicij ni v grafu (zgodovina ni na voljo)',
      few: '$count pozicije niso v grafu (zgodovina ni na voljo)',
      two: '$count poziciji nista v grafu (zgodovina ni na voljo)',
      one: '$count pozicija ni v grafu (zgodovina ni na voljo)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Gor za $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Dol za $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Si v plusu $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Si v minusu $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Iz zaprtih pozicij';

  @override
  String get portfolioPnlOnOpen => 'Na odprtih pozicijah';

  @override
  String get portfolioPnlByProduct => 'Po izdelku';

  @override
  String get portfolioClosedPositions => 'Zaprte pozicije';

  @override
  String get portfolioBrowseInvesting => 'Prebrskaj naložbe';

  @override
  String get dollarsStartInvesting => 'Začni z investiranjem';

  @override
  String get activityFilterTrades => 'Posli';

  @override
  String get activityFilterPayouts => 'Izplačila';

  @override
  String get activityFilterTransfers => 'Prenosi';

  @override
  String activityRowClosedLong(String coin) {
    return 'Zaprto · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Zaprto · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizirano skupaj';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizirano skupaj';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investirano ($venue)';
  }

  @override
  String get pnlStatWinRate => 'Uspešnost';

  @override
  String get portfolioAllTime => 'Vse';

  @override
  String get barWhatIsThis => 'Kaj je to?';

  @override
  String get barReceiveExplainSub => 'Sal razloži, kako deluje prejemanje';

  @override
  String get barReceiveQuestion =>
      'Razloži mi ta zaslon za prejemanje: kodo QR, naslov Lightning, Poenoteno vs Samo Bitcoin vs Samo Lightning in kaj pomeni »Sprejema tudi«';

  @override
  String get barScannerLabel => 'Kaj lahko skeniram?';

  @override
  String get barScannerQuestion =>
      'Kaj lahko skeniram s skenerjem Kute: naslove, račune, kode QR, in kaj se zgodi po skeniranju?';

  @override
  String get barBackupLabel => 'Zakaj varnostna kopija?';

  @override
  String get barBackupQuestion =>
      'Zakaj naj naredim varnostno kopijo denarnice, kaj je obnovitvena fraza in kako jo varno shranim?';

  @override
  String get barReceiptLabel => 'Kaj se je zgodilo tukaj?';

  @override
  String get barReceiptQuestion =>
      'Razloži mi to potrdilo o transakciji: kaj se je premaknilo, provizije, stanje in kaj pomeni vsaka vrstica';

  @override
  String get barAskSalSub => 'Vprašajte Sala o tem zaslonu';

  @override
  String get barMoveMoney => 'Premakni denar';

  @override
  String get barMoveMoneySub => 'vprašajte Sala, kam naj gre';

  @override
  String get barAskWhatNext => 'Vprašajte Sala, kaj sledi';

  @override
  String get barAskAboutKute => 'Vprašajte Sala o Kute';

  @override
  String get searchHomeRecent => 'Nedavni';

  @override
  String get searchHomeClear => 'Počisti';

  @override
  String get searchScopeTitle => 'Išči v';

  @override
  String get searchShowMore => 'Prikaži več';

  @override
  String get shareSendToAnyone => 'Pošlji komurkoli';

  @override
  String get shareSendToAnyoneSubtitle => 'Povezava, ki jo prevzamejo s Kute';

  @override
  String get shareWhoIsItFor => 'Za koga je?';

  @override
  String get shareFirstNameHint => 'Ime (neobvezno)';

  @override
  String get shareCreateLink => 'Ustvari povezavo';

  @override
  String get shareCreatingLink => 'Ustvarjanje povezave';

  @override
  String get shareCreateFailed =>
      'Povezave ni bilo mogoče ustvariti. Poskusite znova.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount v Bitcoinu';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, pošiljam ti $amount prek Kute. Prevzemi tukaj: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Pošiljam ti $amount prek Kute. Prevzemi tukaj: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, pošiljam ti napoved v Kute: $title: $outcome, $amount. Prevzemi jo: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Pošiljam ti napoved v Kute: $title: $outcome, $amount. Prevzemi jo: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, pošiljam ti naložbo v Kute: $title: $outcome, $amount. Prevzemi jo: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Pošiljam ti naložbo v Kute: $title: $outcome, $amount. Prevzemi jo: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Povezava poslana · čaka, da jo $name prevzame';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Povezava poslana · čaka na prevzem';

  @override
  String get shareLinkClaimedReady => 'Prevzeto · pripravljeno za pošiljanje';

  @override
  String get shareLinkPaid => 'Poslano';

  @override
  String get shareLinkCancelled => 'Preklicano';

  @override
  String get shareLinkExpired => 'Poteklo';

  @override
  String get shareLinkCancel => 'Prekliči povezavo';

  @override
  String get shareLinkCancelFailed =>
      'Povezave ni bilo mogoče preklicati. Poskusite znova.';

  @override
  String get shareLinkShareAgain => 'Deli znova';

  @override
  String get sharePendingLinksTitle => 'Poslane povezave';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name prevzema vaš znesek $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Vaš znesek $amount je prevzet';
  }

  @override
  String get shareClaimedPromptBody =>
      'Pošljite zdaj za dokončanje. Denarnico zapusti šele, ko potrdite.';

  @override
  String get shareSendNow => 'Pošlji zdaj';

  @override
  String get shareLater => 'Pozneje';

  @override
  String get storageWarningBackupTitle => 'Zapišite svojih 12 besed';

  @override
  String get storageWarningBackupBody =>
      'Ta denarnica je v tem brskalniku. Brskalnik lahko izbriše podatke spletnega mesta, če ga 7 dni ne odprete. Vaših 12 besed je edini način, da jo dobite nazaj.';

  @override
  String get storageWarningHomeScreenTitle => 'Dodajte Kute na začetni zaslon';

  @override
  String get storageWarningHomeScreenBody =>
      'Na začetnem zaslonu Kute ohrani svoje podatke, tudi če ga nekaj časa ne odprete. Odprite meni Deli in izberite Dodaj na začetni zaslon. Tam Kute začne prazen: tapnite Prijava in vnesite svojih 12 besed.';

  @override
  String get storageWarningDockTitle => 'Dodajte Kute v Dock';

  @override
  String get storageWarningDockBody =>
      'V Safariju izberite Datoteka in nato Dodaj v Dock. Kute se nato odpira iz Docka kot samostojna aplikacija, ločeno od Safarija. Začne prazen: izberite Prijava in vnesite svojih 12 besed.';

  @override
  String get shareSendFailed =>
      'Pošiljanje ni uspelo. Kute bo znova vprašal ob naslednjem odpiranju.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender vam pošilja $amount';
  }

  @override
  String get claimSomeone => 'Nekdo';

  @override
  String claimMarketLine(String market) {
    return 'za napoved na $market';
  }

  @override
  String get claimButton => 'Prevzemi';

  @override
  String get claimClaiming => 'Prevzemanje';

  @override
  String get claimOnItsWay => 'Na poti';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Prispe, ko $sender odpre Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender vam pošilja napoved';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender vam pošilja naložbo';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Čakamo, da $sender pošlje';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount je v vaših Dolarjih';
  }

  @override
  String get claimPlacePrediction => 'Oddaj napoved';

  @override
  String get claimPlaceInvestment => 'Oddaj naložbo';

  @override
  String get claimOpenMarket => 'Odpri trg';

  @override
  String get claimAlreadyClaimed => 'Ta povezava je že prevzeta.';

  @override
  String get claimExpired => 'Ta povezava je potekla.';

  @override
  String get claimUnavailable => 'Ta povezava ni na voljo.';

  @override
  String get claimFailed => 'Prevzem ni uspel. Poskusite znova.';

  @override
  String get claimNeedsWallet =>
      'Vaša denarnica se še pripravlja. Poskusite znova čez trenutek.';

  @override
  String get shareMarketShareLink => 'Pošlji povezavo';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Poglej to v Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance % verjetnost';
  }

  @override
  String get sendRecipientSearchHint =>
      'Ime, telefon ali kateri koli kripto naslov';

  @override
  String get sendRecipientSearchHintNoPhone =>
      'Ime ali kateri koli kripto naslov';

  @override
  String get sendMoveToYourDollars => 'Prenesi na tvoje Dolarje';

  @override
  String get sendMoveToYourBitcoin => 'Prenesi na tvoj Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Prejemnik: $name';
  }

  @override
  String get sendWhatSubtitle => 'Kaj pošiljaš?';

  @override
  String get sendWhatGift => 'Napoved ali naložba';

  @override
  String get sendDollarsTitle => 'Pošlji dolarje';

  @override
  String sendCoinTitle(String coin) {
    return 'Pošlji $coin';
  }

  @override
  String get sendContacts => 'Stiki';

  @override
  String get sendToAFriend => 'Pošlji prijatelju';

  @override
  String get sendToAFriendSub => 'Prevzamejo s Kute, denarnica ni potrebna';

  @override
  String get sendDollarsToAFriend => 'Pošlji dolarje prijatelju';

  @override
  String get sendSomeoneElse => 'Nekdo drug';

  @override
  String get sendAllowContactsInSettings => 'Dovolite stike v Nastavitvah';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute lahko prikaže samo stike, ki jih dovolite';

  @override
  String get sendNoContactsMatch => 'Ni ujemajočih se stikov';

  @override
  String get sendContactsSearchHint => 'Iskanje stikov';

  @override
  String get sendContactsSeeYours => 'Prikaži stike';

  @override
  String get sendContactsSeeYoursSub => 'Pošiljajte prijateljem iz imenika';

  @override
  String sendLinkToPhone(String phone) {
    return 'Pošlji povezavo na $phone';
  }

  @override
  String get sendBadgeKute => 'Na Kute';

  @override
  String get sendBadgeLightning => 'Lightning naslov';

  @override
  String get usdReceiveFromYourBitcoin => 'Iz vašega Bitcoina';

  @override
  String get receiveFromYourDollars => 'Iz vaših Dolarjev';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount v Dolarjih';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin in Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'To ni naslov $network';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Pošlji napoved ali naložbo';

  @override
  String get sendPickMarketSub => 'Poiščite trg, nato izberite stran';

  @override
  String get sendPickMarketSearchHint => 'Iskanje napovedi in investiranja';

  @override
  String get sendPickMarketNoResults => 'Ni zadetkov';

  @override
  String get sendPickSideSub => 'Izberite stran, ki jo prejmejo';

  @override
  String get shareSendAgainWhatsApp => 'Pošlji znova prek WhatsAppa';

  @override
  String get shareSendAgainSms => 'Pošlji znova po SMS-u';

  @override
  String get sendToLabel => 'Prejemnik';

  @override
  String get predictionsChance => 'verjetnost';

  @override
  String get actionSoon => 'Kmalu';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Kupite dolarje';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ta upravitelj gesel ne more hraniti vaše denarnice Kute';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Ne podpira ključa, ki ga Kute potrebuje, zato ni bilo nič ustvarjeno.';

  @override
  String get passkeyPrfUseApplePasswords => 'Uporabi Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Uporabi Googlov upravitelj gesel';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Ko boste pozvani, izberite Passwords';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Ko boste pozvani, izberite Googlov upravitelj gesel';

  @override
  String get passkeyPrfUsePhraseInstead => 'Raje uporabi obnovitveno frazo';

  @override
  String get passkeyPrfTryAgain => 'Poskusi znova';

  @override
  String get passkeyPrfSignInTitle =>
      'Ta upravitelj gesel ni vrnil vašega ključa Kute';

  @override
  String get passkeyPrfSignInBody =>
      'Nič ni bilo spremenjeno. Poskusite znova in izberite upravitelja gesel, v katerem je vaš ključ za dostop Kute.';

  @override
  String get passkeyPrfRestoreBody =>
      'Ne podpira ključa, ki ga Kute potrebuje za odpiranje vaše denarnice. Raje jo obnovite z obnovitveno frazo.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Obnovi z obnovitveno frazo';

  @override
  String get passkeyChoiceWorksWithApple => 'Deluje z Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Deluje z Googlovim upraviteljem gesel';

  @override
  String get sendRecipientSendingTo => 'Prejemnik';

  @override
  String get sendRecipientChange => 'Spremeni';

  @override
  String get sendOtherContacts => 'Drugi stiki';

  @override
  String get chartSheetTitle => 'Graf';

  @override
  String get chartIndEmaNote => 'Kratkoročni trend, ki se hitro obrne';

  @override
  String get chartIndBb => 'Bollingerjevi pasovi';

  @override
  String get chartIndBbNote => 'Koliko cena običajno niha';

  @override
  String get chartIndRsiNote => 'Ali je nakup ali prodaja pretirana';

  @override
  String get chartIndMacdNote => 'Zagon se obrača navzgor ali navzdol';

  @override
  String get chartIndVwapNote => 'Povprečna plačana cena, utežena z obsegom';

  @override
  String get chartIndVolumeNote => 'Koliko se je trgovalo v vsakem obdobju';

  @override
  String get chartReset => 'Ponastavi';

  @override
  String chartPaneLimit(String name) {
    return '$name je izklopljen: pod graf gresta dva';
  }

  @override
  String get chartToolCursor => 'Kazalec';

  @override
  String get chartToolHorizontalLine => 'Vodoravna črta';

  @override
  String get chartToolPriceLine => 'Cenovna črta';

  @override
  String get chartPriceLines => 'Cenovne črte';

  @override
  String get chartPriceLineNew => 'Nova črta';

  @override
  String get chartPriceLineNewNote => 'Preverja se samo, ko je Kute odprt';

  @override
  String get chartPriceLineAbove => 'Nad ceno';

  @override
  String get chartPriceLineBelow => 'Pod ceno';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Doseženo $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin je dosegel $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Imate $count cenovnih črt. Odstranite eno, da dodate drugo.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'To je trenutna cena. Izberite raven nad njo ali pod njo.';

  @override
  String get chartPriceLineTooFar =>
      'To je predaleč od cene. Izberite bližjo raven.';

  @override
  String get chartPriceLineRemoveTitle => 'Odstranim to cenovno črto?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin pri $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Odstrani';

  @override
  String get chartMoreTools => 'Več';

  @override
  String get chartColor => 'Barva';

  @override
  String get chartBlueColor => 'Modra';

  @override
  String get chartLineSolid => 'Polna črta';

  @override
  String get chartLineDashed => 'Črtkana črta';

  @override
  String get chartExtendLine => 'Podaljšaj v desno';

  @override
  String get chartLock => 'Zakleni';

  @override
  String get chartUnlock => 'Odkleni';

  @override
  String get chartDuplicate => 'Podvoji';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tapnite prvo točko: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Zdaj tapnite drugo točko.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool ostane vklopljen. Tapnite ga, da ustavite.';
  }

  @override
  String get chartHintLocked => 'Zaklenjeno. Odklenite, da premaknete.';

  @override
  String get chartHintPickToolKeep =>
      'Izberite orodje. Dvakrat tapnite, da ostane vklopljeno.';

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
    return '$market · $kind. Trguje se na $venue prek Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind. Trguje se na Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'trajna pogodba na kripto žeton';

  @override
  String get hlAboutKindStockPerp => 'trajna pogodba, vezana na delnico';

  @override
  String get hlAboutKindCommodityPerp => 'trajna pogodba, vezana na surovino';

  @override
  String get hlAboutKindIndexPerp => 'trajna pogodba, vezana na indeks';

  @override
  String get hlAboutKindFxPerp => 'trajna pogodba na valutni par';

  @override
  String get hlAboutKindPreIpoPerp =>
      'trajna pogodba na zasebno podjetje pred IPO';

  @override
  String get hlAboutKindRatesPerp => 'trajna pogodba na obrestno mero';

  @override
  String get hlAboutKindPerp => 'trajna pogodba';

  @override
  String get hlAboutKindSpot => 'spot žeton';

  @override
  String get hlAboutKindStockSpot => 'spot žeton, ki sledi delnici';

  @override
  String get hlAboutKindCommoditySpot => 'spot žeton, ki sledi surovini';

  @override
  String get hlAboutKindIndexSpot => 'spot žeton, ki sledi indeksu';

  @override
  String get receiptAskWhatHappened => 'Kaj se je zgodilo tukaj?';

  @override
  String receiptCardOnSide(String side) {
    return 'Sem za $side';
  }

  @override
  String get receiptCardEntryChance => 'Verjetnost ob mojem vstopu';

  @override
  String get receiptCardCashedOut => 'Unovčeno';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Prodano za $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Tokrat ne';

  @override
  String get receiptCardPaidOut => 'Izplačano';

  @override
  String get receiptCardMoved => 'Premaknjeno';

  @override
  String get receiptEdgeNoBank =>
      'Pri tem plačilu ni bila poškodovana nobena banka.';

  @override
  String get receiptEdgeSentNext => 'Poslano. Naslednje.';

  @override
  String get receiptEdgeLanded => 'Prispelo. Brez obrazcev.';

  @override
  String get receiptEdgeIncoming => 'Na poti je. Potrpežljivost je funkcija.';

  @override
  String get receiptEdgeMoved => 'Isti denar. Boljše mesto.';

  @override
  String get receiptEdgeStacked => 'Nabral sem še malo.';

  @override
  String get receiptEdgeTookSome => 'Nekaj sem pobral z mize.';

  @override
  String get receiptEdgeLockedIn => 'Odločeno. Zdaj čakamo.';

  @override
  String get receiptEdgeOnRecord => 'Moja napoved. Uradno.';

  @override
  String get receiptEdgeTookWin => 'Vzel dobiček in odšel.';

  @override
  String get receiptEdgeCutIt => 'Odrezal. Gremo naprej.';

  @override
  String get receiptEdgeInAndOut => 'Noter in ven.';

  @override
  String get receiptEdgeWrongToday => 'Danes zgrešeno. Jutri spet.';

  @override
  String get receiptEdgeLesson => 'Lekcija plačana v celoti.';

  @override
  String get receiptEdgeCollected => 'Napovedal. Unovčil.';

  @override
  String get receiptEdgeOpened => 'Notri. Zdaj je na vrsti trg.';

  @override
  String get receiptResult => 'Rezultat';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Plačano z računa $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Plačano z računov $first in $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Naslednji · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset gor ali dol · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset gor ali dol · $minutes min';
  }

  @override
  String get sendFrequent => 'Pogosti';

  @override
  String get sendAllContacts => 'Vsi stiki';

  @override
  String get shareCardReadyTitle => 'Vaša kartica je pripravljena';

  @override
  String shareCardToday(String change) {
    return '$change danes';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, zate';
  }

  @override
  String get shareCardForYou => 'Zate';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, namig zate';
  }

  @override
  String get shareCardPickForYou => 'Namig zate';

  @override
  String get shareCardInvestmentForYou => 'Naložba zate';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, naložba zate';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome zmaga';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'v bitcoinu · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Prevzemi na Kute';

  @override
  String get shareEdgeStockEarly => 'Nekateri kupujemo pred naslovnicami.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Gor za $change. Ni za kaj.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Kdor je poslušal, je zaslužil.';
  }

  @override
  String get shareEdgeStockDiscount => 'Popust, ne katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Kupujem, medtem ko ti paničariš.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance pravi: prezgodaj, ne narobe.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance množice se moti.';
  }

  @override
  String get shareEdgePredictionDare => 'Izberi drugo stran. Upaj si.';

  @override
  String get shareEdgePredictionPolitics => 'Ankete so mnenja. To je denar.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome ali nič.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Zapravi pametno. Ali pa ne.';

  @override
  String get shareEdgeMoneyFlex => 'Vzemi to kot flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Brezplačen bitcoin. Redek prizor.';

  @override
  String get shareEdgeBragPattern => 'Ne sreča. Prepoznavanje vzorcev.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, medtem ko ti še kar scrollaš.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Globoko v minusu, še vedno trgujem.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Gradnja značaja, po $amount naenkrat.';
  }

  @override
  String get shareEdgePatience => 'Potrpežljivost je tudi pozicija.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Možnost za $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount na $outcome';
  }

  @override
  String get bragMyPosition => 'Moj položaj';

  @override
  String get shareCardOutcomeYes => 'Da';

  @override
  String get shareCardOutcomeNo => 'Ne';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, danes višje za $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, danes nižje za $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: implicitna cena $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price za sod';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price za unčo';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: trgi dajejo $chance možnosti';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Trgi dajejo $chance možnosti';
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
    return '$outcome: $chance za zmago';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance možnosti, da se zgodi';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance možnosti';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return 'Verjetnost $chance, da se zgodi';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: verjetnost $chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance pravi da';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance pravi ne';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance možnosti';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, prijatelj vam pošilja';
  }

  @override
  String get claimCardFromFriend => 'Prijatelj vam pošilja';

  @override
  String claimCardPickNamed(String name) {
    return '$name, prijatelj vam pošilja namig';
  }

  @override
  String get claimCardPick => 'Prijatelj vam pošilja namig';

  @override
  String get claimCardTapClaim => 'Vaše je. Tapnite Prevzemi.';

  @override
  String get bragWonCaps => 'Zadetek';

  @override
  String bragWonFrom(String entry) {
    return 'Dobljeno od $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Plačano $paid · Izplačano $payout';
  }

  @override
  String get bragWonAction => 'Pobahajte se s tem dobitkom';

  @override
  String get bragEdgeWonReceipts => 'Odločeno. Dokazi v prilogi.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Vstop pri $entry. Lepo se je postaralo.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount za pravilno napoved.';
  }

  @override
  String get challengeToggle => 'Izzovi';

  @override
  String get challengeToggleSub => 'Izzovite jih, da izberejo drugo stran';

  @override
  String get challengeCaps => 'Izzivam te';

  @override
  String challengeCapsNamed(String name) {
    return '$name, izzivam te';
  }

  @override
  String get challengeCapsRecipient => 'Prijatelj te izziva';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, prijatelj te izziva';
  }

  @override
  String get challengeMySide => 'Moja stran';

  @override
  String get challengeFriendSide => 'Prijatelj';

  @override
  String get challengeYourSide => 'Tvoja stran?';

  @override
  String challengeStake(String amount) {
    return '$amount za igro, plačam jaz';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Sem za $side. Misliš, da se motim? Izberi drugo stran.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Pravim $side. Si upaš?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Dokaži, da se motim.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Moja izbira: $side. Na potezi si.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Brez skritih pasti. Preverjeno.';

  @override
  String get shareEdgeMoneyMakeItText => 'Denar, ampak kot sporočilo.';

  @override
  String get shareEdgeMoneyLowBar => 'Hitreje kot banka. Letvica je nizko.';

  @override
  String get shareEdgeMoneyNoForms => 'Brez obrazcev. Brez klepeta.';

  @override
  String get shareEdgeMoneyActNatural => 'Presenečenje. Delaj se, kot da nič.';

  @override
  String get shareEdgeMoneyInAdvance => 'Ni za kaj. Že vnaprej.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, brez vprašanj.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Darilo. Ne posojilo. Najbrž.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Ne zapravi vsega naenkrat.';

  @override
  String get shareEdgeMoneyGetUsed => 'Ne navadi se na to.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Poslano z ljubeznijo. In malo ega.';

  @override
  String get shareEdgeMoneyNoBank => 'Banke ni nihče vprašal.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Ravnaj potrpežljivo.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Kopiči odgovorno.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Predavanje ni vključeno.';

  @override
  String get shareEdgeMoneyTinySats => 'Malo satov. Velika odgovornost.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitalni dolarji. Isti dolarji.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Gotovina, le brez kuverte.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolarji. Brez letališkega tečaja.';

  @override
  String get shareEdgePickScreenshot => 'Moja napoved. Naredi screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Pod rubriko: to sem rekel prvi.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Končni odgovor.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Ni nasvet. Le močno mnenje.';

  @override
  String get shareEdgePickDidReading => 'Naštudirano. Večinoma.';

  @override
  String get shareEdgePickToldYouSo => 'Shranjujem za „sem ti rekel“.';

  @override
  String get shareEdgePickConviction => 'Prepričanje mi pristoji.';

  @override
  String get shareEdgePickNotFree => 'Mnenja so zastonj. To pa ne.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount pravi: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Malo drame. Veliko prepričanja.';

  @override
  String get shareEdgePickInsufferable =>
      'Če se izide, z mano ne bo za zdržat.';

  @override
  String get shareEdgePickRevolutionary => 'Za favorita. Revolucionarno.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance se strinja. Pametna množica.';
  }

  @override
  String get shareEdgePickSafePick => 'Varna izbira. Še vedno izbira.';

  @override
  String get shareEdgePickWithOdds => 'Sledim številkam. Šokantno.';

  @override
  String get shareEdgePickOnPurpose => 'Autsajder. Namenoma.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'To vidi le $chance. Meni prav.';
  }

  @override
  String get shareEdgePickLongShot => 'Majhne možnosti. Še manj besed.';

  @override
  String get shareEdgePickContrarian => 'Proti toku, ne mimo.';

  @override
  String get shareEdgeTopicDebates => 'Debate so šum. Številke niso.';

  @override
  String get shareEdgeTopicCoach => 'Danes je vsak selektor.';

  @override
  String get shareEdgeTopicVolatility => 'Nihanja vključena. Brez doplačila.';

  @override
  String get shareEdgeTopicMinutes => 'Zapisniki prebrani. Vsi.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Izberi stran. Ali pa samo glej.';

  @override
  String get shareEdgeMarketHasOdds => 'Mnenja so zastonj. To ima številke.';

  @override
  String get shareEdgeMarketUntilResolves => 'Vsi so eksperti do razpleta.';

  @override
  String get shareEdgeMarketGroupChat => 'Skupinski chat, spoznaj številke.';

  @override
  String get shareEdgeMarketHotTakes => 'Vroča mnenja? Številke so zraven.';

  @override
  String get shareEdgeMarketJustMarket => 'Ni nasvet. Le trg.';

  @override
  String get shareEdgeMarketOddsMove => 'Številke se premikajo. Vprašanje ne.';

  @override
  String get shareEdgeMarketYourCall => 'Tvoja odločitev. Brez pritiska.';

  @override
  String get shareEdgeMarketDiscuss => 'Razpravljajte. Mirno.';

  @override
  String get shareEdgeMarketWhereLand => 'Na kateri strani si ti?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance pravi: $side. Razpravljajte.';
  }

  @override
  String get shareEdgeMarketHarder => 'Da ali ne. Težje, kot se sliši.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Eno vprašanje. Dva odgovora.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance ni garancija.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Lahko vprašanje. Zapleteni občutki.';

  @override
  String get shareEdgeMarketLikely => 'Verjetno ne pomeni gotovo.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader vodi. Nič še ni odločeno.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance še ni kronanje.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graf: $leader. Zgodovina: počakaj.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Danes favorit. Vprašaj jutri.';

  @override
  String get shareEdgeMarketCrowdedField => 'Veliko imen. En odgovor.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader pri $chance. Ostani na zvezi.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Voditi ne pomeni zmagati.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, ne gotova stvar.';

  @override
  String get shareEdgeMarketUpsets => 'Presenečenja se zgodijo. Favoriti tudi.';

  @override
  String get shareEdgeMarketGameDecides => 'Odloči tekma. Ne komentarji.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Številke ne igrajo tekme.';

  @override
  String get shareEdgeMarketScoreboard => 'Zdaj se govori. Potem se šteje.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Daj, poskusi.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Sem za $side. To je opozorilo.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Besede so poceni. Izberi.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Te je strah? Razumljivo.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Razen če veš bolje.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Sem za $side. Zdaj se moti ti.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, in mi ni žal.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Vzamem $side. Druga stran je tvoja.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Prepričaj me v nasprotno.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Se vidiva ob razpletu.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Sem za $side. Prinesi dokaze.';
  }

  @override
  String get shareEdgeStockJustChart => 'Ni nasvet. Le graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafom je vseeno za čustva.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Morda ti kaj pove.';
  }

  @override
  String get shareEdgeStockActNormal => 'Zelen dan. Obnašaj se normalno.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Pomiri se. Samo $change je.';
  }

  @override
  String get shareEdgeStockIKnew => 'Ne trdim, da sem vedel. Ampak sem.';

  @override
  String get shareEdgeStockTomorrow => 'Danes gor. Jutri ni moja skrb.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name v zelenem. Lepo pristoji.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graf gor. Ego mirno.';

  @override
  String get shareEdgeStockDontClap => 'Ne ploskaj. Samo poglej.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dvomestna rast. Naj bo.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Gor za $change. Shortarji, vse v redu?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Rdeč dan. Mirno kot vedno.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Dol za $change. Oddalji graf.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Padci se zgodijo. Panika ni obvezna.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Dol za $change. Razvoj lika.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Padec, ne preobrat zgodbe.';

  @override
  String get shareEdgeStockStillHere => 'Danes dol. Še vedno tu.';

  @override
  String get shareEdgeStockAsIntended => 'Nihanje: deluje, kot je treba.';

  @override
  String get shareEdgeStockBadDay => 'Tudi graf ima slab dan.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Dol za $change. Globoko dihaj.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nič se ni zgodilo. Napeto.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Raven dan. Dolgčas je podcenjen.';

  @override
  String get shareEdgeStockSideways => 'Vstran je tudi smer.';

  @override
  String get shareEdgeStockSuspicious => 'Danes brez drame. Sumljivo.';

  @override
  String get shareEdgeStockNap => 'Graf je zadremal.';

  @override
  String get shareEdgeStockPaintDry => 'Gledam, kako trava raste. Poklicno.';

  @override
  String get shareEdgeStockUnchanged => 'Brez spremembe. Brez skrbi.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short in brez skrbi.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ne gre vse gor.';

  @override
  String get shareEdgeStockGravity => 'Tudi gravitacija je strategija.';

  @override
  String get shareEdgeStockShortHype => 'Shortam hype. Vljudno.';

  @override
  String get shareEdgeStockShortContrarian => 'Proti toku, z grafom.';

  @override
  String get shareEdgeStockFlipSide => 'Nekdo mora biti na drugi strani.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Dol za $change. Po načrtu.';
  }

  @override
  String get shareEdgeStockICanWait => 'Danes gor. Lahko počakam.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Tiho v zelenem.';

  @override
  String get shareEdgeBragGreenSuits => 'Zelena mi pristoji.';

  @override
  String get shareEdgeBragCopyMe => 'Razložil bi, a bi me kopiral.';

  @override
  String get shareEdgeBragHumbleWorking => 'Skromnost? Delam na tem.';

  @override
  String get shareEdgeBragNotVibes => 'Rezultati, ne občutki.';

  @override
  String get shareEdgeBragMildlyPleased =>
      'Presenečenja ni. Zadovoljstvo zmerno.';

  @override
  String get shareEdgeBragNotAPromise => 'Pretekli rezultati. Ne obljuba.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot, preden se spremeni.';

  @override
  String get shareEdgeBragMainCharacter => 'Energija glavnega lika.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Zdaj bom neznosen.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'To je moja mirna verzija.';

  @override
  String get shareEdgeBragAllegedly => 'Velika številka. Majhen ego. Baje.';

  @override
  String get shareEdgeBragStillAWin => 'Majhna zmaga. Še vedno zmaga.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rim ni bil zgrajen v dnevu.';
  }

  @override
  String get shareEdgeBragModest => 'Skromno. Kot jaz.';

  @override
  String get shareEdgeBragHumbled => 'Začasna lekcija ponižnosti.';

  @override
  String get shareEdgeBragRedPhase => 'Rdeča je le faza.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Minus $amount. Lekcije vključene.';
  }

  @override
  String get shareEdgeBragNotOut => 'V minusu, ne izven igre.';

  @override
  String get shareEdgeBragGrowth => 'Delim svoje izgube. Osebna rast.';

  @override
  String get shareEdgeBragHumbleEra => 'To je moje skromno obdobje.';

  @override
  String get shareEdgeBragOnTheChin => 'Udarec sprejet. Elegantno.';

  @override
  String get shareEdgeBragNotMyBest => 'Ne najboljši dan. Ne zadnji.';

  @override
  String get shareEdgeBragDignified => 'Rdeče, ampak dostojanstveno.';

  @override
  String get shareEdgeBragTuition => 'Izgube so šolnina.';

  @override
  String get shareEdgeBragNetCalm => 'Neto nič. Neto mir.';

  @override
  String get shareEdgeBragBalanced => 'Na ničli. Popolnoma uravnoteženo.';

  @override
  String get shareEdgeBragDidntPanic => 'Ni dobička. Ni izgube. Ni panike.';

  @override
  String get shareEdgeBragUndefeated => 'Ničla nikoli ne izgubi.';

  @override
  String get shareEdgeBragWithStyle => 'Vstran, ampak s stilom.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nič za videti. Delim vseeno.';

  @override
  String get shareEdgeBragSteadyHands => 'Ravna črta. Mirne roke.';

  @override
  String get shareEdgeBragBlinked => 'Trg je trenil. Jaz ne.';

  @override
  String get shareEdgeBragEvenTemper => 'Uravnoteženo. Kot moj temperament.';

  @override
  String get shareEdgeBragNoDrama => 'Nič drame. Nič spremembe.';

  @override
  String get bragEdgeWonToldPolitely => 'Sem ti rekel. Vljudno.';

  @override
  String get bragEdgeWonNormal => 'Imel sem prav. Ostal bom normalen.';

  @override
  String get bragEdgeWonMyFavour => 'Odločeno v moj prid.';

  @override
  String get bragEdgeWonPaysSometimes => 'Imeti prav se splača. Včasih.';

  @override
  String get bragEdgeWonAgreed => 'Trg se je strinjal. Sčasoma.';

  @override
  String get bragEdgeWonMySide => 'Moja izbira se je izšla.';

  @override
  String get bragEdgeWonThenPayout => 'Potrpežljivost, nato izplačilo.';

  @override
  String get bragEdgeWonNoNotes => 'Brez pripomb.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot za moj prihodnji jaz.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Najprej prezgodaj. Nato prav.';

  @override
  String get bragEdgeWonCollecting => 'Tiho pobiram.';

  @override
  String get bragEdgeWonNotSurprised => 'Delal bi se presenečenega. Nisem.';

  @override
  String get receiptEdgeSentNoHold => 'Poslano. Brez glasbe na čakanju.';

  @override
  String get receiptEdgeSentBeforeBank => 'Opravljeno, preden je banka odprla.';

  @override
  String get receiptEdgeSentDrama => 'Denar se je premaknil. Drama ne.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunde, ne delovni dnevi.';

  @override
  String get receiptEdgeSentThankLater => 'Poslano. Zahvališ se kasneje.';

  @override
  String get receiptEdgeSentEfficient => 'Radodarno in učinkovito.';

  @override
  String get receiptEdgeSentOneTap => 'En dotik. Brez obrazcev.';

  @override
  String get receiptEdgeSentPaidUp => 'Poravnano. Gremo naprej.';

  @override
  String get receiptEdgeSentAdult => 'Urejeno. Kot se za odrasle spodobi.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, odšlo v nekaj sekundah.';
  }

  @override
  String get receiptEdgeSentSaga => 'Pošiljanje denarja ni nadaljevanka.';

  @override
  String get receiptEdgeReceivedCasual => 'Denar je tu. Delam se, kot da nič.';

  @override
  String get receiptEdgeReceivedNoted => 'Prejeto. Zabeleženo. Cenjeno.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'Za $amount bogatejši. Brez stresa.';
  }

  @override
  String get receiptEdgeReceivedThankYou =>
      'Prispelo pred zahvalnim sporočilom.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Denar noter. Volja gor.';

  @override
  String get receiptEdgeReceivedGrace => 'Prejeto z eleganco.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Ni bilo treba vprašati dvakrat.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Nenapovedan plačilni dan.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Prispelo. Brez banke vmes.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Sprejemam komplimente in nakazila.';

  @override
  String get receiptEdgeIncomingAlmost => 'Skoraj tu. Ne stoj nad tem.';

  @override
  String get receiptEdgeIncomingLoading => 'Nalaganje. Mirno kri.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Na poti je. Osveževanje ne pomaga.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Na poti je. Ne preverjam.';

  @override
  String get receiptEdgeIncomingPending =>
      'V obdelavi. Kot večina dobrih stvari.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Prihaja. Potrpežljivost vklopljena.';

  @override
  String get receiptEdgeIncomingSnacks => 'Na poti. Prigrizki niso vključeni.';

  @override
  String get receiptEdgeIncomingMinute => 'Dobre stvari vzamejo minutko.';

  @override
  String get receiptEdgeIncomingMotion => 'Denar v gibanju.';

  @override
  String get receiptEdgeIncomingWatched =>
      'Opazovano nakazilo nikoli ne prispe.';

  @override
  String get receiptEdgeMovedFurniture => 'Prestavljam pohištvo.';

  @override
  String get receiptEdgeMovedDidntLose => 'Premaknjeno. Ne izgubljeno.';

  @override
  String get receiptEdgeMovedPockets => 'Iz levega žepa v desnega.';

  @override
  String get receiptEdgeMovedRelocated => 'Denar, preseljen.';

  @override
  String get receiptEdgeMovedNewRoom => 'Isti lastnik. Nova soba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Pospravljanje, a za denar.';

  @override
  String get receiptEdgeMovedShuffle => 'Strateška premestitev.';

  @override
  String get receiptEdgeMovedGrownUp => 'Premikam denar kot odrasla oseba.';

  @override
  String get receiptEdgeMovedOrganised => 'Urejeno. Vsaj za hip.';

  @override
  String get receiptEdgeMovedTidying => 'Samo pospravljam.';

  @override
  String get receiptEdgeMovedAllocating => 'Razporejam. Zelo mirno.';

  @override
  String get receiptEdgeBoughtOverthink => 'Brez pretiranega razmišljanja.';

  @override
  String get receiptEdgeBoughtPile => 'Dodano na kup.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tiho kopičenje.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nihče ni vedel. Do zdaj.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Kupujem, ne lovim trenutka.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount prepričanja.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Prvi korak: kupi. Drugi: potrpi.';

  @override
  String get receiptEdgeBoughtNoise => 'Kupujem. Hrup ignoriram.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Kupljeno. Dan gre naprej.';

  @override
  String get receiptEdgeBoughtShoes => 'Nekateri kupujejo čevlje.';

  @override
  String get receiptEdgeSoldKeptCool => 'Nekaj prodano. Hladna glava.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Zamenjano. Brez kesanja. Zaenkrat.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Prodano. Cene ne preverjam več.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likvidnost pridobljena.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Denar vzamem. Dramo pustim.';

  @override
  String get receiptEdgeSoldSleeping => 'Prodano. Spim mirno.';

  @override
  String get receiptEdgeSoldCashPosition => 'Tudi gotovina je pozicija.';

  @override
  String get receiptEdgeSoldDeliberately => 'Premik v gotovino. Namerno.';

  @override
  String get receiptEdgeSoldPressed => 'Gumb Prodaj: pritisnjen. Mirno.';

  @override
  String get receiptEdgeSoldLittleCash => 'Malo gotovine nikoli ne škodi.';

  @override
  String get receiptEdgePredictedCommitted => 'Notri sem. Večinoma.';

  @override
  String get receiptEdgePredictedHardPart => 'Čakanje je najtežji del.';

  @override
  String get receiptEdgePredictedSkin => 'Mnenje, zdaj z lastnim denarjem.';

  @override
  String get receiptEdgePredictedNails => 'Oddano. Nohti še celi.';

  @override
  String get receiptEdgePredictedTookSide => 'Stran izbrana. Glava hladna.';

  @override
  String get receiptEdgePredictedJustMySide => 'Ni nasvet. Le moja stran.';

  @override
  String get receiptEdgePredictedResolution => 'Se vidimo ob razpletu.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount za $side. To je cela objava.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Noter. Gor. Ven.';

  @override
  String get receiptEdgeUpEgo => 'Dobiček pobran. Ego ostal doma.';

  @override
  String get receiptEdgeUpWhileGreen => 'Ven, dokler je bilo zeleno.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Vedeti, kdaj oditi, je veščina.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tu smo končali.';
  }

  @override
  String get receiptEdgeUpBooked => 'Knjiženo.';

  @override
  String get receiptEdgeUpNoEncore => 'Zelen izhod. Brez dodatka.';

  @override
  String get receiptEdgeUpGreed => 'Pohlep ni strategija.';

  @override
  String get receiptEdgeUpDiscipline => 'Odhod v plusu. Redka disciplina.';

  @override
  String get receiptEdgeUpWinIsWin => 'Zmaga je zmaga.';

  @override
  String get receiptEdgeDownDignity => 'Izguba odrezana. Dostojanstvo ostalo.';

  @override
  String get receiptEdgeDownExits => 'Tudi izhod je veščina.';

  @override
  String get receiptEdgeDownQuick => 'Zgrešeno, a vsaj hitro.';

  @override
  String get receiptEdgeDownLessonKept => 'Ven pravočasno. Lekcija ostane.';

  @override
  String get receiptEdgeDownStubborn => 'Raje ven kot trmasto.';

  @override
  String get receiptEdgeDownTookL => 'Poraz sprejet. Potrdilo obdržano.';

  @override
  String get receiptEdgeDownNotMyDay => 'Zaprto. Ni bil moj dan.';

  @override
  String get receiptEdgeDownZeroTears => 'Rdeč izhod. Nič solz.';

  @override
  String get receiptEdgeDownHalfSkill => 'Priznati je pol veščine.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Šolnina plačana.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Povratna pot. Brez spominkov.';

  @override
  String get receiptEdgeFlatWiser => 'Nazaj na začetku. Pametnejši.';

  @override
  String get receiptEdgeFlatZeroStress => 'Ničelna vsota. Ničelni stres.';

  @override
  String get receiptEdgeFlatNoHarm => 'Brez škode. Brez prekrška.';

  @override
  String get receiptEdgeFlatShrugged => 'Trg je skomignil. Jaz tudi.';

  @override
  String get receiptEdgeFlatStory => 'Neto rezultat: zgodba.';

  @override
  String get receiptEdgeLostNextQuestion => 'Naslednje vprašanje.';

  @override
  String get receiptEdgeLostRudely => 'Trg se ni strinjal. Nevljudno.';

  @override
  String get receiptEdgeLostHumour => 'En poraz. Humor ostaja.';

  @override
  String get receiptEdgeLostCompany => 'Zgrešeno, a v dobri družbi.';

  @override
  String get receiptEdgeLostOnMe => 'Ta gre na moj račun.';

  @override
  String get receiptEdgeLostConfidence => 'Lažja denarnica. Enaka samozavest.';

  @override
  String get receiptEdgeLostWrongly => 'Napovedal sem. Napačno.';

  @override
  String get receiptEdgeLostGraceful => 'Izgubiti z eleganco je flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Verjetnost je bila verjetnost.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Gremo naprej. Pravzaprav že smo.';

  @override
  String get receiptEdgeLostUpLesson => 'Napoved manj. Lekcija več.';

  @override
  String get receiptEdgePaidResolved => 'Odločeno. Prejeto.';

  @override
  String get receiptEdgePaidNormal => 'Izplačilo je tu. Delam se normalno.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, izplačano v celoti.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Izplačilo, ker sem imel prav.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozicija odprta. Utrip normalen.';

  @override
  String get receiptEdgeOpenedCalmly => 'Mirno noter. Mirno tudi ven.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Vstop pri $price. Zabeleženo.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Notri. Ne osvežujem vsako minuto.';

  @override
  String get receiptEdgeOpenedSized => 'Prepričanje, odgovorno odmerjeno.';

  @override
  String get receiptEdgeOpenedJustMine => 'Ni nasvet. Le moj posel.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Z grafom se razumeva.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Moj vstop. Moj problem.';

  @override
  String get receiptEdgeOpenedEither => 'Pripravljen na obe smeri.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, moja izbira: $outcome na $title. Izberi drugo stran ali se mi pridruži. $amount plačam jaz: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Moja izbira: $outcome na $title. Izberi drugo stran ali se mi pridruži. $amount plačam jaz: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Izberi drugo stran';

  @override
  String get claimChallengeSameSide => 'Ista stran kot prijatelj';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Vaš prijatelj je za $outcome';
  }

  @override
  String get activityLatest => 'Najnovejše';

  @override
  String get activityEarlier => 'Prej';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader vodi · $chance';
  }

  @override
  String get predictAboveTarget => 'nad ciljem';

  @override
  String get predictBelowTarget => 'pod ciljem';

  @override
  String get sendAPrediction => 'Pošlji napoved';

  @override
  String get sendAnInvestment => 'Pošlji naložbo';

  @override
  String get sendAPredictionSub => 'Prejmejo napoved, ki jo izberete';

  @override
  String get sendAnInvestmentSub => 'Prejmejo naložbo, ki jo izberete';

  @override
  String get sendPickOutcomeSub => 'Izberite izid, ki ga prejmejo';

  @override
  String get sendPickAmountSub => 'Koliko prejmejo?';

  @override
  String get sendToAFriendLabel => 'Prijatelju';

  @override
  String get sendPickRowSub => 'Ali naložbo. Poiščite trg, izberite stran';

  @override
  String get chartSheetChartType => 'Vrsta grafa';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Zagon';

  @override
  String get chartGroupVolatility => 'Volatilnost';

  @override
  String get chartGroupDisplay => 'Prikaz';

  @override
  String get chartLogScaleNote => 'Enak % premik, enaka višina';

  @override
  String get chartYourTrades => 'Tvoji posli';

  @override
  String get chartYourTradesNote => 'Tvoji nakupi in prodaje tukaj';

  @override
  String get chartIndSmaNote => 'Dolgoročni trend, ki se počasi obrne';

  @override
  String get chartIndStNote => 'Drseči stop, ki se obrne s trendom';

  @override
  String get chartIndSrsiNote =>
      'Hitra nihanja med prekupljenostjo in preprodanostjo';

  @override
  String get chartIndAtrNote => 'Koliko se eno obdobje običajno premakne';

  @override
  String get chartIndIchimokuNote => 'Trend in ravni v enem oblaku';

  @override
  String get chartIndPivotNote => 'Današnje ravni iz včerajšnjega razpona';

  @override
  String get chartIndAdxNote => 'Kako močan je trend';

  @override
  String get chartIndObvNote => 'Ali obseg podpira gibanje';

  @override
  String get chartIndVp => 'Profil obsega';

  @override
  String get chartIndVpNote => 'Cene, pri katerih se je največ trgovalo';

  @override
  String chartPriceLimit(String name) {
    return '$name je izklopljen: na ceno gredo štirje';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Nastavitve za $name';
  }

  @override
  String get chartParamLength => 'Dolžina';

  @override
  String get chartParamFast => 'Hitra';

  @override
  String get chartParamSlow => 'Počasna';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Množitelj';

  @override
  String get chartParamRsiLength => 'Dolžina RSI';

  @override
  String get chartParamStochLength => 'Dolžina stohastike';

  @override
  String get chartParamSmoothK => 'Glajenje %K';

  @override
  String get chartParamSmoothD => 'Glajenje %D';

  @override
  String get chartParamRows => 'Vrstice';

  @override
  String get chartParamSmoothing => 'Glajenje';

  @override
  String get chartParamConversion => 'Konverzijska črta';

  @override
  String get chartParamBase => 'Osnovna črta';

  @override
  String get chartParamSpanB => 'Razpon B';

  @override
  String get chartParamDisplacement => 'Zamik';

  @override
  String get polyPeriodMatch => 'Tekma';

  @override
  String get polyPeriodFullGame => 'Celotna tekma';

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
    return 'Niz $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. polčas';

  @override
  String get polyPeriodSecondHalf => '2. polčas';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. tretjina';
  }

  @override
  String get polyPeriodFirstFive => 'Prvih 5 menjav';

  @override
  String get polyPeriodFirstInning => '1. menjava';

  @override
  String get polyLineSetHandicap => 'Hendikep nizov';

  @override
  String get polyLineTotalGames => 'Skupaj iger';

  @override
  String get polyLineTotalSets => 'Skupaj nizov';

  @override
  String get polyLineTotalKills => 'Skupaj ubojev';

  @override
  String get polyLineTotalRounds => 'Skupaj krogov';

  @override
  String get polyLineDuration => 'Trajanje';

  @override
  String get polyLineTeamTotals => 'Seštevki ekip';

  @override
  String get polyLinePlayers => 'Igralci';

  @override
  String polyLinesNotTrading(int count) {
    return 'Še se ne trguje · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Odločeno · $count';
  }

  @override
  String get polySideOver => 'Več';

  @override
  String get polySideUnder => 'Manj';

  @override
  String get sendPickCardSub => 'Izberite trg, stran in znesek';

  @override
  String get sendPredictionCta => 'Pošlji napoved';

  @override
  String get sendInvestmentCta => 'Pošlji naložbo';

  @override
  String get sendPickYourFriend => 'Tvoj prijatelj';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who dobi $amount na $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side pri $chance';
  }

  @override
  String get sendPickHowItWorks => 'Prevzame in z enim dotikom odda';

  @override
  String get shareCardPredictionForYou => 'Napoved zate';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, napoved zate';
  }

  @override
  String get slipShareEnterAmount => 'Vnesite znesek za pošiljanje';

  @override
  String slipShareMinimum(String amount) {
    return 'Za pošiljanje vnesite vsaj $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Poslati je mogoče le Da na $outcome. Preklopite na Da, da pošljete.';
  }

  @override
  String get sendPickMarketHow =>
      'Poiščite trg, izberite stran in znesek, nato tapnite Sal za pošiljanje';

  @override
  String slipSendCta(String amount, String side) {
    return 'Pošlji $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Poslati je mogoče le Da na $outcome';
  }

  @override
  String get sendPickChipFriend => 'Pošiljaš prijatelju';

  @override
  String get sendPickSearchHint => 'Iskanje napovedi in naložb';

  @override
  String get sendPickSheetTitle => 'Izberite darilo';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Izberite darilo za prejemnika: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Prejemnik: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Pošlji $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Izberite izid';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Kupite vi, prejme $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Kupujete za prijatelja';

  @override
  String get inviteCardCaps => 'Povabljen si';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount popusta';
  }

  @override
  String get inviteCardFees => 'pri Kute provizijah';

  @override
  String get inviteCardJoin => 'Pridruži se mi na Kuteju';

  @override
  String get inviteCardUseCode => 'Pri prijavi uporabi mojo kodo';

  @override
  String get shareEdgeInviteWelcome => 'Pripeljal sem te sem. Ni za kaj.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Tvoj skupinski klepet je to potreboval.';

  @override
  String get shareEdgeInviteSurprised =>
      'Priporočili so te. Pretvarjaj se, da si presenečen.';

  @override
  String get shareEdgeInviteTwice => 'Ne sili me, da vprašam dvakrat.';

  @override
  String get shareEdgeInviteChainLetter => 'Ni verižno pismo. Malo boljše.';

  @override
  String get shareEdgeInviteCut =>
      'Jaz dobim delež. Ti popust. Vsi smo v redu.';

  @override
  String get shareEdgeInviteFees => 'Nižje provizije. Enako mnenj.';

  @override
  String get shareEdgeInviteDog => 'Popust je resničen. Pes je nepretresen.';

  @override
  String get balanceGoalShareMyLevel => 'Deli mojo raven';

  @override
  String get goalCardCaps => 'Moja raven';

  @override
  String get shareEdgeGoalNotFlex => 'Ni hvalisanje. Samo raven.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal je preveril. Še vedno ni navdušen.';

  @override
  String get shareEdgeGoalNoRush => 'Raven za ravnjo. Brez naglice.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Nihče ni vprašal. Vseeno delim.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal pravi, da to ni nič. To pogosto pravi.';

  @override
  String get shareEdgeGoalOnPurpose => 'Počasen vzpon. Namenoma.';

  @override
  String get shareEdgeGoalNoTrophy => 'Brez pokala. Le pes in raven.';

  @override
  String get shareEdgeGoalYourTurn => 'Tvoja poteza. Sal bo počakal.';

  @override
  String get receiveArrivesAsBitcoin => 'Prispe kot bitcoin';

  @override
  String get sendEmailNoLightning => 'E-pošta, brez naslova Lightning';

  @override
  String get barNeedLightningAddress => 'Ni naslova Lightning';

  @override
  String get orderNoticePlacingPrediction => 'Vaša napoved se oddaja';

  @override
  String get orderNoticePlacingOrder => 'Vaše naročilo se oddaja';

  @override
  String get orderNoticeWaitingMoney => 'Čakamo, da prispe vaš denar';

  @override
  String get orderNoticeConverting => 'Pretvarjamo vaše dolarje';

  @override
  String get orderNoticeSettingUp => 'Nastavljamo vaš račun';

  @override
  String get orderNoticeSending => 'Pošiljamo vaše naročilo';

  @override
  String get orderNoticeConfirming => 'Potrjevanje pri platformi';

  @override
  String get orderNoticePredictionPlaced => 'Napoved oddana';

  @override
  String get orderNoticeOrderPlaced => 'Naročilo oddano';

  @override
  String get orderNoticePredictionNotPlaced => 'Napoved ni bila oddana';

  @override
  String get orderNoticeOrderNotPlaced => 'Naročilo ni bilo oddano';

  @override
  String get orderNoticeNotConfirmed => 'Še ni potrjeno';

  @override
  String get orderNoticeOpenToSee =>
      'Odprite Kute, da vidite, kaj se je zgodilo.';

  @override
  String get orderNoticeProgressChannel => 'Naročila v teku';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Napredek napovedi ali naročila, medtem ko je Kute v ozadju.';

  @override
  String get orderNoticeResultChannel => 'Rezultati naročil';

  @override
  String get orderNoticeResultChannelDescription =>
      'Ali je napoved ali naročilo, oddano, medtem ko je bil Kute v ozadju, uspelo.';

  @override
  String get predictionsInstant => 'Takojšnje';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 ura · 4 ure';

  @override
  String get categoryFiveMinuteMarkets => '5-minutni trgi';

  @override
  String predictRoundNow(String time) {
    return 'Zdaj · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Še ni cen';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · dobitek $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset gor ali dol · $length';
  }

  @override
  String get standingPlacingPrediction => 'Oddajamo tvojo napoved';

  @override
  String get standingPlacingOrder => 'Oddajamo tvoje naročilo';

  @override
  String get standingPlacingInvestment => 'Oddajamo tvojo naložbo';

  @override
  String get standingPredictionPlaced => 'Napoved oddana';

  @override
  String get standingOrderPlaced => 'Naročilo oddano';

  @override
  String get standingPredictionFailed =>
      'Tvoja napoved ni bila oddana. Denar je v Napovedih, na voljo.';

  @override
  String get standingOrderFailed =>
      'Tvoje naročilo ni bilo oddano. Denar je v Vlaganju, na voljo.';

  @override
  String get standingPredictionCancelled =>
      'Preklicano. Denar ostane v Napovedih, na voljo.';

  @override
  String get standingOrderCancelled =>
      'Preklicano. Denar ostane v Vlaganju, na voljo.';

  @override
  String standingPriceMoved(String price) {
    return 'Cena se je premaknila na $price. Tapni za oddajo po novi ceni.';
  }

  @override
  String get standingStagePlacing => 'Oddajamo';

  @override
  String get standingStageApproval => 'Potrebna je tvoja odobritev';

  @override
  String get activityDollarsYield => 'Donos od Dolarjev';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Točka $current od $total: tapnite graf.';
  }

  @override
  String get chartHintFinishShape => 'Za konec znova tapnite zadnjo točko.';

  @override
  String get chartToolGroupChannels => 'Kanali';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozicije in merjenje';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Vsa orodja: $group';
  }

  @override
  String get chartLineWidth => 'Debelina črte';

  @override
  String get chartFillOpacity => 'Polnilo';

  @override
  String get chartDrawingLabels => 'Oznake';

  @override
  String get chartTextSize => 'Velikost besedila';

  @override
  String get chartFibLevels => 'Ravni';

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
      other: '$count sveč',
      few: '$count sveče',
      two: '2 sveči',
      one: '1 sveča',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit ni bil oddan.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss ni bil oddan.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-profit in stop-loss nista bila oddana.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Oddanih je bilo le $placed od $total naročil.';
  }

  @override
  String get hlAdvPartlyFilled => 'Naročilo delno izvršeno';

  @override
  String get hlAdvStillOpen => 'Še odprto';

  @override
  String get hlAdvRestStillOpen => 'Preostanek naročila je še odprt.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'Naročilo TWAP mora biti vsaj $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Vaše naročilo TWAP teče $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Lestvica sprejme od $min do $max naročil.';
  }

  @override
  String get hlAdvScaleSamePrice =>
      'Začetna in končna cena se morata razlikovati.';

  @override
  String get hlAdvScaleBelowPrice => 'Obe ceni morata biti pod trenutno ceno.';

  @override
  String get hlAdvScaleAbovePrice => 'Obe ceni morata biti nad trenutno ceno.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Ta stop-loss je za ocenjeno ceno likvidacije, zato bi bila pozicija lahko prej likvidirana.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Naročilo je bilo izvršeno, sledilni stop pa ni bil oddan, ker ni bil odobren.';

  @override
  String get getAppBannerTitle => 'Prenesite aplikacijo Kute';

  @override
  String get getAppBannerSubtitle => 'Na voljo za iPhone in Android';

  @override
  String get chartPriceScale => 'Cenovna lestvica';

  @override
  String get shareOpenInBrowserSafari =>
      'Ta stran je odprta v drugi aplikaciji. Za Face ID in da obdržite denarnico, jo odprite v Safariju.';

  @override
  String get shareOpenInBrowserChrome =>
      'Ta stran je odprta v drugi aplikaciji. Za uporabo ključa za dostop in da obdržite denarnico, jo odprite v Chromu.';

  @override
  String get shareOpenInAppBody => 'Imate aplikacijo Kute? Odprite to tam.';

  @override
  String get shareOpenInApp => 'Odpri v aplikaciji';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Zapiranje z Ledgerjem ne prekliče naročil stop in take profit pozicije: vsak preklic potrebuje vaš Ledger. Prekličite jih v Naročilih, da ne zaprejo nove pozicije.';

  @override
  String get maxChoiceDollars => 'Dolarji';

  @override
  String get maxChoiceWallet => 'Dolarji in Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Vaš Bitcoin se za to naročilo zamenja v dolarje.';

  @override
  String get passkeyFoundTitleOne => 'Našli smo vašo denarnico';

  @override
  String get passkeyFoundTitleMany => 'Našli smo vaše denarnice';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Shranjena je z $method. Obnovite jo ali ustvarite novo denarnico.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Shranjene so z $method. Obnovite eno od njih ali ustvarite novo denarnico.';
  }

  @override
  String get passkeyFoundRestore => 'Obnovi';

  @override
  String get passkeyFoundCreateNew => 'Ustvari novo denarnico';

  @override
  String get passkeyFoundFindOlder => 'Poišči starejše denarnice';

  @override
  String get passkeyFoundFindNewer => 'Poišči novejše denarnice';

  @override
  String get passkeyReadyTitle => 'Ustvarite denarnico';

  @override
  String passkeyReadyBody(String method) {
    return '$method je pripravljen. Želite z njim ustvariti denarnico?';
  }

  @override
  String get orderWaiting => 'Čaka';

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
    return 'Nakup $outcome · po $price ali manj';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Prodaja $outcome · po $price ali več';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Zdaj $now · izvrši se po $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Izvrši se po $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'nakup po $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'prodaja po $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Zdaj $now · $percent nad vašo ceno';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Zdaj $now · $percent pod vašo ceno';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Zdaj $now · pri vaši ceni';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Preteklo $percent %';
  }

  @override
  String get orderScreenYourPrice => 'Vaša cena';

  @override
  String get orderScreenNow => 'Zdaj';

  @override
  String orderScreenAbove(String percent) {
    return '$percent višje';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent nižje';
  }

  @override
  String get orderScreenFilledSoFar => 'Doslej izvršeno';

  @override
  String get orderScreenChangePrice => 'Spremeni ceno';

  @override
  String get orderScreenChangePriceSub => 'Povlecite črto svoje cene na grafu';

  @override
  String get orderScreenCancel => 'Prekliči naročilo';

  @override
  String get orderScreenEnded => 'Ne čaka več';

  @override
  String get webMovedTitle => 'Kute Money se je preselil';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money je zdaj na $address. Tam se prijavite z: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money je zdaj na $address. Zapišite svojih 12 besed, nato se z njimi prijavite tam.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Odpri $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Vašo prijavo brskalnik ali upravitelj gesel shrani kot ključ za dostop. Ohranite ta ključ za dostop in vedno se boste lahko znova prijavili.';

  @override
  String get restoreUsePasskeyWeb => 'Uporabi ključ za dostop';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute te denarnice ni mogel obnoviti s ključem za dostop. Poskusite znova.';
}
