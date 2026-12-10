// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Jūsų $amount yra Investavime. Forma vėl skirta įprastam 1x pavedimui.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Jūsų $amount yra Doleriuose. Forma vėl skirta įprastam 1x pavedimui.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Jūsų pavedimas iš skilties Išplėstinė dar vykdomas. Naują pavedimą galėsite pateikti, kai jis baigsis.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Joks pavedimas nebuvo pateiktas. Pinigai yra jūsų investavimo likutyje.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Šis pavedimas nėra tik mažinimui, todėl jo negalima perkelti, kol jūsų pozicija čia naudoja svertą arba bendrą likutį. Atšaukite jį ir pateikite pavedimą tik mažinimui.';

  @override
  String get slipLiqDependsOnShared =>
      'Priklauso nuo kitų pozicijų, dalijančių šį likutį';

  @override
  String get slipLiqNoteTiers =>
      'Didelės pozicijos likviduojamos anksčiau (platformos maržos pakopos).';

  @override
  String get hlExpoReductionNoBracket =>
      'Pavedimas, mažinantis šią poziciją, siunčiamas tik mažinimui, todėl jame negali būti take profit ar stop loss. Pašalinkite juos, kad jį pateiktumėte.';

  @override
  String get hlLeverageNotAvailable => 'Svertas šiuo metu negalimas.';

  @override
  String get hlExpoAboveOffer =>
      'Ši pozicija naudoja didesnį svertą, nei čia siūloma, todėl galite ją tik sumažinti arba uždaryti.';

  @override
  String get hlExpoCloseFirst =>
      'Ši pozicija naudoja svertą arba bendrą likutį. Uždarykite ją prieš atidarydami priešingą pusę.';

  @override
  String get hlLeverageSettingGone =>
      'Pozicijos ar pavedimų, kuriems buvo apskaičiuotas šis pavedimas, nebėra. Peržiūrėkite pavedimą dar kartą.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Jūsų pozicija šioje rinkoje naudoja $setting. Ją padidinti galima skiltyje Išplėstinė.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Jūsų atviri pavedimai šioje rinkoje naudoja $setting. Naujus pavedimus čia pateikite skiltyje Išplėstinė.';
  }

  @override
  String get slipLiqNotEstimated => 'Neįvertinta';

  @override
  String get hlExpoCrossPosition =>
      'Ši pozicija naudoja bendrą likutį, todėl čia galite ją tik sumažinti arba uždaryti.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Ši rinka leidžia svertą iki $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Bendras likutis šiam pavedimui negalimas.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Jūsų pozicija šioje rinkoje naudoja $setting. Pavedimas čia turi naudoti tą patį.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Jūsų atviri pavedimai šioje rinkoje naudoja $setting. Pavedimas čia turi naudoti tą patį.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Nepavyko patikrinti šios rinkos sverto. Bandykite dar kartą po akimirkos.';

  @override
  String get hlLeverageSettingChecking => 'Tikrinamas šios rinkos svertas.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Esant $leverage×, maždaug $pct% judėjimas prieš jus praranda visą sumą.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Su bendru likučiu nuostolis šioje pozicijoje gali paimti ir likusius jūsų pinigus Investavime, ne tik šią sumą.';

  @override
  String get hlLeverageLockedPosition =>
      'Nustatyta pagal jūsų atvirą poziciją šioje rinkoje.';

  @override
  String get hlLeverageLockedOrders =>
      'Nustatyta pagal jūsų atvirus pavedimus šioje rinkoje.';

  @override
  String get hlExpoLeveragedPosition =>
      'Ši pozicija naudoja finansinį svertą, todėl čia galite ją tik sumažinti arba uždaryti.';

  @override
  String get webBiometricOfferBody =>
      'Kitą kartą atidarykite „Kute“ neįvesdami PIN kodo. Jūsų PIN kodas tebeveikia.';

  @override
  String get webBiometricOfferFailed =>
      'Šioje naršyklėje įjungti nepavyko. Jūsų PIN kodas vis dar atidaro „Kute“.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Atidarykite „Kute“ naudodami $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Vietoj PIN kodo naudokite tą patį $method kaip ir piniginei. Naujas slaptažodžio raktas nekuriamas.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Išsaugoti slaptažodžio raktą šiai naršyklei?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Įjungus slaptažodžių tvarkyklėje išsaugomas šios naršyklės slaptažodžio raktas. Jis atidaro „Kute“ tik čia, o jūsų PIN kodas tebeveikia.';

  @override
  String get hlExpoNothingToReduce =>
      'Čia nėra pozicijos, kurią šis pavedimas galėtų sumažinti.';

  @override
  String get hlRejectNoAccount =>
      'Prekybai dar nėra pinigų. Prieš pateikdami šį pavedimą, pridėkite pinigų.';

  @override
  String get hlExpoPositionUnknown =>
      'Nepavyko patikrinti jūsų pozicijos šioje rinkoje. Bandykite dar kartą po akimirkos.';

  @override
  String get hlProtectStopBelowPrice =>
      'Nustatykite stop loss žemiau dabartinės kainos, kitaip jis iškart uždarys poziciją.';

  @override
  String get hlProtectStopAbovePrice =>
      'Nustatykite stop loss aukščiau dabartinės kainos, kitaip jis iškart uždarys poziciją.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Nustatykite take profit aukščiau dabartinės kainos, kitaip jis iškart uždarys poziciją.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Nustatykite take profit žemiau dabartinės kainos, kitaip jis iškart uždarys poziciją.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Nustatykite limito kainą lygią aktyvavimo kainai arba žemesnę.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Nustatykite limito kainą lygią aktyvavimo kainai arba aukštesnę.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Šis stop yra už likvidavimo kainos: pozicija būtų likviduota anksčiau, nei jis suveiktų.';

  @override
  String get hlProtectLimitFillsNow =>
      'Ši kaina yra už rinkos kainos: pavedimas įvykdomas iškart, su didesniu taker mokesčiu.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Uždarius visą poziciją, atšaukiami ir jos stop bei take profit pavedimai ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Atšaukti apsauginiai pavedimai';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Vis dar atviri apsauginiai pavedimai';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Jos stop ir take profit pavedimų atšaukti nepavyko. Atšaukite juos skiltyje Pavedimai, kad jie neuždarytų naujos pozicijos.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Naujas stop loss pateiktas, bet senojo atšaukti nepavyko. Atšaukite jį skiltyje Pavedimai.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Ši pozicija jau turi stop loss ties $price. Pakeičiant senasis atšaukiamas tik pateikus naująjį.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Ši pozicija jau turi stop loss pavedimų: $count. Pakeičiant senieji atšaukiami tik pateikus naująjį.';
  }

  @override
  String get hlProtectReplaceStop => 'Pakeisti';

  @override
  String get hlProtectAddStop => 'Pridėti dar vieną';

  @override
  String get hlProtectCancelAllTitle => 'Atšaukti visus pavedimus?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Taip atšauksite visus atvirus pavedimus ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Taip atšauksite visus atvirus pavedimus ($count), iš jų poziciją saugančių: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Jūsų Predictions pavedimai taip pat atšaukiami.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Liko $left iš $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Įvykdyta $percent %';
  }

  @override
  String get hlProtectTrailPending =>
      'Jūsų paskutinis trailing stop šioje rinkoje dar nepatvirtintas. Patikrinkite atvirus pavedimus. Antras pavedimas nebuvo išsiųstas.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop ties $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Atšaukti šį pavedimą?';

  @override
  String get totalBalance => 'Bendras likutis';

  @override
  String get or => 'arba';

  @override
  String get recoverAccount => 'Atkurti paskyrą';

  @override
  String get recoverPickWalletOne => 'Atkurti šią piniginę?';

  @override
  String get recoverPickWalletMany => 'Pasirinkite piniginę, kurią atkurti';

  @override
  String get setPin => 'Nustatyti PIN';

  @override
  String get unlock => 'Atrakinti';

  @override
  String get exchange => 'Keisti';

  @override
  String get pay => 'Mokėti';

  @override
  String get home => 'Pradžia';

  @override
  String get analytics => 'Analizė';

  @override
  String get currency => 'Valiuta';

  @override
  String get language => 'Kalba';

  @override
  String get bitcoinUnit => 'Bitcoin vienetas';

  @override
  String get deleteWallet => 'Ištrinti piniginę';

  @override
  String get receiving => 'Gaunama';

  @override
  String get sending => 'Siunčiama';

  @override
  String get portuguese => 'Portugalų';

  @override
  String get english => 'Anglų';

  @override
  String get assets => 'Turtas';

  @override
  String get comingSoon => 'Netrukus';

  @override
  String get swap => 'Keisti';

  @override
  String get receive => 'Gauti';

  @override
  String get fastest => 'Greičiausias';

  @override
  String get paste => 'Įklijuoti';

  @override
  String get flash => 'Blykstė';

  @override
  String get sent => 'Išsiųsta';

  @override
  String get received => 'Gauta';

  @override
  String get fee => 'Mokestis';

  @override
  String get allTransactions => 'Visos operacijos';

  @override
  String get confirm => 'Patvirtinti';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get yes => 'Taip';

  @override
  String get outgoing => 'Išeinančios';

  @override
  String get incoming => 'Gaunamos';

  @override
  String get multiple => 'Keli';

  @override
  String get amount => 'Suma';

  @override
  String get type => 'Tipas';

  @override
  String get invoice => 'Sąskaita';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Patvirtinkite tapatybę, kad atidarytumėte programėlę';

  @override
  String get invalidAddress => 'Neteisingas adresas';

  @override
  String get transactionSent => 'Operacija išsiųsta';

  @override
  String get transactionReceived => 'Operacija gauta';

  @override
  String get unconfirmed => 'Nepatvirtinta';

  @override
  String get confirmed => 'Patvirtinta';

  @override
  String get unknown => 'Nežinoma';

  @override
  String get burn => 'Sudeginimas';

  @override
  String get settings => 'Nustatymai';

  @override
  String get swaps => 'Keitimai';

  @override
  String get orderId => 'Pavedimo ID';

  @override
  String get receivedAt => 'Gauta';

  @override
  String get sendTransaction => 'Siųsti operaciją';

  @override
  String get status => 'Būsena';

  @override
  String get confirmations => 'Patvirtinimai';

  @override
  String get needed => 'Reikia';

  @override
  String get processing => 'Apdorojama';

  @override
  String get done => 'Atlikta';

  @override
  String get error => 'Klaida';

  @override
  String get details => 'Išsami informacija';

  @override
  String get days => 'Dienos';

  @override
  String get weeks => 'Savaitės';

  @override
  String get amountIsTooSmall => 'Suma per maža';

  @override
  String get deleted => 'Ištrinta';

  @override
  String get delete => 'Ištrinti';

  @override
  String get claimed => 'Atsiimta';

  @override
  String get claim => 'Atsiimti';

  @override
  String get currentBalance => 'Dabartinis likutis';

  @override
  String get addressCopiedToClipboard => 'Adresas nukopijuotas į iškarpinę';

  @override
  String get refund => 'Grąžinimas';

  @override
  String get custom => 'Pasirinktinis';

  @override
  String get spending => 'Išlaidos';

  @override
  String get income => 'Pajamos';

  @override
  String get words => 'žodžiai';

  @override
  String get word => 'Žodis';

  @override
  String get backupWallet => 'Piniginės atsarginė kopija';

  @override
  String get verify => 'Patikrinti';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Neteisingai pasirinkta. Bandykite dar kartą.';

  @override
  String get balance => 'Likutis';

  @override
  String get today => ' šiandien';

  @override
  String get skip => 'Praleisti';

  @override
  String get send => 'Siųsti';

  @override
  String get change => 'pokytis';

  @override
  String get services => 'Paslaugos';

  @override
  String get wallets => 'Piniginės';

  @override
  String get security => 'Sauga';

  @override
  String get logout => 'Atsijungti';

  @override
  String get networkFee => 'Tinklo mokestis';

  @override
  String get failed => 'Nepavyko';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get createWallet => 'Sukurti piniginę';

  @override
  String get dashboards => 'Suvestinės';

  @override
  String get charts => 'Grafikai';

  @override
  String get history => 'istorija';

  @override
  String get transactionDetails => 'Operacijos informacija';

  @override
  String get date => 'Data';

  @override
  String get pending => 'Laukiama';

  @override
  String get origin => 'Šaltinis';

  @override
  String get name => 'Pavadinimas';

  @override
  String get completed => 'Užbaigta';

  @override
  String get instant => 'Akimirksniu';

  @override
  String get openSupportChat => 'Atidaryti pagalbos pokalbį';

  @override
  String get paymentId => 'Mokėjimo ID';

  @override
  String get welcome => 'Sveiki,';

  @override
  String get dailyLimit => 'Dienos limitas';

  @override
  String get recover => 'Atkurti';

  @override
  String get affiliate => 'Partneris';

  @override
  String get share => 'Bendrinti';

  @override
  String get copy => 'Kopijuoti';

  @override
  String get silver => 'Sidabrinis';

  @override
  String get gold => 'Auksinis';

  @override
  String get registered => 'Užregistruota:';

  @override
  String get submit => 'Pateikti';

  @override
  String get affiliateCode => 'Partnerio kodas';

  @override
  String get close => 'Uždaryti';

  @override
  String get insufficientFunds => 'Nepakanka lėšų';

  @override
  String get waiting => 'Laukiama';

  @override
  String get amounts => 'Sumos';

  @override
  String get fees => 'Mokesčiai';

  @override
  String get awaitingPayment => 'Laukiama mokėjimo';

  @override
  String get about => 'Apie ';

  @override
  String get paymentReceived => 'Mokėjimas gautas';

  @override
  String get totalFees => 'Iš viso mokesčių';

  @override
  String get confirmPin => 'Patvirtinti PIN';

  @override
  String get pinsDoNotMatch => 'PIN kodai nesutampa';

  @override
  String get attemptsRemaining => 'liko bandymų';

  @override
  String get support => 'Pagalba';

  @override
  String get price => 'Kaina: ';

  @override
  String get register => 'Registruotis';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Naudotojo vardas';

  @override
  String get payments => 'mokėjimai';

  @override
  String get migrate => 'Perkelti';

  @override
  String get invalidInput => 'Neteisinga įvestis';

  @override
  String get warning => 'Įspėjimas';

  @override
  String get information => 'Informacija';

  @override
  String get fromAsset => 'Iš turto';

  @override
  String get toAsset => 'Į turtą';

  @override
  String get providerFee => 'Teikėjo mokestis';

  @override
  String get networkFee2 => 'Tinklo mokestis';

  @override
  String get minAmount => 'Min. suma';

  @override
  String get price2 => 'Kaina';

  @override
  String get feeRate => 'Mokesčio norma';

  @override
  String get loading => 'Įkeliama...';

  @override
  String get buy => 'Pirkti';

  @override
  String get sell => 'Parduoti';

  @override
  String get deposit => 'Įnešti';

  @override
  String get serviceFee => 'Paslaugos mokestis';

  @override
  String get store => 'Parduotuvė';

  @override
  String get paymentStatus => 'Mokėjimo būsena';

  @override
  String get paid => 'Apmokėta';

  @override
  String get asset => 'Turtas';

  @override
  String get recipient => 'Gavėjas';

  @override
  String get confirmation => 'Patvirtinimas';

  @override
  String get transactionId => 'Operacijos ID';

  @override
  String get copied => 'Nukopijuota';

  @override
  String get blocks => 'blokai';

  @override
  String get purchase => 'Pirkimas';

  @override
  String get purchaseBitcoin => 'Pirkti Bitcoin';

  @override
  String get next => 'Toliau';

  @override
  String get accounts => 'Paskyros';

  @override
  String get searchAction => 'Ieškoti';

  @override
  String get all => 'VISI';

  @override
  String get confirmTransaction => 'Patvirtinti operaciją';

  @override
  String get syncing => 'Sinchronizuojama';

  @override
  String get online => 'Prisijungta';

  @override
  String get offline => 'Neprisijungta';

  @override
  String get transactions => 'Operacijos';

  @override
  String get optional => '(Neprivaloma)';

  @override
  String get recipientAddress => 'Gavėjo adresas';

  @override
  String get variation => 'Pokytis';

  @override
  String get chatWithSupport => 'Rašyti pagalbai';

  @override
  String get id => 'ID';

  @override
  String get from => 'Iš';

  @override
  String get to => 'Į';

  @override
  String get paymentMethod => 'Mokėjimo būdas';

  @override
  String get provider => 'Teikėjas';

  @override
  String get sync => 'Sinchronizuoti';

  @override
  String get min => 'Min.';

  @override
  String get max => 'Maks.';

  @override
  String get amountUseMaximum => 'Naudoti maksimumą';

  @override
  String get serviceFee2 => 'Paslaugos mokestis';

  @override
  String get backupCompleted => 'Atsarginė kopija sukurta';

  @override
  String get waitingForDeposit => 'Laukiama įnašo';

  @override
  String get refundInProgress => 'Vykdomas grąžinimas';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Galioja iki';

  @override
  String get coin => 'Moneta';

  @override
  String get network => 'Tinklas';

  @override
  String get address => 'Adresas';

  @override
  String get memo => 'Pastaba';

  @override
  String get networkFeeUsd => 'Tinklo mokestis USD';

  @override
  String get save => 'Išsaugoti';

  @override
  String get copiedToClipboard => 'Nukopijuota į iškarpinę';

  @override
  String get expired => 'Nebegalioja';

  @override
  String get receiveAddress => 'Gavimo adresas';

  @override
  String get mandatory => '(Privaloma)';

  @override
  String get refreshing => 'Atnaujinama';

  @override
  String get release => 'Atleiskite';

  @override
  String get insufficientBalance => 'Nepakankamas likutis';

  @override
  String get welcomeBack => 'Sveiki sugrįžę';

  @override
  String get forgotPin2 => 'Pamiršote PIN?';

  @override
  String get biometricUnlock => 'Biometrinis atrakinimas';

  @override
  String get createAPin => 'Sukurkite PIN';

  @override
  String get confirmYourPin => 'Patvirtinkite PIN';

  @override
  String get depositAddress => 'Įnešimo adresas';

  @override
  String get rate => 'Kursas';

  @override
  String get marketData => 'Rinkos duomenys';

  @override
  String get swapInitiated => 'Keitimas pradėtas';

  @override
  String get reverse => 'Sukeisti';

  @override
  String get refunded => 'Grąžinta';

  @override
  String get comment => 'Komentaras';

  @override
  String get pleaseEnterAValidAmount => 'Įveskite tinkamą sumą';

  @override
  String get usernameUpdatedSuccessfully => 'Naudotojo vardas atnaujintas!';

  @override
  String get editUsername => 'Redaguoti naudotojo vardą';

  @override
  String get editLightningAddress => 'Redaguoti Lightning adresą';

  @override
  String get pleaseEnterAUsername => 'Įveskite naudotojo vardą.';

  @override
  String get saveChanges => 'Išsaugoti pakeitimus';

  @override
  String get usernameAlreadyExists => 'Toks naudotojo vardas jau yra';

  @override
  String get anErrorOccurredPleaseTryAgain =>
      'Įvyko klaida. Bandykite dar kartą.';

  @override
  String get paymentPending => 'Mokėjimas laukiamas';

  @override
  String get expires => 'Galioja iki';

  @override
  String get description => 'Aprašymas';

  @override
  String get onChainTxid => 'Grandinės TXID';

  @override
  String get paymentHash => 'Mokėjimo maiša';

  @override
  String get sendTx => 'Siųsti TX';

  @override
  String get verifyBackup => 'Patikrinti atsarginę kopiją';

  @override
  String get slow => 'Lėtas';

  @override
  String get fast => 'Greitas';

  @override
  String get edit => 'Redaguoti';

  @override
  String get transactionIdCopied => 'Operacijos ID nukopijuotas';

  @override
  String get quoting => 'Skaičiuojama kaina';

  @override
  String get valuation => 'Vertė';

  @override
  String get allocation => 'Paskirstymas';

  @override
  String get checking => 'Tikrinama...';

  @override
  String get comingSoon2 => 'Netrukus';

  @override
  String get sendTo => 'Siųsti';

  @override
  String get quoteExpired => 'Kainos pasiūlymas nebegalioja';

  @override
  String get account => 'Paskyra';

  @override
  String get actionRequired => 'Reikia veiksmo';

  @override
  String get activeWallet => 'Aktyvi piniginė';

  @override
  String get activity => 'Veikla';

  @override
  String get addressCopied => 'Adresas nukopijuotas';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresai nesutampa! Adresas jūsų Jade įrenginyje nesutampa.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresai nesutampa! Adresas jūsų Ledger įrenginyje nesutampa.';

  @override
  String get addressVerifiedOnJade => 'Adresas patikrintas Jade įrenginyje';

  @override
  String get addressVerifiedOnLedger => 'Adresas patikrintas Ledger įrenginyje';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Kai įrenginys pasirašys operaciją, nuskaitykite jo rodomą pasirašytą QR kodą.';

  @override
  String get appPin => 'Programėlės PIN';

  @override
  String get appearance => 'Išvaizda';

  @override
  String get available => 'Prieinama';

  @override
  String get avg => 'Vid.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Atgal';

  @override
  String get bitcoinAddress => 'Bitcoin adresas';

  @override
  String get bitcoinNetwork => 'Bitcoin tinklas';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning ir Spark';

  @override
  String get blockHeight => 'Bloko aukštis';

  @override
  String get buys => 'Pirkimai';

  @override
  String get changeUnlockCode => 'Keisti atrakinimo kodą';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Pasirinkite, kurias pinigines įtraukti į ataskaitą.';

  @override
  String get claimDeposit => 'Atsiimti įnašą';

  @override
  String get clear => 'Išvalyti';

  @override
  String get confirmClaim => 'Patvirtinti atsiėmimą';

  @override
  String get connectSign => 'Prijungti ir pasirašyti';

  @override
  String get continueLabel => 'Tęsti';

  @override
  String get createdAt => 'Sukurta';

  @override
  String get creatingWallet => 'Kuriama piniginė...';

  @override
  String get currentWallet => 'Dabartinė piniginė';

  @override
  String get darkMode => 'Tamsus režimas';

  @override
  String get deselectAll => 'Atžymėti viską';

  @override
  String get destinationNetwork => 'Paskirties tinklas';

  @override
  String get displayCurrency => 'Rodoma valiuta';

  @override
  String get electrumNode => 'Bitcoin serveris';

  @override
  String get encrypted => 'Užšifruota';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Įsitikinkite, kad mazgas veikia. Netinkami mazgai gali rodyti neteisingus likučius.';

  @override
  String get enterAmount => 'Įveskite sumą.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Įveskite $assetCode adresą';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Įveskite PIN Jade įrenginyje...';

  @override
  String get errorLoadingUtxos => 'Nepavyko įkelti monetų';

  @override
  String get errorLoadingData => 'Klaida įkeliant duomenis';

  @override
  String get errorLoadingPriceData => 'Klaida įkeliant kainų duomenis';

  @override
  String get export => 'Eksportuoti';

  @override
  String get exportPeriod => 'Laikotarpis';

  @override
  String get exportPeriodAllTime => 'Visas laikas';

  @override
  String get exportPeriodThisYear => 'Šie metai';

  @override
  String get exportPeriodLastYear => 'Praėję metai';

  @override
  String get exportPeriodLast90Days => 'Paskutinės 90 dienų';

  @override
  String get exportOrientationOnly =>
      'Ši ataskaita skirta tik asmeninei orientacijai. Tai nėra mokesčių dokumentas, ji gali būti neišsami arba netiksli.';

  @override
  String get exportActivitySubtitle =>
      'PDF ataskaita arba CSV lentelė apie jūsų piniginės, investavimo ir prognozių veiklą';

  @override
  String get exportTransactionsSheetTitle => 'Eksportuoti operacijas';

  @override
  String get exported => 'Eksportuota';

  @override
  String get failedToGetAddress => 'Nepavyko gauti adreso';

  @override
  String get failedToLoadUtxos => 'Nepavyko įkelti monetų';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Greičiau yra brangiau, lėčiau yra pigiau, bet užtrunka ilgiau.';

  @override
  String get feeRate2 => 'Mokesčio norma';

  @override
  String get hlMarketInvestCta => 'Investuoti';

  @override
  String get financials => 'Finansai';

  @override
  String get createAccount => 'Sukurti paskyrą';

  @override
  String get startTaglineLead => 'Pokyčiai prasideda nuo ';

  @override
  String get startTaglineAccent => 'jūsų.';

  @override
  String get goBack => 'Grįžti';

  @override
  String get gotIt => 'Supratau';

  @override
  String get howItWorks2 => 'Kaip tai veikia';

  @override
  String get importSignedFile => 'Importuoti pasirašytą failą';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importuokite pasirašytą failą atgal iš SD kortelės.';

  @override
  String get incorrectPin => 'Neteisingas PIN';

  @override
  String get inputsOutputs => 'Įvestys / išvestys';

  @override
  String get insufficientBalanceForFees => 'Nepakanka likučio mokesčiams';

  @override
  String get invalidAddressOrAmount => 'Neteisingas adresas arba suma';

  @override
  String get liquidity => 'LIKVIDUMAS';

  @override
  String get lastUpdated => 'Paskutinį kartą atnaujinta';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Paskutinis bandymas. Piniginė bus ištrinta.';

  @override
  String get lightMode => 'Šviesus režimas';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Įkelkite failą į pasirašymo įrenginį ir patvirtinkite operaciją.';

  @override
  String get mustBe6Digits => 'Turi būti 6 skaitmenys';

  @override
  String get netFlow => 'Grynasis srautas';

  @override
  String get networkSpeed => 'Tinklo greitis';

  @override
  String get feeEstimateUnavailable =>
      'Mokesčio įvertinimas negalimas. Bandykite dar kartą arba nustatykite savo mokestį.';

  @override
  String get feeRatesStale =>
      'Dabartinės mokesčių normos šiuo metu negalimos. Tai naujausi įvertinimai.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Išplėstiniai';

  @override
  String customFeeActive(String rate) {
    return 'Pasirinktinis mokestis: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pasirinkta $count monetų',
      many: 'Pasirinkta $count monetos',
      few: 'Pasirinktos $count monetos',
      one: 'Pasirinkta $count moneta',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Siųsti';

  @override
  String get coinSelectionEstimatedFee => 'Numatomas mokestis';

  @override
  String get coinSelectionEnough =>
      'Pakanka mokėjimui ir tinklo mokesčiui padengti.';

  @override
  String get coinSelectionNotEnough =>
      'Kol kas nepakanka. Pasirinkite daugiau monetų.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatinis pasirinkimas parenka monetas už jus.';

  @override
  String get coinSelectionDrainHint =>
      'Kiekviena pasirinkta moneta bus išsiųsta visa.';

  @override
  String get noUtxosAvailable => 'Nėra prieinamų monetų';

  @override
  String get noActiveWalletFound => 'Aktyvi piniginė nerasta.';

  @override
  String get noPriceDataForThisRange => 'Šiam laikotarpiui kainų duomenų nėra';

  @override
  String get noResults => 'Rezultatų nėra';

  @override
  String get noTransactionSelected => 'Nepasirinkta jokia operacija';

  @override
  String get noTransactionsToExport => 'Nėra operacijų eksportuoti';

  @override
  String get noWalletSelected => 'Nepasirinkta jokia piniginė';

  @override
  String get nodeId => 'Mazgo ID';

  @override
  String get notAvailable => 'Negalima';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Leidžiamos tik mažosios raidės, skaičiai ir \"._-\".';

  @override
  String get out => 'Išeina';

  @override
  String get overview => 'Apžvalga';

  @override
  String get pasteSignedTransactionHere =>
      'Įklijuokite pasirašytą operaciją čia...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Įklijuokite pasirašytą operaciją žemiau ir pateikite.';

  @override
  String get pleaseEnterAWalletName => 'Įveskite piniginės pavadinimą';

  @override
  String get pleaseEnterAnAddress => 'Įveskite adresą.';

  @override
  String get pleaseSetUpYourPinFirst => 'Pirmiausia nustatykite PIN';

  @override
  String get popular => 'Populiarūs';

  @override
  String get preferences => 'Nuostatos';

  @override
  String get preimage => 'Pradinis vaizdas';

  @override
  String get private => 'Privatu';

  @override
  String get receiveBitcoin => 'Gauti Bitcoin';

  @override
  String get refunding => 'Grąžinama';

  @override
  String get refundingDeposit => 'Grąžinamas įnašas';

  @override
  String get rename => 'Pervadinti';

  @override
  String get renameWallet => 'Pervadinti piniginę';

  @override
  String get requirements => 'Reikalavimai:';

  @override
  String get scan => 'Skenuoti';

  @override
  String get scanSignedQr => 'Skenuoti pasirašytą QR';

  @override
  String get seeAll => 'Rodyti viską';

  @override
  String get selectAll => 'Pažymėti viską';

  @override
  String get selectADateRange => 'Pasirinkite datų intervalą.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Pasirinkite teisingą žodį kiekvienai pozicijai';

  @override
  String get sells => 'Pardavimai';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Pasirašyta operacija nesutampa su originalia. Saugumo sumetimais transliavimas nutrauktas.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Parodykite šį QR kodą pasirašymo įrenginiui ir leiskite jam nuskaityti visus kadrus.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Pasirašykite operaciją išoriniu įrankiu arba įrenginiu.';

  @override
  String get sparkTransfer => 'Spark pervedimas';

  @override
  String get split => 'Padalyti';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Bakstelėkite žemiau, kad prijungtumėte. Jei reikės, būsite paprašyti atidaryti Bitcoin programėlę.';

  @override
  String get technicalDetails => 'Techninė informacija';

  @override
  String get timestamp => 'Laiko žyma';

  @override
  String get total => 'Iš viso';

  @override
  String get totalFee => 'Bendras mokestis';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Prieinama $amount';
  }

  @override
  String get trackAddress => 'Stebėti adresą';

  @override
  String get trading => 'Investavimas';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Įjunkite Jade ir įjunkite Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Neatsiimtas įnašas';

  @override
  String get verifyYourBackup => 'Patikrinkite atsarginę kopiją';

  @override
  String get verifyOnJade => 'Patikrinti Jade įrenginyje';

  @override
  String get verifyOnLedger => 'Patikrinti Ledger įrenginyje';

  @override
  String get verifying => 'Tikrinama...';

  @override
  String get viewInMempool => 'Žiūrėti Mempool';

  @override
  String get viewOnSparkScan => 'Žiūrėti Spark Scan';

  @override
  String get volume => 'Apyvarta';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Piniginė sukurta';

  @override
  String get walletName => 'Piniginės pavadinimas';

  @override
  String get watchOnly => 'Tik stebėjimas';

  @override
  String get withdraw => 'Išimti';

  @override
  String get youReceive => 'Gausite';

  @override
  String get youSend => 'Siunčiate';

  @override
  String get k10Min => '~10 min.';

  @override
  String get k30Min => '~30 min.';

  @override
  String get k60Min => '~60 min.';

  @override
  String get predictions => 'Prognozės';

  @override
  String get enterPinToContinue => 'Įveskite PIN, kad tęstumėte';

  @override
  String get verifyYourIdentity => 'Patvirtinkite tapatybę';

  @override
  String get restoreSecretsTitle => 'Atkurkite pinigines šiame telefone';

  @override
  String get restoreSecretsBody =>
      'Dėl saugumo jūsų piniginės raktas lieka senajame telefone, todėl jis nebuvo perkeltas kartu su duomenimis. Atkurkite kiekvieną piniginę, kad tęstumėte čia.';

  @override
  String get restoreNeedsRecovery => 'Reikia atkurti';

  @override
  String get restoreWalletRestored => 'Atkurta';

  @override
  String get restoreEnterPhrase => 'Įveskite atkūrimo frazę';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Šie žodžiai atitinka $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Šie žodžiai priklauso kitai piniginei. Patikrinkite juos ir bandykite dar kartą.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName neturi išsaugoto patikrinimo. Šiais žodžiais Bitcoin tinkle laikoma $amount. Naudoti juos šiai piniginei?';
  }

  @override
  String get restoreBalanceUnknown => 'nežinoma suma';

  @override
  String get restoreAddAsNewWallet => 'Pridėti kaip naują piniginę';

  @override
  String get restoreUseLegacyCopy => 'Naudoti išsaugotą atkūrimo kopiją';

  @override
  String restoreUsePasskey(String account) {
    return 'Naudoti $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute nepavyko atkurti šios piniginės su $account. Bandykite dar kartą.';
  }

  @override
  String get restoreUsePhraseInstead => 'Naudoti 12 žodžių';

  @override
  String get restoreStartFresh => 'Pradėti iš naujo';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Įrašykite $word, kad pašalintumėte visas pinigines iš šio telefono.';
  }

  @override
  String get restoreStartFreshWord => 'IŠTRINTI';

  @override
  String get restoreWalletsAction => 'Atkurti pinigines';

  @override
  String get seedUnavailableBanner =>
      'Šią piniginę reikia atkurti šiame telefone.';

  @override
  String get seedUnavailableAction => 'Atkurti';

  @override
  String get storageUnavailableTitle =>
      'Kute šiuo metu negali pasiekti saugios telefono saugyklos.';

  @override
  String get storageUnavailableBody =>
      'Jūsų piniginės saugios. Bandykite vėl po akimirkos.';

  @override
  String get storageUnavailableRetry => 'Bandyti dar kartą';

  @override
  String get pinSheetLocked =>
      'Per daug neteisingų PIN. Kute laikinai užrakinta.';

  @override
  String get changePinBlocked =>
      'Kute negali pakeisti PIN, kol piniginės nepavyksta nuskaityti. Bandykite vėliau.';

  @override
  String get backupDoneDeviceBound =>
      '12 žodžių leidžia atkurti šią piniginę naujame telefone. Telefono atsarginės kopijos ir perkėlimai neperkelia piniginės rakto.';

  @override
  String get walletsShowQr => 'Rodyti QR kodą';

  @override
  String get seedHiddenWhileRecording =>
      'Atkūrimo frazė paslėpta, kol įrašomas ekranas.';

  @override
  String get seedScreenshotWarning =>
      'Padarėte atkūrimo frazės ekrano kopiją. Ištrinkite ją iš nuotraukų, kad piniginė būtų saugi.';

  @override
  String lockedForTime(String time) {
    return 'Užrakinta $time';
  }

  @override
  String get customFee => 'Pasirinktinis mokestis';

  @override
  String get setLabel => 'Nustatyti';

  @override
  String get standard => 'Standartinis';

  @override
  String get sendRouteDetails => 'Maršruto informacija';

  @override
  String get sendRouteDetailsSubtitle =>
      'Kas perveda pinigus ir kur jie keliauja';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset $network tinkle';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Kuriame tinkle yra šis adresas?';

  @override
  String get sendTapToChoose => 'Bakstelėkite, kad pasirinktumėte';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Ši piniginė gali siųsti tik Bitcoin.';

  @override
  String get sendWhereTo => 'Kur siųsti?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Tinklo mokestis: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Šį kodą galima apmokėti tik iš išlaidų piniginės.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Šis adresas yra kitame tinkle. Toliau pasirinkite kuriame.';

  @override
  String get hwUnsignedTransactionCopied =>
      'Nepasirašyta operacija nukopijuota';

  @override
  String get hwApproveOnLedger => 'Patvirtinkite Ledger įrenginyje';

  @override
  String get hwApproveOnJade => 'Patvirtinkite Jade įrenginyje';

  @override
  String get hwOtherWaysToSign => 'Kiti pasirašymo būdai';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Išsaugokite nepasirašytos operacijos failą SD kortelėje arba įrenginio atmintyje.';

  @override
  String get hwSaveUnsignedTransaction => 'Išsaugoti nepasirašytą operaciją';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Nukopijuokite nepasirašytą operaciją ir įklijuokite ją į pasirašymo įrankį.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopijuoti nepasirašytą operaciją';

  @override
  String get hwNerdFormat => 'Formatas';

  @override
  String get hwNerdSize => 'Dydis';

  @override
  String hwNerdBytes(String count) {
    return '$count B';
  }

  @override
  String get hwNerdFingerprint => 'Piniginės kontrolinis kodas';

  @override
  String get hwNerdUnsignedTransaction => 'Nepasirašyta operacija';

  @override
  String get qrHavingTroubleScanning => 'Nepavyksta nuskaityti?';

  @override
  String get qrCouldNotBuild => 'Nepavyko sukurti šios operacijos QR kodo.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Ši operacija per didelė vienam QR kodui. Perjunkite į Animuotą, ir pasirašymo įrenginys pats nuskaitys visus $count kadrus.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Ši operacija per didelė vienam QR kodui. Naudokite Animuotą.';

  @override
  String get sendApproveOnYourDeviceNext => 'Toliau patvirtinsite įrenginyje';

  @override
  String get sendPreparingTransaction => 'Ruošiama operacija…';

  @override
  String get sendDetectedLightningPayment => 'Lightning mokėjimas';

  @override
  String get sendDetectedLightningAddress => 'Lightning adresas';

  @override
  String get sendVerifiedByBranta => 'Patvirtinta Branta';

  @override
  String get sendBrantaTampered =>
      'Branta praneša, kad šis adresas buvo pakeistas. Prieš siųsdami pasitikrinkite jį su gavėju.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin adresas';

  @override
  String get sendDetectedSpendingWalletAddress => 'Išlaidų piniginės adresas';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum tipo adresas';

  @override
  String get sendDetectedSolanaAddress => 'Solana adresas';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet dabar rodoma su kitomis jūsų piniginėmis.';
  }

  @override
  String get sendCouldNotSend =>
      'Nepavyko išsiųsti. Lėšos liko jūsų piniginėje.';

  @override
  String get sendCouldNotComplete =>
      'Nepavyko užbaigti siuntimo. Prieš bandydami dar kartą, patikrinkite veiklą.';

  @override
  String get sendCouldNotEstimateFee =>
      'Nepavyko įvertinti mokesčio. Bandykite dar kartą.';

  @override
  String get sendCouldNotPrepare =>
      'Nepavyko paruošti mokėjimo. Patikrinkite sumą ir adresą, tada bandykite dar kartą.';

  @override
  String get scanCouldNotRead =>
      'Nepavyko nuskaityti kodo. Bandykite dar kartą.';

  @override
  String get scanSecretRefused =>
      'Šis kodas panašus į atkūrimo frazę arba privatųjį raktą, o ne į adresą. Laikykite jį privačiai.';

  @override
  String get walletImportCouldNotImport =>
      'Nepavyko importuoti šios piniginės. Bandykite dar kartą.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Nepavyko atsiimti šio išėmimo. Bandykite dar kartą.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Nepavyko nuskaityti failo. Pasirinkite pasirašytos operacijos failą ir bandykite dar kartą.';

  @override
  String get hwCouldNotSignWithJade =>
      'Nepavyko pasirašyti su Jade. Patikrinkite įrenginį ir bandykite dar kartą.';

  @override
  String get jadeErrorWrongDevice =>
      'Šis Jade nėra susietas su šia pinigine. Niekas nepasirašyta. Prijunkite susietą Jade arba susiekite šį iš naujo atnaujinę piniginės pagrindinį kontrolinį kodą.';

  @override
  String get medium => 'Vidutinis';

  @override
  String get claimFeeWarning => 'Mokestis viršija pusę įnašo vertės';

  @override
  String get claimFeeExceedsDeposit => 'Mokestis viršija įnašo vertę';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Kils';

  @override
  String get downLabel => 'Kris';

  @override
  String get backUpBannerTitle => 'Sukurkite piniginės atsarginę kopiją';

  @override
  String get backUpBannerSubtitle => 'Jei pamestumėte telefoną';

  @override
  String get backUpBannerAction => 'Sukurti kopiją';

  @override
  String get cancelOrder => 'Atšaukti pavedimą';

  @override
  String get requestRefund => 'Prašyti grąžinimo';

  @override
  String get unspent => 'NEPANAUDOTA';

  @override
  String get scanQrCode => 'Skenuoti QR kodą';

  @override
  String get importFile => 'Importuoti failą';

  @override
  String get confirmImport => 'Patvirtinti importą';

  @override
  String get openBitcoinApp => 'Atidarykite Bitcoin programėlę';

  @override
  String get addWallet => 'Pridėti paskyrą';

  @override
  String get recoveryPhrase => 'Atkūrimo frazė';

  @override
  String get qrError => 'QR klaida';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Būdas';

  @override
  String get payout => 'Išmoka';

  @override
  String get maxSlippage => 'Maks. slydimas';

  @override
  String get tapToRetry => 'Bakstelėkite, kad bandytumėte vėl';

  @override
  String get resolved => 'Išspręsta';

  @override
  String get bid => 'Pirkimo kaina';

  @override
  String get ask => 'Pardavimo kaina';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Klaida: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Jūsų Ledger prijungtas, bet Bitcoin programėlė dar neatidaryta.\\n\\nAtidarykite Bitcoin programėlę Ledger įrenginyje, tada bakstelėkite Bandyti dar kartą.';

  @override
  String get selectWalletType => 'Pasirinkite piniginės tipą';

  @override
  String get chooseDeviceForXpub =>
      'Pasirinkite įrenginį, kuris sugeneravo šį xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Prisijungti prie $device per Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Nuskaitykite Bitcoin adreso QR kodą';

  @override
  String get findBitcoinAddressToTrack =>
      'Raskite Bitcoin adresą, kurį norite stebėti.';

  @override
  String get tapToScanQrCode =>
      'Bakstelėkite žemiau, kad nuskaitytumėte QR kodą.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Įklijuokite Bitcoin adresą iš iškarpinės';

  @override
  String get searchPredictions => 'Ieškoti prognozių...';

  @override
  String get labelOptional => 'Žyma (neprivaloma)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Prijungti Jade';

  @override
  String get connectLedger => 'Prijungti Ledger';

  @override
  String get target => 'Tikslas';

  @override
  String get attention => 'Dėmesio';

  @override
  String get sdCard => 'SD kortelė';

  @override
  String get utxoDust => 'Dulkės';

  @override
  String get coinMapAgeTitle => 'Amžius';

  @override
  String get coinMapAgeDay => 'Mažiau nei diena';

  @override
  String get coinMapAgeMonth => 'Mažiau nei mėnuo';

  @override
  String get coinMapAgeYear => 'Mažiau nei metai';

  @override
  String get coinMapAgeOlder => 'Daugiau nei metai';

  @override
  String coinMapDustLegend(String sats) {
    return 'Dulkės iki $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Dulkių monetos';

  @override
  String get coinMapSmallCoins => 'Mažesnės monetos';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count val.';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d.';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count mėn.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count m.';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nesutampa. Įveskite dar kartą.';

  @override
  String get referrerFriendInvitedYou => 'Jus pakvietė draugas';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Pakvieskite daugiau draugų ($count) ir uždirbkite $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Prijunkite įrenginį dar kartą';

  @override
  String get restoreAddAddressAgainRow => 'Pridėkite adresą dar kartą';

  @override
  String get restoreImportWalletAgainRow => 'Importuokite piniginę dar kartą';

  @override
  String removeWalletTitle(String name) {
    return 'Pašalinti $name iš šio telefono?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Jūsų bitcoin lieka įrenginyje. Galite jį vėl pridėti bet kada.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute nebe rodys šios piniginės. Niekas neišleidžiama ir neperkeliama.';

  @override
  String get removeWalletTrackedBody =>
      'Kute nebe stebės šio adreso. Niekas neišleidžiama ir neperkeliama.';

  @override
  String get removeWalletHotBody =>
      'Ją susigrąžinti galėsite tik su jos atkūrimo fraze. Įsitikinkite, kad ją užsirašėte.';

  @override
  String get removeWalletPasskeyBody =>
      'Vėliau galėsite ją vėl pridėti su paskyra, kuria ją sukūrėte.';

  @override
  String get removeWalletAction => 'Pašalinti';

  @override
  String get forgotPinTitle => 'Pamiršote PIN?';

  @override
  String get forgotPinBody =>
      'Vėl pridėkite ją su prieigos raktu arba 12 žodžių.';

  @override
  String get forgotPinAction => 'Pašalinti ir pradėti iš naujo';

  @override
  String get walletTypeHardware => 'Aparatinė piniginė';

  @override
  String get walletTypeViewOnly => 'Tik peržiūra';

  @override
  String get walletTypeTracked => 'Stebimas adresas';

  @override
  String get walletTypeBitcoin => 'Bitcoin piniginė';

  @override
  String get walletTypeKute => 'Kute piniginė';

  @override
  String get walletPublicKey => 'Piniginės viešasis raktas';

  @override
  String get walletPublicKeyShowFull => 'Rodyti visą raktą';

  @override
  String get sparkRecoveryNote =>
      'Spark yra greitas sluoksnis virš Bitcoin, kuriame Kute laiko jūsų likutį. Jį valdote tik jūs. Įprasta Bitcoin piniginė iš šių žodžių šio likučio nerodys. Atkurkite juos piniginėje, kuri palaiko Spark, pavyzdžiui, Kute, Wallet of Satoshi arba Breez Glow.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Niekam neatskleiskite šių žodžių. Kas juos turi, gali paimti viską, kas yra šioje piniginėje.';

  @override
  String get viewOnlyWalletTitle => 'Tik peržiūros piniginė';

  @override
  String get seedWordsViewOnlyNote =>
      'Ši piniginė skirta tik peržiūrai. Jos raktų šiame telefone nėra, todėl nėra atkūrimo frazės, kurią būtų galima parodyti.';

  @override
  String get exportCollectingActivity => 'Renkama jūsų veikla';

  @override
  String get exportBuildingReport => 'Kuriama ataskaita';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Pagalbos informacija ir techninės parinktys';

  @override
  String get settingsServerDefault => 'Numatytasis';

  @override
  String get settingsServerCustom => 'Pasirinktinis';

  @override
  String get settingsServerCustomSubtitle => 'Jūsų serveris';

  @override
  String get settingsMoreServers => 'Daugiau serverių';

  @override
  String get settingsServerAddress => 'Serverio adresas';

  @override
  String get settingsServerAddressExample =>
      'Pavyzdžiui, electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Įveskite serverio adresą, pvz., electrum.example.com:50002, arba https adresą.';

  @override
  String get importScanQrDescription =>
      'Nuskaitykite įrenginyje rodomą QR kodą';

  @override
  String get importFileDescription => 'Įkelkite įrenginio eksportuotą failą';

  @override
  String get importPasteDescription => 'Įklijuokite raktą čia';

  @override
  String get importPasteHint => 'Įklijuokite viešąjį raktą iš įrenginio';

  @override
  String get importKeyLooksGood => 'Atrodo tinkamai';

  @override
  String get importCustomPath => 'Pasirinktinis';

  @override
  String get importWhereIsQr => 'Kur rasti QR kodą?';

  @override
  String get scannerKeepInFrame => 'Laikykite kodą rėmelyje';

  @override
  String get trackAddressPasteHint => 'Įklijuokite Bitcoin adresą';

  @override
  String get trackAddressWatchOnlyNote =>
      'Galite stebėti šį adresą, bet negalite iš jo siųsti.';

  @override
  String get trackAddressHeroTitle => 'Stebėkite Bitcoin adresą';

  @override
  String get trackAddressHeroSubtitle =>
      'Matykite jo likutį ir veiklą Kute programėlėje.';

  @override
  String get settingsBackupAndRecovery => 'Atsarginė kopija ir atkūrimas';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Peržiūrėti atkūrimo frazę';

  @override
  String get recoveryPhraseCopied =>
      'Atkūrimo frazė nukopijuota. Iškarpinė bus išvalyta po 60 sekundžių.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Nepavyko parodyti $walletName atkūrimo frazės. Bandykite dar kartą.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Nepavyko įkelti atkūrimo frazės. Bandykite dar kartą.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Įveskite PIN, kad peržiūrėtumėte atkūrimo frazę';

  @override
  String get recoveryPhraseInvalid =>
      'Šie žodžiai nesudaro tinkamos atkūrimo frazės. Patikrinkite kiekvieną žodį ir bandykite dar kartą.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Įveskite atkūrimo frazę, kad susigrąžintumėte piniginę.';

  @override
  String get recoveryPhraseSectionLabel => 'Atkūrimo frazė';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Jūsų piniginė nerasta. Bandykite dar kartą arba prisijunkite su savo 12 žodžių.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Šios piniginės atidaryti nepavyko. Bandykite dar kartą arba prisijunkite su savo 12 žodžių.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Piniginė nerasta. Prisijunkite su savo 12 žodžių.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Atrakinti naudojant $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Paruoškite piniginę';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute naudoja $method jūsų piniginei apsaugoti. Nieko užsirašyti nereikia.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Naudoti $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Jūsų prisijungimas išsaugomas su $account. Išlaikykite šią paskyrą ir naujame telefone vėl galėsite prisijungti.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple paskyra';

  @override
  String get passkeyChoiceGoogleAccount => 'Google paskyra';

  @override
  String get passkeyChoiceCancelled => 'Sąranka atšaukta. Niekas nesukurta.';

  @override
  String get passkeyBackupSyncing => 'Sinchronizuojama atsarginė kopija…';

  @override
  String get passkeyFinishBackupTitle => 'Užbaikite šios piniginės išsaugojimą';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Išsaugomas pavadinimas, ne privatieji raktai';

  @override
  String get passkeyFinishBackupBody =>
      'Patvirtinkite savo slaptažodžio raktu, kad būtų išsaugotas šios piniginės pavadinimas ir naujas telefonas ją rastų. Jūsų privatieji raktai niekada nebendrinami.';

  @override
  String get passkeyFinishBackupFailed =>
      'Nepavyko išsaugoti šios piniginės pavadinimo. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get passkeyCreateNewTitle => 'Slaptažodžio raktas nerastas';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nieko nesukurta. Sukurti naują slaptažodžio raktą šiai piniginei naudojant $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Sukurti naują slaptažodžio raktą';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Nepavyko nustatyti $method. Jūsų piniginė sukurta su atkūrimo žodžiais.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'piršto atspaudą';

  @override
  String get biometricFaceUnlock => 'veido atpažinimą';

  @override
  String get confirmationAddressTracked => 'Adresas pridėtas';

  @override
  String get errorCopyCreateWallet =>
      'Nepavyko sukurti piniginės. Bandykite dar kartą.';

  @override
  String get errorCopySetPin => 'Nepavyko išsaugoti PIN. Bandykite dar kartą.';

  @override
  String get errorCopyUnlock => 'Nepavyko atrakinti Kute. Bandykite dar kartą.';

  @override
  String get errorCopyRecoverWallet =>
      'Nepavyko atkurti šios piniginės. Patikrinkite žodžius ir bandykite dar kartą.';

  @override
  String get errorCopyImportWallet =>
      'Nepavyko pridėti šios piniginės. Bandykite dar kartą.';

  @override
  String get errorCopyTrackAddress =>
      'Nepavyko pridėti šio adreso. Bandykite dar kartą.';

  @override
  String get errorCopyReadFile =>
      'Nepavyko nuskaityti failo. Bandykite dar kartą.';

  @override
  String get errorCopyExport =>
      'Nepavyko sukurti ataskaitos. Bandykite dar kartą.';

  @override
  String get errorCopyChangePin =>
      'Nepavyko atnaujinti PIN. Bandykite dar kartą.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute nepavyko išsaugoti šios piniginės šiame telefone. Niekas neištrinta. Bandykite dar kartą.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Šis maršrutas laikinai negalimas. Bandykite vėliau.';

  @override
  String get pleaseSetUpPINFirst => 'Pirmiausia nustatykite PIN';

  @override
  String connectingToDevice(String device) {
    return 'Jungiamasi prie $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Nepavyko gauti piniginės duomenų.';

  @override
  String get enterPINOnJadeDevice => 'Įveskite PIN Jade įrenginyje...';

  @override
  String get orderCancelled => 'Pavedimas atšauktas';

  @override
  String get cannotSellTokenUnavailable =>
      'Negalima parduoti: žetono ID nepasiekiamas';

  @override
  String soldShares(String shares, String outcome) {
    return 'Parduota $outcome: $shares vnt.';
  }

  @override
  String get loadingAccount => 'Įkeliama jūsų paskyra...';

  @override
  String get outcomeNotAvailable => 'Šia baigtimi dar negalima prekiauti.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Pavedimas pateiktas: $outcome, $shares vnt.';
  }

  @override
  String get tradingUnavailableRegion =>
      'Prekyba ribojama regione, kuriame, atrodo, yra jūsų interneto ryšys. Jei esate ne ten, patikrinkite VPN nustatymus.';

  @override
  String get ohlcOpen => 'Atidarymas: ';

  @override
  String get ohlcHigh => 'Aukščiausia: ';

  @override
  String get ohlcLow => 'Žemiausia: ';

  @override
  String get ohlcClose => 'Uždarymas: ';

  @override
  String get ok => 'Gerai';

  @override
  String get betaSurveyTitle => 'Papasakokite apie save';

  @override
  String get betaSurveySubtitle =>
      'Tai padeda mums pritaikyti Kute tokiems žmonėms kaip jūs. Visiškai neprivaloma.';

  @override
  String get betaSurveyGender => 'LYTIS';

  @override
  String get betaSurveyMale => 'Vyras';

  @override
  String get betaSurveyFemale => 'Moteris';

  @override
  String get betaSurveyAge => 'AMŽIAUS GRUPĖ';

  @override
  String get betaSurveyContinue => 'Tęsti';

  @override
  String get betaSurveySkip => 'Praleisti šį žingsnį';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimali suma vienam pavedimui: $amount.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimali suma vienam pavedimui: $amount.';
  }

  @override
  String get cashAppWaitingPayment => 'Laukiama jūsų mokėjimo';

  @override
  String get cashAppScanInvoice =>
      'Arba nuskaitykite sąskaitą bet kuria Lightning pinigine.';

  @override
  String get cashAppCopyInvoice => 'Kopijuoti sąskaitą';

  @override
  String get cashAppInvoiceCopied => 'Sąskaita nukopijuota';

  @override
  String get cashAppWaitingForApp => 'Laukiama Cash App';

  @override
  String get cashAppOpenAgain => 'Vėl atidaryti Cash App';

  @override
  String get cashAppRefundNote => 'Jei jau sumokėjote, suma bus grąžinta.';

  @override
  String get cashAppPaymentWindowEnded => 'Mokėjimo laikas baigėsi';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Mokėjimo laikas baigėsi. Tikrinama galutinė būsena.';

  @override
  String get cashAppCheckStatus => 'Tikrinti būseną';

  @override
  String get cashAppCreateNewPurchase => 'Sukurti naują pirkimą';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Ankstesnis pirkimas lieka Veikloje. Bet koks jau išsiųstas mokėjimas vis tiek bus sekamas.';

  @override
  String get cashAppCancelPurchase => 'Atšaukti pirkimą';

  @override
  String get cashAppCancelPurchaseTitle => 'Atšaukti šį pirkimą?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Sąskaita pašalinama iš Veiklos ir pagal ją nieko daugiau nelaukiama. Atšaukite tik tuo atveju, jei dar neišsiuntėte mokėjimo Cash App programėlėje. Jau išsiųstas mokėjimas vis tiek ateis.';

  @override
  String get cashAppKeepPurchase => 'Palikti';

  @override
  String get cashAppPurchaseCancelled => 'Pirkimas atšauktas';

  @override
  String get cashAppInvoice => 'Cash App sąskaita';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin nupirktas';

  @override
  String get cashAppDollarsPurchased => 'Doleriai nupirkti';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Nepavyko gauti $name gavimo adreso. Bandykite dar kartą.';
  }

  @override
  String get openCashApp => 'Atidaryti Cash App';

  @override
  String get purchaseProcessing => 'Apdorojamas jūsų pirkimas...';

  @override
  String get purchaseFailed => 'Pirkimas nepavyko';

  @override
  String get tryAgain => 'Bandyti dar kartą';

  @override
  String get shareLink => 'Bendrinti';

  @override
  String get deletePayLink => 'Ištrinti';

  @override
  String get receiveInto => 'Gauti į';

  @override
  String get receiveScanOrShareSubtitle =>
      'Nuskaitykite arba bendrinkite šį kodą, kad gautumėte mokėjimą.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sinchronizuojama piniginė. Adresas netrukus pasirodys.';

  @override
  String get receiveBeneficiary => 'Gavėjas';

  @override
  String get receiveFailedToGetRate => 'Nepavyko gauti kurso';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Tinklo klaida. Bakstelėkite, kad bandytumėte vėl.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Jūsų Prognozių paskyra dar ruošiama. Bandykite vėl po akimirkos.';

  @override
  String get receiveConnectionFailed => 'Prisijungti nepavyko.';

  @override
  String get receiveAuthenticationFailed => 'Tapatybės patvirtinimas nepavyko.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Nepavyko patikrinti adreso Jade įrenginyje.';

  @override
  String get receivePickANewHandle =>
      'Pasirinkite naują vardą, kurį žmonės naudos jums mokėdami.';

  @override
  String get receiveQrFormatUnified => 'Bendras';

  @override
  String get receiveQrFormatBitcoinOnly => 'Tik Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Tik Lightning';

  @override
  String get receiveQrCodeLabel => 'QR kodas';

  @override
  String get receiveCopyAndPaste => 'Kopijuoti ir įklijuoti';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Pasirašymas atšauktas arba nepavyko.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Patikrinkite, ar ši informacija sutampa su rodoma įrenginyje.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Siunčiama $amount $unit Bitcoin adresu $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Naudojate QR PIN? Pirmiausia atrakinkite Jade čia';

  @override
  String get receiveConnecting => 'Jungiamasi...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Prieš patvirtindami patikrinkite adresą ir sumą Jade ekrane.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Prieš patvirtindami patikrinkite adresą ir sumą Ledger ekrane.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Šiame išėmimo prašyme nėra prieinamo likučio.';

  @override
  String get receiveLightningWithdrawal => 'Lightning išėmimas';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Ši išėmimo nuoroda jau panaudota.';

  @override
  String get receiveWithdrawalLinkExpired => 'Ši išėmimo nuoroda nebegalioja.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Nepavyko pasiekti išėmimo paslaugos. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get receiveNoQrCodeFoundInImage =>
      'Šiame paveikslėlyje QR kodo nerasta.';

  @override
  String get receiveCameraUnavailable => 'Kamera nepasiekiama';

  @override
  String get receiveProcessing => 'Apdorojama...';

  @override
  String get receiveGallery => 'Galerija';

  @override
  String get walletsSpendingAccountSection => 'Išlaidų paskyra';

  @override
  String get walletsHardwareWalletsSection => 'Aparatinės piniginės';

  @override
  String get walletsWatchAnAddressSection => 'Stebėti adresą';

  @override
  String get walletsBank => 'Bankas';

  @override
  String get walletsBankConnectionsComingSoon => 'Banko jungtys. Netrukus.';

  @override
  String get walletsExchange => 'Birža';

  @override
  String get walletsExchangeImportComingSoon => 'Importas iš biržos. Netrukus.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Netrukus.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Netrukus.';

  @override
  String get walletsSoon => 'Netrukus';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Nepavyko prisijungti prie jūsų $device.';
  }

  @override
  String get walletsConnectionFailed => 'Prisijungti nepavyko';

  @override
  String get walletsAuthenticationFailed => 'Tapatybės patvirtinimas nepavyko';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Atrakinkite Jade ir eikite į Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Naudojate QR PIN? Pirmiausia atrakinkite Jade čia';

  @override
  String get walletsJadeQrAppearScan =>
      'Jade ekrane pasirodys QR kodas. Bakstelėkite žemiau, kad jį nuskaitytumėte.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return '$device įrenginyje eikite į Export Xpub ir parodykite QR kodą.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Bakstelėkite žemiau, kad nuskaitytumėte QR kodą iš įrenginio.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Įjunkite Jade ir įsitikinkite, kad įjungtas Bluetooth.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Bakstelėkite žemiau, kad prisijungtumėte. Kai Jade paprašys, įveskite PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Visiškai uždarykite Ledger Live kompiuteryje ir telefone.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Įjunkite ir atrakinkite Ledger įrenginį.';

  @override
  String get walletsAdvanced => 'Išplėstiniai';

  @override
  String get walletsAddressType => 'Adreso tipas';

  @override
  String get walletsAddressTypeHelper =>
      'Dauguma šiuolaikinių piniginių naudoja Native SegWit. Keiskite tik tada, jei to prašo jūsų įrenginys.';

  @override
  String get walletsDerivationPath => 'Išvedimo kelias';

  @override
  String get walletsUsingCustomPathWarning =>
      'Naudojamas pasirinktinis kelias. Įsitikinkite, kad jis atitinka jūsų aparatinę piniginę.';

  @override
  String get walletsConnect => 'Prijungti';

  @override
  String get walletsImportXpubExplainer =>
      'Prijunkite įrenginį, kad importuotumėte jo viešąjį raktą. Kute gali rodyti likučius ir gauti lėšas, o jūsų raktai lieka įrenginyje.';

  @override
  String get walletsInvalidKeyHint =>
      'Tai dar neatrodo kaip tinkamas viešasis raktas';

  @override
  String get walletsInvalidAddressHint =>
      'Tai dar neatrodo kaip tinkamas Bitcoin adresas';

  @override
  String get walletsOtherWaysToImport => 'Kiti importavimo būdai';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Įjunkite Jade ir atrakinkite jį PIN kodu.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Įsitikinkite, kad Bluetooth įjungtas abiejuose įrenginiuose.';

  @override
  String get walletsFixKeepJadeClose => 'Laikykite Jade arti telefono.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Uždarykite Ledger Live kompiuteryje ir telefone.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Atrakinkite Ledger ir atidarykite Bitcoin programėlę.';

  @override
  String get walletsTryAgain => 'Bandyti dar kartą';

  @override
  String get walletsSupportedModels => 'Palaikomi modeliai';

  @override
  String walletsExportWalletToFile(String device) {
    return '$device įrenginyje eksportuokite piniginę į failą (SD kortelę arba atmintį).';
  }

  @override
  String get walletsTapToImportFile =>
      'Bakstelėkite žemiau, kad importuotumėte failą.';

  @override
  String get walletsTrackedAddress => 'Stebimas adresas';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Šiai piniginei atkūrimo frazė neišsaugota.';

  @override
  String get walletsNoAddressStored => 'Šiai piniginei adresas neišsaugotas.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Saugu bendrinti. Kas tai turi, gali matyti šios piniginės likutį ir istoriją, bet negali išleisti lėšų.';

  @override
  String get walletsNoXpubStored => 'Šiai piniginei xpub neišsaugotas.';

  @override
  String get walletsXpubSafeToShare =>
      'Saugu bendrinti su tik stebėjimo programėlėmis. Nesuteikia teisės išleisti lėšų.';

  @override
  String get accountName => 'Paskyros pavadinimas';

  @override
  String get walletsCheckingYourDevice => 'Tikrinamas jūsų įrenginys…';

  @override
  String get walletsNotAvailableOnDevice => 'Šiame įrenginyje negalima.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nėra atkūrimo frazės, kurią reikėtų tvarkyti.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Vietoj to užsirašysite 12 žodžių atkūrimo frazę.';

  @override
  String get walletsShown12WordsWarning =>
      'Jums bus parodyta 12 žodžių atkūrimo frazė. Kas ją turi, gali pasiekti jūsų piniginę. Užsirašykite ją ir laikykite saugioje vietoje.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Bendrinkite savo kodą ir uždirbkite iki $rate to, ką Kute uždirba iš jūsų pakviestų draugų.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Bendrinkite savo kodą ir uždirbkite dalį to, ką Kute uždirba iš jūsų pakviestų draugų.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Naudoju Kute. Prisijunk per mano nuorodą ir gauk $discount nuolaidą Kute mokesčiams: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Naudoju Kute. Prisijunk per mano nuorodą: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Naudoju Kute. Prisijunk su mano kodu $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Naudoju Kute. Prisijunk su mano kodu $code ir gauk $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Patvirtinkite draugo kvietimą ir gaukite $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Patvirtinkite draugo kvietimą.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Jei jus pakvietė draugas, įveskite jo kodą ir gaukite $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Jei jus pakvietė draugas, įveskite jo kodą.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Kvieskite draugus ir uždirbkite dalį to, ką Kute iš jų uždirba.';

  @override
  String get accountCouldntLoadEarnData => 'Nepavyko įkelti Uždarbio duomenų';

  @override
  String get accountTryAgain => 'Bandyti dar kartą';

  @override
  String get accountCopyLink => 'Kopijuoti nuorodą';

  @override
  String get accountLinkCopied => 'Nuoroda nukopijuota';

  @override
  String get accountCodeCopied => 'Kodas nukopijuotas';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Naudoju Kute. Prisijunk per mano nuorodą ir gauk $discount nuolaidą Kute mokesčiams: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Naudoju Kute. Prisijunk su mano kodu $code ir gauk $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String get accountPendingPayout => 'Laukiama išmoka';

  @override
  String get accountPaidToDate => 'Išmokėta iki šiol';

  @override
  String get accountEarnings => 'Uždarbis';

  @override
  String get accountNotEnoughDataYet => 'Kol kas nepakanka duomenų';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d.';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate, kai draugų: $count';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Kol draugai yra su jumis, jie gauna $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Uždirbkite $rate draugų mokesčių';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Jie gauna $discount nuolaidą Kute mokesčiams';
  }

  @override
  String get referralShareInvite => 'Bendrinti kvietimą';

  @override
  String get referralFriendsJoined => 'Prisijungę draugai';

  @override
  String get referralYourRate => 'Jūsų tarifas';

  @override
  String get referralTopRate => 'Jūsų tarifas didžiausias';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count draugų',
      many: '$count draugo',
      few: '$count draugai',
      one: '$count draugas',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Bendrinkite savo nuorodą';

  @override
  String get referralStepShareLine =>
      'Nusiųskite draugams savo nuorodą ar kodą.';

  @override
  String get referralStepJoin => 'Jie prisijungia ir prekiauja';

  @override
  String referralStepEarn(String rate) {
    return 'Uždirbate $rate jų mokesčių';
  }

  @override
  String get accountPayments => 'Mokėjimai';

  @override
  String get accountYourFriends => 'Jūsų draugai';

  @override
  String accountUserNumber(int number) {
    return 'Naudotojas Nr. $number';
  }

  @override
  String get accountGotAFriendsCode => 'Turite draugo kodą?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Įveskite jį, kad draugas gautų atlygį, o jūs gautumėte $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Įveskite jį, kad draugas gautų atlygį.';

  @override
  String get accountCodeHint => 'KODAS';

  @override
  String get accountApplyCode => 'Pritaikyti kodą';

  @override
  String accountCodeApplied(String discount) {
    return 'Kodas pritaikytas. Dabar gaunate $discount nuolaidą Kute mokesčiams.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kodas pritaikytas.';

  @override
  String get accountCodeDoesntExist => 'Tokio kodo nėra.';

  @override
  String get accountFriendCodeAlreadySet => 'Jau turite nustatytą draugo kodą.';

  @override
  String get accountCodeEntryClosed => 'Kodą galima įvesti tik per 7 dienas.';

  @override
  String get accountCantUseOwnCode => 'Negalite naudoti savo kodo.';

  @override
  String get accountSomethingWentWrong =>
      'Kažkas nepavyko. Bandykite dar kartą.';

  @override
  String get accountFollowSystemTheme => 'Pagal sistemos temą';

  @override
  String get accountThemeMatchesDevice => 'Tema atitinka jūsų įrenginį';

  @override
  String get accountPreparingExport => 'Ruošiamas eksportas...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Įkeliama $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Piniginė $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Nepavyko pasiekti $input. Patikrinkite serverį ir prievadą arba pasirinkite iš anksto nustatytą serverį.';
  }

  @override
  String get accountWallet => 'Piniginė';

  @override
  String get accountHardwareWallets => 'Aparatinės piniginės';

  @override
  String get accountWatchOnly => 'Tik stebėjimas';

  @override
  String get accountOpenPositions => 'Atviros pozicijos';

  @override
  String get accountSpendableBalance => 'Išleidžiamas likutis';

  @override
  String get betCouldNotLoadTopic =>
      'Nepavyko įkelti šios temos. Patraukite žemyn, kad bandytumėte vėl.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Šioje temoje šiuo metu nėra atvirų rinkų.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimali suma – $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limitinis';

  @override
  String get betLimitPrice => 'Limito kaina';

  @override
  String betMarketPrice(String price) {
    return 'Rinkos $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Gali būti įvykdytas iš karto jūsų arba geresne kaina. Neįvykdyti vienetai lieka Atviruose pavedimuose, kol bus įvykdyti arba atšaukti.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Pateikti $amount limitą už $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Skirti $amount: $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Skirti $amount';
  }

  @override
  String get betPredictionPlaced => 'Prognozė pateikta';

  @override
  String get betCouldNotPlacePrediction => 'Nepavyko pateikti prognozės';

  @override
  String get betFundsSafeRetryOrClose =>
      'Jūsų lėšos saugios. Bandykite dar kartą arba uždarykite. Niekas neužstrigo.';

  @override
  String get betPlacingOrder => 'Pateikiamas pavedimas';

  @override
  String get betSendingBitcoin => 'Siunčiamas bitcoin';

  @override
  String get betContactingPolymarket => 'Jungiamasi prie Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Perjunkite į išlaidų piniginę';

  @override
  String get betAddSpendingWallet => 'Pridėkite išlaidų piniginę';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Prognozės pateikiamos iš išlaidų piniginės. Dabartinė paskyra skirta tik pasirašymui ir negali pateikti pavedimų.';

  @override
  String get betNeedSpendingWallet =>
      'Prognozėms pateikti reikia išlaidų piniginės. Aparatinės, tik stebėjimo ir stebimų adresų paskyros negali pasirašyti pavedimų.';

  @override
  String get betSwitchWallet => 'Keisti piniginę';

  @override
  String get betCreateSpendingWallet => 'Sukurti išlaidų piniginę';

  @override
  String betYesPrice(String price) {
    return 'Taip $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ne $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Pateikiamas pavedimas...';

  @override
  String get betCurrentValue => 'Dabartinė vertė';

  @override
  String betPercentChance(String percent) {
    return '$percent% tikimybė';
  }

  @override
  String get betShares => 'Vienetai';

  @override
  String get betInvested => 'Investuota';

  @override
  String betEndsDate(String date) {
    return 'Baigiasi $date';
  }

  @override
  String get betNoHistoryYet => 'Istorijos dar nėra';

  @override
  String get betClosingConditions => 'Uždarymo sąlygos';

  @override
  String get betMarketCategory => 'Rinka';

  @override
  String get betLiveUpper => 'TIESIOGIAI';

  @override
  String get betVersus => 'prieš';

  @override
  String get betEndsIn => 'Baigiasi po';

  @override
  String get betYesChance => 'Taip tikimybė';

  @override
  String get betAwaitingLiquidity => 'Dar neatidaryta';

  @override
  String get betNoPricesYet => 'Kainų dar nėra';

  @override
  String get betTapMarketToPredict => 'Bakstelėkite rinką, kad prognozuotumėte';

  @override
  String get betMarketsSuffix => 'rinkos';

  @override
  String get betNo => 'Ne';

  @override
  String get betDraw => 'Lygiosios';

  @override
  String get bet24hVolume => '24 val. apyvarta';

  @override
  String get betTotalVolume => 'Bendra apyvarta';

  @override
  String get betLiquidity => 'Likvidumas';

  @override
  String get betMarketInfo => 'Rinkos informacija';

  @override
  String get betLivestream => 'Tiesioginė transliacija';

  @override
  String get betAbout => 'Apie';

  @override
  String get betResolution => 'Išsprendimas';

  @override
  String get betMarketCreated => 'Rinka sukurta';

  @override
  String get betTradingIsOpen => 'Prekyba atidaryta';

  @override
  String get betTradingActive => 'Prekyba vyksta';

  @override
  String get betBuyAndSellShares => 'Pirkite ir parduokite vienetus';

  @override
  String get betMarketCloses => 'Rinka užsidaro';

  @override
  String get betDateTbd => 'Data bus patikslinta';

  @override
  String get betWinnersPaid => 'Laimėtojams išmokama \$1.00 už vienetą';

  @override
  String get betGroupMoneyline => 'Nugalėtojas';

  @override
  String get betGroupSpread => 'Fora';

  @override
  String get betGroupTotals => 'Daugiau/mažiau';

  @override
  String get betGroupProps => 'Kitos prognozės';

  @override
  String get betGroupOther => 'Kita';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitinis pardavimas pateiktas už $price. Neįvykdytus vienetus sekite Atviruose pavedimuose.';
  }

  @override
  String get betPositionSold => 'Pozicija parduota';

  @override
  String get betCouldNotSell => 'Nepavyko parduoti';

  @override
  String get betSharesSafeRetryOrClose =>
      'Jūsų vienetai saugūs. Bandykite dar kartą arba uždarykite. Niekas neužstrigo.';

  @override
  String get betSellAt => 'Parduoti už';

  @override
  String betSharesCount(String count) {
    return '$count vnt.';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Vid. $avg  ·  Dabar $now';
  }

  @override
  String get betSellingEllipsis => 'Parduodama...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Parduoti už $price · limitas';
  }

  @override
  String get betPlaceLimit => 'Nustatyti limito kainą';

  @override
  String get sellNow => 'Parduoti dabar';

  @override
  String get betPositionCleared => 'Pozicija išvalyta';

  @override
  String get predictDustSellError =>
      'Šios baigties niekas nebeperka. Jos kaina faktiškai \$0, todėl šių vienetų parduoti negalima. Kai rinka bus išspręsta, galėsite išvalyti poziciją.';

  @override
  String get betAlreadyClaimedRefreshing => 'Jau atsiimta. Atnaujinama…';

  @override
  String get betClaimNothingHeld =>
      'Jau parduota arba atsiimta. Iš šios prognozės nebėra ką atsiimti.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket dar registruoja šį rezultatą. Jūsų $amount atsiimti galėsite po kelių minučių.';
  }

  @override
  String get betNoPayout => 'Išmokos nėra';

  @override
  String betClaimAmount(String amount) {
    return 'Atsiimti $amount';
  }

  @override
  String get betClearPosition => 'Išvalyti poziciją';

  @override
  String get betOpenOrders => 'Atviri pavedimai';

  @override
  String get betLoadingEllipsis => 'Įkeliama…';

  @override
  String get betNoRestingOrders =>
      'Laukiančių pavedimų nėra.\nČia matysite savo limitinius pavedimus.';

  @override
  String get betCouldNotCancel => 'Nepavyko atšaukti. Bandykite dar kartą.';

  @override
  String get betBuyUpper => 'PIRKTI';

  @override
  String get betSellUpper => 'PARDUOTI';

  @override
  String get betOrder => 'Pavedimas';

  @override
  String get betLimitPending => 'Limitas · laukiama';

  @override
  String betExecutesAt(String price) {
    return 'Įvykdoma už $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Perka, kai kaina nukrenta iki $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Perka, kai kaina pasiekia $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Parduoda, kai kaina pakyla iki $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Parduoda, kai kaina pasiekia $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Pirkti $count vnt. · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Parduoti $count vnt. · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return 'Įvykdyta $percent%, sutapo iš dalies';
  }

  @override
  String get betRestingBuyNote =>
      'Laukia knygoje. Jūsų pozicijose nepasirodys, kol nebus įvykdytas.';

  @override
  String get betRestingSellNote =>
      'Laukia knygoje. Jūsų vienetai laikomi, kol bus įvykdytas.';

  @override
  String get betRoutingToBitcoinWallet =>
      'Nukreipiama į jūsų Bitcoin piniginę…';

  @override
  String betEndsCountdown(String time) {
    return 'BAIGIASI $time';
  }

  @override
  String get depositToPickerTitle => 'Įnešti į';

  @override
  String get depositPickHowYouWantToPay => 'Pasirinkite, kaip norite mokėti.';

  @override
  String get homeNavConversionStarted => 'Konvertavimas pradėtas';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning arba Spark adresas';

  @override
  String get sendAutoSwapFromBitcoin => 'Iš jūsų Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adresas neatpažintas';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Pasirinkite tinklą sąraše, kad tęstumėte';

  @override
  String get sendOtherCrypto => 'Kitos kriptovaliutos';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kur turi nukeliauti pinigai?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Ruošiant pasikeitė piniginė. Bakstelėkite Bandyti dar kartą, kad operacija būtų paruošta dabartinei piniginei.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Ši suma mažesnė už tinklo minimumą grandinės operacijai. Bandykite didesnę sumą arba pasirinkite mažesnį mokestį.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Nepakanka likučio sumai ir tinklo mokesčiui padengti. Sumažinkite sumą arba bakstelėkite 100%, kad išsiųstumėte viską.';

  @override
  String get sendFeeChangedTryAgain =>
      'Nuo peržiūros tinklo mokestis pasikeitė. Lėšos liko jūsų piniginėje. Bandykite dar kartą, kad pamatytumėte naują sumą.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Paskirties adresas neteisingas.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Ši piniginė siunčia Bitcoin grandinėje. Kad mokėtumėte Lightning, perjunkite į išlaidų piniginę.';

  @override
  String get sendFromPickerTitle => 'Siųsti iš';

  @override
  String get sendHowMuchBitcoin => 'Kiek Bitcoin?';

  @override
  String get sendHowMuch => 'Kiek?';

  @override
  String get sendWhereShouldItLand => 'Kur tai turi nukeliauti?';

  @override
  String get sendReview => 'Peržiūra';

  @override
  String get sendConfirmTheDetails => 'Patvirtinkite informaciją.';

  @override
  String get sendSign => 'Pasirašyti';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Pasirašykite operaciją savo įrenginyje.';

  @override
  String get sendCalculatingEllipsis => 'Skaičiuojama…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Dabartinė kaina · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Dabartinė kaina · $provider · mokestis $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Prieinama · $balance';
  }

  @override
  String get sendEstimatedTime => 'Numatomas laikas';

  @override
  String get sendNetworkSpeed => 'Tinklo greitis';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Reikia ₿$needed · turite ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Suma per maža siuntimui grandinėje. Padidinkite sumą.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Suma mažesnė už tinklo minimumą. Padidinkite sumą.';

  @override
  String get sendDestinationAddressIsInvalid =>
      'Paskirties adresas neteisingas.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Maršruto mokestis';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Šis mokėjimo prašymas palaiko tik Lightning. Kad sumokėtumėte, perjunkite į piniginę, palaikančią Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Įklijuokite Bitcoin adresą';

  @override
  String get sendPasteAddressOrLightning =>
      'Įklijuokite adresą arba @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Ši piniginė siunčia Bitcoin grandinėje. Kad mokėtumėte Lightning, perjunkite į išlaidų piniginę.';

  @override
  String get sendSendingEllipsis => 'Siunčiama…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Lėšos iš piniginės išeina iš karto';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Kuriama nepasirašyta operacija…';

  @override
  String get sendCouldntPrepareTheTransaction => 'Nepavyko paruošti operacijos';

  @override
  String get sendUnknownError => 'Nežinoma klaida';

  @override
  String get sendSendFailed => 'Siuntimas nepavyko';

  @override
  String get sendReadyToSend => 'Paruošta siųsti';

  @override
  String get sendSteps => 'Žingsniai';

  @override
  String get sendProgress => 'Eiga';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Neuždarykite programėlės, kol tai baigsis.';

  @override
  String get activityTracked => 'Stebima';

  @override
  String get activitySignerDevices => 'Pasirašymo įrenginiai';

  @override
  String get activityNoAccountsMatchAction =>
      'Šį veiksmą atitinkančių paskyrų nėra.';

  @override
  String get activityUtxos => 'Monetos';

  @override
  String get activityBitcoinWaiting => 'Laukiantis Bitcoin';

  @override
  String get activityTapToAddToWallet =>
      'Bakstelėkite, kad pridėtumėte į piniginę';

  @override
  String get activityDepositWaiting => 'Įnašas laukia';

  @override
  String get activityTapToAddToBalance =>
      'Bakstelėkite, kad pridėtumėte jį prie likučio';

  @override
  String get activityAddingToBalance => 'Pridedama prie likučio…';

  @override
  String depositStatusConfirming(String current) {
    return 'Tvirtinama · $current iš 3';
  }

  @override
  String get depositStatusWaitingFee => 'Laukiama mažesnio mokesčio';

  @override
  String get depositStatusFailed => 'Dar nepavyko pridėti';

  @override
  String get depositAutoAfterConfirmations =>
      'Pridedama automatiškai, dažnai per kelias minutes ir ne vėliau kaip po 3 patvirtinimų. Nuo pirmo patvirtinimo galbūt galėsite atsiimti anksčiau, sumokėję mokestį.';

  @override
  String get activityClaimNowAvailable => 'Galima atsiimti dabar';

  @override
  String get depositReasonFeeHigh =>
      'Pridėjimo mokestis šiuo metu neįprastai didelis. Jis bus pridėtas automatiškai, kai mokestis sumažės, arba galite jį atsiimti dabar.';

  @override
  String get depositReasonFailed =>
      'Dar nepavyko pridėti. Bandykite dar kartą.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Atsiimti dabar · $fee mokestis';
  }

  @override
  String get depositFeeToClaimNow => 'Mokestis už atsiėmimą dabar';

  @override
  String get depositWaitForLowerFee => 'Palaukti mažesnio mokesčio';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount laukia, kol bus pridėta prie likučio';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Patvirtinkite iki $fee mokestį';
  }

  @override
  String get depositClaimFailedTitle => 'Nepavyko pridėti jūsų bitcoin';

  @override
  String get activityAddToWallet => 'Pridėti į piniginę';

  @override
  String get activityArriving => 'Atkeliauja';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current iš 3 patvirtinimų';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current iš 3 patvirtinimų. Jūsų bitcoin bus galima naudoti po trečiojo, dažnai anksčiau.';
  }

  @override
  String get activityFeeLimit => 'Mokesčio limitas';

  @override
  String activityUpToAmount(String amount) {
    return 'Iki $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Apskaičiuojamas, kai pridedate';

  @override
  String get activityBitcoinAdded => 'Bitcoin pridėtas į piniginę';

  @override
  String get activityBitcoinAddedPending =>
      'Gali praeiti kelios minutės, kol jis atsiras likutyje.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Šiam bitcoin pridėti reikia $amount tinklo mokesčio, o tai viršija jūsų limitą. Padidinkite limitą skiltyje Išplėstiniai ir bandykite dar kartą.';
  }

  @override
  String get receiveMoreOptions => 'Daugiau parinkčių';

  @override
  String get investingTrailingStop => 'Slankusis stop';

  @override
  String get receiveCreateRequest => 'Sukurti prašymą';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Siųskite USDC Polygon tinkle. Gavus jie konvertuojami į bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Siųskite USDC Polygon tinkle.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Priimami ir per tiltą perkelti USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Grąža';

  @override
  String get activityNetworkFee => 'Tinklo mokestis';

  @override
  String get activityOtherOutputs => 'Kiti';

  @override
  String get activityNeedsAttention => 'Reikia dėmesio';

  @override
  String get activityStatusCode => 'Būsenos kodas';

  @override
  String get activityNoLongerTracked => 'Nebestebima';

  @override
  String get activityLegacyOrderNote =>
      'Kute nebepalaiko šio teikėjo, todėl šis pavedimas neatnaujinamas. Rodoma paskutinė Kute matyta būsena.';

  @override
  String get activityTrackExchange => 'Sekti šį keitimą';

  @override
  String get activityViewOnBlockchain => 'Žiūrėti blokų grandinėje';

  @override
  String get searchIdlePrompt =>
      'Ieškokite operacijų, Prognozių ir Investavimo';

  @override
  String get searchInvestingMarket => 'Investavimo rinka';

  @override
  String get searchCryptoMarkets => 'Kriptovaliutų rinkos';

  @override
  String get activitySender => 'Siuntėjas';

  @override
  String get depositAddFailed =>
      'Nepavyko pridėti šio bitcoin į piniginę. Bandykite dar kartą.';

  @override
  String get receiveRequestFailed =>
      'Nepavyko sukurti mokėjimo prašymo. Bandykite dar kartą.';

  @override
  String get receiveDepositAddressFailed =>
      'Nepavyko sukurti įnešimo adreso. Bandykite dar kartą.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Kitos monetos gali ateiti tik į išlaidų piniginę. Perjunkite į ją ir bandykite dar kartą.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Ši moneta ir tinklas įnašams dar negalimi. Pasirinkite kitą.';

  @override
  String get activityStables => 'Stabilios';

  @override
  String get activityBitcoinWallet => 'Bitcoin piniginė';

  @override
  String get activityNoBalancesYet => 'Likučių dar nėra';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monetų',
      many: '$count monetos',
      few: '$count monetos',
      one: '$count moneta',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'tiesioginė linija';

  @override
  String get activityToday => 'Šiandien';

  @override
  String get activityYesterday => 'Vakar';

  @override
  String activityRowBought(String name) {
    return 'Nupirkta · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Parduota · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Laimėta · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Pralaimėta · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prognozė · $name';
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
    return 'Sumažinta · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likviduota · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'į: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'iš: $name';
  }

  @override
  String get activityRowDeposit => 'Įnešimas';

  @override
  String get activityRowWithdraw => 'Išėmimas';

  @override
  String get activityNoTransactionsYet => 'Operacijų dar nėra';

  @override
  String get activityDollar => 'Doleris';

  @override
  String get activityBlock => 'Blokas';

  @override
  String get activityTxHash => 'Tx maiša';

  @override
  String get activityOnChain => 'Grandinėje';

  @override
  String get activityAwaitingDeposit => 'Laukiama įnašo';

  @override
  String get activityDepositReceived => 'Įnašas gautas';

  @override
  String get activityApproved => 'Patvirtinta';

  @override
  String get activityProcessingEllipsis => 'Apdorojama…';

  @override
  String get usdAccountTab => 'Doleriai';

  @override
  String activityFromAmount(String amount) {
    return 'iš $amount';
  }

  @override
  String get activityUnclaimed => 'Neatsiimta';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Jūsų piniginė';

  @override
  String get activityReference => 'Nuoroda';

  @override
  String get activityDepositNetwork => 'Įnešimo tinklas';

  @override
  String get activityReceiveNetwork => 'Gavimo tinklas';

  @override
  String get activityWithdrawalAddress => 'Išėmimo adresas';

  @override
  String get activityExchangeId => 'Keitimo ID';

  @override
  String get activityInvoicePaidByCashApp => 'Sąskaitą apmokėjo Cash App';

  @override
  String get activityDeliveredTo => 'Pristatyta į';

  @override
  String get activityRefundAddress => 'Grąžinimo adresas';

  @override
  String get predictionsCryptoMarkets => 'Kriptovaliutų rinkos';

  @override
  String get activitySettling => 'Atsiskaitoma';

  @override
  String get activitySettled => 'Atsiskaityta';

  @override
  String activityAmountProfit(String amount) {
    return '$amount pelnas';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount nuostolis';
  }

  @override
  String get activitySharesLowercase => 'vnt.';

  @override
  String get activityTrade => 'Sandoris';

  @override
  String get activityOutcome => 'Baigtis';

  @override
  String get activityBacked => 'Palaikyta';

  @override
  String get activityProfit => 'Pelnas';

  @override
  String get activityLoss => 'Nuostolis';

  @override
  String get activityValueThen => 'Vertė tada';

  @override
  String get activityChangeSince => 'Pokytis nuo tada';

  @override
  String get activityNerdData => 'Techniniai duomenys';

  @override
  String activityInputIndex(String index) {
    return 'Įvestis Nr. $index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Išvestis Nr. $index';
  }

  @override
  String get activityOnChainDeposit => 'Įnašas grandinėje';

  @override
  String get predictOrderBookUnavailable => 'Pavedimų knyga nepasiekiama';

  @override
  String predictTradeYes(String price) {
    return 'Taip $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Ne $price';
  }

  @override
  String get predictInfoTab => 'Informacija';

  @override
  String get predictNewsTab => 'Naujienos';

  @override
  String get predictEndDate => 'Pabaigos data';

  @override
  String get predictTbd => 'Bus patikslinta';

  @override
  String get predictPayoutPerShare => '\$1.00 / vnt.';

  @override
  String get predictJustNow => 'ką tik';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'prieš $minutes min.';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'prieš $hours val.';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'prieš $days d.';
  }

  @override
  String get predictNoCommentsYet => 'Komentarų dar nėra';

  @override
  String get predictAnonymousUser => 'Anonimas';

  @override
  String get betPlacedJustNow => 'pateikta ką tik';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'pateikta prieš $minutes min.';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'pateikta prieš $hours val.';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'pateikta prieš $days d.';
  }

  @override
  String get polyChartBought => 'Nupirkta';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change per $span';
  }

  @override
  String get betTbd => 'Bus patikslinta';

  @override
  String get betClosed => 'Uždaryta';

  @override
  String get betNow => 'Dabar';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Prognozių piniginė dar neparuošta. Bandykite vėl po akimirkos.';

  @override
  String get homeNavPredictionsBalance => 'Prognozių likutis';

  @override
  String get homeNavMasterFingerprint => 'Pagrindinis kontrolinis kodas';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Įklijuokite 8 simbolių aparatinės piniginės kontrolinį kodą. Jį rasite įrenginio nustatymuose arba tapatybės meniu.';

  @override
  String get homeNavDerivationPath => 'Išvedimo kelias';

  @override
  String get homeNavEnter8HexCharacters =>
      'Įveskite 8 šešioliktainius simbolius';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Turi būti lygiai 8 šešioliktainiai simboliai (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Banko sąskaita';

  @override
  String get homeNavPredictionsUnavailableHere => 'Prognozės čia negalimos';

  @override
  String get hwScanningForDevices => 'Ieškoma įrenginių...';

  @override
  String get hwNoDevicesFound => 'Įrenginių nerasta';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rasta $count įrenginių',
      many: 'Rasta $count įrenginio',
      few: 'Rasti $count įrenginiai',
      one: 'Rastas $count įrenginys',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Ieškoma $brand įrenginių...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return '$brand įrenginių nerasta';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Įsitikinkite, kad Jade įjungtas ir jame įjungtas Bluetooth.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Įsitikinkite, kad Ledger atrakintas ir jame įjungtas Bluetooth.';

  @override
  String get hwJadeDevice => 'Jade įrenginys';

  @override
  String get hwLedgerDevice => 'Ledger įrenginys';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animuotas';

  @override
  String get qrModeStatic => 'Statinis';

  @override
  String get qrSingleCode => 'Vienas QR kodas';

  @override
  String qrDensityBytes(int bytes) {
    return 'Tankis: $bytes B';
  }

  @override
  String qrFrameCount(int count) {
    return 'QR kodų: $count';
  }

  @override
  String get milestones => 'Pasiekimai';

  @override
  String get milestoneFirstSatTitle => 'Jūsų pirmasis sat';

  @override
  String get milestoneFirstSatSubtitle => 'Gavote pirmąjį bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Jūsų likutis viršijo 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Jūsų likutis viršijo 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Pirmasis Lightning mokėjimas';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Pirmą kartą sumokėjote per Lightning.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Pirmasis taupymo įnašas';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Atlikote pirmąjį taupymo įnašą.';

  @override
  String get milestoneFirstPredictionTitle => 'Pirmoji prognozė';

  @override
  String get milestoneFirstPredictionSubtitle => 'Pateikėte pirmąją prognozę.';

  @override
  String get milestoneFirstWinTitle => 'Pirmoji laiminga prognozė';

  @override
  String get milestoneFirstWinSubtitle =>
      'Jūsų pirmoji prognozė atnešė išmoką.';

  @override
  String get accountYourCode => 'Jūsų kodas';

  @override
  String get revealYourRecoveryPhrase => 'Parodyti atkūrimo frazę';

  @override
  String get recoveryPhraseTitle => 'Atkūrimo frazė';

  @override
  String get writeTheseDown => 'Užsirašykite juos';

  @override
  String wordsInOrderWarning(int count) {
    return 'Žodžių: $count, iš eilės. Kas juos turi, valdo jūsų piniginę.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Užsirašiau savo atkūrimo frazę.';

  @override
  String get selectWallet => 'Pasirinkite piniginę';

  @override
  String get couldNotLoadRecoveryPhrase => 'Nepavyko įkelti atkūrimo frazės.';

  @override
  String get settingsSupportAndFeedback => 'Pagalba ir atsiliepimai';

  @override
  String get settingsRateTheApp => 'Įvertinti programėlę';

  @override
  String get settingsLeaveAReview => 'Palikti atsiliepimą';

  @override
  String get getHelpFromKuteTeam => 'Gaukite pagalbą iš Kute komandos';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Atrakinti su Face ID arba Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Bendrinti naudojimo analitiką';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Padėkite tobulinti Kute duomenimis apie tai, kaip naudojate programėlę';

  @override
  String get settingsPickLightOrDarkBelow =>
      'Žemiau pasirinkite šviesią arba tamsią';

  @override
  String get settingsReferralProgram => 'Rekomendacijų programa';

  @override
  String get hubReferrals => 'Rekomendacijos';

  @override
  String get hubReferralsSubtitle => 'Kvieskite draugus';

  @override
  String get hubSupportSubtitle => 'Gaukite pagalbą';

  @override
  String get hubSettingsSubtitle => 'Sauga ir kita';

  @override
  String get settingsEarnAShareOfFees =>
      'Uždirbkite dalį to, ką Kute uždirba iš jūsų draugų';

  @override
  String get settingsExportTransactions => 'Eksportuoti operacijas';

  @override
  String get settingsGeneratingReport => 'Kuriama ataskaita';

  @override
  String get settingsDone => 'Atlikta';

  @override
  String get autoLock => 'Automatinis užrakinimas';

  @override
  String get autoLockImmediately => 'Iš karto';

  @override
  String get autoLockAfterOneMinute => 'Po 1 minutės';

  @override
  String get autoLockAfterFiveMinutes => 'Po 5 minučių';

  @override
  String get changePinEnterCurrent => 'Įveskite dabartinį PIN';

  @override
  String get changePinCreateNew => 'Sukurkite 6 skaitmenų PIN';

  @override
  String get changePinConfirmNew => 'Patvirtinkite 6 skaitmenų PIN';

  @override
  String get settingsCustomElectrumNode => 'Pasirinktinis Bitcoin serveris';

  @override
  String get maximumClaimFee => 'Maksimalus atsiėmimo mokestis';

  @override
  String get maximumClaimFeeExplanation =>
      'Nustatykite, kiek daugiausia gali kainuoti šis atsiėmimas, sats. Tai mokesčio limitas, ne patvirtinimo greitis. Jei reikalingas mokestis didesnis, atsiėmimas bus sustabdytas.';

  @override
  String get depositActionWalletChanged =>
      'Piniginė pasikeitė. Atidarykite įnašą iš naujo, kad tęstumėte.';

  @override
  String get depositActionBusy => 'Šiam įnašui jau vykdomas veiksmas.';

  @override
  String get depositActionWalletUnavailable =>
      'Piniginė neparuošta. Atrakinkite programėlę, palaukite akimirką ir bandykite dar kartą.';

  @override
  String get depositActionInvalidDeposit =>
      'Nepavyko nuskaityti šio įnašo. Atnaujinkite ir bandykite dar kartą.';

  @override
  String get depositActionImmature => 'Šis įnašas vis dar laukia patvirtinimų.';

  @override
  String get depositActionRefundInProgress =>
      'Šiam įnašui jau vykdomas grąžinimas.';

  @override
  String get depositActionInvalidFee =>
      'Maksimalus atsiėmimo mokestis turi būti didesnis už nulį ir mažesnis už įnašą.';

  @override
  String get depositAlreadyReceived =>
      'Šis įnašas jau gautas. Atnaujinamas jūsų likutis.';

  @override
  String get depositNoLongerPending =>
      'Šis įnašas nebelaukiamas. Atnaujinama jo būsena.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Pasiūlyta pagal paskutinį $sats sats įvertinimą, su nedidele atsarga.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Paskutinis atsiėmimo įvertinimas buvo $sats sats, o tai sunaudotų visą šį įnašą. Galite palaukti mažesnių mokesčių arba jį grąžinti.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Jūsų atsiėmimas galėjo būti pateiktas. Tikrinama įnašo būsena.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin išsiųstas';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Gavėjas: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Piniginės atsarginė kopija sukurta';

  @override
  String get confirmationPinUpdated => 'PIN atnaujintas';

  @override
  String get confirmationWalletRecovered => 'Piniginė atkurta';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Išsiųsta į $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Perkelta į $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Iškeista į $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Pavedimas įvykdytas';

  @override
  String get confirmationWinningsClaimed => 'Laimėjimas atsiimtas';

  @override
  String get guardQuoteRejected =>
      'Nepavyko patikrinti šio pervedimo, todėl niekas neišsiųsta. Bandykite dar kartą.';

  @override
  String get guardAmountTooSmall =>
      'Šis pervedimas per daug prarastų dėl mokesčių, todėl niekas neišsiųsta. Bandykite didesnę sumą.';

  @override
  String get guardQuoteExpired =>
      'Ši kaina nebegalioja. Patikrinkite atnaujintą sumą ir patvirtinkite dar kartą.';

  @override
  String get guardDepositTermsRejected =>
      'Įnašai į Investavimą šiuo metu negalimi. Niekas neišsiųsta.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Nepavyko patikrinti šio išėmimo adreso, todėl niekas neišimta.';

  @override
  String get investingAccountNotReady =>
      'Jūsų Investavimo paskyra dar neparuošta. Vieną kartą atidarykite Investavimą, tada bandykite dar kartą.';

  @override
  String get invalidRecipientNothingSent =>
      'Neteisingas gavėjo adresas. Niekas neišsiųsta.';

  @override
  String get walletSessionUnavailable =>
      'Šiuo metu nepavyko patikrinti jūsų piniginės, todėl niekas neišsiųsta. Bandykite vėl po akimirkos.';

  @override
  String get ledgerErrorLocked =>
      'Jūsų Ledger užrakintas. Atrakinkite jį ir bandykite dar kartą.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Atidarykite $app programėlę Ledger įrenginyje ir bandykite dar kartą.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Įdiekite $app programėlę Ledger įrenginyje per Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Atnaujinkite $app programėlę Ledger įrenginyje per Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Atmetėte prašymą Ledger įrenginyje. Niekas neišsiųsta.';

  @override
  String get ledgerErrorDataRejected =>
      'Jūsų Ledger atmetė šiuos duomenis. Patikrinkite piniginės adreso tipą arba programėlės nustatymus Ledger įrenginyje.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Šis prašymas per didelis jūsų Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Jūsų Ledger atsijungė prieš patvirtinimą. Niekas neišsiųsta.';

  @override
  String get ledgerErrorWrongDevice => 'Šis Ledger neatitinka šios paskyros.';

  @override
  String get ledgerErrorWrongSigner =>
      'Jūsų Ledger parašas neatitinka šios paskyros. Niekas neišsiųsta.';

  @override
  String get ledgerErrorTimeout =>
      'Jūsų Ledger laiku neatsakė. Bandykite dar kartą.';

  @override
  String get ledgerErrorBusy =>
      'Jūsų Ledger vis dar apdoroja kitą prašymą. Pirmiausia jį užbaikite.';

  @override
  String get ledgerErrorPermission =>
      'Nustatymuose leiskite Kute naudoti Bluetooth, kad prijungtumėte Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Su jūsų Ledger kažkas nepavyko. Bandykite dar kartą.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Su jūsų Ledger kažkas nepavyko (kodas $code). Bandykite dar kartą.';
  }

  @override
  String get ledgerTransportLabel => 'Prijungti per';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Įsitikinkite, kad Ledger atrakintas ir prijungtas USB kabeliu.';

  @override
  String get ledgerVenueIconsLabel => 'Veikia su Hyperliquid ir Polymarket';

  @override
  String get ledgerConnectTitle => 'Prijungti Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investavimas';

  @override
  String get ledgerTabInvestingSemantics => 'Investavimas, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prognozės';

  @override
  String get ledgerTabPredictionsSemantics => 'Prognozės, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Naudoti šį Ledger investavimui';

  @override
  String get ledgerPartialLoad => 'Kai kurių likučių nepavyko įkelti';

  @override
  String get ledgerRetry => 'Bandyti dar kartą';

  @override
  String get ledgerBalanceUnavailable => 'Negalima';

  @override
  String get ledgerInvestCta => 'Prijunkite Ledger, kad investuotumėte';

  @override
  String get ledgerSetupTurnOnCta => 'Įjungti investavimą';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investavimas įjungtas';

  @override
  String get ledgerSetupBodyPlain =>
      'Jūsų Ledger taip pat gali laikyti Investavimo ir Prognozių paskyras. Vieną kartą patvirtinkite įrenginyje. Po to kiekvienai investicijai ir prognozei reikės jūsų patvirtinimo įrenginyje.';

  @override
  String get ledgerSetupStepCheck => 'Patikrinti šį Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Patvirtinti Ledger įrenginyje';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Vieną kartą patvirtinkite Ledger įrenginyje, kad čia matytumėte Investavimą ir Prognozes. Kiekvienam veiksmui vis tiek reikės jūsų patvirtinimo įrenginyje.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Pirmiausia įjunkite investavimą šiam Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Perkelkite pinigus tarp grynųjų ir investavimo likučio.';

  @override
  String get ledgerTransferToInvesting => 'Į investavimo likutį';

  @override
  String get ledgerTransferToCash => 'Į grynuosius';

  @override
  String get ledgerHlCash => 'Grynieji';

  @override
  String get ledgerHlInvestingBalance => 'Investavimo likutis';

  @override
  String get ledgerActivityMergedShares => 'Sujungti vienetai';

  @override
  String get ledgerActivitySplitShares => 'Padalyti vienetai';

  @override
  String get ledgerFeeFree => 'Nemokamai';

  @override
  String get ledgerFeeRelayerNote =>
      'Kute perdavimo paslauga sumoka Polygon tinklo mokestį. Iš šios sumos niekas neatskaitoma.';

  @override
  String get ledgerHowThisWorks => 'Kaip tai veikia';

  @override
  String get ledgerFundIntroLine =>
      'Ledger įrenginyje patvirtinsite du kartus. Lėšos bus paruoštos, kai tinklas patvirtins, paprastai per valandą.';

  @override
  String get ledgerPmFundIntroLine =>
      'Dabar Ledger įrenginyje patvirtinsite du kartus, o dar kartą, kai ateis bitcoin.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Ledger įrenginyje patvirtinsite gavimo adresą ir išėmimą. Bitcoin ateis, kai tinklas patvirtins.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Ledger įrenginyje patvirtinkite savo Bitcoin gavimo adresą ir išėmimą. Pinigų perkėlimui iš investavimo likučio gali reikėti dar vieno patvirtinimo.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin ateis į jūsų Ledger, kai tinklas patvirtins.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Pinigai patenka kaip grynieji į jūsų Investavimo paskyrą. Jų perkėlimas į investavimo likutį yra atskiras žingsnis.';

  @override
  String get ledgerArrivesAfterNetwork => 'Ateis, kai tinklas patvirtins.';

  @override
  String get ledgerSubmitPendingPlain => 'Išsiųsta. Vis dar tvirtiname.';

  @override
  String get ledgerFundReviewProvider => 'Teikėjas';

  @override
  String get ledgerPmFundGasTitlePlain => 'Tinklo mokesčiai padengti';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute sumoka tinklo mokestį už šį žingsnį. Konvertavimo mokestis parodomas kainos pasiūlyme prieš jums patvirtinant.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute sumoka tinklo mokestį už šį žingsnį.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin ateis, kai tinklas patvirtins. Tai gali užtrukti iki valandos.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Išsiųsta. Ateis, kai tinklas patvirtins.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger kodas $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Išplėstiniai';

  @override
  String get ledgerActivityEmpty => 'Veiklos dar nėra';

  @override
  String get ledgerSetupStepSave => 'Išsaugoti paskyrą';

  @override
  String get ledgerSetupCompareAddress =>
      'Palyginkite šį adresą su rodomu Ledger ekrane. Patvirtinkite įrenginyje tik tada, jei jie sutampa.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin patikrinimai prieš ir po patvirtina, kad abi paskyras laiko tas pats Ledger ir ta pati slaptafrazė.';

  @override
  String get ledgerFundBalanceLabel => 'Likutis';

  @override
  String get ledgerPositionsTitle => 'Pozicijos';

  @override
  String get ledgerInvestingEmpty => 'Investicijų dar nėra';

  @override
  String get ledgerSideBuy => 'Pirkti';

  @override
  String get ledgerSideSell => 'Parduoti';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size už $price';
  }

  @override
  String get ledgerClaimCta => 'Prijunkite Ledger, kad atsiimtumėte';

  @override
  String get ledgerSellCta => 'Prijunkite Ledger, kad parduotumėte';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Ši Prognozių paskyra Kute dar nepalaikoma. Ją matote čia, bet negalite su ja atlikti veiksmų.';

  @override
  String get ledgerPmClaimable => 'Galima atsiimti';

  @override
  String get polyAwaitingResult => 'Baigėsi · Rezultatas po kelių minučių';

  @override
  String get polyAwaitingWon => 'Laimėjote';

  @override
  String get polyAwaitingLost => 'Baigėsi · Pralaimėta';

  @override
  String get polyAwaitingResultSoon => 'Baigėsi · Laukiama rezultato';

  @override
  String get polyAwaitingWonSoon => 'Laimėjote';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Baigėsi · Rezultatas maždaug po $minutes min.';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Baigėsi · Rezultatas maždaug po $hours val.';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Baigėsi · Rezultatas greičiau nei po minutės';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Laimėjote · Atsiimti galėsite maždaug po $minutes min.';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Laimėjote · Atsiimti galėsite maždaug po $hours val.';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Laimėjote · Atsiimti galėsite greičiau nei po minutės';

  @override
  String get ledgerSetupTitle => 'Investuokite su Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Bandyti dar kartą';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Palikti tik Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Jungiamasi prie jūsų Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Atidarykite Bitcoin programėlę Ledger įrenginyje';

  @override
  String get ledgerSetupStepCheckingAccount => 'Tikrinama paskyra';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Atidarykite Ethereum programėlę Ledger įrenginyje';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Patikrinkite adresą Ledger įrenginyje ir patvirtinkite';

  @override
  String get ledgerSetupStepSaving => 'Išsaugoma';

  @override
  String get ledgerAppAuthReason =>
      'Patvirtinkite, kad tai jūs, kad galėtumėte tvirtinti su Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Prijunkite Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Pasirinkite, kaip Ledger jungsis prie šio telefono.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB kabelis';

  @override
  String get ledgerApprovalScanningTitle => 'Ieškoma jūsų Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Įjunkite Ledger, atrakinkite jį ir laikykite arti telefono.';

  @override
  String get ledgerApprovalNoDevices => 'Ledger kol kas nerastas';

  @override
  String get ledgerApprovalScanAgain => 'Ieškoti dar kartą';

  @override
  String get ledgerApprovalConnectingTitle => 'Jungiamasi';

  @override
  String get ledgerApprovalConnectingBody =>
      'Laikykite Ledger atrakintą ir šalia.';

  @override
  String get ledgerUnlockStep => 'Atrakinkite Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Įveskite PIN Ledger įrenginyje, tada bakstelėkite Bandyti dar kartą.';

  @override
  String get ledgerOpenAppStep =>
      'Atidarykite Ethereum programėlę Ledger įrenginyje';

  @override
  String get ledgerOpenAppStepBody =>
      'Patvirtinkite Ledger įrenginyje, jei jis paprašys atidaryti programėlę.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Atidarykite Ethereum programėlę Ledger įrenginyje, tada bakstelėkite Bandyti dar kartą.';

  @override
  String get ledgerInstallAppStep =>
      'Įdiekite Ethereum programėlę Ledger įrenginyje per Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Atnaujinkite Ethereum programėlę Ledger įrenginyje per Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Kai baigsite, bakstelėkite Bandyti dar kartą.';

  @override
  String get ledgerCheckingAccountStep => 'Tikrinama paskyra';

  @override
  String get ledgerCheckingAccountBody =>
      'Tikrinama, ar šis Ledger atitinka šią paskyrą.';

  @override
  String get ledgerReviewTitle => 'Peržiūra';

  @override
  String get ledgerReviewBody =>
      'Patikrinkite informaciją. Niekas nevyks, kol nepatvirtinsite Ledger įrenginyje.';

  @override
  String get ledgerReadableNote =>
      'Jūsų Ledger rodo šią informaciją. Prieš patvirtindami patikrinkite, ar ji sutampa.';

  @override
  String get ledgerOpaqueNote =>
      'Jūsų Ledger rodo kodą, ne informaciją. Prieš patvirtindami patikrinkite informaciją čia.';

  @override
  String get ledgerApproveStep => 'Patvirtinkite Ledger įrenginyje';

  @override
  String get ledgerApproveStepBody =>
      'Patikrinkite prašymą Ledger įrenginyje ir patvirtinkite jį ten.';

  @override
  String get ledgerSubmittingStep => 'Pateikiama';

  @override
  String get ledgerSubmittingBody =>
      'Jūsų Ledger patvirtino. Dabar siunčiamas prašymas.';

  @override
  String get ledgerPendingStatus => 'Pateikta. Laukiama patvirtinimo.';

  @override
  String get ledgerPendingBody =>
      'Galite tai uždaryti. Toliau tikriname ir niekada nesiųsime dukart.';

  @override
  String get ledgerCheckStatus => 'Tikrinti būseną';

  @override
  String get ledgerApprovalFailedTitle => 'Neužbaigta';

  @override
  String get ledgerApproveAgain => 'Patvirtinti dar kartą';

  @override
  String get ledgerApprovalClose => 'Uždaryti';

  @override
  String get ledgerRejectedAfterSignature =>
      'Atmetėte prašymą Ledger įrenginyje. Prieš bandydami dar kartą, patikrinkite veiklą.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Jūsų Ledger atsijungė po patvirtinimo. Prieš bandydami dar kartą, patikrinkite veiklą.';

  @override
  String get ledgerErrorCheckActivity =>
      'Jūsų Ledger patvirtinus kažkas nepavyko. Prieš bandydami dar kartą, patikrinkite veiklą.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Patvirtinkite, kad tai jūs, kad tęstumėte.';

  @override
  String get ledgerErrorActionBlocked =>
      'Šis veiksmas Ledger paskyroms dar negalimas.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investavimas ribojamas regione, kuriame, atrodo, yra jūsų interneto ryšys. Jei esate ne ten, patikrinkite VPN nustatymus.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investavimas laikinai negalimas. Bandykite vėliau.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Ši prognozių paskyra Kute dar nepalaikoma.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Informacija pasikeitė. Prieš patvirtindami peržiūrėkite dar kartą.';

  @override
  String get ledgerErrorNonceRejected =>
      'Prašymas nebegaliojo, kol buvo priimtas. Patvirtinkite dar kartą, kad bandytumėte vėl.';

  @override
  String get ledgerErrorVenueRejected =>
      'Prašymas nepriimtas. Jūsų paskyroje niekas nepasikeitė.';

  @override
  String get ledgerPriceUnavailable => 'Kaina negalima';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Prieinama: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Veiksmas';

  @override
  String get ledgerSummaryAmount => 'Suma';

  @override
  String get ledgerSummaryMarket => 'Rinka';

  @override
  String get ledgerSummaryOutcome => 'Baigtis';

  @override
  String get ledgerSummaryShares => 'Vienetai';

  @override
  String get ledgerSummaryMinProceeds => 'Gausite ne mažiau kaip';

  @override
  String get ledgerSummaryDestination => 'Paskirtis';

  @override
  String get ledgerSummaryFrom => 'Iš';

  @override
  String get ledgerSummaryTo => 'Į';

  @override
  String get ledgerSummarySide => 'Kryptis';

  @override
  String get ledgerSummarySize => 'Dydis';

  @override
  String get ledgerSummaryLeverage => 'Svertas';

  @override
  String get ledgerSummaryPriceType => 'Kaina';

  @override
  String get ledgerSummaryLimitPrice => 'Blogiausia kaina';

  @override
  String get ledgerSummaryFeeRate => 'Mokesčio norma';

  @override
  String get ledgerSummaryBuilder => 'Mokesčio gavėjas';

  @override
  String get ledgerSellSlippageNote =>
      'Parduodama dabar geriausia prieinama kaina, ne daugiau kaip 5% žemiau dabartinės pirkimo kainos.';

  @override
  String get ledgerSellTooSmall => 'Ši suma per maža parduoti.';

  @override
  String get ledgerSold => 'Parduota';

  @override
  String get ledgerClaimTitle => 'Atsiimti laimėjimą';

  @override
  String get ledgerClaimSubtitle =>
      'Kiekvienas atsiėmimas patvirtinamas Ledger įrenginyje.';

  @override
  String get ledgerClaimOneAtATime => 'Atsiėmimai tvirtinami po vieną rinką.';

  @override
  String get ledgerClaimNotReady =>
      'Šis rezultatas dar negalutinis. Bandykite vėliau.';

  @override
  String get ledgerClaimRowSubmitted => 'Pateikta';

  @override
  String get ledgerClaimRowPending => 'Laukiama';

  @override
  String get ledgerClaimSubmitted =>
      'Atsiėmimas pateiktas. Lėšos ateis, kai tinklas patvirtins.';

  @override
  String get ledgerWithdrawTitle => 'Išimti į Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Siunčia jūsų prognozių grynuosius į Ledger Bitcoin paskyrą.';

  @override
  String get ledgerWithdrawDestination => 'Jūsų Ledger Bitcoin paskyra';

  @override
  String get ledgerWithdrawCta => 'Prijunkite Ledger, kad išimtumėte';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Pirmiausia padarykite šias lėšas išimamas. Tam reikia atskiro patvirtinimo Ledger įrenginyje.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Padaryti lėšas išimamas';

  @override
  String get ledgerWithdrawNotEnough =>
      'Šioje paskyroje nepakanka grynųjų šiai sumai.';

  @override
  String get ledgerUnwrapSummary => 'Padaryti lėšas išimamas';

  @override
  String get ledgerUnwrapDone => 'Lėšas galima išimti';

  @override
  String get ledgerTransferTitle => 'Perkelti lėšas';

  @override
  String get ledgerMoveCta => 'Prijunkite Ledger, kad perkeltumėte';

  @override
  String get ledgerTransferDone => 'Lėšos perkeltos';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investavimas su Ledger dar negalimas. Jūsų Ledger rodytų kodą vietoj informacijos, todėl kol kas tai išjungta.';

  @override
  String get depositToTrade => 'Įnešti ir investuoti';

  @override
  String get depositToPredict => 'Įnešti ir prognozuoti';

  @override
  String slipDepositIncoming(String amount) {
    return 'Įnašas pakeliui · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Jūsų pinigai pakeliui. Mygtukas atsirakins, kai jie atkeliaus.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Kitas tavo pavedimas dar pateikiamas. Šį galėsi pateikti, kai jis bus baigtas.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Kita tavo prognozė dar pateikiama. Šią galėsi pateikti, kai ji bus baigta.';

  @override
  String get slipDepositAddMore => 'Pridėti daugiau';

  @override
  String get slipDepositFailedNote =>
      'Jūsų įnašas nepavyko. Galite įnešti dar kartą.';

  @override
  String get ledgerOrderStepsNote =>
      'Jūsų Ledger gali paprašyti iki trijų patvirtinimų: vienkartinio mokesčio patvirtinimo, sverto ir pavedimo.';

  @override
  String get ledgerOrderMarketPrice => 'Rinkos';

  @override
  String get ledgerOrderTooSmall =>
      'Ši suma mažesnė už minimalų pavedimo dydį.';

  @override
  String get ledgerOrderFilled => 'Įvykdyta';

  @override
  String get ledgerOrderPlaced => 'Pavedimas pateiktas';

  @override
  String get ledgerOrderCancelled => 'Pavedimas atšauktas';

  @override
  String get ledgerCancelOrderSummary => 'Atšaukti pavedimą';

  @override
  String get ledgerCancelOrderCta => 'Prijunkite Ledger, kad atšauktumėte';

  @override
  String get ledgerVerifyAddressTitle =>
      'Patikrinkite adresą Ledger įrenginyje';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Jūsų bitcoin keliaus į šį $name adresą. Patvirtinkite Ledger įrenginyje tik tada, jei jis rodo tą patį adresą.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Pristatymo adresas';

  @override
  String get ledgerVerifyAddressButton => 'Patikrinti Ledger įrenginyje';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Pažiūrėkite į Ledger. Patvirtinkite tik tada, jei adresas sutampa.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adresas Ledger įrenginyje nesutampa. Niekas nenupirkta.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Ši Ledger paskyra negali parodyti savo adreso. Niekas nenupirkta.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Patvirtinkite adresą Ledger įrenginyje, kad pirktumėte su Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Šis pervedimas šiuo metu negalimas. Niekas neišsiųsta.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimali šio pervedimo suma: $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maksimali šio pervedimo suma: $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Ši suma mažesnė už šio pervedimo minimumą.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Ši suma didesnė už šio pervedimo maksimumą.';

  @override
  String get routeAmountLiquidity =>
      'Ši suma didesnė, nei maršrutas šiuo metu gali priimti. Bandykite mažesnę sumą.';

  @override
  String get settlementExpiredNothingSent =>
      'Ši kaina nustojo galioti, kol dar niekas nebuvo išsiųsta. Lėšos liko jūsų paskyroje.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Kaina nustojo galioti, kol tvirtinote Ledger įrenginyje. Niekas neišsiųsta. Peržiūrėkite naują kainą ir patvirtinkite dar kartą.';

  @override
  String get settlementRegistering =>
      'Išsiųsta. Registruojamas jūsų pervedimas.';

  @override
  String get settlementFundingUnknownBody =>
      'Nepavyko patvirtinti, ar jūsų pervedimas išsiųstas. Tikriname ir nesiųsime jo dar kartą.';

  @override
  String get withdrawalStillSettlingBody =>
      'Jūsų išėmimas išsiųstas ir vis dar atsiskaitomas. Mes jį sekame ir nesiųsime dar kartą.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Ankstesnis išėmimas vis dar atsiskaitomas, todėl nieko naujo neišsiųsta. Bandykite dar kartą, kai jis bus baigtas.';

  @override
  String get settlementBlockedPending =>
      'Ankstesnis pervedimas šiuo maršrutu vis dar tikrinamas. Bandykite dar kartą, kai jis bus išspręstas.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Kaina pasikeitė, kol dar niekas nebuvo išsiųsta. Lėšos liko jūsų paskyroje. Patvirtinkite dar kartą, kad tęstumėte.';

  @override
  String get ledgerFundInvestingTitle => 'Pridėti Bitcoin į Investavimą';

  @override
  String get ledgerFundInvestingSubtitle => 'Iš jūsų Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Jūsų Ledger paprašys patvirtinti $count kartus: pirmiausia grąžinimo adresą, tada Bitcoin operaciją.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Lėšų negalima naudoti, kol Bitcoin tinklas nepatvirtins operacijos. Tai gali užtrukti valandą ar ilgiau.';

  @override
  String get ledgerFundAmountLabel => 'Siunčiama suma';

  @override
  String get ledgerFundConnectCta => 'Prijunkite Ledger, kad investuotumėte';

  @override
  String get ledgerFundApproveCta => 'Patvirtinti Ledger įrenginyje';

  @override
  String get ledgerFundStepConnect =>
      'Prijunkite Ledger ir atidarykite Bitcoin programėlę';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Patikrinkite grąžinimo adresą Ledger įrenginyje ir patvirtinkite jį';

  @override
  String get ledgerFundStepQuote => 'Gaunama kaina';

  @override
  String get ledgerFundStepPrepare => 'Ruošiama operacija';

  @override
  String get ledgerFundStepSign =>
      'Patikrinkite sumą ir adresą Ledger įrenginyje ir patvirtinkite';

  @override
  String get ledgerFundStepBroadcast => 'Siunčiama į Bitcoin tinklą';

  @override
  String get ledgerFundReviewRefund => 'Grąžinimo adresas';

  @override
  String get ledgerFundReviewExpires => 'Kaina galioja';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Prieš patvirtindami patikrinkite, ar adresas ir suma Ledger įrenginyje sutampa su šiuo ekranu.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin išsiųstas';

  @override
  String get ledgerFundSentDetail => 'Laukiama patvirtinimų.';

  @override
  String get ledgerFundInvalidAmount => 'Įveskite tinkamą sumą.';

  @override
  String get ledgerFundGenericError =>
      'Kažkas nepavyko. Niekas neišsiųsta. Bandykite dar kartą.';

  @override
  String get ledgerFundQuoteFailed =>
      'Nepavyko gauti kainos. Niekas neišsiųsta. Bandykite dar kartą.';

  @override
  String get ledgerFundBuildFailed =>
      'Nepavyko paruošti šios operacijos. Niekas neišsiųsta.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Pasirašyta operacija nesutampa su tuo, ką peržiūrėjote. Niekas neišsiųsta.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adresas Ledger įrenginyje neatitinka šios paskyros. Niekas neišsiųsta.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Prieš perkeldami lėšas su šiuo Ledger, importuokite jį dar kartą.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Šis pervedimas šiuo metu negalimas. Niekas neišsiųsta.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Nepavyko patvirtinti, ar tai išsiųsta. Prieš bandydami dar kartą, patikrinkite Ledger paskyrą.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Išimti į Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Išėmimai į jūsų Ledger dar negalimi.';

  @override
  String get ledgerWithdrawAmountLabel => 'Išimama suma';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Nepavyko įkelti jūsų likučio.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Tai daugiau, nei turite prieinama.';

  @override
  String get ledgerWithdrawConnectCta => 'Prijunkite Ledger, kad išimtumėte';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Patikrinkite gavimo adresą Ledger įrenginyje ir patvirtinkite jį';

  @override
  String get ledgerWithdrawStepSend =>
      'Patvirtinkite pervedimą Ledger įrenginyje';

  @override
  String get ledgerWithdrawReviewSend => 'Išimate';

  @override
  String get ledgerWithdrawReviewReceive => 'Gausite apie';

  @override
  String get ledgerWithdrawReviewTo => 'Į jūsų Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Išėmimas išsiųstas';

  @override
  String get ledgerPmFundExplainerTitle => 'Pridėti bitcoin į Prognozes';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Prieš pradedant: štai kaip tai veikia su jūsų Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patvirtinimų Ledger įrenginyje',
      many: '$count patvirtinimo Ledger įrenginyje',
      few: '$count patvirtinimai Ledger įrenginyje',
      one: '$count patvirtinimas Ledger įrenginyje',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Pirmiausia patvirtinate bitcoin operaciją. Kai ji ateis, patvirtinate dar kartą, kad lėšos taptų prieinamos.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin reikia patvirtinimų';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Jūsų bitcoin ateis, kai tinklas jį patvirtins. Paprastai tai užtrunka nuo 10 iki 60 minučių.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Lėšų negalima naudoti iš karto';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Kol nepadarysite jų prieinamų Ledger įrenginyje, lėšų negalima naudoti prognozėms.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Sukurti mano prognozių paskyrą';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Šis Ledger dar neturi prognozių paskyros. Kute sukurs paskyrą, susietą su jūsų Ledger. Jokio patvirtinimo ar mokesčio nereikia.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Pažymėkite langelį viršuje, kad tęstumėte.';

  @override
  String get ledgerPmExplainerContinue => 'Tęsti';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Išimti į jūsų Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Jūsų prieinami grynieji konvertuojami į bitcoin ir siunčiami į Ledger adresą, kurį patvirtinate įrenginyje.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Išėmimai į jūsų Ledger dar negalimi.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Atviros prognozės lieka vietoje';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Išimti galima tik prieinamus grynuosius. Kad įtrauktumėte prognozę, pirmiausia ją parduokite arba atsiimkite.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Turite $count atvirų prognozių. Jų išimti negalima. Pirmiausia jas parduokite arba atsiimkite.',
      many:
          'Turite $count atviros prognozės. Jų išimti negalima. Pirmiausia jas parduokite arba atsiimkite.',
      few:
          'Turite $count atviras prognozes. Jų išimti negalima. Pirmiausia jas parduokite arba atsiimkite.',
      one:
          'Turite $count atvirą prognozę. Jų išimti negalima. Pirmiausia jas parduokite arba atsiimkite.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patvirtinimų Ledger įrenginyje',
      many: '$count patvirtinimo Ledger įrenginyje',
      few: '$count patvirtinimai Ledger įrenginyje',
      one: '$count patvirtinimas Ledger įrenginyje',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Jei dalis jūsų grynųjų naudojama prognozėms, pirmiausia patvirtinate jų atlaisvinimą. Tada patvirtinate pervedimą.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Jūsų Ledger rodo kodą';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Ateis po patvirtinimų';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin išsiųstas';

  @override
  String get ledgerPmFundSentDetail => 'Laukiama patvirtinimų.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Konvertavimas pateiktas';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Jūsų lėšos bus prieinamos, kai tinklas patvirtins.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Išėmimas išsiųstas';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Ateis, kai Orchestra ir tinklas patvirtins.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Jūsų Ledger dabar paprašys patvirtinti du kartus: grąžinimo adresą, tada bitcoin operaciją. Kai bitcoin ateis, patvirtinsite dar kartą, kad lėšos taptų prieinamos.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Lėšų negalima naudoti prognozėms, kol bitcoin nebus patvirtintas ir jūs nepadarysite jų prieinamų.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Pirmiausia sukuriama jūsų prognozių paskyra. Jokio patvirtinimo ar mokesčio nereikia.';

  @override
  String get ledgerPmFundConnectCta => 'Prijunkite Ledger, kad tęstumėte';

  @override
  String get ledgerPmFundStepPlan => 'Tikrinama jūsų prognozių paskyra';

  @override
  String get ledgerPmFundStepQuote =>
      'Patikrinkite grąžinimo adresą Ledger įrenginyje ir patvirtinkite jį. Tada gausime kainą.';

  @override
  String get ledgerPmFundReviewAccount => 'Prognozių paskyra';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Kai bitcoin ateis, padarykite lėšas prieinamas Prognozėse dar vienu Ledger patvirtinimu.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Ši prognozių paskyra negali gauti lėšų iš jūsų Ledger. Niekas neišsiųsta.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Pirmiausia patvirtinkite prognozių paskyros sukūrimą. Niekas neišsiųsta.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Jūsų prognozių paskyra dar kuriama. Bandykite vėl po minutės. Niekas neišsiųsta.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Vienas adresas neatitiko šio Ledger. Niekas neišsiųsta.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Nepavyko nuskaityti jūsų prognozių paskyros. Niekas neišsiųsta. Bandykite dar kartą.';

  @override
  String get ledgerPmMakeAvailableCta => 'Padaryti lėšas prieinamas';

  @override
  String get ledgerPmMakeAvailableTitle => 'Padaryti lėšas prieinamas';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Naudokite atėjusias lėšas prognozėms';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Dalis lėšų atėjo, bet dar negali būti naudojama prognozėms.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Jūsų bitcoin atėjo į prognozių paskyrą. Dar vienas žingsnis konvertuoja jį į grynuosius, kuriuos naudoja prognozės.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Jūsų Ledger paprašys patvirtinti vieną kartą. Jis rodo kodą, ne informaciją, todėl pirmiausia patikrinkite sumą čia.';

  @override
  String get ledgerPmMakeAvailableAmountLabel =>
      'Suma, kurią padaryti prieinamą';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nėra atėjusių lėšų, laukiančių, kol bus padarytos prieinamos.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Vis dar tikriname šį konvertavimą. Jo dar kartą tvirtinti nereikia.';

  @override
  String get settlementOpenLedgerAccount => 'Atidaryti Ledger paskyrą';

  @override
  String get routePausedBody =>
      'Šis veiksmas kol kas sustabdytas. Jūsų likučiams ir laukiantiems pervedimams tai neturi įtakos.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID šiuo metu negalimas. Įveskite Kute PIN, kad tęstumėte.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Piršto atspaudas šiuo metu negalimas. Įveskite Kute PIN, kad tęstumėte.';

  @override
  String get stepUpBiometricChanged =>
      'Šiame telefone pasikeitė Face ID. Įveskite Kute PIN, kad tęstumėte.';

  @override
  String get stepUpDetailsChanged =>
      'Po jūsų patvirtinimo pasikeitė suma, kaina arba paskirtis. Patikrinkite informaciją ir patvirtinkite dar kartą.';

  @override
  String get stepUpReviewAgain => 'Peržiūrėti dar kartą';

  @override
  String stepUpReasonSend(String amount) {
    return 'Patvirtinkite $amount siuntimą';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Patvirtinkite $amount prognozę';
  }

  @override
  String get stepUpReasonSell => 'Patvirtinkite pozicijos pardavimą';

  @override
  String stepUpReasonOrder(String market) {
    return 'Patvirtinkite $market pavedimą';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Patvirtinkite $amount įnašą';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Patvirtinkite $amount išėmimą';
  }

  @override
  String get stepUpReasonRevealSeed => 'Rodyti atkūrimo frazę';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Perjungti į $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Pašalinti šią piniginę';

  @override
  String get stepUpReasonBiometrics => 'Keisti biometrinį atrakinimą';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Ši piniginė neturi atsarginės kopijos';

  @override
  String get removeWalletNotBackedUpBody =>
      'Jei ją pašalinsite neturėdami 12 žodžių, jos susigrąžinti nebegalėsite.';

  @override
  String get removeWalletBackUpFirst => 'Pirmiausia sukurti kopiją';

  @override
  String get removeWalletAnyway => 'Vis tiek pašalinti';

  @override
  String get pendingIntentExpired =>
      'Jūsų eilėje laukęs pavedimas nebegalioja. Patvirtinkite jį dar kartą, kad pateiktumėte.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Patvirtinkite $count portfelio pavedimų',
      many: 'Patvirtinkite $count portfelio pavedimo',
      few: 'Patvirtinkite $count portfelio pavedimus',
      one: 'Patvirtinkite $count portfelio pavedimą',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Jūsų patvirtinimas nebegalioja. Pateikite šį pavedimą dar kartą.';

  @override
  String get stepUpApprovalExpired =>
      'Jūsų patvirtinimas nebegalioja. Patvirtinkite dar kartą, kad tęstumėte.';

  @override
  String get feeUiEstimatedFee => 'Numatomas mokestis';

  @override
  String get feeUiYouReceiveAtLeast => 'Gausite ne mažiau kaip';

  @override
  String get feeUiShownBeforeYouConfirm => 'Rodomas prieš patvirtinant';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Įskaičiuotas į gaunamą sumą';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Įvertinimas. Tikslūs mokesčiai rodomi prieš patvirtinant.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Atskaitoma iš siunčiamos sumos.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute mokestis ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Įskaičiuota jūsų $discount draugo nuolaida.';
  }

  @override
  String get feeUiUnavailable => 'Negalima';

  @override
  String get feeUiEnterAnAmount => 'Įveskite sumą';

  @override
  String get feeUiCalculating => 'Skaičiuojama…';

  @override
  String get feeUiUnavailableRetry => 'Negalima · Bandyti vėl';

  @override
  String get feeUiTotalUnavailable => 'Bendra suma negalima';

  @override
  String get feeUiExchangeFeeEstimate => 'Keitimo mokesčio įvertinimas';

  @override
  String get feeUiKuteFee => 'Kute mokestis';

  @override
  String get feeUiPolymarketFee => 'Polymarket mokestis';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Numatomos pajamos atskaičius mokesčius';

  @override
  String get feeUiConversionFeeEstimate => 'Konvertavimo mokesčio įvertinimas';

  @override
  String get feeUiBridgeWithdrawalFee => 'Tilto išėmimo mokestis';

  @override
  String get feeUiNetworkFee => 'Tinklo mokestis';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin tinklo mokestis';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Rodomas Ledger įrenginyje prieš pasirašant';

  @override
  String get feeUiCoveredByRelayer => 'Padengia perdavimo paslauga';

  @override
  String get feeUiPaidFee => 'Sumokėtas mokestis';

  @override
  String get feeUiFeeRebate => 'Mokesčio grąžinimas';

  @override
  String get feeUiPaidTradingFee => 'Sumokėtas sandorio mokestis';

  @override
  String get feeUiNotReportedInActivity => 'Veikloje nenurodyta';

  @override
  String get feeUiProviderQuote => 'Teikėjo kaina';

  @override
  String get feeUiEntryHistoryUnavailable => 'Įėjimo istorija negalima';

  @override
  String get feeUiEntryCapitalUnavailable => 'Įėjimo kapitalas negalimas';

  @override
  String get feeUiAvailableAfterSelling => 'Prieinama pardavus';

  @override
  String get feeUiVsHoldingBitcoin => 'palyginti su Bitcoin laikymu';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Pozicija palyginti su Bitcoin laikymu';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Įvertinimas · dienos Bitcoin kainos · prieš mokesčius';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Dabartinė pozicija · dienos įėjimo Bitcoin kainos · prieš mokesčius';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Geriau nei laikant Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Prasčiau nei laikant Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Įskaičiuota į konvertavimą. Taip pat gali būti taikomi tinklo mokesčiai ir valiutos kurso skirtumas.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Jei įvykdoma kaip taker. Maker mokesčiai gali būti mažesni.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Galutinis mokestis priklauso nuo įvykdymo kainos.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Nuo įvykdyto sandorio vertės. Galutiniai mokesčiai gali skirtis. Grąžinimai neatskaitomi.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Platformos mokestis priklauso nuo rinkos. Kute mokestis rodomas žemiau.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Įskaičiuotas bet koks Kute builder mokestis.';

  @override
  String get feeUiTransferFee => 'Pervedimo mokestis';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma nenurodė';

  @override
  String get coinLabelHint => 'Suteikite pavadinimą';

  @override
  String get coinBlockHeight => 'Bloko aukštis';

  @override
  String get coinsEmptyHint =>
      'Monetos atsiras čia, kai ši piniginė susisinchronizuos.';

  @override
  String get coinLabelsLocal =>
      'Žymos lieka šiame įrenginyje. Atkūrimo frazė jų neatkuria.';

  @override
  String get coinLabelInheritedHint =>
      'Palikite tuščią, kad būtų naudojama operacijos žyma.';

  @override
  String get coinLabelSaveFailed =>
      'Nepavyko išsaugoti žymos. Bandykite dar kartą.';

  @override
  String get coinAddTransactionLabel => 'Pažymėti operaciją';

  @override
  String get coinTransactionLabel => 'Operacijos žyma';

  @override
  String get coinDetails => 'Monetos informacija';

  @override
  String get coinAddLabel => 'Pažymėti monetą';

  @override
  String get coinLabel => 'Monetos žyma';

  @override
  String get coinOutput => 'Išvestis';

  @override
  String get coinSelection => 'Monetų pasirinkimas';

  @override
  String get coinSelectionAutomatic => 'Automatinis';

  @override
  String get coinSelectionHelp =>
      'Pasirinkite monetas, kurias išleisti. Nieko nežymėkite, kad būtų pasirinkta automatiškai.';

  @override
  String get coinSelectionInsufficient =>
      'Pasirinktos monetos turi padengti mokėjimą ir tinklo mokestį.';

  @override
  String get feeUiAddFundsToContinue => 'Papildykite lėšų, kad tęstumėte';

  @override
  String get feeUiPriceUnavailable => 'Kaina negalima';

  @override
  String get feeUiEstimateUnavailable => 'Įvertinimas negalimas';

  @override
  String get feeUiVariesByMarket => 'Priklauso nuo rinkos';

  @override
  String get feeUiAvailableAfterAccountSetup => 'Prieinama sukūrus paskyrą';

  @override
  String get feeUiChooseALargerAmount => 'Pasirinkite didesnę sumą';

  @override
  String get feeUiShownInCashApp => 'Rodoma Cash App programėlėje';

  @override
  String get feeUiInsufficientBalance => 'Nepakankamas likutis';

  @override
  String get feeUiUpdatingBalance => 'Atnaujinamas likutis';

  @override
  String get feeUiBalanceUnavailable => 'Likutis negalimas';

  @override
  String get walletImportedConfirmation => 'Piniginė importuota';

  @override
  String get errorCopyGeneric => 'Kažkas nepavyko. Bandykite dar kartą.';

  @override
  String get errorCopyOffline =>
      'Atrodo, esate neprisijungę. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get errorCopyTimeout => 'Užtruko per ilgai. Bandykite dar kartą.';

  @override
  String get errorCopyLocked =>
      'Pirmiausia atrakinkite Kute, tada bandykite dar kartą.';

  @override
  String get errorCopyBusy =>
      'Jūsų piniginė vis dar sinchronizuojama. Bandykite vėl po akimirkos.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nepakanka lėšų šiai sumai ir tinklo mokesčiui padengti.';

  @override
  String get errorCopyInvalidInput =>
      'Patikrinkite, ką įvedėte, ir bandykite dar kartą.';

  @override
  String get sendAmountUnitTitle => 'Suma vienetais';

  @override
  String get sendAmountUnitSubtitle =>
      'Pasirinkite vienetą, kuriuo norite įvesti sumą.';

  @override
  String get sendUnitSats => 'Bitcoin, sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'JAV doleris';

  @override
  String get currencyNameEur => 'Euras';

  @override
  String get currencyNameBrl => 'Brazilijos realas';

  @override
  String get currencyNameGbp => 'Didžiosios Britanijos svaras';

  @override
  String get currencyNameChf => 'Šveicarijos frankas';

  @override
  String get chartToolTrendLine => 'Tendencijos linija';

  @override
  String get chartToolLevel => 'Horizontalus lygis';

  @override
  String get chartToolRay => 'Spindulys';

  @override
  String get chartToolRectangle => 'Stačiakampis';

  @override
  String get chartToolFibonacci => 'Fibonacci atsitraukimas';

  @override
  String get chartToolText => 'Teksto pastaba';

  @override
  String get chartToolHorizontalRay => 'Horizontalus spindulys';

  @override
  String get chartToolVerticalLine => 'Vertikali linija';

  @override
  String get chartToolExtendedLine => 'Pratęsta linija';

  @override
  String get chartToolParallelChannel => 'Lygiagretus kanalas';

  @override
  String get chartToolLongPosition => 'Long pozicija';

  @override
  String get chartToolShortPosition => 'Short pozicija';

  @override
  String get chartToolPriceRange => 'Kainų intervalas';

  @override
  String get chartToolDateRange => 'Datų intervalas';

  @override
  String get chartToolDateAndPriceRange => 'Datų ir kainų intervalas';

  @override
  String get chartToolsButton => 'Įrankiai';

  @override
  String get chartStyleTitle => 'Grafiko stilius';

  @override
  String get hlAdvancedChart => 'Išplėstinis grafikas';

  @override
  String get optionAdvancedChartSub => 'Piešiniai ir indikatoriai';

  @override
  String get optionAboutMarketSub => 'Statistika ir pavedimų knyga';

  @override
  String get optionAddMarginSub => 'Toliau nuo likvidavimo';

  @override
  String get optionPositionDetailsSub => 'Dydis, įėjimas ir finansavimas';

  @override
  String optionEndsOn(String date) {
    return 'Baigiasi $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Baigėsi $date';
  }

  @override
  String get optionHowItResolves => 'Kaip išsprendžiama';

  @override
  String get optionViewMarketSub => 'Grafikas ir tikimybės';

  @override
  String get optionPredictionDetailsSub => 'Vienetai ir sumokėta kaina';

  @override
  String get optionProtectSellSub => 'Parduok už savo kainą';

  @override
  String get chartStyleCandles => 'Žvakės';

  @override
  String get chartStyleHollow => 'Tuščiavidurės žvakės';

  @override
  String get chartStyleBars => 'Stulpeliai';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linija';

  @override
  String get chartStyleArea => 'Plotas';

  @override
  String get chartStyleBaseline => 'Bazinė linija';

  @override
  String get chartToolGroupLines => 'Linijos';

  @override
  String get chartToolGroupShapes => 'Figūros';

  @override
  String get chartToolGroupPositions => 'Pozicijos';

  @override
  String get chartToolGroupMeasure => 'Matavimas';

  @override
  String get chartToolGroupNotes => 'Pastabos';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Bakstelėkite grafiką, kad padėtumėte: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Vilkite grafike, kad nubrėžtumėte: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Vilkite rankenėlę, kad koreguotumėte, vilkite liniją, kad perkeltumėte.';

  @override
  String get chartHintPickTool =>
      'Pasirinkite įrankį arba bakstelėkite piešinį, kad jį redaguotumėte.';

  @override
  String get chartMoveOrderTitle => 'Perkelti pavedimą';

  @override
  String get chartMoveOrderCta => 'Perkelti pavedimą';

  @override
  String chartOrderMoved(String price) {
    return 'Pavedimas perkeltas į $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Pavedimo perkelti nepavyko. Jis liko ten, kur buvo.';

  @override
  String get chartUndo => 'Anuliuoti';

  @override
  String get chartRedo => 'Grąžinti';

  @override
  String get chartDelete => 'Ištrinti piešinį';

  @override
  String get chartMagnet => 'Pritraukti prie žvakių kainų';

  @override
  String get chartNoteHint => 'Pridėkite pastabą prie šio grafiko';

  @override
  String get chartEditNote => 'Redaguoti pastabą';

  @override
  String get chartNeutralColor => 'Neutrali spalva';

  @override
  String get chartUpColor => 'Žalia';

  @override
  String get chartDownColor => 'Raudona';

  @override
  String get chartHighlightColor => 'Gintarinė';

  @override
  String get chartVolume => 'Apyvarta';

  @override
  String get chartLogScale => 'Logaritminė skalė';

  @override
  String get chartVwapWindow => 'VWAP per rodomas žvakes';

  @override
  String get chartIndicators => 'Indikatoriai';

  @override
  String get chartInterval => 'Intervalas';

  @override
  String get chartIntervalMinute => '1 minutė';

  @override
  String get chartIntervalMinuteHint => 'Judėjimas tiesiogiai';

  @override
  String get chartIntervalFiveMinutes => '5 minutės';

  @override
  String get chartIntervalFiveMinutesHint => 'Šiandienos svyravimai';

  @override
  String get chartIntervalFifteenMinutes => '15 minučių';

  @override
  String get chartIntervalFifteenMinutesHint => 'Paskutinė diena';

  @override
  String get chartIntervalHour => '1 valanda';

  @override
  String get chartIntervalHourHint => 'Pastarosios kelios dienos';

  @override
  String get chartIntervalFourHours => '4 valandos';

  @override
  String get chartIntervalFourHoursHint => 'Pastarosios savaitės';

  @override
  String get chartIntervalDay => '1 diena';

  @override
  String get chartIntervalDayHint => 'Pastarieji mėnesiai';

  @override
  String get chartIntervalWeek => '1 savaitė';

  @override
  String get chartIntervalWeekHint => 'Ilgalaikė perspektyva';

  @override
  String get chartSelectTool => 'Pasirinkti ir redaguoti piešinius';

  @override
  String get chartStopDrawing => 'Baigti piešti';

  @override
  String get chartRemoveAllTitle => 'Pašalinti visus piešinius';

  @override
  String get chartRemoveAllBody =>
      'Pašalinami visi šio grafiko piešiniai. Kol grafikas atidarytas, Anuliuoti juos grąžina.';

  @override
  String get chartRemoveAllCta => 'Pašalinti visus';

  @override
  String get portfolioPerformanceUnavailable => 'Rezultatai negalimi';

  @override
  String get portfolioStatRealized => 'Realizuotas pelnas';

  @override
  String get portfolioStatAmountPredicted => 'Prognozių suma';

  @override
  String get portfolioStatCount => 'Prognozės';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares vnt. po $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Peržiūrėti prognozę';

  @override
  String get ledgerBetMaxSpend => 'Maksimali išlaidų suma';

  @override
  String get ledgerBetMinShares => 'Minimalus vienetų skaičius prieš mokesčius';

  @override
  String get ledgerBetWorstPrice => 'Maksimali kaina';

  @override
  String get ledgerBetVerifyCash =>
      'Prijunkite Ledger, kad patikrintumėte Prognozių likutį ir atvirus pavedimus.';

  @override
  String get ledgerBetCashUnavailable =>
      'Nepavyko patikrinti jūsų Prognozių likučio ir atvirų pavedimų. Bandykite dar kartą.';

  @override
  String get ledgerBetInsufficientCash =>
      'Ši prognozė viršija jūsų prieinamus grynuosius. Pirmiausia įneškite lėšų arba padarykite atėjusias lėšas prieinamas.';

  @override
  String get ledgerBetPending =>
      'Ankstesnė prognozė vis dar tvirtinama. Prieš pateikdami kitą, patikrinkite jos būseną.';

  @override
  String get ledgerBetSubmitted => 'Prognozė pateikta';

  @override
  String get ledgerBetDetailsChanged =>
      'Pasikeitė rinkos arba paskyros informacija. Peržiūrėkite prognozę dar kartą.';

  @override
  String get ledgerBetUnavailable =>
      'Ši Ledger paskyra dar negali pateikti prognozių.';

  @override
  String get ledgerBetCheckStatus => 'Tikrinti prognozės būseną';

  @override
  String get chartPriceDelayed => 'Kaina vėluoja';

  @override
  String get chartMaxLeverage => 'Maksimalus svertas';

  @override
  String get chartInstrument => 'Priemonė';

  @override
  String get chartYourInvestment => 'Jūsų investicija';

  @override
  String get chartBoughtAt => 'Pirkta už';

  @override
  String get chartSoldAt => 'Parduota už';

  @override
  String get chartManage => 'Valdyti';

  @override
  String get chartPositionSize => 'Pozicijos dydis';

  @override
  String get chartLeverage => 'Svertas';

  @override
  String get chartLiquidationPrice => 'Likvidavimo kaina';

  @override
  String get chartYouHold => 'Turite';

  @override
  String polyPosIfReaches(String side) {
    return 'Jei $side pasieks';
  }

  @override
  String get polyPosWorthNow => 'Vertė dabar';

  @override
  String get polyPosWorthThen => 'Vertė tada';

  @override
  String get polyPosNow => 'Dabar';

  @override
  String polyPosIfWins(String side) {
    return 'Jei $side laimės';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Nustatyti pardavimą ties $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'nuo pirkimo už $price';
  }

  @override
  String get polyPosDragHint =>
      'Vilkite rodyklę ir pamatysite, kiek tai būtų verta';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent nuo $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Jūsų vid. $price';
  }

  @override
  String get chartNoData => 'Grafiko duomenų nėra';

  @override
  String get ledgerBetPrepared =>
      'Išlaidos leistos. Peržiūrėkite prognozę, kad tęstumėte.';

  @override
  String get moveAddPredictions => 'Pridėti į Prognozes';

  @override
  String get moveAddInvesting => 'Pridėti į Investavimą';

  @override
  String get moveWithdrawPredictions => 'Išimti iš Prognozių';

  @override
  String get moveWithdrawInvesting => 'Išimti iš Investavimo';

  @override
  String get moveBuyBitcoin => 'Pirkti bitcoin';

  @override
  String get dollarDeposit => 'Įnešimas į Dolerius';

  @override
  String get dollarWithdrawal => 'Dolerių išėmimas';

  @override
  String get moveSellBitcoin => 'Parduoti bitcoin';

  @override
  String get moveTransfer => 'Perkelti pinigus';

  @override
  String get moveVerb => 'Perkelti';

  @override
  String get moveToBitcoin => 'Perkelti į Bitcoin';

  @override
  String get moveAdd => 'Pridėti';

  @override
  String get moveWithdraw => 'Išimti';

  @override
  String get moveBuy => 'Pirkti';

  @override
  String get moveSell => 'Parduoti';

  @override
  String get moveFailure =>
      'Perkėlimo užbaigti nepavyko. Prieš bandydami dar kartą, patikrinkite jo būseną.';

  @override
  String get moveInvestingBalance => 'Jūsų Investavimo likutis';

  @override
  String moveAmountArrived(String amount) {
    return '$amount atėjo į jūsų Išlaidų paskyrą';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount išsiųsta į $name. Laukiama patvirtinimo.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operacijų',
      many: '$count operacijos',
      few: '$count operacijos',
      one: '$count operacija',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Leisti išlaidas prognozėms';

  @override
  String get ledgerSummaryContracts => 'Leidžiamos sutartys';

  @override
  String get ledgerPmEnableShareTrading =>
      'Leisti parduoti ir atsiimti laimėjimus';

  @override
  String get feeBitcoinNetwork => 'Bitcoin tinklas';

  @override
  String get feeLightningNetwork => 'Lightning mokėjimas';

  @override
  String get feePredictions => 'Prekyba prognozėmis';

  @override
  String get feeConversion => 'Valiutos konvertavimas';

  @override
  String get feeApp => 'Programėlės mokestis';

  @override
  String get feeNoHistory => 'Šiuo laikotarpiu mokesčių nėra';

  @override
  String get feeTotalPaid => 'Iš viso mokesčių';

  @override
  String feeShareOfTotal(String share) {
    return '$share% visų';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operacijų',
      many: '$count operacijos',
      few: '$count operacijos',
      one: '$count operacija',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Paskutinės $count min.';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Mažiau nei minimalus pavedimo dydis.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimali suma – $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Kiekvienas pavedimas turi būti bent $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount bus paimta iš jūsų Investavimo likučio.';
  }

  @override
  String get investingThinMarket =>
      'Ši rinka šiuo metu menkai likvidi. Galite gauti prastesnę kainą nei rodoma.';

  @override
  String get investingFeeApprovalFailed =>
      'Mokesčio patvirtinimas neužbaigtas. Bandykite dar kartą.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Nepavyko patikrinti Investavimo mokesčių nustatymų. Bandykite dar kartą.';

  @override
  String get investingViewOrders => 'Žiūrėti pavedimus';

  @override
  String get investingViewPositions => 'Žiūrėti pozicijas';

  @override
  String get investingBought => 'Nupirkta';

  @override
  String get investingSold => 'Parduota';

  @override
  String get investingBalanceUpdating => 'Jūsų likutis netrukus atsinaujins.';

  @override
  String get investingNoFillConfirmed => 'Įvykdymas nepatvirtintas';

  @override
  String get investingPartiallyClosed => 'Iš dalies uždaryta';

  @override
  String get investingPositionClosed => 'Pozicija uždaryta';

  @override
  String get investingAmountClosed => 'Uždaryta suma';

  @override
  String get investingExitPrice => 'Išėjimo kaina';

  @override
  String get investingProfitBeforeCosts =>
      'Pelnas / nuostolis (prieš mokesčius ir finansavimą)';

  @override
  String get investingStillOpen => 'Vis dar atvira';

  @override
  String get investingOrderAccepted => 'Pavedimas pateiktas';

  @override
  String get investingCloseOrderAccepted => 'Uždarymo pavedimas pateiktas';

  @override
  String get investingOrderPendingFill =>
      'Jūsų pavedimas priimtas. Jis gali būti vykdomas palaipsniui. Galite jį peržiūrėti arba atšaukti Investavime.';

  @override
  String get investingCurrentPrice => 'Dabartinė kaina';

  @override
  String get investingInsufficientBalance =>
      'Šiam sandoriui nepakanka likučio.';

  @override
  String get investingTradeRejected =>
      'Birža atmetė šį prašymą. Prieš bandydami dar kartą, peržiūrėkite savo pavedimus.';

  @override
  String get investingSubmissionUnknown =>
      'Birža nepatvirtino rezultato. Prieš bandydami dar kartą, patikrinkite pavedimus ir likutį.';

  @override
  String get betConfirmingWithVenue => 'Tikrinama su Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Tikrinama su birža…';

  @override
  String get investingOrderNotPlaced =>
      'Šis pavedimas nebuvo įvykdytas. Niekas nepateikta.';

  @override
  String get investingApprovalExpired =>
      'Patvirtinimas nebegalioja. Peržiūrėkite sandorį ir patvirtinkite jį dar kartą.';

  @override
  String investingLeverageCapped(int max) {
    return 'Jūsų regione Kute riboja svertą iki ${max}x.';
  }

  @override
  String get investingMarginMode => 'Maržos režimas';

  @override
  String get investingCrossMargin => 'Bendras likutis';

  @override
  String get investingIsolatedMargin => 'Atskiras likutis';

  @override
  String get investingReturnOnInvestment => 'Investicijų grąža';

  @override
  String get investingCollateral => 'Užstatas';

  @override
  String get investingFundingPaid => 'Sumokėtas finansavimas';

  @override
  String get investingFundingReceived => 'Gautas finansavimas';

  @override
  String get investingDepositsUnavailable =>
      'Įnašai į Investavimą laikinai negalimi';

  @override
  String get investingWithdrawalsUnavailable =>
      'Išėmimai iš Investavimo laikinai negalimi';

  @override
  String get betReceiptCost => 'Kaina';

  @override
  String get betReceiptPayout => 'Išmoka, jei laimėsite';

  @override
  String get betReceiptUpdating => 'Galutinės sumos atnaujinamos.';

  @override
  String get betViewPrediction => 'Žiūrėti prognozę';

  @override
  String get betSaleProceeds => 'Pajamos prieš mokesčius';

  @override
  String get betSaleReturn => 'Numatomas pelnas / nuostolis prieš mokesčius';

  @override
  String get betAddFundsToPredict => 'Papildykite lėšų, kad prognozuotumėte';

  @override
  String get betMarketNotReady =>
      'Ši rinka dar neatidaryta. Bandykite vėl po akimirkos.';

  @override
  String get betSaleNoBuyers =>
      'Šiuo metu šios baigties niekas neperka. Galite palaukti arba pasilikti vienetus.';

  @override
  String get betSaleTooThin =>
      'Šia kaina nepakanka pirkėjų. Bandykite mažesnę sumą arba palaukite.';

  @override
  String get betSaleBalanceChanged =>
      'Jūsų prieinami vienetai pasikeitė. Atnaujinkite poziciją ir peržiūrėkite dar kartą.';

  @override
  String get betMarketEndedReview =>
      'Ši rinka baigėsi. Atnaujinkite poziciją, kad pamatytumėte galimus veiksmus.';

  @override
  String get betApprovalRefresh =>
      'Nepavyko patikrinti jūsų patvirtinimo. Peržiūrėkite veiksmą dar kartą.';

  @override
  String get betActionNotCompleted =>
      'Šis veiksmas neužbaigtas. Prieš bandydami dar kartą, patikrinkite likutį ir veiklą.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Kripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Akcijos';

  @override
  String get investingCommodities => 'Žaliavos';

  @override
  String get investingIndices => 'Indeksai';

  @override
  String get investingPrelaunch => 'Prieš paleidimą';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Mažas likvidumas';

  @override
  String get investingStats => 'Statistika';

  @override
  String investingAboutMarket(String name) {
    return 'Apie $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Pagal dabartinę normą šios pozicijos laikymas kainuoja apie $amount per dieną.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Pagal dabartinę normą už šią poziciją mokama apie $amount per dieną, tačiau tai gali tapti išlaida.';
  }

  @override
  String get investingCancelled => 'Pavedimas atšauktas';

  @override
  String get investingAllCancelled => 'Pavedimai atšaukti';

  @override
  String get investingRecurringStopped => 'Pavedimas sustabdytas';

  @override
  String get investingCancelUnconfirmed =>
      'Atšaukimas nepatvirtintas. Prieš bandydami dar kartą, patikrinkite atvirus pavedimus.';

  @override
  String get investingOrderType => 'Pavedimo tipas';

  @override
  String get investingReference => 'Pavedimo nuoroda';

  @override
  String get investingCloseRemainderNote =>
      'Jūsų likutis netrukus atsinaujins. Atviruose pavedimuose patikrinkite, ar neliko uždarymo pavedimo.';

  @override
  String get betSalePending => 'Pardavimo būsena laukiama';

  @override
  String get betSalePendingDetail =>
      'Įvykdymas dar nepatvirtintas. Prieš bandydami dar kartą, patikrinkite pozicijas ir atvirus pavedimus.';

  @override
  String get betClaimUpdating =>
      'Atsiėmimas patvirtintas. Įskaityta suma atnaujinama.';

  @override
  String get betClaimAdded => 'Pridėta prie jūsų Prognozių likučio.';

  @override
  String get investingCancellationIncomplete =>
      'Kai kurių pavedimų nepavyko identifikuoti. Niekas neatšaukta. Atnaujinkite pavedimus ir bandykite dar kartą.';

  @override
  String get investingOrderCount => 'Pavedimai';

  @override
  String get investingCancellationDetails =>
      'Jau įvykdytos sumos lieka jūsų paskyroje.';

  @override
  String get betPreviousOrderChecked =>
      'Ankstesnis pavedimas patikrintas. Prieš tęsdami peržiūrėkite pavedimus ir likutį.';

  @override
  String get walletPortfolioAction => 'Portfelis';

  @override
  String get seeFullPortfolioAndActivity => 'Rodyti visą portfelį ir veiklą';

  @override
  String get walletActionsWalletChanged =>
      'Piniginė pasikeitė. Atidarykite veiksmų meniu iš naujo, kad tęstumėte.';

  @override
  String get ledgerBuilderReviewEach =>
      'Peržiūrėkite kiekvieną prognozę Ledger įrenginyje. Sąranka arba neaiškus pateikimas sustabdo portfelį.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Prijunkite Ledger, kad patikrintumėte prieinamas lėšas.';

  @override
  String get builderRunPaused =>
      'Portfelis sustabdytas. Prieš tęsdami peržiūrėkite būseną viršuje.';

  @override
  String get builderRunReviewRemaining => 'Peržiūrėti likusias prognozes';

  @override
  String get builderRunSummary => 'Portfelio pateikimai';

  @override
  String get builderOrderStatusPending =>
      'Pavedimo būsena laukiama. Prieš tęsdami patikrinkite jo būseną.';

  @override
  String get investingTwapPending =>
      'Jūsų ankstesnis laiko pavedimas gali jau būti vykdomas. Nauji laiko pavedimai blokuojami, kol paaiškės jo būsena. Prieš tęsdami patikrinkite Hyperliquid paskyrą.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Ankstesnis laiko pavedimas priimtas. Naujas pavedimas neišsiųstas. Prieš pateikdami kitą, peržiūrėkite paskyrą.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Ankstesnis laiko pavedimas nepriimtas. Naujas pavedimas neišsiųstas. Prieš bandydami dar kartą, peržiūrėkite pavedimą.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Ankstesnio laiko pavedimo laikotarpis baigėsi, o jo rezultatas taip ir nepatvirtintas. Naujas pavedimas neišsiųstas. Prieš pateikdami kitą, patikrinkite įvykdymus Hyperliquid paskyroje.';

  @override
  String get investingTotal => 'Investavimas iš viso';

  @override
  String get predictionsTotal => 'Prognozės iš viso';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount atviruose pavedimuose';
  }

  @override
  String get portfolioTabOpen => 'Atviros';

  @override
  String get portfolioTabOrders => 'Pavedimai';

  @override
  String get portfolioTabStatistics => 'Statistika';

  @override
  String get portfolioBalanceDollars => 'Doleriai';

  @override
  String get portfolioRebalance => 'Perbalansuoti';

  @override
  String get portfolioRebalanceMoving => 'Perkeliama į USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Perkeliama į USDB… užtruks kelias minutes';

  @override
  String get portfolioRebalanceHeldOrders => 'Laikoma atvirų pavedimų';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Paliekama kaip marža atviroms pozicijoms';

  @override
  String get portfolioRebalanceBelowMinimum =>
      'Mažiau nei minimali perkėlimo suma';

  @override
  String get portfolioRebalanceNotNow =>
      'Dabar nepavyko perkelti. Bakstelėkite Perbalansuoti ir bandykite dar kartą.';

  @override
  String get sendMoreThanAvailable => 'Tai daugiau, nei turite prieinama.';

  @override
  String get receiveRequestAmount => 'Prašoma suma';

  @override
  String get sendRecentRecipients => 'Naujausi';

  @override
  String get sendClipboardAddressFound =>
      'Iškarpinėje rastas adresas. Naudoti jį?';

  @override
  String get useIt => 'Naudoti';

  @override
  String get sendFailedTitle => 'Mokėjimas neišsiųstas';

  @override
  String get scannerCameraAccessOff =>
      'Prieiga prie kameros išjungta. Atidarykite Nustatymus, kad ją leistumėte.';

  @override
  String get openSettings => 'Atidaryti Nustatymus';

  @override
  String get sendChooseAccountFirst =>
      'Prieš siųsdami pasirinkite prieinamą paskyrą.';

  @override
  String get sendWaitForFee =>
      'Palaukite tinklo mokesčio, tada peržiūrėkite mokėjimą.';

  @override
  String get sendFeeEstimateFailed => 'Nepavyko įvertinti tinklo mokesčio.';

  @override
  String get lightningInvoiceMemo => 'Mokėjimas Kute naudotojui';

  @override
  String get sendEstimatedNetworkFee => 'Numatomas tinklo mokestis';

  @override
  String get searchInvestmentsHint => 'Ieškoti investicijų';

  @override
  String get searchPredictionsHint => 'Ieškoti prognozių';

  @override
  String get assetDollars => 'Doleriai';

  @override
  String get moveSourceDollarsSubtitle => 'Mokėkite iš savo Dolerių likučio';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Laikykite $device šalia ir atrakintą.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Atrakinkite Jade';

  @override
  String get hwSignUnlockJadeBody => 'Įveskite PIN įrenginyje.';

  @override
  String get hwSignReadyTitle => 'Paruošta siųsti';

  @override
  String get hwSignReadyBody =>
      'Jūsų įrenginys pasirašė. Kol neišsiųsite, iš piniginės niekas neišeina.';

  @override
  String get hwSignSendingTitle => 'Siunčiamas jūsų mokėjimas';

  @override
  String get hwSignSendingBody =>
      'Tai užtrunka kelias sekundes. Neuždarykite programėlės.';

  @override
  String get usdSendTitle => 'Siųsti dolerius';

  @override
  String get usdSendPickCoin =>
      'Pasirinkite, ką gaus gavėjas. Jūsų doleriai konvertuojami pakeliui.';

  @override
  String get usdSendAddressHint => 'Įklijuokite gavėjo adresą';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Tai nėra $network adresas.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Paskirties vietos dar įkeliamos. Bandykite vėl po akimirkos.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Šiuo metu paskirties vietų nėra. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String usdSendMinimum(String amount) {
    return 'Mažiausia suma, kurią galite siųsti: $amount.';
  }

  @override
  String get usdSendNotEnough => 'Neturite tiek dolerių.';

  @override
  String get usdSendFailed => 'Nepavyko išsiųsti. Jūsų doleriai nepajudėjo.';

  @override
  String get receiveOneOffTag => 'vienas mokėjimas';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Nebegalios po $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Vėluojantys įnašai gali gauti kitą kainą.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Neteisinga moneta ar tinklas? Pinigai gali būti prarasti.';

  @override
  String get receiveOneOffNewAddress => 'Gauti naują adresą';

  @override
  String get usdFlowStepCoin => 'Pasirinkite monetą';

  @override
  String get usdSendAmountSubtitle => 'Kiek dolerių siunčiate?';

  @override
  String get usdReceiveTitle => 'Gauti dolerius';

  @override
  String get usdReceivePickCoin =>
      'Pasirinkite, kas jums siunčiama. Tai pateks į jūsų dolerius.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Monetos dar įkeliamos. Bandykite vėl po akimirkos.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Šiuo metu monetų nėra. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get usdReceiveShareStep => 'Bendrinkite tai';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Šiuo adresu siųskite tik $asset $network tinkle.';
  }

  @override
  String get usdReceiveCreating => 'Ruošiamas jūsų adresas.';

  @override
  String get receiveAlsoAccepts => 'Taip pat priima';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Monetos dar įkeliamos. Bandykite vėl po akimirkos.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Pasirinkite, kas jums siunčiama. Tai ateis kaip bitcoin.';

  @override
  String get receivePickNetwork => 'Kuris tinklas?';

  @override
  String get betAdvancedSale => 'Išplėstinis pardavimas';

  @override
  String get betSaleStatusChecked => 'Pardavimo būsena patikrinta';

  @override
  String get betSaleStatusCheckedDetail =>
      'Peržiūrėkite pozicijas ir atvirus pavedimus, kad pamatytumėte pardavimo rezultatą.';

  @override
  String get betSoldConfirming => 'Parduota · tvirtinama';

  @override
  String get betSaleNotMatched =>
      'Jūsų kaina neliko pirkėjų, todėl niekas nebuvo parduota. Jūsų vienetai saugūs.';

  @override
  String get betSaleFailedOnChain =>
      'Pardavimas suderintas, bet tinkle neįvyko. Vienetai vis dar jūsų.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Parduota $sold iš $total vnt. po $price. $remaining vnt. vis dar parduodama jūsų kaina.';
  }

  @override
  String get betSaleSettlingNote =>
      'Atsiskaitoma tinkle. Jūsų likutis netrukus atsinaujins.';

  @override
  String get betPlacingPrediction => 'Pateikiama prognozė…';

  @override
  String get betMatchedConfirming => 'Suderinta · tvirtinama';

  @override
  String get betSettingUpWallet => 'Nustatoma jūsų prognozių piniginė…';

  @override
  String get betSetupSlow =>
      'Jūsų Prognozių paskyra dar ruošiama. Tai gali užtrukti minutę. Netrukus bandykite vėl.';

  @override
  String get betSetupFailed =>
      'Nepavyko baigti ruošti jūsų Prognozių paskyros. Jūsų pinigai saugūs. Bandykite vėl.';

  @override
  String get betVenueBalanceRefused =>
      'Šiai rinkai nepakanka likučio arba leidimo. Jūsų pinigai saugūs. Pabandykite mažesnę sumą.';

  @override
  String get betVenueSettling =>
      'Polymarket dar atsiskaito už ankstesnį sandorį jūsų likutyje. Jūsų pinigai saugūs. Pabandykite vėl po akimirkos.';

  @override
  String get betDepositStillConverting =>
      'Jūsų įnašas dar ruošiamas naudoti. Bandykite vėl po akimirkos.';

  @override
  String get betPreviousStillPlacing =>
      'Jūsų paskutinė prognozė dar teikiama. Po akimirkos patikrinkite jos būseną.';

  @override
  String get betApprovingSpend => 'Suteikiamas leidimas…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Nupirkta $bought iš $total vnt. po $price. Jūsų kaina daugiau pardavėjų nebuvo, todėl likusi dalis nenupirkta.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Parduota $sold iš $total vnt. po $price. Jūsų kaina daugiau pirkėjų nebuvo, todėl likusi dalis neparduota.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Nupirkta $bought iš $total vnt. po $price. Likusi dalis laukia jūsų kaina Atviruose pavedimuose.';
  }

  @override
  String get betBuyNotMatched =>
      'Jūsų kaina neliko pardavėjų, todėl nieko nenupirkta. Jūsų pinigai neišleisti.';

  @override
  String get betBuyFailedOnChain =>
      'Prognozė suderinta, bet tinkle neįvyko. Jūsų pinigai neišleisti.';

  @override
  String get sendAlsoSendsTo => 'Taip pat siunčia į';

  @override
  String get ledgerSellOrderType => 'Pavedimo tipas';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Šios sąlygos fiksuotos. Jūsų Ledger peržiūri ir pasirašo būtent šį pavedimą.';

  @override
  String get betSharesToSell => 'Parduodami vienetai';

  @override
  String get betPricePerShare => 'Vieneto kaina';

  @override
  String get betOrderDuration => 'Trukmė';

  @override
  String get betUntilCanceled => 'Kol bus atšauktas';

  @override
  String get advancedFillsNow => 'Įvykdoma iškart';

  @override
  String get advancedRests => 'Laukia knygoje';

  @override
  String get betLimitOrderFilled => 'Ribotas pavedimas įvykdytas';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Nupirkta $shares $outcome dalių už $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Pasirinkite kainą $step žingsniais.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Pasirinkite kainą nuo $low iki $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Mažiausias pavedimas čia – $count dalių.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count dalių atviruose pavedimuose';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Parduoti laisvos tik $count dalys. Likusios yra jūsų atviruose pavedimuose.';
  }

  @override
  String get ordersCancelAllTitle => 'Atšaukti visus pavedimus?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bus pašalinti $count atviri pavedimai:',
      one: 'Bus pašalintas 1 atviras pavedimas:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Palikti pavedimus';

  @override
  String get betOrderTypeRow => 'Pavedimo tipas';

  @override
  String get betReservedRow => 'Rezervuota';

  @override
  String get betProceedsToPredictions => 'Į Prognozes';

  @override
  String get betYourPosition => 'Jūsų pozicija';

  @override
  String get betAdvancedSaleSellingAll => 'Parduodama visa jūsų pozicija';

  @override
  String get moveWithdrawDestinationHint =>
      'Pasirinkite, kas pateks į jūsų išlaidų paskyrą.';

  @override
  String get moveDestDollarsSubtitle => 'Į jūsų Dolerių likutį';

  @override
  String get moveConversionOngoing => 'Vyksta konvertavimas';

  @override
  String get quotedReceiveExpired =>
      'Šis adresas nebegalioja. Nesiųskite kito mokėjimo. Jei jau sumokėjote, patikrinkite Veiklą.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Tikimasi gauti $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Jūsų paskyra pasikeitė. Uždarykite tai ir pradėkite iš naujo.';

  @override
  String get onetimeRefundAddressTitle => 'Grąžinimo adresas';

  @override
  String get optionalLabel => 'Neprivaloma';

  @override
  String get quotedReceiveReturnsTo => 'Grąžinama į';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Grąžinta į $address tinkle $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Patvirtinkite $amount išėmimą su iki $fee tinklo mokesčiu. Maksimali nurašoma suma: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Nepavyko patikrinti tinklo aktyvavimo mokesčio. Bandykite dar kartą.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Tinklo aktyvavimo mokestis pasikeitė. Peržiūrėkite šį išėmimą dar kartą.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Palikite 1 USDC tinklo aktyvavimo mokesčiui, tada bandykite dar kartą.';

  @override
  String get salProgressPreparing => 'Ruošiamas atsakymas…';

  @override
  String get salProgressReading => 'Skaitomas jūsų klausimas…';

  @override
  String get salProgressConnecting => 'Sujungiama informacija…';

  @override
  String get salProgressWriting => 'Dėliojami žodžiai…';

  @override
  String get salProgressChecking => 'Tikrinama informacija…';

  @override
  String get receiveOwnRefundAddress =>
      'Grąžinimams naudokite savo piniginės adresą, kuriam nereikia pastabos ar žymos.';

  @override
  String get standingDepositsRefund => 'Prašyti grąžinimo';

  @override
  String get standingDepositsRefundRequested =>
      'Grąžinimo paprašyta. Jis dar neišsiųstas.';

  @override
  String get standingDepositsRefundNote =>
      'Grąžinkite šį įnašą į jūsų valdomą adresą šaltinio tinkle. Gali būti taikomi tinklo mokesčiai.';

  @override
  String get standingDepositsOperatorRefund =>
      'Šiam įnašui grąžinti reikia teikėjo pagalbos.';

  @override
  String get standingDepositsUnknownRefund =>
      'Tikrinama grąžinimo būsena. Nepateikite kito prašymo.';

  @override
  String get activityNeedsReturn => 'Reikia grąžinti';

  @override
  String get activityReturnRequested => 'Grąžinimo paprašyta';

  @override
  String get betOrderAcceptedPendingFill =>
      'Pavedimas priimtas. Įvykdymą patikrinkite pozicijose ir atviruose pavedimuose.';

  @override
  String get betAccountUnavailable =>
      'Nepavyko patikrinti jūsų Prognozių paskyros. Atnaujinkite Prognozes ir bandykite dar kartą.';

  @override
  String get betConnectionUnavailable =>
      'Nepavyko pasiekti Polymarket. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get betConnectionSlowNotSent =>
      'Jūsų ryšys lėtas, todėl šis pavedimas nebuvo išsiųstas.';

  @override
  String get betFeesUnavailable =>
      'Nepavyko patikrinti sandorių mokesčių. Atnaujinkite įvertinimą ir bandykite dar kartą.';

  @override
  String get betMarketUnavailable =>
      'Ši rinka dar negali priimti šio pavedimo. Atnaujinkite rinką ir bandykite dar kartą.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket atmetė pavedimo formatą. Pavedimas nepateiktas.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Šia kaina nepakanka prieinamų vienetų. Bandykite mažesnę sumą arba palaukite.';

  @override
  String get betSideMismatchStopped =>
      'Pavedimas neatitiko jūsų pasirinktos pusės, todėl niekas nebuvo pateikta. Patikrinkite pasirinkimą ir bandykite dar kartą.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Šia kaina dabar galima įvykdyti iki $amount. Niekas nenupirkta. Bandykite šią sumą ar mažesnę.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Kaina pakilo iki $price, virš jūsų ribos $limit, todėl niekas nenupirkta. Bandykite dar kartą nauja kaina.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Iki $price už dalį';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Bandyti dar kartą už $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Kaina nukrito iki $price, žemiau jūsų ribos $limit, todėl niekas neparduota. Bandykite dar kartą nauja kaina.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investavimas ir Prognozės';

  @override
  String get walletsEvmKey => 'Investavimo ir Prognozių raktas';

  @override
  String get walletsInvestingAccount => 'Investavimo paskyra';

  @override
  String get walletsInvestingAccountNote =>
      'Jūsų Investavimo lėšos Hyperliquid platformoje yra šiuo adresu. Tai jūsų Investavimo ir Prognozių rakto adresas. Saugu bendrinti. Jis nesuteikia prieigos prie jūsų lėšų.';

  @override
  String get walletsPredictionsWallet => 'Prognozių piniginė';

  @override
  String get walletsPredictionsWalletNote =>
      'Jūsų Prognozių lėšos yra šioje Polymarket išmaniojoje piniginėje, kurią valdo jūsų Investavimo ir Prognozių raktas. Saugu bendrinti. Ji nesuteikia prieigos prie jūsų lėšų.';

  @override
  String get walletsEvmNotSetUp => 'Dar nenustatyta';

  @override
  String get walletsEvmFormatStandard => 'Standartinis formatas';

  @override
  String get walletsEvmFormatLegacy => 'Senesnis formatas';

  @override
  String get walletsPrivateKey => 'Privatusis raktas';

  @override
  String get walletsPrivateKeyWarning =>
      'Kas turi šį raktą, valdo jūsų Investavimo ir Prognozių lėšas. Niekada juo nesidalykite.';

  @override
  String get walletsShowPrivateKey => 'Rodyti raktą';

  @override
  String get walletsPrivateKeyCopied =>
      'Raktas nukopijuotas. Iškarpinė bus išvalyta po 60 sekundžių.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Nepavyko nuskaityti šio rakto. Bandykite dar kartą.';

  @override
  String get settingsNotifications => 'Pranešimai';

  @override
  String get settingsNotificationsOn => 'Įjungta';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Išjungta · Bakstelėkite, kad įjungtumėte';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Išjungta · Įjunkite įrenginio Nustatymuose';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Įjunkite Kute pranešimus įrenginio Nustatymų programėlėje.';

  @override
  String get buyUnavailableTitle => 'Pirkti negalima';

  @override
  String get buyUnavailableBody => 'Šiuo metu nėra prieinamų pirkimo teikėjų.';

  @override
  String get capabilityComingSoon => 'Netrukus.';

  @override
  String get capabilityRegionRestricted =>
      'Ši funkcija ribojama regione, kuriame, atrodo, yra jūsų interneto ryšys. Jei esate ne ten, patikrinkite VPN nustatymus.';

  @override
  String get capabilityUpdateRequired =>
      'Atnaujinkite Kute iki naujausios versijos, kad galėtumėte naudoti šią funkciją.';

  @override
  String get capabilityDeviceRestricted =>
      'Ši funkcija šiame įrenginyje negalima.';

  @override
  String get capabilityAccountRestricted =>
      'Ši funkcija jūsų paskyrai dar negalima.';

  @override
  String get capabilityCountryUnknown =>
      'Nepavyko patvirtinti jūsų regiono su Kute. Bandykite dar kartą.';

  @override
  String get capabilityPolicyUnavailable =>
      'Nepavyko patikrinti prieinamumo su Kute. Bandykite dar kartą.';

  @override
  String get capabilityOfflineGrace =>
      'Šiuo metu Kute nepasiekiamas. Pagal paskutinį patikrinimą tai vis dar prieinama.';

  @override
  String get capabilityUnavailable => 'Ši funkcija Kute šiuo metu negalima.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Didesnis nei ${maxLeverage}x svertas jūsų regione negalimas.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider ribojamas regione, kuriame, atrodo, yra jūsų interneto ryšys. Jei esate ne ten, patikrinkite VPN nustatymus.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Nepavyko patikrinti prieinamumo su $provider. Bandykite dar kartą.';
  }

  @override
  String get tradingNotAvailableInRegion => 'Prekyba jūsų regione negalima.';

  @override
  String get gateNotAvailableFromConnection => 'Negalima per šį ryšį';

  @override
  String get gatePredictionsUnavailable => 'Prognozės negalimos';

  @override
  String get gateInvestingUnavailable => 'Investavimas negalimas';

  @override
  String get capabilityRegionTitle => 'Jūsų regione negalima';

  @override
  String get capabilityNotAvailableNow => 'Šiuo metu negalima';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nepasiekiama: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Jei esate ne ten, patikrinkite VPN nustatymus.';

  @override
  String get checkConnection => 'Patikrinti ryšį';

  @override
  String get gateUnavailableTitle => 'Negalima';

  @override
  String get ledgerInvestingUnavailable =>
      'Investavimas su Ledger šiuo metu negalimas.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prognozės su Ledger šiuo metu negalimos.';

  @override
  String get salActionUnavailable => 'Šis veiksmas negalimas.';

  @override
  String get salPredictionMarketUnavailable => 'Ši prognozių rinka negalima.';

  @override
  String get salMarketUnavailable => 'Ši rinka negalima.';

  @override
  String get salOpenFromOrder =>
      'Atidarykite Klausti Sal iš pavedimo, kad galėtumėte naudoti šį valdiklį.';

  @override
  String get salCouldNotOpenMarket =>
      'Nepavyko atidaryti šios rinkos. Bandykite dar kartą.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Nepalaikomas arba neteisingas adreso formatas';

  @override
  String get errorCopyDepositTermsChanged =>
      'Įnašo sąlygos pasikeitė. Bandykite dar kartą.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Daugkartinio įnašo sąlygos pasikeitė. Naudokite vienkartinį įnašo adresą.';

  @override
  String get errorCopyFeesUnavailable =>
      'Nepavyko įkelti mokesčių. Bandykite dar kartą.';

  @override
  String get errorCopyWalletNameLength =>
      'Įveskite iki 60 simbolių piniginės pavadinimą.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Pasirinkite palaikomą Bitcoin adreso tipą.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Įveskite tinkamą 12 žodžių atkūrimo frazę.';

  @override
  String get feeUiEstimatedFees => 'Numatomi mokesčiai';

  @override
  String get feeUiNetworkActivation => 'Tinklo aktyvavimas';

  @override
  String get feeUiNetworkActivationUpTo => 'Tinklo aktyvavimas (iki)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Mokesčių nustatymai negalimi';

  @override
  String get fillExecutionPrice => 'Įvykdymo kaina';

  @override
  String get fillDirection => 'Kryptis';

  @override
  String get fillId => 'Įvykdymo ID';

  @override
  String get ledgerTotalWithdrawal => 'Bendras išėmimas';

  @override
  String get hlFillLiquidated => 'Pozicija likviduota';

  @override
  String get hlFillBoughtAsset => 'Turtas nupirktas';

  @override
  String get hlFillSoldAsset => 'Turtas parduotas';

  @override
  String get hlFillOpened => 'Pozicija atidaryta';

  @override
  String get hlFillClosed => 'Pozicija uždaryta';

  @override
  String get hlFillReversed => 'Pozicija apversta';

  @override
  String get hlFillAdded => 'Padidinta pozicija';

  @override
  String get hlFillReduced => 'Sumažinta pozicija';

  @override
  String get hlFillTradeFilled => 'Sandoris įvykdytas';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naujų pranešimų',
      many: '$count naujo pranešimo',
      few: '$count nauji pranešimai',
      one: '$count naujas pranešimas',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Jūsų pranešimai';

  @override
  String get notificationsLoadFailedRetry =>
      'Nepavyko įkelti pranešimų. Bandyti vėl';

  @override
  String get notificationsEmpty =>
      'Čia rodomos išspręstos prognozės ir uždaromi sandoriai.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Nepavyko atnaujinti sandorių. Bandyti vėl';

  @override
  String poweredByProvider(String provider) {
    return 'Veikia su $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Smarkiai dirbame, kad $title atsirastų Kute. Sekite naujienas!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount atkeliauja · įnašas apdorojamas';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount išeina · išėmimas apdorojamas';
  }

  @override
  String get btcPredictPriceToBeat => 'Kaina, kurią reikia viršyti';

  @override
  String get liveBadge => 'Tiesiogiai';

  @override
  String get addWalletCreateNew => 'Sukurti naują piniginę';

  @override
  String get addWalletCreateNewSubtitle =>
      'Akimirksniu paruošiama kasdienėms išlaidoms.';

  @override
  String get addWalletRecover => 'Atkurti piniginę';

  @override
  String get addWalletRecoverSubtitle =>
      'Atkurkite su 12/24 atkūrimo žodžiais.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Neprijungiamas pasidaromas pasirašymo įrenginys';

  @override
  String get addWalletKruxSubtitle =>
      'Atvirojo kodo neprijungiamas pasirašymo įrenginys';

  @override
  String get addWalletOther => 'Kita piniginė';

  @override
  String get addWalletOtherSubtitle => 'QR kodas, failas arba įklijavimas';

  @override
  String get addWalletTrackSubtitle =>
      'Stebėkite bet kurį Bitcoin adresą (tik peržiūra).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importuoti $device';
  }

  @override
  String get addWalletImportWallet => 'Importuoti piniginę';

  @override
  String get btcSetupSubtitle =>
      'Sukurkite naują piniginę arba atkurkite turimą.';

  @override
  String get btcSetupCreateSubtitle =>
      'Atskira piniginė su nauja 12 žodžių atkūrimo fraze.';

  @override
  String get btcSetupRecoverTitle => 'Atkurti su 12 žodžių';

  @override
  String get btcSetupRecoverSubtitle =>
      'Atkurkite Bitcoin piniginę su jos atkūrimo fraze.';

  @override
  String get btcSetupUnlockFirst =>
      'Prieš pridėdami piniginę, atrakinkite Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Nepavyko sukurti Bitcoin piniginės. Patikrinkite pavadinimą ir bandykite dar kartą.';

  @override
  String get btcSetupCreateTitle => 'Sukurti Bitcoin piniginę';

  @override
  String get btcSetupCreateBody =>
      'Siųskite ir gaukite Bitcoin su atskira 12 žodžių atkūrimo fraze.';

  @override
  String get btcSetupBackupTitle => 'Išsaugokite savo 12 žodžių';

  @override
  String get btcSetupBackupBody =>
      'Užsirašykite juos ir laikykite saugioje vietoje. Jų reikės šiai piniginei atkurti.';

  @override
  String get btcSetupCreateOrRecover => 'Sukurti arba atkurti su 12 žodžių';

  @override
  String get kuteTagline01 =>
      'Senoji sistema nebuvo sukurta jums. Todėl sukūrėme naują.';

  @override
  String get kuteTagline02 =>
      'Jie pinigus padarė sudėtingus. Mes padarėme juos paprastus.';

  @override
  String get kuteTagline03 => 'Turtui kurti leidimo nereikia.';

  @override
  String get kuteTagline04 => 'Jūsų pinigai. Jūsų ateitis. Jūsų sąlygos.';

  @override
  String get kuteTagline05 =>
      'Turėkite truputį šiandien. Turėkite savo ateitį rytoj.';

  @override
  String get kuteTagline06 => 'Nustokite nuomotis ateitį. Pradėkite ją turėti.';

  @override
  String get kuteTagline07 => 'Ateitis priklauso tiems, kurie ją kuria.';

  @override
  String get kuteTagline08 => 'Jūs neatsilikote. Jūs tik pradedate.';

  @override
  String get kuteTagline09 => 'Dideli dalykai prasideda nuo mažų.';

  @override
  String get kuteTagline10 => 'Sunkiausia yra pradėti. Jūs jau pradėjote.';

  @override
  String get kuteTagline11 =>
      'Šviesesnės dienos neateis pačios. Jūs jas kuriate.';

  @override
  String get kuteTagline12 =>
      'Geriausias laikas pradėti buvo vakar. Antras geriausias yra dabar.';

  @override
  String get splashTagline => 'Pokyčiai prasideda nuo jūsų';

  @override
  String get shareCodeTitle => 'Kvieskite draugus, uždirbkite kartu';

  @override
  String get shareCodeStartUsing => 'Pradėti naudoti Kute';

  @override
  String get shareCodeSettingUp => 'Ruošiamas jūsų kodas…';

  @override
  String get shareCodeTimedOut =>
      'Jūsų kodas kuriamas. Jį bet kada rasite skiltyje Nustatymai → Rekomendacijų programa.';

  @override
  String get referrerCaptureInvalid =>
      'Nepavyko patikrinti jūsų kvietimo kodo. Jei jį turite, įveskite rankiniu būdu.';

  @override
  String get referrerCodeNotFound =>
      'Tokio kodo neradome. Pasitikrinkite su draugu.';

  @override
  String get referrerCodeNetwork =>
      'Nepavyko patikrinti kodo. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier partnerio kvietimas';
  }

  @override
  String get referrerGotCode => 'Turite draugo kodą?';

  @override
  String get referrerCodeAdded => 'Kodas pridėtas';

  @override
  String get referrerAddLater =>
      'Jį taip pat galite pridėti vėliau skiltyje Nustatymai → Rekomendacijų programa (per 7 dienas).';

  @override
  String get referrerSkip => 'Praleisti, neturiu kodo';

  @override
  String get recoverBtcFailed =>
      'Nepavyko atkurti Bitcoin piniginės. Patikrinkite 12 žodžių ir bandykite dar kartą.';

  @override
  String get recoverOriginalAddressType => 'Pradinis adreso tipas';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Pasirinkite tipą, kurį naudojo atkuriama piniginė.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresai prasideda $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Sukurta $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Rasta šiame įrenginyje. Prieš atkurdami patikrinkite, ar likutis atrodo teisingas.';

  @override
  String get recoverOlderVersionSection =>
      'Iš senesnės versijos šiame telefone';

  @override
  String get recoverOlderVersionWallet => 'Piniginė iš senesnės versijos';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Atidaroma tos versijos naudotu PIN kodu';

  @override
  String get recoverOlderVersionIcloud => 'Išsaugota „iCloud Keychain“';

  @override
  String get recoverOlderVersionEnterPin =>
      'Įveskite tos versijos naudotą PIN kodą';

  @override
  String get recoverOlderVersionFailed => 'Šios kopijos atkurti nepavyko.';

  @override
  String get restoreRescueOfferBody =>
      'Jūsų piniginių kopijos iš senesnės „Kute“ versijos vis dar yra šiame telefone. Naudoti jas, o ne pradėti iš naujo?';

  @override
  String get restoreRescueOfferConfirm => 'Naudoti išsaugotas kopijas';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Patvirtinkite, kad atidarytumėte $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Sukurti naują piniginę';

  @override
  String get btcSetupWalletNameHint => 'Piniginės pavadinimas';

  @override
  String get salControlUnavailable => 'Šis valdiklis šiame ekrane negalimas.';

  @override
  String get salChatWith => 'Kalbėtis su Sal';

  @override
  String get salUnavailable => 'Sal šiuo metu nepasiekiamas.';

  @override
  String get salDisclaimer =>
      'Faktinė DI informacija. Tai nėra investavimo patarimas.';

  @override
  String get salAskQuestionHint => 'Užduokite klausimą';

  @override
  String get salStopResponse => 'Sustabdyti atsakymą';

  @override
  String get salSendQuestion => 'Siųsti klausimą';

  @override
  String get salPrivateDetailsRemoved => 'Privati informacija pašalinta';

  @override
  String get salPrivateInputBlocked =>
      'Pašalinkite privačią informaciją, pvz., piniginių adresus, atkūrimo frazes, el. pašto adresus ar asmeninių sąskaitų sumas, tada užduokite bendrą klausimą.';

  @override
  String get salAlreadyAccepted =>
      'Šis klausimas jau priimtas. Jis nepanaudojo dar vieno klausimo iš jūsų dienos limito.';

  @override
  String get salResponseStopped => 'Atsakymas sustabdytas.';

  @override
  String get salResponseStoppedEarly => 'Atsakymas sustabdytas nebaigtas.';

  @override
  String get salResetNextDaily => 'per kitą dienos atnaujinimą';

  @override
  String salResetAt(String time, String day, String month) {
    return '$month-$day $time';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Panaudojote šiandienos klausimus. Jūsų limitas atsinaujins $reset. Rinkų ieškoti vis tiek galite.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'maždaug po $minutes min.';
  }

  @override
  String get salRetryInAMinute => 'maždaug po minutės';

  @override
  String get salRetryInAMoment => 'po akimirkos';

  @override
  String salRateLimited(String when) {
    return 'Kol kas pasiekėte klausimų limitą. Paklauskite dar kartą $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Atsiprašau, dabar nepavyko to suformuluoti. Gal galite perfrazuoti?';

  @override
  String get salStubReceiveLightning =>
      'Kute programėlėje bakstelėkite Gauti ir pasirinkite išlaidų piniginę. Galite bendrinti jos Lightning adresą arba QR kodą. Norėdami paprašyti konkrečios sumos, atidarykite „Daugiau parinkčių“, pasirinkite „Prašyti konkrečios sumos“, įveskite sumą ir bakstelėkite „Sukurti prašymą“. Bendrinkite prašymą arba QR kodą su siuntėju. Įprasta Bitcoin, aparatinė ar tik stebėjimo paskyra gauna grandinėje. Norėdami gauti per Lightning, pasirinkite išlaidų piniginę.';

  @override
  String get salStubReceiveBitcoin =>
      'Kute programėlėje bakstelėkite Gauti ir pasirinkite paskyrą, kuri turi gauti Bitcoin. Bendrinkite jos Bitcoin adresą arba QR kodą su siuntėju. Išlaidų piniginė taip pat palaiko Lightning. Įprasta Bitcoin paskyra gauna tiesiai grandinėje.';

  @override
  String get salStubSendBuy =>
      'Kute programėlėje bakstelėkite Gauti, kad gautumėte Bitcoin iš kitos piniginės. Norėdami pirkti, Pradžios ekrane bakstelėkite Pirkimas ir sekite Cash App pirkimo eigą. Norėdami siųsti, bakstelėkite Siųsti, pasirinkite šaltinio paskyrą, įveskite sumą, tada nuskaitykite arba įklijuokite gavėją lauke „Siųsti“. Peržiūrėkite paskirtį ir mokestį, tada patvirtinkite mokėjimą. Įprastos Bitcoin paskyros siunčia grandinėje. Išlaidų piniginė taip pat palaiko Lightning. Atidarius Investavimo poziciją bitcoin, Bitcoin į piniginę nepatenka.';

  @override
  String get salStubWallets =>
      'Kute turi išlaidų piniginę Bitcoin ir Lightning. Skiltyje Pridėti piniginę „Bitcoin piniginė“ sukuria atskirą grandinės paskyrą su nauja 12 žodžių atkūrimo fraze arba atkuria esamą frazę. Jos atsarginė kopija rodoma atskirai skiltyje Seeds. Tik stebėjimo paskyros stebi Bitcoin nesaugodamos pasirašymo raktų. Visus atkūrimo žodžius laikykite privačiai ir įveskite juos tik piniginės atkūrimo ekrane, niekada ne Sal.';

  @override
  String get salStubLimitOrder =>
      'Limitinis pavedimas nustato didžiausią kainą, kurią mokėsite pirkdami, arba mažiausią kainą, kurią priimsite parduodami. Jis gali būti įvykdytas iš dalies arba likti neįvykdytas, jei rinka nepasieks tos kainos.';

  @override
  String get salStubLeverage =>
      'Svertas sukuria didesnę poziciją nei ją palaikanti marža. Jis padidina ir pelną, ir nuostolius. Likvidavimas gali įvykti, kai marža nebeatitinka rinkos palaikymo reikalavimo.';

  @override
  String get salStubFunding =>
      'Amžinieji kontraktai neturi galiojimo pabaigos. Finansavimo mokėjimai tarp long ir short pozicijų padeda išlaikyti kontrakto kainą arti jo atskaitos kainos. Norma ir tai, kas moka, gali keistis.';

  @override
  String get salStubRecoveryPhrase =>
      'Atkūrimo frazė gali atkurti prieigą prie piniginės. Kas ją turi, gali valdyti piniginę. Laikykite ją privačiai ir niekada neįklijuokite jos į Sal ar pagalbos pokalbį.';

  @override
  String get salStubApy =>
      'APY nurodo metinę grąžą, įskaitant sudėtines palūkanas. Rodoma norma gali keistis ir negarantuoja būsimos grąžos.';

  @override
  String get salStubPredictionMarket =>
      'Prognozių rinkoje prekiaujama kontraktais, susietais su nurodytu įvykiu. Rezultatą nustato rinkos paskelbtos išsprendimo taisyklės. Kainos atspindi prekybos aktyvumą ir negarantuoja baigties.';

  @override
  String get salStubStocksPerps =>
      'Akcija reiškia nuosavybę įmonėje. Amžinasis kontraktas yra išvestinė priemonė be galiojimo pabaigos ir gali būti susijęs su finansavimo ir likvidavimo rizika. Su akcija susietas amžinasis kontraktas nesuteikia įmonės akcijų nuosavybės.';

  @override
  String get salStubOffline =>
      'Sal šiuo metu negali gauti dabartinės viešos informacijos. Netrukus bandykite dar kartą. Vis tiek galite užduoti bendrą klausimą apie pavedimų tipus, svertą ar prognozių rinkas.';

  @override
  String get salStubLiveUnavailable => 'Tiesioginė informacija negalima.';

  @override
  String searchNoResultsFor(String query) {
    return 'Nėra rezultatų pagal „$query“';
  }

  @override
  String get searchTypeToSearchMarkets => 'Rašykite, kad ieškotumėte rinkų';

  @override
  String get searchMarketsHint => 'Ieškoti rinkų';

  @override
  String get searchYourWallet => 'Ieškoti piniginėje';

  @override
  String get searchNoMatchingActivity => 'Atitinkančios veiklos nėra';

  @override
  String searchYourPosition(String outcome) {
    return 'Jūsų pozicija · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar $count būdų prekiauti $ticker',
      many: 'Dar $count būdo prekiauti $ticker',
      few: 'Dar $count būdai prekiauti $ticker',
      one: 'Dar $count būdas prekiauti $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Ieškoma rinkų…';

  @override
  String get searchFilterAll => 'Visi';

  @override
  String get searchSearching => 'Ieškoma…';

  @override
  String get salViewMarket => 'Žiūrėti rinką';

  @override
  String get salPredictionsMarket => 'Prognozių rinka';

  @override
  String get salMarket => 'Rinka';

  @override
  String get salStockLinkedInvestingMarket =>
      'Su akcijomis susieta Investavimo rinka';

  @override
  String get salCryptoInvestingMarket => 'Kripto Investavimo rinka';

  @override
  String get salSpotMarket => 'Spot rinka';

  @override
  String get salStockLinkedSpotMarket => 'Su akcijomis susieta spot rinka';

  @override
  String get salInvestingMarket => 'Investavimo rinka';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Vieša veikla';

  @override
  String get salMarkPrice => 'Žymėjimo kaina';

  @override
  String get salResolutionRules => 'Išsprendimo taisyklės';

  @override
  String get salStockLinkedDisclaimer =>
      'Su akcijomis susietas produktas, ne bazinių akcijų nuosavybė.';

  @override
  String salAsOf(String date) {
    return '$date duomenimis';
  }

  @override
  String get salShowLess => 'Rodyti mažiau';

  @override
  String salShowMore(int count) {
    return 'Rodyti dar $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Sandoris: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Atskleista: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Nepavyko atidaryti šio šaltinio.';

  @override
  String get tnPredictionWon => 'Prognozė laimėta';

  @override
  String get tnPredictionLost => 'Prognozė pralaimėta';

  @override
  String get tnPredictionSettled => 'Prognozė atsiskaityta';

  @override
  String get tnPredictionBought => 'Prognozė nupirkta';

  @override
  String get tnPredictionSold => 'Prognozė parduota';

  @override
  String get tnTradeClosedProfit => 'Sandoris uždarytas su pelnu';

  @override
  String get tnTradeClosed => 'Sandoris uždarytas';

  @override
  String get tnClosingFill => 'Uždarymo įvykdymas';

  @override
  String get tnSettlementPayout => 'Atsiskaitymo išmoka';

  @override
  String get tnPositionCostBasis => 'Pozicijos savikaina';

  @override
  String get tnReturnLessCost => 'Grąža atėmus savikainą';

  @override
  String get tnProfitDetails => 'Pelno informacija';

  @override
  String get tnFeesMayAffect =>
      'Papildomi mokesčiai gali paveikti grynąjį pelną';

  @override
  String get tnResult => 'Rezultatas';

  @override
  String get tnCheckClaimStatus =>
      'Atidarykite Pozicijas, kad patikrintumėte atsiėmimo būseną';

  @override
  String get tnNetProfit => 'Grynasis pelnas';

  @override
  String get tnTradingPnl => 'Sandorių pelnas';

  @override
  String get tnAllTradingFees => 'Visi sandorių mokesčiai';

  @override
  String get tnFunding => 'Gautas / sumokėtas finansavimas';

  @override
  String get tnIncludes => 'Apima';

  @override
  String get tnIncludesAllCloses =>
      'Atidarymą, dalinius uždarymus ir galutinį uždarymą';

  @override
  String get tnClosedPnlExchange => 'Uždarytas pelnas (birža)';

  @override
  String get tnFillFee => 'Įvykdymo mokestis';

  @override
  String get tnFilledSize => 'Įvykdytas dydis';

  @override
  String get tnFillPrice => 'Įvykdymo kaina';

  @override
  String get tnAccounting => 'Apskaita';

  @override
  String get tnSeeTradeHistory =>
      'Visus mokesčius ir finansavimą rasite sandorių istorijoje';

  @override
  String get tnClaimCredited => 'Atsiėmimas įskaitytas';

  @override
  String get tnAverageFillPrice => 'Vidutinė įvykdymo kaina';

  @override
  String get tnTransaction => 'Operacija';

  @override
  String get tnFullPosition => 'Visa pozicija';

  @override
  String get tnPrediction => 'Prognozė';

  @override
  String txValueAtTx(String value, String change) {
    return 'Vertė operacijos metu: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Žetonas';

  @override
  String get txTypeOnChainWithdrawal => 'Išėmimas grandinėje';

  @override
  String get txTypeOnChain => 'Grandinėje';

  @override
  String get txTypeUnknown => 'Nežinoma';

  @override
  String get openInvestPlacementFailed => 'Pateikti nepavyko';

  @override
  String get openInvestUpdatingPosition => 'Atnaujinama pozicija…';

  @override
  String get openInvestOpenPredictions => 'Atviros prognozės';

  @override
  String get openInvestPositionsUnavailable => 'Pozicijos negalimos';

  @override
  String get openInvestNoOpenPredictions => 'Atvirų prognozių nėra';

  @override
  String get openInvestNoOpenInvestments => 'Atvirų investicijų nėra';

  @override
  String openInvestHeld(String amount) {
    return 'Laikoma $amount';
  }

  @override
  String get walletNotFound => 'Piniginė nerasta';

  @override
  String get settingsSupportInfo => 'Pagalbos informacija';

  @override
  String get settingsAppVersion => 'Programėlės versija';

  @override
  String get settingsAffiliateId => 'Naudotojo numeris';

  @override
  String get settingsAffiliateIdNotRegistered => 'Dar neužregistruota';

  @override
  String get feeVendorLightningRouting => 'Lightning maršrutizavimas';

  @override
  String liveSince(String time) {
    return 'nuo $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth leidimas nesuteiktas. Įjunkite jį Nustatymuose.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth nepasiekiamas. Įjunkite Bluetooth ir bandykite dar kartą.';

  @override
  String get jadeScanFailed =>
      'Bluetooth paieška nepavyko. Bandykite dar kartą.';

  @override
  String get jadeDisconnected =>
      'Jade atsijungė. Prisijunkite iš naujo ir bandykite dar kartą.';

  @override
  String get jadePinAuthFailed =>
      'PIN patvirtinimas nepavyko. Bandykite dar kartą.';

  @override
  String get jadeNotConnected => 'Jade neprijungtas arba nepatvirtintas';

  @override
  String get jadeCancelledOnDevice => 'Operacija atšaukta Jade įrenginyje.';

  @override
  String get jadeBadParams =>
      'Į Jade išsiųsti neteisingi parametrai. Bandykite dar kartą.';

  @override
  String get jadeCommunicationError =>
      'Ryšio su Jade klaida. Prisijunkite iš naujo.';

  @override
  String get jadeLocked => 'Jade neatrakintas. Įveskite PIN.';

  @override
  String get jadeWrongPin =>
      'Įvestas neteisingas PIN. Dėmesio: po 3 nesėkmingų bandymų įrenginys bus atstatytas.';

  @override
  String get jadeNotAJade =>
      'Įrenginys nėra Blockstream Jade. Patikrinkite įrenginį.';

  @override
  String get jadeNotFound =>
      'Jade nerastas. Patikrinkite:\n1. Ar Jade įjungtas\n2. Ar Bluetooth įjungtas Jade ir jūsų telefone\n\nPatarimas: xpub galite nuskaityti ir QR režimu.';

  @override
  String get jadePinServerUnreachable =>
      'Nepavyksta pasiekti PIN serverio. Patikrinkite interneto ryšį arba naudokite QR režimą.';

  @override
  String get jadePinServerEmpty =>
      'PIN serveris grąžino tuščią atsakymą. Patikrinkite interneto ryšį arba bandykite QR režimą.';

  @override
  String get jadePinServerBlockstream =>
      'Nepavyksta pasiekti Blockstream PIN serverio. Patikrinkite interneto ryšį arba naudokite QR režimą.';

  @override
  String get betConfirmedAppearing =>
      'Patvirtinta. Netrukus atsiras jūsų prognozėse…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Jūsų įnašas atėjo. Nuo jūsų patvirtinimo kainos pasikeitė. Atidarykite pavedimą dar kartą, kad jį pateiktumėte.';

  @override
  String get hlFundsTimeout => 'Lėšos neatėjo laiku. Bandykite dar kartą.';

  @override
  String get betAutofireFundsTimeout =>
      'Jūsų lėšos saugios Polymarket likutyje, bet prognozės nepavyko pateikti automatiškai. Atidarykite Prognozes ir bakstelėkite, kad pateiktumėte ją dar kartą. Tai turėtų įvykti akimirksniu.';

  @override
  String get betAutofireBookUnavailable =>
      'Nepavyko pasiekti Polymarket prognozei pateikti. Jūsų lėšos saugios Polymarket likutyje. Bandykite dar kartą.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Įnašai į Investavimą laikinai negalimi.';

  @override
  String get movePredictionsWalletNotReady =>
      'Prognozių piniginė dar neparuošta.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Šiuo metu Prognozės nepasiekiamos. Nieko neišsiųsta. Patikrinkite ryšį ir bandykite dar kartą.';

  @override
  String get moveDepositRouteUnavailable =>
      'Šis įnešimo maršrutas laikinai negalimas. Bandykite vėliau.';

  @override
  String get moveWalletNotReady =>
      'Piniginė dar neparuošta. Bandykite vėl po akimirkos.';

  @override
  String get moveSelectCurrency => 'Pasirinkite valiutą';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Atidarykite Prognozes ir pasirinkite Padaryti lėšas prieinamas, kad patvirtintumėte Ledger įrenginyje.';

  @override
  String get moveEstimatedConversionCost => 'Numatoma konvertavimo kaina';

  @override
  String get moveNotQuoted => 'Kaina nenurodyta';

  @override
  String get moveCashAppMayCharge =>
      'Cash App gali taikyti papildomus mokesčius.';

  @override
  String get moveAvailableCaption => 'prieinama';

  @override
  String moveFeeAbout(String amount) {
    return 'Mokestis apie $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount iš $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount į $destination';
  }

  @override
  String get moveBankComingSoon => 'Banko pervedimai netrukus.';

  @override
  String get moveShownBeforeSigning => 'Rodoma prieš pasirašant';

  @override
  String get movePurchaseFee => 'Pirkimo mokestis';

  @override
  String get moveAddFunds => 'Papildyti lėšų';

  @override
  String get moveHintAWallet => 'piniginę';

  @override
  String moveHintTwo(String first, String second) {
    return '$first arba $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Pasirinkite, iš kur ateina pinigai: $list.';
  }

  @override
  String get moveBuyFrom => 'Pirkti iš';

  @override
  String get moveMoveFrom => 'Perkelti iš';

  @override
  String get moveMoveTo => 'Perkelti į';

  @override
  String get moveSelectedBadge => 'PASIRINKTA';

  @override
  String durationShortMinutes(int count) {
    return '$count min.';
  }

  @override
  String get predictLiveRound => 'Tiesioginis raundas';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset kils ar kris per $minutes min.';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Tikslas $price';
  }

  @override
  String get predictPastRounds => 'Ankstesni raundai';

  @override
  String get predictNoOpenMarketsCategory =>
      'Šioje kategorijoje šiuo metu nėra atvirų rinkų';

  @override
  String predictSharesCount(String count) {
    return '$count vnt.';
  }

  @override
  String predictStartsIn(String time) {
    return 'Prasidės po $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Tiesiogiai · Baigiasi po $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Baigiasi po $time';
  }

  @override
  String get predictYesChance => 'Taip tikimybė';

  @override
  String predictOutcomeLeading(String outcome) {
    return 'Pirmauja $outcome';
  }

  @override
  String get betSlipBalanceUpdating => 'Atnaujinamas likutis…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Prieinama $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Išplėstinė prognozė';

  @override
  String betSlipLimitAt(String price) {
    return 'Limitas · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Laukia jūsų kaina, kol bus įvykdytas arba jį atšauksite. Gali būti niekada neįvykdytas.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Įvykdomas iš karto pagal dabartinę rinkos kainą. Jei kaina pasikeis prieš įvykdant, galite sumokėti iki $slippage% daugiau.';
  }

  @override
  String get slipExpertSettings => 'Eksperto nustatymai';

  @override
  String get betSlipEstimatedShares => 'Numatomi vienetai';

  @override
  String get betSlipFromPredictions => 'Iš Prognozių';

  @override
  String marketCardStartsIn(String time) {
    return 'Prasidės po $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Prasidės $date';
  }

  @override
  String get marketCardSoon => 'netrukus';

  @override
  String get pmOrdersConnectLedger =>
      'Prijunkite prekybą Prognozėmis šiam Ledger, kad įkeltumėte pavedimus.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Nepavyko atšaukti visų pavedimų. Bandykite dar kartą.';

  @override
  String get ordersCancelAll => 'Atšaukti visus';

  @override
  String get betHistoryTitle => 'Prognozių istorija';

  @override
  String get betHistoryEmpty => 'Prognozių dar nėra';

  @override
  String get betHistoryEmptyBody =>
      'Čia bus rodomos jūsų pateiktos, laimėtos ir pralaimėtos prognozės.';

  @override
  String groupNoMatchesIn(String title) {
    return '$title: atitikmenų nėra';
  }

  @override
  String groupSearchIn(String title) {
    return 'Ieškoti: $title';
  }

  @override
  String get clearRulesTitle => 'Rinkos taisyklės';

  @override
  String get clearRulesUnavailable =>
      'Šiuo metu nepavyko įkelti visų išsprendimo taisyklių. Vis tiek galite išvalyti šią poziciją.';

  @override
  String get marketResolved => 'Rinka išspręsta';

  @override
  String get slipDependsOnPosition => 'Priklauso nuo jūsų atviros pozicijos';

  @override
  String get slipEnterLimitPrice => 'Įveskite limito kainą.';

  @override
  String get slipEnterStartEndPrices => 'Įveskite pradžios ir pabaigos kainas.';

  @override
  String get slipScaleMinOrders =>
      'Laiptiniam pavedimui reikia bent 2 pavedimų.';

  @override
  String get slipTwapDurationRange =>
      'Trukmė turi būti nuo 5 minučių iki 7 dienų.';

  @override
  String get slipEnterTriggerPrice => 'Įveskite aktyvavimo kainą.';

  @override
  String get slipTpAboveEntry =>
      'Take-profit turi būti aukščiau įėjimo kainos.';

  @override
  String get slipTpBelowEntry => 'Take-profit turi būti žemiau įėjimo kainos.';

  @override
  String get slipSlBelowEntry => 'Stop-loss turi būti žemiau įėjimo kainos.';

  @override
  String get slipSlAboveEntry => 'Stop-loss turi būti aukščiau įėjimo kainos.';

  @override
  String get slipTrailingBelow100 =>
      'Įveskite mažesnį nei 100% slankųjį atstumą.';

  @override
  String get slipEnterTrailingDistance => 'Įveskite slankųjį atstumą.';

  @override
  String get slipEnterActivationPrice => 'Įveskite aktyvavimo kainą.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Turite $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Neturite $coin, kurį galėtumėte parduoti.';
  }

  @override
  String get slipWaitingForPrice => 'Laukiama kainos…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Išplėstinis';
  }

  @override
  String get slipMarketOrder => 'Rinkos pavedimas';

  @override
  String get slipLimitOrder => 'Limitinis pavedimas';

  @override
  String get slipReduceOnly => 'Tik mažinti';

  @override
  String get slipTakeProfitStopLoss => 'Take-profit / stop-loss';

  @override
  String get slipPostOnly => 'Tik į knygą';

  @override
  String slipMaxSlippageSummary(String percent) {
    return 'Maks. slydimas $percent%';
  }

  @override
  String get slipScaleOrder => 'Laiptinis pavedimas';

  @override
  String get slipStopLimit => 'Stop limitinis';

  @override
  String get slipStopMarket => 'Stop rinkos';

  @override
  String get slipTakeLimit => 'Take limitinis';

  @override
  String get slipTakeMarket => 'Take rinkos';

  @override
  String get slipTwapOrder => 'TWAP pavedimas';

  @override
  String get slipScale => 'Laiptinis';

  @override
  String get slipProtectPosition => 'Apsaugoti šią poziciją';

  @override
  String get slipAttachTrailing => 'Pridėti slankųjį stop';

  @override
  String get slipTrailingExplainLong =>
      'Seka aukščiausią kainą ir parduoda poziciją, kai kaina nukrenta jūsų nurodytu atstumu. Pateikiamas, kai tik pavedimas įvykdomas.';

  @override
  String get slipTrailingExplainShort =>
      'Seka žemiausią kainą ir atperka poziciją, kai kaina pakyla jūsų nurodytu atstumu. Pateikiamas, kai tik pavedimas įvykdomas.';

  @override
  String get slipPercent => 'Procentai';

  @override
  String get slipDistancePercent => 'Atstumas (%)';

  @override
  String get slipDistance => 'Atstumas';

  @override
  String get slipActivationPrice => 'Aktyvavimo kaina';

  @override
  String get slipStartFollowingAtPrice => 'Pradėti sekti nuo kainos';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Pavedimas įvykdytas, bet slankusis stop nepateiktas: $reason';
  }

  @override
  String get slipCross => 'Kryžminė';

  @override
  String get slipIsolated => 'Izoliuota';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Maks. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Tik izoliuota marža. Ši rinka nepalaiko kryžminės maržos.';

  @override
  String slipHeld(String amount) {
    return 'Turima: $amount';
  }

  @override
  String get slipTotalMargin => 'Bendra marža';

  @override
  String get slipStartPrice => 'Pradžios kaina';

  @override
  String get slipEndPrice => 'Pabaigos kaina';

  @override
  String get slipNumberOfOrders => 'Pavedimų skaičius';

  @override
  String get slipTwapMinutes => 'Trukmė (minutėmis, min. 5)';

  @override
  String get slipRandomizeTiming => 'Atsitiktinis dalinių pavedimų laikas';

  @override
  String get slipTriggerPrice => 'Aktyvavimo kaina';

  @override
  String get slipPostOnlyOption => 'Tik į knygą (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Tik mažinti (niekada neatidaro naujos pozicijos)';

  @override
  String get slipTimeInForce => 'Galiojimo trukmė';

  @override
  String get slipAttachTpSl => 'Pridėti take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Take-profit kaina';

  @override
  String get slipStopLossPrice => 'Stop-loss kaina';

  @override
  String get slipVerbBuys => 'perka';

  @override
  String get slipVerbSells => 'parduoda';

  @override
  String get slipVerbGoesLong => 'atidaro long';

  @override
  String get slipVerbGoesShort => 'atidaro short';

  @override
  String get slipMarginCross => 'kryžmine';

  @override
  String get slipMarginIsolated => 'izoliuota';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' su ${leverage}x $mode marža';
  }

  @override
  String get slipReduceSentence =>
      ' Jis gali tik sumažinti jūsų poziciją, niekada jos neatidaro.';

  @override
  String get slipTpSlSentence =>
      ' Pridėti take-profit ir stop-loss uždaro poziciją, kai pasiekiami.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb dalį $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Įvykdomas iš karto geriausia prieinama kaina, ne daugiau kaip $slippage% nuo dabartinės kainos; jis $action.$extra';
  }

  @override
  String get slipTifIoc => ' Kas neįvykdoma iš karto, atšaukiama.';

  @override
  String get slipTifAlo =>
      ' Jis visada tik laukia knygoje (post-only), todėl moka maker mokestį.';

  @override
  String get slipTifGtc =>
      ' Jis laukia knygoje, kol bus įvykdytas arba atšauktas.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Laukia ties $price ir įvykdomas tik ta arba geresne kaina; jis $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Pateikia $count limitinius pavedimus tarp $start ir $end; kiekvienas $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Padalija pavedimą į mažus rinkos pavedimus per $minutes min., kad sektų vidutinę kainą; jis $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Laukia, kol $coin kaina pasieks $trigger, tada siunčia rinkos pavedimą, kuris $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Laukia, kol $coin kaina pasieks $trigger, tada pateikia limitinį pavedimą ties $limit, kuris $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Fiksuoja pelną: kai $coin pasiekia $trigger, rinkos pavedimas $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Fiksuoja pelną: kai $coin pasiekia $trigger, limitinis pavedimas ties $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Pozicijos vertė';

  @override
  String get slipEstLiquidation => 'Numat. likvidavimas';

  @override
  String get slipNotional => 'Nominali vertė';

  @override
  String get slipEstEntry => 'Numat. įėjimas';

  @override
  String get slipRange => 'Intervalas';

  @override
  String slipLegsCount(int count) {
    return 'Dalių: $count';
  }

  @override
  String get slipOver => 'Per';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min.';
  }

  @override
  String get slipTrigger => 'Aktyvavimas';

  @override
  String get slipLiqNoteCross =>
      'Įvertinta pagal jūsų paskyros nuosavybę, svertą ir Hyperliquid palaikymo maržą (pusė pradinės maržos esant maksimaliam svertui). Kitos pozicijos, mokesčiai ir finansavimas ją keičia. Galutinį skaičių po įvykdymo nustato platforma.';

  @override
  String get slipLiqNoteIsolated =>
      'Įvertinta pagal jūsų maržą, svertą ir Hyperliquid palaikymo maržą (pusė pradinės maržos esant maksimaliam svertui). Mokesčiai, finansavimas ir didelių pozicijų pakopos ją keičia. Galutinį skaičių po įvykdymo nustato platforma.';

  @override
  String slipWideSpread(String percent) {
    return 'Didelis skirtumas: $percent%. Rinkos pavedimai čia gali būti įvykdyti pastebimai toliau nuo vidutinės kainos.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Pateikti $side $coin limitą';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Pateikti laiptinius $side pavedimus ($count)';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Pradėti TWAP · $minutes min.';
  }

  @override
  String get slipCtaStop => 'Pateikti stop pavedimą';

  @override
  String get slipCtaTakeProfit => 'Pateikti take-profit';

  @override
  String get closeMarketUnavailable => 'Rinka negalima. Bandykite vėliau.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Šios rinkos pavedimo informacija negalima.';

  @override
  String closeTitle(String coin) {
    return 'Uždaryti $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Uždaryti $percent% dabar';
  }

  @override
  String get closeMarketCta => 'Pateikti rinkos uždarymą';

  @override
  String get closeLimitCta => 'Pateikti limitinį uždarymą';

  @override
  String get closeStopMarketCta => 'Pateikti stop rinkos uždarymą';

  @override
  String get closeStopLimitCta => 'Pateikti stop limitinį uždarymą';

  @override
  String get closeTakeMarketCta => 'Pateikti take rinkos uždarymą';

  @override
  String get closeTakeLimitCta => 'Pateikti take limitinį uždarymą';

  @override
  String get closeTwapCta => 'Pateikti TWAP uždarymą';

  @override
  String get closeTwapMinutes => 'Trukmė (minutėmis, 5–10080)';

  @override
  String get trailingClose => 'Uždaryti';

  @override
  String get trailingFollowsLowBuys =>
      'Seka žemiausią kainą, tada perka, kai kaina pakyla jūsų slankiuoju atstumu.';

  @override
  String get trailingFollowsHighSells =>
      'Seka aukščiausią kainą, tada parduoda, kai kaina nukrenta jūsų slankiuoju atstumu.';

  @override
  String get trailingDistance => 'Slankusis atstumas';

  @override
  String get trailingDistanceUsd => 'Atstumas (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktyvavimo kaina (USD)';

  @override
  String get trailingPlace => 'Pateikti slankųjį stop';

  @override
  String get hlOrdersEmpty =>
      'Laukiančių pavedimų nėra.\nČia rodomi pavedimai, kurie neįvykdomi iš karto.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Tik mažinti';

  @override
  String get hlOrdersTrailingStopMarket => 'Slankusis stop rinkos';

  @override
  String get hlNoHistoryYet => 'Istorijos dar nėra';

  @override
  String get hlClosePosition => 'Uždaryti poziciją';

  @override
  String get hlLongsPayShorts => 'Long moka short';

  @override
  String get hlShortsPayLongs => 'Short moka long';

  @override
  String get hlChartEntry => 'Įėjimas';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Jūsų įėjimas $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidavimas $price';
  }

  @override
  String get hlPositionYouPutIn => 'Jūsų įnašas';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x svertas';
  }

  @override
  String get hlPositionNoLeverage => 'Be sverto';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Dabar vertė $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Pelnas $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Nuostolis $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Slank.';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take-profit';

  @override
  String get hlStopLoss => 'Stop-loss';

  @override
  String get hlBuyLimit => 'Pirkimo limitas';

  @override
  String get hlSellLimit => 'Pardavimo limitas';

  @override
  String get hlOrderBookUnavailable => 'Pavedimų knyga negalima';

  @override
  String get hlOrderBook => 'Pavedimų knyga';

  @override
  String get hlEmptyBook => 'Knyga tuščia';

  @override
  String get hlSpread => 'Skirtumas';

  @override
  String get hlRecentTrades => 'Naujausi sandoriai';

  @override
  String get hlWaitingNextTrade => 'Laukiama kito sandorio';

  @override
  String get hlMark => 'Žymėjimo';

  @override
  String get hlOpenInterest => 'Atvirosios pozicijos';

  @override
  String get hlFunding => 'Finansavimas';

  @override
  String hlChartBoughtSize(String size) {
    return 'Nupirkta $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Parduota $size';
  }

  @override
  String get hlChartYouTraded => 'Čia sudarėte sandorį';

  @override
  String get hlChartYouBought => 'Čia pirkote';

  @override
  String get hlChartYouSold => 'Čia pardavėte';

  @override
  String hlChartOpenedLong(String size) {
    return 'Atidaryta long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Atidaryta short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Pridėta prie long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Pridėta prie short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Sumažinta long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Sumažinta short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Uždaryta long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Uždaryta short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Apversta į long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Apversta į short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likviduota $size';
  }

  @override
  String get hlChartYouWentLong => 'Čia atidarėte long';

  @override
  String get hlChartYouWentShort => 'Čia atidarėte short';

  @override
  String get hlChartYouClosedHere => 'Čia uždarėte';

  @override
  String get hlWithdrawalsUnavailable =>
      'Išėmimai laikinai negalimi. Bandykite vėliau.';

  @override
  String get hlNoMarketsNow => 'Šiuo metu nėra rinkų';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin už $price';
  }

  @override
  String get ledgerSummaryOrder => 'Pavedimas';

  @override
  String get ledgerSummaryReduceOnly => 'Tik mažinti';

  @override
  String get ledgerSummaryTrailingDistance => 'Slankusis atstumas';

  @override
  String get ledgerSummaryActivation => 'Aktyvavimas';

  @override
  String get ledgerSummaryImmediately => 'Iš karto';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Tinklo aktyvavimo mokestis (maksimalus)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Padaryti lėšas prieinamas išėmimui';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Išimti į jūsų Ledger Bitcoin piniginę';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Slankusis stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5 minučių rinkos';

  @override
  String get builderSetAmount => 'Nustatyti sumą';

  @override
  String get builderOrderNotPlaced => 'Pavedimo pateikti nepavyko.';

  @override
  String get builderBetNotPlaced => 'Prognozės pateikti nepavyko.';

  @override
  String get builderMarketGone => 'Ši rinka nebegalima.';

  @override
  String get builderStepBuild => 'Sudaryti portfelį';

  @override
  String get builderStepAmounts => 'Nustatyti sumas';

  @override
  String get builderStepReview => 'Peržiūrėti ir pateikti';

  @override
  String get builderClearSearch => 'Išvalyti paiešką';

  @override
  String get builderSearchCoinsStocks => 'Ieškoti monetų ir akcijų';

  @override
  String get builderNoMarketsNow => 'Šiuo metu rinkų nėra.';

  @override
  String get builderNoMarketsFound => 'Rinkų nerasta.';

  @override
  String get builderMarketsLoadFailed =>
      'Nepavyko įkelti rinkų. Bandykite vėliau.';

  @override
  String get builderSelectMarkets => 'Pasirinkite rinkas';

  @override
  String builderContinueSelected(int count) {
    return 'Tęsti · pasirinkta: $count';
  }

  @override
  String get builderChooseMarkets => 'Pasirinkite rinkas portfeliui sudaryti.';

  @override
  String get builderReviewPortfolio => 'Peržiūrėti portfelį';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Redaguoti sumą, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Pirkti $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Pašalinti rinką';

  @override
  String builderFailedCount(int count) {
    return 'Nepavyko: $count. Žr. informaciją viršuje.';
  }

  @override
  String get builderAllPlaced => 'Viskas pateikta.';

  @override
  String builderAddToContinue(String amount) {
    return 'Papildykite $amount, kad tęstumėte.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Pateikiama $done iš $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done iš $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Įnešti į $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pateikti $count prognozių',
      many: 'Pateikti $count prognozės',
      few: 'Pateikti $count prognozes',
      one: 'Pateikti $count prognozę',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pateikti $count pavedimų',
      many: 'Pateikti $count pavedimo',
      few: 'Pateikti $count pavedimus',
      one: 'Pateikti $count pavedimą',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$pool: prieinama $amount';
  }

  @override
  String get importEnterXpub => 'Įveskite xPub';

  @override
  String get importInvalidXpub =>
      'Neteisingas išplėstinio viešojo rakto formatas';

  @override
  String importAlreadyImported(String name) {
    return 'Ši piniginė jau importuota kaip „$name“';
  }

  @override
  String get importEnterAddress => 'Įveskite Bitcoin adresą';

  @override
  String get importInvalidAddress => 'Neteisingas Bitcoin adreso formatas';

  @override
  String get pdfNotTaxShort =>
      'Tai nėra mokesčių dokumentas. Skirta tik asmeninei orientacijai.';

  @override
  String pdfPage(String number) {
    return '$number psl.';
  }

  @override
  String pdfPageOf(String number, String count) {
    return '$number psl. iš $count';
  }

  @override
  String get pdfTotalReceived => 'Iš viso gauta';

  @override
  String get pdfTotalSent => 'Iš viso išsiųsta';

  @override
  String get pdfNetFlow => 'Grynasis srautas';

  @override
  String get pdfOpeningBalance => 'Pradinis likutis';

  @override
  String pdfBefore(String date) {
    return 'Iki $date';
  }

  @override
  String get pdfStartOfHistory => 'Istorijos pradžia';

  @override
  String get pdfClosingBalance => 'Galutinis likutis';

  @override
  String get pdfOpeningPlusNet => 'Pradinis likutis plius grynasis srautas';

  @override
  String get pdfFeesPaid => 'Sumokėti mokesčiai';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plius $amount platformų mokesčių';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Investavimo realizuotas PnL';

  @override
  String get pdfPredictionsNet => 'Prognozių grynasis rezultatas';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Pardavimai ir atsiėmimai atėmus prognozes';

  @override
  String get pdfPredictionsClaimed => 'Atsiimtos prognozės';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount skirta prognozėms';
  }

  @override
  String get pdfLargestTransaction => 'Didžiausia operacija';

  @override
  String get pdfSummary => 'Santrauka';

  @override
  String get pdfSummaryDesc =>
      'Laikotarpio sumos, likučiai, mokesčiai ir realizuoti rezultatai';

  @override
  String get pdfYearlyBreakdown => 'Metinis išskaidymas';

  @override
  String get pdfYearlyDesc => 'Metinės ir ketvirtinės sumos pagal kategoriją';

  @override
  String get pdfPortfolioOverview => 'Portfelio apžvalga';

  @override
  String get pdfPortfolioDesc =>
      'Piniginių paskirstymas ir operacijų tipų pasiskirstymas';

  @override
  String get pdfActivityAnalysis => 'Veiklos analizė';

  @override
  String get pdfActivityDesc =>
      'Apyvartos tendencijos ir pagrindiniai rodikliai';

  @override
  String get pdfActivityLedger => 'Veiklos žurnalas';

  @override
  String get pdfLedgerDesc =>
      'Kiekvienos platformos visų laikotarpio įrašų lentelės';

  @override
  String get pdfActivityReport => 'Veiklos ataskaita';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from–$to';
  }

  @override
  String get pdfGenerated => 'Sugeneruota';

  @override
  String get pdfWallets => 'Piniginės';

  @override
  String get pdfTransactions => 'Operacijos';

  @override
  String get pdfDays => 'Dienos';

  @override
  String get pdfBtcPrice => 'BTC kaina';

  @override
  String get pdfExecutiveSummary => 'Bendroji santrauka';

  @override
  String get pdfContents => 'Turinys';

  @override
  String pdfCoversOne(String venue) {
    return 'Apima $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Apima $list ir $last.';
  }

  @override
  String get pdfYear => 'Metai';

  @override
  String get pdfReceived => 'Gauta';

  @override
  String get pdfReceivedUsd => 'Gauta (USD)';

  @override
  String get pdfSent => 'Išsiųsta';

  @override
  String get pdfSentUsd => 'Išsiųsta (USD)';

  @override
  String get pdfTxs => 'Op.';

  @override
  String get pdfCategory => 'Kategorija';

  @override
  String get pdfValueUsd => 'Vertė (USD)';

  @override
  String get pdfShare => 'Dalis';

  @override
  String get pdfAnnualSummary => 'Metinė santrauka';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Ketvirtinis išskaidymas ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Išskaidymas pagal kategoriją';

  @override
  String get pdfNotTaxTitle => 'Tai nėra mokesčių dokumentas';

  @override
  String get pdfTaxAdvice =>
      'Dėl ataskaitų teikimo reikalavimų jūsų jurisdikcijoje pasitarkite su kvalifikuotu mokesčių specialistu. Rodomos operacijų vertės gali neatitikti tikslios fiat vertės kiekvienos operacijos metu.';

  @override
  String get pdfNoActivity => 'Veiklos nėra';

  @override
  String get pdfNet => 'Grynasis';

  @override
  String get pdfWallet => 'Piniginė';

  @override
  String pdfAsOf(String date) {
    return '$date duomenimis';
  }

  @override
  String get pdfWalletAllocation => 'Piniginių paskirstymas';

  @override
  String get pdfTransactionTypes => 'Operacijų tipai';

  @override
  String get pdfWalletBreakdown => 'Išskaidymas pagal pinigines';

  @override
  String get pdfType => 'Tipas';

  @override
  String get pdfBalance => 'Likutis';

  @override
  String get pdfAllocation => 'Paskirstymas';

  @override
  String get pdfWalletTracked => 'Stebima';

  @override
  String get pdfWalletHardware => 'Aparatinė';

  @override
  String get pdfWalletWatchOnly => 'Tik stebėjimas';

  @override
  String get pdfWalletStandard => 'Standartinė';

  @override
  String get pdfKeyMetrics => 'Pagrindiniai rodikliai';

  @override
  String get pdfMostActiveWallet => 'Aktyviausia piniginė';

  @override
  String get pdfMostActiveMonth => 'Aktyviausias mėnuo';

  @override
  String get pdfLargestReceive => 'Didžiausias gavimas';

  @override
  String get pdfLargestSend => 'Didžiausias siuntimas';

  @override
  String get pdfMedianTx => 'Operacijos dydžio mediana';

  @override
  String get pdfActiveMonths => 'Aktyvūs mėnesiai';

  @override
  String get pdfActivityByDay => 'Veikla pagal dieną';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from–$to. Keitimo ir banko pavedimuose rodomi abu turtai. Jų atsiskaitymo pervedimai rodomi atskirai.';
  }

  @override
  String get pdfLedgerContinued => 'Veiklos žurnalas (tęsinys)';

  @override
  String get pdfDate => 'Data';

  @override
  String get pdfMarket => 'Rinka';

  @override
  String get pdfDetails => 'Informacija';

  @override
  String get pdfAmountUsd => 'Suma (USD)';

  @override
  String get pdfAmount => 'Suma';

  @override
  String get pdfRealizedPnl => 'Realizuotas PnL';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Mokestis';

  @override
  String get pdfStatus => 'Būsena';

  @override
  String get pdfNoBalanceData => 'Likučio duomenų nėra';

  @override
  String get pdfWeekdaysShort => 'Pr,An,Tr,Kt,Pn,Št,Sk';

  @override
  String get pdfVenueInvesting => 'Investavimas (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prognozės (Polymarket)';

  @override
  String get pdfOther => 'Kita';

  @override
  String pdfRowSent(String rail) {
    return '$rail: išsiųsta';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail: gauta';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider: pirkimas';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider: keitimas';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Neatsiimtas įnašas';

  @override
  String get pdfRowBankPurchase => 'Pirkimas per banką';

  @override
  String get pdfRowBankWithdrawal => 'Išėmimas į banką';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin įnašas';

  @override
  String get pdfRowPredictionsReceived => 'Prognozės: gauta';

  @override
  String get pdfRowPredictionsDeposit => 'Prognozės: įnašas';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prognozės: išėmimas';

  @override
  String get pdfRowPredictionsBuy => 'Prognozės: pirkimas';

  @override
  String get pdfRowPredictionsSell => 'Prognozės: pardavimas';

  @override
  String get pdfRowPredictionsClaim => 'Prognozės: atsiėmimas';

  @override
  String get pdfCatExchange => 'Keitimas';

  @override
  String get pdfStatusConfirmed => 'Patvirtinta';

  @override
  String get pdfStatusPending => 'Laukiama';

  @override
  String get pdfStatusUnclaimed => 'Neatsiimta';

  @override
  String get pdfStatusCompleted => 'Užbaigta';

  @override
  String get pdfStatusFilled => 'Įvykdyta';

  @override
  String get pdfStatusFailed => 'Nepavyko';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count įvykdymų',
      many: '$count įvykdymo',
      few: '$count įvykdymai',
      one: '$count įvykdymas',
    );
    return '$_temp0, mokesčiai $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count įrašų',
      many: '$count įrašo',
      few: '$count įrašai',
      one: '$count įrašas',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC kaina $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count op.',
      many: '$count op.',
      few: '$count op.',
      one: '$count op.',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, grynasis $net';
  }

  @override
  String get pdfDisclaimer =>
      'Ši ataskaita skirta tik asmeninei orientacijai. Tai nėra mokesčių dokumentas, ji gali būti neišsami arba netiksli.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute veiklos ataskaita. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks.';

  @override
  String get hlBookPrice => 'Kaina';

  @override
  String get hlBookSize => 'Dydis';

  @override
  String get hl24hHigh => '24 val. aukščiausia';

  @override
  String get hl24hLow => '24 val. žemiausia';

  @override
  String get hl24hVolume => '24 val. apyvarta';

  @override
  String hlFundingIn(int minutes) {
    return 'po $minutes min.';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/val. (≈ $annual per metus)';
  }

  @override
  String get chartIndFundingNote => 'Mokėjimai tarp long ir short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/val. (≈ $annual per metus) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Sukaupta $value';
  }

  @override
  String get chartFundingEmpty => 'Šioms datoms finansavimo nėra';

  @override
  String get chartFundingError => 'Nepavyko įkelti finansavimo';

  @override
  String get hlWideSpreadAck =>
      'Suprantu, kad šioje rinkoje šiuo metu labai didelis kainų skirtumas.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size per $minutes min.';
  }

  @override
  String get ledgerNoPositionsYet => 'Pozicijų dar nėra';

  @override
  String get pdfFooterTagline =>
      'kute. Bitcoin piniginė, kurios raktus valdote jūs.';

  @override
  String get psbtShareText => 'Pasirašykite šią operaciją';

  @override
  String get usdSendAddressUnsupported =>
      'Dolerių negalima siųsti šiuo adresu.';

  @override
  String get usdSendConvertedFromDollars => 'Konvertuota iš jūsų dolerių';

  @override
  String get polyPillTrending => 'Populiaru';

  @override
  String get polyPillBreaking => 'Karšta';

  @override
  String get polyPillNew => 'Nauja';

  @override
  String get polyPillLive => 'Tiesiogiai';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Sportas';

  @override
  String get polyPillCrypto => 'Kripto';

  @override
  String get polyPillEconomy => 'Ekonomika';

  @override
  String get polyPillWorld => 'Pasaulis';

  @override
  String get polyPillMore => 'Daugiau';

  @override
  String get polySubAll => 'Visos';

  @override
  String get polySub5m => '5 min.';

  @override
  String get polySub15m => '15 min.';

  @override
  String get polySub1h => '1 val.';

  @override
  String get polySub4h => '4 val.';

  @override
  String get polySubDaily => 'Dienos';

  @override
  String get polySubWeekly => 'Savaitės';

  @override
  String get polySubMonthly => 'Mėnesio';

  @override
  String get polySubYearly => 'Metų';

  @override
  String get polySubPreMarket => 'Prieš rinką';

  @override
  String get polySubFutures => 'Ateities sandoriai';

  @override
  String get polySubFinance => 'Finansai';

  @override
  String get polyPillEsports => 'E. sportas';

  @override
  String get polyPillGeopolitics => 'Geopolitika';

  @override
  String get polyPillTech => 'Technologijos';

  @override
  String get polyPillCulture => 'Kultūra';

  @override
  String get polyPillWeather => 'Orai';

  @override
  String get polyPillMentions => 'Paminėjimai';

  @override
  String get polyPillElections => 'Rinkimai';

  @override
  String get polyPillArt => 'Menas';

  @override
  String get polySubTargets => 'Tikslai';

  @override
  String get polySubInstitutions => 'Institucijos';

  @override
  String get polySubIndustry => 'Pramonė';

  @override
  String get polySubProtocolMetrics => 'Protokolų rodikliai';

  @override
  String get polySubStocks => 'Akcijos';

  @override
  String get polySubEarnings => 'Pelnas';

  @override
  String get polySubIndices => 'Indeksai';

  @override
  String get polySubCommodities => 'Žaliavos';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Privačios įmonės';

  @override
  String get polySubAcquisitions => 'Įsigijimai';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'Fed palūkanos';

  @override
  String get polySubPredictionMarkets => 'Prognozių rinkos';

  @override
  String get polySubTreasuries => 'Iždo obligacijos';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Temperatūra';

  @override
  String get polySubPrecipitation => 'Krituliai';

  @override
  String get polySubDrought => 'Sausra';

  @override
  String get polySubGlobal => 'Pasaulinės';

  @override
  String get polySubTornadoes => 'Tornadai';

  @override
  String get polySubHurricanes => 'Uraganai';

  @override
  String get polySubEarthquakes => 'Žemės drebėjimai';

  @override
  String get polySubVolcanoes => 'Ugnikalniai';

  @override
  String get polySubPandemics => 'Pandemijos';

  @override
  String get polySportSoccer => 'Futbolas';

  @override
  String get polySportTennis => 'Tenisas';

  @override
  String get polySportCricket => 'Kriketas';

  @override
  String get polySportBasketball => 'Krepšinis';

  @override
  String get polySportBaseball => 'Beisbolas';

  @override
  String get polySportFootball => 'Amer. futbolas';

  @override
  String get polySportHockey => 'Ledo ritulys';

  @override
  String get polySportRugby => 'Regbis';

  @override
  String get polySportTableTennis => 'Stalo tenisas';

  @override
  String get polySportDarts => 'Smiginis';

  @override
  String get polySportVolleyball => 'Tinklinis';

  @override
  String get polySportHandball => 'Rankinis';

  @override
  String get polySportGolf => 'Golfas';

  @override
  String get polySportCombat => 'Kovos sportas';

  @override
  String get polySportMotorsports => 'Motorų sportas';

  @override
  String get polySportCycling => 'Dviračių sportas';

  @override
  String get polySportChess => 'Šachmatai';

  @override
  String get polyDayTomorrow => 'Rytoj';

  @override
  String get polyMoreTitle => 'Visos kategorijos';

  @override
  String get polyStatsTitle => 'Statistika';

  @override
  String get polyStatEnds => 'Baigiasi';

  @override
  String get polyStatEnded => 'Baigėsi';

  @override
  String get polyRulesAndResolution => 'Taisyklės ir išsprendimas';

  @override
  String polyCardMoveToday(String move) {
    return '$move šiandien';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return 'Dar +$count';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Rinkų: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount apyv.';
  }

  @override
  String get polyCountSoFar => 'Kol kas';

  @override
  String get polyCountNow => 'Dabar';

  @override
  String get polyMapRepublican => 'Respublikonai';

  @override
  String get polyMapDemocratic => 'Demokratai';

  @override
  String get polyMapIndependent => 'Nepriklausomi';

  @override
  String get polyMapNotRepublican => 'Ne respublikonai';

  @override
  String get polyMapNotDemocratic => 'Ne demokratai';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Respublikonai pirmauja $count iš $total valstijų';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokratai pirmauja $count iš $total valstijų';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '„Taip“ pirmauja $count iš $total valstijų';
  }

  @override
  String get polyMapNoMarket => 'Nėra atviros rinkos';

  @override
  String get polyMapChanceOfYes => '„Taip“ tikimybė';

  @override
  String get polyMapTapToBuild =>
      'Bakstelėkite valstijas ir sudarykite savo žemėlapį';

  @override
  String get polyMapMostLikely => 'Labiausiai tikėtinas žemėlapis';

  @override
  String get polyMapYourMap => 'Jūsų žemėlapis';

  @override
  String get polyMapNoSuchMap => 'Šiam žemėlapiui rinkos nėra';

  @override
  String get polyMapBackToMostLikely => 'Grįžti į labiausiai tikėtiną žemėlapį';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side jūsų žemėlapyje';
  }

  @override
  String get polyPillWatchlist => 'Stebimi';

  @override
  String get polyWatchlistAdd => 'Įtraukti į stebimus';

  @override
  String get polyWatchlistRemove => 'Pašalinti iš stebimų';

  @override
  String get hlWatchlistCreate => 'Sukurti stebimų sąrašą';

  @override
  String get hlWatchlistCreateHint =>
      'Pasirinkite rinkas, kurias stebite. Investavimas atsidarys jose.';

  @override
  String get livestreamInMiniPlayer => 'Rodoma mini grotuve';

  @override
  String polyLivePossession(String team) {
    return 'Kamuolį valdo $team';
  }

  @override
  String get polyMomentumTitle => 'Iniciatyva';

  @override
  String polyPressureLabel(String team) {
    return 'Spaudimas: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Vertinama tik pagal rinkos kainas: pergalės tikimybė per $minutes min. išaugo $points punktais, rezultatui nepasikeitus.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Vertinama tik pagal rinkos kainas: pergalės tikimybė per $minutes min. išaugo $points punktais, rezultatui nepasikeitus, o Daugiau kaina taip pat kyla.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Ankstesni žemėlapiai $score';
  }

  @override
  String get polyGameMoneyline => 'Nugalėtojas';

  @override
  String get polyGameSpread => 'Fora';

  @override
  String get polyGameTotal => 'Iš viso';

  @override
  String get polyMoreMarkets => 'Daugiau rinkų';

  @override
  String get polyGroupHalves => 'Puslaikiai';

  @override
  String get polyGroupQuarters => 'Ketvirčiai';

  @override
  String get polySubStreams => 'Transliacijos';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Kol vyksta rungtynės, pavedimai laukia $seconds s, kol pasiekia knygą.';
  }

  @override
  String get polyMarkerGoal => 'Įvartis';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Taškai';

  @override
  String get polyMarkerCorrection => 'Rezultatas pataisytas';

  @override
  String get polyMarkerFinal => 'Pabaiga';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Pabaiga · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Šiandien $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Rytoj $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Baigiasi šiandien $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Baigiasi rytoj $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Prasidės po $minutes min.';
  }

  @override
  String get polyMarkerHalfTime => 'Pertrauka';

  @override
  String get polyMarkerSecondHalf => '2-asis kėlinys';

  @override
  String get polyMarkerFullTime => 'Rungtynių pabaiga';

  @override
  String polyMarkerSet(String number) {
    return '$number setas';
  }

  @override
  String polyMarkerMap(String number) {
    return '$number žemėlapis';
  }

  @override
  String polyMarkerMapWon(String number) {
    return '$number žemėlapis laimėtas';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return '$number žemėlapis: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (laikas apytikslis)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini grotuvas';

  @override
  String livestreamOnHost(String host) {
    return 'Tiesiogiai $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Dabar rodoma: $title';
  }

  @override
  String get hlPillTrending => 'Populiaru';

  @override
  String get hlKindAll => 'Visi';

  @override
  String get comboCombineTitle => 'Sujungti į vieną prognozę';

  @override
  String get comboCombineSubtitle =>
      'Viena suma. Kiekvienas įvykis turi laimėti, už tai didesnė išmoka.';

  @override
  String get comboStake => 'Suma';

  @override
  String get comboGettingPrice => 'Gaunama kaina';

  @override
  String get comboPaysIfAllWin => 'Išmokama, jei laimi visi įvykiai';

  @override
  String get comboMultiplier => 'Daugiklis';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Kaina galioja $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Atnaujinama kaina';

  @override
  String get comboGetNewPrice => 'Gauti naują kainą';

  @override
  String get comboNoPrice =>
      'Šiai kombinacijai šiuo metu kainos nėra. Bandykite kitą sumą ar kitus įvykius.';

  @override
  String get comboPriceFailed => 'Nepavyko gauti kainos. Bandykite dar kartą.';

  @override
  String get comboTooManyPrices =>
      'Paprašyta per daug kainų. Palaukite minutę ir bandykite dar kartą.';

  @override
  String get comboPlace => 'Pateikti kombinaciją';

  @override
  String get comboPlaced => 'Kombinacija pateikta';

  @override
  String comboPlacedBody(String amount) {
    return 'Išmokama $amount, jei laimi visi įvykiai.';
  }

  @override
  String get comboSettling =>
      'Jūsų kombinacija atsiskaitoma. Toliau tikrinsime.';

  @override
  String get comboDeclined =>
      'Kaina atšaukta prieš įvykdant jūsų kombinaciją. Niekas neišleista.';

  @override
  String get comboPriceChanged =>
      'Kaina pasikeitė. Patikrinkite naują kainą ir patvirtinkite dar kartą.';

  @override
  String get comboStillSettling =>
      'Ankstesnė kombinacija vis dar atsiskaitoma. Bandykite vėl po akimirkos.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombinacija · įvykių: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Patvirtinkite kombinaciją (įvykių: $count)';
  }

  @override
  String get stepUpReasonComboClose => 'Patvirtinkite kombinacijos uždarymą';

  @override
  String get combosTitle => 'Kombinacijos';

  @override
  String get comboPotentialPayout => 'Galima išmoka';

  @override
  String get comboEstimatedValue => 'Numat. vertė';

  @override
  String get comboEstimateNote =>
      'Įvertinta pagal įvykių kainas. Tiksli kaina rodoma uždarant.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Išspręsta įvykių: $settled iš $total';
  }

  @override
  String get comboLegWon => 'Laimėta';

  @override
  String get comboLegLost => 'Pralaimėta';

  @override
  String get comboLegOpen => 'Atvira';

  @override
  String get comboLegVoid => 'Anuliuota';

  @override
  String get comboLegs => 'Įvykiai';

  @override
  String get comboChartEstimate => 'Numatoma vertė laikui bėgant';

  @override
  String get comboChartUnavailable => 'Šiai kombinacijai grafiko dar nėra';

  @override
  String get comboClose => 'Uždaryti kombinaciją';

  @override
  String comboCloseFor(String amount) {
    return 'Gausite $amount';
  }

  @override
  String get comboCloseExact => 'Tiksli suma atskaičius mokesčius';

  @override
  String comboClosed(String amount) {
    return 'Kombinacija uždaryta už $amount';
  }

  @override
  String get comboNoBuyers =>
      'Šiuo metu šios kombinacijos niekas neperka. Bandykite vėliau.';

  @override
  String comboClaim(String amount) {
    return 'Atsiimti $amount';
  }

  @override
  String get comboLost => 'Ši kombinacija pralaimėjo';

  @override
  String get hlOrdersEndedTitle => 'Užbaigė Hyperliquid';

  @override
  String get hlOrderEndedMargin => 'Atšaukta: nepakako maržos jam išlaikyti.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Atšaukta: jis galėjo tik sumažinti poziciją, kurios nebėra.';

  @override
  String get hlOrderEndedSibling =>
      'Atšaukta: įvykdytas susietas take-profit arba stop-loss.';

  @override
  String get hlOrderEndedOiCap =>
      'Atšaukta: ši rinka pasiekė atvirųjų pozicijų limitą.';

  @override
  String get hlOrderEndedDelisted => 'Atšaukta: ši rinka išbraukta iš sąrašo.';

  @override
  String get hlOrderEndedLiquidated => 'Atšaukta: pozicija likviduota.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Atšaukta: jis būtų sudaręs sandorį su kitu jūsų pavedimu.';

  @override
  String get hlOrderEndedScheduled => 'Atšaukta pagal suplanuotą atšaukimą.';

  @override
  String get hlOrderEndedTriggered =>
      'Suaktyvinta: kaina pasiekta ir pavedimas išsiųstas.';

  @override
  String get hlOrderEndedRejected => 'Atmetė Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Užbaigė Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin pavedimas įvykdytas';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit suaktyvintas';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss suaktyvintas';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin sąlyginis pavedimas išsiųstas';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Jūsų $coin pozicija likviduota';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin yra $distance nuo likvidavimo kainos ($price). Pridėkite maržos arba sumažinkite poziciją.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin finansavimas didelis: jūsų pozicija moka apie $amount per dieną.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin pavedimas: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Kitas finansavimas po $time: mokėsite apie $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Kitas finansavimas po $time: gausite apie $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min.';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin yra $distance nuo jūsų take-profit kainos ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin yra $distance nuo jūsų stop-loss kainos ($price).';
  }

  @override
  String get hlLayerPressure => 'Pirkimo / pardavimo spaudimas';

  @override
  String get hlLayerPressureNote =>
      'Per paskutines 5 minutes nupirkta ir parduota dalis';

  @override
  String get hlLayerBigTrades => 'Dideli sandoriai';

  @override
  String get hlLayerBigTradesNote =>
      'Neįprastai dideli sandoriai nuo grafiko atidarymo';

  @override
  String get hlLayerOi => 'Atvirųjų pozicijų signalas';

  @override
  String get hlLayerOiNote =>
      'Rodomas po 10 minučių grafike, kai smarkiai pasikeičia';

  @override
  String get hlLayerCrowd => 'Prognozių lygiai';

  @override
  String get hlLayerCrowdNote => 'Tikimybė pasiekti kainą, pagal Prognozes';

  @override
  String get hlLayerMacro => 'Fed ir infliacijos datos';

  @override
  String get hlLayerMacroNote =>
      'Kitas Fed sprendimas ir JAV infliacijos ataskaita';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent iki $date';
  }

  @override
  String get hlChartFedDecision => 'Fed sprendimas';

  @override
  String get hlChartUsInflation => 'JAV infliacija';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Atvirosios pozicijos auga: $percent per $minutes min.';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Atvirosios pozicijos mažėja: $percent per $minutes min.';
  }

  @override
  String get hlMarginAdd => 'Pridėti maržos';

  @override
  String get hlMarginRemove => 'Išimti maržos';

  @override
  String get hlMarginAddExplain =>
      'Daugiau maržos atitolina likvidavimo kainą. Ji paimama iš jūsų prieinamų grynųjų.';

  @override
  String get hlMarginRemoveExplain =>
      'Mažiau maržos priartina likvidavimo kainą. Ji grąžinama į jūsų prieinamus grynuosius.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Prieinama: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Galima išimti: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Svertas po';

  @override
  String get hlMarginTooMuch => 'Tai daugiau, nei galite perkelti.';

  @override
  String get hlMarginAdded => 'Marža pridėta';

  @override
  String get hlMarginRemoved => 'Marža išimta';

  @override
  String hlMarginStepUp(String coin) {
    return 'Keisti $coin maržą';
  }

  @override
  String get hlPositionMoney => 'Jūsų pinigai pozicijoje';

  @override
  String get hlIfYouCloseNow => 'Jei uždarysite dabar';

  @override
  String get hlMargin => 'Marža';

  @override
  String get hlPositionSizeExplain =>
      'Pozicijos dydis yra suma, kurią valdo jūsų svertas, o ne jūsų pinigai. Uždarę atgausite maržą kartu su pelnu ar nuostoliu.';

  @override
  String get hlLiquidation => 'Likvidavimas';

  @override
  String hlLiqAway(String percent) {
    return 'už $percent';
  }

  @override
  String get hlNoLiquidationPrice => 'Nėra likvidavimo kainos';

  @override
  String get hlMarginModeAdd => 'Pridėti';

  @override
  String get hlMarginModeRemove => 'Išimti';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Pridėti maržos: $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Išimti maržos: $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Prideda $amount iš jūsų Investavimo likučio prie šios pozicijos.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Išima $amount iš šios pozicijos atgal į jūsų Investavimo likutį.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidavimo kaina pasikeičia: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Jūsų Investavimo likutis pasikeičia: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Tai taip pat pakeičia jūsų atviros $coin pozicijos svertą ir maržos režimą.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin pasiekė atvirųjų pozicijų limitą. Pozicijas didinantys pavedimai gali būti atmesti. Mažinti ar uždaryti vis tiek galima.';
  }

  @override
  String get hlRejectTick =>
      'Kaina neatitinka šios rinkos kainos žingsnių. Bandykite apvalesnę kainą.';

  @override
  String get hlRejectMinNotional => 'Pavedimo vertė turi būti bent \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Šis pavedimas gali tik sumažinti jūsų poziciją, o jis būtų ją padidinęs. Pozicija gali būti jau uždaryta.';

  @override
  String get hlRejectPostOnly =>
      'Tik į knygą pavedimas negali būti įvykdytas iš karto. Patraukite kainą toliau nuo rinkos kainos.';

  @override
  String get hlRejectNoLiquidity =>
      'Ta kaina nebuvo su kuo sudaryti sandorio. Bandykite dar kartą arba leiskite didesnį slydimą.';

  @override
  String get hlRejectTpsl =>
      'Take-profit arba stop-loss kaina yra netoje pusėje nuo dabartinės kainos.';

  @override
  String get hlRejectOiCap =>
      'Ši rinka pasiekė atvirųjų pozicijų limitą, todėl pozicijų didinimas sustabdytas. Vis tiek galite sumažinti arba uždaryti.';

  @override
  String get hlRejectOracle => 'Ši kaina per toli nuo rinkos kainos.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimumas $amount';
  }

  @override
  String get salSource => 'Šaltinis';

  @override
  String get portfolioStatVolume => 'Prekybos apyvarta';

  @override
  String get portfolioStatTrades => 'Sandoriai';

  @override
  String get investingDeposit => 'Įnašas į Investavimą';

  @override
  String get predictionsDeposit => 'Įnašas į Prognozes';

  @override
  String get walletActionsTitle => 'Finansų centras';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent visos sumos';
  }

  @override
  String get shareHeaderLabel => 'Siųsti draugui';

  @override
  String get bragPositionAction => 'Pasigirti šia pozicija';

  @override
  String get bragPositionActionSub => 'Kortelė su jūsų rezultatu';

  @override
  String get bragPortfolioAction => 'Pasigirti portfeliu';

  @override
  String get bragBarLabel => 'Bendrinti ir pasigirti';

  @override
  String get bragPortfolioBarLabel => 'Bendrinti portfelį';

  @override
  String get bragPnlBarLabel => 'Bendrinti pelną';

  @override
  String get bragMyPnl => 'Mano pelnas';

  @override
  String bragShareText(String title, String link) {
    return '$title – Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mano portfelis';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dar +$count',
      one: 'Dar +$count',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kodas';

  @override
  String get bragSinceYouBought => 'Nuo pirkimo';

  @override
  String get bragAboutIt => 'Pasigirkite';

  @override
  String get positionShareCardSub =>
      'Nusiųskite rinką arba pasigirkite rezultatu';

  @override
  String get recoverYourAccountTitle => 'Atkurkite paskyrą';

  @override
  String get barNeedAmount => 'Įveskite sumą';

  @override
  String get barNeedLowerAmount => 'Sumažinkite sumą';

  @override
  String get barNeedRaiseAmount => 'Padidinkite sumą';

  @override
  String get barNeedRecipient => 'Pridėkite gavėją';

  @override
  String get barNeedNetwork => 'Pasirinkite tinklą';

  @override
  String get barNeedCoin => 'Pasirinkite monetą';

  @override
  String get barNeedAddress => 'Įklijuokite adresą';

  @override
  String get barNeedValidAddress => 'Patikrinkite adresą';

  @override
  String get barNeedTick => 'Pažymėkite langelį, kad tęstumėte';

  @override
  String get barNeedPin => 'Įveskite 6 skaitmenų PIN';

  @override
  String get barNeedPinAgain => 'Įveskite PIN dar kartą';

  @override
  String get barNeedPinCreate => 'Sukurkite';

  @override
  String get barNeedName => 'Įveskite pavadinimą';

  @override
  String get barNeedCode => 'Įveskite kodą';

  @override
  String get barNeedPhrase => 'Įveskite savo 12 žodžių';

  @override
  String get passkeyChoiceHaveWallet => 'Jau turiu piniginę';

  @override
  String get startLogIn => 'Prisijungti';

  @override
  String get logInChoiceDescription =>
      'Pasirinkite, kaip atidarysite savo piniginę.';

  @override
  String get logInWithWords => 'Naudoti savo 12 žodžių';

  @override
  String get barNeedPublicKey => 'Įklijuokite viešąjį raktą';

  @override
  String get barNeedNote => 'Parašykite pastabą';

  @override
  String get barNeedFee => 'Pasirinkite mokestį';

  @override
  String get barNeedPrice => 'Gaunama kaina…';

  @override
  String get barNeedOption => 'Pasirinkite variantą';

  @override
  String get barNeedWallet => 'Pasirinkite piniginę';

  @override
  String get barNeedCheckAmount => 'Patikrinkite sumą';

  @override
  String get barNeedWait => 'Akimirką…';

  @override
  String get searchPredictionsOrManageAi =>
      'Ieškokite prognozių ar valdykite su DI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Ieškokite investicijų ar valdykite su DI';

  @override
  String get searchOrManageAi => 'Ieškokite ar valdykite su DI';

  @override
  String get connectOwnAiTitle => 'Prijunkite savo DI';

  @override
  String get connectOwnAiSubtitle =>
      'Leiskite Claude, ChatGPT ar Grok valdyti jūsų piniginę';

  @override
  String get financialHubAndSettings => 'Finansų centras ir nustatymai';

  @override
  String get portfolioStatsActive => 'Aktyvios';

  @override
  String get portfolioStatsHistoric => 'Istorija';

  @override
  String get portfolioStatAtStake => 'Statoma suma';

  @override
  String get portfolioProfitLoss => 'Pelnas';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Didinti long poziciją · $amount',
        'other': 'Didinti short poziciją · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Mažinti long poziciją · $amount',
        'other': 'Mažinti short poziciją · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Uždaryti long poziciją',
        'other': 'Uždaryti short poziciją',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Apversti į long · $amount',
        'other': 'Apversti į short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Turite long poziciją: $size $coin — tai ją padidins',
        'other': 'Turite short poziciją: $size $coin — tai ją padidins',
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
            'Turite long poziciją: $size $coin — tai ją sumažins iki $remaining $coin',
        'other':
            'Turite short poziciją: $size $coin — tai ją sumažins iki $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Turite long poziciją: $size $coin — tai ją uždarys',
        'other': 'Turite short poziciją: $size $coin — tai ją uždarys',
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
            'Turite long poziciją: $size $coin — tai ją uždarys ir atidarys short poziciją: $remainder $coin',
        'other':
            'Turite short poziciją: $size $coin — tai ją uždarys ir atidarys long poziciją: $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija padidinta',
        'other': 'Short pozicija padidinta',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija sumažinta · $size $coin',
        'other': 'Short pozicija sumažinta · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozicija uždaryta',
        'other': 'Short pozicija uždaryta',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Apversta į long · $size $coin',
        'other': 'Apversta į short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Iš viso investicijų';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount perkeliama į $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount grįžta iš $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount negalima naudoti, kol baigsis perbalansavimas';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Gaunama $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Pridėti $amount į Dolerius';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimumą: $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Skirti minimumą: $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount: $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Pridėti $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Iki minimumo trūksta $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Didina tavo Long poziciją',
        'other': 'Didina tavo Short poziciją',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · išmoka $amount, jei laimėsite';
  }

  @override
  String get slipMoveFee => 'Perkėlimo mokestis';

  @override
  String get slipMoveFromDollars => 'Perkėlimas iš Dolerių';

  @override
  String get slipMoveFromBitcoin => 'Perkėlimas iš Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Perkėlimas iš Investavimo';

  @override
  String get slipMoveFromPredictions => 'Perkėlimas iš Prognozių';

  @override
  String get addMoneyToInvestments => 'Įnešti pinigų į Dolerius';

  @override
  String get depositFromSpendingWallet => 'Jūsų išlaidų piniginė';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Jūsų išlaidų piniginė · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Gaukite adresą, kuriuo siųsti dolerius';

  @override
  String get portfolioStatOpenPnl => 'Atviras pelnas';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Siųsti $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Perkelti $amount į $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered pristatyta · $remaining liko';
  }

  @override
  String get activityPartlyDone => 'Iš dalies atlikta';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount vis dar sąskaitoje $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Jūsų $amount yra $balance. Bakstelėkite, kad perkeltumėte į Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Jūsų $amount yra $balance. Siuntimas neįvyko';
  }

  @override
  String get usdReceiveDepositNow => 'Įnešti dabar';

  @override
  String get usdReceiveFromYourWallet => 'Iš jūsų piniginės';

  @override
  String get usdReceiveFromAnotherWallet => 'Iš kitos piniginės ar biržos';

  @override
  String get receiveAnotherCrypto => 'Kita kriptovaliuta';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins ir kitos';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first ir $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Į jūsų piniginę';

  @override
  String get usdWithdrawToAnotherWallet => 'Į kitą piniginę ar biržą';

  @override
  String get usdWithdrawNow => 'Išimti dabar';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Pridedama $amount į Dolerius';
  }

  @override
  String get slipStepPreparingPrediction => 'Ruošiame jūsų prognozę';

  @override
  String get slipStepPreparingOrder => 'Ruošiame jūsų pavedimą';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Statoma $amount už $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Atidaroma $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Užtrunka ilgiau nei tikėtasi. Truputį kantrybės, beveik baigta.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Jūsų $amount yra Doleriuose. Bakstelėkite, kad pateiktumėte.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Pridėti į Dolerius nepavyko. Jūsų bitcoin grįžta.';

  @override
  String get slipFundingPriceMoved => 'Kaina pasikeitė per greitai.';

  @override
  String get slipFundingRoundClosed =>
      'Šis raundas užsidarė prieš atkeliaujant jūsų pinigams.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Kol jūsų pinigai keliavo, kaina pasikeitė į $price.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Šis raundas baigėsi, kol jūsų pinigai keliavo. Jūsų $amount yra Prognozėse.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Jūsų $amount yra Prognozėse. Bakstelėkite, kad bandytumėte dar kartą.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Jūsų $amount yra Investavime. Bakstelėkite, kad bandytumėte dar kartą.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Pridedama $amount maržos prie $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Jūsų $amount yra Doleriuose. Bakstelėkite, kad pridėtumėte maržos.';
  }

  @override
  String get positionProtectIt => 'Apsaugok';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Jei $market nukris iki $price, ši pozicija užsidarys ir prarasi $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Jei $market pakils iki $price, ši pozicija užsidarys ir prarasi $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Jei $outcome pralaimės, prarasi $cost; jei laimės, gausi $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Perkeliama $amount iš likučio $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Perkelta $amount iš likučio $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Perkeliama $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Perkelta $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount iš likučio $source nebuvo perkelta';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Maršrutas $source užimtas, keliaujame per likutį $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Iš $source keliaujame per likutį $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Maršrutas $source nepasiekiamas, keliaujame per likutį $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Suma per maža tiesioginiam keliui iš $source, keliaujame per likutį $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Jūsų $amount yra $balance. Pavedimas neįvyko';
  }

  @override
  String get moneyStepConverting => 'Konvertuojama į pUSD';

  @override
  String get moneyStepConverted => 'Konvertuota į pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laukiama, kol viskas atkeliaus',
      two: 'Laukiama, kol atkeliaus abu',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viskas atkeliavo',
      two: 'Abu atkeliavo',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Perkeliama $amount1 iš $source1 ir $amount2 iš $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Perkeliama $amount iš $count likučių';
  }

  @override
  String get moneyStepApproving => 'Tvirtinamas išlaidų leidimas';

  @override
  String get moneyStepApproved => 'Išlaidų leidimas patvirtintas';

  @override
  String get moneyStepConfirming => 'Tikrinamas likutis';

  @override
  String get moneyStepConfirmed => 'Likutis patvirtintas';

  @override
  String get moneyStepCrediting => 'Įskaitoma į prekybos likutį';

  @override
  String get moneyStepCredited => 'Įskaityta į prekybos likutį';

  @override
  String moneyStepBuying(String amount) {
    return 'Perkeliama $amount į Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Perkelta $amount į Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Atkeliauja į likutį Bitcoin';

  @override
  String get moneyStepArrived => 'Atkeliavo į likutį Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Siunčiama $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Išsiųsta $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Vietoje $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return 'Atvyko $count iš $total';
  }

  @override
  String get moneyJourneyPlaced => 'Pateikta!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Grąžinta į jūsų $network adresą $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Norėdami juos perkelti, naudokite piniginę, pvz., MetaMask, su ta pačia atkūrimo fraze.';

  @override
  String get cctpRefundContactSupport =>
      'Norėdami juos perkelti, susisiekite su pagalba.';

  @override
  String get portfolioSectionPnlCharts => 'Pelnas';

  @override
  String get portfolioSectionBalances => 'Pozicijos';

  @override
  String balanceChangePastWeek(String change) {
    return '$change per pastarąją savaitę';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change per pastarąjį mėnesį';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change per pastaruosius 3 mėnesius';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change per pastaruosius metus';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change iš viso';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change nuo $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Per pastarąją savaitę pokyčių nėra';

  @override
  String get balanceNoChangePastMonth => 'Per pastarąjį mėnesį pokyčių nėra';

  @override
  String get balanceNoChangePast3Months =>
      'Per pastaruosius 3 mėnesius pokyčių nėra';

  @override
  String get balanceNoChangePastYear => 'Per pastaruosius metus pokyčių nėra';

  @override
  String balanceNoChangeSince(String date) {
    return 'Nuo $date pokyčių nėra';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Pokyčių nėra, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Kai turėsite bitkoinų, čia matysite savo likučio pokyčius';

  @override
  String get balanceChartEmptyDollars =>
      'Kai turėsite dolerių, čia matysite savo likučio pokyčius';

  @override
  String get chartPeriodPastDay => 'Pastaroji para';

  @override
  String get chartPeriodPastWeek => 'Pastaroji savaitė';

  @override
  String get chartPeriodPastMonth => 'Pastarasis mėnuo';

  @override
  String get chartPeriodPast3Months => 'Pastarieji 3 mėnesiai';

  @override
  String get chartPeriodPastYear => 'Pastarieji metai';

  @override
  String get chartPeriodAllTime => 'Visas laikas';

  @override
  String get chartNoChange => 'Be pokyčio';

  @override
  String get pnlChartNoHistory => 'Jūsų pelnas atsiras po pirmosios pozicijos.';

  @override
  String get balanceChartNoHistory =>
      'Jūsų likučio istorija prasideda nuo pirmosios operacijos.';

  @override
  String get pnlChartEmpty =>
      'Kai prekiausite ar prognozuosite, čia matysite savo pelną';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicijų',
      many: '$count pozicijos',
      few: '$count pozicijos',
      one: '$count pozicija',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Galima investuoti';

  @override
  String get portfolioNoOpenPositions => 'Atvirų pozicijų nėra';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares vnt. · vid. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'įėjimas $price';
  }

  @override
  String get activityOnItsWay => 'Kelyje';

  @override
  String get investingTradfi => 'Tradiciniai';

  @override
  String get purchaseShort => 'Pirkti';

  @override
  String get categoryGroupDiscover => 'Atraskite';

  @override
  String get categoryGroupMarkets => 'Rinkos';

  @override
  String get categoryGroupTopics => 'Temos';

  @override
  String get categoryGroupTrendingNow => 'Populiaru dabar';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rinkų',
      few: '$count rinkos',
      one: '$count rinka',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Aktyviausios';

  @override
  String get categoryStatToday => 'šiandien';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount apyv. šiandien';
  }

  @override
  String categoryAllOf(String group) {
    return 'Visos: $group';
  }

  @override
  String get searchHomeMovingNow => 'Dabar juda';

  @override
  String get searchHomeTrendingPredictions => 'Populiarios prognozės';

  @override
  String get barPickMarketGroup => 'Pasirinkite rinkų grupę';

  @override
  String get barPickMarketGroupSub => 'arba paprašykite Sal ją rasti';

  @override
  String get barShareWithFriends => 'Siųsti draugui';

  @override
  String get barShareMarketSub => 'Siųskite rinką arba prognozę';

  @override
  String get barSharePositionSub => 'Siųskite rinką arba savo poziciją';

  @override
  String get shareTheMarket => 'Siųsti rinką';

  @override
  String get shareTheMarketSub => 'Gavėjas gauna nuorodą jai peržiūrėti';

  @override
  String get shareThisPosition => 'Siųsti šią poziciją';

  @override
  String get shareThisPositionSub => 'Rinka ir kaip jums sekasi';

  @override
  String get sendThisPrediction => 'Siųsti šią prognozę';

  @override
  String get sendThisInvestment => 'Siųsti šią investiciją';

  @override
  String get sendThisPickSub =>
      'Gavėjas gaus jūsų pasirinkimą, paruoštą pateikti';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Investuota';

  @override
  String get portfolioAvailableLabel => 'Prieinama';

  @override
  String get balanceNoHistoryTitle => 'Likučio istorijos dar nėra';

  @override
  String get balanceNoHistorySub => 'Ji prasideda nuo pirmosios operacijos.';

  @override
  String balanceGoalLevel(int level) {
    return 'Lygis $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Snaudulys';

  @override
  String get balanceLevelName1 => 'Kute Moneta';

  @override
  String get balanceLevelName2 => 'Kute Krūvelė';

  @override
  String get balanceLevelName3 => 'Kute Pakyla';

  @override
  String get balanceLevelName4 => 'Kute Portfelis';

  @override
  String get balanceLevelName5 => 'Kute Seifas';

  @override
  String get balanceLevelName6 => 'Kute Bokštas';

  @override
  String get balanceLevelName7 => 'Kute Luitai';

  @override
  String get balanceLevelName8 => 'Kute Krūva';

  @override
  String get balanceLevelName9 => 'Kute Karūna';

  @override
  String get balanceLevelName10 => 'Kute Legenda';

  @override
  String get balanceLevelName11 => 'Už Kute grafikų ribų';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % iki $goal';
  }

  @override
  String get balanceGoalsHeading => 'Tikslai';

  @override
  String get balanceGoalsTab => 'Tikslai';

  @override
  String get balanceLadderTitle => 'Lygiai';

  @override
  String balanceLadderFrom(String amount) {
    return 'Nuo $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Iki $amount';
  }

  @override
  String get balanceGoalNext => 'Kitas tikslas';

  @override
  String balanceGoalToGo(String amount) {
    return 'Liko $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Kitas: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Perkelti $amount į Dolerius';
  }

  @override
  String get balanceGoalMovePlain => 'Perkelti į Dolerius';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Jūs viršijote $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin ir doleriai kartu. Sal apsimeta, kad nieko tokio.';

  @override
  String get pnlNoHistoryTitle => 'Pelno dar nėra';

  @override
  String get pnlByVenue => 'Pagal platformą';

  @override
  String get portfolioPnlAllVenues => 'Viskas';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozicijų nerodoma grafike (istorija nepasiekiama)',
      many: '$count pozicijos nerodoma grafike (istorija nepasiekiama)',
      few: '$count pozicijos nerodomos grafike (istorija nepasiekiama)',
      one: '$count pozicija nerodoma grafike (istorija nepasiekiama)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Pakilo $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Nukrito $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Esi pliuse $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Esi minuse $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'Iš uždarytų pozicijų';

  @override
  String get portfolioPnlOnOpen => 'Atvirose pozicijose';

  @override
  String get portfolioPnlByProduct => 'Pagal produktą';

  @override
  String get portfolioClosedPositions => 'Uždarytos pozicijos';

  @override
  String get portfolioBrowseInvesting => 'Naršyti investavimą';

  @override
  String get dollarsStartInvesting => 'Pradėti investuoti';

  @override
  String get activityFilterTrades => 'Sandoriai';

  @override
  String get activityFilterPayouts => 'Išmokos';

  @override
  String get activityFilterTransfers => 'Pervedimai';

  @override
  String activityRowClosedLong(String coin) {
    return 'Uždaryta · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Uždaryta · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizuota per visą laiką';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizuota per visą laiką';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investuota į $venue';
  }

  @override
  String get pnlStatWinRate => 'Sėkmės rodiklis';

  @override
  String get portfolioAllTime => 'Visas laikas';

  @override
  String get barWhatIsThis => 'Kas tai?';

  @override
  String get barReceiveExplainSub => 'Sal paaiškina, kaip veikia gavimas';

  @override
  String get barReceiveQuestion =>
      'Paaiškink šį gavimo ekraną: QR kodą, Lightning adresą, Bendras vs Tik Bitcoin vs Tik Lightning ir ką reiškia „Taip pat priima“';

  @override
  String get barScannerLabel => 'Ką galiu nuskaityti?';

  @override
  String get barScannerQuestion =>
      'Ką galiu nuskaityti Kute skaitytuvu: adresus, sąskaitas, QR kodus, ir kas vyksta po nuskaitymo?';

  @override
  String get barBackupLabel => 'Kam atsarginė kopija?';

  @override
  String get barBackupQuestion =>
      'Kodėl turėčiau sukurti piniginės atsarginę kopiją, kas yra atkūrimo frazė ir kaip ją saugiai laikyti?';

  @override
  String get barReceiptLabel => 'Kas čia įvyko?';

  @override
  String get barReceiptQuestion =>
      'Paaiškink šį operacijos kvitą: kas buvo perkelta, mokesčius, būseną ir ką reiškia kiekviena eilutė';

  @override
  String get barAskSalSub => 'Klauskite Sal apie šį ekraną';

  @override
  String get barMoveMoney => 'Perkelti pinigus';

  @override
  String get barMoveMoneySub => 'klauskite Sal, kur juos nukreipti';

  @override
  String get barAskWhatNext => 'Klauskite Sal, kas bus toliau';

  @override
  String get barAskAboutKute => 'Klauskite Sal apie Kute';

  @override
  String get searchHomeRecent => 'Naujausi';

  @override
  String get searchHomeClear => 'Išvalyti';

  @override
  String get searchScopeTitle => 'Kur ieškoti';

  @override
  String get searchShowMore => 'Rodyti daugiau';

  @override
  String get shareSendToAnyone => 'Siųsti bet kam';

  @override
  String get shareSendToAnyoneSubtitle => 'Nuoroda, kurią atsiima su Kute';

  @override
  String get shareWhoIsItFor => 'Kam tai skirta?';

  @override
  String get shareFirstNameHint => 'Vardas (neprivaloma)';

  @override
  String get shareCreateLink => 'Sukurti nuorodą';

  @override
  String get shareCreatingLink => 'Kuriama nuoroda';

  @override
  String get shareCreateFailed =>
      'Nepavyko sukurti nuorodos. Bandykite dar kartą.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, siunčiu tau $amount per Kute. Atsiimk čia: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Siunčiu tau $amount per Kute. Atsiimk čia: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, siunčiu tau prognozę per Kute: $title: $outcome, $amount. Atsiimk: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Siunčiu tau prognozę per Kute: $title: $outcome, $amount. Atsiimk: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, siunčiu tau investiciją per Kute: $title: $outcome, $amount. Atsiimk: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Siunčiu tau investiciją per Kute: $title: $outcome, $amount. Atsiimk: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Nuoroda išsiųsta · laukiama, kol $name atsiims';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Nuoroda išsiųsta · laukiama atsiėmimo';

  @override
  String get shareLinkClaimedReady => 'Atsiimta · paruošta siųsti';

  @override
  String get shareLinkPaid => 'Išsiųsta';

  @override
  String get shareLinkCancelled => 'Atšaukta';

  @override
  String get shareLinkExpired => 'Nebegalioja';

  @override
  String get shareLinkCancel => 'Atšaukti nuorodą';

  @override
  String get shareLinkCancelFailed =>
      'Nepavyko atšaukti nuorodos. Bandykite dar kartą.';

  @override
  String get shareLinkShareAgain => 'Bendrinti dar kartą';

  @override
  String get sharePendingLinksTitle => 'Jūsų išsiųstos nuorodos';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name atsiėmė jūsų $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Jūsų $amount atsiimta';
  }

  @override
  String get shareClaimedPromptBody =>
      'Išsiųskite dabar, kad užbaigtumėte. Lėšos paliks piniginę tik jums patvirtinus.';

  @override
  String get shareSendNow => 'Siųsti dabar';

  @override
  String get shareLater => 'Vėliau';

  @override
  String get storageWarningBackupTitle => 'Užsirašykite savo 12 žodžių';

  @override
  String get storageWarningBackupBody =>
      'Ši piniginė yra šioje naršyklėje. Naršyklė gali ištrinti svetainės duomenis, jei jos neatidarysite 7 dienas. Jūsų 12 žodžių yra vienintelis būdas ją susigrąžinti.';

  @override
  String get storageWarningHomeScreenTitle =>
      'Pridėkite Kute prie pradžios ekrano';

  @override
  String get storageWarningHomeScreenBody =>
      'Pradžios ekrane Kute išsaugo savo duomenis, net jei kurį laiką jos neatidarote. Atidarykite meniu Bendrinti ir pasirinkite Pridėti prie pradžios ekrano. Ten Kute prasideda tuščia: palieskite Prisijungti ir įveskite savo 12 žodžių.';

  @override
  String get storageWarningDockTitle => 'Pridėkite Kute prie Dock';

  @override
  String get storageWarningDockBody =>
      'Safari pasirinkite Failas, tada Pridėti prie Dock. Tada Kute atsidarys iš Dock kaip atskira programa, atskirai nuo Safari. Ji prasideda tuščia: pasirinkite Prisijungti ir įveskite savo 12 žodžių.';

  @override
  String get shareSendFailed =>
      'Nepavyko išsiųsti. Kute paklaus dar kartą, kai kitą kartą bus atidaryta.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender atsiuntė jums $amount';
  }

  @override
  String get claimSomeone => 'Kažkas';

  @override
  String claimMarketLine(String market) {
    return 'prognozei rinkoje $market';
  }

  @override
  String get claimButton => 'Atsiimti';

  @override
  String get claimClaiming => 'Atsiimama';

  @override
  String get claimOnItsWay => 'Pakeliui';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Lėšos atkeliaus, kai $sender atidarys Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender atsiuntė jums prognozę';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender atsiuntė jums investiciją';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Laukiama, kol $sender išsiųs';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount jau jūsų Doleriuose';
  }

  @override
  String get claimPlacePrediction => 'Pateikti prognozę';

  @override
  String get claimPlaceInvestment => 'Pateikti investiciją';

  @override
  String get claimOpenMarket => 'Atidaryti rinką';

  @override
  String get claimAlreadyClaimed => 'Ši nuoroda jau atsiimta.';

  @override
  String get claimExpired => 'Ši nuoroda nebegalioja.';

  @override
  String get claimUnavailable => 'Ši nuoroda nepasiekiama.';

  @override
  String get claimFailed => 'Nepavyko atsiimti. Bandykite dar kartą.';

  @override
  String get claimNeedsWallet =>
      'Jūsų piniginė dar ruošiama. Bandykite vėl po akimirkos.';

  @override
  String get shareMarketShareLink => 'Siųsti nuorodą';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Pažiūrėk Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% tikimybė';
  }

  @override
  String get sendRecipientSearchHint => 'Vardas, telefonas ar kripto adresas';

  @override
  String get sendRecipientSearchHintNoPhone => 'Vardas ar kripto adresas';

  @override
  String get sendMoveToYourDollars => 'Perkelti į tavo Dolerius';

  @override
  String get sendMoveToYourBitcoin => 'Perkelti į tavo Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Gavėjas: $name';
  }

  @override
  String get sendWhatSubtitle => 'Ką siunti?';

  @override
  String get sendWhatGift => 'Prognozė ar investicija';

  @override
  String get sendDollarsTitle => 'Siųsti dolerius';

  @override
  String sendCoinTitle(String coin) {
    return 'Siųsti $coin';
  }

  @override
  String get sendContacts => 'Kontaktai';

  @override
  String get sendToAFriend => 'Siųsti draugui';

  @override
  String get sendToAFriendSub => 'Atsiima su Kute, piniginės nereikia';

  @override
  String get sendDollarsToAFriend => 'Siųsti dolerius draugui';

  @override
  String get sendSomeoneElse => 'Kitas asmuo';

  @override
  String get sendAllowContactsInSettings => 'Leiskite kontaktus nustatymuose';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute gali rodyti tik jūsų leistus kontaktus';

  @override
  String get sendNoContactsMatch => 'Atitinkančių kontaktų nėra';

  @override
  String get sendContactsSearchHint => 'Ieškoti kontaktų';

  @override
  String get sendContactsSeeYours => 'Rodyti kontaktus';

  @override
  String get sendContactsSeeYoursSub => 'Siųskite draugams iš telefono knygos';

  @override
  String sendLinkToPhone(String phone) {
    return 'Siųsti nuorodą numeriu $phone';
  }

  @override
  String get sendBadgeKute => 'Naudoja Kute';

  @override
  String get sendBadgeLightning => 'Lightning adresas';

  @override
  String get usdReceiveFromYourBitcoin => 'Iš jūsų Bitcoin';

  @override
  String get receiveFromYourDollars => 'Iš jūsų Dolerių';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount Doleriuose';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin ir Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · grandinėje';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Tai ne $network adresas';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Siųsti prognozę arba investiciją';

  @override
  String get sendPickMarketSub => 'Raskite rinką, tada pasirinkite pusę';

  @override
  String get sendPickMarketSearchHint => 'Ieškoti prognozių ir investicijų';

  @override
  String get sendPickMarketNoResults => 'Nieko nerasta';

  @override
  String get sendPickSideSub => 'Pasirinkite pusę, kurią gaus gavėjas';

  @override
  String get shareSendAgainWhatsApp => 'Siųsti dar kartą per WhatsApp';

  @override
  String get shareSendAgainSms => 'Siųsti dar kartą SMS žinute';

  @override
  String get sendToLabel => 'Gavėjas';

  @override
  String get predictionsChance => 'tikimybė';

  @override
  String get actionSoon => 'Netrukus';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Pirkti dolerių';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Ši slaptažodžių tvarkyklė negali saugoti jūsų Kute piniginės';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Ji nepalaiko rakto, kurio reikia Kute, todėl niekas nesukurta.';

  @override
  String get passkeyPrfUseApplePasswords => 'Naudoti Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Naudoti Google slaptažodžių tvarkyklę';

  @override
  String get passkeyPrfPickApplePasswords => 'Paprašius pasirinkite Passwords';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Paprašius pasirinkite Google slaptažodžių tvarkyklę';

  @override
  String get passkeyPrfUsePhraseInstead => 'Naudoti atkūrimo frazę';

  @override
  String get passkeyPrfTryAgain => 'Bandyti dar kartą';

  @override
  String get passkeyPrfSignInTitle =>
      'Ši slaptažodžių tvarkyklė negrąžino jūsų Kute rakto';

  @override
  String get passkeyPrfSignInBody =>
      'Niekas nepakeista. Bandykite dar kartą ir pasirinkite slaptažodžių tvarkyklę, kurioje yra jūsų Kute slaptažodžio raktas.';

  @override
  String get passkeyPrfRestoreBody =>
      'Ji nepalaiko rakto, kurio Kute reikia jūsų piniginei atidaryti. Atkurkite naudodami atkūrimo frazę.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Atkurti naudojant atkūrimo frazę';

  @override
  String get passkeyChoiceWorksWithApple => 'Veikia su Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Veikia su Google slaptažodžių tvarkykle';

  @override
  String get sendRecipientSendingTo => 'Siunčiama';

  @override
  String get sendRecipientChange => 'Keisti';

  @override
  String get sendOtherContacts => 'Kiti kontaktai';

  @override
  String get chartSheetTitle => 'Grafikas';

  @override
  String get chartIndEmaNote => 'Trumpalaikė tendencija, greitai apsigręžia';

  @override
  String get chartIndBb => 'Bollingerio juostos';

  @override
  String get chartIndBbNote => 'Kiek kaina paprastai svyruoja';

  @override
  String get chartIndRsiNote => 'Ar pirkimas ar pardavimas per didelis';

  @override
  String get chartIndMacdNote => 'Momentumas sukasi aukštyn ar žemyn';

  @override
  String get chartIndVwapNote =>
      'Vidutinė sumokėta kaina, svertinė pagal apimtį';

  @override
  String get chartIndVolumeNote => 'Kiek prekiauta kiekvienu laikotarpiu';

  @override
  String get chartReset => 'Atstatyti';

  @override
  String chartPaneLimit(String name) {
    return '$name išjungta: po grafiku telpa du';
  }

  @override
  String get chartToolCursor => 'Žymeklis';

  @override
  String get chartToolHorizontalLine => 'Horizontali linija';

  @override
  String get chartToolPriceLine => 'Kainos linija';

  @override
  String get chartPriceLines => 'Kainos linijos';

  @override
  String get chartPriceLineNew => 'Nauja linija';

  @override
  String get chartPriceLineNewNote => 'Tikrinama tik kai Kute atidaryta';

  @override
  String get chartPriceLineAbove => 'Virš kainos';

  @override
  String get chartPriceLineBelow => 'Žemiau kainos';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Pasiekta $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin pasiekė $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Turite $count kainos linijų. Pašalinkite vieną, kad pridėtumėte kitą.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Tai dabartinė kaina. Pasirinkite lygį virš jos arba žemiau.';

  @override
  String get chartPriceLineTooFar =>
      'Tai per toli nuo kainos. Pasirinkite artimesnį lygį.';

  @override
  String get chartPriceLineRemoveTitle => 'Pašalinti šią kainos liniją?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin ties $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Pašalinti';

  @override
  String get chartMoreTools => 'Daugiau';

  @override
  String get chartColor => 'Spalva';

  @override
  String get chartBlueColor => 'Mėlyna';

  @override
  String get chartLineSolid => 'Ištisinė linija';

  @override
  String get chartLineDashed => 'Brūkšninė linija';

  @override
  String get chartExtendLine => 'Pratęsti į dešinę';

  @override
  String get chartLock => 'Užrakinti';

  @override
  String get chartUnlock => 'Atrakinti';

  @override
  String get chartDuplicate => 'Dubliuoti';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Bakstelėkite pirmą tašką: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Dabar bakstelėkite antrą tašką.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool lieka įjungtas. Bakstelėkite, kad sustabdytumėte.';
  }

  @override
  String get chartHintLocked => 'Užrakinta. Atrakinkite, kad perkeltumėte.';

  @override
  String get chartHintPickToolKeep =>
      'Pasirinkite įrankį. Bakstelėkite dukart, kad liktų įjungtas.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Prekiaujama platformoje $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, kuriuo prekiaujama platformoje $venue per Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, kuriuo prekiaujama Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'kripto žetono neterminuotasis sandoris';

  @override
  String get hlAboutKindStockPerp =>
      'su akcijomis susietas neterminuotasis sandoris';

  @override
  String get hlAboutKindCommodityPerp =>
      'su žaliavomis susietas neterminuotasis sandoris';

  @override
  String get hlAboutKindIndexPerp =>
      'su indeksu susietas neterminuotasis sandoris';

  @override
  String get hlAboutKindFxPerp => 'valiutų poros neterminuotasis sandoris';

  @override
  String get hlAboutKindPreIpoPerp =>
      'privačios bendrovės prieš IPO neterminuotasis sandoris';

  @override
  String get hlAboutKindRatesPerp => 'palūkanų normos neterminuotasis sandoris';

  @override
  String get hlAboutKindPerp => 'neterminuotasis sandoris';

  @override
  String get hlAboutKindSpot => 'spot žetonas';

  @override
  String get hlAboutKindStockSpot => 'akciją sekantis spot žetonas';

  @override
  String get hlAboutKindCommoditySpot => 'žaliavą sekantis spot žetonas';

  @override
  String get hlAboutKindIndexSpot => 'indeksą sekantis spot žetonas';

  @override
  String get receiptAskWhatHappened => 'Kas čia įvyko?';

  @override
  String receiptCardOnSide(String side) {
    return 'Mano pasirinkimas: $side';
  }

  @override
  String get receiptCardEntryChance => 'Tikimybė, kai įėjau';

  @override
  String get receiptCardCashedOut => 'Išgryninta';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Parduota už $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Ne šį kartą';

  @override
  String get receiptCardPaidOut => 'Išmokėta';

  @override
  String get receiptCardMoved => 'Perkelta';

  @override
  String get receiptEdgeNoBank =>
      'Per šį mokėjimą nenukentėjo nė vienas bankas.';

  @override
  String get receiptEdgeSentNext => 'Išsiųsta. Kitas.';

  @override
  String get receiptEdgeLanded => 'Atkeliavo. Jokių formų.';

  @override
  String get receiptEdgeIncoming => 'Pakeliui. Kantrybė – irgi funkcija.';

  @override
  String get receiptEdgeMoved => 'Tie patys pinigai. Geresnė vieta.';

  @override
  String get receiptEdgeStacked => 'Sukaupiau dar truputį.';

  @override
  String get receiptEdgeTookSome => 'Šiek tiek nuėmiau nuo stalo.';

  @override
  String get receiptEdgeLockedIn => 'Nuspręsta. Dabar laukiam.';

  @override
  String get receiptEdgeOnRecord => 'Mano prognozė. Oficialiai.';

  @override
  String get receiptEdgeTookWin => 'Pasiėmiau pelną ir išėjau.';

  @override
  String get receiptEdgeCutIt => 'Nukirpau. Judam toliau.';

  @override
  String get receiptEdgeInAndOut => 'Įėjau ir išėjau.';

  @override
  String get receiptEdgeWrongToday => 'Šiandien neatspėjau. Rytoj vėl.';

  @override
  String get receiptEdgeLesson => 'Pamoka apmokėta pilnai.';

  @override
  String get receiptEdgeCollected => 'Atspėjau. Atsiėmiau.';

  @override
  String get receiptEdgeOpened => 'Viduje. Dabar rinkos eilė.';

  @override
  String get receiptResult => 'Rezultatas';

  @override
  String get categoryFilterPrompt => 'Filtras';

  @override
  String activityPaidFrom(String source) {
    return 'Apmokėta iš: $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Apmokėta iš: $first ir $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Kitas · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset kils ar kris · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset kils ar kris · $minutes min.';
  }

  @override
  String get sendFrequent => 'Dažniausi';

  @override
  String get sendAllContacts => 'Visi kontaktai';

  @override
  String get shareCardReadyTitle => 'Jūsų kortelė paruošta';

  @override
  String shareCardToday(String change) {
    return '$change šiandien';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, tau';
  }

  @override
  String get shareCardForYou => 'Tau';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, pasirinkimas tau';
  }

  @override
  String get shareCardPickForYou => 'Pasirinkimas tau';

  @override
  String get shareCardInvestmentForYou => 'Investicija tau';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, investicija tau';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome laimės';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'bitkoinais · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Atsiimk Kute';

  @override
  String get shareEdgeStockEarly => 'Kai kurie perkame prieš antraštes.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Pakilo $change. Prašom.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Juk sakiau.';
  }

  @override
  String get shareEdgeStockDiscount => 'Nuolaida, ne katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Perku, kol tu panikuoji.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance sako, kad aš per anksti, o ne klystu.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance minios klysta.';
  }

  @override
  String get shareEdgePredictionDare => 'Rinkis kitą pusę. Išdrįsk.';

  @override
  String get shareEdgePredictionPolitics =>
      'Apklausos yra nuomonės. Čia pinigai.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome arba nieko.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Leisk protingai. Arba ne.';

  @override
  String get shareEdgeMoneyFlex => 'Laikyk tai flexu.';

  @override
  String get shareEdgeMoneyBitcoin => 'Nemokamas bitcoinas. Retas vaizdas.';

  @override
  String get shareEdgeBragPattern => 'Ne sėkmė. Dėsningumų atpažinimas.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, kol tu slinkai ekraną.';
  }

  @override
  String get shareEdgeBragStillTrading =>
      'Giliai minuse, bet vis dar prekiauju.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Charakterio grūdinimas, po $amount.';
  }

  @override
  String get shareEdgePatience => 'Kantrybė – irgi pozicija.';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcome: tikimybė';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount: $outcome';
  }

  @override
  String get bragMyPosition => 'Mano pozicija';

  @override
  String get shareCardOutcomeYes => 'Taip';

  @override
  String get shareCardOutcomeNo => 'Ne';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, šiandien pakilo $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, šiandien nukrito $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: numanoma kaina $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price už barelį';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price už unciją';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Rinkos vertina: $outcome – $chance tikimybė';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Rinkos vertina: $chance tikimybė';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favoritas: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favoritas: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: laimėjimo tikimybė $chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance tikimybė, kad įvyks';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance tikimybė';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance tikimybė, kad tai įvyks';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: tikimybė $chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance už „Taip“';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance už „Ne“';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance tikimybė';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, draugas jums atsiuntė';
  }

  @override
  String get claimCardFromFriend => 'Draugas jums atsiuntė';

  @override
  String claimCardPickNamed(String name) {
    return '$name, draugas jums atsiuntė pasirinkimą';
  }

  @override
  String get claimCardPick => 'Draugas jums atsiuntė pasirinkimą';

  @override
  String get claimCardTapClaim => 'Tai jūsų. Bakstelėkite „Atsiimti“.';

  @override
  String get bragWonCaps => 'Sakiau gi';

  @override
  String bragWonFrom(String entry) {
    return 'Laimėta nuo $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Sumokėta $paid · Išmokėta $payout';
  }

  @override
  String get bragWonAction => 'Pasigirti šiuo laimėjimu';

  @override
  String get bragEdgeWonReceipts => 'Išspręsta. Įrodymai pridėti.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Įėjau po $entry. Pasiteisino.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount už teisingą spėjimą.';
  }

  @override
  String get challengeToggle => 'Mesti iššūkį';

  @override
  String get challengeToggleSub => 'Mesk iššūkį pasirinkti kitą pusę';

  @override
  String get challengeCaps => 'Metu tau iššūkį';

  @override
  String challengeCapsNamed(String name) {
    return '$name, metu tau iššūkį';
  }

  @override
  String get challengeCapsRecipient => 'Draugas meta tau iššūkį';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, iššūkis tau';
  }

  @override
  String get challengeMySide => 'Mano pusė';

  @override
  String get challengeFriendSide => 'Draugo pusė';

  @override
  String get challengeYourSide => 'Tavo pusė?';

  @override
  String challengeStake(String amount) {
    return '$amount žaidimui, aš vaišinu';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Aš už $side. Manai, klystu? Rinkis kitą pusę.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Sakau $side. Išdrįsi?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Įrodyk, kad klystu.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Pasirinkau $side. Tavo ėjimas.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Be jokių sąlygų. Patikrinau.';

  @override
  String get shareEdgeMoneyMakeItText => 'Pinigai, bet kaip žinutė.';

  @override
  String get shareEdgeMoneyLowBar => 'Greičiau nei bankas. Kartelė žema.';

  @override
  String get shareEdgeMoneyNoForms => 'Jokių formų. Jokių plepalų.';

  @override
  String get shareEdgeMoneyActNatural => 'Staigmena. Elkis natūraliai.';

  @override
  String get shareEdgeMoneyInAdvance => 'Prašom. Iš anksto.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, be jokių klausimų.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Dovana. Ne paskola. Turbūt.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Neišleisk visko iškart.';

  @override
  String get shareEdgeMoneyGetUsed => 'Tik nepriprask.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Su meile. Ir trupučiu ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Bankų niekas neklausė.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoinas. Laikyti kantriai.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Kaupk atsakingai.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoinas. Be paskaitos.';

  @override
  String get shareEdgeMoneyTinySats => 'Maži satai. Didelė atsakomybė.';

  @override
  String get shareEdgeMoneySameDollars => 'Skaitmeniniai doleriai. Tie patys.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Grynieji, tik be atviruko.';

  @override
  String get shareEdgeMoneyNoExchange => 'Doleriai. Be oro uosto kurso.';

  @override
  String get shareEdgePickScreenshot => 'Mano prognozė. Pasidaryk skrinšotą.';

  @override
  String get shareEdgePickSaidFirst => 'Skiltis: sakiau anksčiau už visus.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Galutinis atsakymas.';
  }

  @override
  String get shareEdgePickStrongOpinion => 'Ne patarimas. Tik tvirta nuomonė.';

  @override
  String get shareEdgePickDidReading => 'Skaičiau. Beveik viską.';

  @override
  String get shareEdgePickToldYouSo => 'Saugau „juk sakiau“ progai.';

  @override
  String get shareEdgePickConviction => 'Užtikrintumas man tinka.';

  @override
  String get shareEdgePickNotFree => 'Nuomonės nemokamos. Ši – ne.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount sako: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Mažai dramos. Daug tikrumo.';

  @override
  String get shareEdgePickInsufferable => 'Jei pasiteisins – manęs nepakęsi.';

  @override
  String get shareEdgePickRevolutionary => 'Renkuosi favoritą. Revoliucinga.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance sutinka. Protinga minia.';
  }

  @override
  String get shareEdgePickSafePick => 'Saugus, bet vis tiek pasirinkimas.';

  @override
  String get shareEdgePickWithOdds => 'Ėjau pagal tikimybes. Netikėta.';

  @override
  String get shareEdgePickOnPurpose => 'Autsaideris. Sąmoningai.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Tik $chance tiki. Man tinka.';
  }

  @override
  String get shareEdgePickLongShot => 'Mažai šansų. Mažai aiškinsiu.';

  @override
  String get shareEdgePickContrarian => 'Prieš srovę. Ne per klaidą.';

  @override
  String get shareEdgeTopicDebates => 'Debatai – triukšmas. Tikimybės – ne.';

  @override
  String get shareEdgeTopicCoach => 'Šiandien visi treneriai.';

  @override
  String get shareEdgeTopicVolatility => 'Svyravimai įskaičiuoti. Nemokamai.';

  @override
  String get shareEdgeTopicMinutes => 'Skaityk protokolus. Visus.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Rinkis pusę. Arba tiesiog stebėk.';

  @override
  String get shareEdgeMarketHasOdds => 'Nuomonė nemokama. Ši – su tikimybe.';

  @override
  String get shareEdgeMarketUntilResolves => 'Visi ekspertai, kol neišsispręs.';

  @override
  String get shareEdgeMarketGroupChat => 'Grupe, susipažink: tikimybės.';

  @override
  String get shareEdgeMarketHotTakes => 'Karštos nuomonės? Tikimybės pridėtos.';

  @override
  String get shareEdgeMarketJustMarket => 'Ne patarimas. Tik rinka.';

  @override
  String get shareEdgeMarketOddsMove => 'Tikimybės juda. Klausimas – ne.';

  @override
  String get shareEdgeMarketYourCall => 'Tu sprendi. Be spaudimo.';

  @override
  String get shareEdgeMarketDiscuss => 'Diskutuokit. Ramiai.';

  @override
  String get shareEdgeMarketWhereLand => 'O tu kurioje pusėje?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance sako: $side. Diskutuokit.';
  }

  @override
  String get shareEdgeMarketHarder => 'Taip ar ne. Sunkiau, nei atrodo.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Vienas klausimas. Du atsakymai.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance – ne garantija.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Klausimas paprastas. Jausmai – ne.';

  @override
  String get shareEdgeMarketLikely => 'Tikėtina – dar ne tikra.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return 'Pirmauja $leader. Niekas neaišku.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance – dar ne karūnacija.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafikas: $leader. Istorija: palauk.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Šiandien lyderis. Rytoj – klausk vėl.';

  @override
  String get shareEdgeMarketCrowdedField => 'Daug kandidatų. Vienas atsakymas.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Neperjunk.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Pirmauti – dar ne laimėti.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favoritas – dar ne faktas.';

  @override
  String get shareEdgeMarketUpsets => 'Staigmenos būna. Favoritai irgi.';

  @override
  String get shareEdgeMarketGameDecides => 'Sprendžia žaidimas. Ne komentarai.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Tikimybės aikštėje nežaidžia.';

  @override
  String get shareEdgeMarketScoreboard => 'Kalbos dabar. Rezultatas vėliau.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Na, pabandyk.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Aš už $side. Laikyk tai įspėjimu.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Kalbos pigios. Rinkis pusę.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bijai? Suprantama.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Nebent žinai geriau.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Aš už $side. Tavo eilė klysti.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, ir nesigailiu.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Aš už $side. Kita pusė – tavo.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Pabandyk perkalbėti.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Pasimatysim, kai išsispręs.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Aš už $side. Atnešk įrodymų.';
  }

  @override
  String get shareEdgeStockJustChart => 'Ne patarimas. Tik grafikas.';

  @override
  String get shareEdgeStockFeelings => 'Grafikams nerūpi jausmai.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Gal girdėjai.';
  }

  @override
  String get shareEdgeStockActNormal => 'Žalia diena. Elkis normaliai.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Nusiramink. Tik $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nesakau, kad žinojau. Bet žinojau.';

  @override
  String get shareEdgeStockTomorrow => 'Šiandien kyla. Rytoj – ne mano bėda.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name ir žalia. Puiki pora.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafikas aukštyn. Ego vietoje.';

  @override
  String get shareEdgeStockDontClap => 'Neplok. Tiesiog žiūrėk.';

  @override
  String get shareEdgeStockDoubleDigits => 'Dviženklis. Leidžiu.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Kilo $change. Užjaučiam šortintojus.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Raudona diena. Ramybė kaip visada.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Krito $change. Žiūrėk plačiau.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Kritimai būna. Panika – neprivaloma.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Krito $change. Charakteris grūdinasi.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Kritimas, ne siužeto vingis.';

  @override
  String get shareEdgeStockStillHere => 'Šiandien žemyn. Vis dar čia.';

  @override
  String get shareEdgeStockAsIntended => 'Svyravimai: veikia, kaip numatyta.';

  @override
  String get shareEdgeStockBadDay => 'Ir grafikai turi blogų dienų.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Krito $change. Giliai įkvėpk.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nieko neįvyko. Kvapą gniaužia.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Rami diena. Nuobodumas nuvertintas.';

  @override
  String get shareEdgeStockSideways => 'Į šoną – irgi kryptis.';

  @override
  String get shareEdgeStockSuspicious => 'Šiandien be dramų. Įtartina.';

  @override
  String get shareEdgeStockNap => 'Grafikas nusnūdo.';

  @override
  String get shareEdgeStockPaintDry => 'Dažai džiūsta. Stebiu profesionaliai.';

  @override
  String get shareEdgeStockUnchanged => 'Be pokyčių. Be nervų.';

  @override
  String get shareEdgeStockShortUnbothered => 'Šortinu ramiai.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ne viskas kyla.';

  @override
  String get shareEdgeStockGravity => 'Gravitacija – irgi strategija.';

  @override
  String get shareEdgeStockShortHype => 'Šortinu ažiotažą. Mandagiai.';

  @override
  String get shareEdgeStockShortContrarian => 'Prieš srovę, su grafiku.';

  @override
  String get shareEdgeStockFlipSide => 'Kažkas turi būti kitoje pusėje.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Krito $change. Kaip planuota.';
  }

  @override
  String get shareEdgeStockICanWait => 'Šiandien kyla. Aš palauksiu.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Tyliai žaliuoju.';

  @override
  String get shareEdgeBragGreenSuits => 'Žalia man tinka.';

  @override
  String get shareEdgeBragCopyMe => 'Paaiškinčiau, bet nukopijuotum.';

  @override
  String get shareEdgeBragHumbleWorking => 'Kuklumas? Dirbu prie to.';

  @override
  String get shareEdgeBragNotVibes => 'Rezultatai, ne vaibai.';

  @override
  String get shareEdgeBragMildlyPleased => 'Nenustebau. Truputį džiaugiuosi.';

  @override
  String get shareEdgeBragNotAPromise => 'Praeities rezultatai. Ne pažadas.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Skrinšotas, kol nepasikeitė.';

  @override
  String get shareEdgeBragMainCharacter => 'Pagrindinio veikėjo energija.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Dabar su manim bus sunku.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Čia mano ramybės versija.';

  @override
  String get shareEdgeBragAllegedly => 'Didelis skaičius. Mažas ego. Neva.';

  @override
  String get shareEdgeBragStillAWin => 'Mažas pliusas. Bet pliusas.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Krokuva irgi ne iš karto.';
  }

  @override
  String get shareEdgeBragModest => 'Kuklu. Kaip ir aš.';

  @override
  String get shareEdgeBragHumbled => 'Laikinas nuolankumas.';

  @override
  String get shareEdgeBragRedPhase => 'Raudona – tik etapas.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Minus $amount. Pamokos pridedamos.';
  }

  @override
  String get shareEdgeBragNotOut => 'Kritau, bet ne iškritau.';

  @override
  String get shareEdgeBragGrowth => 'Skelbiu nuostolius. Augimas.';

  @override
  String get shareEdgeBragHumbleEra => 'Mano kuklumo era.';

  @override
  String get shareEdgeBragOnTheChin => 'Priėmiau smūgį. Grakščiai.';

  @override
  String get shareEdgeBragNotMyBest => 'Ne geriausias. Ne paskutinis.';

  @override
  String get shareEdgeBragDignified => 'Raudona, bet oriai.';

  @override
  String get shareEdgeBragTuition => 'Nuostoliai – mokslo kaina.';

  @override
  String get shareEdgeBragNetCalm => 'Grynasis nulis. Gryna ramybė.';

  @override
  String get shareEdgeBragBalanced => 'Lygu. Tobulas balansas.';

  @override
  String get shareEdgeBragDidntPanic =>
      'Nelaimėjau. Nepralaimėjau. Nepanikavau.';

  @override
  String get shareEdgeBragUndefeated => 'Nulis niekada nepralaimi.';

  @override
  String get shareEdgeBragWithStyle => 'Į šoną, bet stilingai.';

  @override
  String get shareEdgeBragSharedAnyway =>
      'Nėra ką žiūrėti. Vis tiek dalinuosi.';

  @override
  String get shareEdgeBragSteadyHands => 'Lygi linija. Tvirtos rankos.';

  @override
  String get shareEdgeBragBlinked => 'Rinka sumirksėjo. Aš – ne.';

  @override
  String get shareEdgeBragEvenTemper => 'Lygu. Kaip mano būdas.';

  @override
  String get shareEdgeBragNoDrama => 'Nulis dramos. Nulis pokyčių.';

  @override
  String get bragEdgeWonToldPolitely => 'Juk sakiau. Mandagiai.';

  @override
  String get bragEdgeWonNormal => 'Atspėjau. Elgsiuos normaliai.';

  @override
  String get bragEdgeWonMyFavour => 'Išsisprendė mano naudai.';

  @override
  String get bragEdgeWonPaysSometimes => 'Teisybė apsimoka. Kartais.';

  @override
  String get bragEdgeWonAgreed => 'Rinka sutiko. Galiausiai.';

  @override
  String get bragEdgeWonMySide => 'Mano pusė nenuvylė.';

  @override
  String get bragEdgeWonThenPayout => 'Pirma kantrybė, paskui išmoka.';

  @override
  String get bragEdgeWonNoNotes => 'Pastabų nėra.';

  @override
  String get bragEdgeWonFutureSelf => 'Skrinšotas ateities sau.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Pirma anksti, paskui teisingai.';

  @override
  String get bragEdgeWonCollecting => 'Tyliai renku.';

  @override
  String get bragEdgeWonNotSurprised => 'Galėčiau apsimesti. Bet nenustebau.';

  @override
  String get receiptEdgeSentNoHold => 'Išsiųsta. Be laukimo muzikos.';

  @override
  String get receiptEdgeSentBeforeBank => 'Atlikta, dar bankui neatsidarius.';

  @override
  String get receiptEdgeSentDrama => 'Pinigai pajudėjo. Drama – ne.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekundės, ne darbo dienos.';

  @override
  String get receiptEdgeSentThankLater => 'Išsiųsta. Padėkosi vėliau.';

  @override
  String get receiptEdgeSentEfficient => 'Dosnu ir efektyvu.';

  @override
  String get receiptEdgeSentOneTap => 'Vienas paspaudimas. Jokių formų.';

  @override
  String get receiptEdgeSentPaidUp => 'Atsiskaičiau. Judu toliau.';

  @override
  String get receiptEdgeSentAdult => 'Sutvarkyta, kaip suaugusieji daro.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount iškeliavo per sekundes.';
  }

  @override
  String get receiptEdgeSentSaga => 'Pinigų siuntimas – ne epopėja.';

  @override
  String get receiptEdgeReceivedCasual => 'Gavau pinigų. Nieko tokio.';

  @override
  String get receiptEdgeReceivedNoted => 'Gauta. Užfiksuota. Įvertinta.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'Plius $amount. Ramiai.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Atkeliavo greičiau nei „ačiū“.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Pinigai įėjo. Nuotaika pakilo.';

  @override
  String get receiptEdgeReceivedGrace => 'Priimta grakščiai.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Net neteko prašyti dukart.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Algos diena, neplanuota.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Atkeliavo. Be banko per vidurį.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Priimu komplimentus ir pervedimus.';

  @override
  String get receiptEdgeIncomingAlmost => 'Beveik čia. Nestovėk virš galvos.';

  @override
  String get receiptEdgeIncomingLoading => 'Kraunasi. Ramiai.';

  @override
  String get receiptEdgeIncomingRefreshing => 'Pakeliui. Atnaujinimas nepadės.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Jau pakeliui. Aš netikrinu.';

  @override
  String get receiptEdgeIncomingPending =>
      'Laukiama. Kaip ir visi geri dalykai.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Atvyksta. Kantrybės režimas įjungtas.';

  @override
  String get receiptEdgeIncomingSnacks => 'Kelyje. Užkandžiai neįskaičiuoti.';

  @override
  String get receiptEdgeIncomingMinute => 'Geri dalykai užtrunka.';

  @override
  String get receiptEdgeIncomingMotion => 'Pinigai juda.';

  @override
  String get receiptEdgeIncomingWatched => 'Stebimas pervedimas neatkeliauja.';

  @override
  String get receiptEdgeMovedFurniture => 'Perstumdau baldus.';

  @override
  String get receiptEdgeMovedDidntLose => 'Perkėliau. Nepraradau.';

  @override
  String get receiptEdgeMovedPockets => 'Iš kairės kišenės į dešinę.';

  @override
  String get receiptEdgeMovedRelocated => 'Pinigai, perkelti.';

  @override
  String get receiptEdgeMovedNewRoom => 'Tas pats savininkas. Naujas kambarys.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Namų ruoša, tik pinigams.';

  @override
  String get receiptEdgeMovedShuffle => 'Strateginis perstumdymas.';

  @override
  String get receiptEdgeMovedGrownUp => 'Pinigų tvarka, suaugusiųjų lygis.';

  @override
  String get receiptEdgeMovedOrganised => 'Sutvarkyta. Trumpam.';

  @override
  String get receiptEdgeMovedTidying => 'Tik susitvarkau.';

  @override
  String get receiptEdgeMovedAllocating => 'Paskirstau. Labai ramiai.';

  @override
  String get receiptEdgeBoughtOverthink => 'Per daug negalvojau.';

  @override
  String get receiptEdgeBoughtPile => 'Papildžiau krūvelę.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Tylus kaupimas.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Niekam nesakiau. Iki dabar.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Perku, o ne gaudau momentą.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount įsitikinimo.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Pirma: pirk. Antra: kantrybė.';

  @override
  String get receiptEdgeBoughtNoise => 'Perku. Triukšmo negirdžiu.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Nupirkau. Gyvenu toliau.';

  @override
  String get receiptEdgeBoughtShoes => 'Kiti perka batus.';

  @override
  String get receiptEdgeSoldKeptCool => 'Pardaviau dalį. Išlaikiau ramybę.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Iškeista. Nesigailiu. Kol kas.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Parduota. Kainos daugiau netikrinu.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likvidumas įgytas.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Pinigus pasiėmiau. Dramą palikau.';

  @override
  String get receiptEdgeSoldSleeping => 'Parduota. Miegu ramiai.';

  @override
  String get receiptEdgeSoldCashPosition => 'Grynieji – irgi pozicija.';

  @override
  String get receiptEdgeSoldDeliberately => 'Į grynuosius. Sąmoningai.';

  @override
  String get receiptEdgeSoldPressed => '„Parduoti“ paspausta. Ramiai.';

  @override
  String get receiptEdgeSoldLittleCash => 'Truputis grynųjų nepakenks.';

  @override
  String get receiptEdgePredictedCommitted => 'Apsisprendžiau. Beveik.';

  @override
  String get receiptEdgePredictedHardPart => 'Sunkiausia – laukti.';

  @override
  String get receiptEdgePredictedSkin => 'Nuomonė, dabar su savo pinigais.';

  @override
  String get receiptEdgePredictedNails => 'Prognozė pateikta. Nagų negraužiu.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Pasirinkau pusę. Išlaikiau ramybę.';

  @override
  String get receiptEdgePredictedJustMySide => 'Ne patarimas. Tik mano pusė.';

  @override
  String get receiptEdgePredictedResolution => 'Pasimatysim, kai išsispręs.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount už $side. Ir tiek.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Įėjau. Pakilo. Išėjau.';

  @override
  String get receiptEdgeUpEgo => 'Pelną pasiėmiau. Ego palikau.';

  @override
  String get receiptEdgeUpWhileGreen => 'Išėjau, kol buvo žalia.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Žinoti, kada išeiti, – irgi įgūdis.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Čia baigta.';
  }

  @override
  String get receiptEdgeUpBooked => 'Užfiksavau.';

  @override
  String get receiptEdgeUpNoEncore => 'Žalias išėjimas. Be biso.';

  @override
  String get receiptEdgeUpGreed => 'Godumas – ne strategija.';

  @override
  String get receiptEdgeUpDiscipline => 'Išėjau pliuse. Reta disciplina.';

  @override
  String get receiptEdgeUpWinIsWin => 'Pliusas yra pliusas.';

  @override
  String get receiptEdgeDownDignity => 'Nukirpau nuostolį. Orumą išsaugojau.';

  @override
  String get receiptEdgeDownExits => 'Išeiti – irgi įgūdis.';

  @override
  String get receiptEdgeDownQuick => 'Suklydau. Bet greitai.';

  @override
  String get receiptEdgeDownLessonKept => 'Išėjau anksti. Pamoka liko.';

  @override
  String get receiptEdgeDownStubborn => 'Geriau išeiti, nei užsispirti.';

  @override
  String get receiptEdgeDownTookL => 'Pralaimėjau. Kvitą pasilikau.';

  @override
  String get receiptEdgeDownNotMyDay => 'Uždariau. Ne mano diena.';

  @override
  String get receiptEdgeDownZeroTears => 'Raudonas išėjimas. Nulis ašarų.';

  @override
  String get receiptEdgeDownHalfSkill => 'Pripažinti – pusė įgūdžio.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Mokslai apmokėti.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Kelionė pirmyn atgal. Be suvenyrų.';

  @override
  String get receiptEdgeFlatWiser => 'Grįžau į pradžią. Su patirtimi.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulinė suma. Nulis streso.';

  @override
  String get receiptEdgeFlatNoHarm => 'Nei žalos, nei pražangos.';

  @override
  String get receiptEdgeFlatShrugged => 'Rinka gūžtelėjo pečiais. Aš irgi.';

  @override
  String get receiptEdgeFlatStory => 'Grynasis rezultatas: istorija.';

  @override
  String get receiptEdgeLostNextQuestion => 'Kitas klausimas.';

  @override
  String get receiptEdgeLostRudely => 'Rinka nesutiko. Nemandagiai.';

  @override
  String get receiptEdgeLostHumour => 'Vieną praradau. Humoro jausmą – ne.';

  @override
  String get receiptEdgeLostCompany => 'Klydau, bet geroje kompanijoje.';

  @override
  String get receiptEdgeLostOnMe => 'Čia mano kaltė.';

  @override
  String get receiptEdgeLostConfidence => 'Lengvesnė piniginė. Tas pats ūpas.';

  @override
  String get receiptEdgeLostWrongly => 'Nuspėjau. Neteisingai.';

  @override
  String get receiptEdgeLostGraceful => 'Oriai pralaimėti – irgi flexas.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Tikimybės buvo tikimybės.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Einu toliau. Jau nuėjau.';

  @override
  String get receiptEdgeLostUpLesson => 'Minus prognozė. Plius pamoka.';

  @override
  String get receiptEdgePaidResolved => 'Išspręsta. Gauta.';

  @override
  String get receiptEdgePaidNormal => 'Išmoka atkeliavo. Elgiuosi normaliai.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, išmokėta pilnai.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Algos diena – už teisingą spėjimą.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozicija atidaryta. Pulsas normalus.';

  @override
  String get receiptEdgeOpenedCalmly => 'Įėjau ramiai. Išeisiu ramiai.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Įėjau po $price. Užfiksuota.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Viduje. Neatnaujinu kas minutę.';

  @override
  String get receiptEdgeOpenedSized => 'Įsitikinimas, atsakingo dydžio.';

  @override
  String get receiptEdgeOpenedJustMine => 'Ne patarimas. Tik mano sandoris.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Mes su grafiku susitarę.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mano įėjimas. Mano problema.';

  @override
  String get receiptEdgeOpenedEither => 'Tinka bet kuri kryptis.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mano pasirinkimas: $outcome rinkoje $title. Rinkis kitą pusę arba prisijunk. $amount aš vaišinu: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mano pasirinkimas: $outcome rinkoje $title. Rinkis kitą pusę arba prisijunk. $amount aš vaišinu: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Rinktis kitą pusę';

  @override
  String get claimChallengeSameSide => 'Ta pati pusė kaip draugo';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Jūsų draugas už $outcome';
  }

  @override
  String get activityLatest => 'Naujausi';

  @override
  String get activityEarlier => 'Ankstesni';

  @override
  String polyRowLeads(String leader, String chance) {
    return 'Pirmauja $leader · $chance';
  }

  @override
  String get predictAboveTarget => 'virš tikslo';

  @override
  String get predictBelowTarget => 'žemiau tikslo';

  @override
  String get sendAPrediction => 'Siųsti prognozę';

  @override
  String get sendAnInvestment => 'Siųsti investiciją';

  @override
  String get sendAPredictionSub => 'Gavėjas gauna jūsų pasirinktą prognozę';

  @override
  String get sendAnInvestmentSub => 'Gavėjas gauna jūsų pasirinktą investiciją';

  @override
  String get sendPickOutcomeSub => 'Pasirinkite baigtį, kurią gaus gavėjas';

  @override
  String get sendPickAmountSub => 'Kiek gaus gavėjas?';

  @override
  String get sendToAFriendLabel => 'Draugui';

  @override
  String get sendPickRowSub =>
      'Arba investiciją. Raskite rinką, pasirinkite pusę';

  @override
  String get chartSheetChartType => 'Grafiko tipas';

  @override
  String get chartGroupTrend => 'Tendencija';

  @override
  String get chartGroupMomentum => 'Momentumas';

  @override
  String get chartGroupVolatility => 'Kintamumas';

  @override
  String get chartGroupDisplay => 'Rodymas';

  @override
  String get chartLogScaleNote => 'Tas pats % pokytis, tas pats aukštis';

  @override
  String get chartYourTrades => 'Tavo sandoriai';

  @override
  String get chartYourTradesNote => 'Tavo pirkimai ir pardavimai čia';

  @override
  String get chartIndSmaNote => 'Ilgalaikė tendencija, lėtai apsigręžia';

  @override
  String get chartIndStNote => 'Slenkantis stop, apsigręžiantis su tendencija';

  @override
  String get chartIndSrsiNote => 'Greiti perpirkimo ir perpardavimo svyravimai';

  @override
  String get chartIndAtrNote => 'Kiek paprastai pajuda vienas laikotarpis';

  @override
  String get chartIndIchimokuNote => 'Tendencija ir lygiai viename debesyje';

  @override
  String get chartIndPivotNote => 'Šiandienos lygiai pagal vakar';

  @override
  String get chartIndAdxNote => 'Kokia stipri tendencija';

  @override
  String get chartIndObvNote => 'Ar apimtis palaiko judėjimą';

  @override
  String get chartIndVp => 'Apimties profilis';

  @override
  String get chartIndVpNote => 'Kainos, kuriomis prekiauta daugiausia';

  @override
  String chartPriceLimit(String name) {
    return '$name išjungta: ant kainos telpa keturi';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name nustatymai';
  }

  @override
  String get chartParamLength => 'Ilgis';

  @override
  String get chartParamFast => 'Greitoji';

  @override
  String get chartParamSlow => 'Lėtoji';

  @override
  String get chartParamSignal => 'Signalas';

  @override
  String get chartParamMultiplier => 'Daugiklis';

  @override
  String get chartParamRsiLength => 'RSI ilgis';

  @override
  String get chartParamStochLength => 'Stochastinio ilgis';

  @override
  String get chartParamSmoothK => '%K glodinimas';

  @override
  String get chartParamSmoothD => '%D glodinimas';

  @override
  String get chartParamRows => 'Eilutės';

  @override
  String get chartParamSmoothing => 'Glodinimas';

  @override
  String get chartParamConversion => 'Konversijos linija';

  @override
  String get chartParamBase => 'Bazinė linija';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Poslinkis';

  @override
  String get polyPeriodMatch => 'Rungtynės';

  @override
  String get polyPeriodFullGame => 'Visos rungtynės';

  @override
  String polyPeriodGame(int number) {
    return '$number žaidimas';
  }

  @override
  String polyPeriodMap(int number) {
    return '$number žemėlapis';
  }

  @override
  String polyPeriodSet(int number) {
    return '$number setas';
  }

  @override
  String get polyPeriodFirstHalf => '1 kėlinys';

  @override
  String get polyPeriodSecondHalf => '2 kėlinys';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number kėlinys';
  }

  @override
  String get polyPeriodFirstFive => 'Pirmi 5 iningai';

  @override
  String get polyPeriodFirstInning => '1 iningas';

  @override
  String get polyLineSetHandicap => 'Setų fora';

  @override
  String get polyLineTotalGames => 'Iš viso žaidimų';

  @override
  String get polyLineTotalSets => 'Iš viso setų';

  @override
  String get polyLineTotalKills => 'Iš viso nužudymų';

  @override
  String get polyLineTotalRounds => 'Iš viso raundų';

  @override
  String get polyLineDuration => 'Trukmė';

  @override
  String get polyLineTeamTotals => 'Komandos sumos';

  @override
  String get polyLinePlayers => 'Žaidėjai';

  @override
  String polyLinesNotTrading(int count) {
    return 'Dar neprekiaujama · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Išspręsta · $count';
  }

  @override
  String get polySideOver => 'Daugiau';

  @override
  String get polySideUnder => 'Mažiau';

  @override
  String get sendPickCardSub => 'Pasirinkite rinką, pusę ir sumą';

  @override
  String get sendPredictionCta => 'Siųsti prognozę';

  @override
  String get sendInvestmentCta => 'Siųsti investiciją';

  @override
  String get sendPickYourFriend => 'Tavo draugas';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who gauna $amount: $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side, tikimybė $chance';
  }

  @override
  String get sendPickHowItWorks => 'Atsiima ir vienu palietimu pateikia';

  @override
  String get shareCardPredictionForYou => 'Prognozė tau';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, prognozė tau';
  }

  @override
  String get slipShareEnterAmount => 'Įveskite siunčiamą sumą';

  @override
  String slipShareMinimum(String amount) {
    return 'Norėdami siųsti, įveskite bent $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Galima siųsti tik „Taip“: $outcome. Pasirinkite „Taip“, kad išsiųstumėte.';
  }

  @override
  String get sendPickMarketHow =>
      'Raskite rinką, pasirinkite pusę ir sumą, tada palieskite Sal, kad išsiųstumėte';

  @override
  String slipSendCta(String amount, String side) {
    return 'Siųsti $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Galima siųsti tik „Taip“: $outcome';
  }

  @override
  String get sendPickChipFriend => 'Siunčiama draugui';

  @override
  String get sendPickSearchHint => 'Ieškoti prognozių ir investicijų';

  @override
  String get sendPickSheetTitle => 'Pasirinkite dovaną';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Pasirinkite dovaną gavėjui: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Gavėjas: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Siųsti $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Pasirinkite baigtį';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Perkate jūs, gauna $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Perkate draugui';

  @override
  String get inviteCardCaps => 'Esi pakviestas';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount nuolaida';
  }

  @override
  String get inviteCardFees => 'Kute mokesčiams';

  @override
  String get inviteCardJoin => 'Prisijunk prie manęs Kute';

  @override
  String get inviteCardUseCode => 'Registruodamasis naudok mano kodą';

  @override
  String get shareEdgeInviteWelcome => 'Atvedžiau tave čia. Nėra už ką.';

  @override
  String get shareEdgeInviteGroupChat => 'Tavo grupės pokalbiui to reikėjo.';

  @override
  String get shareEdgeInviteSurprised => 'Tave rekomendavo. Apsimesk nustebęs.';

  @override
  String get shareEdgeInviteTwice => 'Neversk manęs klausti dukart.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Ne grandininis laiškas. Šiek tiek geriau.';

  @override
  String get shareEdgeInviteCut => 'Aš gaunu dalį. Tu nuolaidą. Visiems gerai.';

  @override
  String get shareEdgeInviteFees => 'Mažesni mokesčiai. Tiek pat nuomonių.';

  @override
  String get shareEdgeInviteDog => 'Nuolaida tikra. Šuo abejingas.';

  @override
  String get balanceGoalShareMyLevel => 'Dalintis mano lygiu';

  @override
  String get goalCardCaps => 'Mano lygis';

  @override
  String get shareEdgeGoalNotFlex => 'Ne pasigyrimas. Tik lygis.';

  @override
  String get shareEdgeGoalUnimpressed => 'Sal patikrino. Vis dar nesužavėtas.';

  @override
  String get shareEdgeGoalNoRush => 'Po vieną lygį. Be skubos.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Niekas neklausė. Vis tiek dalinuosi.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal sako, kad tai niekis. Sako tai dažnai.';

  @override
  String get shareEdgeGoalOnPurpose => 'Lėtas kilimas. Tyčia.';

  @override
  String get shareEdgeGoalNoTrophy => 'Jokios taurės. Tik šuo ir lygis.';

  @override
  String get shareEdgeGoalYourTurn => 'Tavo eilė. Sal palauks.';

  @override
  String get receiveArrivesAsBitcoin => 'Gaunama kaip bitcoin';

  @override
  String get sendEmailNoLightning => 'El. paštas, Lightning adreso nėra';

  @override
  String get barNeedLightningAddress => 'Lightning adreso nėra';

  @override
  String get orderNoticePlacingPrediction => 'Pateikiama jūsų prognozė';

  @override
  String get orderNoticePlacingOrder => 'Pateikiamas jūsų pavedimas';

  @override
  String get orderNoticeWaitingMoney => 'Laukiame, kol atkeliaus jūsų pinigai';

  @override
  String get orderNoticeConverting => 'Keičiame jūsų dolerius';

  @override
  String get orderNoticeSettingUp => 'Nustatome jūsų paskyrą';

  @override
  String get orderNoticeSending => 'Siunčiame jūsų pavedimą';

  @override
  String get orderNoticeConfirming => 'Tikrinama su platforma';

  @override
  String get orderNoticePredictionPlaced => 'Prognozė pateikta';

  @override
  String get orderNoticeOrderPlaced => 'Pavedimas pateiktas';

  @override
  String get orderNoticePredictionNotPlaced => 'Prognozė nepateikta';

  @override
  String get orderNoticeOrderNotPlaced => 'Pavedimas nepateiktas';

  @override
  String get orderNoticeNotConfirmed => 'Dar nepatvirtinta';

  @override
  String get orderNoticeOpenToSee =>
      'Atidarykite Kute, kad pamatytumėte, kas nutiko.';

  @override
  String get orderNoticeProgressChannel => 'Vykdomi pavedimai';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Prognozės ar pavedimo eiga, kol Kute veikia fone.';

  @override
  String get orderNoticeResultChannel => 'Pavedimų rezultatai';

  @override
  String get orderNoticeResultChannelDescription =>
      'Ar prognozė arba pavedimas, pateikti Kute veikiant fone, pavyko.';

  @override
  String get predictionsInstant => 'Greitosios';

  @override
  String get categoryInstantLengths => '5 min. · 15 min. · 1 val. · 4 val.';

  @override
  String get categoryFiveMinuteMarkets => '5 minučių rinkos';

  @override
  String predictRoundNow(String time) {
    return 'Dabar · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Kainų dar nėra';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · laimėjimas $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset kils ar kris · $length';
  }

  @override
  String get standingPlacingPrediction => 'Teikiame tavo prognozę';

  @override
  String get standingPlacingOrder => 'Teikiame tavo pavedimą';

  @override
  String get standingPlacingInvestment => 'Teikiame tavo investiciją';

  @override
  String get standingPredictionPlaced => 'Prognozė pateikta';

  @override
  String get standingOrderPlaced => 'Pavedimas pateiktas';

  @override
  String get standingPredictionFailed =>
      'Tavo prognozė nepateikta. Pinigai yra Prognozėse, prieinami.';

  @override
  String get standingOrderFailed =>
      'Tavo pavedimas nepateiktas. Pinigai yra Investavime, prieinami.';

  @override
  String get standingPredictionCancelled =>
      'Atšaukta. Pinigai lieka Prognozėse, prieinami.';

  @override
  String get standingOrderCancelled =>
      'Atšaukta. Pinigai lieka Investavime, prieinami.';

  @override
  String standingPriceMoved(String price) {
    return 'Kaina pasikeitė į $price. Palieskite, kad pateiktumėte nauja kaina.';
  }

  @override
  String get standingStagePlacing => 'Teikiame';

  @override
  String get standingStageApproval => 'Reikia tavo patvirtinimo';

  @override
  String get activityDollarsYield => 'Dolerių grąža';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Taškas $current iš $total: bakstelėkite grafiką.';
  }

  @override
  String get chartHintFinishShape =>
      'Norėdami baigti, dar kartą bakstelėkite paskutinį tašką.';

  @override
  String get chartToolGroupChannels => 'Kanalai';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozicijos ir matavimas';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Visi įrankiai: $group';
  }

  @override
  String get chartLineWidth => 'Linijos storis';

  @override
  String get chartFillOpacity => 'Užpildas';

  @override
  String get chartDrawingLabels => 'Žymės';

  @override
  String get chartTextSize => 'Teksto dydis';

  @override
  String get chartFibLevels => 'Lygiai';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Tikslas $price  $change';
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
      other: '$count žvakių',
      few: '$count žvakės',
      one: '1 žvakė',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit nebuvo pateiktas.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss nebuvo pateiktas.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit ir stop-loss nebuvo pateikti.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Pateikta tik $placed iš $total pavedimų.';
  }

  @override
  String get hlAdvPartlyFilled => 'Pavedimas įvykdytas iš dalies';

  @override
  String get hlAdvStillOpen => 'Dar atviras';

  @override
  String get hlAdvRestStillOpen => 'Likusi pavedimo dalis dar atvira.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP pavedimas turi būti bent $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Jūsų TWAP pavedimas vykdomas $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Laiptinis pavedimas priima nuo $min iki $max pavedimų.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Pradžios ir pabaigos kainos turi skirtis.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Abi kainos turi būti žemiau dabartinės kainos.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Abi kainos turi būti aukščiau dabartinės kainos.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Šis stop-loss yra už numatomos likvidavimo kainos, todėl pozicija gali būti likviduota anksčiau.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Pavedimas įvykdytas, bet slankusis stop nebuvo pateiktas, nes nebuvo patvirtintas.';

  @override
  String get getAppBannerTitle => 'Atsisiųskite Kute programėlę';

  @override
  String get getAppBannerSubtitle => 'Yra iPhone ir Android įrenginiams';

  @override
  String get chartPriceScale => 'Kainų skalė';

  @override
  String get shareOpenInBrowserSafari =>
      'Šis puslapis atidarytas kitoje programėlėje. Kad galėtumėte naudoti Face ID ir išsaugoti piniginę, atidarykite jį „Safari“.';

  @override
  String get shareOpenInBrowserChrome =>
      'Šis puslapis atidarytas kitoje programėlėje. Kad galėtumėte naudoti prieigos raktą ir išsaugoti piniginę, atidarykite jį „Chrome“.';

  @override
  String get shareOpenInAppBody => 'Turite „Kute“ programėlę? Atidarykite ten.';

  @override
  String get shareOpenInApp => 'Atidaryti programėlėje';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Uždarymas su Ledger neatšaukia pozicijos stop ir take profit pavedimų: kiekvienam atšaukimui reikia jūsų Ledger. Atšaukite juos skiltyje Pavedimai, kad jie neuždarytų naujos pozicijos.';

  @override
  String get maxChoiceDollars => 'Doleriai';

  @override
  String get maxChoiceWallet => 'Doleriai ir Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Jūsų Bitcoin šiam pavedimui iškeičiamas į dolerius.';

  @override
  String get passkeyFoundTitleOne => 'Radome jūsų piniginę';

  @override
  String get passkeyFoundTitleMany => 'Radome jūsų pinigines';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Ji išsaugota naudojant $method. Atkurkite ją arba sukurkite naują piniginę.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Jos išsaugotos naudojant $method. Atkurkite vieną iš jų arba sukurkite naują piniginę.';
  }

  @override
  String get passkeyFoundRestore => 'Atkurti';

  @override
  String get passkeyFoundCreateNew => 'Sukurti naują piniginę';

  @override
  String get passkeyFoundFindOlder => 'Ieškoti senesnių piniginių';

  @override
  String get passkeyFoundFindNewer => 'Ieškoti naujesnių piniginių';

  @override
  String get passkeyReadyTitle => 'Sukurkite piniginę';

  @override
  String passkeyReadyBody(String method) {
    return '$method paruoštas. Sukurti piniginę naudojant jį?';
  }

  @override
  String get orderWaiting => 'Laukia';

  @override
  String positionCardStopChip(String price) {
    return 'Stop $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take-profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Pirkti $outcome · už $price ar mažiau';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Parduoti $outcome · už $price ar daugiau';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Dabar $now · įvykdoma už $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Įvykdoma už $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'pirkti už $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'parduoti už $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Dabar $now · $percent virš jūsų kainos';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Dabar $now · $percent žemiau jūsų kainos';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Dabar $now · jūsų kaina';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Praėjo $percent %';
  }

  @override
  String get orderScreenYourPrice => 'Jūsų kaina';

  @override
  String get orderScreenNow => 'Dabar';

  @override
  String orderScreenAbove(String percent) {
    return '$percent aukščiau';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent žemiau';
  }

  @override
  String get orderScreenFilledSoFar => 'Įvykdyta iki šiol';

  @override
  String get orderScreenChangePrice => 'Keisti kainą';

  @override
  String get orderScreenChangePriceSub => 'Vilkite savo kainos liniją grafike';

  @override
  String get orderScreenCancel => 'Atšaukti pavedimą';

  @override
  String get orderScreenEnded => 'Nebelaukia';

  @override
  String get webMovedTitle => '„Kute Money“ persikėlė';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return '„Kute Money“ dabar yra adresu $address. Ten prisijunkite naudodami $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return '„Kute Money“ dabar yra adresu $address. Užsirašykite savo 12 žodžių, tada ten prisijunkite su jais.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Atidaryti $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Jūsų prisijungimą naršyklė arba slaptažodžių tvarkyklė išsaugo kaip prieigos raktą. Išlaikykite šį prieigos raktą ir visada galėsite vėl prisijungti.';

  @override
  String get restoreUsePasskeyWeb => 'Naudoti prieigos raktą';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute nepavyko atkurti šios piniginės su jūsų prieigos raktu. Bandykite dar kartą.';
}
