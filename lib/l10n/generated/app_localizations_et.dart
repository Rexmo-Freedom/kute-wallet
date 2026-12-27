// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Sinu $amount on kontol Investeerimine. Vorm on taas tavalise 1x orderi jaoks.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Sinu $amount on Dollarites. Vorm on taas tavalise 1x orderi jaoks.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Sinu order jaotisest Täpsem on veel teel. Uue orderi saad esitada, kui see on lõpetatud.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Orderit ei esitatud. Raha on sinu investeerimissaldol.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'See order pole ainult vähendav, seega ei saa seda liigutada, kuni sinu positsioon siin kasutab finantsvõimendust või jagatud saldot. Tühista see ja esita ainult vähendav order.';

  @override
  String get slipLiqDependsOnShared =>
      'Sõltub teistest positsioonidest, mis seda saldot jagavad';

  @override
  String get slipLiqNoteTiers =>
      'Suured positsioonid likvideeritakse varem (platvormi tagatisastmed).';

  @override
  String get hlExpoReductionNoBracket =>
      'Seda positsiooni vähendav order saadetakse ainult vähendavana, seega ei saa sellel olla take profiti ega stop lossi. Eemalda need, et order esitada.';

  @override
  String get hlLeverageNotAvailable => 'Finantsvõimendus pole praegu saadaval.';

  @override
  String get hlExpoAboveOffer =>
      'See positsioon kasutab rohkem finantsvõimendust, kui siin pakutakse, seega saad seda ainult vähendada või sulgeda.';

  @override
  String get hlExpoCloseFirst =>
      'See positsioon kasutab finantsvõimendust või jagatud saldot. Sulge see enne vastaspoole avamist.';

  @override
  String get hlLeverageSettingGone =>
      'Positsiooni või ordereid, mille jaoks see order arvutati, enam pole. Vaata order uuesti üle.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Sinu positsioon sellel turul kasutab seadet $setting. Seda suurendatakse jaotises Täpsem.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Sinu avatud orderid sellel turul kasutavad seadet $setting. Uued orderid esitatakse siin jaotises Täpsem.';
  }

  @override
  String get slipLiqNotEstimated => 'Pole hinnatud';

  @override
  String get hlExpoCrossPosition =>
      'See positsioon kasutab jagatud saldot, seega saad seda siin ainult vähendada või sulgeda.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'See turg lubab finantsvõimendust kuni $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Jagatud saldo pole selle orderi jaoks saadaval.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Sinu positsioon sellel turul kasutab seadet $setting. Siinne order peab kasutama sama.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Sinu avatud orderid sellel turul kasutavad seadet $setting. Siinne order peab kasutama sama.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Selle turu finantsvõimendust ei õnnestunud kontrollida. Proovi hetke pärast uuesti.';

  @override
  String get hlLeverageSettingChecking =>
      'Kontrollin selle turu finantsvõimendust.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return '$leverage× juures kaotab umbes $pct% liikumine sinu vastu kogu summa.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Jagatud saldo korral võib kahjum sellel positsioonil viia ka ülejäänud raha sinu investeerimiskontolt, mitte ainult selle summa.';

  @override
  String get hlLeverageLockedPosition =>
      'Määratud sinu avatud positsiooniga sellel turul.';

  @override
  String get hlLeverageLockedOrders =>
      'Määratud sinu avatud orderitega sellel turul.';

  @override
  String get hlExpoLeveragedPosition =>
      'See positsioon kasutab finantsvõimendust, seega saad seda siin ainult vähendada või sulgeda.';

  @override
  String get webBiometricOfferBody =>
      'Järgmine kord ava Kute ilma PIN-koodi sisestamata. Sinu PIN-kood töötab endiselt.';

  @override
  String get webBiometricOfferFailed =>
      'Selles brauseris ei õnnestunud seda sisse lülitada. Sinu PIN-kood avab Kute endiselt.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Ava Kute $method abil';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Kasuta PIN-koodi asemel sama $method nagu oma rahakotil. Uut pääsuvõtit ei looda.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Kas salvestada selle brauseri jaoks pääsuvõti?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Selle sisselülitamisel salvestatakse sinu paroolihaldurisse selle brauseri jaoks pääsuvõti. See avab Kute ainult siin ja sinu PIN-kood töötab endiselt.';

  @override
  String get hlExpoNothingToReduce =>
      'Siin pole positsiooni, mida see tellimus saaks vähendada.';

  @override
  String get hlRejectNoAccount =>
      'Kauplemiseks pole veel raha. Lisa raha enne selle tellimuse esitamist.';

  @override
  String get hlExpoPositionUnknown =>
      'Sinu positsiooni sellel turul ei õnnestunud kontrollida. Proovi hetke pärast uuesti.';

  @override
  String get hlProtectStopBelowPrice =>
      'Seadke stop loss praegusest hinnast allapoole, muidu sulgeb see positsiooni kohe.';

  @override
  String get hlProtectStopAbovePrice =>
      'Seadke stop loss praegusest hinnast ülespoole, muidu sulgeb see positsiooni kohe.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Seadke take profit praegusest hinnast ülespoole, muidu sulgeb see positsiooni kohe.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Seadke take profit praegusest hinnast allapoole, muidu sulgeb see positsiooni kohe.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Seadke limiithind päästikhinnale või sellest allapoole.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Seadke limiithind päästikhinnale või sellest ülespoole.';

  @override
  String get hlProtectStopPastLiquidation =>
      'See stop on likvideerimishinnast kaugemal: positsioon likvideeritaks enne, kui see käivitub.';

  @override
  String get hlProtectLimitFillsNow =>
      'See hind on turuhinnast kaugemal: see täidetakse kohe, kõrgema taker-tasuga.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Kogu positsiooni sulgemine tühistab ka selle stop- ja take profit-orderid ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Tühistatud kaitseorderid';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Endiselt avatud kaitseorderid';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Selle stop- ja take profit-ordereid ei õnnestunud tühistada. Tühistage need Orderite all, et need ei sulgeks uut positsiooni.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Uus stop loss on esitatud, kuid vana ei õnnestunud tühistada. Tühistage see Orderite all.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Sellel positsioonil on juba stop loss hinnaga $price. Asendamisel tühistatakse vana alles siis, kui uus on esitatud.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Sellel positsioonil on juba stop lossi: $count. Asendamisel tühistatakse vanad alles siis, kui uus on esitatud.';
  }

  @override
  String get hlProtectReplaceStop => 'Asenda';

  @override
  String get hlProtectAddStop => 'Lisa veel üks';

  @override
  String get hlProtectCancelAllTitle => 'Kas tühistada kõik orderid?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'See tühistab kõik avatud orderid ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'See tühistab kõik avatud orderid ($count), sealhulgas positsiooni kaitsvad: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Tühistatakse ka teie Predictionsi orderid.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Alles $left / $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Täidetud $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Teie viimane trailing stop sellel turul pole veel kinnitatud. Kontrollige avatud ordereid. Teist orderit ei saadetud.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop hinnaga $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Kas tühistada see order?';

  @override
  String get totalBalance => 'Kogusaldo';

  @override
  String get or => 'või';

  @override
  String get recoverAccount => 'Taasta konto';

  @override
  String get recoverPickWalletOne => 'Kas taastada see rahakott?';

  @override
  String get recoverPickWalletMany => 'Vali taastatav rahakott';

  @override
  String get setPin => 'Määra PIN';

  @override
  String get unlock => 'Ava';

  @override
  String get exchange => 'Vahetus';

  @override
  String get pay => 'Maksa';

  @override
  String get home => 'Avaleht';

  @override
  String get analytics => 'Analüütika';

  @override
  String get currency => 'Valuuta';

  @override
  String get language => 'Keel';

  @override
  String get bitcoinUnit => 'Bitcoini ühik';

  @override
  String get deleteWallet => 'Kustuta rahakott';

  @override
  String get receiving => 'Vastuvõtmine';

  @override
  String get sending => 'Saatmine';

  @override
  String get portuguese => 'Portugali';

  @override
  String get english => 'Inglise';

  @override
  String get assets => 'Varad';

  @override
  String get comingSoon => 'Varsti tulemas';

  @override
  String get swap => 'Vaheta';

  @override
  String get receive => 'Võta vastu';

  @override
  String get fastest => 'Kiireim';

  @override
  String get paste => 'Kleebi';

  @override
  String get flash => 'Välk';

  @override
  String get sent => 'Saadetud';

  @override
  String get received => 'Saadud';

  @override
  String get fee => 'Tasu';

  @override
  String get allTransactions => 'Kõik tehingud';

  @override
  String get confirm => 'Kinnita';

  @override
  String get cancel => 'Tühista';

  @override
  String get yes => 'Jah';

  @override
  String get outgoing => 'Väljaminev';

  @override
  String get incoming => 'Sissetulev';

  @override
  String get multiple => 'Mitu';

  @override
  String get amount => 'Summa';

  @override
  String get type => 'Tüüp';

  @override
  String get invoice => 'Arve';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Rakenduse avamiseks tuvasta end';

  @override
  String get invalidAddress => 'Vigane aadress';

  @override
  String get transactionSent => 'Tehing saadetud';

  @override
  String get transactionReceived => 'Tehing saadud';

  @override
  String get unconfirmed => 'Kinnitamata';

  @override
  String get confirmed => 'Kinnitatud';

  @override
  String get unknown => 'Tundmatu';

  @override
  String get burn => 'Põleta';

  @override
  String get settings => 'Seaded';

  @override
  String get swaps => 'Vahetused';

  @override
  String get orderId => 'Tellimuse ID';

  @override
  String get receivedAt => 'Saadud';

  @override
  String get sendTransaction => 'Saada tehing';

  @override
  String get status => 'Olek';

  @override
  String get confirmations => 'Kinnitused';

  @override
  String get needed => 'Vajalik';

  @override
  String get processing => 'Töötlemisel';

  @override
  String get done => 'Valmis';

  @override
  String get error => 'Viga';

  @override
  String get details => 'Üksikasjad';

  @override
  String get days => 'Päevad';

  @override
  String get weeks => 'Nädalad';

  @override
  String get amountIsTooSmall => 'Summa on liiga väike';

  @override
  String get deleted => 'Kustutatud';

  @override
  String get delete => 'Kustuta';

  @override
  String get claimed => 'Kätte saadud';

  @override
  String get claim => 'Võta kätte';

  @override
  String get currentBalance => 'Praegune saldo';

  @override
  String get addressCopiedToClipboard => 'Aadress kopeeriti lõikelauale';

  @override
  String get refund => 'Tagasimakse';

  @override
  String get custom => 'Kohandatud';

  @override
  String get spending => 'Kulutamine';

  @override
  String get income => 'Tulu';

  @override
  String get words => 'sõna';

  @override
  String get word => 'Sõna';

  @override
  String get backupWallet => 'Varunda rahakott';

  @override
  String get verify => 'Kontrolli';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Valikud on valed. Proovi uuesti.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' täna';

  @override
  String get skip => 'Jäta vahele';

  @override
  String get send => 'Saada';

  @override
  String get change => 'vahetusraha';

  @override
  String get services => 'Teenused';

  @override
  String get wallets => 'Rahakotid';

  @override
  String get security => 'Turvalisus';

  @override
  String get logout => 'Logi välja';

  @override
  String get networkFee => 'Võrgutasu';

  @override
  String get failed => 'Ebaõnnestus';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get createWallet => 'Loo rahakott';

  @override
  String get dashboards => 'Töölauad';

  @override
  String get charts => 'Graafikud';

  @override
  String get history => 'ajalugu';

  @override
  String get transactionDetails => 'Tehingu üksikasjad';

  @override
  String get date => 'Kuupäev';

  @override
  String get pending => 'Ootel';

  @override
  String get origin => 'Päritolu';

  @override
  String get name => 'Nimi';

  @override
  String get completed => 'Lõpetatud';

  @override
  String get instant => 'Kohene';

  @override
  String get openSupportChat => 'Ava tugivestlus';

  @override
  String get paymentId => 'Makse ID';

  @override
  String get welcome => 'Tere,';

  @override
  String get dailyLimit => 'Päevalimiit';

  @override
  String get recover => 'Taasta';

  @override
  String get affiliate => 'Partner';

  @override
  String get share => 'Jaga';

  @override
  String get copy => 'Kopeeri';

  @override
  String get silver => 'Hõbe';

  @override
  String get gold => 'Kuld';

  @override
  String get registered => 'Registreeritud:';

  @override
  String get submit => 'Esita';

  @override
  String get affiliateCode => 'Partnerikood';

  @override
  String get close => 'Sulge';

  @override
  String get insufficientFunds => 'Ebapiisavad vahendid';

  @override
  String get waiting => 'Ootel';

  @override
  String get amounts => 'Summad';

  @override
  String get fees => 'Tasud';

  @override
  String get awaitingPayment => 'Ootab makset';

  @override
  String get about => 'Teave ';

  @override
  String get paymentReceived => 'Makse saadud';

  @override
  String get totalFees => 'Tasud kokku';

  @override
  String get confirmPin => 'Kinnita PIN';

  @override
  String get pinsDoNotMatch => 'PIN-koodid ei ühti';

  @override
  String get attemptsRemaining => 'katset jäänud';

  @override
  String get support => 'Tugi';

  @override
  String get price => 'Hind: ';

  @override
  String get register => 'Registreeru';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Kasutajanimi';

  @override
  String get payments => 'maksed';

  @override
  String get migrate => 'Migreeri';

  @override
  String get invalidInput => 'Vigane sisend';

  @override
  String get warning => 'Hoiatus';

  @override
  String get information => 'Teave';

  @override
  String get fromAsset => 'Lähtevara';

  @override
  String get toAsset => 'Sihtvara';

  @override
  String get providerFee => 'Teenusepakkuja tasu';

  @override
  String get networkFee2 => 'Võrgutasu';

  @override
  String get minAmount => 'Min summa';

  @override
  String get price2 => 'Hind';

  @override
  String get feeRate => 'Tasumäär';

  @override
  String get loading => 'Laadimine...';

  @override
  String get buy => 'Osta';

  @override
  String get sell => 'Müü';

  @override
  String get deposit => 'Sissemakse';

  @override
  String get serviceFee => 'Teenustasu';

  @override
  String get store => 'Pood';

  @override
  String get paymentStatus => 'Makse olek';

  @override
  String get paid => 'Makstud';

  @override
  String get asset => 'Vara';

  @override
  String get recipient => 'Saaja';

  @override
  String get confirmation => 'Kinnitus';

  @override
  String get transactionId => 'Tehingu ID';

  @override
  String get copied => 'Kopeeritud';

  @override
  String get blocks => 'plokki';

  @override
  String get purchase => 'Ost';

  @override
  String get purchaseBitcoin => 'Osta Bitcoini';

  @override
  String get next => 'Edasi';

  @override
  String get accounts => 'Kontod';

  @override
  String get searchAction => 'Otsi';

  @override
  String get all => 'KÕIK';

  @override
  String get confirmTransaction => 'Kinnita tehing';

  @override
  String get syncing => 'Sünkroonimine';

  @override
  String get online => 'Võrgus';

  @override
  String get offline => 'Võrguühenduseta';

  @override
  String get transactions => 'Tehingud';

  @override
  String get optional => '(Valikuline)';

  @override
  String get recipientAddress => 'Saaja aadress';

  @override
  String get variation => 'Muutus';

  @override
  String get chatWithSupport => 'Vestle toega';

  @override
  String get id => 'ID';

  @override
  String get from => 'Kellelt';

  @override
  String get to => 'Kellele';

  @override
  String get paymentMethod => 'Makseviis';

  @override
  String get provider => 'Teenusepakkuja';

  @override
  String get sync => 'Sünkrooni';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get amountUseMaximum => 'Kasuta maksimumi';

  @override
  String get serviceFee2 => 'Teenustasu';

  @override
  String get backupCompleted => 'Varundus lõpetatud';

  @override
  String get waitingForDeposit => 'Ootab sissemakset';

  @override
  String get refundInProgress => 'Tagasimakse käib';

  @override
  String get shift => 'Vahetus';

  @override
  String get expiresAt => 'Aegub';

  @override
  String get coin => 'Münt';

  @override
  String get network => 'Võrk';

  @override
  String get address => 'Aadress';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Võrgutasu USD';

  @override
  String get save => 'Salvesta';

  @override
  String get copiedToClipboard => 'Kopeeriti lõikelauale';

  @override
  String get expired => 'Aegunud';

  @override
  String get receiveAddress => 'Vastuvõtuaadress';

  @override
  String get mandatory => '(Kohustuslik)';

  @override
  String get refreshing => 'Värskendamine';

  @override
  String get release => 'Vabasta';

  @override
  String get insufficientBalance => 'Ebapiisav saldo';

  @override
  String get welcomeBack => 'Tere tulemast tagasi';

  @override
  String get forgotPin2 => 'Unustasid PIN-i?';

  @override
  String get biometricUnlock => 'Biomeetriline avamine';

  @override
  String get createAPin => 'Loo PIN';

  @override
  String get confirmYourPin => 'Kinnita oma PIN';

  @override
  String get depositAddress => 'Sissemakse aadress';

  @override
  String get rate => 'Kurss';

  @override
  String get marketData => 'Turuandmed';

  @override
  String get swapInitiated => 'Vahetus alustatud';

  @override
  String get reverse => 'Pööra';

  @override
  String get refunded => 'Tagastatud';

  @override
  String get comment => 'Kommentaar';

  @override
  String get pleaseEnterAValidAmount => 'Sisesta kehtiv summa';

  @override
  String get usernameUpdatedSuccessfully => 'Kasutajanimi uuendatud!';

  @override
  String get editUsername => 'Muuda kasutajanime';

  @override
  String get editLightningAddress => 'Muuda Lightning-aadressi';

  @override
  String get pleaseEnterAUsername => 'Sisesta kasutajanimi.';

  @override
  String get saveChanges => 'Salvesta muudatused';

  @override
  String get usernameAlreadyExists => 'Kasutajanimi on juba olemas';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Tekkis viga. Proovi uuesti.';

  @override
  String get paymentPending => 'Makse ootel';

  @override
  String get expires => 'Aegub';

  @override
  String get description => 'Kirjeldus';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Makse räsi';

  @override
  String get sendTx => 'Saada TX';

  @override
  String get verifyBackup => 'Kontrolli varukoopiat';

  @override
  String get slow => 'Aeglane';

  @override
  String get fast => 'Kiire';

  @override
  String get edit => 'Muuda';

  @override
  String get transactionIdCopied => 'Tehingu ID kopeeritud';

  @override
  String get quoting => 'Hinnapakkumine';

  @override
  String get valuation => 'Väärtus';

  @override
  String get allocation => 'Jaotus';

  @override
  String get checking => 'Kontrollimine...';

  @override
  String get comingSoon2 => 'Varsti tulemas';

  @override
  String get sendTo => 'Saada';

  @override
  String get quoteExpired => 'Hinnapakkumine aegus';

  @override
  String get account => 'Konto';

  @override
  String get actionRequired => 'Tegevus vajalik';

  @override
  String get activeWallet => 'Aktiivne rahakott';

  @override
  String get activity => 'Tegevused';

  @override
  String get addressCopied => 'Aadress kopeeritud';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Aadressid ei ühti! Sinu Jade\'i aadress ei ühti.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Aadressid ei ühti! Sinu Ledgeri aadress ei ühti.';

  @override
  String get addressVerifiedOnJade => 'Aadress Jade\'is kontrollitud';

  @override
  String get addressVerifiedOnLedger => 'Aadress Ledgeris kontrollitud';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Kui seade on tehingu allkirjastanud, skanni selle kuvatud allkirjastatud QR-kood.';

  @override
  String get appPin => 'Rakenduse PIN';

  @override
  String get appearance => 'Välimus';

  @override
  String get available => 'Saadaval';

  @override
  String get avg => 'Kesk';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Tagasi';

  @override
  String get bitcoinAddress => 'Bitcoini aadress';

  @override
  String get bitcoinNetwork => 'Bitcoini võrk';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning ja Spark';

  @override
  String get blockHeight => 'Ploki kõrgus';

  @override
  String get buys => 'Ostud';

  @override
  String get changeUnlockCode => 'Muuda avamiskoodi';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Vali, millised rahakotid aruandesse lisada.';

  @override
  String get claimDeposit => 'Võta sissemakse kätte';

  @override
  String get clear => 'Tühjenda';

  @override
  String get confirmClaim => 'Kinnita kättesaamine';

  @override
  String get connectSign => 'Ühenda ja allkirjasta';

  @override
  String get continueLabel => 'Jätka';

  @override
  String get createdAt => 'Loodud';

  @override
  String get creatingWallet => 'Rahakoti loomine...';

  @override
  String get currentWallet => 'Praegune rahakott';

  @override
  String get darkMode => 'Tume režiim';

  @override
  String get deselectAll => 'Tühista kõik valikud';

  @override
  String get destinationNetwork => 'Sihtvõrk';

  @override
  String get displayCurrency => 'Kuvatav valuuta';

  @override
  String get electrumNode => 'Bitcoini server';

  @override
  String get encrypted => 'Krüpteeritud';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Veendu, et sõlm on aktiivne. Vale sõlm võib näidata valet saldot.';

  @override
  String get enterAmount => 'Sisesta summa.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Sisesta $assetCode aadress';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Sisesta PIN Jade\'i seadmes...';

  @override
  String get errorLoadingUtxos => 'Münte ei õnnestunud laadida';

  @override
  String get errorLoadingData => 'Andmete laadimine ebaõnnestus';

  @override
  String get errorLoadingPriceData => 'Hinnaandmete laadimine ebaõnnestus';

  @override
  String get export => 'Ekspordi';

  @override
  String get exportPeriod => 'Periood';

  @override
  String get exportPeriodAllTime => 'Kogu aeg';

  @override
  String get exportPeriodThisYear => 'See aasta';

  @override
  String get exportPeriodLastYear => 'Eelmine aasta';

  @override
  String get exportPeriodLast90Days => 'Viimased 90 päeva';

  @override
  String get exportOrientationOnly =>
      'See aruanne on ainult isiklikuks ülevaateks. See ei ole maksudokument ja võib olla puudulik või ebatäpne.';

  @override
  String get exportActivitySubtitle =>
      'PDF-aruanne või CSV-tabel sinu rahakoti, Investeerimise ja Ennustuste tegevustest';

  @override
  String get exportTransactionsSheetTitle => 'Ekspordi tehingud';

  @override
  String get exported => 'Eksporditud';

  @override
  String get failedToGetAddress => 'Aadressi ei õnnestunud saada';

  @override
  String get failedToLoadUtxos => 'Münte ei õnnestunud laadida';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Kiirem on kallim. Aeglasem on odavam, kuid võtab kauem aega.';

  @override
  String get feeRate2 => 'Tasumäär';

  @override
  String get hlMarketInvestCta => 'Investeeri';

  @override
  String get financials => 'Finantsandmed';

  @override
  String get createAccount => 'Loo konto';

  @override
  String get startTaglineLead => 'Muutus algab ';

  @override
  String get startTaglineAccent => 'sinust.';

  @override
  String get goBack => 'Mine tagasi';

  @override
  String get gotIt => 'Selge';

  @override
  String get howItWorks2 => 'Kuidas see töötab';

  @override
  String get importSignedFile => 'Impordi allkirjastatud fail';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Impordi allkirjastatud fail SD-kaardilt tagasi.';

  @override
  String get incorrectPin => 'Vale PIN';

  @override
  String get inputsOutputs => 'Sisendid / väljundid';

  @override
  String get insufficientBalanceForFees => 'Saldost ei piisa tasude jaoks';

  @override
  String get invalidAddressOrAmount => 'Vigane aadress või summa';

  @override
  String get liquidity => 'LIKVIIDSUS';

  @override
  String get lastUpdated => 'Viimati uuendatud';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Viimane katse. Rahakott kustutatakse.';

  @override
  String get lightMode => 'Hele režiim';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Laadi fail allkirjastamisseadmesse ja kinnita tehing.';

  @override
  String get mustBe6Digits => 'Peab olema 6 numbrit';

  @override
  String get netFlow => 'Netovoog';

  @override
  String get networkSpeed => 'Võrgu kiirus';

  @override
  String get feeEstimateUnavailable =>
      'Tasu hinnang pole saadaval. Proovi uuesti või määra kohandatud tasu.';

  @override
  String get feeRatesStale =>
      'Reaalajas tasumäärad pole praegu saadaval. Need on hiljutised hinnangud.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Täpsem';

  @override
  String customFeeActive(String rate) {
    return 'Kohandatud tasu: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count münti valitud',
      one: '1 münt valitud',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Saata';

  @override
  String get coinSelectionEstimatedFee => 'Hinnanguline tasu';

  @override
  String get coinSelectionEnough => 'Piisab makse ja võrgutasu katmiseks.';

  @override
  String get coinSelectionNotEnough => 'Veel ei piisa. Vali rohkem münte.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automaatne valik valib mündid sinu eest.';

  @override
  String get coinSelectionDrainHint =>
      'Iga valitud münt saadetakse täies ulatuses.';

  @override
  String get noUtxosAvailable => 'Münte pole saadaval';

  @override
  String get noActiveWalletFound => 'Aktiivset rahakotti ei leitud.';

  @override
  String get noPriceDataForThisRange => 'Selle vahemiku hinnaandmed puuduvad';

  @override
  String get noResults => 'Tulemusi pole';

  @override
  String get noTransactionSelected => 'Tehingut pole valitud';

  @override
  String get noTransactionsToExport => 'Pole tehinguid, mida eksportida';

  @override
  String get noWalletSelected => 'Rahakotti pole valitud';

  @override
  String get nodeId => 'Sõlme ID';

  @override
  String get notAvailable => 'Pole saadaval';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Lubatud on ainult väiketähed, numbrid ja \"._-\".';

  @override
  String get out => 'Välja';

  @override
  String get overview => 'Ülevaade';

  @override
  String get pasteSignedTransactionHere =>
      'Kleebi allkirjastatud tehing siia...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Kleebi allkirjastatud tehing allpool ja esita.';

  @override
  String get pleaseEnterAWalletName => 'Sisesta rahakoti nimi';

  @override
  String get pleaseEnterAnAddress => 'Sisesta aadress.';

  @override
  String get pleaseSetUpYourPinFirst => 'Seadista esmalt oma PIN';

  @override
  String get popular => 'Populaarne';

  @override
  String get preferences => 'Eelistused';

  @override
  String get preimage => 'Eelkujutis';

  @override
  String get private => 'Privaatne';

  @override
  String get receiveBitcoin => 'Võta Bitcoini vastu';

  @override
  String get refunding => 'Tagastamine';

  @override
  String get refundingDeposit => 'Sissemakse tagastamine';

  @override
  String get rename => 'Nimeta ümber';

  @override
  String get renameWallet => 'Nimeta rahakott ümber';

  @override
  String get requirements => 'Nõuded:';

  @override
  String get scan => 'Skanni';

  @override
  String get scanSignedQr => 'Skanni allkirjastatud QR';

  @override
  String get seeAll => 'Näita kõiki';

  @override
  String get selectAll => 'Vali kõik';

  @override
  String get selectADateRange => 'Vali kuupäevavahemik.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Vali igale positsioonile õige sõna';

  @override
  String get sells => 'Müügid';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Allkirjastatud tehing ei ühti originaaliga. Edastamine katkestati turvalisuse huvides.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Näita seda QR-koodi allkirjastamisseadmele ja lase sellel kõik kaadrid skannida.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Allkirjasta tehing oma välise tööriista või seadmega.';

  @override
  String get sparkTransfer => 'Spark-ülekanne';

  @override
  String get split => 'Jaota';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Ühendamiseks puuduta allpool. Vajadusel palutakse sul avada Bitcoini rakendus.';

  @override
  String get technicalDetails => 'Tehnilised üksikasjad';

  @override
  String get timestamp => 'Ajatempel';

  @override
  String get total => 'Kokku';

  @override
  String get totalFee => 'Tasu kokku';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount saadaval';
  }

  @override
  String get trackAddress => 'Jälgi aadressi';

  @override
  String get trading => 'Investeerimine';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Lülita Jade sisse ja luba Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Kättesaamata sissemakse';

  @override
  String get verifyYourBackup => 'Kontrolli oma varukoopiat';

  @override
  String get verifyOnJade => 'Kontrolli Jade\'is';

  @override
  String get verifyOnLedger => 'Kontrolli Ledgeris';

  @override
  String get verifying => 'Kontrollimine...';

  @override
  String get viewInMempool => 'Vaata Mempoolis';

  @override
  String get viewOnSparkScan => 'Vaata Spark Scanis';

  @override
  String get volume => 'Maht';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Rahakott loodud';

  @override
  String get walletName => 'Rahakoti nimi';

  @override
  String get watchOnly => 'Ainult vaatamiseks';

  @override
  String get withdraw => 'Võta välja';

  @override
  String get youReceive => 'Sa saad';

  @override
  String get youSend => 'Sa saadad';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Ennustused';

  @override
  String get enterPinToContinue => 'Jätkamiseks sisesta PIN';

  @override
  String get verifyYourIdentity => 'Kinnita oma isik';

  @override
  String get restoreSecretsTitle => 'Taasta oma rahakotid selles telefonis';

  @override
  String get restoreSecretsBody =>
      'Sinu turvalisuse huvides jääb rahakoti võti vanasse telefoni, seega ei liikunud see koos sinu andmetega. Siin jätkamiseks taasta iga rahakott.';

  @override
  String get restoreNeedsRecovery => 'Vajab taastamist';

  @override
  String get restoreWalletRestored => 'Taastatud';

  @override
  String get restoreEnterPhrase => 'Sisesta taastefraas';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Need sõnad ühtivad rahakotiga $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Need sõnad kuuluvad teisele rahakotile. Kontrolli neid ja proovi uuesti.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Rahakotil $walletName pole salvestatud kontrolli. Nende sõnadega on Bitcoini võrgus $amount. Kas kasutada neid selle rahakoti jaoks?';
  }

  @override
  String get restoreBalanceUnknown => 'teadmata summa';

  @override
  String get restoreAddAsNewWallet => 'Lisa uue rahakotina';

  @override
  String get restoreUseLegacyCopy => 'Kasuta salvestatud taastekoopiat';

  @override
  String restoreUsePasskey(String account) {
    return 'Kasuta: $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute ei saanud seda rahakotti taastada ($account). Proovi uuesti.';
  }

  @override
  String get restoreUsePhraseInstead => 'Kasuta hoopis oma 12 sõna';

  @override
  String get restoreStartFresh => 'Alusta otsast';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Sisesta $word, et eemaldada sellest telefonist kõik rahakotid.';
  }

  @override
  String get restoreStartFreshWord => 'KUSTUTA';

  @override
  String get restoreWalletsAction => 'Taasta rahakotid';

  @override
  String get seedUnavailableBanner =>
      'See rahakott tuleb selles telefonis taastada.';

  @override
  String get seedUnavailableAction => 'Taasta';

  @override
  String get storageUnavailableTitle =>
      'Kute ei pääse praegu sinu telefoni turvalisse salvestusruumi.';

  @override
  String get storageUnavailableBody =>
      'Sinu rahakotid on turvas. Proovi hetke pärast uuesti.';

  @override
  String get storageUnavailableRetry => 'Proovi uuesti';

  @override
  String get pinSheetLocked =>
      'Liiga palju valesid PIN-e. Kute on praegu lukus.';

  @override
  String get changePinBlocked =>
      'Kute ei saa sinu PIN-i muuta, kuni üht rahakotti ei saa lugeda. Proovi hiljem uuesti.';

  @override
  String get backupDoneDeviceBound =>
      'Oma 12 sõnaga taastad selle rahakoti uues telefonis. Telefoni varukoopiad ja ülekanded ei kanna rahakoti võtit üle.';

  @override
  String get walletsShowQr => 'Näita QR-koodi';

  @override
  String get seedHiddenWhileRecording =>
      'Sinu taastefraas on peidetud, kuni ekraani salvestatakse.';

  @override
  String get seedScreenshotWarning =>
      'Tegid taastefraasist ekraanipildi. Rahakoti turvalisuse huvides kustuta see oma fotode hulgast.';

  @override
  String lockedForTime(String time) {
    return 'Lukus veel $time';
  }

  @override
  String get customFee => 'Kohandatud tasu';

  @override
  String get setLabel => 'Määra';

  @override
  String get standard => 'Tavaline';

  @override
  String get sendRouteDetails => 'Marsruudi üksikasjad';

  @override
  String get sendRouteDetailsSubtitle => 'Kes raha liigutab ja kuhu see läheb';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset võrgus $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Millises võrgus see aadress on?';

  @override
  String get sendTapToChoose => 'Puuduta valimiseks';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'See rahakott saab saata ainult Bitcoini.';

  @override
  String get sendWhereTo => 'Kuhu?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Võrgutasu: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Seda koodi saab maksta ainult kulutusrahakotist.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'See aadress on teises võrgus. Vali järgmisena, millises.';

  @override
  String get hwUnsignedTransactionCopied => 'Allkirjastamata tehing kopeeritud';

  @override
  String get hwApproveOnLedger => 'Kinnita oma Ledgeris';

  @override
  String get hwApproveOnJade => 'Kinnita oma Jade\'is';

  @override
  String get hwOtherWaysToSign => 'Muud allkirjastamise viisid';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Salvesta allkirjastamata tehingu fail SD-kaardile või seadme mällu.';

  @override
  String get hwSaveUnsignedTransaction => 'Salvesta allkirjastamata tehing';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopeeri allkirjastamata tehing ja kleebi see oma allkirjastamistööriista.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopeeri allkirjastamata tehing';

  @override
  String get hwNerdFormat => 'Vorming';

  @override
  String get hwNerdSize => 'Suurus';

  @override
  String hwNerdBytes(String count) {
    return '$count baiti';
  }

  @override
  String get hwNerdFingerprint => 'Rahakoti sõrmejälg';

  @override
  String get hwNerdUnsignedTransaction => 'Allkirjastamata tehing';

  @override
  String get qrHavingTroubleScanning => 'Skannimisega on probleeme?';

  @override
  String get qrCouldNotBuild => 'Selle tehingu QR-koodi ei õnnestunud luua.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'See tehing on ühe QR-koodi jaoks liiga suur. Lülitu animeeritud režiimile ja allkirjastamisseade skannib kõik $count kaadrit ise.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'See tehing on ühe QR-koodi jaoks liiga suur. Kasuta animeeritud režiimi.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Järgmisena kinnitad selle oma seadmes';

  @override
  String get sendPreparingTransaction => 'Tehingu ettevalmistamine…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-makse';

  @override
  String get sendDetectedLightningAddress => 'Lightning-aadress';

  @override
  String get sendVerifiedByBranta => 'Branta kinnitatud';

  @override
  String get sendBrantaTampered =>
      'Branta teatab, et see aadress on välja vahetatud. Kontrolli seda saajaga enne saatmist.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoini aadress';

  @override
  String get sendDetectedSpendingWalletAddress => 'Kulutusrahakoti aadress';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereumi tüüpi aadress';

  @override
  String get sendDetectedSolanaAddress => 'Solana aadress';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet on nüüd sinu teiste rahakottide hulgas.';
  }

  @override
  String get sendCouldNotSend =>
      'Saatmine ebaõnnestus. Sinu rahakotist ei lahkunud midagi.';

  @override
  String get sendCouldNotComplete =>
      'Seda saatmist ei õnnestunud lõpule viia. Kontrolli enne uut katset oma tegevusi.';

  @override
  String get sendCouldNotEstimateFee =>
      'Tasu ei õnnestunud hinnata. Proovi uuesti.';

  @override
  String get sendCouldNotPrepare =>
      'Seda makset ei õnnestunud ette valmistada. Kontrolli summat ja aadressi ning proovi uuesti.';

  @override
  String get scanCouldNotRead =>
      'Seda koodi ei õnnestunud lugeda. Proovi uuesti.';

  @override
  String get scanSecretRefused =>
      'See kood näib olevat taastefraas või privaatvõti, mitte aadress. Hoia see privaatsena.';

  @override
  String get walletImportCouldNotImport =>
      'Seda rahakotti ei õnnestunud importida. Proovi uuesti.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Seda väljamakset ei õnnestunud kätte saada. Proovi uuesti.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Seda faili ei õnnestunud lugeda. Vali allkirjastatud tehingu fail ja proovi uuesti.';

  @override
  String get hwCouldNotSignWithJade =>
      'Jade\'iga ei õnnestunud allkirjastada. Kontrolli seadet ja proovi uuesti.';

  @override
  String get jadeErrorWrongDevice =>
      'See Jade ei ole selle rahakotiga seotud. Midagi ei allkirjastatud. Ühenda seotud Jade või seo see uuesti, uuendades rahakoti peasõrmejälge.';

  @override
  String get medium => 'Keskmine';

  @override
  String get claimFeeWarning => 'Tasu on üle poole sissemakse väärtusest';

  @override
  String get claimFeeExceedsDeposit => 'Tasu ületab sissemakse väärtuse';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Üles';

  @override
  String get downLabel => 'Alla';

  @override
  String get backUpBannerTitle => 'Varunda oma rahakott';

  @override
  String get backUpBannerSubtitle => 'Juhuks, kui kaotad telefoni';

  @override
  String get backUpBannerAction => 'Varunda';

  @override
  String get cancelOrder => 'Tühista tellimus';

  @override
  String get requestRefund => 'Taotle tagasimakset';

  @override
  String get unspent => 'KULUTAMATA';

  @override
  String get scanQrCode => 'Skanni QR-kood';

  @override
  String get importFile => 'Impordi fail';

  @override
  String get confirmImport => 'Kinnita import';

  @override
  String get openBitcoinApp => 'Ava Bitcoini rakendus';

  @override
  String get addWallet => 'Lisa konto';

  @override
  String get recoveryPhrase => 'Taastefraas';

  @override
  String get qrError => 'QR-viga';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Meetod';

  @override
  String get payout => 'Väljamakse';

  @override
  String get maxSlippage => 'Max libisemine';

  @override
  String get tapToRetry => 'Puuduta uuesti proovimiseks';

  @override
  String get resolved => 'Lahendatud';

  @override
  String get bid => 'Ost';

  @override
  String get ask => 'Müük';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Viga: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Sinu Ledger on ühendatud, kuid Bitcoini rakendus pole veel avatud.\\n\\nAva Ledgeri seadmes Bitcoini rakendus ja puuduta Proovi uuesti.';

  @override
  String get selectWalletType => 'Vali rahakoti tüüp';

  @override
  String get chooseDeviceForXpub => 'Vali seade, mis selle xpubi lõi';

  @override
  String connectViaBluetooth(String device) {
    return 'Ühenda $device Bluetoothi kaudu';
  }

  @override
  String get scanBitcoinAddressQr => 'Skanni Bitcoini aadressi QR-kood';

  @override
  String get findBitcoinAddressToTrack =>
      'Leia Bitcoini aadress, mida soovid jälgida.';

  @override
  String get tapToScanQrCode => 'QR-koodi skannimiseks puuduta allpool.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Kleebi Bitcoini aadress lõikelaualt';

  @override
  String get searchPredictions => 'Otsi ennustusi...';

  @override
  String get labelOptional => 'Silt (valikuline)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Ühenda Jade';

  @override
  String get connectLedger => 'Ühenda Ledger';

  @override
  String get target => 'Siht';

  @override
  String get attention => 'Tähelepanu';

  @override
  String get sdCard => 'SD-kaart';

  @override
  String get utxoDust => 'Tolm';

  @override
  String get coinMapAgeTitle => 'Vanus';

  @override
  String get coinMapAgeDay => 'Alla päeva';

  @override
  String get coinMapAgeMonth => 'Alla kuu';

  @override
  String get coinMapAgeYear => 'Alla aasta';

  @override
  String get coinMapAgeOlder => 'Üle aasta';

  @override
  String coinMapDustLegend(String sats) {
    return 'Tolm alla $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Tolmumündid';

  @override
  String get coinMapSmallCoins => 'Väiksemad mündid';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count t';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count p';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count k';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count a';
  }

  @override
  String get pinsDoNotMatchRetry => 'See ei ühtinud. Sisesta uuesti.';

  @override
  String get referrerFriendInvitedYou => 'Sõber kutsus sind';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Kutsu veel $count sõpra, et teenida $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Ühenda oma seade uuesti';

  @override
  String get restoreAddAddressAgainRow => 'Lisa aadress uuesti';

  @override
  String get restoreImportWalletAgainRow => 'Impordi rahakott uuesti';

  @override
  String removeWalletTitle(String name) {
    return 'Kas eemaldada $name sellest telefonist?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Sinu bitcoin jääb sinu seadmesse. Saad selle igal ajal uuesti lisada.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute lõpetab selle rahakoti näitamise. Midagi ei kulutata ega liigutata.';

  @override
  String get removeWalletTrackedBody =>
      'Kute lõpetab selle aadressi jälgimise. Midagi ei kulutata ega liigutata.';

  @override
  String get removeWalletHotBody =>
      'Selle saad tagasi ainult taastefraasiga. Veendu, et see on sul üles kirjutatud.';

  @override
  String get removeWalletPasskeyBody =>
      'Saad selle hiljem tagasi lisada kontoga, millega selle lõid.';

  @override
  String get removeWalletAction => 'Eemalda';

  @override
  String get forgotPinTitle => 'Unustasid PIN-i?';

  @override
  String get forgotPinBody => 'Lisa see tagasi pääsuvõtme või oma 12 sõnaga.';

  @override
  String get forgotPinAction => 'Eemalda ja alusta otsast';

  @override
  String get walletTypeHardware => 'Riistvararahakott';

  @override
  String get walletTypeViewOnly => 'Ainult vaatamiseks';

  @override
  String get walletTypeTracked => 'Jälgitav aadress';

  @override
  String get walletTypeBitcoin => 'Bitcoini rahakott';

  @override
  String get walletTypeKute => 'Kute rahakott';

  @override
  String get walletPublicKey => 'Rahakoti avalik võti';

  @override
  String get walletPublicKeyShowFull => 'Näita kogu võtit';

  @override
  String get sparkRecoveryNote =>
      'Spark on kiire kiht Bitcoini peal, kus Kute hoiab sinu saldot. Ainult sina kontrollid seda. Tavaline Bitcoini rahakott ei näita nende sõnadega seda saldot. Taasta need rahakotis, mis toetab Sparki, näiteks Kute, Wallet of Satoshi või Breezi Glow.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Ära jaga neid sõnu kunagi. Igaüks, kellel need on, saab võtta kõik selles rahakotis.';

  @override
  String get viewOnlyWalletTitle => 'Ainult vaatamiseks rahakott';

  @override
  String get seedWordsViewOnlyNote =>
      'See rahakott on ainult vaatamiseks. Selle võtmed pole selles telefonis, seega pole taastefraasi, mida näidata.';

  @override
  String get exportCollectingActivity => 'Sinu tegevuste kogumine';

  @override
  String get exportBuildingReport => 'Aruande koostamine';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle => 'Toe teave ja tehnilised valikud';

  @override
  String get settingsServerDefault => 'Vaikimisi';

  @override
  String get settingsServerCustom => 'Kohandatud';

  @override
  String get settingsServerCustomSubtitle => 'Sinu enda server';

  @override
  String get settingsMoreServers => 'Rohkem servereid';

  @override
  String get settingsServerAddress => 'Serveri aadress';

  @override
  String get settingsServerAddressExample =>
      'Näiteks electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Sisesta serveri aadress kujul electrum.example.com:50002 või https-aadress.';

  @override
  String get importScanQrDescription => 'Skanni seadmes kuvatud QR-kood';

  @override
  String get importFileDescription => 'Laadi seadme eksporditud fail';

  @override
  String get importPasteDescription => 'Kleebi võti siia';

  @override
  String get importPasteHint => 'Kleebi oma seadme avalik võti';

  @override
  String get importKeyLooksGood => 'Tundub korras';

  @override
  String get importCustomPath => 'Kohandatud';

  @override
  String get importWhereIsQr => 'Kust ma QR-koodi leian?';

  @override
  String get scannerKeepInFrame => 'Hoia kood kaadris';

  @override
  String get trackAddressPasteHint => 'Kleebi Bitcoini aadress';

  @override
  String get trackAddressWatchOnlyNote =>
      'Saad seda aadressi jälgida, kuid sellest saata ei saa.';

  @override
  String get trackAddressHeroTitle => 'Jälgi Bitcoini aadressi';

  @override
  String get trackAddressHeroSubtitle =>
      'Vaata selle saldot ja tegevusi Kute\'is.';

  @override
  String get settingsBackupAndRecovery => 'Varundus ja taastamine';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Vaata oma taastefraasi';

  @override
  String get recoveryPhraseCopied =>
      'Taastefraas kopeeritud. Lõikelaud tühjeneb 60 sekundi pärast.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Rahakoti $walletName taastefraasi ei õnnestunud näidata. Proovi uuesti.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Taastefraasi ei õnnestunud laadida. Proovi uuesti.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Taastefraasi nägemiseks sisesta PIN';

  @override
  String get recoveryPhraseInvalid =>
      'Need sõnad ei moodusta kehtivat taastefraasi. Kontrolli iga sõna ja proovi uuesti.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Rahakoti taastamiseks sisesta taastefraas.';

  @override
  String get recoveryPhraseSectionLabel => 'Taastefraas';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Sinu rahakotti ei leitud. Proovi uuesti või logi sisse oma 12 sõnaga.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Seda rahakotti ei õnnestunud avada. Proovi uuesti või logi sisse oma 12 sõnaga.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Rahakotti ei leitud. Logi hoopis sisse oma 12 sõnaga.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Ava: $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Seadista oma rahakott';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute kaitseb sinu rahakotti meetodiga $method. Midagi pole vaja üles kirjutada.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Kasuta: $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Sinu sisselogimine on salvestatud ($account). Hoia see konto alles ja pääsed uues telefonis tagasi.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple\'i konto';

  @override
  String get passkeyChoiceGoogleAccount => 'Google\'i konto';

  @override
  String get passkeyChoiceCancelled =>
      'Seadistamine tühistati. Midagi ei loodud.';

  @override
  String get passkeyBackupSyncing => 'Varukoopia sünkroonimine…';

  @override
  String get passkeyFinishBackupTitle => 'Lõpeta selle rahakoti salvestamine';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Salvestab nime, mitte privaatvõtmeid';

  @override
  String get passkeyFinishBackupBody =>
      'Kinnita oma pääsuvõtmega, et salvestada selle rahakoti nimi ja uus telefon selle leiaks. Sinu privaatvõtmeid ei jagata kunagi.';

  @override
  String get passkeyFinishBackupFailed =>
      'Selle rahakoti nime ei õnnestunud salvestada. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get passkeyCreateNewTitle => 'Pääsuvõtit ei leitud';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Midagi ei loodud. Kas luua sellele rahakotile uus pääsuvõti $method abil?';
  }

  @override
  String get passkeyCreateNewAction => 'Loo uus pääsuvõti';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Meetodit $method ei õnnestunud seadistada. Sinu rahakott loodi hoopis taastesõnadega.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'sõrmejälg';

  @override
  String get biometricFaceUnlock => 'näoga avamine';

  @override
  String get confirmationAddressTracked => 'Aadress lisatud';

  @override
  String get errorCopyCreateWallet =>
      'Rahakotti ei õnnestunud luua. Proovi uuesti.';

  @override
  String get errorCopySetPin =>
      'PIN-i ei õnnestunud salvestada. Proovi uuesti.';

  @override
  String get errorCopyUnlock => 'Kute\'i ei õnnestunud avada. Proovi uuesti.';

  @override
  String get errorCopyRecoverWallet =>
      'Seda rahakotti ei õnnestunud taastada. Kontrolli sõnu ja proovi uuesti.';

  @override
  String get errorCopyImportWallet =>
      'Seda rahakotti ei õnnestunud lisada. Proovi uuesti.';

  @override
  String get errorCopyTrackAddress =>
      'Seda aadressi ei õnnestunud lisada. Proovi uuesti.';

  @override
  String get errorCopyReadFile =>
      'Seda faili ei õnnestunud lugeda. Proovi uuesti.';

  @override
  String get errorCopyExport =>
      'Aruannet ei õnnestunud koostada. Proovi uuesti.';

  @override
  String get errorCopyChangePin =>
      'PIN-i ei õnnestunud uuendada. Proovi uuesti.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute ei saanud seda rahakotti siia telefoni salvestada. Midagi ei kustutatud. Proovi uuesti.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'See marsruut pole ajutiselt saadaval. Proovi hiljem uuesti.';

  @override
  String get pleaseSetUpPINFirst => 'Seadista esmalt oma PIN';

  @override
  String connectingToDevice(String device) {
    return 'Ühendamine: $device...';
  }

  @override
  String get failedToRetrieveWalletData =>
      'Rahakoti andmeid ei õnnestunud hankida.';

  @override
  String get enterPINOnJadeDevice => 'Sisesta PIN Jade\'i seadmes...';

  @override
  String get orderCancelled => 'Tellimus tühistatud';

  @override
  String get cannotSellTokenUnavailable =>
      'Ei saa müüa: tokeni ID pole saadaval';

  @override
  String soldShares(String shares, String outcome) {
    return 'Müüdud $shares osakut: $outcome';
  }

  @override
  String get loadingAccount => 'Sinu konto laadimine...';

  @override
  String get outcomeNotAvailable =>
      'See tulemus pole veel tehinguteks saadaval.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Tellimus esitatud: $shares osakut, $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Tehingud on piiratud piirkonnas, kus sinu internetiühendus näib asuvat. Kui sa seal ei asu, kontrolli VPN-i seadeid.';

  @override
  String get ohlcOpen => 'Avamine: ';

  @override
  String get ohlcHigh => 'Kõrgeim: ';

  @override
  String get ohlcLow => 'Madalaim: ';

  @override
  String get ohlcClose => 'Sulgemine: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Räägi meile veidi endast';

  @override
  String get betaSurveySubtitle =>
      'See aitab meil Kute\'i sinusugustele kohandada. Täiesti vabatahtlik.';

  @override
  String get betaSurveyGender => 'SUGU';

  @override
  String get betaSurveyMale => 'Mees';

  @override
  String get betaSurveyFemale => 'Naine';

  @override
  String get betaSurveyAge => 'VANUSEVAHEMIK';

  @override
  String get betaSurveyContinue => 'Jätka';

  @override
  String get betaSurveySkip => 'Jäta see samm vahele';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Miinimum on $amount tellimuse kohta.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimum on $amount tellimuse kohta.';
  }

  @override
  String get cashAppWaitingPayment => 'Ootame sinu makset';

  @override
  String get cashAppScanInvoice =>
      'Või skanni arve mis tahes Lightning-rahakotiga.';

  @override
  String get cashAppCopyInvoice => 'Kopeeri arve';

  @override
  String get cashAppInvoiceCopied => 'Arve kopeeritud';

  @override
  String get cashAppWaitingForApp => 'Ootame Cash Appi';

  @override
  String get cashAppOpenAgain => 'Ava Cash App uuesti';

  @override
  String get cashAppRefundNote => 'Kui oled juba maksnud, summa tagastatakse.';

  @override
  String get cashAppPaymentWindowEnded => 'Makseaeg lõppes';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Makseaeg lõppes. Kontrollime lõplikku olekut.';

  @override
  String get cashAppCheckStatus => 'Kontrolli olekut';

  @override
  String get cashAppCreateNewPurchase => 'Loo uus ost';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Eelmine ost jääb tegevuste alla. Juba saadetud makset jälgitakse edasi.';

  @override
  String get cashAppCancelPurchase => 'Tühista ost';

  @override
  String get cashAppCancelPurchaseTitle => 'Kas tühistada see ost?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Arve eemaldatakse tegevustest ja selle järgi enam midagi ei oodata. Tühista ainult siis, kui sa pole Cash Appis makset saatnud. Juba saadetud makse jõuab ikkagi kohale.';

  @override
  String get cashAppKeepPurchase => 'Jäta alles';

  @override
  String get cashAppPurchaseCancelled => 'Ost tühistatud';

  @override
  String get cashAppInvoice => 'Cash Appi arve';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin ostetud';

  @override
  String get cashAppDollarsPurchased => 'Dollarid ostetud';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Rahakotile $name ei õnnestunud vastuvõtuaadressi saada. Proovi uuesti.';
  }

  @override
  String get openCashApp => 'Ava Cash App';

  @override
  String get purchaseProcessing => 'Sinu ostu töötlemine...';

  @override
  String get purchaseFailed => 'Ost ebaõnnestus';

  @override
  String get tryAgain => 'Proovi uuesti';

  @override
  String get shareLink => 'Jaga';

  @override
  String get deletePayLink => 'Kustuta';

  @override
  String get receiveInto => 'Võta vastu';

  @override
  String get receiveScanOrShareSubtitle =>
      'Makse saamiseks skanni või jaga seda koodi.';

  @override
  String get receiveSyncingWalletCaption =>
      'Rahakoti sünkroonimine. Aadress ilmub hetke pärast.';

  @override
  String get receiveBeneficiary => 'Saaja';

  @override
  String get receiveFailedToGetRate => 'Kurssi ei õnnestunud saada';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Võrguviga. Puuduta uuesti proovimiseks.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Sinu Ennustuste konto on veel seadistamisel. Proovi hetke pärast uuesti.';

  @override
  String get receiveConnectionFailed => 'Ühendus ebaõnnestus.';

  @override
  String get receiveAuthenticationFailed => 'Autentimine ebaõnnestus.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Aadressi ei õnnestunud Jade\'is kontrollida.';

  @override
  String get receivePickANewHandle =>
      'Vali uus kasutajanimi, millega inimesed sulle maksavad.';

  @override
  String get receiveQrFormatUnified => 'Ühendatud';

  @override
  String get receiveQrFormatBitcoinOnly => 'Ainult Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Ainult Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-kood';

  @override
  String get receiveCopyAndPaste => 'Kopeeri ja kleebi';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Allkirjastamine tühistati või ebaõnnestus.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Kontrolli, et need andmed ühtivad seadmes kuvatuga.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Saadetakse $amount $unit Bitcoini aadressile $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Kasutad QR PIN-i? Ava Jade esmalt siin';

  @override
  String get receiveConnecting => 'Ühendamine...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Enne kinnitamist kontrolli aadressi ja summat Jade\'i ekraanil.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Enne kinnitamist kontrolli aadressi ja summat Ledgeri ekraanil.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Sellel väljamaksetaotlusel pole saadaolevat saldot.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-väljamakse';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Seda väljamakse linki on juba kasutatud.';

  @override
  String get receiveWithdrawalLinkExpired => 'See väljamakse link on aegunud.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Väljamakseteenusega ei õnnestunud ühendust saada. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Pildilt ei leitud QR-koodi.';

  @override
  String get receiveCameraUnavailable => 'Kaamera pole saadaval';

  @override
  String get receiveProcessing => 'Töötlemine...';

  @override
  String get receiveGallery => 'Galerii';

  @override
  String get walletsSpendingAccountSection => 'Kulutuskonto';

  @override
  String get walletsHardwareWalletsSection => 'Riistvararahakotid';

  @override
  String get walletsWatchAnAddressSection => 'Jälgi aadressi';

  @override
  String get walletsBank => 'Pank';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Pangaühendused. Varsti tulemas.';

  @override
  String get walletsExchange => 'Börs';

  @override
  String get walletsExchangeImportComingSoon =>
      'Börsilt importimine. Varsti tulemas.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Varsti tulemas.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Varsti tulemas.';

  @override
  String get walletsSoon => 'Varsti';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Seadmega $device ei õnnestunud ühendust luua.';
  }

  @override
  String get walletsConnectionFailed => 'Ühendus ebaõnnestus';

  @override
  String get walletsAuthenticationFailed => 'Autentimine ebaõnnestus';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Ava Jade ja mine Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Kasutad QR PIN-i? Ava Jade esmalt siin';

  @override
  String get walletsJadeQrAppearScan =>
      'Jade\'i ekraanile ilmub QR-kood. Selle skannimiseks puuduta allpool.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Mine seadmes $device jaotisse Export Xpub ja kuva QR-kood.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Seadme QR-koodi skannimiseks puuduta allpool.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Lülita Jade sisse ja veendu, et Bluetooth on lubatud.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Ühendamiseks puuduta allpool. Sisesta PIN, kui Jade seda küsib.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Sulge Ledger Live täielikult nii arvutis kui ka telefonis.';

  @override
  String get walletsTurnOnUnlockLedger => 'Lülita Ledger sisse ja ava see.';

  @override
  String get walletsAdvanced => 'Täpsem';

  @override
  String get walletsAddressType => 'Aadressi tüüp';

  @override
  String get walletsAddressTypeHelper =>
      'Enamik kaasaegseid rahakotte kasutab Native SegWiti. Muuda seda ainult siis, kui seade nii ütleb.';

  @override
  String get walletsDerivationPath => 'Tuletustee';

  @override
  String get walletsUsingCustomPathWarning =>
      'Kasutusel on kohandatud tee. Veendu, et see ühtib sinu riistvararahakotiga.';

  @override
  String get walletsConnect => 'Ühenda';

  @override
  String get walletsImportXpubExplainer =>
      'Ühenda seade, et importida selle avalik võti. Kute saab näidata saldosid ja raha vastu võtta, samal ajal kui võtmed jäävad seadmesse.';

  @override
  String get walletsInvalidKeyHint =>
      'See ei näe veel välja nagu kehtiv avalik võti';

  @override
  String get walletsInvalidAddressHint =>
      'See ei näe veel välja nagu kehtiv Bitcoini aadress';

  @override
  String get walletsOtherWaysToImport => 'Muud importimise viisid';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Lülita Jade sisse ja ava see PIN-iga.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Veendu, et Bluetooth on mõlemas seadmes sees.';

  @override
  String get walletsFixKeepJadeClose => 'Hoia Jade telefoni lähedal.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Sulge Ledger Live arvutis ja telefonis.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Ava Ledger ja käivita Bitcoini rakendus.';

  @override
  String get walletsTryAgain => 'Proovi uuesti';

  @override
  String get walletsSupportedModels => 'Toetatud mudelid';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Ekspordi seadmes $device oma rahakott faili (SD-kaart või mälu).';
  }

  @override
  String get walletsTapToImportFile => 'Faili importimiseks puuduta allpool.';

  @override
  String get walletsTrackedAddress => 'Jälgitav aadress';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Selle rahakoti taastefraasi pole salvestatud.';

  @override
  String get walletsNoAddressStored =>
      'Selle rahakoti aadressi pole salvestatud.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Jagamine on ohutu. Igaüks, kellel see on, näeb selle rahakoti saldot ja ajalugu, kuid ei saa kulutada.';

  @override
  String get walletsNoXpubStored => 'Selle rahakoti xpubi pole salvestatud.';

  @override
  String get walletsXpubSafeToShare =>
      'Ainult vaatamiseks mõeldud rakendustega on jagamine ohutu. Ei anna kulutamisõigust.';

  @override
  String get accountName => 'Konto nimi';

  @override
  String get walletsCheckingYourDevice => 'Sinu seadme kontrollimine…';

  @override
  String get walletsNotAvailableOnDevice => 'Selles seadmes pole saadaval.';

  @override
  String get walletsNoRecoveryPhraseToManage => 'Hallatavat taastefraasi pole.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Kirjutad selle asemel üles 12-sõnalise taastefraasi.';

  @override
  String get walletsShown12WordsWarning =>
      'Sulle näidatakse 12-sõnalist taastefraasi. Igaüks, kellel see on, pääseb sinu rahakotile ligi. Kirjuta see üles ja hoia turvalises kohas.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Jaga oma koodi ja teeni kuni $rate sellest, mida Kute sinu kutsutud sõpradelt teenib.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Jaga oma koodi ja teeni osa sellest, mida Kute sinu kutsutud sõpradelt teenib.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Kasutan Kute\'i. Liitu minu lingiga ja saad Kute tasudelt $discount soodustust: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Kasutan Kute\'i. Liitu minu lingiga: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Kasutan Kute\'i. Liitu minu koodiga $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Kasutan Kute\'i. Liitu minu koodiga $code ja saad Kute tasudelt $discount soodustust.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Kinnita sõbra kutse ja saad Kute tasudelt $discount soodustust.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount => 'Kinnita sõbra kutse.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Kui sõber sind kutsus, sisesta tema kood ja saad Kute tasudelt $discount soodustust.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Kui sõber sind kutsus, sisesta tema kood.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Kutsu sõpru ja teeni osa sellest, mida Kute neilt teenib.';

  @override
  String get accountCouldntLoadEarnData =>
      'Teenimise andmeid ei õnnestunud laadida';

  @override
  String get accountTryAgain => 'Proovi uuesti';

  @override
  String get accountCopyLink => 'Kopeeri link';

  @override
  String get accountLinkCopied => 'Link kopeeritud';

  @override
  String get accountCodeCopied => 'Kood kopeeritud';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Kasutan Kute\'i. Liitu minu lingiga ja saad Kute tasudelt $discount soodustust: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Kasutan Kute\'i. Liitu minu koodiga $code ja saad Kute tasudelt $discount soodustust.';
  }

  @override
  String get accountPendingPayout => 'Ootel väljamakse';

  @override
  String get accountPaidToDate => 'Seni makstud';

  @override
  String get accountEarnings => 'Tulu';

  @override
  String get accountNotEnoughDataYet => 'Andmeid pole veel piisavalt';

  @override
  String accountDaysAbbrev(int days) {
    return '$days p';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate alates $count sõbrast';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Sõbrad saavad Kute tasudelt $discount soodustust, kuni nad on sinuga.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Teeni $rate oma sõprade tasudest';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Nemad saavad Kute tasudelt $discount soodustust';
  }

  @override
  String get referralShareInvite => 'Jaga kutset';

  @override
  String get referralFriendsJoined => 'Liitunud sõbrad';

  @override
  String get referralYourRate => 'Sinu määr';

  @override
  String get referralTopRate => 'Sul on kõrgeim määr';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sõpra',
      one: '1 sõber',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Jaga oma linki';

  @override
  String get referralStepShareLine => 'Saada oma link või kood sõpradele.';

  @override
  String get referralStepJoin => 'Nad liituvad ja kauplevad';

  @override
  String referralStepEarn(String rate) {
    return 'Teenid $rate nende tasudest';
  }

  @override
  String get accountPayments => 'Maksed';

  @override
  String get accountYourFriends => 'Sinu sõbrad';

  @override
  String accountUserNumber(int number) {
    return 'Kasutaja nr $number';
  }

  @override
  String get accountGotAFriendsCode => 'Kas sul on sõbra kood?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Sisesta see, et sõber saaks tunnustuse ja sina Kute tasudelt $discount soodustust.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Sisesta see, et sõber saaks tunnustuse.';

  @override
  String get accountCodeHint => 'KOOD';

  @override
  String get accountApplyCode => 'Rakenda kood';

  @override
  String accountCodeApplied(String discount) {
    return 'Kood rakendatud. Saad nüüd Kute tasudelt $discount soodustust.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kood rakendatud.';

  @override
  String get accountCodeDoesntExist => 'Sellist koodi pole olemas.';

  @override
  String get accountFriendCodeAlreadySet => 'Sul on sõbra kood juba määratud.';

  @override
  String get accountCodeEntryClosed =>
      'Koodi saab sisestada ainult 7 päeva jooksul.';

  @override
  String get accountCantUseOwnCode => 'Oma koodi ei saa kasutada.';

  @override
  String get accountSomethingWentWrong => 'Midagi läks valesti. Proovi uuesti.';

  @override
  String get accountFollowSystemTheme => 'Järgi süsteemi teemat';

  @override
  String get accountThemeMatchesDevice => 'Teema järgib sinu seadet';

  @override
  String get accountPreparingExport => 'Ekspordi ettevalmistamine...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Laadimine: $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Rahakott $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Serverit $input ei õnnestunud tabada. Kontrolli hosti ja porti või vali eelseadistatud server.';
  }

  @override
  String get accountWallet => 'Rahakott';

  @override
  String get accountHardwareWallets => 'Riistvararahakotid';

  @override
  String get accountWatchOnly => 'Ainult vaatamiseks';

  @override
  String get accountOpenPositions => 'Avatud positsioonid';

  @override
  String get accountSpendableBalance => 'Kulutatav saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Seda teemat ei õnnestunud laadida. Uuesti proovimiseks tõmba alla.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Selles teemas pole praegu avatud turge.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Miinimum on $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limiit';

  @override
  String get betLimitPrice => 'Limiithind';

  @override
  String betMarketPrice(String price) {
    return 'Turg $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Võib täituda kohe sinu hinnaga või paremini. Täitmata osakud jäävad avatud tellimustesse, kuni need täidetakse või tühistatakse.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Pane $amount limiidiga $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Pane $amount valikule $side';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Pane $amount';
  }

  @override
  String get betPredictionPlaced => 'Ennustus tehtud';

  @override
  String get betCouldNotPlacePrediction => 'Ennustust ei õnnestunud teha';

  @override
  String get betFundsSafeRetryOrClose =>
      'Sinu raha on turvas. Proovi uuesti või sulge. Midagi pole kinni jäänud.';

  @override
  String get betPlacingOrder => 'Tellimuse esitamine';

  @override
  String get betSendingBitcoin => 'Bitcoini saatmine';

  @override
  String get betContactingPolymarket => 'Ühendumine Polymarketiga';

  @override
  String get betSwitchToSpendingWallet => 'Lülitu oma kulutusrahakotile';

  @override
  String get betAddSpendingWallet => 'Lisa kulutusrahakott';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Ennustused tehakse sinu kulutusrahakotist. Sinu praegune konto on ainult allkirjastamiseks ega saa tellimusi esitada.';

  @override
  String get betNeedSpendingWallet =>
      'Ennustuste tegemiseks on vaja kulutusrahakotti. Riistvara-, vaatamis- ja jälgimiskontod ei saa tellimusi allkirjastada.';

  @override
  String get betSwitchWallet => 'Vaheta rahakotti';

  @override
  String get betCreateSpendingWallet => 'Loo kulutusrahakott';

  @override
  String betYesPrice(String price) {
    return 'Jah $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Ei $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Tellimuse esitamine...';

  @override
  String get betCurrentValue => 'Praegune väärtus';

  @override
  String betPercentChance(String percent) {
    return '$percent% tõenäosus';
  }

  @override
  String get betShares => 'Osakud';

  @override
  String get betInvested => 'Investeeritud';

  @override
  String betEndsDate(String date) {
    return 'Lõpeb $date';
  }

  @override
  String get betNoHistoryYet => 'Ajalugu veel pole';

  @override
  String get betClosingConditions => 'Sulgemistingimused';

  @override
  String get betMarketCategory => 'Turg';

  @override
  String get betLiveUpper => 'OTSE';

  @override
  String get betVersus => 'vs';

  @override
  String get betEndsIn => 'Lõpeb';

  @override
  String get betYesChance => 'Jah-tõenäosus';

  @override
  String get betAwaitingLiquidity => 'Pole veel avatud';

  @override
  String get betNoPricesYet => 'Hindu veel pole';

  @override
  String get betTapMarketToPredict => 'Ennustamiseks puuduta turgu';

  @override
  String get betMarketsSuffix => 'turgu';

  @override
  String get betNo => 'Ei';

  @override
  String get betDraw => 'Viik';

  @override
  String get bet24hVolume => '24 h maht';

  @override
  String get betTotalVolume => 'Kogumaht';

  @override
  String get betLiquidity => 'Likviidsus';

  @override
  String get betMarketInfo => 'Turu teave';

  @override
  String get betLivestream => 'Otseülekanne';

  @override
  String get betAbout => 'Teave';

  @override
  String get betResolution => 'Lahendus';

  @override
  String get betMarketCreated => 'Turg loodud';

  @override
  String get betTradingIsOpen => 'Tehingud on avatud';

  @override
  String get betTradingActive => 'Tehingud käivad';

  @override
  String get betBuyAndSellShares => 'Osta ja müü osakuid';

  @override
  String get betMarketCloses => 'Turg sulgub';

  @override
  String get betDateTbd => 'Kuupäev selgub';

  @override
  String get betWinnersPaid => 'Võitjatele makstakse 1,00 \$ osaku kohta';

  @override
  String get betGroupMoneyline => 'Võitja';

  @override
  String get betGroupSpread => 'Händikäp';

  @override
  String get betGroupTotals => 'Üle/alla';

  @override
  String get betGroupProps => 'Muud ennustused';

  @override
  String get betGroupOther => 'Muu';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limiitmüük esitatud hinnaga $price. Täitmata osakuid saad jälgida avatud tellimustes.';
  }

  @override
  String get betPositionSold => 'Positsioon müüdud';

  @override
  String get betCouldNotSell => 'Müük ebaõnnestus';

  @override
  String get betSharesSafeRetryOrClose =>
      'Sinu osakud on turvas. Proovi uuesti või sulge. Midagi pole kinni jäänud.';

  @override
  String get betSellAt => 'Müü hinnaga';

  @override
  String betSharesCount(String count) {
    return '$count osakut';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Kesk $avg  ·  Praegu $now';
  }

  @override
  String get betSellingEllipsis => 'Müümine...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Müü hinnaga $price · limiit';
  }

  @override
  String get betPlaceLimit => 'Määra limiithind';

  @override
  String get sellNow => 'Müü kohe';

  @override
  String get betPositionCleared => 'Positsioon eemaldatud';

  @override
  String get predictDustSellError =>
      'Keegi ei osta enam seda tulemust. Selle hind on sisuliselt 0 \$, seega neid osakuid ei saa müüa. Kui turg on lahendatud, saad positsiooni eemaldada.';

  @override
  String get betAlreadyClaimedRefreshing => 'Juba kätte saadud. Värskendamine…';

  @override
  String get betClaimNothingHeld =>
      'Juba müüdud või kätte saadud. Selle ennustuse pealt pole enam midagi kätte saada.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket alles registreerib seda tulemust. Sinu $amount on kättesaadav mõne minuti pärast.';
  }

  @override
  String get betNoPayout => 'Väljamakset pole';

  @override
  String betClaimAmount(String amount) {
    return 'Võta kätte $amount';
  }

  @override
  String get betClearPosition => 'Eemalda positsioon';

  @override
  String get betOpenOrders => 'Avatud tellimused';

  @override
  String get betLoadingEllipsis => 'Laadimine…';

  @override
  String get betNoRestingOrders =>
      'Ootel tellimusi pole.\nSinu limiittellimused ilmuvad siia.';

  @override
  String get betCouldNotCancel => 'Tühistamine ebaõnnestus. Proovi uuesti.';

  @override
  String get betBuyUpper => 'OST';

  @override
  String get betSellUpper => 'MÜÜK';

  @override
  String get betOrder => 'Tellimus';

  @override
  String get betLimitPending => 'Limiit · ootel';

  @override
  String betExecutesAt(String price) {
    return 'Täidetakse hinnaga $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Ostab, kui hind langeb tasemele $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Ostab, kui hind jõuab tasemele $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Müüb, kui hind tõuseb tasemele $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Müüb, kui hind jõuab tasemele $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Osta $count osakut · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Müü $count osakut · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% täidetud, osaliselt sobitatud';
  }

  @override
  String get betRestingBuyNote =>
      'Ootab tellimusraamatus. See ei ilmu sinu positsioonidesse enne täitumist.';

  @override
  String get betRestingSellNote =>
      'Ootab tellimusraamatus. Sinu osakud on kinni, kuni see täitub.';

  @override
  String get betRoutingToBitcoinWallet => 'Suunamine sinu Bitcoini rahakotti…';

  @override
  String betEndsCountdown(String time) {
    return 'LÕPEB $time';
  }

  @override
  String get depositToPickerTitle => 'Sissemakse kuhu';

  @override
  String get depositPickHowYouWantToPay => 'Vali, kuidas soovid maksta.';

  @override
  String get homeNavConversionStarted => 'Konverteerimine alustatud';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoini, Lightningi või Sparki aadress';

  @override
  String get sendAutoSwapFromBitcoin => 'Sinu Bitcoinist';

  @override
  String get sendAddressNotIdentified => 'Aadressi ei tuvastatud';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Jätkamiseks vali loendist võrk';

  @override
  String get sendOtherCrypto => 'Muu krüpto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kuhu raha peaks jõudma?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Rahakott muutus ettevalmistamise ajal. Puuduta Proovi uuesti, et praeguse rahakotiga uuesti koostada.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'See summa on alla võrgu miinimumi on-chain tehingu jaoks. Proovi suuremat summat või vali madalam tasu.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Saldost ei piisa summa ja võrgutasu katmiseks. Vähenda summat või puuduta 100%, et saata kõik.';

  @override
  String get sendFeeChangedTryAgain =>
      'Võrgutasu muutus pärast ülevaatamist. Sinu rahakotist ei lahkunud midagi. Uue summa nägemiseks proovi uuesti.';

  @override
  String get sendTheDestinationAddressIsInvalid => 'Sihtaadress on vigane.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'See rahakott saadab on-chain Bitcoini. Lightningiga maksmiseks lülitu oma kulutusrahakotile.';

  @override
  String get sendFromPickerTitle => 'Saada kust';

  @override
  String get sendHowMuchBitcoin => 'Kui palju Bitcoini?';

  @override
  String get sendHowMuch => 'Kui palju?';

  @override
  String get sendWhereShouldItLand => 'Kuhu see peaks jõudma?';

  @override
  String get sendReview => 'Ülevaade';

  @override
  String get sendConfirmTheDetails => 'Kinnita andmed.';

  @override
  String get sendSign => 'Allkirjasta';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Allkirjasta tehing oma seadmes.';

  @override
  String get sendCalculatingEllipsis => 'Arvutamine…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Reaalajas pakkumine · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Reaalajas pakkumine · $provider · tasu $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Saadaval · $balance';
  }

  @override
  String get sendEstimatedTime => 'Hinnanguline aeg';

  @override
  String get sendNetworkSpeed => 'Võrgu kiirus';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Vaja ₿$needed · olemas ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Summa on on-chain saatmiseks liiga väike. Suurenda summat.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Summa on alla võrgu miinimumi. Suurenda summat.';

  @override
  String get sendDestinationAddressIsInvalid => 'Sihtaadress on vigane.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Marsruutimistasu';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'See maksetaotlus toetab ainult Lightningit. Maksmiseks lülitu Lightningit toetavale rahakotile.';

  @override
  String get sendPasteBitcoinAddress => 'Kleebi Bitcoini aadress';

  @override
  String get sendPasteAddressOrLightning => 'Kleebi aadress või @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'See rahakott saadab on-chain Bitcoini. Lightningiga maksmiseks lülitu oma kulutusrahakotile.';

  @override
  String get sendSendingEllipsis => 'Saatmine…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Raha lahkub sinu rahakotist kohe';

  @override
  String get sendBuildingUnsignedTransaction =>
      'Allkirjastamata tehingu koostamine…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Tehingut ei õnnestunud ette valmistada';

  @override
  String get sendUnknownError => 'Tundmatu viga';

  @override
  String get sendSendFailed => 'Saatmine ebaõnnestus';

  @override
  String get sendReadyToSend => 'Valmis saatmiseks';

  @override
  String get sendSteps => 'Sammud';

  @override
  String get sendProgress => 'Edenemine';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Ära sulge rakendust, kuni see lõpeb.';

  @override
  String get activityTracked => 'Jälgitav';

  @override
  String get activitySignerDevices => 'Allkirjastamisseadmed';

  @override
  String get activityNoAccountsMatchAction =>
      'Selle tegevusega ei sobi ükski konto.';

  @override
  String get activityUtxos => 'Mündid';

  @override
  String get activityBitcoinWaiting => 'Bitcoin ootel';

  @override
  String get activityTapToAddToWallet => 'Puuduta rahakotti lisamiseks';

  @override
  String get activityDepositWaiting => 'Sissemakse ootel';

  @override
  String get activityTapToAddToBalance => 'Puuduta, et lisada see oma saldosse';

  @override
  String get activityAddingToBalance => 'Lisatakse saldosse…';

  @override
  String depositStatusConfirming(String current) {
    return 'Kinnitamisel · $current/3';
  }

  @override
  String get depositStatusWaitingFee => 'Ootab madalamat tasu';

  @override
  String get depositStatusFailed => 'Veel ei saanud lisada';

  @override
  String get depositAutoAfterConfirmations =>
      'Lisatakse automaatselt, sageli mõne minutiga ja hiljemalt 3 kinnituse järel. Alates esimesest kinnitusest võid selle tasu eest varem kätte saada.';

  @override
  String get activityClaimNowAvailable => 'Saab kohe kätte';

  @override
  String get depositReasonFeeHigh =>
      'Lisamise tasu on praegu ebatavaliselt kõrge. See lisatakse automaatselt, kui tasu langeb, või võid selle kohe kätte võtta.';

  @override
  String get depositReasonFailed => 'Veel ei saanud lisada. Proovi uuesti.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Võta kohe kätte · tasu $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Kohe kättesaamise tasu';

  @override
  String get depositWaitForLowerFee => 'Oota madalamat tasu';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount ootab saldosse lisamist';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Kinnita tasu kuni $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Sinu bitcoini ei saanud lisada';

  @override
  String get activityAddToWallet => 'Lisa rahakotti';

  @override
  String get activityArriving => 'Saabumas';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current/3 kinnitust';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current/3 kinnitust. Sinu bitcoin on kasutusvalmis hiljemalt kolmanda kinnitusega, sageli varem.';
  }

  @override
  String get activityFeeLimit => 'Tasu limiit';

  @override
  String activityUpToAmount(String amount) {
    return 'Kuni $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Pakutakse lisamisel';

  @override
  String get activityBitcoinAdded => 'Bitcoin lisati sinu rahakotti';

  @override
  String get activityBitcoinAddedPending =>
      'Saldosse ilmumine võib võtta paar minutit.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Selle bitcoini lisamiseks on vaja võrgutasu $amount, mis ületab sinu limiiti. Tõsta limiiti jaotises Täpsem ja proovi uuesti.';
  }

  @override
  String get receiveMoreOptions => 'Rohkem valikuid';

  @override
  String get investingTrailingStop => 'Jälgiv stopp';

  @override
  String get receiveCreateRequest => 'Loo taotlus';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Saada USDC Polygonis. See konverteeritakse saabumisel bitcoiniks.';

  @override
  String get receiveSendUsdcOnPolygon => 'Saada USDC Polygonis.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Aktsepteeritakse ka sillatud USDC-d (USDC.e).';

  @override
  String get activityChangeOutput => 'Vahetusraha';

  @override
  String get activityNetworkFee => 'Võrgutasu';

  @override
  String get activityOtherOutputs => 'Muud';

  @override
  String get activityNeedsAttention => 'Vajab tähelepanu';

  @override
  String get activityStatusCode => 'Olekukood';

  @override
  String get activityNoLongerTracked => 'Enam ei jälgita';

  @override
  String get activityLegacyOrderNote =>
      'Kute ei toeta enam seda teenusepakkujat, seega seda tellimust ei uuendata. Üksikasjad näitavad viimast olekut, mida Kute nägi.';

  @override
  String get activityTrackExchange => 'Jälgi seda vahetust';

  @override
  String get activityViewOnBlockchain => 'Vaata plokiahelas';

  @override
  String get searchIdlePrompt => 'Otsi tehinguid, Ennustusi ja Investeerimist';

  @override
  String get searchInvestingMarket => 'Investeerimise turg';

  @override
  String get searchCryptoMarkets => 'Krüptoturud';

  @override
  String get activitySender => 'Saatja';

  @override
  String get depositAddFailed =>
      'Seda bitcoini ei õnnestunud rahakotti lisada. Proovi uuesti.';

  @override
  String get receiveRequestFailed =>
      'Maksetaotlust ei õnnestunud luua. Proovi uuesti.';

  @override
  String get receiveDepositAddressFailed =>
      'Sissemakse aadressi ei õnnestunud luua. Proovi uuesti.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Muud mündid saavad saabuda ainult sinu kulutusrahakotti. Lülitu sellele ja proovi uuesti.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'See münt ja võrk pole sissemaksete jaoks veel saadaval. Vali mõni muu.';

  @override
  String get activityStables => 'Stabiilsed mündid';

  @override
  String get activityBitcoinWallet => 'Bitcoini rahakott';

  @override
  String get activityNoBalancesYet => 'Saldosid veel pole';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count münti',
      one: '1 münt',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'reaalajas joon';

  @override
  String get activityToday => 'Täna';

  @override
  String get activityYesterday => 'Eile';

  @override
  String activityRowBought(String name) {
    return 'Ostetud · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Müüdud · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Võit · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Kaotus · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Ennustus · $name';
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
    return 'Vähendatud · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvideeritud · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'sihtkoht: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'allikas: $name';
  }

  @override
  String get activityRowDeposit => 'Sissemakse';

  @override
  String get activityRowWithdraw => 'Väljamakse';

  @override
  String get activityNoTransactionsYet => 'Tehinguid veel pole';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Plokk';

  @override
  String get activityTxHash => 'Tx räsi';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Ootab sissemakset';

  @override
  String get activityDepositReceived => 'Sissemakse saadud';

  @override
  String get activityApproved => 'Kinnitatud';

  @override
  String get activityProcessingEllipsis => 'Töötlemine…';

  @override
  String get usdAccountTab => 'Dollarid';

  @override
  String activityFromAmount(String amount) {
    return 'alates $amount';
  }

  @override
  String get activityUnclaimed => 'Kätte saamata';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Sinu rahakott';

  @override
  String get activityReference => 'Viide';

  @override
  String get activityDepositNetwork => 'Sissemakse võrk';

  @override
  String get activityReceiveNetwork => 'Vastuvõtu võrk';

  @override
  String get activityWithdrawalAddress => 'Väljamakse aadress';

  @override
  String get activityExchangeId => 'Vahetuse ID';

  @override
  String get activityInvoicePaidByCashApp => 'Arve makstud Cash Appiga';

  @override
  String get activityDeliveredTo => 'Toimetatud';

  @override
  String get activityRefundAddress => 'Tagasimakse aadress';

  @override
  String get predictionsCryptoMarkets => 'Krüptoturud';

  @override
  String get activitySettling => 'Arveldamisel';

  @override
  String get activitySettled => 'Arveldatud';

  @override
  String activityAmountProfit(String amount) {
    return '$amount kasum';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount kahjum';
  }

  @override
  String get activitySharesLowercase => 'osakut';

  @override
  String get activityTrade => 'Tehing';

  @override
  String get activityOutcome => 'Tulemus';

  @override
  String get activityBacked => 'Toetatud';

  @override
  String get activityProfit => 'Kasum';

  @override
  String get activityLoss => 'Kahjum';

  @override
  String get activityValueThen => 'Väärtus siis';

  @override
  String get activityChangeSince => 'Muutus pärast';

  @override
  String get activityNerdData => 'Tehnilised andmed';

  @override
  String activityInputIndex(String index) {
    return 'Sisend nr $index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Väljund nr $index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain sissemakse';

  @override
  String get predictOrderBookUnavailable => 'Tellimusraamat pole saadaval';

  @override
  String predictTradeYes(String price) {
    return 'Jah $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Ei $price';
  }

  @override
  String get predictInfoTab => 'Teave';

  @override
  String get predictNewsTab => 'Uudised';

  @override
  String get predictEndDate => 'Lõppkuupäev';

  @override
  String get predictTbd => 'Selgub';

  @override
  String get predictPayoutPerShare => '1,00 \$ / osak';

  @override
  String get predictJustNow => 'just praegu';

  @override
  String predictMinutesAgoShort(String minutes) {
    return '$minutes min tagasi';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return '$hours t tagasi';
  }

  @override
  String predictDaysAgoShort(String days) {
    return '$days p tagasi';
  }

  @override
  String get predictNoCommentsYet => 'Kommentaare veel pole';

  @override
  String get predictAnonymousUser => 'Anonüümne';

  @override
  String get betPlacedJustNow => 'tehtud just praegu';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'tehtud $minutes min tagasi';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'tehtud $hours t tagasi';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'tehtud $days p tagasi';
  }

  @override
  String get polyChartBought => 'Ostetud';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change viimase $span jooksul';
  }

  @override
  String get betTbd => 'Selgub';

  @override
  String get betClosed => 'Suletud';

  @override
  String get betNow => 'Praegu';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Ennustuste rahakott pole veel valmis. Proovi hetke pärast uuesti.';

  @override
  String get homeNavPredictionsBalance => 'Ennustuste saldo';

  @override
  String get homeNavMasterFingerprint => 'Peasõrmejälg';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Kleebi oma riistvararahakoti 8-märgiline sõrmejälg. Selle leiad seadme seadetest või identiteedimenüüst.';

  @override
  String get homeNavDerivationPath => 'Tuletustee';

  @override
  String get homeNavEnter8HexCharacters => 'Sisesta 8 kuueteistkümnendmärki';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Peab olema täpselt 8 kuueteistkümnendmärki (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Pangakonto';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Ennustused pole siin saadaval';

  @override
  String get hwScanningForDevices => 'Seadmete otsimine...';

  @override
  String get hwNoDevicesFound => 'Seadmeid ei leitud';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leiti $count seadet',
      one: 'Leiti 1 seade',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return '$brand seadmete otsimine...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return '$brand seadmeid ei leitud';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Veendu, et Jade on sisse lülitatud ja Bluetooth lubatud.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Veendu, et Ledger on avatud ja Bluetooth lubatud.';

  @override
  String get hwJadeDevice => 'Jade seade';

  @override
  String get hwLedgerDevice => 'Ledger seade';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animeeritud';

  @override
  String get qrModeStatic => 'Staatiline';

  @override
  String get qrSingleCode => 'Üks QR-kood';

  @override
  String qrDensityBytes(int bytes) {
    return 'Tihedus: $bytes baiti';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-koodi';
  }

  @override
  String get milestones => 'Verstapostid';

  @override
  String get milestoneFirstSatTitle => 'Sinu esimene sat';

  @override
  String get milestoneFirstSatSubtitle => 'Said oma esimese bitcoini.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle => 'Sinu saldo ületas 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle => 'Sinu saldo ületas 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Esimene Lightning-makse';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Maksid esimest korda Lightningiga.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Esimene säästude sissemakse';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Tegid oma esimese säästude sissemakse.';

  @override
  String get milestoneFirstPredictionTitle => 'Esimene ennustus';

  @override
  String get milestoneFirstPredictionSubtitle => 'Tegid oma esimese ennustuse.';

  @override
  String get milestoneFirstWinTitle => 'Esimene võitnud ennustus';

  @override
  String get milestoneFirstWinSubtitle =>
      'Sinu esimene ennustus tõi väljamakse.';

  @override
  String get accountYourCode => 'Sinu kood';

  @override
  String get revealYourRecoveryPhrase => 'Näita oma taastefraasi';

  @override
  String get recoveryPhraseTitle => 'Taastefraas';

  @override
  String get writeTheseDown => 'Kirjuta need üles';

  @override
  String wordsInOrderWarning(int count) {
    return '$count sõna järjekorras. Igaüks, kellel need on, kontrollib sinu rahakotti.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Olen oma taastefraasi üles kirjutanud.';

  @override
  String get selectWallet => 'Vali rahakott';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Sinu taastefraasi ei õnnestunud laadida.';

  @override
  String get settingsSupportAndFeedback => 'Tugi ja tagasiside';

  @override
  String get settingsRateTheApp => 'Hinda rakendust';

  @override
  String get settingsLeaveAReview => 'Jäta arvustus';

  @override
  String get getHelpFromKuteTeam => 'Saa abi Kute meeskonnalt';

  @override
  String get settingsUnlockWithFaceIdOrTouchId => 'Ava Face ID või Touch ID-ga';

  @override
  String get settingsShareUsageAnalytics => 'Jaga kasutusanalüütikat';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Aita Kute\'i paremaks teha andmetega selle kohta, kuidas rakendust kasutad';

  @override
  String get settingsPickLightOrDarkBelow => 'Vali allpool hele või tume';

  @override
  String get settingsReferralProgram => 'Soovitusprogramm';

  @override
  String get hubReferrals => 'Soovitused';

  @override
  String get hubReferralsSubtitle => 'Kutsu sõpru';

  @override
  String get hubSupportSubtitle => 'Saa abi';

  @override
  String get hubSettingsSubtitle => 'Turvalisus ja muu';

  @override
  String get settingsEarnAShareOfFees =>
      'Teeni osa sellest, mida Kute sinu sõpradelt teenib';

  @override
  String get settingsExportTransactions => 'Ekspordi tehingud';

  @override
  String get settingsGeneratingReport => 'Aruande koostamine';

  @override
  String get settingsDone => 'Valmis';

  @override
  String get autoLock => 'Automaatlukk';

  @override
  String get autoLockImmediately => 'Kohe';

  @override
  String get autoLockAfterOneMinute => '1 minuti pärast';

  @override
  String get autoLockAfterFiveMinutes => '5 minuti pärast';

  @override
  String get changePinEnterCurrent => 'Sisesta praegune PIN';

  @override
  String get changePinCreateNew => 'Loo 6-kohaline PIN';

  @override
  String get changePinConfirmNew => 'Kinnita 6-kohaline PIN';

  @override
  String get settingsCustomElectrumNode => 'Kohandatud Bitcoini server';

  @override
  String get maximumClaimFee => 'Maksimaalne kättesaamise tasu';

  @override
  String get maximumClaimFeeExplanation =>
      'Määra, kui palju see kättesaamine võib maksimaalselt maksta, sats\'ides. See on tasu piirmäär, mitte kinnitamise kiirus. Kui nõutav tasu on suurem, kättesaamine peatub.';

  @override
  String get depositActionWalletChanged =>
      'Rahakott muutus. Jätkamiseks ava sissemakse uuesti.';

  @override
  String get depositActionBusy => 'Selle sissemaksega on juba toiming pooleli.';

  @override
  String get depositActionWalletUnavailable =>
      'Rahakott pole valmis. Ava rakendus, oota hetk ja proovi uuesti.';

  @override
  String get depositActionInvalidDeposit =>
      'Seda sissemakset ei õnnestunud lugeda. Värskenda ja proovi uuesti.';

  @override
  String get depositActionImmature => 'See sissemakse ootab veel kinnitusi.';

  @override
  String get depositActionRefundInProgress =>
      'Selle sissemakse tagasimakse on juba pooleli.';

  @override
  String get depositActionInvalidFee =>
      'Maksimaalne kättesaamise tasu peab olema üle nulli ja väiksem kui sissemakse.';

  @override
  String get depositAlreadyReceived =>
      'See sissemakse on juba saadud. Sinu saldo uuendamine.';

  @override
  String get depositNoLongerPending =>
      'See sissemakse pole enam ootel. Selle oleku värskendamine.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Soovitatud viimase pakkumise $sats sats põhjal, koos väikese varuga.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Viimane kättesaamise pakkumine oli $sats sats, mis kulutaks selle sissemakse ära. Võid oodata madalamaid tasusid või selle tagastada.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Sinu kättesaamine võis olla esitatud. Sissemakse oleku kontrollimine.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin saadetud';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Saaja: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Rahakott varundatud';

  @override
  String get confirmationPinUpdated => 'PIN uuendatud';

  @override
  String get confirmationWalletRecovered => 'Rahakott taastatud';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Saadetud: $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Liigutatud: $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Vahetatud: $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Tellimus täidetud';

  @override
  String get confirmationWinningsClaimed => 'Võidud kätte saadud';

  @override
  String get guardQuoteRejected =>
      'Me ei saanud seda ülekannet kontrollida, seega midagi ei saadetud. Proovi uuesti.';

  @override
  String get guardAmountTooSmall =>
      'Selle ülekande puhul kuluks tasudeks liiga palju, seega midagi ei saadetud. Proovi suuremat summat.';

  @override
  String get guardQuoteExpired =>
      'See hind aegus. Kontrolli uuendatud summat ja kinnita uuesti.';

  @override
  String get guardDepositTermsRejected =>
      'Investeerimise sissemaksed pole praegu saadaval. Midagi ei saadetud.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Seda väljamakse aadressi ei õnnestunud kontrollida, seega midagi välja ei makstud.';

  @override
  String get investingAccountNotReady =>
      'Sinu Investeerimise konto pole veel valmis. Ava korra Investeerimine ja proovi siis uuesti.';

  @override
  String get invalidRecipientNothingSent =>
      'Vigane saaja aadress. Midagi ei saadetud.';

  @override
  String get walletSessionUnavailable =>
      'Me ei saanud praegu sinu rahakotti kontrollida, seega midagi ei saadetud. Proovi hetke pärast uuesti.';

  @override
  String get ledgerErrorLocked =>
      'Sinu Ledger on lukus. Ava see ja proovi uuesti.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Ava Ledgeris rakendus $app ja proovi uuesti.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Paigalda Ledger Live\'i abil Ledgerisse rakendus $app.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Uuenda Ledger Live\'i abil Ledgeris rakendust $app.';
  }

  @override
  String get ledgerErrorRejected =>
      'Lükkasid taotluse Ledgeris tagasi. Midagi ei saadetud.';

  @override
  String get ledgerErrorDataRejected =>
      'Sinu Ledger lükkas need andmed tagasi. Kontrolli rahakoti aadressi tüüpi või Ledgeri rakenduse seadeid.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'See taotlus on sinu Ledgeri jaoks liiga suur.';

  @override
  String get ledgerErrorDisconnected =>
      'Sinu Ledger katkestas ühenduse enne kinnitamist. Midagi ei saadetud.';

  @override
  String get ledgerErrorWrongDevice => 'See Ledger ei vasta sellele kontole.';

  @override
  String get ledgerErrorWrongSigner =>
      'Sinu Ledgeri allkiri ei vasta sellele kontole. Midagi ei saadetud.';

  @override
  String get ledgerErrorTimeout =>
      'Sinu Ledger ei vastanud õigel ajal. Proovi uuesti.';

  @override
  String get ledgerErrorBusy =>
      'Sinu Ledger tegeleb veel teise taotlusega. Lõpeta see esmalt.';

  @override
  String get ledgerErrorPermission =>
      'Ledgeri ühendamiseks luba seadetes Kute\'ile Bluetoothi juurdepääs.';

  @override
  String get ledgerErrorUnknown =>
      'Sinu Ledgeriga läks midagi valesti. Proovi uuesti.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Sinu Ledgeriga läks midagi valesti (kood $code). Proovi uuesti.';
  }

  @override
  String get ledgerTransportLabel => 'Ühenda';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Veendu, et Ledger on avatud ja USB-kaabliga ühendatud.';

  @override
  String get ledgerVenueIconsLabel => 'Töötab Hyperliquidi ja Polymarketiga';

  @override
  String get ledgerConnectTitle => 'Ühenda Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investeerimine';

  @override
  String get ledgerTabInvestingSemantics => 'Investeerimine, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Ennustused';

  @override
  String get ledgerTabPredictionsSemantics => 'Ennustused, Polymarket';

  @override
  String get ledgerEnableInvestingTitle =>
      'Kasuta seda Ledgerit investeerimiseks';

  @override
  String get ledgerPartialLoad => 'Mõnda saldot ei õnnestunud laadida';

  @override
  String get ledgerRetry => 'Proovi uuesti';

  @override
  String get ledgerBalanceUnavailable => 'Pole saadaval';

  @override
  String get ledgerInvestCta => 'Investeerimiseks ühenda Ledger';

  @override
  String get ledgerSetupTurnOnCta => 'Lülita investeerimine sisse';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investeerimine sisse lülitatud';

  @override
  String get ledgerSetupBodyPlain =>
      'Sinu Ledger saab hoida ka sinu Investeerimise ja Ennustuste kontosid. Kinnita see korra seadmes. Pärast seda vajab iga investeering ja ennustus seal sinu kinnitust.';

  @override
  String get ledgerSetupStepCheck => 'Kontrolli seda Ledgerit';

  @override
  String get ledgerSetupStepConfirm => 'Kinnita Ledgeris';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Kinnita korra oma Ledgeris, et näha siin Investeerimist ja Ennustusi. Iga toiming vajab endiselt sinu kinnitust seadmes.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Lülita selle Ledgeri jaoks esmalt investeerimine sisse.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Liiguta raha vaba raha ja investeerimissaldo vahel.';

  @override
  String get ledgerTransferToInvesting => 'Investeerimissaldosse';

  @override
  String get ledgerTransferToCash => 'Vabaks rahaks';

  @override
  String get ledgerHlCash => 'Vaba raha';

  @override
  String get ledgerHlInvestingBalance => 'Investeerimissaldo';

  @override
  String get ledgerActivityMergedShares => 'Ühendatud osakud';

  @override
  String get ledgerActivitySplitShares => 'Jagatud osakud';

  @override
  String get ledgerFeeFree => 'Tasuta';

  @override
  String get ledgerFeeRelayerNote =>
      'Kute\'i edastaja maksab Polygoni võrgutasu. Sellest summast ei võeta midagi.';

  @override
  String get ledgerHowThisWorks => 'Kuidas see töötab';

  @override
  String get ledgerFundIntroLine =>
      'Kinnitad Ledgeris kaks korda. Raha on valmis pärast võrgu kinnitust, tavaliselt tunni jooksul.';

  @override
  String get ledgerPmFundIntroLine =>
      'Kinnitad Ledgeris kaks korda nüüd ja veel korra, kui bitcoin saabub.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Kinnitad Ledgeris vastuvõtuaadressi ja väljamakse. Bitcoin saabub pärast võrgu kinnitust.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Kinnita Ledgeris oma Bitcoini vastuvõtuaadress ja väljamakse. Raha liigutamine investeerimissaldost välja võib vajada veel ühte kinnitust.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin jõuab sinu Ledgerisse pärast võrgu kinnitust.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Raha jõuab sinu Investeerimise kontole vaba rahana. Selle liigutamine investeerimissaldosse on eraldi samm.';

  @override
  String get ledgerArrivesAfterNetwork => 'Saabub pärast võrgu kinnitust.';

  @override
  String get ledgerSubmitPendingPlain => 'Saadetud. Kinnitame seda veel.';

  @override
  String get ledgerFundReviewProvider => 'Teenusepakkuja';

  @override
  String get ledgerPmFundGasTitlePlain => 'Võrgutasud on kaetud';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute maksab selle sammu võrgutasu. Konverteerimistasu on näidatud pakkumises enne kinnitamist.';

  @override
  String get ledgerPmFundSheetGasPlain => 'Kute maksab selle sammu võrgutasu.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin saabub pärast võrgu kinnitust. See võib võtta kuni tund aega.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Saadetud. Saabub pärast võrgu kinnitust.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledgeri kood $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Täpsem';

  @override
  String get ledgerActivityEmpty => 'Tegevusi veel pole';

  @override
  String get ledgerSetupStepSave => 'Salvesta konto';

  @override
  String get ledgerSetupCompareAddress =>
      'Võrdle seda aadressi Ledgeri ekraanil olevaga. Kinnita seadmes ainult siis, kui need ühtivad.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoini kontrollid enne ja pärast kinnitavad, et mõlemat kontot hoiavad sama Ledger ja paroolifraas.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Positsioonid';

  @override
  String get ledgerInvestingEmpty => 'Investeeringuid veel pole';

  @override
  String get ledgerSideBuy => 'Ost';

  @override
  String get ledgerSideSell => 'Müük';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size hinnaga $price';
  }

  @override
  String get ledgerClaimCta => 'Kättesaamiseks ühenda Ledger';

  @override
  String get ledgerSellCta => 'Müümiseks ühenda Ledger';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Seda Ennustuste kontot Kute veel ei toeta. Näed seda siin, kuid ei saa sellega toiminguid teha.';

  @override
  String get ledgerPmClaimable => 'Valmis kättesaamiseks';

  @override
  String get polyAwaitingResult => 'Lõppenud · Tulemus mõne minuti pärast';

  @override
  String get polyAwaitingWon => 'Sa võitsid';

  @override
  String get polyAwaitingLost => 'Lõppenud · Kaotus';

  @override
  String get polyAwaitingResultSoon => 'Lõppenud · Ootab tulemust';

  @override
  String get polyAwaitingWonSoon => 'Sa võitsid';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Lõppenud · Tulemus umbes $minutes min pärast';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Lõppenud · Tulemus umbes $hours h pärast';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Lõppenud · Tulemus vähem kui minuti pärast';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Sa võitsid · Kättesaadav umbes $minutes min pärast';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Sa võitsid · Kättesaadav umbes $hours h pärast';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Sa võitsid · Kättesaadav vähem kui minuti pärast';

  @override
  String get ledgerSetupTitle => 'Investeeri oma Ledgeriga';

  @override
  String get ledgerSetupTryAgainCta => 'Proovi uuesti';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Jää ainult Bitcoini juurde';

  @override
  String get ledgerSetupStepConnecting => 'Ühendamine sinu Ledgeriga';

  @override
  String get ledgerSetupStepOpenBitcoinApp => 'Ava Ledgeris Bitcoini rakendus';

  @override
  String get ledgerSetupStepCheckingAccount => 'Konto kontrollimine';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Ava Ledgeris Ethereumi rakendus';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Kontrolli aadressi Ledgeris ja kinnita';

  @override
  String get ledgerSetupStepSaving => 'Salvestamine';

  @override
  String get ledgerAppAuthReason =>
      'Ledgeriga kinnitamiseks tõenda, et see oled sina';

  @override
  String get ledgerApprovalConnectTitle => 'Ühenda oma Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Vali, kuidas Ledger selle telefoniga ühendub.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kaabel';

  @override
  String get ledgerApprovalScanningTitle => 'Sinu Ledgeri otsimine';

  @override
  String get ledgerApprovalScanningBody =>
      'Lülita Ledger sisse, ava see ja hoia telefoni lähedal.';

  @override
  String get ledgerApprovalNoDevices => 'Ledgerit veel ei leitud';

  @override
  String get ledgerApprovalScanAgain => 'Otsi uuesti';

  @override
  String get ledgerApprovalConnectingTitle => 'Ühendamine';

  @override
  String get ledgerApprovalConnectingBody => 'Hoia Ledger avatuna ja lähedal.';

  @override
  String get ledgerUnlockStep => 'Ava oma Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Sisesta Ledgeris PIN ja puuduta Proovi uuesti.';

  @override
  String get ledgerOpenAppStep => 'Ava Ledgeris Ethereumi rakendus';

  @override
  String get ledgerOpenAppStepBody =>
      'Kinnita Ledgeris, kui see küsib rakenduse avamist.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Ava Ledgeris Ethereumi rakendus ja puuduta Proovi uuesti.';

  @override
  String get ledgerInstallAppStep =>
      'Paigalda Ledger Live\'i abil Ledgerisse Ethereumi rakendus';

  @override
  String get ledgerUpdateAppStep =>
      'Uuenda Ledger Live\'i abil Ledgeris Ethereumi rakendust';

  @override
  String get ledgerAppStoreRetryBody =>
      'Kui see on tehtud, puuduta Proovi uuesti.';

  @override
  String get ledgerCheckingAccountStep => 'Konto kontrollimine';

  @override
  String get ledgerCheckingAccountBody =>
      'Kontrollime, et see Ledger vastab sellele kontole.';

  @override
  String get ledgerReviewTitle => 'Ülevaade';

  @override
  String get ledgerReviewBody =>
      'Kontrolli andmeid. Midagi ei juhtu enne, kui kinnitad Ledgeris.';

  @override
  String get ledgerReadableNote =>
      'Sinu Ledger näitab neid andmeid. Enne kinnitamist kontrolli, et need ühtivad.';

  @override
  String get ledgerOpaqueNote =>
      'Sinu Ledger näitab koodi, mitte andmeid. Enne kinnitamist kontrolli andmeid siin.';

  @override
  String get ledgerApproveStep => 'Kinnita Ledgeris';

  @override
  String get ledgerApproveStepBody =>
      'Kontrolli taotlust Ledgeris ja kinnita see seal.';

  @override
  String get ledgerSubmittingStep => 'Esitamine';

  @override
  String get ledgerSubmittingBody => 'Sinu Ledger kinnitas. Taotluse saatmine.';

  @override
  String get ledgerPendingStatus => 'Esitatud. Ootame kinnitust.';

  @override
  String get ledgerPendingBody =>
      'Võid selle sulgeda. Kontrollime edasi ega saada seda kunagi kaks korda.';

  @override
  String get ledgerCheckStatus => 'Kontrolli olekut';

  @override
  String get ledgerApprovalFailedTitle => 'Ei lõpetatud';

  @override
  String get ledgerApproveAgain => 'Kinnita uuesti';

  @override
  String get ledgerApprovalClose => 'Sulge';

  @override
  String get ledgerRejectedAfterSignature =>
      'Lükkasid Ledgeris taotluse tagasi. Kontrolli enne uut katset oma tegevusi.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Sinu Ledger katkestas ühenduse pärast kinnitamist. Kontrolli enne uut katset oma tegevusi.';

  @override
  String get ledgerErrorCheckActivity =>
      'Pärast Ledgeri kinnitust läks midagi valesti. Kontrolli enne uut katset oma tegevusi.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Jätkamiseks tõenda, et see oled sina.';

  @override
  String get ledgerErrorActionBlocked =>
      'See toiming pole Ledgeri kontode jaoks veel saadaval.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investeerimine on piiratud piirkonnas, kus sinu internetiühendus näib asuvat. Kui sa seal ei asu, kontrolli VPN-i seadeid.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investeerimine pole ajutiselt saadaval. Proovi hiljem uuesti.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Seda Ennustuste kontot Kute veel ei toeta.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Andmed muutusid. Vaata enne kinnitamist uuesti üle.';

  @override
  String get ledgerErrorNonceRejected =>
      'Taotlus aegus enne vastuvõtmist. Uuesti proovimiseks kinnita uuesti.';

  @override
  String get ledgerErrorVenueRejected =>
      'Taotlust ei võetud vastu. Sinu kontol ei muutunud midagi.';

  @override
  String get ledgerPriceUnavailable => 'Hind pole saadaval';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Saadaval: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Toiming';

  @override
  String get ledgerSummaryAmount => 'Summa';

  @override
  String get ledgerSummaryMarket => 'Turg';

  @override
  String get ledgerSummaryOutcome => 'Tulemus';

  @override
  String get ledgerSummaryShares => 'Osakud';

  @override
  String get ledgerSummaryMinProceeds => 'Saad vähemalt';

  @override
  String get ledgerSummaryDestination => 'Sihtkoht';

  @override
  String get ledgerSummaryFrom => 'Kust';

  @override
  String get ledgerSummaryTo => 'Kuhu';

  @override
  String get ledgerSummarySide => 'Pool';

  @override
  String get ledgerSummarySize => 'Suurus';

  @override
  String get ledgerSummaryLeverage => 'Finantsvõimendus';

  @override
  String get ledgerSummaryPriceType => 'Hind';

  @override
  String get ledgerSummaryLimitPrice => 'Halvim hind';

  @override
  String get ledgerSummaryFeeRate => 'Tasumäär';

  @override
  String get ledgerSummaryBuilder => 'Tasu saaja';

  @override
  String get ledgerSellSlippageNote =>
      'Müüb kohe parima saadaoleva hinnaga, kõige rohkem 5% alla praeguse ostuhinna.';

  @override
  String get ledgerSellTooSmall => 'See summa on müümiseks liiga väike.';

  @override
  String get ledgerSold => 'Müüdud';

  @override
  String get ledgerClaimTitle => 'Võta võidud kätte';

  @override
  String get ledgerClaimSubtitle =>
      'Iga kättesaamine kinnitatakse sinu Ledgeris.';

  @override
  String get ledgerClaimOneAtATime =>
      'Kättesaamised kinnitatakse üks turg korraga.';

  @override
  String get ledgerClaimNotReady =>
      'See tulemus pole veel lõplik. Proovi hiljem uuesti.';

  @override
  String get ledgerClaimRowSubmitted => 'Esitatud';

  @override
  String get ledgerClaimRowPending => 'Ootel';

  @override
  String get ledgerClaimSubmitted =>
      'Kättesaamine esitatud. Raha saabub pärast võrgu kinnitust.';

  @override
  String get ledgerWithdrawTitle => 'Võta välja Bitcoini';

  @override
  String get ledgerWithdrawSubtitle =>
      'Saadab sinu Ennustuste raha sinu Ledgeri Bitcoini kontole.';

  @override
  String get ledgerWithdrawDestination => 'Sinu Ledgeri Bitcoini konto';

  @override
  String get ledgerWithdrawCta => 'Väljavõtmiseks ühenda Ledger';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Tee see raha esmalt väljavõetavaks. See on eraldi kinnitus sinu Ledgeris.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Tee raha väljavõetavaks';

  @override
  String get ledgerWithdrawNotEnough =>
      'Sellel kontol pole selle summa jaoks piisavalt raha.';

  @override
  String get ledgerUnwrapSummary => 'Tee raha väljavõetavaks';

  @override
  String get ledgerUnwrapDone => 'Raha on väljavõtmiseks valmis';

  @override
  String get ledgerTransferTitle => 'Liiguta raha';

  @override
  String get ledgerMoveCta => 'Liigutamiseks ühenda Ledger';

  @override
  String get ledgerTransferDone => 'Raha liigutatud';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Ledgeriga investeerimine pole veel saadaval. Sinu Ledger näitaks andmete asemel koodi, seega hoiame selle praegu väljas.';

  @override
  String get depositToTrade => 'Investeerimiseks tee sissemakse';

  @override
  String get depositToPredict => 'Ennustamiseks tee sissemakse';

  @override
  String slipDepositIncoming(String amount) {
    return 'Sissemakse on teel · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Sinu raha on teel. Nupp avaneb, kui see kohale jõuab.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Sinu teist korraldust alles pannakse. Selle saad panna, kui see on valmis.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Sinu teist ennustust alles tehakse. Selle saad teha, kui see on valmis.';

  @override
  String get slipDepositAddMore => 'Lisa veel';

  @override
  String get slipDepositFailedNote =>
      'Sinu sissemakse ei õnnestunud. Võid uuesti sissemakse teha.';

  @override
  String get ledgerOrderStepsNote =>
      'Sinu Ledger võib küsida kuni kolme kinnitust: ühekordne tasu kinnitus, finantsvõimendus ja tellimus.';

  @override
  String get ledgerOrderMarketPrice => 'Turg';

  @override
  String get ledgerOrderTooSmall =>
      'See summa on alla minimaalse tellimuse suuruse.';

  @override
  String get ledgerOrderFilled => 'Täidetud';

  @override
  String get ledgerOrderPlaced => 'Tellimus esitatud';

  @override
  String get ledgerOrderCancelled => 'Tellimus tühistatud';

  @override
  String get ledgerCancelOrderSummary => 'Tühista tellimus';

  @override
  String get ledgerCancelOrderCta => 'Tühistamiseks ühenda Ledger';

  @override
  String get ledgerVerifyAddressTitle => 'Kontrolli aadressi oma Ledgeris';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Sinu bitcoin läheb sellele aadressile kontol $name. Kinnita Ledgeris ainult siis, kui see näitab sama aadressi.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Kohaletoimetamise aadress';

  @override
  String get ledgerVerifyAddressButton => 'Kontrolli Ledgeris';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Vaata oma Ledgerit. Kinnita ainult siis, kui aadress ühtib.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Sinu Ledgeri aadress ei ühti. Midagi ei ostetud.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'See Ledgeri konto ei saa oma aadressi näidata. Midagi ei ostetud.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Cash Appiga ostmiseks kinnita aadress oma Ledgeris.';

  @override
  String get routeUnavailableNothingSent =>
      'See ülekanne pole praegu saadaval. Midagi ei saadetud.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Selle ülekande miinimum on $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Selle ülekande maksimum on $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'See summa on alla selle ülekande miinimumi.';

  @override
  String get routeAmountTooLargeGeneric =>
      'See summa on üle selle ülekande maksimumi.';

  @override
  String get routeAmountLiquidity =>
      'See summa on suurem, kui marsruut praegu vastu võtta suudab. Proovi väiksemat summat.';

  @override
  String get settlementExpiredNothingSent =>
      'See hind aegus enne, kui midagi saadeti. Sinu kontolt ei lahkunud midagi.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Hind aegus, kui kinnitasid Ledgeris. Midagi ei saadetud. Vaata uus hind üle ja kinnita uuesti.';

  @override
  String get settlementRegistering =>
      'Saadetud. Sinu ülekande registreerimine.';

  @override
  String get settlementFundingUnknownBody =>
      'Me ei saanud kinnitada, kas sinu ülekanne lahkus. Kontrollime ja me ei saada seda uuesti.';

  @override
  String get withdrawalStillSettlingBody =>
      'Sinu väljamakse on saadetud ja veel arveldamisel. Jälgime seda ega saada seda uuesti.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Varasem väljamakse on veel arveldamisel, seega midagi uut ei saadetud. Proovi uuesti, kui see on lõpetatud.';

  @override
  String get settlementBlockedPending =>
      'Selle marsruudi eelmist ülekannet veel kontrollitakse. Proovi uuesti, kui see on lahendatud.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Hind muutus enne, kui midagi saadeti. Sinu kontolt ei lahkunud midagi. Jätkamiseks kinnita uuesti.';

  @override
  String get ledgerFundInvestingTitle => 'Lisa Bitcoini Investeerimisse';

  @override
  String get ledgerFundInvestingSubtitle => 'Sinu Ledgerist';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Sinu Ledger palub kinnitada $count korda: esmalt tagasimakse aadress, seejärel Bitcoini tehing.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Raha ei saa kasutada enne, kui Bitcoini võrk tehingu kinnitab. See võib võtta tund aega või rohkem.';

  @override
  String get ledgerFundAmountLabel => 'Saadetav summa';

  @override
  String get ledgerFundConnectCta => 'Investeerimiseks ühenda Ledger';

  @override
  String get ledgerFundApproveCta => 'Kinnita Ledgeris';

  @override
  String get ledgerFundStepConnect => 'Ühenda Ledger ja ava Bitcoini rakendus';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Kontrolli tagasimakse aadressi Ledgeris ja kinnita';

  @override
  String get ledgerFundStepQuote => 'Hinna hankimine';

  @override
  String get ledgerFundStepPrepare => 'Tehingu ettevalmistamine';

  @override
  String get ledgerFundStepSign =>
      'Kontrolli summat ja aadressi Ledgeris ja kinnita';

  @override
  String get ledgerFundStepBroadcast => 'Saatmine Bitcoini võrku';

  @override
  String get ledgerFundReviewRefund => 'Tagasimakse aadress';

  @override
  String get ledgerFundReviewExpires => 'Hind kehtib';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Enne kinnitamist kontrolli, et Ledgeri aadress ja summa ühtivad selle ekraaniga.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin saadetud';

  @override
  String get ledgerFundSentDetail => 'Ootame kinnitusi.';

  @override
  String get ledgerFundInvalidAmount => 'Sisesta kehtiv summa.';

  @override
  String get ledgerFundGenericError =>
      'Midagi läks valesti. Midagi ei saadetud. Proovi uuesti.';

  @override
  String get ledgerFundQuoteFailed =>
      'Me ei saanud hinda. Midagi ei saadetud. Proovi uuesti.';

  @override
  String get ledgerFundBuildFailed =>
      'Me ei saanud seda tehingut ette valmistada. Midagi ei saadetud.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Allkirjastatud tehing ei vasta sellele, mille üle vaatasid. Midagi ei saadetud.';

  @override
  String get ledgerFundAddressMismatch =>
      'Sinu Ledgeri aadress ei vasta sellele kontole. Midagi ei saadetud.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Enne sellega raha liigutamist impordi see Ledger uuesti.';

  @override
  String get ledgerFundRouteUnavailable =>
      'See ülekanne pole praegu saadaval. Midagi ei saadetud.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Me ei saanud kinnitada, kas see saadeti. Kontrolli enne uut katset oma Ledgeri kontot.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Võta välja Ledgeri Bitcoini';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Väljamaksed sinu Ledgerisse pole veel saadaval.';

  @override
  String get ledgerWithdrawAmountLabel => 'Väljavõetav summa';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Sinu saldot ei õnnestunud laadida.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'See on rohkem, kui sul saadaval on.';

  @override
  String get ledgerWithdrawConnectCta => 'Väljavõtmiseks ühenda Ledger';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Kontrolli vastuvõtuaadressi Ledgeris ja kinnita';

  @override
  String get ledgerWithdrawStepSend => 'Kinnita ülekanne Ledgeris';

  @override
  String get ledgerWithdrawReviewSend => 'Sa võtad välja';

  @override
  String get ledgerWithdrawReviewReceive => 'Saad umbes';

  @override
  String get ledgerWithdrawReviewTo => 'Sinu Ledgerisse';

  @override
  String get ledgerWithdrawSentMessage => 'Väljamakse saadetud';

  @override
  String get ledgerPmFundExplainerTitle => 'Lisa bitcoini Ennustustesse';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Enne alustamist vaata, kuidas see sinu Ledgeriga töötab.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kinnitust sinu Ledgeris',
      one: '1 kinnitus sinu Ledgeris',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Esmalt kinnitad bitcoini tehingu. Pärast selle saabumist kinnitad veel korra, et raha kasutatavaks teha.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin vajab kinnitusi';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Sinu bitcoin saabub pärast võrgu kinnitust. Tavaliselt võtab see 10 kuni 60 minutit.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Raha pole kohe kasutatav';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Kuni sa pole raha oma Ledgeris kasutatavaks teinud, ei saa seda ennustusteks kasutada.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Loo minu Ennustuste konto';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Sellel Ledgeril pole veel Ennustuste kontot. Kute loob sinu Ledgeriga seotud konto. Kinnitust ega tasu pole vaja.';

  @override
  String get ledgerPmDeployConfirmHint => 'Jätkamiseks märgi ülal olev ruut.';

  @override
  String get ledgerPmExplainerContinue => 'Jätka';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Võta välja oma Ledgerisse';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Sinu vaba raha konverteeritakse bitcoiniks ja saadetakse Ledgeri aadressile, mille kinnitad seadmes.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Väljamaksed sinu Ledgerisse pole veel saadaval.';

  @override
  String get ledgerPmWithdrawPositionsTitle => 'Avatud ennustused jäävad alles';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Välja saab võtta ainult vaba raha. Selle lisamiseks müü ennustus või võta see esmalt kätte.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sul on $count avatud ennustust. Neid ei saa välja võtta. Müü need või võta need esmalt kätte.',
      one:
          'Sul on 1 avatud ennustus. Seda ei saa välja võtta. Müü see või võta see esmalt kätte.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kinnitust sinu Ledgeris',
      one: '1 kinnitus sinu Ledgeris',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Kui osa sinu rahast on ennustustes kasutusel, kinnitad esmalt selle vabastamise. Seejärel kinnitad ülekande.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Sinu Ledger näitab koodi';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Saabub pärast kinnitusi';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin saadetud';

  @override
  String get ledgerPmFundSentDetail => 'Ootame kinnitusi.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Konverteerimine esitatud';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Sinu raha on saadaval pärast võrgu kinnitust.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Väljamakse saadetud';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Saabub pärast Orchestra ja võrgu kinnitust.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Sinu Ledger palub sul nüüd kaks korda kinnitada: tagasimakse aadress ja seejärel bitcoini tehing. Pärast bitcoini saabumist kinnitad veel korra, et raha kasutatavaks teha.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Raha ei saa ennustusteks kasutada enne, kui bitcoin on kinnitatud ja sa oled raha kasutatavaks teinud.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Esmalt luuakse sinu Ennustuste konto. Kinnitust ega tasu pole vaja.';

  @override
  String get ledgerPmFundConnectCta => 'Jätkamiseks ühenda Ledger';

  @override
  String get ledgerPmFundStepPlan => 'Sinu Ennustuste konto kontrollimine';

  @override
  String get ledgerPmFundStepQuote =>
      'Kontrolli tagasimakse aadressi Ledgeris ja kinnita. Seejärel hangime hinna.';

  @override
  String get ledgerPmFundReviewAccount => 'Ennustuste konto';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Pärast bitcoini saabumist tee raha Ennustustes kasutatavaks veel ühe Ledgeri kinnitusega.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'See Ennustuste konto ei saa sinu Ledgerist raha vastu võtta. Midagi ei saadetud.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Kinnita esmalt oma Ennustuste konto loomine. Midagi ei saadetud.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Sinu Ennustuste kontot alles luuakse. Proovi minuti pärast uuesti. Midagi ei saadetud.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Üks aadress ei vastanud sellele Ledgerile. Midagi ei saadetud.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Me ei saanud sinu Ennustuste kontot lugeda. Midagi ei saadetud. Proovi uuesti.';

  @override
  String get ledgerPmMakeAvailableCta => 'Tee raha kasutatavaks';

  @override
  String get ledgerPmMakeAvailableTitle => 'Tee raha kasutatavaks';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Kasuta saabunud raha ennustusteks';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Osa raha on saabunud, kuid pole veel ennustusteks kasutatav.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Sinu bitcoin saabus sinu Ennustuste kontole. Veel üks samm konverteerib selle rahaks, mida ennustused kasutavad.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Sinu Ledger palub ühe kinnituse. See näitab koodi, mitte andmeid, seega kontrolli summat esmalt siin.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Kasutatavaks tehtav summa';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Saabunud raha, mida kasutatavaks teha, pole ootel.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Kontrollime seda konverteerimist veel. Sul pole vaja seda uuesti kinnitada.';

  @override
  String get settlementOpenLedgerAccount => 'Ava Ledgeri konto';

  @override
  String get routePausedBody =>
      'See toiming on praegu peatatud. Sinu saldosid ja ootel ülekandeid see ei mõjuta.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID pole praegu saadaval. Jätkamiseks sisesta Kute PIN.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Sinu sõrmejälg pole praegu saadaval. Jätkamiseks sisesta Kute PIN.';

  @override
  String get stepUpBiometricChanged =>
      'Selle telefoni Face ID muutus. Jätkamiseks sisesta Kute PIN.';

  @override
  String get stepUpDetailsChanged =>
      'Summa, hind või sihtkoht muutus pärast kinnitamist. Kontrolli andmeid ja kinnita uuesti.';

  @override
  String get stepUpReviewAgain => 'Vaata uuesti üle';

  @override
  String stepUpReasonSend(String amount) {
    return 'Kinnita summa $amount saatmine';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Kinnita ennustus $amount';
  }

  @override
  String get stepUpReasonSell => 'Kinnita oma positsiooni müük';

  @override
  String stepUpReasonOrder(String market) {
    return 'Kinnita oma tellimus: $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Kinnita sissemakse $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Kinnita väljamakse $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Näita oma taastefraasi';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Lülitu: $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Eemalda see rahakott';

  @override
  String get stepUpReasonBiometrics => 'Muuda biomeetrilist avamist';

  @override
  String get removeWalletNotBackedUpTitle => 'See rahakott pole varundatud';

  @override
  String get removeWalletNotBackedUpBody =>
      'Kui eemaldad selle ilma oma 12 sõnata, ei saa sa seda tagasi.';

  @override
  String get removeWalletBackUpFirst => 'Varunda esmalt';

  @override
  String get removeWalletAnyway => 'Eemalda ikkagi';

  @override
  String get pendingIntentExpired =>
      'Sinu järjekorras olev tellimus aegus. Selle esitamiseks kinnita see uuesti.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kinnita oma $count portfelli tellimust',
      one: 'Kinnita oma portfelli tellimus',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Sinu kinnitus aegus. Esita see tellimus uuesti.';

  @override
  String get stepUpApprovalExpired =>
      'Sinu kinnitus aegus. Jätkamiseks kinnita uuesti.';

  @override
  String get feeUiEstimatedFee => 'Hinnanguline tasu';

  @override
  String get feeUiYouReceiveAtLeast => 'Saad vähemalt';

  @override
  String get feeUiShownBeforeYouConfirm => 'Näidatakse enne kinnitamist';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Sisaldub summas, mille saad';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Hinnang. Täpsed tasud näidatakse enne kinnitamist.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Võetakse summast, mille saadad.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute tasu ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Sisaldab sinu sõbrasoodustust $discount.';
  }

  @override
  String get feeUiUnavailable => 'Pole saadaval';

  @override
  String get feeUiEnterAnAmount => 'Sisesta summa';

  @override
  String get feeUiCalculating => 'Arvutamine…';

  @override
  String get feeUiUnavailableRetry => 'Pole saadaval · Proovi uuesti';

  @override
  String get feeUiTotalUnavailable => 'Kogusumma pole saadaval';

  @override
  String get feeUiExchangeFeeEstimate => 'Vahetustasu hinnang';

  @override
  String get feeUiKuteFee => 'Kute tasu';

  @override
  String get feeUiPolymarketFee => 'Polymarketi tasu';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Hinnanguline tulu pärast tasusid';

  @override
  String get feeUiConversionFeeEstimate => 'Konverteerimistasu hinnang';

  @override
  String get feeUiBridgeWithdrawalFee => 'Silla väljamakse tasu';

  @override
  String get feeUiNetworkFee => 'Võrgutasu';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoini võrgutasu';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Näidatakse Ledgeris enne allkirjastamist';

  @override
  String get feeUiCoveredByRelayer => 'Katab edastaja';

  @override
  String get feeUiPaidFee => 'Makstud tasu';

  @override
  String get feeUiFeeRebate => 'Tasu tagastus';

  @override
  String get feeUiPaidTradingFee => 'Makstud tehingutasu';

  @override
  String get feeUiNotReportedInActivity => 'Tegevustes pole kajastatud';

  @override
  String get feeUiProviderQuote => 'Teenusepakkuja pakkumine';

  @override
  String get feeUiEntryHistoryUnavailable => 'Sisenemise ajalugu pole saadaval';

  @override
  String get feeUiEntryCapitalUnavailable => 'Sisenemiskapital pole saadaval';

  @override
  String get feeUiAvailableAfterSelling => 'Saadaval pärast müüki';

  @override
  String get feeUiVsHoldingBitcoin => 'võrreldes Bitcoini hoidmisega';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Positsioon võrreldes Bitcoini hoidmisega';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Hinnanguline · Bitcoini päevahinnad · enne tasusid';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Praegune positsioon · Bitcoini sisenemise päevahinnad · enne tasusid';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Parem kui Bitcoini hoidmine.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Halvem kui Bitcoini hoidmine.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Sisaldub konverteerimises. Lisanduda võivad ka võrgutasud ja vahetuskursi vahe.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Kui täidetakse taker-tellimusena. Maker-tasud võivad olla madalamad.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Lõplik tasu sõltub täitmise hinnast.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Täidetud tehingu väärtuselt. Lõplikud tasud võivad erineda. Tagastusi ei arvata maha.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Platvormi tasu sõltub turust. Kute tasu on näidatud allpool.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Sisaldab Kute builder-tasu, kui see on olemas.';

  @override
  String get feeUiTransferFee => 'Ülekandetasu';

  @override
  String get feeUiNotQuotedByVenue => 'Platvorm ei ole pakkunud';

  @override
  String get coinLabelHint => 'Anna sellele nimi';

  @override
  String get coinBlockHeight => 'Ploki kõrgus';

  @override
  String get coinsEmptyHint =>
      'Mündid ilmuvad siia, kui see rahakott on sünkroonitud.';

  @override
  String get coinLabelsLocal =>
      'Sildid jäävad sellesse seadmesse. Sinu taastefraas neid ei taasta.';

  @override
  String get coinLabelInheritedHint =>
      'Tehingu sildi kasutamiseks jäta tühjaks.';

  @override
  String get coinLabelSaveFailed =>
      'Silti ei õnnestunud salvestada. Proovi uuesti.';

  @override
  String get coinAddTransactionLabel => 'Lisa tehingule silt';

  @override
  String get coinTransactionLabel => 'Tehingu silt';

  @override
  String get coinDetails => 'Mündi üksikasjad';

  @override
  String get coinAddLabel => 'Lisa mündile silt';

  @override
  String get coinLabel => 'Mündi silt';

  @override
  String get coinOutput => 'Väljund';

  @override
  String get coinSelection => 'Müntide valik';

  @override
  String get coinSelectionAutomatic => 'Automaatne';

  @override
  String get coinSelectionHelp =>
      'Vali kulutatavad mündid. Automaatse valiku jaoks jäta kõik valimata.';

  @override
  String get coinSelectionInsufficient =>
      'Valitud mündid peavad katma makse ja võrgutasu.';

  @override
  String get feeUiAddFundsToContinue => 'Jätkamiseks lisa raha';

  @override
  String get feeUiPriceUnavailable => 'Hind pole saadaval';

  @override
  String get feeUiEstimateUnavailable => 'Hinnang pole saadaval';

  @override
  String get feeUiVariesByMarket => 'Sõltub turust';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Saadaval pärast konto seadistamist';

  @override
  String get feeUiChooseALargerAmount => 'Vali suurem summa';

  @override
  String get feeUiShownInCashApp => 'Näidatakse Cash Appis';

  @override
  String get feeUiInsufficientBalance => 'Ebapiisav saldo';

  @override
  String get feeUiUpdatingBalance => 'Saldo uuendamine';

  @override
  String get feeUiBalanceUnavailable => 'Saldo pole saadaval';

  @override
  String get walletImportedConfirmation => 'Rahakott imporditud';

  @override
  String get errorCopyGeneric => 'Midagi läks valesti. Proovi uuesti.';

  @override
  String get errorCopyOffline =>
      'Paistab, et oled võrguühenduseta. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get errorCopyTimeout => 'See võttis liiga kaua aega. Proovi uuesti.';

  @override
  String get errorCopyLocked => 'Ava esmalt Kute ja proovi siis uuesti.';

  @override
  String get errorCopyBusy =>
      'Sinu rahakott veel sünkroonib. Proovi hetke pärast uuesti.';

  @override
  String get errorCopyInsufficientFunds =>
      'Raha ei piisa selle summa ja võrgutasu katmiseks.';

  @override
  String get errorCopyInvalidInput => 'Kontrolli sisestatut ja proovi uuesti.';

  @override
  String get sendAmountUnitTitle => 'Summa ühik';

  @override
  String get sendAmountUnitSubtitle =>
      'Vali ühik, milles soovid summa sisestada.';

  @override
  String get sendUnitSats => 'Bitcoin, sats\'ides';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'USA dollar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brasiilia reaal';

  @override
  String get currencyNameGbp => 'Suurbritannia nael';

  @override
  String get currencyNameChf => 'Šveitsi frank';

  @override
  String get chartToolTrendLine => 'Trendijoon';

  @override
  String get chartToolLevel => 'Horisontaalne tase';

  @override
  String get chartToolRay => 'Kiir';

  @override
  String get chartToolRectangle => 'Ristkülik';

  @override
  String get chartToolFibonacci => 'Fibonacci tagasitõmme';

  @override
  String get chartToolText => 'Tekstimärkus';

  @override
  String get chartToolHorizontalRay => 'Horisontaalne kiir';

  @override
  String get chartToolVerticalLine => 'Vertikaalne joon';

  @override
  String get chartToolExtendedLine => 'Pikendatud joon';

  @override
  String get chartToolParallelChannel => 'Paralleelkanal';

  @override
  String get chartToolLongPosition => 'Long-positsioon';

  @override
  String get chartToolShortPosition => 'Short-positsioon';

  @override
  String get chartToolPriceRange => 'Hinnavahemik';

  @override
  String get chartToolDateRange => 'Kuupäevavahemik';

  @override
  String get chartToolDateAndPriceRange => 'Kuupäeva- ja hinnavahemik';

  @override
  String get chartToolsButton => 'Tööriistad';

  @override
  String get chartStyleTitle => 'Graafiku stiil';

  @override
  String get hlAdvancedChart => 'Täpsem graafik';

  @override
  String get optionAdvancedChartSub => 'Joonised ja indikaatorid';

  @override
  String get optionAboutMarketSub => 'Statistika ja tellimusraamat';

  @override
  String get optionAddMarginSub => 'Likvideerimisest kaugemale';

  @override
  String get optionPositionDetailsSub => 'Suurus, sisenemine ja rahastamine';

  @override
  String optionEndsOn(String date) {
    return 'Lõpeb $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Lõppes $date';
  }

  @override
  String get optionHowItResolves => 'Kuidas see lahendatakse';

  @override
  String get optionViewMarketSub => 'Graafik ja tõenäosused';

  @override
  String get optionPredictionDetailsSub => 'Osakud ja makstud hind';

  @override
  String get optionProtectSellSub => 'Müü oma hinnaga';

  @override
  String get chartStyleCandles => 'Küünlad';

  @override
  String get chartStyleHollow => 'Õõnsad küünlad';

  @override
  String get chartStyleBars => 'Tulbad';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Joon';

  @override
  String get chartStyleArea => 'Ala';

  @override
  String get chartStyleBaseline => 'Baasjoon';

  @override
  String get chartToolGroupLines => 'Jooned';

  @override
  String get chartToolGroupShapes => 'Kujundid';

  @override
  String get chartToolGroupPositions => 'Positsioonid';

  @override
  String get chartToolGroupMeasure => 'Mõõtmine';

  @override
  String get chartToolGroupNotes => 'Märkused';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Paigutamiseks puuduta graafikut: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Joonistamiseks lohista graafikul: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Kohandamiseks lohista pidet, liigutamiseks lohista joont.';

  @override
  String get chartHintPickTool =>
      'Vali tööriist või puuduta joonist selle muutmiseks.';

  @override
  String get chartMoveOrderTitle => 'Liiguta tellimust';

  @override
  String get chartMoveOrderCta => 'Liiguta tellimust';

  @override
  String chartOrderMoved(String price) {
    return 'Tellimus liigutati hinnale $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Tellimust ei õnnestunud liigutada. See on endiselt samas kohas.';

  @override
  String get chartUndo => 'Võta tagasi';

  @override
  String get chartRedo => 'Tee uuesti';

  @override
  String get chartDelete => 'Kustuta joonis';

  @override
  String get chartMagnet => 'Haaku küünla hindadele';

  @override
  String get chartNoteHint => 'Lisa sellele graafikule märkus';

  @override
  String get chartEditNote => 'Muuda märkust';

  @override
  String get chartNeutralColor => 'Neutraalne värv';

  @override
  String get chartUpColor => 'Roheline';

  @override
  String get chartDownColor => 'Punane';

  @override
  String get chartHighlightColor => 'Merevaik';

  @override
  String get chartVolume => 'Maht';

  @override
  String get chartLogScale => 'Logaritmskaala';

  @override
  String get chartVwapWindow => 'VWAP kuvatud küünalde ulatuses';

  @override
  String get chartIndicators => 'Indikaatorid';

  @override
  String get chartInterval => 'Intervall';

  @override
  String get chartIntervalMinute => '1 minut';

  @override
  String get chartIntervalMinuteHint => 'Liikumised reaalajas';

  @override
  String get chartIntervalFiveMinutes => '5 minutit';

  @override
  String get chartIntervalFiveMinutesHint => 'Tänased kõikumised';

  @override
  String get chartIntervalFifteenMinutes => '15 minutit';

  @override
  String get chartIntervalFifteenMinutesHint => 'Viimane päev';

  @override
  String get chartIntervalHour => '1 tund';

  @override
  String get chartIntervalHourHint => 'Viimased päevad';

  @override
  String get chartIntervalFourHours => '4 tundi';

  @override
  String get chartIntervalFourHoursHint => 'Viimased nädalad';

  @override
  String get chartIntervalDay => '1 päev';

  @override
  String get chartIntervalDayHint => 'Viimased kuud';

  @override
  String get chartIntervalWeek => '1 nädal';

  @override
  String get chartIntervalWeekHint => 'Pikas plaanis';

  @override
  String get chartSelectTool => 'Vali ja muuda jooniseid';

  @override
  String get chartStopDrawing => 'Lõpeta joonistamine';

  @override
  String get chartRemoveAllTitle => 'Eemalda kõik joonised';

  @override
  String get chartRemoveAllBody =>
      'Kõik selle graafiku joonised eemaldatakse. Tagasivõtmine toob need tagasi, kuni graafik on avatud.';

  @override
  String get chartRemoveAllCta => 'Eemalda kõik';

  @override
  String get portfolioPerformanceUnavailable => 'Tulemused pole saadaval';

  @override
  String get portfolioStatRealized => 'Realiseeritud kasum';

  @override
  String get portfolioStatAmountPredicted => 'Summa ennustustes';

  @override
  String get portfolioStatCount => 'Ennustused';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares osakut hinnaga $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Vaata ennustus üle';

  @override
  String get ledgerBetMaxSpend => 'Maksimaalne kulu';

  @override
  String get ledgerBetMinShares => 'Minimaalsed osakud enne tasusid';

  @override
  String get ledgerBetWorstPrice => 'Maksimaalne hind';

  @override
  String get ledgerBetVerifyCash =>
      'Ühenda Ledger, et kontrollida oma Ennustuste saldot ja avatud tellimusi.';

  @override
  String get ledgerBetCashUnavailable =>
      'Sinu Ennustuste saldot ja avatud tellimusi ei õnnestunud kontrollida. Proovi uuesti.';

  @override
  String get ledgerBetInsufficientCash =>
      'See ennustus ületab sinu vaba raha. Tee sissemakse või tee saabunud raha esmalt kasutatavaks.';

  @override
  String get ledgerBetPending =>
      'Eelmist ennustust alles kinnitatakse. Kontrolli enne uue tegemist selle olekut.';

  @override
  String get ledgerBetSubmitted => 'Ennustus esitatud';

  @override
  String get ledgerBetDetailsChanged =>
      'Turu või konto andmed muutusid. Vaata ennustus uuesti üle.';

  @override
  String get ledgerBetUnavailable =>
      'See Ledgeri konto ei saa veel ennustusi teha.';

  @override
  String get ledgerBetCheckStatus => 'Kontrolli ennustuse olekut';

  @override
  String get chartPriceDelayed => 'Hind viivitusega';

  @override
  String get chartMaxLeverage => 'Maksimaalne finantsvõimendus';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Sinu investeering';

  @override
  String get chartBoughtAt => 'Ostuhind';

  @override
  String get chartSoldAt => 'Müügihind';

  @override
  String get chartManage => 'Halda';

  @override
  String get chartPositionSize => 'Positsiooni suurus';

  @override
  String get chartLeverage => 'Finantsvõimendus';

  @override
  String get chartLiquidationPrice => 'Likvideerimishind';

  @override
  String get chartYouHold => 'Sul on';

  @override
  String polyPosIfReaches(String side) {
    return 'Kui $side jõuab';
  }

  @override
  String get polyPosWorthNow => 'Väärtus praegu';

  @override
  String get polyPosWorthThen => 'Väärtus siis';

  @override
  String get polyPosNow => 'Praegu';

  @override
  String polyPosIfWins(String side) {
    return 'Kui $side võidab';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Sea müük $percent% juures';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'ostust saati hinnaga $price';
  }

  @override
  String get polyPosDragHint => 'Lohista nõela, et näha, palju see väärt oleks';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent alates $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Sinu keskm. $price';
  }

  @override
  String get chartNoData => 'Graafiku andmed puuduvad';

  @override
  String get ledgerBetPrepared =>
      'Kulutamine lubatud. Jätkamiseks vaata oma ennustus üle.';

  @override
  String get moveAddPredictions => 'Lisa Ennustustesse';

  @override
  String get moveAddInvesting => 'Lisa Investeerimisse';

  @override
  String get moveWithdrawPredictions => 'Võta välja Ennustustest';

  @override
  String get moveWithdrawInvesting => 'Võta välja Investeerimisest';

  @override
  String get moveBuyBitcoin => 'Osta bitcoini';

  @override
  String get dollarDeposit => 'Sissemakse Dollaritesse';

  @override
  String get dollarWithdrawal => 'Dollari väljamakse';

  @override
  String get moveSellBitcoin => 'Müü bitcoini';

  @override
  String get moveTransfer => 'Liiguta raha';

  @override
  String get moveVerb => 'Liiguta';

  @override
  String get moveToBitcoin => 'Vii Bitcoini';

  @override
  String get moveAdd => 'Lisa';

  @override
  String get moveWithdraw => 'Võta välja';

  @override
  String get moveBuy => 'Osta';

  @override
  String get moveSell => 'Müü';

  @override
  String get moveFailure =>
      'Liigutamist ei õnnestunud lõpule viia. Kontrolli enne uut katset selle olekut.';

  @override
  String get moveInvestingBalance => 'Sinu Investeerimise saldo';

  @override
  String moveAmountArrived(String amount) {
    return '$amount jõudis sinu kulutuskontole';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount saadetud: $name. Ootame kinnitust.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehingut',
      one: '1 tehing',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Luba ennustuste kulutamine';

  @override
  String get ledgerSummaryContracts => 'Lubatud lepingud';

  @override
  String get ledgerPmEnableShareTrading =>
      'Luba müümine ja võitude kättesaamine';

  @override
  String get feeBitcoinNetwork => 'Bitcoini võrk';

  @override
  String get feeLightningNetwork => 'Lightning-makse';

  @override
  String get feePredictions => 'Ennustuste tehingud';

  @override
  String get feeConversion => 'Valuuta konverteerimine';

  @override
  String get feeApp => 'Rakenduse tasu';

  @override
  String get feeNoHistory => 'Sellel perioodil tasusid pole';

  @override
  String get feeTotalPaid => 'Tasud kokku';

  @override
  String feeShareOfTotal(String share) {
    return '$share% kogusummast';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehingut',
      one: '1 tehing',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Viimased $count minutit';
  }

  @override
  String get investingMinimumOrderUnknown =>
      'Alla minimaalse tellimuse suuruse.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Miinimum on $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Iga tellimus peab olema vähemalt $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount võetakse sinu Investeerimise saldost.';
  }

  @override
  String get investingThinMarket =>
      'See turg on praegu õhuke. Võid saada näidatust halvema hinna.';

  @override
  String get investingFeeApprovalFailed =>
      'Tasu kinnitamine jäi lõpetamata. Proovi uuesti.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Investeerimise tasude seadeid ei õnnestunud kontrollida. Proovi uuesti.';

  @override
  String get investingViewOrders => 'Vaata tellimusi';

  @override
  String get investingViewPositions => 'Vaata positsioone';

  @override
  String get investingBought => 'Ostetud';

  @override
  String get investingSold => 'Müüdud';

  @override
  String get investingBalanceUpdating => 'Sinu saldo uueneb hetke pärast.';

  @override
  String get investingNoFillConfirmed => 'Täitmist pole kinnitatud';

  @override
  String get investingPartiallyClosed => 'Osaliselt suletud';

  @override
  String get investingPositionClosed => 'Positsioon suletud';

  @override
  String get investingAmountClosed => 'Suletud summa';

  @override
  String get investingExitPrice => 'Väljumishind';

  @override
  String get investingProfitBeforeCosts =>
      'Kasum / kahjum (enne tasusid ja rahastamist)';

  @override
  String get investingStillOpen => 'Endiselt avatud';

  @override
  String get investingOrderAccepted => 'Tellimus esitatud';

  @override
  String get investingCloseOrderAccepted => 'Sulgemistellimus esitatud';

  @override
  String get investingOrderPendingFill =>
      'Sinu tellimus võeti vastu. See võib täituda aja jooksul. Saad selle Investeerimises üle vaadata või tühistada.';

  @override
  String get investingCurrentPrice => 'Praegune hind';

  @override
  String get investingInsufficientBalance =>
      'Selle tehingu jaoks pole piisavalt saldot.';

  @override
  String get investingTradeRejected =>
      'Platvorm lükkas selle taotluse tagasi. Vaata enne uut katset oma tellimused üle.';

  @override
  String get investingSubmissionUnknown =>
      'Platvorm pole tulemust kinnitanud. Kontrolli enne uut katset oma tellimusi ja saldot.';

  @override
  String get betConfirmingWithVenue => 'Kinnitatakse Polymarketiga…';

  @override
  String get investingConfirmingWithExchange => 'Kinnitatakse platvormiga…';

  @override
  String get investingOrderNotPlaced =>
      'See tellimus ei läinud läbi. Midagi ei esitatud.';

  @override
  String get investingApprovalExpired =>
      'Kinnitus aegus. Vaata tehing üle ja kinnita uuesti.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute piirab sinu piirkonnas finantsvõimenduse ${max}x-ni.';
  }

  @override
  String get investingMarginMode => 'Marginaali režiim';

  @override
  String get investingCrossMargin => 'Jagatud saldo';

  @override
  String get investingIsolatedMargin => 'Eraldi saldo';

  @override
  String get investingReturnOnInvestment => 'Investeeringu tootlus';

  @override
  String get investingCollateral => 'Tagatis';

  @override
  String get investingFundingPaid => 'Makstud rahastamistasu';

  @override
  String get investingFundingReceived => 'Saadud rahastamistasu';

  @override
  String get investingDepositsUnavailable =>
      'Investeerimise sissemaksed pole ajutiselt saadaval';

  @override
  String get investingWithdrawalsUnavailable =>
      'Investeerimise väljamaksed pole ajutiselt saadaval';

  @override
  String get betReceiptCost => 'Maksumus';

  @override
  String get betReceiptPayout => 'Väljamakse võidu korral';

  @override
  String get betReceiptUpdating => 'Lõplikud summad uuenevad.';

  @override
  String get betViewPrediction => 'Vaata ennustust';

  @override
  String get betSaleProceeds => 'Tulu enne tasusid';

  @override
  String get betSaleReturn => 'Hinnanguline kasum / kahjum enne tasusid';

  @override
  String get betAddFundsToPredict => 'Ennustamiseks lisa raha';

  @override
  String get betMarketNotReady =>
      'See turg pole veel avatud. Proovi hetke pärast uuesti.';

  @override
  String get betSaleNoBuyers =>
      'Keegi ei osta praegu seda tulemust. Võid oodata või oma osakud alles jätta.';

  @override
  String get betSaleTooThin =>
      'Selle hinnaga pole piisavalt ostjaid. Proovi väiksemat summat või oota.';

  @override
  String get betSaleBalanceChanged =>
      'Sinu saadaolevad osakud muutusid. Värskenda positsiooni ja vaata uuesti üle.';

  @override
  String get betMarketEndedReview =>
      'See turg on lõppenud. Saadaolevate toimingute nägemiseks värskenda positsiooni.';

  @override
  String get betApprovalRefresh =>
      'Sinu kinnitust ei õnnestunud kontrollida. Vaata toiming uuesti üle.';

  @override
  String get betActionNotCompleted =>
      'See toiming jäi lõpetamata. Kontrolli enne uut katset oma saldot ja tegevusi.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krüpto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Aktsiad';

  @override
  String get investingCommodities => 'Toorained';

  @override
  String get investingIndices => 'Indeksid';

  @override
  String get investingPrelaunch => 'Eelturg';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Madal likviidsus';

  @override
  String get investingStats => 'Statistika';

  @override
  String investingAboutMarket(String name) {
    return 'Teave: $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Selle hoidmine maksab praeguse määra järgi umbes $amount päevas.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Praeguse määra järgi makstakse sellele positsioonile umbes $amount päevas ja see võib muutuda kuluks.';
  }

  @override
  String get investingCancelled => 'Tellimus tühistatud';

  @override
  String get investingAllCancelled => 'Tellimused tühistatud';

  @override
  String get investingRecurringStopped => 'Tellimus peatatud';

  @override
  String get investingCancelUnconfirmed =>
      'Tühistamine pole kinnitatud. Kontrolli enne uut katset oma avatud tellimusi.';

  @override
  String get investingOrderType => 'Tellimuse tüüp';

  @override
  String get investingReference => 'Tellimuse viide';

  @override
  String get investingCloseRemainderNote =>
      'Sinu saldo uueneb hetke pärast. Kontrolli avatud tellimustest, kas mõni sulgemistellimus on veel alles.';

  @override
  String get betSalePending => 'Müügi olek ootel';

  @override
  String get betSalePendingDetail =>
      'Täitmist pole veel kinnitatud. Kontrolli enne uut katset oma positsioone ja avatud tellimusi.';

  @override
  String get betClaimUpdating =>
      'Kättesaamine kinnitatud. Krediteeritud summa uueneb.';

  @override
  String get betClaimAdded => 'Lisatud sinu Ennustuste saldole.';

  @override
  String get investingCancellationIncomplete =>
      'Mõnda tellimust ei õnnestunud tuvastada. Midagi ei tühistatud. Värskenda tellimusi ja proovi uuesti.';

  @override
  String get investingOrderCount => 'Tellimused';

  @override
  String get investingCancellationDetails =>
      'Juba täidetud summad jäävad sinu kontole.';

  @override
  String get betPreviousOrderChecked =>
      'Eelmine tellimus kontrollitud. Vaata enne jätkamist oma tellimused ja saldo üle.';

  @override
  String get walletPortfolioAction => 'Portfell';

  @override
  String get seeFullPortfolioAndActivity => 'Näita kogu portfelli ja tegevusi';

  @override
  String get walletActionsWalletChanged =>
      'Rahakott muutus. Jätkamiseks ava toimingute menüü uuesti.';

  @override
  String get ledgerBuilderReviewEach =>
      'Vaata iga ennustus oma Ledgeris üle. Seadistamine või ebakindel esitamine peatab portfelli.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Saadaoleva raha kontrollimiseks ühenda Ledger.';

  @override
  String get builderRunPaused =>
      'Portfell peatatud. Vaata enne jätkamist ülaltoodud olek üle.';

  @override
  String get builderRunReviewRemaining => 'Vaata ülejäänud ennustused üle';

  @override
  String get builderRunSummary => 'Portfelli esitamised';

  @override
  String get builderOrderStatusPending =>
      'Tellimuse olek ootel. Kontrolli enne jätkamist selle olekut.';

  @override
  String get investingTwapPending =>
      'Sinu eelmine ajastatud tellimus võib juba käia. Uued ajastatud tellimused on blokeeritud, kuni selle olek on teada. Kontrolli enne jätkamist oma Hyperliquidi kontot.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Eelmine ajastatud tellimus võeti vastu. Uut tellimust ei saadetud. Vaata enne järgmise esitamist oma konto üle.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Eelmist ajastatud tellimust ei võetud vastu. Uut tellimust ei saadetud. Vaata enne uut katset tellimus üle.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Eelmise ajastatud tellimuse aeg on lõppenud ja selle tulemust ei kinnitatud kunagi. Uut tellimust ei saadetud. Kontrolli enne järgmise esitamist oma Hyperliquidi kontolt täitmisi.';

  @override
  String get investingTotal => 'Investeerimine kokku';

  @override
  String get predictionsTotal => 'Ennustused kokku';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount avatud tellimustes';
  }

  @override
  String get portfolioTabOpen => 'Avatud';

  @override
  String get portfolioTabOrders => 'Tellimused';

  @override
  String get portfolioTabStatistics => 'Statistika';

  @override
  String get portfolioBalanceDollars => 'Dollarid';

  @override
  String get portfolioRebalance => 'Tasakaalusta';

  @override
  String get portfolioRebalanceMoving => 'Liigub USDB-sse…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Liigub USDB-sse… võtab paar minutit';

  @override
  String get portfolioRebalanceHeldOrders => 'Avatud orderite poolt hoitud';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Hoitakse avatud positsioonide tagatisena';

  @override
  String get portfolioRebalanceBelowMinimum => 'Alla liigutamise miinimumi';

  @override
  String get portfolioRebalanceNotNow =>
      'Praegu ei saanud liigutada. Proovi uuesti nupuga Tasakaalusta.';

  @override
  String get sendMoreThanAvailable => 'See on rohkem, kui sul saadaval on.';

  @override
  String get receiveRequestAmount => 'Taotle summat';

  @override
  String get sendRecentRecipients => 'Hiljutised';

  @override
  String get sendClipboardAddressFound =>
      'Lõikelaualt leiti aadress. Kas kasutada seda?';

  @override
  String get useIt => 'Kasuta';

  @override
  String get sendFailedTitle => 'Makset ei saadetud';

  @override
  String get scannerCameraAccessOff =>
      'Kaamera juurdepääs on väljas. Selle lubamiseks ava Seaded.';

  @override
  String get openSettings => 'Ava Seaded';

  @override
  String get sendChooseAccountFirst => 'Enne saatmist vali saadaolev konto.';

  @override
  String get sendWaitForFee => 'Oota võrgutasu ja vaata seejärel makse üle.';

  @override
  String get sendFeeEstimateFailed => 'Võrgutasu ei õnnestunud hinnata.';

  @override
  String get lightningInvoiceMemo => 'Makse Kute kasutajale';

  @override
  String get sendEstimatedNetworkFee => 'Hinnanguline võrgutasu';

  @override
  String get searchInvestmentsHint => 'Otsi investeeringuid';

  @override
  String get searchPredictionsHint => 'Otsi ennustusi';

  @override
  String get assetDollars => 'Dollarid';

  @override
  String get moveSourceDollarsSubtitle => 'Maksa oma Dollarite saldoga';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Hoia $device lähedal ja avatuna.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Ava oma Jade';

  @override
  String get hwSignUnlockJadeBody => 'Sisesta seadmes PIN.';

  @override
  String get hwSignReadyTitle => 'Valmis saatmiseks';

  @override
  String get hwSignReadyBody =>
      'Sinu seade allkirjastas selle. Midagi ei lahku sinu rahakotist enne, kui saadad.';

  @override
  String get hwSignSendingTitle => 'Sinu makse saatmine';

  @override
  String get hwSignSendingBody =>
      'See võtab paar sekundit. Hoia rakendus avatuna.';

  @override
  String get usdSendTitle => 'Saada dollareid';

  @override
  String get usdSendPickCoin =>
      'Vali, mida saaja saab. Sinu dollarid konverteeritakse teel.';

  @override
  String get usdSendAddressHint => 'Kleebi saaja aadress';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'See pole $network aadress.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Sihtkohad alles laadivad. Proovi hetke pärast uuesti.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Praegu pole sihtkohti saadaval. Kontrolli ühendust ja proovi uuesti.';

  @override
  String usdSendMinimum(String amount) {
    return 'Väikseim summa, mida saad saata, on $amount.';
  }

  @override
  String get usdSendNotEnough => 'Sul pole nii palju dollareid.';

  @override
  String get usdSendFailed =>
      'Saatmine ebaõnnestus. Sinu dollarid ei liikunud.';

  @override
  String get receiveOneOffTag => 'üks makse';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Aegub $time pärast';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Hilinenud sissemaksed võivad saada teise hinna.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Vale münt või võrk? Su raha võib kaduma minna.';

  @override
  String get receiveOneOffNewAddress => 'Hangi uus aadress';

  @override
  String get usdFlowStepCoin => 'Vali münt';

  @override
  String get usdSendAmountSubtitle => 'Mitu dollarit saadad?';

  @override
  String get usdReceiveTitle => 'Võta dollareid vastu';

  @override
  String get usdReceivePickCoin =>
      'Vali, mida sulle saadetakse. See jõuab sinu dollaritesse.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Mündid alles laadivad. Proovi hetke pärast uuesti.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Praegu pole münte saadaval. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get usdReceiveShareStep => 'Jaga seda';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Saada sellele aadressile ainult $asset võrgus $network.';
  }

  @override
  String get usdReceiveCreating => 'Sinu aadressi seadistamine.';

  @override
  String get receiveAlsoAccepts => 'Võtab vastu ka';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Mündid alles laadivad. Proovi hetke pärast uuesti.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Vali, mida sulle saadetakse. See saabub bitcoinina.';

  @override
  String get receivePickNetwork => 'Milline võrk?';

  @override
  String get betAdvancedSale => 'Täpsem müük';

  @override
  String get betSaleStatusChecked => 'Müügi olek kontrollitud';

  @override
  String get betSaleStatusCheckedDetail =>
      'Vaata oma positsioone ja avatud tellimusi, et näha, kuidas müük lõppes.';

  @override
  String get betSoldConfirming => 'Müüdud · kinnitamine';

  @override
  String get betSaleNotMatched =>
      'Sinu hinnaga ei jäänud ostjaid, seega midagi ei müüdud. Sinu osakud on turvas.';

  @override
  String get betSaleFailedOnChain =>
      'Müük sobitati, kuid see ei läinud võrgus läbi. Osakud on endiselt sinu omad.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Müüdud $sold osakut $total-st hinnaga $price. $remaining osakut on endiselt sinu hinnaga müügis.';
  }

  @override
  String get betSaleSettlingNote =>
      'Arveldatakse võrgus. Sinu saldo uueneb hetke pärast.';

  @override
  String get betPlacingPrediction => 'Ennustuse tegemine…';

  @override
  String get betMatchedConfirming => 'Sobitatud · kinnitamine';

  @override
  String get betSettingUpWallet => 'Ennustuste rahakoti seadistamine…';

  @override
  String get betSetupSlow =>
      'Sinu Ennustuste konto on veel seadistamisel. See võib võtta minuti. Proovi varsti uuesti.';

  @override
  String get betSetupFailed =>
      'Sinu Ennustuste konto seadistamine ei lõppenud. Sinu raha on turvaliselt alles. Proovi uuesti.';

  @override
  String get betVenueBalanceRefused =>
      'Selle turu jaoks pole piisavalt saldot või luba. Sinu raha on turvaliselt alles. Proovi väiksema summaga.';

  @override
  String get betVenueSettling =>
      'Polymarket arveldab veel varasemat tehingut sinu saldol. Sinu raha on turvaliselt alles. Proovi hetke pärast uuesti.';

  @override
  String get betDepositStillConverting =>
      'Sinu sissemakset valmistatakse veel kasutamiseks ette. Proovi hetke pärast uuesti.';

  @override
  String get betPreviousStillPlacing =>
      'Sinu viimast ennustust alles esitatakse. Kontrolli hetke pärast selle olekut.';

  @override
  String get betApprovingSpend => 'Loa andmine…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Ostetud $bought osakut $total-st hinnaga $price. Sinu hinnaga rohkem müüjaid polnud, seega ülejäänut ei ostetud.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Müüdud $sold osakut $total-st hinnaga $price. Sinu hinnaga rohkem ostjaid polnud, seega ülejäänut ei müüdud.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Ostetud $bought osakut $total-st hinnaga $price. Ülejäänu ootab sinu hinnaga avatud tellimustes.';
  }

  @override
  String get betBuyNotMatched =>
      'Sinu hinnaga ei jäänud müüjaid, seega midagi ei ostetud. Sinu raha ei kulutatud.';

  @override
  String get betBuyFailedOnChain =>
      'Ennustus sobitati, kuid see ei läinud võrgus läbi. Sinu raha ei kulutatud.';

  @override
  String get sendAlsoSendsTo => 'Saadab ka';

  @override
  String get ledgerSellOrderType => 'Tellimuse tüüp';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Need tingimused on fikseeritud. Sinu Ledger vaatab üle ja allkirjastab täpselt selle tellimuse.';

  @override
  String get betSharesToSell => 'Müüdavad osakud';

  @override
  String get betPricePerShare => 'Osaku hind';

  @override
  String get betOrderDuration => 'Kestus';

  @override
  String get betUntilCanceled => 'Kuni tühistamiseni';

  @override
  String get advancedFillsNow => 'Täitub kohe';

  @override
  String get advancedRests => 'Ootab raamatus';

  @override
  String get betLimitOrderFilled => 'Limiitorder täidetud';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Ostetud $shares osakut $outcome hinnaga $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Vali hind sammuga $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Vali hind vahemikus $low kuni $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Väikseim order on siin $count osakut.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count osakut avatud orderites';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Müüa saab vaid $count vaba osakut. Ülejäänud on sinu avatud orderites.';
  }

  @override
  String get ordersCancelAllTitle => 'Tühistada kõik orderid?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See eemaldab $count avatud orderit:',
      one: 'See eemaldab 1 avatud orderi:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Jäta orderid alles';

  @override
  String get betOrderTypeRow => 'Orderi tüüp';

  @override
  String get betReservedRow => 'Reserveeritud';

  @override
  String get betProceedsToPredictions => 'Ennustustesse';

  @override
  String get betYourPosition => 'Sinu positsioon';

  @override
  String get betAdvancedSaleSellingAll => 'Müüd kogu oma positsiooni';

  @override
  String get moveWithdrawDestinationHint =>
      'Vali, mis jõuab sinu kulutuskontole.';

  @override
  String get moveDestDollarsSubtitle => 'Sinu Dollarite saldole';

  @override
  String get moveConversionOngoing => 'Konverteerimine käib';

  @override
  String get quotedReceiveExpired =>
      'See aadress on aegunud. Ära saada uut makset. Kui oled juba maksnud, kontrolli tegevusi.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Eeldatavalt saad $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Sinu konto muutus. Sulge see ja alusta uuesti.';

  @override
  String get onetimeRefundAddressTitle => 'Tagastusaadress';

  @override
  String get optionalLabel => 'Valikuline';

  @override
  String get quotedReceiveReturnsTo => 'Tagastatakse aadressile';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Tagastatud aadressile $address võrgus $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Kinnita väljamakse $amount, võrgutasuga kuni $fee. Maksimaalne debiteerimine: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Võrgu aktiveerimistasu ei õnnestunud kontrollida. Proovi uuesti.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Võrgu aktiveerimistasu muutus. Vaata see väljamakse uuesti üle.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Jäta võrgu aktiveerimistasu jaoks saadavale 1 USDC ja proovi uuesti.';

  @override
  String get salProgressPreparing => 'Sinu vastuse ettevalmistamine…';

  @override
  String get salProgressReading => 'Sinu küsimuse lugemine…';

  @override
  String get salProgressConnecting => 'Üksikasjade ühendamine…';

  @override
  String get salProgressWriting => 'Sõnastamine…';

  @override
  String get salProgressChecking => 'Üksikasjade kontrollimine…';

  @override
  String get receiveOwnRefundAddress =>
      'Tagasimaksete jaoks kasuta oma rahakoti aadressi, mis ei nõua memot ega silti.';

  @override
  String get standingDepositsRefund => 'Taotle tagasimakset';

  @override
  String get standingDepositsRefundRequested =>
      'Tagasimakset taotletud. Seda pole veel saadetud.';

  @override
  String get standingDepositsRefundNote =>
      'Tagasta see sissemakse aadressile, mida kontrollid lähtevõrgus. Võrgutasud võivad kehtida.';

  @override
  String get standingDepositsOperatorRefund =>
      'Selle sissemakse tagastamiseks on vaja teenusepakkuja tuge.';

  @override
  String get standingDepositsUnknownRefund =>
      'Tagasimakse olekut kontrollitakse. Ära esita uut taotlust.';

  @override
  String get activityNeedsReturn => 'Vajab tagastamist';

  @override
  String get activityReturnRequested => 'Tagastust taotletud';

  @override
  String get betOrderAcceptedPendingFill =>
      'Tellimus vastu võetud. Täitmist vaata oma positsioonidest ja avatud tellimustest.';

  @override
  String get betAccountUnavailable =>
      'Sinu Ennustuste kontot ei õnnestunud kontrollida. Värskenda Ennustusi ja proovi uuesti.';

  @override
  String get betConnectionUnavailable =>
      'Polymarketiga ei õnnestunud ühendust saada. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get betConnectionSlowNotSent =>
      'Sinu ühendus on aeglane ja see tellimus ei läinud läbi.';

  @override
  String get betFeesUnavailable =>
      'Tehingutasusid ei õnnestunud kontrollida. Värskenda hinnangut ja proovi uuesti.';

  @override
  String get betMarketUnavailable =>
      'See turg pole valmis seda tellimust vastu võtma. Värskenda turgu ja proovi uuesti.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket lükkas tellimuse vormingu tagasi. Tellimust ei esitatud.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Selle hinnaga pole piisavalt osakuid saadaval. Proovi väiksemat summat või oota.';

  @override
  String get betSideMismatchStopped =>
      'Tellimus ei vastanud valitud poolele, seega midagi ei esitatud. Kontrolli oma valikut ja proovi uuesti.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Selle hinnaga saab praegu täita kuni $amount. Midagi ei ostetud. Proovi seda summat või vähem.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Hind liikus $price peale, üle sinu piiri $limit, seega midagi ei ostetud. Proovi uuesti uue hinnaga.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Kuni $price osa kohta';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Proovi uuesti hinnaga $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Hind liikus $price peale, alla sinu piiri $limit, seega midagi ei müüdud. Proovi uuesti uue hinnaga.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investeerimine ja Ennustused';

  @override
  String get walletsEvmKey => 'Investeerimise ja Ennustuste võti';

  @override
  String get walletsInvestingAccount => 'Investeerimise konto';

  @override
  String get walletsInvestingAccountNote =>
      'Sinu Investeerimise raha Hyperliquidis asub sellel aadressil. See on sinu Investeerimise ja Ennustuste võtme aadress. Jagamine on ohutu. See ei anna juurdepääsu sinu rahale.';

  @override
  String get walletsPredictionsWallet => 'Ennustuste rahakott';

  @override
  String get walletsPredictionsWalletNote =>
      'Sinu Ennustuste raha asub selles Polymarketi nutirahakotis, mida juhib sinu Investeerimise ja Ennustuste võti. Jagamine on ohutu. See ei anna juurdepääsu sinu rahale.';

  @override
  String get walletsEvmNotSetUp => 'Pole veel seadistatud';

  @override
  String get walletsEvmFormatStandard => 'Standardvorming';

  @override
  String get walletsEvmFormatLegacy => 'Vanem vorming';

  @override
  String get walletsPrivateKey => 'Privaatvõti';

  @override
  String get walletsPrivateKeyWarning =>
      'Igaüks, kellel see võti on, kontrollib sinu Investeerimise ja Ennustuste raha. Ära jaga seda kunagi.';

  @override
  String get walletsShowPrivateKey => 'Näita võtit';

  @override
  String get walletsPrivateKeyCopied =>
      'Võti kopeeritud. Lõikelaud tühjeneb 60 sekundi pärast.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Seda võtit ei õnnestunud lugeda. Proovi uuesti.';

  @override
  String get settingsNotifications => 'Teavitused';

  @override
  String get settingsNotificationsOn => 'Sees';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Väljas · Puuduta sisselülitamiseks';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Väljas · Lülita sisse seadme seadetes';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Lülita Kute teavitused sisse oma seadme rakenduses Seaded.';

  @override
  String get buyUnavailableTitle => 'Ostmine pole saadaval';

  @override
  String get buyUnavailableBody =>
      'Praegu pole ühtegi ostuteenuse pakkujat saadaval.';

  @override
  String get capabilityComingSoon => 'Varsti tulemas.';

  @override
  String get capabilityRegionRestricted =>
      'See funktsioon on piiratud piirkonnas, kus sinu internetiühendus näib asuvat. Kui sa seal ei asu, kontrolli VPN-i seadeid.';

  @override
  String get capabilityUpdateRequired =>
      'Selle funktsiooni kasutamiseks uuenda Kute uusimale versioonile.';

  @override
  String get capabilityDeviceRestricted =>
      'See funktsioon pole selles seadmes saadaval.';

  @override
  String get capabilityAccountRestricted =>
      'See funktsioon pole sinu konto jaoks veel saadaval.';

  @override
  String get capabilityCountryUnknown =>
      'Kute ei saanud sinu piirkonda kontrollida. Proovi uuesti.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kute ei saanud saadavust kontrollida. Proovi uuesti.';

  @override
  String get capabilityOfflineGrace =>
      'Kute ei ole praegu kättesaadav. See on sinu viimase kontrolli põhjal endiselt saadaval.';

  @override
  String get capabilityUnavailable =>
      'See funktsioon pole Kute\'is praegu saadaval.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Finantsvõimendus üle ${maxLeverage}x pole sinu piirkonnas saadaval.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider on piiratud piirkonnas, kus sinu internetiühendus näib asuvat. Kui sa seal ei asu, kontrolli VPN-i seadeid.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Teenusepakkuja $provider saadavust ei õnnestunud kontrollida. Proovi uuesti.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Tehingud pole sinu piirkonnas saadaval.';

  @override
  String get gateNotAvailableFromConnection =>
      'Sellest ühendusest pole saadaval';

  @override
  String get gatePredictionsUnavailable => 'Ennustused pole saadaval';

  @override
  String get gateInvestingUnavailable => 'Investeerimine pole saadaval';

  @override
  String get capabilityRegionTitle => 'Sinu piirkonnas pole saadaval';

  @override
  String get capabilityNotAvailableNow => 'Praegu pole saadaval';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Pole saadaval: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Kui sa seal ei asu, kontrolli VPN-i seadeid.';

  @override
  String get checkConnection => 'Kontrolli ühendust';

  @override
  String get gateUnavailableTitle => 'Pole saadaval';

  @override
  String get ledgerInvestingUnavailable =>
      'Ledgeriga investeerimine pole praegu saadaval.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Ledgeriga Ennustused pole praegu saadaval.';

  @override
  String get salActionUnavailable => 'See toiming pole saadaval.';

  @override
  String get salPredictionMarketUnavailable =>
      'See ennustusturg pole saadaval.';

  @override
  String get salMarketUnavailable => 'See turg pole saadaval.';

  @override
  String get salOpenFromOrder =>
      'Selle juhtelemendi kasutamiseks ava Küsi Salilt tellimuse kaudu.';

  @override
  String get salCouldNotOpenMarket =>
      'Seda turgu ei õnnestunud avada. Proovi uuesti.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Toetamata või vigane aadressivorming';

  @override
  String get errorCopyDepositTermsChanged =>
      'Sissemakse tingimused muutusid. Proovi uuesti.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Korduvkasutatava sissemakse tingimused muutusid. Kasuta ühekordset sissemakse aadressi.';

  @override
  String get errorCopyFeesUnavailable =>
      'Tasusid ei õnnestunud laadida. Proovi uuesti.';

  @override
  String get errorCopyWalletNameLength =>
      'Sisesta rahakoti nimi, milles on kuni 60 märki.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Vali toetatud Bitcoini aadressi tüüp.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Sisesta kehtiv 12-sõnaline taastefraas.';

  @override
  String get feeUiEstimatedFees => 'Hinnangulised tasud';

  @override
  String get feeUiNetworkActivation => 'Võrgu aktiveerimine';

  @override
  String get feeUiNetworkActivationUpTo => 'Võrgu aktiveerimine (kuni)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Tasude seaded pole saadaval';

  @override
  String get fillExecutionPrice => 'Täitmise hind';

  @override
  String get fillDirection => 'Suund';

  @override
  String get fillId => 'Täitmise ID';

  @override
  String get ledgerTotalWithdrawal => 'Väljamakse kokku';

  @override
  String get hlFillLiquidated => 'Positsioon likvideeritud';

  @override
  String get hlFillBoughtAsset => 'Vara ostetud';

  @override
  String get hlFillSoldAsset => 'Vara müüdud';

  @override
  String get hlFillOpened => 'Positsioon avatud';

  @override
  String get hlFillClosed => 'Positsioon suletud';

  @override
  String get hlFillReversed => 'Positsioon pööratud';

  @override
  String get hlFillAdded => 'Positsiooni suurendatud';

  @override
  String get hlFillReduced => 'Positsiooni vähendatud';

  @override
  String get hlFillTradeFilled => 'Tehing täidetud';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uut teavitust',
      one: '1 uus teavitus',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Sinu teavitused';

  @override
  String get notificationsLoadFailedRetry =>
      'Teavitusi ei õnnestunud laadida. Proovi uuesti';

  @override
  String get notificationsEmpty =>
      'Arveldatud ennustused ja suletud tehingud ilmuvad siia.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Tehinguid ei õnnestunud värskendada. Proovi uuesti';

  @override
  String poweredByProvider(String provider) {
    return 'Teenust pakub $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Teeme kõvasti tööd, et tuua $title Kute\'i. Püsi lainel!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount saabumas · sissemakse töötlemisel';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount lahkumas · väljamakse töötlemisel';
  }

  @override
  String get btcPredictPriceToBeat => 'Ületatav hind';

  @override
  String get liveBadge => 'Otse';

  @override
  String get addWalletCreateNew => 'Loo uus rahakott';

  @override
  String get addWalletCreateNewSubtitle =>
      'Kiire seadistus igapäevaseks kulutamiseks.';

  @override
  String get addWalletRecover => 'Taasta rahakott';

  @override
  String get addWalletRecoverSubtitle => 'Taasta 12/24 taastesõnaga.';

  @override
  String get addWalletSeedSignerSubtitle =>
      'Võrgust eraldatud isetehtud allkirjastaja';

  @override
  String get addWalletKruxSubtitle =>
      'Avatud lähtekoodiga võrgust eraldatud allkirjastaja';

  @override
  String get addWalletOther => 'Muu rahakott';

  @override
  String get addWalletOtherSubtitle => 'QR-kood, fail või kleepimine';

  @override
  String get addWalletTrackSubtitle =>
      'Jälgi mis tahes Bitcoini aadressi (ainult vaatamiseks).';

  @override
  String addWalletImportDevice(String device) {
    return 'Impordi $device';
  }

  @override
  String get addWalletImportWallet => 'Impordi rahakott';

  @override
  String get btcSetupSubtitle => 'Loo uus rahakott või taasta olemasolev.';

  @override
  String get btcSetupCreateSubtitle =>
      'Eraldi rahakott uue 12-sõnalise taastefraasiga.';

  @override
  String get btcSetupRecoverTitle => 'Taasta 12 sõnaga';

  @override
  String get btcSetupRecoverSubtitle =>
      'Taasta oma Bitcoini rahakott selle taastefraasiga.';

  @override
  String get btcSetupUnlockFirst => 'Enne rahakoti lisamist ava Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Bitcoini rahakotti ei õnnestunud luua. Kontrolli nime ja proovi uuesti.';

  @override
  String get btcSetupCreateTitle => 'Loo Bitcoini rahakott';

  @override
  String get btcSetupCreateBody =>
      'Saada ja võta vastu Bitcoini eraldi 12-sõnalise taastefraasiga.';

  @override
  String get btcSetupBackupTitle => 'Varunda oma 12 sõna';

  @override
  String get btcSetupBackupBody =>
      'Kirjuta need üles ja hoia turvalises kohas. Neid on vaja selle rahakoti taastamiseks.';

  @override
  String get btcSetupCreateOrRecover => 'Loo või taasta 12 sõnaga';

  @override
  String get kuteTagline01 =>
      'Vana süsteem ei olnud loodud sinu jaoks. Seega lõime uue.';

  @override
  String get kuteTagline02 =>
      'Nad tegid raha keeruliseks. Meie tegime selle lihtsaks.';

  @override
  String get kuteTagline03 => 'Jõukuse loomiseks pole sul luba vaja.';

  @override
  String get kuteTagline04 => 'Sinu raha. Sinu tulevik. Sinu tingimused.';

  @override
  String get kuteTagline05 => 'Oma täna veidi. Oma homme oma tulevikku.';

  @override
  String get kuteTagline06 => 'Ära rendi oma tulevikku. Hakka seda omama.';

  @override
  String get kuteTagline07 => 'Tulevik kuulub neile, kes seda ehitavad.';

  @override
  String get kuteTagline08 => 'Sa pole maha jäänud. Sa alles alustad.';

  @override
  String get kuteTagline09 => 'Suured asjad algavad väikselt.';

  @override
  String get kuteTagline10 => 'Kõige raskem on alustada. Sa juba alustasid.';

  @override
  String get kuteTagline11 =>
      'Helgemad päevad ei tule iseenesest. Sina ehitad neid.';

  @override
  String get kuteTagline12 =>
      'Parim aeg alustamiseks oli eile. Paremuselt teine on praegu.';

  @override
  String get splashTagline => 'Muutus algab sinust';

  @override
  String get shareCodeTitle => 'Kutsu sõpru, teenige koos';

  @override
  String get shareCodeStartUsing => 'Alusta Kute kasutamist';

  @override
  String get shareCodeSettingUp => 'Sinu koodi seadistamine…';

  @override
  String get shareCodeTimedOut =>
      'Sinu koodi luuakse. Leiad selle igal ajal jaotisest Seaded → Soovitusprogramm.';

  @override
  String get referrerCaptureInvalid =>
      'Me ei saanud sinu kutsekoodi kontrollida. Kui sul on kood, sisesta see käsitsi.';

  @override
  String get referrerCodeNotFound =>
      'Me ei leidnud seda koodi. Kontrolli sõbraga üle.';

  @override
  String get referrerCodeNetwork =>
      'Koodi ei õnnestunud kontrollida. Kontrolli ühendust ja proovi uuesti.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier partneri kutse';
  }

  @override
  String get referrerGotCode => 'Kas sul on sõbra kood?';

  @override
  String get referrerCodeAdded => 'Kood lisatud';

  @override
  String get referrerAddLater =>
      'Saad selle lisada ka hiljem jaotises Seaded → Soovitusprogramm (7 päeva jooksul).';

  @override
  String get referrerSkip => 'Jäta vahele, mul pole koodi';

  @override
  String get recoverBtcFailed =>
      'Bitcoini rahakotti ei õnnestunud taastada. Kontrolli 12 sõna ja proovi uuesti.';

  @override
  String get recoverOriginalAddressType => 'Algne aadressi tüüp';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Vali tüüp, mida taastatav rahakott kasutas.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Aadressid algavad tähistusega $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Loodud $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Leitud selles seadmes. Enne taastamist kontrolli, et saldo tundub õige.';

  @override
  String get recoverOlderVersionSection =>
      'Selle telefoni vanemast versioonist';

  @override
  String get recoverOlderVersionWallet => 'Rahakott vanemast versioonist';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Avaneb selle versiooni PIN-koodiga';

  @override
  String get recoverOlderVersionIcloud => 'Salvestatud iCloudi võtmehoidjasse';

  @override
  String get recoverOlderVersionEnterPin =>
      'Sisesta PIN-kood, mida see versioon kasutas';

  @override
  String get recoverOlderVersionFailed =>
      'Seda koopiat ei õnnestunud taastada.';

  @override
  String get restoreRescueOfferBody =>
      'Sinu rahakottide koopiad Kute vanemast versioonist on endiselt selles telefonis. Kas kasutada neid otsast alustamise asemel?';

  @override
  String get restoreRescueOfferConfirm => 'Kasuta salvestatud koopiaid';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Kinnita, et avada $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Loo uus rahakott';

  @override
  String get btcSetupWalletNameHint => 'Rahakoti nimi';

  @override
  String get salControlUnavailable =>
      'See juhtelement pole sellel ekraanil saadaval.';

  @override
  String get salChatWith => 'Vestle Saliga';

  @override
  String get salUnavailable => 'Sal pole praegu saadaval.';

  @override
  String get salDisclaimer =>
      'Faktiline tehisintellekti teave. Ei ole investeerimisnõustamine.';

  @override
  String get salAskQuestionHint => 'Esita küsimus';

  @override
  String get salStopResponse => 'Peata vastus';

  @override
  String get salSendQuestion => 'Saada küsimus';

  @override
  String get salPrivateDetailsRemoved => 'Privaatsed andmed eemaldatud';

  @override
  String get salPrivateInputBlocked =>
      'Eemalda privaatsed andmed, nagu rahakoti aadressid, taastefraasid, e-posti aadressid või isiklike kontode summad, ja esita siis üldine küsimus.';

  @override
  String get salAlreadyAccepted =>
      'See küsimus on juba vastu võetud. See ei kasutanud sinu päevasest limiidist uut küsimust.';

  @override
  String get salResponseStopped => 'Vastus peatatud.';

  @override
  String get salResponseStoppedEarly => 'Vastus peatati enne lõpetamist.';

  @override
  String get salResetNextDaily => 'järgmisel päevasel lähtestamisel';

  @override
  String salResetAt(String time, String day, String month) {
    return '$day.$month kell $time';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Oled tänased küsimused ära kasutanud. Sinu limiit lähtestub $reset. Turge saad endiselt otsida.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'umbes $minutes minuti pärast';
  }

  @override
  String get salRetryInAMinute => 'umbes minuti pärast';

  @override
  String get salRetryInAMoment => 'hetke pärast';

  @override
  String salRateLimited(String when) {
    return 'Oled praegu jõudnud küsimuste limiidini. Küsi uuesti $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Vabandust, ma ei suutnud seda praegu kokku panna. Kas saaksid ümber sõnastada?';

  @override
  String get salStubReceiveLightning =>
      'Kute\'is puuduta Võta vastu ja vali kulutusrahakott. Saad jagada selle Lightning-aadressi või QR-koodi. Kindla summa küsimiseks ava „Rohkem valikuid“, vali „Taotle kindlat summat“, sisesta summa ja puuduta „Loo taotlus“. Jaga taotlust või QR-koodi saatjaga. Tavaline Bitcoini-, riistvara- või vaatamiskonto võtab vastu on-chain. Lightningi kaudu vastuvõtmiseks vali kulutusrahakott.';

  @override
  String get salStubReceiveBitcoin =>
      'Kute\'is puuduta Võta vastu ja vali konto, kuhu Bitcoin peaks saabuma. Jaga selle Bitcoini aadressi või QR-koodi saatjaga. Kulutusrahakott toetab ka Lightningit. Tavaline Bitcoini konto võtab vastu otse on-chain.';

  @override
  String get salStubSendBuy =>
      'Kute\'is puuduta Võta vastu, et saada Bitcoini teisest rahakotist. Ostmiseks puuduta avalehel Ost ja järgi Cash Appi ostuprotsessi. Saatmiseks puuduta Saada, vali lähtekonto, sisesta summa ning skanni või kleebi saaja väljale „Saada“. Vaata sihtkoht ja tasu üle ning kinnita makse. Tavalised Bitcoini kontod saadavad on-chain. Kulutusrahakott toetab ka Lightningit. Investeerimises bitcoini positsiooni avamine ei pane Bitcoini rahakotti.';

  @override
  String get salStubWallets =>
      'Kute\'il on kulutusrahakott Bitcoini ja Lightningi jaoks. Jaotises Lisa konto loob „Bitcoini rahakott“ eraldi on-chain konto uue 12-sõnalise taastefraasiga või taastab olemasoleva fraasi. Selle varukoopia ilmub eraldi jaotises Seeds. Vaatamiskontod jälgivad Bitcoini ilma allkirjastamisvõtmeid salvestamata. Hoia kõik taastesõnad privaatsena ja sisesta neid ainult rahakoti taastamise ekraanil, mitte kunagi Salile.';

  @override
  String get salStubLimitOrder =>
      'Limiittellimus määrab kõrgeima hinna, mida ostes maksad, või madalaima hinna, mida müües aktsepteerid. See võib täituda osaliselt või jääda täitmata, kui turg selle hinnani ei jõua.';

  @override
  String get salStubLeverage =>
      'Finantsvõimendus loob positsiooni toetavast marginaalist suurema riskipositsiooni. See suurendab nii kasumeid kui ka kahjumeid. Likvideerimine võib toimuda, kui marginaal ei vasta enam turu säilitusnõudele.';

  @override
  String get salStubFunding =>
      'Perpetual-lepingutel pole aegumist. Long- ja short-positsioonide vahelised rahastamismaksed aitavad hoida lepingu hinda selle võrdlushinna lähedal. Määr ja maksja võivad muutuda.';

  @override
  String get salStubRecoveryPhrase =>
      'Taastefraas võib taastada juurdepääsu rahakotile. Igaüks, kellel see on, võib rahakotti kontrollida. Hoia see privaatsena ja ära kleebi seda kunagi Salile ega tugivestlusesse.';

  @override
  String get salStubApy =>
      'APY kirjeldab aastast tootlust koos liitintressiga. Kuvatud määr võib muutuda ega taga tulevast tootlust.';

  @override
  String get salStubPredictionMarket =>
      'Ennustusturul kaubeldakse lepingutega, mis on seotud kindla sündmusega. Tulemuse määravad turu avaldatud lahendamise reeglid. Hinnad peegeldavad tehingutegevust ega ole tulemuse garantii.';

  @override
  String get salStubStocksPerps =>
      'Aktsia esindab osalust ettevõttes. Perpetual-leping on aegumiseta tuletisinstrument ja võib kaasa tuua rahastamis- ja likvideerimisriski. Aktsiaga seotud perpetual-leping ei anna omandiõigust ettevõtte aktsiatele.';

  @override
  String get salStubOffline =>
      'Sal ei saa praegu ajakohast avalikku teavet hankida. Proovi varsti uuesti. Võid endiselt esitada üldise küsimuse tellimuste tüüpide, finantsvõimenduse või ennustusturgude kohta.';

  @override
  String get salStubLiveUnavailable => 'Reaalajas teave pole saadaval.';

  @override
  String searchNoResultsFor(String query) {
    return 'Päringule „$query“ tulemusi pole';
  }

  @override
  String get searchTypeToSearchMarkets => 'Turgude otsimiseks hakka kirjutama';

  @override
  String get searchMarketsHint => 'Otsi turge';

  @override
  String get searchYourWallet => 'Otsi oma rahakotist';

  @override
  String get searchNoMatchingActivity => 'Sobivaid tegevusi pole';

  @override
  String searchYourPosition(String outcome) {
    return 'Sinu positsioon · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$ticker: veel $count viisi kauplemiseks',
      one: '$ticker: veel 1 viis kauplemiseks',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Turgude otsimine…';

  @override
  String get searchFilterAll => 'Kõik';

  @override
  String get searchSearching => 'Otsimine…';

  @override
  String get salViewMarket => 'Vaata turgu';

  @override
  String get salPredictionsMarket => 'Ennustuste turg';

  @override
  String get salMarket => 'Turg';

  @override
  String get salStockLinkedInvestingMarket =>
      'Aktsiaga seotud Investeerimise turg';

  @override
  String get salCryptoInvestingMarket => 'Krüpto Investeerimise turg';

  @override
  String get salSpotMarket => 'Spot-turg';

  @override
  String get salStockLinkedSpotMarket => 'Aktsiaga seotud spot-turg';

  @override
  String get salInvestingMarket => 'Investeerimise turg';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Avalik tegevus';

  @override
  String get salMarkPrice => 'Märgistushind';

  @override
  String get salResolutionRules => 'Lahendamise reeglid';

  @override
  String get salStockLinkedDisclaimer =>
      'Aktsiaga seotud toode, mitte omandiõigus aluseks olevatele aktsiatele.';

  @override
  String salAsOf(String date) {
    return 'Seisuga $date';
  }

  @override
  String get salShowLess => 'Näita vähem';

  @override
  String salShowMore(int count) {
    return 'Näita veel $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Tehing: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Avalikustatud: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Seda allikat ei õnnestunud avada.';

  @override
  String get tnPredictionWon => 'Ennustus võitis';

  @override
  String get tnPredictionLost => 'Ennustus kaotas';

  @override
  String get tnPredictionSettled => 'Ennustus arveldatud';

  @override
  String get tnPredictionBought => 'Ennustus ostetud';

  @override
  String get tnPredictionSold => 'Ennustus müüdud';

  @override
  String get tnTradeClosedProfit => 'Tehing suleti kasumiga';

  @override
  String get tnTradeClosed => 'Tehing suletud';

  @override
  String get tnClosingFill => 'Sulgemise täitmine';

  @override
  String get tnSettlementPayout => 'Arveldusmakse';

  @override
  String get tnPositionCostBasis => 'Positsiooni soetusmaksumus';

  @override
  String get tnReturnLessCost => 'Tulu miinus soetusmaksumus';

  @override
  String get tnProfitDetails => 'Kasumi üksikasjad';

  @override
  String get tnFeesMayAffect => 'Lisatasud võivad netokasumit mõjutada';

  @override
  String get tnResult => 'Tulemus';

  @override
  String get tnCheckClaimStatus =>
      'Kättesaamise oleku kontrollimiseks ava Positsioonid';

  @override
  String get tnNetProfit => 'Netokasum';

  @override
  String get tnTradingPnl => 'Tehingute kasum';

  @override
  String get tnAllTradingFees => 'Kõik tehingutasud';

  @override
  String get tnFunding => 'Saadud / makstud rahastamistasu';

  @override
  String get tnIncludes => 'Sisaldab';

  @override
  String get tnIncludesAllCloses =>
      'Avamine, osalised sulgemised ja lõplik sulgemine';

  @override
  String get tnClosedPnlExchange => 'Suletud kasum (platvorm)';

  @override
  String get tnFillFee => 'Täitmise tasu';

  @override
  String get tnFilledSize => 'Täidetud suurus';

  @override
  String get tnFillPrice => 'Täitmise hind';

  @override
  String get tnAccounting => 'Arvestus';

  @override
  String get tnSeeTradeHistory =>
      'Kõiki tasusid ja rahastamist vaata tehingute ajaloost';

  @override
  String get tnClaimCredited => 'Kättesaamine krediteeritud';

  @override
  String get tnAverageFillPrice => 'Keskmine täitmise hind';

  @override
  String get tnTransaction => 'Tehing';

  @override
  String get tnFullPosition => 'Kogu positsioon';

  @override
  String get tnPrediction => 'Ennustus';

  @override
  String txValueAtTx(String value, String change) {
    return 'Väärtus tehingu ajal: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain väljamakse';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Tundmatu';

  @override
  String get openInvestPlacementFailed => 'Esitamine ebaõnnestus';

  @override
  String get openInvestUpdatingPosition => 'Positsiooni uuendamine…';

  @override
  String get openInvestOpenPredictions => 'Avatud ennustused';

  @override
  String get openInvestPositionsUnavailable => 'Positsioonid pole saadaval';

  @override
  String get openInvestNoOpenPredictions => 'Avatud ennustusi pole';

  @override
  String get openInvestNoOpenInvestments => 'Avatud investeeringuid pole';

  @override
  String openInvestHeld(String amount) {
    return '$amount hoitud';
  }

  @override
  String get walletNotFound => 'Rahakotti ei leitud';

  @override
  String get settingsSupportInfo => 'Toe teave';

  @override
  String get settingsAppVersion => 'Rakenduse versioon';

  @override
  String get settingsAffiliateId => 'Kasutaja number';

  @override
  String get settingsAffiliateIdNotRegistered => 'Pole veel registreeritud';

  @override
  String get feeVendorLightningRouting => 'Lightningi marsruutimine';

  @override
  String liveSince(String time) {
    return 'alates $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetoothi luba keelati. Luba see seadetes.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth pole saadaval. Lülita Bluetooth sisse ja proovi uuesti.';

  @override
  String get jadeScanFailed => 'Bluetoothi otsing ebaõnnestus. Proovi uuesti.';

  @override
  String get jadeDisconnected =>
      'Jade\'i ühendus katkes. Ühenda uuesti ja proovi uuesti.';

  @override
  String get jadePinAuthFailed =>
      'PIN-iga autentimine ebaõnnestus. Proovi uuesti.';

  @override
  String get jadeNotConnected => 'Jade pole ühendatud ega autenditud';

  @override
  String get jadeCancelledOnDevice => 'Toiming tühistati Jade\'i seadmes.';

  @override
  String get jadeBadParams =>
      'Jade\'ile saadeti vigased parameetrid. Proovi uuesti.';

  @override
  String get jadeCommunicationError =>
      'Jade\'iga suhtlemisel tekkis viga. Ühenda uuesti.';

  @override
  String get jadeLocked => 'Jade pole avatud. Sisesta oma PIN.';

  @override
  String get jadeWrongPin =>
      'Sisestati vale PIN. NB: 3 ebaõnnestunud katset lähtestavad seadme.';

  @override
  String get jadeNotAJade =>
      'Seade ei ole Blockstream Jade. Kontrolli oma seadet.';

  @override
  String get jadeNotFound =>
      'Jade\'i ei leitud. Kontrolli:\n1. Jade on sisse lülitatud\n2. Bluetooth on Jade\'is ja sinu telefonis lubatud\n\nVihje: xpubi skannimiseks saad kasutada ka QR-režiimi.';

  @override
  String get jadePinServerUnreachable =>
      'PIN-serverit ei õnnestu tabada. Kontrolli internetiühendust või kasuta QR-režiimi.';

  @override
  String get jadePinServerEmpty =>
      'PIN-server tagastas tühja vastuse. Kontrolli internetiühendust või proovi QR-režiimi.';

  @override
  String get jadePinServerBlockstream =>
      'Blockstreami PIN-serverit ei õnnestu tabada. Kontrolli internetiühendust või kasuta hoopis QR-režiimi.';

  @override
  String get betConfirmedAppearing =>
      'Kinnitatud. Ilmub sinu ennustuste hulka…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Sinu sissemakse saabus. Hinnad on pärast kinnitamist muutunud. Esitamiseks ava tellimus uuesti.';

  @override
  String get hlFundsTimeout => 'Raha ei saabunud õigel ajal. Proovi uuesti.';

  @override
  String get betAutofireFundsTimeout =>
      'Sinu raha on Polymarketi saldos turvas, kuid ennustust ei õnnestunud automaatselt teha. Ava Ennustused ja puuduta, et see uuesti teha. See peaks toimuma kohe.';

  @override
  String get betAutofireBookUnavailable =>
      'Ennustuse tegemiseks ei õnnestunud Polymarketiga ühendust saada. Sinu raha on Polymarketi saldos turvas. Proovi uuesti.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Investeerimise sissemaksed pole ajutiselt saadaval.';

  @override
  String get movePredictionsWalletNotReady =>
      'Ennustuste rahakott pole veel valmis.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Ennustused pole praegu kättesaadavad. Midagi ei saadetud. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get moveDepositRouteUnavailable =>
      'See sissemakse marsruut pole ajutiselt saadaval. Proovi hiljem uuesti.';

  @override
  String get moveWalletNotReady =>
      'Rahakott pole veel valmis. Proovi hetke pärast uuesti.';

  @override
  String get moveSelectCurrency => 'Vali valuuta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Ava Ennustused ja vali Tee raha kasutatavaks, et Ledgeris kinnitada.';

  @override
  String get moveEstimatedConversionCost => 'Hinnanguline konverteerimiskulu';

  @override
  String get moveNotQuoted => 'Pakkumist pole';

  @override
  String get moveCashAppMayCharge => 'Cash App võib võtta lisatasusid.';

  @override
  String get moveAvailableCaption => 'saadaval';

  @override
  String moveFeeAbout(String amount) {
    return 'Tasu umbes $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount allikast $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount sihtkohta $destination';
  }

  @override
  String get moveBankComingSoon => 'Pangaülekanded tulevad varsti.';

  @override
  String get moveShownBeforeSigning => 'Näidatakse enne allkirjastamist';

  @override
  String get movePurchaseFee => 'Ostutasu';

  @override
  String get moveAddFunds => 'Lisa raha';

  @override
  String get moveHintAWallet => 'rahakott';

  @override
  String moveHintTwo(String first, String second) {
    return '$first või $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Vali, kust raha tuleb: $list.';
  }

  @override
  String get moveBuyFrom => 'Osta allikast';

  @override
  String get moveMoveFrom => 'Liiguta kust';

  @override
  String get moveMoveTo => 'Liiguta kuhu';

  @override
  String get moveSelectedBadge => 'VALITUD';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Otsevoor';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset üles või alla $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Siht $price';
  }

  @override
  String get predictPastRounds => 'Eelmised voorud';

  @override
  String get predictNoOpenMarketsCategory =>
      'Selles kategoorias pole praegu avatud turge';

  @override
  String predictSharesCount(String count) {
    return '$count osakut';
  }

  @override
  String predictStartsIn(String time) {
    return 'Algab $time pärast';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Otse · Lõpeb $time pärast';
  }

  @override
  String predictEndsIn(String time) {
    return 'Lõpeb $time pärast';
  }

  @override
  String get predictYesChance => 'Jah-tõenäosus';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome juhib';
  }

  @override
  String get betSlipBalanceUpdating => 'Saldo uuendamine…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Saadaval $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Täpsem ennustus';

  @override
  String betSlipLimitAt(String price) {
    return 'Limiit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Ootab sinu hinnaga, kuni see täitub või sa selle tühistad. See ei pruugi kunagi täituda.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Täitub kohe praeguse turuhinnaga ja maksab kuni $slippage% rohkem, kui hind enne täitmist liigub.';
  }

  @override
  String get slipExpertSettings => 'Eksperdi seaded';

  @override
  String get betSlipEstimatedShares => 'Hinnangulised osakud';

  @override
  String get betSlipFromPredictions => 'Ennustustest';

  @override
  String marketCardStartsIn(String time) {
    return 'Algab $time pärast';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Algab $date';
  }

  @override
  String get marketCardSoon => 'varsti';

  @override
  String get pmOrdersConnectLedger =>
      'Tellimuste laadimiseks ühenda selle Ledgeri jaoks Ennustuste tehingud.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Kõiki tellimusi ei õnnestunud tühistada. Proovi uuesti.';

  @override
  String get ordersCancelAll => 'Tühista kõik';

  @override
  String get betHistoryTitle => 'Ennustuste ajalugu';

  @override
  String get betHistoryEmpty => 'Ennustusi veel pole';

  @override
  String get betHistoryEmptyBody =>
      'Sinu tehtud, võidetud ja kaotatud ennustused ilmuvad siia.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Kategoorias $title vasteid pole';
  }

  @override
  String groupSearchIn(String title) {
    return 'Otsi: $title';
  }

  @override
  String get clearRulesTitle => 'Turu reeglid';

  @override
  String get clearRulesUnavailable =>
      'Täielikke lahendamise reegleid ei õnnestunud praegu laadida. Saad selle positsiooni ikkagi eemaldada.';

  @override
  String get marketResolved => 'Turg lahendatud';

  @override
  String get slipDependsOnPosition => 'Sõltub sinu avatud positsioonist';

  @override
  String get slipEnterLimitPrice => 'Sisesta limiithind.';

  @override
  String get slipEnterStartEndPrices => 'Sisesta algus- ja lõpphind.';

  @override
  String get slipScaleMinOrders =>
      'Astmeline tellimus vajab vähemalt 2 tellimust.';

  @override
  String get slipTwapDurationRange =>
      'Kestus peab olema 5 minutit kuni 7 päeva.';

  @override
  String get slipEnterTriggerPrice => 'Sisesta päästikhind.';

  @override
  String get slipTpAboveEntry =>
      'Take-profit peab olema sisenemishinnast kõrgemal.';

  @override
  String get slipTpBelowEntry =>
      'Take-profit peab olema sisenemishinnast madalamal.';

  @override
  String get slipSlBelowEntry =>
      'Stop-loss peab olema sisenemishinnast madalamal.';

  @override
  String get slipSlAboveEntry =>
      'Stop-loss peab olema sisenemishinnast kõrgemal.';

  @override
  String get slipTrailingBelow100 => 'Sisesta jälgimiskaugus alla 100%.';

  @override
  String get slipEnterTrailingDistance => 'Sisesta jälgimiskaugus.';

  @override
  String get slipEnterActivationPrice => 'Sisesta aktiveerimishind.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Sul on $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Sul pole müümiseks $coin.';
  }

  @override
  String get slipWaitingForPrice => 'Hinna ootamine…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Täpsem';
  }

  @override
  String get slipMarketOrder => 'Turutellimus';

  @override
  String get slipLimitOrder => 'Limiittellimus';

  @override
  String get slipReduceOnly => 'Ainult vähendamine';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Ainult maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% max libisemine';
  }

  @override
  String get slipScaleOrder => 'Astmeline tellimus';

  @override
  String get slipStopLimit => 'Stop-limiit';

  @override
  String get slipStopMarket => 'Stop-turg';

  @override
  String get slipTakeLimit => 'Take-limiit';

  @override
  String get slipTakeMarket => 'Take-turg';

  @override
  String get slipTwapOrder => 'TWAP-tellimus';

  @override
  String get slipScale => 'Astmeline';

  @override
  String get slipProtectPosition => 'Kaitse seda positsiooni';

  @override
  String get slipAttachTrailing => 'Lisa jälgiv stopp';

  @override
  String get slipTrailingExplainLong =>
      'Järgib tippu ja müüb positsiooni, kui hind langeb sinu määratud kauguse võrra. Esitatakse kohe, kui tellimus täitub.';

  @override
  String get slipTrailingExplainShort =>
      'Järgib põhja ja ostab positsiooni tagasi, kui hind tõuseb sinu määratud kauguse võrra. Esitatakse kohe, kui tellimus täitub.';

  @override
  String get slipPercent => 'Protsent';

  @override
  String get slipDistancePercent => 'Kaugus (%)';

  @override
  String get slipDistance => 'Kaugus';

  @override
  String get slipActivationPrice => 'Aktiveerimishind';

  @override
  String get slipStartFollowingAtPrice => 'Alusta jälgimist kindlast hinnast';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Tellimus täideti, kuid jälgivat stoppi ei esitatud: $reason';
  }

  @override
  String get slipCross => 'Rist';

  @override
  String get slipIsolated => 'Isoleeritud';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Max ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Ainult isoleeritud marginaal. See turg ei toeta ristmarginaali.';

  @override
  String slipHeld(String amount) {
    return 'Hoitud: $amount';
  }

  @override
  String get slipTotalMargin => 'Marginaal kokku';

  @override
  String get slipStartPrice => 'Alghind';

  @override
  String get slipEndPrice => 'Lõpphind';

  @override
  String get slipNumberOfOrders => 'Tellimuste arv';

  @override
  String get slipTwapMinutes => 'Kestus (minutites, min 5)';

  @override
  String get slipRandomizeTiming => 'Juhuslik alamtellimuste ajastus';

  @override
  String get slipTriggerPrice => 'Päästikhind';

  @override
  String get slipPostOnlyOption => 'Ainult maker (post-only, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Ainult vähendamine (ei ava kunagi uut positsiooni)';

  @override
  String get slipTimeInForce => 'Kehtivusaeg';

  @override
  String get slipAttachTpSl => 'Lisa take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Take-profit hind';

  @override
  String get slipStopLossPrice => 'Stop-loss hind';

  @override
  String get slipVerbBuys => 'ostab';

  @override
  String get slipVerbSells => 'müüb';

  @override
  String get slipVerbGoesLong => 'avab long-positsiooni';

  @override
  String get slipVerbGoesShort => 'avab short-positsiooni';

  @override
  String get slipMarginCross => 'ristmarginaal';

  @override
  String get slipMarginIsolated => 'isoleeritud marginaal';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' ${leverage}x võimendusega ($mode)';
  }

  @override
  String get slipReduceSentence =>
      ' See saab sinu positsiooni ainult vähendada, mitte kunagi avada.';

  @override
  String get slipTpSlSentence =>
      ' Lisatud on take-profit ja stop-loss, mis sulgevad positsiooni, kui hind nendeni jõuab.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb: $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb osa: $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Täidetakse kohe parima saadaoleva hinnaga, kuni $slippage% praegusest hinnast. See $action.$extra';
  }

  @override
  String get slipTifIoc => ' Kõik, mis kohe ei täitu, tühistatakse.';

  @override
  String get slipTifAlo =>
      ' See ootab alati tellimusraamatus (post-only), seega maksab maker-tasu.';

  @override
  String get slipTifGtc =>
      ' See ootab tellimusraamatus, kuni see täidetakse või tühistatakse.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Ootab hinnaga $price ja täitub ainult selle või parema hinnaga. See $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Esitab $count limiittellimust vahemikus $start kuni $end. Iga tellimus $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Jagab tellimuse $minutes minuti jooksul väikesteks turutellimusteks, et järgida keskmist hinda. See $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Ootab, kuni $coin hind jõuab tasemele $trigger, ja saadab siis turutellimuse, mis $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Ootab, kuni $coin hind jõuab tasemele $trigger, ja esitab siis limiittellimuse hinnaga $limit, mis $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Kasumi võtmine: kui $coin jõuab tasemele $trigger, turutellimus $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Kasumi võtmine: kui $coin jõuab tasemele $trigger, limiittellimus hinnaga $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Positsiooni väärtus';

  @override
  String get slipEstLiquidation => 'Hinnanguline likvideerimine';

  @override
  String get slipNotional => 'Nimiväärtus';

  @override
  String get slipEstEntry => 'Hinnanguline sisenemine';

  @override
  String get slipRange => 'Vahemik';

  @override
  String slipLegsCount(int count) {
    return '$count osa';
  }

  @override
  String get slipOver => 'Kestus';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Päästik';

  @override
  String get slipLiqNoteCross =>
      'Hinnang põhineb sinu konto omakapitalil, finantsvõimendusel ja Hyperliquidi säilitusmarginaalil (pool algmarginaalist maksimaalse võimenduse korral). Seda mõjutavad muud positsioonid, tasud ja rahastamine. Lõpliku näitaja määrab platvorm pärast täitmist.';

  @override
  String get slipLiqNoteIsolated =>
      'Hinnang põhineb sinu marginaalil, finantsvõimendusel ja Hyperliquidi säilitusmarginaalil (pool algmarginaalist maksimaalse võimenduse korral). Seda mõjutavad tasud, rahastamine ja suurte positsioonide astmed. Lõpliku näitaja määrab platvorm pärast täitmist.';

  @override
  String slipWideSpread(String percent) {
    return 'Lai hinnavahe: $percent%. Turutellimused võivad siin täituda keskhinnast märgatavalt erineva hinnaga.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Esita $side $coin limiit';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Esita $count astmelist $side tellimust';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Alusta TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Esita stopptellimus';

  @override
  String get slipCtaTakeProfit => 'Esita take-profit';

  @override
  String get closeMarketUnavailable =>
      'Turg pole saadaval. Proovi hiljem uuesti.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Selle turu tellimuse üksikasjad pole saadaval.';

  @override
  String closeTitle(String coin) {
    return 'Sulge $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Sulge $percent% kohe';
  }

  @override
  String get closeMarketCta => 'Sulge turuhinnaga';

  @override
  String get closeLimitCta => 'Sulge limiidiga';

  @override
  String get closeStopMarketCta => 'Sulge stopp-turutellimusega';

  @override
  String get closeStopLimitCta => 'Sulge stopp-limiidiga';

  @override
  String get closeTakeMarketCta => 'Sulge take-turutellimusega';

  @override
  String get closeTakeLimitCta => 'Sulge take-limiidiga';

  @override
  String get closeTwapCta => 'Sulge TWAP-iga';

  @override
  String get closeTwapMinutes => 'Kestus (minutites, 5–10080)';

  @override
  String get trailingClose => 'Sulge';

  @override
  String get trailingFollowsLowBuys =>
      'Järgib põhja ja ostab, kui hind tõuseb sinu jälgimiskauguse võrra.';

  @override
  String get trailingFollowsHighSells =>
      'Järgib tippu ja müüb, kui hind langeb sinu jälgimiskauguse võrra.';

  @override
  String get trailingDistance => 'Jälgimiskaugus';

  @override
  String get trailingDistanceUsd => 'Kaugus (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktiveerimishind (USD)';

  @override
  String get trailingPlace => 'Esita jälgiv stopp';

  @override
  String get hlOrdersEmpty =>
      'Ootel tellimusi pole.\nTellimused, mis kohe ei täitu, ilmuvad siia.';

  @override
  String get hlOrdersStop => 'Stopp';

  @override
  String get hlOrdersReduceOnly => 'Ainult vähendamine';

  @override
  String get hlOrdersTrailingStopMarket => 'Jälgiv stopp-turutellimus';

  @override
  String get hlNoHistoryYet => 'Ajalugu veel pole';

  @override
  String get hlClosePosition => 'Sulge positsioon';

  @override
  String get hlLongsPayShorts => 'Longid maksavad shortidele';

  @override
  String get hlShortsPayLongs => 'Shortid maksavad longidele';

  @override
  String get hlChartEntry => 'Sisenemine';

  @override
  String get hlChartLiq => 'Likv';

  @override
  String hlChartYourEntry(String price) {
    return 'Sinu sisenemine $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvideerimine $price';
  }

  @override
  String get hlPositionYouPutIn => 'Sinu panus';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x võimendus';
  }

  @override
  String get hlPositionNoLeverage => 'Võimenduseta';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Praegu väärt $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Kasum $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Kahjum $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Jälg';

  @override
  String get hlChartStop => 'Stopp';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Ostulimiit';

  @override
  String get hlSellLimit => 'Müügilimiit';

  @override
  String get hlOrderBookUnavailable => 'Tellimusraamat pole saadaval';

  @override
  String get hlOrderBook => 'Tellimusraamat';

  @override
  String get hlEmptyBook => 'Tühi raamat';

  @override
  String get hlSpread => 'Hinnavahe';

  @override
  String get hlRecentTrades => 'Hiljutised tehingud';

  @override
  String get hlWaitingNextTrade => 'Ootame järgmist tehingut';

  @override
  String get hlMark => 'Märgistus';

  @override
  String get hlOpenInterest => 'Avatud positsioonid';

  @override
  String get hlFunding => 'Rahastamine';

  @override
  String hlChartBoughtSize(String size) {
    return 'Ostetud $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Müüdud $size';
  }

  @override
  String get hlChartYouTraded => 'Sa tegid siin tehingu';

  @override
  String get hlChartYouBought => 'Sa ostsid siin';

  @override
  String get hlChartYouSold => 'Sa müüsid siin';

  @override
  String hlChartOpenedLong(String size) {
    return 'Avatud long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Avatud short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Lisatud long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Lisatud short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Vähendatud long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Vähendatud short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Suletud long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Suletud short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Pööratud long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Pööratud short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvideeritud $size';
  }

  @override
  String get hlChartYouWentLong => 'Sa läksid siin long';

  @override
  String get hlChartYouWentShort => 'Sa läksid siin short';

  @override
  String get hlChartYouClosedHere => 'Sa sulgesid siin';

  @override
  String get hlWithdrawalsUnavailable =>
      'Väljamaksed pole ajutiselt saadaval. Proovi hiljem uuesti.';

  @override
  String get hlNoMarketsNow => 'Praegu pole turge kuvada';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin hinnaga $price';
  }

  @override
  String get ledgerSummaryOrder => 'Tellimus';

  @override
  String get ledgerSummaryReduceOnly => 'Ainult vähendamine';

  @override
  String get ledgerSummaryTrailingDistance => 'Jälgimiskaugus';

  @override
  String get ledgerSummaryActivation => 'Aktiveerimine';

  @override
  String get ledgerSummaryImmediately => 'Kohe';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Võrgu aktiveerimistasu (maksimum)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Tee raha väljamakseks kättesaadavaks';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Võta välja oma Ledgeri Bitcoini rahakotti';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Jälgiv stopp · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minutilised turud';

  @override
  String get builderSetAmount => 'Määra summa';

  @override
  String get builderOrderNotPlaced => 'Tellimust ei õnnestunud esitada.';

  @override
  String get builderBetNotPlaced => 'Ennustust ei õnnestunud teha.';

  @override
  String get builderMarketGone => 'See turg pole enam saadaval.';

  @override
  String get builderStepBuild => 'Koosta portfell';

  @override
  String get builderStepAmounts => 'Määra summad';

  @override
  String get builderStepReview => 'Vaata üle ja esita';

  @override
  String get builderClearSearch => 'Tühjenda otsing';

  @override
  String get builderSearchCoinsStocks => 'Otsi münte ja aktsiaid';

  @override
  String get builderNoMarketsNow => 'Praegu pole turge.';

  @override
  String get builderNoMarketsFound => 'Turge ei leitud.';

  @override
  String get builderMarketsLoadFailed =>
      'Turge ei õnnestunud laadida. Proovi hiljem uuesti.';

  @override
  String get builderSelectMarkets => 'Vali turud';

  @override
  String builderContinueSelected(int count) {
    return 'Jätka · $count valitud';
  }

  @override
  String get builderChooseMarkets => 'Vali turud oma portfelli koostamiseks.';

  @override
  String get builderReviewPortfolio => 'Vaata portfell üle';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Muuda summat, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Osta $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Eemalda turg';

  @override
  String builderFailedCount(int count) {
    return '$count ebaõnnestus. Vaata üksikasju ülalt.';
  }

  @override
  String get builderAllPlaced => 'Kõik esitati.';

  @override
  String builderAddToContinue(String amount) {
    return 'Jätkamiseks lisa $amount.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Esitamine: $done/$total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done/$total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Sissemakse: $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tee $count ennustust',
      one: 'Tee 1 ennustus',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esita $count tellimust',
      one: 'Esita 1 tellimus',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount saadaval: $pool';
  }

  @override
  String get importEnterXpub => 'Sisesta xPub';

  @override
  String get importInvalidXpub => 'Vigane laiendatud avaliku võtme vorming';

  @override
  String importAlreadyImported(String name) {
    return 'See rahakott on juba imporditud nimega \"$name\"';
  }

  @override
  String get importEnterAddress => 'Sisesta Bitcoini aadress';

  @override
  String get importInvalidAddress => 'Vigane Bitcoini aadressi vorming';

  @override
  String get pdfNotTaxShort =>
      'Ei ole maksudokument. Ainult isiklikuks ülevaateks.';

  @override
  String pdfPage(String number) {
    return 'Lehekülg $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Lehekülg $number/$count';
  }

  @override
  String get pdfTotalReceived => 'Saadud kokku';

  @override
  String get pdfTotalSent => 'Saadetud kokku';

  @override
  String get pdfNetFlow => 'Netovoog';

  @override
  String get pdfOpeningBalance => 'Algsaldo';

  @override
  String pdfBefore(String date) {
    return 'Enne $date';
  }

  @override
  String get pdfStartOfHistory => 'Ajaloo algus';

  @override
  String get pdfClosingBalance => 'Lõppsaldo';

  @override
  String get pdfOpeningPlusNet => 'Algsaldo pluss netovoog';

  @override
  String get pdfFeesPaid => 'Makstud tasud';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Pluss $amount platvormi tasusid';
  }

  @override
  String get pdfInvestingRealizedPnl =>
      'Investeerimise realiseeritud kasum/kahjum';

  @override
  String get pdfPredictionsNet => 'Ennustused neto';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Müügid ja kättesaamised miinus ennustused';

  @override
  String get pdfPredictionsClaimed => 'Ennustustest kätte saadud';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount ennustustes';
  }

  @override
  String get pdfLargestTransaction => 'Suurim tehing';

  @override
  String get pdfSummary => 'Kokkuvõte';

  @override
  String get pdfSummaryDesc =>
      'Perioodi kogusummad, saldod, tasud ja realiseeritud tulemused';

  @override
  String get pdfYearlyBreakdown => 'Aastane jaotus';

  @override
  String get pdfYearlyDesc =>
      'Aastased ja kvartaalsed kogusummad kategooriate kaupa';

  @override
  String get pdfPortfolioOverview => 'Portfelli ülevaade';

  @override
  String get pdfPortfolioDesc =>
      'Rahakottide jaotus ja tehingutüüpide jaotumine';

  @override
  String get pdfActivityAnalysis => 'Tegevuste analüüs';

  @override
  String get pdfActivityDesc => 'Mahu mustrid ja põhinäitajad';

  @override
  String get pdfActivityLedger => 'Tegevuste register';

  @override
  String get pdfLedgerDesc =>
      'Platvormipõhised tabelid perioodi kõigist kirjetest';

  @override
  String get pdfActivityReport => 'Tegevuste aruanne';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from kuni $to';
  }

  @override
  String get pdfGenerated => 'Koostatud';

  @override
  String get pdfWallets => 'Rahakotid';

  @override
  String get pdfTransactions => 'Tehingud';

  @override
  String get pdfDays => 'Päevad';

  @override
  String get pdfBtcPrice => 'BTC hind';

  @override
  String get pdfExecutiveSummary => 'Kokkuvõte';

  @override
  String get pdfContents => 'Sisukord';

  @override
  String pdfCoversOne(String venue) {
    return 'Hõlmab: $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Hõlmab: $list ja $last.';
  }

  @override
  String get pdfYear => 'Aasta';

  @override
  String get pdfReceived => 'Saadud';

  @override
  String get pdfReceivedUsd => 'Saadud (USD)';

  @override
  String get pdfSent => 'Saadetud';

  @override
  String get pdfSentUsd => 'Saadetud (USD)';

  @override
  String get pdfTxs => 'Tehinguid';

  @override
  String get pdfCategory => 'Kategooria';

  @override
  String get pdfValueUsd => 'Väärtus (USD)';

  @override
  String get pdfShare => 'Osakaal';

  @override
  String get pdfAnnualSummary => 'Aasta kokkuvõte';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Kvartaalne jaotus ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Jaotus kategooriate kaupa';

  @override
  String get pdfNotTaxTitle => 'Ei ole maksudokument';

  @override
  String get pdfTaxAdvice =>
      'Oma jurisdiktsiooni deklareerimisnõuete kohta küsi nõu kvalifitseeritud maksunõustajalt. Näidatud tehinguväärtused ei pruugi kajastada täpset fiat-väärtust iga tehingu ajal.';

  @override
  String get pdfNoActivity => 'Tegevusi pole';

  @override
  String get pdfNet => 'Neto';

  @override
  String get pdfWallet => 'Rahakott';

  @override
  String pdfAsOf(String date) {
    return 'Seisuga $date';
  }

  @override
  String get pdfWalletAllocation => 'Rahakottide jaotus';

  @override
  String get pdfTransactionTypes => 'Tehingutüübid';

  @override
  String get pdfWalletBreakdown => 'Jaotus rahakottide kaupa';

  @override
  String get pdfType => 'Tüüp';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Jaotus';

  @override
  String get pdfWalletTracked => 'Jälgitav';

  @override
  String get pdfWalletHardware => 'Riistvara';

  @override
  String get pdfWalletWatchOnly => 'Ainult vaatamiseks';

  @override
  String get pdfWalletStandard => 'Tavaline';

  @override
  String get pdfKeyMetrics => 'Põhinäitajad';

  @override
  String get pdfMostActiveWallet => 'Aktiivseim rahakott';

  @override
  String get pdfMostActiveMonth => 'Aktiivseim kuu';

  @override
  String get pdfLargestReceive => 'Suurim laekumine';

  @override
  String get pdfLargestSend => 'Suurim saatmine';

  @override
  String get pdfMedianTx => 'Tehingu mediaansuurus';

  @override
  String get pdfActiveMonths => 'Aktiivsed kuud';

  @override
  String get pdfActivityByDay => 'Tegevused päevade kaupa';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from kuni $to. Vahetus- ja pangatellimused näitavad mõlemat vara. Nende arveldusülekanded kuvatakse eraldi.';
  }

  @override
  String get pdfLedgerContinued => 'Tegevuste register (jätkub)';

  @override
  String get pdfDate => 'Kuupäev';

  @override
  String get pdfMarket => 'Turg';

  @override
  String get pdfDetails => 'Üksikasjad';

  @override
  String get pdfAmountUsd => 'Summa (USD)';

  @override
  String get pdfAmount => 'Summa';

  @override
  String get pdfRealizedPnl => 'Realiseeritud kasum/kahjum';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Tasu';

  @override
  String get pdfStatus => 'Olek';

  @override
  String get pdfNoBalanceData => 'Saldo andmed puuduvad';

  @override
  String get pdfWeekdaysShort => 'E,T,K,N,R,L,P';

  @override
  String get pdfVenueInvesting => 'Investeerimine (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Ennustused (Polymarket)';

  @override
  String get pdfOther => 'Muu';

  @override
  String pdfRowSent(String rail) {
    return '$rail saadetud';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail saadud';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider ost';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider vahetus';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Kättesaamata sissemakse';

  @override
  String get pdfRowBankPurchase => 'Pangaost';

  @override
  String get pdfRowBankWithdrawal => 'Pangaväljamakse';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoini sissemakse';

  @override
  String get pdfRowPredictionsReceived => 'Ennustused saadud';

  @override
  String get pdfRowPredictionsDeposit => 'Ennustuste sissemakse';

  @override
  String get pdfRowPredictionsWithdrawal => 'Ennustuste väljamakse';

  @override
  String get pdfRowPredictionsBuy => 'Ennustuste ost';

  @override
  String get pdfRowPredictionsSell => 'Ennustuste müük';

  @override
  String get pdfRowPredictionsClaim => 'Ennustuste kättesaamine';

  @override
  String get pdfCatExchange => 'Vahetus';

  @override
  String get pdfStatusConfirmed => 'Kinnitatud';

  @override
  String get pdfStatusPending => 'Ootel';

  @override
  String get pdfStatusUnclaimed => 'Kätte saamata';

  @override
  String get pdfStatusCompleted => 'Lõpetatud';

  @override
  String get pdfStatusFilled => 'Täidetud';

  @override
  String get pdfStatusFailed => 'Ebaõnnestus';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count täitmist',
      one: '1 täitmine',
    );
    return '$_temp0, tasud $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjet',
      one: '1 kirje',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC hind $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tehingut',
      one: '1 tehing',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, neto $net';
  }

  @override
  String get pdfDisclaimer =>
      'See aruanne on ainult isiklikuks ülevaateks. See ei ole maksudokument ja võib olla puudulik või ebatäpne.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute tegevuste aruanne. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Max';

  @override
  String get hlBookPrice => 'Hind';

  @override
  String get hlBookSize => 'Suurus';

  @override
  String get hl24hHigh => '24 h kõrgeim';

  @override
  String get hl24hLow => '24 h madalaim';

  @override
  String get hl24hVolume => '24 h maht';

  @override
  String hlFundingIn(int minutes) {
    return '$minutes min pärast';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual aastas)';
  }

  @override
  String get chartIndFundingNote => 'Maksed pikkade ja lühikeste vahel';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual aastas) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Kokku $value';
  }

  @override
  String get chartFundingEmpty => 'Nende kuupäevade kohta rahastamist pole';

  @override
  String get chartFundingError => 'Rahastamist ei õnnestunud laadida';

  @override
  String get hlWideSpreadAck =>
      'Saan aru, et sellel turul on praegu väga lai hinnavahe.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size, kestus $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Positsioone veel pole';

  @override
  String get pdfFooterTagline => 'kute. Isehallatav Bitcoini rahakott.';

  @override
  String get psbtShareText => 'Allkirjasta see tehing';

  @override
  String get usdSendAddressUnsupported =>
      'Sellele aadressile ei saa dollareid saata.';

  @override
  String get usdSendConvertedFromDollars => 'Konverteeritud sinu dollaritest';

  @override
  String get polyPillTrending => 'Populaarne';

  @override
  String get polyPillBreaking => 'Värske';

  @override
  String get polyPillNew => 'Uus';

  @override
  String get polyPillLive => 'Otse';

  @override
  String get polyPillPolitics => 'Poliitika';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krüpto';

  @override
  String get polyPillEconomy => 'Majandus';

  @override
  String get polyPillWorld => 'Maailm';

  @override
  String get polyPillMore => 'Rohkem';

  @override
  String get polySubAll => 'Kõik';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 tund';

  @override
  String get polySub4h => '4 tundi';

  @override
  String get polySubDaily => 'Päevane';

  @override
  String get polySubWeekly => 'Nädalane';

  @override
  String get polySubMonthly => 'Kuine';

  @override
  String get polySubYearly => 'Aastane';

  @override
  String get polySubPreMarket => 'Eelturg';

  @override
  String get polySubFutures => 'Futuurid';

  @override
  String get polySubFinance => 'Rahandus';

  @override
  String get polyPillEsports => 'E-sport';

  @override
  String get polyPillGeopolitics => 'Geopoliitika';

  @override
  String get polyPillTech => 'Tehnoloogia';

  @override
  String get polyPillCulture => 'Kultuur';

  @override
  String get polyPillWeather => 'Ilm';

  @override
  String get polyPillMentions => 'Mainimised';

  @override
  String get polyPillElections => 'Valimised';

  @override
  String get polyPillArt => 'Kunst';

  @override
  String get polySubTargets => 'Sihid';

  @override
  String get polySubInstitutions => 'Institutsioonid';

  @override
  String get polySubIndustry => 'Tööstus';

  @override
  String get polySubProtocolMetrics => 'Protokolli näitajad';

  @override
  String get polySubStocks => 'Aktsiad';

  @override
  String get polySubEarnings => 'Tulemused';

  @override
  String get polySubIndices => 'Indeksid';

  @override
  String get polySubCommodities => 'Toorained';

  @override
  String get polySubForex => 'Valuutad';

  @override
  String get polySubPrivates => 'Erafirmad';

  @override
  String get polySubAcquisitions => 'Ülevõtmised';

  @override
  String get polySubIpos => 'IPO-d';

  @override
  String get polySubFedRates => 'Fedi intressimäärad';

  @override
  String get polySubPredictionMarkets => 'Ennustusturud';

  @override
  String get polySubTreasuries => 'Riigivõlakirjad';

  @override
  String get polySubKpis => 'KPI-d';

  @override
  String get polySubTemperature => 'Temperatuur';

  @override
  String get polySubPrecipitation => 'Sademed';

  @override
  String get polySubDrought => 'Põud';

  @override
  String get polySubGlobal => 'Globaalne';

  @override
  String get polySubTornadoes => 'Tornaadod';

  @override
  String get polySubHurricanes => 'Orkaanid';

  @override
  String get polySubEarthquakes => 'Maavärinad';

  @override
  String get polySubVolcanoes => 'Vulkaanid';

  @override
  String get polySubPandemics => 'Pandeemiad';

  @override
  String get polySportSoccer => 'Jalgpall';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Kriket';

  @override
  String get polySportBasketball => 'Korvpall';

  @override
  String get polySportBaseball => 'Pesapall';

  @override
  String get polySportFootball => 'Ameerika jalgpall';

  @override
  String get polySportHockey => 'Hoki';

  @override
  String get polySportRugby => 'Ragbi';

  @override
  String get polySportTableTennis => 'Lauatennis';

  @override
  String get polySportDarts => 'Noolemäng';

  @override
  String get polySportVolleyball => 'Võrkpall';

  @override
  String get polySportHandball => 'Käsipall';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Võitlusalad';

  @override
  String get polySportMotorsports => 'Motosport';

  @override
  String get polySportCycling => 'Jalgrattasport';

  @override
  String get polySportChess => 'Male';

  @override
  String get polyDayTomorrow => 'Homme';

  @override
  String get polyMoreTitle => 'Kõik kategooriad';

  @override
  String get polyStatsTitle => 'Statistika';

  @override
  String get polyStatEnds => 'Lõpeb';

  @override
  String get polyStatEnded => 'Lõppes';

  @override
  String get polyRulesAndResolution => 'Reeglid ja lahendamine';

  @override
  String polyCardMoveToday(String move) {
    return '$move täna';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count veel';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count turgu';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount maht';
  }

  @override
  String get polyCountSoFar => 'Seni kokku';

  @override
  String get polyCountNow => 'Praegu';

  @override
  String get polyMapRepublican => 'Vabariiklased';

  @override
  String get polyMapDemocratic => 'Demokraadid';

  @override
  String get polyMapIndependent => 'Sõltumatud';

  @override
  String get polyMapNotRepublican => 'Mitte vabariiklased';

  @override
  String get polyMapNotDemocratic => 'Mitte demokraadid';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Vabariiklased juhivad $count osariigis $total-st';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraadid juhivad $count osariigis $total-st';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Jah juhib $count osariigis $total-st';
  }

  @override
  String get polyMapNoMarket => 'Avatud turgu pole';

  @override
  String get polyMapChanceOfYes => 'Jah-i tõenäosus';

  @override
  String get polyMapTapToBuild => 'Puuduta osariike, et oma kaart koostada';

  @override
  String get polyMapMostLikely => 'Kõige tõenäolisem kaart';

  @override
  String get polyMapYourMap => 'Sinu kaart';

  @override
  String get polyMapNoSuchMap => 'Selle kaardi jaoks pole turgu';

  @override
  String get polyMapBackToMostLikely =>
      'Tagasi kõige tõenäolisema kaardi juurde';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side sinu kaardil';
  }

  @override
  String get polyPillWatchlist => 'Jälgimisloend';

  @override
  String get polyWatchlistAdd => 'Lisa jälgimisloendisse';

  @override
  String get polyWatchlistRemove => 'Eemalda jälgimisloendist';

  @override
  String get hlWatchlistCreate => 'Loo jälgimisloend';

  @override
  String get hlWatchlistCreateHint =>
      'Vali turud, mida jälgid. Investeerimine avaneb nendega.';

  @override
  String get livestreamInMiniPlayer => 'Mängib minimängijas';

  @override
  String polyLivePossession(String team) {
    return 'Pall on meeskonnal $team';
  }

  @override
  String get polyMomentumTitle => 'Hoog';

  @override
  String polyPressureLabel(String team) {
    return 'Surve: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Loetud ainult turuhindadest: võidu tõenäosus tõusis $minutes minutiga $points punkti, kuigi skoor ei muutunud.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Loetud ainult turuhindadest: võidu tõenäosus tõusis $minutes minutiga $points punkti, kuigi skoor ei muutunud, ja ka Üle-hind tõuseb.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Varasemad kaardid $score';
  }

  @override
  String get polyGameMoneyline => 'Võitja';

  @override
  String get polyGameSpread => 'Händikäp';

  @override
  String get polyGameTotal => 'Kokku';

  @override
  String get polyMoreMarkets => 'Rohkem turge';

  @override
  String get polyGroupHalves => 'Poolajad';

  @override
  String get polyGroupQuarters => 'Veerandajad';

  @override
  String get polySubStreams => 'Otseülekanded';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Mängu ajal ootavad tellimused $seconds s, enne kui jõuavad tellimusraamatusse.';
  }

  @override
  String get polyMarkerGoal => 'Värav';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Skoor';

  @override
  String get polyMarkerCorrection => 'Skoor parandatud';

  @override
  String get polyMarkerFinal => 'Lõpp';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Lõpp · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Täna $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Homme $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Lõpeb täna kell $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Lõpeb homme kell $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Algab $minutes min pärast';
  }

  @override
  String get polyMarkerHalfTime => 'Poolaeg';

  @override
  String get polyMarkerSecondHalf => '2. poolaeg';

  @override
  String get polyMarkerFullTime => 'Mäng läbi';

  @override
  String polyMarkerSet(String number) {
    return '$number. sett';
  }

  @override
  String polyMarkerMap(String number) {
    return '$number. kaart';
  }

  @override
  String polyMarkerMapWon(String number) {
    return '$number. kaart võidetud';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return '$number. kaart: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (ligikaudne aeg)';
  }

  @override
  String get livestreamMiniPlayer => 'Minimängija';

  @override
  String livestreamOnHost(String host) {
    return 'Otse: $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Praegu mängib: $title';
  }

  @override
  String get hlPillTrending => 'Populaarne';

  @override
  String get hlKindAll => 'Kõik';

  @override
  String get comboCombineTitle => 'Ühenda üheks ennustuseks';

  @override
  String get comboCombineSubtitle =>
      'Üks summa. Iga osa peab võitma, et saada suurem väljamakse.';

  @override
  String get comboStake => 'Summa';

  @override
  String get comboGettingPrice => 'Hinna hankimine';

  @override
  String get comboPaysIfAllWin => 'Maksab, kui iga osa võidab';

  @override
  String get comboMultiplier => 'Kordaja';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Hind kehtib $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Hinna värskendamine';

  @override
  String get comboGetNewPrice => 'Hangi uus hind';

  @override
  String get comboNoPrice =>
      'Sellele kombole pole praegu hinda. Proovi teist summat või muid osi.';

  @override
  String get comboPriceFailed => 'Hinda ei õnnestunud saada. Proovi uuesti.';

  @override
  String get comboTooManyPrices =>
      'Liiga palju hinnapäringuid. Oota minut ja proovi uuesti.';

  @override
  String get comboPlace => 'Tee kombo';

  @override
  String get comboPlaced => 'Kombo tehtud';

  @override
  String comboPlacedBody(String amount) {
    return 'Maksab $amount, kui iga osa võidab.';
  }

  @override
  String get comboSettling => 'Sinu kombo on arveldamisel. Kontrollime edasi.';

  @override
  String get comboDeclined =>
      'Hind võeti tagasi enne, kui sinu kombo täitus. Midagi ei kulutatud.';

  @override
  String get comboPriceChanged =>
      'Hind muutus. Kontrolli uut hinda ja kinnita uuesti.';

  @override
  String get comboStillSettling =>
      'Varasem kombo on veel arveldamisel. Proovi hetke pärast uuesti.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombo · $count osa';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Kinnita oma $count-osaline kombo';
  }

  @override
  String get stepUpReasonComboClose => 'Kinnita oma kombo sulgemine';

  @override
  String get combosTitle => 'Kombod';

  @override
  String get comboPotentialPayout => 'Võimalik väljamakse';

  @override
  String get comboEstimatedValue => 'Hinnanguline väärtus';

  @override
  String get comboEstimateNote =>
      'Hinnang osade hindade põhjal. Täpne hind kuvatakse sulgemisel.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled/$total osa arveldatud';
  }

  @override
  String get comboLegWon => 'Võit';

  @override
  String get comboLegLost => 'Kaotus';

  @override
  String get comboLegOpen => 'Avatud';

  @override
  String get comboLegVoid => 'Tühistatud';

  @override
  String get comboLegs => 'Osad';

  @override
  String get comboChartEstimate => 'Hinnanguline väärtus ajas';

  @override
  String get comboChartUnavailable => 'Selle kombo graafikut veel pole';

  @override
  String get comboClose => 'Sulge kombo';

  @override
  String comboCloseFor(String amount) {
    return 'Saad $amount';
  }

  @override
  String get comboCloseExact => 'Täpne summa pärast tasusid';

  @override
  String comboClosed(String amount) {
    return 'Kombo suleti summaga $amount';
  }

  @override
  String get comboNoBuyers =>
      'Keegi ei osta praegu seda kombot. Proovi hiljem uuesti.';

  @override
  String comboClaim(String amount) {
    return 'Võta kätte $amount';
  }

  @override
  String get comboLost => 'See kombo kaotas';

  @override
  String get hlOrdersEndedTitle => 'Hyperliquid lõpetas';

  @override
  String get hlOrderEndedMargin =>
      'Tühistatud: selle avatuna hoidmiseks polnud piisavalt marginaali.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Tühistatud: see sai vähendada ainult positsiooni, mida enam pole.';

  @override
  String get hlOrderEndedSibling =>
      'Tühistatud: selle take-profit või stop-loss paariline täideti.';

  @override
  String get hlOrderEndedOiCap =>
      'Tühistatud: see turg jõudis avatud positsioonide limiidini.';

  @override
  String get hlOrderEndedDelisted => 'Tühistatud: see turg eemaldati.';

  @override
  String get hlOrderEndedLiquidated => 'Tühistatud: positsioon likvideeriti.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Tühistatud: see oleks täitunud sinu teise tellimuse vastu.';

  @override
  String get hlOrderEndedScheduled => 'Tühistatud ajastatud tühistamisega.';

  @override
  String get hlOrderEndedTriggered =>
      'Käivitatud: hind saavutati ja tellimus saadeti.';

  @override
  String get hlOrderEndedRejected => 'Hyperliquid lükkas tagasi.';

  @override
  String get hlOrderEndedOther => 'Hyperliquid lõpetas.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin tellimus täidetud';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit käivitus';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss käivitus';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin päästiktellimus saadetud';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Sinu $coin positsioon likvideeriti';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin on likvideerimishinnast ($price) kaugusel $distance. Lisa marginaali või vähenda positsiooni.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin rahastamistasu on kõrge: sinu positsioon maksab umbes $amount päevas.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin tellimus: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Järgmine rahastamine $time pärast: maksad umbes $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Järgmine rahastamine $time pärast: saad umbes $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin on sinu take-profit hinnast ($price) kaugusel $distance.';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin on sinu stop-loss hinnast ($price) kaugusel $distance.';
  }

  @override
  String get hlLayerPressure => 'Ostu- ja müügisurve';

  @override
  String get hlLayerPressureNote =>
      'Viimase 5 minuti ostude ja müükide osakaal';

  @override
  String get hlLayerBigTrades => 'Suured tehingud';

  @override
  String get hlLayerBigTradesNote =>
      'Tavatult suured tehingud alates graafiku avamisest';

  @override
  String get hlLayerOi => 'Avatud positsioonide signaal';

  @override
  String get hlLayerOiNote =>
      'Kuvatakse pärast 10 minutit graafikul, kui see järsult liigub';

  @override
  String get hlLayerCrowd => 'Ennustuste tasemed';

  @override
  String get hlLayerCrowdNote => 'Hinnani jõudmise tõenäosus Ennustuste põhjal';

  @override
  String get hlLayerMacro => 'Fedi ja inflatsiooni kuupäevad';

  @override
  String get hlLayerMacroNote =>
      'Fedi järgmine otsus ja USA inflatsiooniaruanne';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent kuupäevaks $date';
  }

  @override
  String get hlChartFedDecision => 'Fedi otsus';

  @override
  String get hlChartUsInflation => 'USA inflatsioon';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Avatud positsioonid kasvavad: $percent $minutes minutiga';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Avatud positsioonid vähenevad: $percent $minutes minutiga';
  }

  @override
  String get hlMarginAdd => 'Lisa marginaali';

  @override
  String get hlMarginRemove => 'Eemalda marginaali';

  @override
  String get hlMarginAddExplain =>
      'Suurem marginaal viib likvideerimishinna kaugemale. See võetakse sinu vabast rahast.';

  @override
  String get hlMarginRemoveExplain =>
      'Väiksem marginaal toob likvideerimishinna lähemale. See läheb tagasi sinu vaba raha hulka.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Saadaval: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Saab eemaldada: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Finantsvõimendus pärast';

  @override
  String get hlMarginTooMuch => 'See on rohkem, kui saad liigutada.';

  @override
  String get hlMarginAdded => 'Marginaal lisatud';

  @override
  String get hlMarginRemoved => 'Marginaal eemaldatud';

  @override
  String hlMarginStepUp(String coin) {
    return 'Muuda $coin marginaali';
  }

  @override
  String get hlPositionMoney => 'Sinu raha positsioonis';

  @override
  String get hlIfYouCloseNow => 'Kui sulged praegu';

  @override
  String get hlMargin => 'Marginaal';

  @override
  String get hlPositionSizeExplain =>
      'Positsiooni suurus on summa, mida sinu finantsvõimendus juhib, mitte sinu raha. Sulgemisel saad tagasi oma marginaali koos kasumi või kahjumiga.';

  @override
  String get hlLiquidation => 'Likvideerimine';

  @override
  String hlLiqAway(String percent) {
    return '$percent kaugusel';
  }

  @override
  String get hlNoLiquidationPrice => 'Likvideerimishind puudub';

  @override
  String get hlMarginModeAdd => 'Lisa';

  @override
  String get hlMarginModeRemove => 'Eemalda';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Lisa marginaali: $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Eemalda marginaali: $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Lisab sellele positsioonile $amount sinu Investeerimise saldost.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Võtab sellest positsioonist $amount tagasi sinu Investeerimise saldosse.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvideerimishind muutub: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Sinu Investeerimise saldo muutub: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'See muudab ka sinu avatud $coin positsiooni finantsvõimendust ja marginaali režiimi.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin on jõudnud avatud positsioonide limiidini. Positsiooni suurendavad tellimused võidakse tagasi lükata. Vähendamine ja sulgemine töötavad endiselt.';
  }

  @override
  String get hlRejectTick =>
      'Hind ei sobi selle turu hinnasammudega. Proovi ümaramat hinda.';

  @override
  String get hlRejectMinNotional =>
      'Tellimuse väärtus peab olema vähemalt 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'See tellimus saab sinu positsiooni ainult vähendada, kuid oleks seda suurendanud. Positsioon võib olla juba suletud.';

  @override
  String get hlRejectPostOnly =>
      'Post-only tellimus ei saa kohe täituda. Liiguta hind turuhinnast eemale.';

  @override
  String get hlRejectNoLiquidity =>
      'Selle hinnaga polnud kellegagi tehingut teha. Proovi uuesti või luba suuremat libisemist.';

  @override
  String get hlRejectTpsl =>
      'Take-profit või stop-loss hind on praeguse hinna vales pooles.';

  @override
  String get hlRejectOiCap =>
      'See turg on jõudnud avatud positsioonide limiidini, seega positsioonide suurendamine on peatatud. Saad endiselt vähendada või sulgeda.';

  @override
  String get hlRejectOracle => 'See hind on turuhinnast liiga kaugel.';

  @override
  String amountMinimumInline(String amount) {
    return 'Miinimum $amount';
  }

  @override
  String get salSource => 'Allikas';

  @override
  String get portfolioStatVolume => 'Kaubeldud maht';

  @override
  String get portfolioStatTrades => 'Tehingud';

  @override
  String get investingDeposit => 'Investeerimise sissemakse';

  @override
  String get predictionsDeposit => 'Ennustuste sissemakse';

  @override
  String get walletActionsTitle => 'Finantskeskus';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent kogusummast';
  }

  @override
  String get shareHeaderLabel => 'Saada sõbrale';

  @override
  String get bragPositionAction => 'Uhkelda selle positsiooniga';

  @override
  String get bragPositionActionSub => 'Kaart sinu tulemusega';

  @override
  String get bragPortfolioAction => 'Uhkelda oma portfelliga';

  @override
  String get bragBarLabel => 'Jaga ja uhkelda';

  @override
  String get bragPortfolioBarLabel => 'Jaga portfelli';

  @override
  String get bragPnlBarLabel => 'Jaga kasumit';

  @override
  String get bragMyPnl => 'Minu kasum';

  @override
  String bragShareText(String title, String link) {
    return '$title Kute\'is $link';
  }

  @override
  String get bragMyPortfolio => 'Minu portfell';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count veel',
      one: '+$count veel',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kood';

  @override
  String get bragSinceYouBought => 'Ostust saati';

  @override
  String get bragAboutIt => 'Uhkelda sellega';

  @override
  String get positionShareCardSub => 'Saada turg või näita oma tulemust';

  @override
  String get recoverYourAccountTitle => 'Taasta oma konto';

  @override
  String get barNeedAmount => 'Sisesta summa';

  @override
  String get barNeedLowerAmount => 'Vähenda summat';

  @override
  String get barNeedRaiseAmount => 'Suurenda summat';

  @override
  String get barNeedRecipient => 'Lisa saaja';

  @override
  String get barNeedNetwork => 'Vali võrk';

  @override
  String get barNeedCoin => 'Vali münt';

  @override
  String get barNeedAddress => 'Kleebi aadress';

  @override
  String get barNeedValidAddress => 'Kontrolli aadressi';

  @override
  String get barNeedTick => 'Jätkamiseks märgi kast';

  @override
  String get barNeedPin => 'Sisesta oma 6-kohaline PIN';

  @override
  String get barNeedPinAgain => 'Sisesta PIN uuesti';

  @override
  String get barNeedPinCreate => 'Loo';

  @override
  String get barNeedName => 'Sisesta nimi';

  @override
  String get barNeedCode => 'Sisesta kood';

  @override
  String get barNeedPhrase => 'Sisesta oma 12 sõna';

  @override
  String get passkeyChoiceHaveWallet => 'Mul on juba rahakott';

  @override
  String get startLogIn => 'Logi sisse';

  @override
  String get logInChoiceDescription => 'Vali, kuidas oma rahakoti avad.';

  @override
  String get logInWithWords => 'Kasuta oma 12 sõna';

  @override
  String get barNeedPublicKey => 'Kleebi avalik võti';

  @override
  String get barNeedNote => 'Kirjuta märkus';

  @override
  String get barNeedFee => 'Vali tasu';

  @override
  String get barNeedPrice => 'Hinna hankimine…';

  @override
  String get barNeedOption => 'Tee valik';

  @override
  String get barNeedWallet => 'Vali rahakott';

  @override
  String get barNeedCheckAmount => 'Kontrolli summat';

  @override
  String get barNeedWait => 'Üks hetk…';

  @override
  String get searchPredictionsOrManageAi => 'Otsi ennustusi või halda AI-ga';

  @override
  String get searchInvestmentsOrManageAi =>
      'Otsi investeeringuid või halda AI-ga';

  @override
  String get searchOrManageAi => 'Otsi või halda AI-ga';

  @override
  String get connectOwnAiTitle => 'Ühenda oma AI';

  @override
  String get connectOwnAiSubtitle =>
      'Lase Claude\'il, ChatGPT-l või Grokil oma rahakotti hallata';

  @override
  String get financialHubAndSettings => 'Finantskeskus ja seaded';

  @override
  String get portfolioStatsActive => 'Aktiivsed';

  @override
  String get portfolioStatsHistoric => 'Ajalugu';

  @override
  String get portfolioStatAtStake => 'Panustatud summa';

  @override
  String get portfolioProfitLoss => 'Kasum';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Suurenda long-positsiooni · $amount',
        'other': 'Suurenda short-positsiooni · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vähenda long-positsiooni · $amount',
        'other': 'Vähenda short-positsiooni · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sulge long-positsioon',
        'other': 'Sulge short-positsioon',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pööra long-positsiooniks · $amount',
        'other': 'Pööra short-positsiooniks · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sul on long-positsioon $size $coin — see suurendab seda',
        'other': 'Sul on short-positsioon $size $coin — see suurendab seda',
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
            'Sul on long-positsioon $size $coin — see vähendab selle suuruseks $remaining $coin',
        'other':
            'Sul on short-positsioon $size $coin — see vähendab selle suuruseks $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Sul on long-positsioon $size $coin — see sulgeb selle',
        'other': 'Sul on short-positsioon $size $coin — see sulgeb selle',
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
            'Sul on long-positsioon $size $coin — see sulgeb selle ja avab short-positsiooni $remainder $coin',
        'other':
            'Sul on short-positsioon $size $coin — see sulgeb selle ja avab long-positsiooni $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positsiooni suurendatud',
        'other': 'Short-positsiooni suurendatud',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positsiooni vähendatud · $size $coin',
        'other': 'Short-positsiooni vähendatud · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long-positsioon suletud',
        'other': 'Short-positsioon suletud',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Pööratud long-positsiooniks · $size $coin',
        'other': 'Pööratud short-positsiooniks · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investeeringud kokku';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount liigub sihtkohta $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount tuleb tagasi platvormilt $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount pole saadaval, kuni tasakaalustamine lõpeb';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Saabumas $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Lisa $amount Dollaritesse';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side miinimum: $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Pane miinimum valikule $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount valikule $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Lisa $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Miinimumini on puudu $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Suurendab sinu Long-positsiooni',
        'other': 'Suurendab sinu Short-positsiooni',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · maksab võidu korral $amount';
  }

  @override
  String get slipMoveFee => 'Ülekandetasu';

  @override
  String get slipMoveFromDollars => 'Ülekanne Dollaritest';

  @override
  String get slipMoveFromBitcoin => 'Ülekanne Bitcoinist';

  @override
  String get slipMoveFromInvesting => 'Ülekanne Investeerimisest';

  @override
  String get slipMoveFromPredictions => 'Ülekanne Ennustustest';

  @override
  String get addMoneyToInvestments => 'Lisa raha Dollaritesse';

  @override
  String get depositFromSpendingWallet => 'Sinu kulutamise rahakott';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Sinu kulutamise rahakott · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Saa aadress, kuhu dollareid saata';

  @override
  String get portfolioStatOpenPnl => 'Avatud kasum';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Saada $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Liiguta $amount sihtkohta $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered kohale jõudnud · $remaining jäänud';
  }

  @override
  String get activityPartlyDone => 'Osaliselt tehtud';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount on endiselt kontol $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Sinu $amount on kontol $balance. Puuduta, et liigutada see Bitcoini';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Sinu $amount on kontol $balance. Saatmine ei läinud läbi';
  }

  @override
  String get usdReceiveDepositNow => 'Sissemakse kohe';

  @override
  String get usdReceiveFromYourWallet => 'Sinu rahakotist';

  @override
  String get usdReceiveFromAnotherWallet => 'Teisest rahakotist või börsilt';

  @override
  String get receiveAnotherCrypto => 'Muu krüpto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins ja muud';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first ja $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Sinu rahakotti';

  @override
  String get usdWithdrawToAnotherWallet => 'Teise rahakotti või börsile';

  @override
  String get usdWithdrawNow => 'Võta kohe välja';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Lisame $amount Dollaritesse';
  }

  @override
  String get slipStepPreparingPrediction => 'Valmistame sinu ennustust ette';

  @override
  String get slipStepPreparingOrder => 'Valmistame sinu tehingut ette';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Panustame $amount valikule $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Avame $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Võtab oodatust kauem aega. Palun oota veidi, peaaegu valmis.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Sinu $amount on Dollarites. Puuduta, et esitada.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Dollaritesse lisamine ei õnnestunud. Sinu bitcoin tuleb tagasi.';

  @override
  String get slipFundingPriceMoved => 'Hind muutus liiga kiiresti.';

  @override
  String get slipFundingRoundClosed =>
      'See voor sulgus enne, kui sinu raha kohale jõudis.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Hind muutus $price peale, kuni sinu raha liikus.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'See voor lõppes, kuni sinu raha liikus. Sinu $amount on kontol Ennustused.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Sinu $amount on kontol Ennustused. Puuduta, et uuesti proovida.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Sinu $amount on kontol Investeerimine. Puuduta, et uuesti proovida.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Lisame $coin positsioonile $amount marginaali';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Sinu $amount on Dollarites. Puuduta, et lisada marginaali.';
  }

  @override
  String get positionProtectIt => 'Kaitse seda';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Kui $market langeb tasemele $price, see positsioon suletakse ja kaotad $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Kui $market tõuseb tasemele $price, see positsioon suletakse ja kaotad $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Kui $outcome kaotab, kaotad $cost; kui see võidab, saad $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Liigutame $amount kontolt $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return '$amount liigutatud kontolt $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Liigutame $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return '$amount liigutatud: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount kontolt $source ei liikunud';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Konto $source marsruut on hõivatud, läheme läbi konto $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'Kontolt $source läheme läbi konto $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Konto $source marsruut pole saadaval, läheme läbi konto $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Summa on otse kontolt $source minekuks liiga väike, läheme läbi konto $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Sinu $amount on kontol $balance. Tehing ei läinud läbi';
  }

  @override
  String get moneyStepConverting => 'Teisendame pUSD-ks';

  @override
  String get moneyStepConverted => 'Teisendatud pUSD-ks';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ootame, kuni kõik saabub',
      two: 'Ootame, kuni mõlemad saabuvad',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kõik saabus',
      two: 'Mõlemad saabusid',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Liigutame $amount1 kontolt $source1 ja $amount2 kontolt $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Liigutame $amount $count saldolt';
  }

  @override
  String get moneyStepApproving => 'Kinnitame kulutusõiguse';

  @override
  String get moneyStepApproved => 'Kulutusõigus kinnitatud';

  @override
  String get moneyStepConfirming => 'Kontrollime saldot';

  @override
  String get moneyStepConfirmed => 'Saldo kinnitatud';

  @override
  String get moneyStepCrediting => 'Kanname kauplemissaldole';

  @override
  String get moneyStepCredited => 'Kantud kauplemissaldole';

  @override
  String moneyStepBuying(String amount) {
    return 'Liigutame $amount Bitcoini';
  }

  @override
  String moneyStepBought(String amount) {
    return '$amount liigutatud Bitcoini';
  }

  @override
  String get moneyStepArriving => 'Jõuab kontole Bitcoin';

  @override
  String get moneyStepArrived => 'Jõudis kontole Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Saadame $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Saadetud $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Kohas $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count/$total kohal';
  }

  @override
  String get moneyJourneyPlaced => 'Esitatud!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Tagastatud sinu $network aadressile $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Selle liigutamiseks kasuta rahakotti nagu MetaMask sama taastefraasiga.';

  @override
  String get cctpRefundContactSupport =>
      'Selle liigutamiseks võta ühendust toega.';

  @override
  String get portfolioSectionPnlCharts => 'Kasum';

  @override
  String get portfolioSectionBalances => 'Positsioonid';

  @override
  String balanceChangePastWeek(String change) {
    return '$change viimase nädalaga';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change viimase kuuga';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change viimase 3 kuuga';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change viimase aastaga';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change kokku';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change alates $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Viimase nädalaga muutust pole';

  @override
  String get balanceNoChangePastMonth => 'Viimase kuuga muutust pole';

  @override
  String get balanceNoChangePast3Months => 'Viimase 3 kuuga muutust pole';

  @override
  String get balanceNoChangePastYear => 'Viimase aastaga muutust pole';

  @override
  String balanceNoChangeSince(String date) {
    return 'Alates $date muutust pole';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Muutust pole, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Kui sul on bitcoini, näed siin oma saldot ajas';

  @override
  String get balanceChartEmptyDollars =>
      'Kui sul on dollareid, näed siin oma saldot ajas';

  @override
  String get chartPeriodPastDay => 'Viimane päev';

  @override
  String get chartPeriodPastWeek => 'Viimane nädal';

  @override
  String get chartPeriodPastMonth => 'Viimane kuu';

  @override
  String get chartPeriodPast3Months => 'Viimased 3 kuud';

  @override
  String get chartPeriodPastYear => 'Viimane aasta';

  @override
  String get chartPeriodAllTime => 'Kogu aeg';

  @override
  String get chartNoChange => 'Muutust pole';

  @override
  String get pnlChartNoHistory =>
      'Sinu kasum ilmub pärast esimest positsiooni.';

  @override
  String get balanceChartNoHistory =>
      'Sinu saldo ajalugu algab esimesest tehingust.';

  @override
  String get pnlChartEmpty => 'Kui kaupled või ennustad, näed siin oma kasumit';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positsiooni',
      one: '1 positsioon',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Investeerimiseks saadaval';

  @override
  String get portfolioNoOpenPositions => 'Avatud positsioone pole';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares osakut · kesk. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'sisenemine $price';
  }

  @override
  String get activityOnItsWay => 'Teel';

  @override
  String get investingTradfi => 'Traditsiooniline';

  @override
  String get purchaseShort => 'Osta';

  @override
  String get categoryGroupDiscover => 'Avasta';

  @override
  String get categoryGroupMarkets => 'Turud';

  @override
  String get categoryGroupTopics => 'Teemad';

  @override
  String get categoryGroupTrendingNow => 'Praegu populaarne';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turgu',
      one: '1 turg',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Kõige aktiivsemad';

  @override
  String get categoryStatToday => 'täna';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount maht täna';
  }

  @override
  String categoryAllOf(String group) {
    return 'Kõik: $group';
  }

  @override
  String get searchHomeMovingNow => 'Praegu liikumises';

  @override
  String get searchHomeTrendingPredictions => 'Populaarsed ennustused';

  @override
  String get barPickMarketGroup => 'Vali turugrupp';

  @override
  String get barPickMarketGroupSub => 'või palu Salil see leida';

  @override
  String get barShareWithFriends => 'Saada sõbrale';

  @override
  String get barShareMarketSub => 'Saada turg või ennustus';

  @override
  String get barSharePositionSub => 'Saada turg või oma positsioon';

  @override
  String get shareTheMarket => 'Saada turg';

  @override
  String get shareTheMarketSub => 'Saaja saab lingi, et seda vaadata';

  @override
  String get shareThisPosition => 'Saada see positsioon';

  @override
  String get shareThisPositionSub => 'Turg ja kuidas sul läheb';

  @override
  String get sendThisPrediction => 'Saada see ennustus';

  @override
  String get sendThisInvestment => 'Saada see investeering';

  @override
  String get sendThisPickSub => 'Saaja saab sinu valiku tegemiseks valmis';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Investeeritud';

  @override
  String get portfolioAvailableLabel => 'Saadaval';

  @override
  String get balanceNoHistoryTitle => 'Saldo ajalugu veel pole';

  @override
  String get balanceNoHistorySub => 'See algab sinu esimesest tehingust.';

  @override
  String balanceGoalLevel(int level) {
    return 'Tase $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Uinak';

  @override
  String get balanceLevelName1 => 'Kute Münt';

  @override
  String get balanceLevelName2 => 'Kute Virn';

  @override
  String get balanceLevelName3 => 'Kute Poodium';

  @override
  String get balanceLevelName4 => 'Kute Portfell';

  @override
  String get balanceLevelName5 => 'Kute Seif';

  @override
  String get balanceLevelName6 => 'Kute Torn';

  @override
  String get balanceLevelName7 => 'Kute Kangid';

  @override
  String get balanceLevelName8 => 'Kute Hunnik';

  @override
  String get balanceLevelName9 => 'Kute Kroon';

  @override
  String get balanceLevelName10 => 'Kute Legend';

  @override
  String get balanceLevelName11 => 'Kute graafikutest väljas';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% eesmärgist $goal';
  }

  @override
  String get balanceGoalsHeading => 'Eesmärgid';

  @override
  String get balanceGoalsTab => 'Eesmärgid';

  @override
  String get balanceLadderTitle => 'Tasemed';

  @override
  String balanceLadderFrom(String amount) {
    return 'Alates $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Alla $amount';
  }

  @override
  String get balanceGoalNext => 'Järgmine eesmärk';

  @override
  String balanceGoalToGo(String amount) {
    return 'Veel $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Järgmine: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Vii $amount dollaritesse';
  }

  @override
  String get balanceGoalMovePlain => 'Vii dollaritesse';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Sa ületasid $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin ja dollarid kokku. Sal teeb näo, nagu poleks midagi.';

  @override
  String get pnlNoHistoryTitle => 'Kasumit veel pole';

  @override
  String get pnlByVenue => 'Platvormide kaupa';

  @override
  String get portfolioPnlAllVenues => 'Kõik';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positsiooni pole graafikul (ajalugu puudub)',
      one: '1 positsioon pole graafikul (ajalugu puudub)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Üles $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Alla $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Oled $amount plussis';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Oled $amount miinuses';
  }

  @override
  String get portfolioPnlFromClosed => 'Suletud positsioonidest';

  @override
  String get portfolioPnlOnOpen => 'Avatud positsioonidel';

  @override
  String get portfolioPnlByProduct => 'Toote järgi';

  @override
  String get portfolioClosedPositions => 'Suletud positsioonid';

  @override
  String get portfolioBrowseInvesting => 'Sirvi investeerimist';

  @override
  String get dollarsStartInvesting => 'Alusta investeerimist';

  @override
  String get activityFilterTrades => 'Tehingud';

  @override
  String get activityFilterPayouts => 'Väljamaksed';

  @override
  String get activityFilterTransfers => 'Ülekanded';

  @override
  String activityRowClosedLong(String coin) {
    return 'Suletud · $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Suletud · $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realiseeritud kokku';

  @override
  String get pnlStatUnrealisedAllTime => 'Realiseerimata kokku';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investeeritud: $venue';
  }

  @override
  String get pnlStatWinRate => 'Võiduprotsent';

  @override
  String get portfolioAllTime => 'Kogu aeg';

  @override
  String get barWhatIsThis => 'Mis see on?';

  @override
  String get barReceiveExplainSub => 'Sal selgitab, kuidas vastuvõtmine käib';

  @override
  String get barReceiveQuestion =>
      'Selgita seda vastuvõtmise ekraani: QR-kood, Lightning-aadress, Ühendatud vs Ainult Bitcoin vs Ainult Lightning, ja mida tähendab „Võtab vastu ka“';

  @override
  String get barScannerLabel => 'Mida saan skannida?';

  @override
  String get barScannerQuestion =>
      'Mida saan Kute skanneriga skannida: aadresse, arveid, QR-koode, ja mis juhtub pärast skannimist?';

  @override
  String get barBackupLabel => 'Miks varundada?';

  @override
  String get barBackupQuestion =>
      'Miks peaksin oma rahakoti varundama, mis on taastefraas ja kuidas seda turvaliselt hoida?';

  @override
  String get barReceiptLabel => 'Mis siin juhtus?';

  @override
  String get barReceiptQuestion =>
      'Selgita seda tehingukviitungit: mis liikus, tasud, olek ja mida iga rida tähendab';

  @override
  String get barAskSalSub => 'Küsi Salilt selle ekraani kohta';

  @override
  String get barMoveMoney => 'Liiguta raha';

  @override
  String get barMoveMoneySub => 'küsi Salilt, kuhu see peaks minema';

  @override
  String get barAskWhatNext => 'Küsi Salilt, mis edasi saab';

  @override
  String get barAskAboutKute => 'Küsi Salilt Kute kohta';

  @override
  String get searchHomeRecent => 'Hiljutised';

  @override
  String get searchHomeClear => 'Tühjenda';

  @override
  String get searchScopeTitle => 'Otsingu ulatus';

  @override
  String get searchShowMore => 'Näita rohkem';

  @override
  String get shareSendToAnyone => 'Saada ükskõik kellele';

  @override
  String get shareSendToAnyoneSubtitle =>
      'Link, mille saaja võtab Kute\'iga kätte';

  @override
  String get shareWhoIsItFor => 'Kellele see on?';

  @override
  String get shareFirstNameHint => 'Eesnimi (valikuline)';

  @override
  String get shareCreateLink => 'Loo link';

  @override
  String get shareCreatingLink => 'Lingi loomine';

  @override
  String get shareCreateFailed => 'Linki ei õnnestunud luua. Proovi uuesti.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount Bitcoinis';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, saatsin sulle Kute\'iga $amount. Võta see siit kätte: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Saatsin sulle Kute\'iga $amount. Võta see siit kätte: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, saatsin sulle Kute\'is ennustuse: $title: $outcome, $amount. Võta see kätte: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Saatsin sulle Kute\'is ennustuse: $title: $outcome, $amount. Võta see kätte: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, saatsin sulle Kute\'is investeeringu: $title: $outcome, $amount. Võta see kätte: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Saatsin sulle Kute\'is investeeringu: $title: $outcome, $amount. Võta see kätte: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link saadetud · ootab, et $name selle kätte võtaks';
  }

  @override
  String get shareLinkSentWaitingUnnamed =>
      'Link saadetud · ootab kättesaamist';

  @override
  String get shareLinkClaimedReady => 'Kätte võetud · valmis saatmiseks';

  @override
  String get shareLinkPaid => 'Saadetud';

  @override
  String get shareLinkCancelled => 'Tühistatud';

  @override
  String get shareLinkExpired => 'Aegunud';

  @override
  String get shareLinkCancel => 'Tühista link';

  @override
  String get shareLinkCancelFailed =>
      'Linki ei õnnestunud tühistada. Proovi uuesti.';

  @override
  String get shareLinkShareAgain => 'Jaga uuesti';

  @override
  String get sharePendingLinksTitle => 'Sinu saadetud lingid';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name võttis sinu $amount kätte';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Sinu $amount on kätte võetud';
  }

  @override
  String get shareClaimedPromptBody =>
      'Saada see nüüd, et lõpetada. See lahkub su rahakotist alles siis, kui kinnitad.';

  @override
  String get shareSendNow => 'Saada kohe';

  @override
  String get shareLater => 'Hiljem';

  @override
  String get storageWarningBackupTitle => 'Kirjuta oma 12 sõna üles';

  @override
  String get storageWarningBackupBody =>
      'See rahakott asub selles brauseris. Brauser võib saidi andmed kustutada, kui sa seda 7 päeva ei ava. Sinu 12 sõna on ainus viis seda tagasi saada.';

  @override
  String get storageWarningHomeScreenTitle => 'Lisa Kute avakuvale';

  @override
  String get storageWarningHomeScreenBody =>
      'Avakuval hoiab Kute oma andmeid ka siis, kui sa seda mõnda aega ei ava. Ava Jaga-menüü ja vali Lisa avakuvale. Seal alustab Kute tühjalt: puuduta Logi sisse ja sisesta oma 12 sõna.';

  @override
  String get storageWarningDockTitle => 'Lisa Kute Docki';

  @override
  String get storageWarningDockBody =>
      'Vali Safaris Fail ja seejärel Lisa Docki. Siis avaneb Kute Dockist eraldi rakendusena, Safarist lahus. See alustab tühjalt: vali Logi sisse ja sisesta oma 12 sõna.';

  @override
  String get shareSendFailed =>
      'Saatmine ebaõnnestus. Kute küsib uuesti, kui see järgmine kord avatakse.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender saatis sulle $amount';
  }

  @override
  String get claimSomeone => 'Keegi';

  @override
  String claimMarketLine(String market) {
    return 'ennustuseks turul $market';
  }

  @override
  String get claimButton => 'Võta kätte';

  @override
  String get claimClaiming => 'Kättesaamine';

  @override
  String get claimOnItsWay => 'Teel';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'See jõuab kohale, kui $sender Kute avab.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender saatis sulle ennustuse';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender saatis sulle investeeringu';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Ootame, et $sender selle saadaks';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount on sinu Dollarites';
  }

  @override
  String get claimPlacePrediction => 'Tee ennustus';

  @override
  String get claimPlaceInvestment => 'Tee investeering';

  @override
  String get claimOpenMarket => 'Ava turg';

  @override
  String get claimAlreadyClaimed => 'See link on juba kätte võetud.';

  @override
  String get claimExpired => 'See link on aegunud.';

  @override
  String get claimUnavailable => 'See link pole saadaval.';

  @override
  String get claimFailed => 'Kättesaamine ebaõnnestus. Proovi uuesti.';

  @override
  String get claimNeedsWallet =>
      'Sinu rahakott on alles valmimas. Proovi hetke pärast uuesti.';

  @override
  String get shareMarketShareLink => 'Saada link';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Vaata seda Kute\'is: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% tõenäosus';
  }

  @override
  String get sendRecipientSearchHint => 'Nimi, telefon või krüptoaadress';

  @override
  String get sendRecipientSearchHintNoPhone => 'Nimi või krüptoaadress';

  @override
  String get sendMoveToYourDollars => 'Teisalda oma Dollaritesse';

  @override
  String get sendMoveToYourBitcoin => 'Teisalda oma Bitcoini';

  @override
  String sendWhatTitle(String name) {
    return 'Saaja: $name';
  }

  @override
  String get sendWhatSubtitle => 'Mida sa saadad?';

  @override
  String get sendWhatGift => 'Ennustus või investeering';

  @override
  String get sendDollarsTitle => 'Saada dollareid';

  @override
  String sendCoinTitle(String coin) {
    return 'Saada $coin';
  }

  @override
  String get sendContacts => 'Kontaktid';

  @override
  String get sendToAFriend => 'Saada sõbrale';

  @override
  String get sendToAFriendSub =>
      'Saaja võtab selle Kute\'iga kätte, rahakotti pole vaja';

  @override
  String get sendDollarsToAFriend => 'Saada dollareid sõbrale';

  @override
  String get sendSomeoneElse => 'Keegi teine';

  @override
  String get sendAllowContactsInSettings => 'Luba kontaktid seadetes';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute saab näidata ainult kontakte, mida lubad';

  @override
  String get sendNoContactsMatch => 'Sobivaid kontakte pole';

  @override
  String get sendContactsSearchHint => 'Otsi kontakte';

  @override
  String get sendContactsSeeYours => 'Vaata oma kontakte';

  @override
  String get sendContactsSeeYoursSub => 'Saada sõpradele oma telefoniraamatust';

  @override
  String sendLinkToPhone(String phone) {
    return 'Saada link numbrile $phone';
  }

  @override
  String get sendBadgeKute => 'Kute\'is';

  @override
  String get sendBadgeLightning => 'Lightning-aadress';

  @override
  String get usdReceiveFromYourBitcoin => 'Sinu Bitcoinist';

  @override
  String get receiveFromYourDollars => 'Sinu Dollaritest';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount Dollarites';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin ja Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Pole $network-aadress';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Saada ennustus või investeering';

  @override
  String get sendPickMarketSub => 'Otsi turg ja vali siis pool';

  @override
  String get sendPickMarketSearchHint => 'Otsi ennustusi ja investeeringuid';

  @override
  String get sendPickMarketNoResults => 'Midagi ei leitud';

  @override
  String get sendPickSideSub => 'Vali pool, mille saaja saab';

  @override
  String get shareSendAgainWhatsApp => 'Saada uuesti WhatsAppiga';

  @override
  String get shareSendAgainSms => 'Saada uuesti SMS-iga';

  @override
  String get sendToLabel => 'Saaja';

  @override
  String get predictionsChance => 'tõenäosus';

  @override
  String get actionSoon => 'Varsti';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Osta dollareid';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'See paroolihaldur ei saa sinu Kute rahakotti hoida';

  @override
  String get passkeyPrfUnsupportedBody =>
      'See ei toeta võtit, mida Kute vajab, seega midagi ei loodud.';

  @override
  String get passkeyPrfUseApplePasswords => 'Kasuta rakendust Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Kasuta rakendust Google Password Manager';

  @override
  String get passkeyPrfPickApplePasswords => 'Vali küsimisel Passwords';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Vali küsimisel Google Password Manager';

  @override
  String get passkeyPrfUsePhraseInstead => 'Kasuta hoopis taastefraasi';

  @override
  String get passkeyPrfTryAgain => 'Proovi uuesti';

  @override
  String get passkeyPrfSignInTitle =>
      'See paroolihaldur ei tagastanud sinu Kute võtit';

  @override
  String get passkeyPrfSignInBody =>
      'Midagi ei muudetud. Proovi uuesti ja vali paroolihaldur, kus on sinu Kute pääsuvõti.';

  @override
  String get passkeyPrfRestoreBody =>
      'See ei toeta võtit, mida Kute vajab sinu rahakoti avamiseks. Taasta hoopis oma taastefraasiga.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Taasta oma taastefraasiga';

  @override
  String get passkeyChoiceWorksWithApple =>
      'Töötab rakendusega Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Töötab rakendusega Google Password Manager';

  @override
  String get sendRecipientSendingTo => 'Saaja';

  @override
  String get sendRecipientChange => 'Muuda';

  @override
  String get sendOtherContacts => 'Teised kontaktid';

  @override
  String get chartSheetTitle => 'Graafik';

  @override
  String get chartIndEmaNote => 'Lühiajaline trend, pöördub kiiresti';

  @override
  String get chartIndBb => 'Bollingeri vööndid';

  @override
  String get chartIndBbNote => 'Kui palju hind tavaliselt kõigub';

  @override
  String get chartIndRsiNote => 'Kas ost või müük on üle pingutatud';

  @override
  String get chartIndMacdNote => 'Moment pöördub üles või alla';

  @override
  String get chartIndVwapNote => 'Keskmine makstud hind, kaalutud mahuga';

  @override
  String get chartIndVolumeNote => 'Kui palju igas perioodis kaubeldi';

  @override
  String get chartReset => 'Lähtesta';

  @override
  String chartPaneLimit(String name) {
    return '$name on välja lülitatud: graafiku alla mahub kaks';
  }

  @override
  String get chartToolCursor => 'Kursor';

  @override
  String get chartToolHorizontalLine => 'Horisontaalne joon';

  @override
  String get chartToolPriceLine => 'Hinnajoon';

  @override
  String get chartPriceLines => 'Hinnajooned';

  @override
  String get chartPriceLineNew => 'Uus joon';

  @override
  String get chartPriceLineNewNote =>
      'Kontrollitakse ainult siis, kui Kute on avatud';

  @override
  String get chartPriceLineAbove => 'Hinnast kõrgemal';

  @override
  String get chartPriceLineBelow => 'Hinnast madalamal';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Saavutatud $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin jõudis hinnani $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Sul on $count hinnajoont. Eemalda üks, et lisada uus.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'See on praegune hind. Vali tase sellest kõrgemal või madalamal.';

  @override
  String get chartPriceLineTooFar =>
      'See on hinnast liiga kaugel. Vali lähem tase.';

  @override
  String get chartPriceLineRemoveTitle => 'Kas eemaldada see hinnajoon?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin hinnal $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Eemalda';

  @override
  String get chartMoreTools => 'Veel';

  @override
  String get chartColor => 'Värv';

  @override
  String get chartBlueColor => 'Sinine';

  @override
  String get chartLineSolid => 'Pidev joon';

  @override
  String get chartLineDashed => 'Katkendjoon';

  @override
  String get chartExtendLine => 'Pikenda paremale';

  @override
  String get chartLock => 'Lukusta';

  @override
  String get chartUnlock => 'Ava lukk';

  @override
  String get chartDuplicate => 'Dubleeri';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Puuduta esimest punkti: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Nüüd puuduta teist punkti.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool jääb sisse. Lõpetamiseks puuduta seda.';
  }

  @override
  String get chartHintLocked => 'Lukustatud. Liigutamiseks ava lukk.';

  @override
  String get chartHintPickToolKeep =>
      'Vali tööriist. Topeltpuudutus jätab selle sisse.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Kaubeldakse platvormil $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, millega kaubeldakse platvormil $venue Hyperliquidi kaudu.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, millega kaubeldakse Hyperliquidis.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'perpetual-leping krüptotokenile';

  @override
  String get hlAboutKindStockPerp => 'aktsiaga seotud perpetual-leping';

  @override
  String get hlAboutKindCommodityPerp => 'toormega seotud perpetual-leping';

  @override
  String get hlAboutKindIndexPerp => 'indeksiga seotud perpetual-leping';

  @override
  String get hlAboutKindFxPerp => 'valuutapaari perpetual-leping';

  @override
  String get hlAboutKindPreIpoPerp =>
      'perpetual-leping eraettevõttele enne selle IPO-d';

  @override
  String get hlAboutKindRatesPerp => 'intressimääraga seotud perpetual-leping';

  @override
  String get hlAboutKindPerp => 'perpetual-leping';

  @override
  String get hlAboutKindSpot => 'spot-token';

  @override
  String get hlAboutKindStockSpot => 'aktsiat jälgiv spot-token';

  @override
  String get hlAboutKindCommoditySpot => 'toorainet jälgiv spot-token';

  @override
  String get hlAboutKindIndexSpot => 'indeksit jälgiv spot-token';

  @override
  String get receiptAskWhatHappened => 'Mis siin juhtus?';

  @override
  String receiptCardOnSide(String side) {
    return 'Minu valik: $side';
  }

  @override
  String get receiptCardEntryChance => 'Tõenäosus sisenemisel';

  @override
  String get receiptCardCashedOut => 'Välja võetud';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Müüdud hinnaga $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Seekord mitte';

  @override
  String get receiptCardPaidOut => 'Välja makstud';

  @override
  String get receiptCardMoved => 'Teisaldatud';

  @override
  String get receiptEdgeNoBank =>
      'Selle makse käigus ei saanud ükski pank viga.';

  @override
  String get receiptEdgeSentNext => 'Saadetud. Järgmine.';

  @override
  String get receiptEdgeLanded => 'Kohal. Ühtegi vormi ei täidetud.';

  @override
  String get receiptEdgeIncoming => 'Teel. Kannatlikkus on funktsioon.';

  @override
  String get receiptEdgeMoved => 'Sama raha. Parem koht.';

  @override
  String get receiptEdgeStacked => 'Kogusin veidi juurde.';

  @override
  String get receiptEdgeTookSome => 'Võtsin veidi lauast ära.';

  @override
  String get receiptEdgeLockedIn => 'Otsustatud. Nüüd ootame.';

  @override
  String get receiptEdgeOnRecord => 'Minu ennustus. Ametlikult.';

  @override
  String get receiptEdgeTookWin => 'Võtsin kasumi ja lahkusin.';

  @override
  String get receiptEdgeCutIt => 'Lõikasin ära. Edasi.';

  @override
  String get receiptEdgeInAndOut => 'Sisse ja välja.';

  @override
  String get receiptEdgeWrongToday => 'Täna mööda. Homme jälle.';

  @override
  String get receiptEdgeLesson => 'Õppetund täies mahus makstud.';

  @override
  String get receiptEdgeCollected => 'Ennustasin. Korjasin.';

  @override
  String get receiptEdgeOpened => 'Sees. Nüüd on turu kord.';

  @override
  String get receiptResult => 'Tulemus';

  @override
  String get categoryFilterPrompt => 'Filtreeri';

  @override
  String activityPaidFrom(String source) {
    return 'Makstud kontolt $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Makstud kontodelt $first ja $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Järgmine · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset üles või alla · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset üles või alla · $minutes min';
  }

  @override
  String get sendFrequent => 'Sagedased';

  @override
  String get sendAllContacts => 'Kõik kontaktid';

  @override
  String get shareCardReadyTitle => 'Sinu kaart on valmis';

  @override
  String shareCardToday(String change) {
    return '$change täna';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, sulle';
  }

  @override
  String get shareCardForYou => 'Sulle';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, valik sulle';
  }

  @override
  String get shareCardPickForYou => 'Valik sulle';

  @override
  String get shareCardInvestmentForYou => 'Investeering sulle';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, investeering sulle';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome võidab';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'bitcoinis · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Lunasta see Kutes';

  @override
  String get shareEdgeStockEarly => 'Mõned meist ostavad enne pealkirju.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Tõus $change. Pole tänu väärt.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Ma ju ütlesin.';
  }

  @override
  String get shareEdgeStockDiscount => 'Allahindlus, mitte katastroof.';

  @override
  String get shareEdgeStockPanic => 'Ostan, kuni sina paanitsed.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance ütleb, et olen ees, mitte valesti.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance rahvast eksib.';
  }

  @override
  String get shareEdgePredictionDare => 'Vali teine pool. Julged?';

  @override
  String get shareEdgePredictionPolitics =>
      'Küsitlused on arvamused. See siin on raha.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome või mitte midagi.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Kuluta targalt. Või ära.';

  @override
  String get shareEdgeMoneyFlex => 'Pea seda flexiks.';

  @override
  String get shareEdgeMoneyBitcoin => 'Tasuta bitcoin. Haruldane vaatepilt.';

  @override
  String get shareEdgeBragPattern => 'Mitte õnn. Mustrite tundmine.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount sel ajal, kui sa kerisid.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Sügavas miinuses, kauplen edasi.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Iseloomu kasvatamine, $amount korraga.';
  }

  @override
  String get shareEdgePatience => 'Kannatlikkus on ka positsioon.';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcome: tõenäosus';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount: $outcome';
  }

  @override
  String get bragMyPosition => 'Minu positsioon';

  @override
  String get shareCardOutcomeYes => 'Jah';

  @override
  String get shareCardOutcomeNo => 'Ei';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name on $price, täna tõusnud $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name on $price, täna langenud $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name on $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: kaudne hind $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price barreli eest';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price untsi eest';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return '$outcome: turgude hinnangul $chance tõenäosus';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Turgude hinnangul $chance tõenäosus';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favoriit: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favoriit: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: võidu tõenäosus $chance';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance tõenäosus, et see juhtub';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: tõenäosus $chance';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance tõenäosus, et see juhtub';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: tõenäosus $chance';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance ütleb jah';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance ütleb ei';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: tõenäosus $chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, sõber saatis sulle';
  }

  @override
  String get claimCardFromFriend => 'Sõber saatis sulle';

  @override
  String claimCardPickNamed(String name) {
    return '$name, sõber saatis sulle oma valiku';
  }

  @override
  String get claimCardPick => 'Sõber saatis sulle oma valiku';

  @override
  String get claimCardTapClaim => 'See on sinu. Puuduta „Võta kätte“.';

  @override
  String get bragWonCaps => 'Ütlesin ju';

  @override
  String bragWonFrom(String entry) {
    return 'Võit hinnalt $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Makstud $paid · Välja makstud $payout';
  }

  @override
  String get bragWonAction => 'Uhkelda selle võiduga';

  @override
  String get bragEdgeWonReceipts => 'Lahendatud. Tõendid lisatud.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Sisse $entry juures. Vananes hästi.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount õige ennustuse eest.';
  }

  @override
  String get challengeToggle => 'Kutsu võistlema';

  @override
  String get challengeToggleSub => 'Kutsu teda valima teist poolt';

  @override
  String get challengeCaps => 'Kutsun sind välja';

  @override
  String challengeCapsNamed(String name) {
    return '$name, kutsun sind välja';
  }

  @override
  String get challengeCapsRecipient => 'Sõber kutsub sind välja';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, väljakutse';
  }

  @override
  String get challengeMySide => 'Minu pool';

  @override
  String get challengeFriendSide => 'Sõbra pool';

  @override
  String get challengeYourSide => 'Sinu pool?';

  @override
  String challengeStake(String amount) {
    return '$amount mängimiseks, minu kulul';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Olen $side poolt. Arvad, et eksin? Vali teine pool.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Ütlen $side. Julged vastu hakata?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Tõesta, et eksin.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Valisin $side. Sinu käik.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Ilma tingimusteta. Kontrollisin.';

  @override
  String get shareEdgeMoneyMakeItText => 'Raha, aga sõnumina.';

  @override
  String get shareEdgeMoneyLowBar => 'Kiirem kui pank. Latt on madal.';

  @override
  String get shareEdgeMoneyNoForms => 'Ei vorme. Ei tühja juttu.';

  @override
  String get shareEdgeMoneyActNatural => 'Üllatus. Käitu loomulikult.';

  @override
  String get shareEdgeMoneyInAdvance => 'Pole tänu väärt. Juba ette.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, ilma küsimusteta.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Kingitus. Mitte laen. Vist.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Ära kõike korraga kuluta.';

  @override
  String get shareEdgeMoneyGetUsed => 'Ära sellega harju.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Armastusega. Ja natuke egoga.';

  @override
  String get shareEdgeMoneyNoBank => 'Pangalt ei küsitud.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitcoin. Käsitse kannatlikult.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Kogu vastutustundlikult.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Ilma loenguta.';

  @override
  String get shareEdgeMoneyTinySats => 'Väikesed satsid. Suur vastutus.';

  @override
  String get shareEdgeMoneySameDollars => 'Digidollarid. Samad dollarid.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Sularaha, miinus ümbrik.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollarid. Ilma lennujaama kursita.';

  @override
  String get shareEdgePickScreenshot => 'Minu valik. Tee kuvatõmmis.';

  @override
  String get shareEdgePickSaidFirst => 'Arhiivi: mina ütlesin esimesena.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Lõplik vastus.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Mitte nõuanne. Vaid kindel arvamus.';

  @override
  String get shareEdgePickDidReading => 'Tegin kodutöö ära. Enamasti.';

  @override
  String get shareEdgePickToldYouSo => 'Hoian alles. Ma ju ütlesin.';

  @override
  String get shareEdgePickConviction => 'Veendumus sobib mulle.';

  @override
  String get shareEdgePickNotFree => 'Arvamused on tasuta. See mitte.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount ütleb: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Vähe draamat. Palju veendumust.';

  @override
  String get shareEdgePickInsufferable => 'Kui see läheb täppi, olen talumatu.';

  @override
  String get shareEdgePickRevolutionary => 'Valisin favoriidi. Pöördeline.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance on nõus. Tark rahvas.';
  }

  @override
  String get shareEdgePickSafePick => 'Turvaline valik. Ikkagi valik.';

  @override
  String get shareEdgePickWithOdds => 'Läksin tõenäosusega kaasa. Šokeeriv.';

  @override
  String get shareEdgePickOnPurpose => 'Autsaider. Meelega.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Vaid $chance näeb seda. Mulle sobib.';
  }

  @override
  String get shareEdgePickLongShot => 'Pikk lask. Lühike selgitus.';

  @override
  String get shareEdgePickContrarian => 'Vastuvoolu, mitte segaduses.';

  @override
  String get shareEdgeTopicDebates => 'Debatid on müra. Tõenäosused mitte.';

  @override
  String get shareEdgeTopicCoach => 'Täna on kõik treenerid.';

  @override
  String get shareEdgeTopicVolatility => 'Volatiilsus kaasas. Lisatasuta.';

  @override
  String get shareEdgeTopicMinutes => 'Loe protokollid läbi. Kõik.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Vali pool. Või lihtsalt vaata.';

  @override
  String get shareEdgeMarketHasOdds => 'Arvamus on tasuta. Sel on numbrid.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Kõik on eksperdid, kuni see laheneb.';

  @override
  String get shareEdgeMarketGroupChat => 'Grupivestlus, tutvu tõenäosustega.';

  @override
  String get shareEdgeMarketHotTakes => 'Kuumad arvamused? Numbrid lisatud.';

  @override
  String get shareEdgeMarketJustMarket => 'Mitte nõuanne. Lihtsalt turg.';

  @override
  String get shareEdgeMarketOddsMove => 'Tõenäosused liiguvad. Küsimus mitte.';

  @override
  String get shareEdgeMarketYourCall => 'Sinu otsus. Survet pole.';

  @override
  String get shareEdgeMarketDiscuss => 'Arutage. Rahulikult.';

  @override
  String get shareEdgeMarketWhereLand => 'Kus sina seisad?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance ütleb: $side. Arutage.';
  }

  @override
  String get shareEdgeMarketHarder => 'Jah või ei. Raskem, kui kõlab.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Üks küsimus. Kaks vastust.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance pole garantii.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Lihtne küsimus. Keerulised tunded.';

  @override
  String get shareEdgeMarketLikely => 'Tõenäoline pole kindel.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader juhib. Lõpp on lahtine.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance pole kroonimine.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Graafik: $leader. Ajalugu: oota veidi.';
  }

  @override
  String get shareEdgeMarketAskTomorrow => 'Täna liider. Küsi homme uuesti.';

  @override
  String get shareEdgeMarketCrowdedField => 'Palju kandidaate. Üks vastus.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Püsi lainel.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Eesotsas pole veel võit.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favoriit, mitte kindel asi.';

  @override
  String get shareEdgeMarketUpsets => 'Autsaiderid võidavad. Favoriidid ka.';

  @override
  String get shareEdgeMarketGameDecides => 'Mäng otsustab. Mitte kommentaarid.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Tõenäosused ei mängi matši.';

  @override
  String get shareEdgeMarketScoreboard => 'Jutt nüüd. Tablo hiljem.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Tule peale.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Minu valik: $side. Sind on hoiatatud.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Jutt on odav. Vali pool.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Kardad? Arusaadav.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Kui sa just paremini ei tea.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Valisin $side. Sinu kord eksida.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, ja ma ei kahetse.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return '$side mulle. Teine pool on sinu.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Veena mind vastupidises.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Näeme, kui see laheneb.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Valisin $side. Too tõendid.';
  }

  @override
  String get shareEdgeStockJustChart => 'Mitte nõuanne. Lihtsalt graafik.';

  @override
  String get shareEdgeStockFeelings => 'Graafikut ei huvita tunded.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Võib-olla oled kuulnud.';
  }

  @override
  String get shareEdgeStockActNormal => 'Roheline päev. Käitu normaalselt.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Rahu. See on ainult $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Ma ei ütle, et teadsin. Aga teadsin.';

  @override
  String get shareEdgeStockTomorrow => 'Täna tõusus. Homne pole minu mure.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name. Roheline sobib.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Graafik üles. Ego paigal.';

  @override
  String get shareEdgeStockDontClap => 'Ära plaksuta. Lihtsalt vaata.';

  @override
  String get shareEdgeStockDoubleDigits => 'Kahekohaline. Las olla.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Tõus $change. Kuidas shortijatel läheb?';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Punane päev. Rahulik nagu alati.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Langus $change. Suumi välja.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Langusi tuleb. Paanika on vabatahtlik.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Langus $change. Tegelase areng.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Langus, mitte süžeepööre.';

  @override
  String get shareEdgeStockStillHere => 'Täna langus. Ikka siin.';

  @override
  String get shareEdgeStockAsIntended =>
      'Volatiilsus: töötab nagu ette nähtud.';

  @override
  String get shareEdgeStockBadDay => 'Igal graafikul on halb päev.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Langus $change. Hinga sügavalt.';
  }

  @override
  String get shareEdgeStockRiveting => 'Midagi ei juhtunud. Põnev.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Tasane päev. Igav on alahinnatud.';

  @override
  String get shareEdgeStockSideways => 'Külgliikumine on ka suund.';

  @override
  String get shareEdgeStockSuspicious => 'Täna draamat pole. Kahtlane.';

  @override
  String get shareEdgeStockNap => 'Graafik tegi uinaku.';

  @override
  String get shareEdgeStockPaintDry => 'Vaatan värvi kuivamist. Töö pärast.';

  @override
  String get shareEdgeStockUnchanged => 'Muutumatu. Häirimatu.';

  @override
  String get shareEdgeStockShortUnbothered => 'Shortis ja rahulik.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Kõik ei tõuse.';

  @override
  String get shareEdgeStockGravity => 'Gravitatsioon on ka strateegia.';

  @override
  String get shareEdgeStockShortHype => 'Shordin hüpet. Viisakalt.';

  @override
  String get shareEdgeStockShortContrarian => 'Vastuvoolu, graafikuga.';

  @override
  String get shareEdgeStockFlipSide => 'Keegi peab teise poole võtma.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Langus $change. Nagu plaanitud.';
  }

  @override
  String get shareEdgeStockICanWait => 'Täna tõus. Ma võin oodata.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Vaikselt rohelises.';

  @override
  String get shareEdgeBragGreenSuits => 'Roheline sobib mulle.';

  @override
  String get shareEdgeBragCopyMe => 'Seletaksin, aga sa teeksid järele.';

  @override
  String get shareEdgeBragHumbleWorking => 'Tagasihoidlik? Töös.';

  @override
  String get shareEdgeBragNotVibes => 'Tulemused, mitte vaibid.';

  @override
  String get shareEdgeBragMildlyPleased => 'Ei üllatunud. Kergelt rahul.';

  @override
  String get shareEdgeBragNotAPromise => 'Varasem tulemus. Mitte lubadus.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Kuvatõmmis, enne kui see muutub.';

  @override
  String get shareEdgeBragMainCharacter => 'Peategelase energia.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Nüüd olen talumatu.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'See olen mina rahulikuna.';

  @override
  String get shareEdgeBragAllegedly => 'Suur number. Väike ego. Väidetavalt.';

  @override
  String get shareEdgeBragStillAWin => 'Väike võit. Ikkagi võit.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Roomat ei ehitatud päevaga.';
  }

  @override
  String get shareEdgeBragModest => 'Tagasihoidlik. Nagu mina.';

  @override
  String get shareEdgeBragHumbled => 'Ajutiselt alandlik.';

  @override
  String get shareEdgeBragRedPhase => 'Punane on vaid etapp.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Miinus $amount. Õppetunnid kaasas.';
  }

  @override
  String get shareEdgeBragNotOut => 'Maas, aga mitte väljas.';

  @override
  String get shareEdgeBragGrowth => 'Postitan kahjumid. Areng.';

  @override
  String get shareEdgeBragHumbleEra => 'See on mu tagasihoidlik ajastu.';

  @override
  String get shareEdgeBragOnTheChin => 'Võtsin hoobi vastu. Graatsiliselt.';

  @override
  String get shareEdgeBragNotMyBest => 'Mitte parim. Mitte viimane.';

  @override
  String get shareEdgeBragDignified => 'Punane, aga väärikalt.';

  @override
  String get shareEdgeBragTuition => 'Kahjum on õppemaks.';

  @override
  String get shareEdgeBragNetCalm => 'Neto null. Neto rahu.';

  @override
  String get shareEdgeBragBalanced => 'Tasa. Täiuslikus tasakaalus.';

  @override
  String get shareEdgeBragDidntPanic => 'Ei võitu. Ei kaotust. Ei paanikat.';

  @override
  String get shareEdgeBragUndefeated => 'Nulltulemus on võitmatu.';

  @override
  String get shareEdgeBragWithStyle => 'Külgsuunas, stiilselt.';

  @override
  String get shareEdgeBragSharedAnyway => 'Pole midagi näha. Jagasin ikka.';

  @override
  String get shareEdgeBragSteadyHands => 'Sirge joon. Kindlad käed.';

  @override
  String get shareEdgeBragBlinked => 'Turg pilgutas. Mina mitte.';

  @override
  String get shareEdgeBragEvenTemper => 'Tasakaalus. Nagu mu närvid.';

  @override
  String get shareEdgeBragNoDrama => 'Null draamat. Null muutust.';

  @override
  String get bragEdgeWonToldPolitely => 'Ma ju ütlesin. Viisakalt.';

  @override
  String get bragEdgeWonNormal => 'Mul oli õigus. Käitun normaalselt.';

  @override
  String get bragEdgeWonMyFavour => 'Lahenes minu kasuks.';

  @override
  String get bragEdgeWonPaysSometimes => 'Õige olemine tasub. Mõnikord.';

  @override
  String get bragEdgeWonAgreed => 'Turg nõustus. Lõpuks.';

  @override
  String get bragEdgeWonMySide => 'Minu pool vedas välja.';

  @override
  String get bragEdgeWonThenPayout => 'Kannatlikkus, siis väljamakse.';

  @override
  String get bragEdgeWonNoNotes => 'Märkusi pole.';

  @override
  String get bragEdgeWonFutureSelf => 'Kuvatõmmis tulevasele minale.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Ajast ees. Siis õigus.';

  @override
  String get bragEdgeWonCollecting => 'Korjan vaikselt.';

  @override
  String get bragEdgeWonNotSurprised => 'Mängiksin üllatunut. Aga ma pole.';

  @override
  String get receiptEdgeSentNoHold => 'Saadetud. Ilma ootemuusikata.';

  @override
  String get receiptEdgeSentBeforeBank => 'Tehtud enne panga avamist.';

  @override
  String get receiptEdgeSentDrama => 'Raha liikus. Draama mitte.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekundid, mitte tööpäevad.';

  @override
  String get receiptEdgeSentThankLater => 'Saadetud. Täna mind hiljem.';

  @override
  String get receiptEdgeSentEfficient => 'Helde ja tõhus.';

  @override
  String get receiptEdgeSentOneTap => 'Üks puudutus. Ei vorme.';

  @override
  String get receiptEdgeSentPaidUp => 'Makstud. Edasi.';

  @override
  String get receiptEdgeSentAdult => 'Klaaritud. Nagu täiskasvanu.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, läinud sekunditega.';
  }

  @override
  String get receiptEdgeSentSaga => 'Raha saatmine ei peaks olema saaga.';

  @override
  String get receiptEdgeReceivedCasual =>
      'Sain raha. Teen näo, et pole midagi.';

  @override
  String get receiptEdgeReceivedNoted => 'Saadud. Märgitud. Hinnatud.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount rikkam. Muretu.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Kohal enne tänusõnumit.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Raha sisse. Tuju üles.';

  @override
  String get receiptEdgeReceivedGrace => 'Vastu võetud graatsiliselt.';

  @override
  String get receiptEdgeReceivedAskTwice =>
      'Ei pidanud isegi kaks korda küsima.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Palgapäev, plaaniväline.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Kohal. Ühtegi panka vahel.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Võtan vastu komplimente ja ülekandeid.';

  @override
  String get receiptEdgeIncomingAlmost => 'Peaaegu kohal. Ära passi.';

  @override
  String get receiptEdgeIncomingLoading => 'Laeb. Püsi rahulik.';

  @override
  String get receiptEdgeIncomingRefreshing => 'Teel. Värskendamine ei aita.';

  @override
  String get receiptEdgeIncomingNotChecking => 'See on teel. Ma ei kontrolli.';

  @override
  String get receiptEdgeIncomingPending => 'Ootel. Nagu enamik häid asju.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Teel. Kannatlikkuse režiim sees.';

  @override
  String get receiptEdgeIncomingSnacks => 'Teel. Snäkid pole kaasas.';

  @override
  String get receiptEdgeIncomingMinute => 'Head asjad võtavad hetke.';

  @override
  String get receiptEdgeIncomingMotion => 'Raha liikvel.';

  @override
  String get receiptEdgeIncomingWatched => 'Vaadatud ülekanne ei jõua kunagi.';

  @override
  String get receiptEdgeMovedFurniture => 'Tõstan mööblit ümber.';

  @override
  String get receiptEdgeMovedDidntLose => 'Liigutasin. Kaotsi ei läinud.';

  @override
  String get receiptEdgeMovedPockets => 'Vasak tasku, parem tasku.';

  @override
  String get receiptEdgeMovedRelocated => 'Raha, uues kohas.';

  @override
  String get receiptEdgeMovedNewRoom => 'Sama omanik. Uus tuba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Majapidamine, aga rahale.';

  @override
  String get receiptEdgeMovedShuffle => 'Strateegiline käik.';

  @override
  String get receiptEdgeMovedGrownUp => 'Liigutan raha nagu täiskasvanu.';

  @override
  String get receiptEdgeMovedOrganised => 'Korras. Korraks.';

  @override
  String get receiptEdgeMovedTidying => 'Lihtsalt koristan.';

  @override
  String get receiptEdgeMovedAllocating => 'Jaotan. Väga rahulikult.';

  @override
  String get receiptEdgeBoughtOverthink => 'Ma ei mõelnud üle.';

  @override
  String get receiptEdgeBoughtPile => 'Kuhja juurde.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Vaikne kogumine.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Ei rääkinud kellelegi. Siiani.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Ostan, mitte ei ajasta.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount veendumust.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Kõigepealt osta. Siis oota.';

  @override
  String get receiptEdgeBoughtNoise => 'Ostan. Eiran müra.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Ostetud. Tagasi oma päeva juurde.';

  @override
  String get receiptEdgeBoughtShoes => 'Mõned ostavad kingi.';

  @override
  String get receiptEdgeSoldKeptCool => 'Müüsin veidi. Säilitasin rahu.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Vahetatud. Ei kahetse. Veel.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Müüdud. Hinda enam ei vaata.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviidsus hangitud.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Võtsin raha. Jätsin draama.';

  @override
  String get receiptEdgeSoldSleeping => 'Müüdud. Uni on hea.';

  @override
  String get receiptEdgeSoldCashPosition => 'Sularaha on ka positsioon.';

  @override
  String get receiptEdgeSoldDeliberately => 'Liikusin rahasse. Teadlikult.';

  @override
  String get receiptEdgeSoldPressed => 'Müüginupp: vajutatud. Rahulikult.';

  @override
  String get receiptEdgeSoldLittleCash => 'Natuke sularaha ei tee paha.';

  @override
  String get receiptEdgePredictedCommitted => 'Pühendunud. Enamasti.';

  @override
  String get receiptEdgePredictedHardPart => 'Ootamine on kõige raskem.';

  @override
  String get receiptEdgePredictedSkin => 'Arvamus, nüüd oma rahaga.';

  @override
  String get receiptEdgePredictedNails => 'Tehtud. Küüned terved.';

  @override
  String get receiptEdgePredictedTookSide => 'Valisin poole. Jäin rahulikuks.';

  @override
  String get receiptEdgePredictedJustMySide =>
      'Mitte nõuanne. Lihtsalt minu pool.';

  @override
  String get receiptEdgePredictedResolution => 'Näeme, kui see laheneb.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount: $side. See ongi postitus.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Sisse. Üles. Välja.';

  @override
  String get receiptEdgeUpEgo => 'Kasum võetud. Ego maha jäetud.';

  @override
  String get receiptEdgeUpWhileGreen => 'Lahkusin, kuni oli roheline.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Õigel ajal lahkumine on oskus.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Siin lõpetatud.';
  }

  @override
  String get receiptEdgeUpBooked => 'Kirja pandud.';

  @override
  String get receiptEdgeUpNoEncore => 'Roheline väljumine. Lisalugu pole.';

  @override
  String get receiptEdgeUpGreed => 'Ahnus pole strateegia.';

  @override
  String get receiptEdgeUpDiscipline => 'Lahkusin plussis. Harv distsipliin.';

  @override
  String get receiptEdgeUpWinIsWin => 'Võit on võit.';

  @override
  String get receiptEdgeDownDignity => 'Lõikasin kahjumi. Hoidsin väärikuse.';

  @override
  String get receiptEdgeDownExits => 'Väljumine on ka oskus.';

  @override
  String get receiptEdgeDownQuick => 'Eksisin. Siis kiirelt välja.';

  @override
  String get receiptEdgeDownLessonKept => 'Varakult väljas. Õppetund alles.';

  @override
  String get receiptEdgeDownStubborn => 'Parem väljas kui kangekaelne.';

  @override
  String get receiptEdgeDownTookL => 'Võtsin kaotuse. Kviitung jäi alles.';

  @override
  String get receiptEdgeDownNotMyDay => 'Sulgesin. Polnud minu päev.';

  @override
  String get receiptEdgeDownZeroTears => 'Punane väljumine. Null pisarat.';

  @override
  String get receiptEdgeDownHalfSkill => 'Tunnistamine on pool oskusest.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Õppemaks makstud.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Edasi-tagasi reis. Suveniire pole.';

  @override
  String get receiptEdgeFlatWiser => 'Tagasi alguses. Targemana.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nullsumma. Null stressi.';

  @override
  String get receiptEdgeFlatNoHarm => 'Kahju pole. Viga pole.';

  @override
  String get receiptEdgeFlatShrugged => 'Turg kehitas õlgu. Mina ka.';

  @override
  String get receiptEdgeFlatStory => 'Netotulemus: üks lugu.';

  @override
  String get receiptEdgeLostNextQuestion => 'Järgmine küsimus.';

  @override
  String get receiptEdgeLostRudely => 'Turg ei nõustunud. Ebaviisakalt.';

  @override
  String get receiptEdgeLostHumour => 'Kaotasin ühe. Huumorimeel jäi alles.';

  @override
  String get receiptEdgeLostCompany => 'Valesti, aga heas seltskonnas.';

  @override
  String get receiptEdgeLostOnMe => 'See läheb minu arvele.';

  @override
  String get receiptEdgeLostConfidence => 'Kergem rahakott. Sama enesekindlus.';

  @override
  String get receiptEdgeLostWrongly => 'Ennustasin. Valesti.';

  @override
  String get receiptEdgeLostGraceful => 'Väärikalt kaotamine on flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Tõenäosused olid, mis olid.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Edasi. Olen juba edasi läinud.';

  @override
  String get receiptEdgeLostUpLesson => 'Ennustus miinus. Õppetund pluss.';

  @override
  String get receiptEdgePaidResolved => 'Lahendatud. Laekunud.';

  @override
  String get receiptEdgePaidNormal => 'Väljamakse kohal. Käitun normaalselt.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, täies mahus makstud.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Palgapäev tänu õigele ennustusele.';

  @override
  String get receiptEdgeOpenedPulse => 'Positsioon avatud. Pulss normaalne.';

  @override
  String get receiptEdgeOpenedCalmly => 'Sisse rahulikult. Välja rahulikult.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Sisse $price juures. Märgitud.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Sees. Ma ei värskenda iga minut.';

  @override
  String get receiptEdgeOpenedSized => 'Veendumus, mõistlikult doseeritud.';

  @override
  String get receiptEdgeOpenedJustMine =>
      'Mitte nõuanne. Lihtsalt minu tehing.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Mul ja graafikul on kokkulepe.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Minu sisenemine. Minu probleem.';

  @override
  String get receiptEdgeOpenedEither => 'Valmis mõlemaks suunaks.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, minu valik: $outcome turul $title. Vali teine pool või ühine minuga. $amount minu kulul: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Minu valik: $outcome turul $title. Vali teine pool või ühine minuga. $amount minu kulul: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Vali teine pool';

  @override
  String get claimChallengeSameSide => 'Sama pool kui sõbral';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Sinu sõber on $outcome poolt';
  }

  @override
  String get activityLatest => 'Viimased';

  @override
  String get activityEarlier => 'Varasemad';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader juhib · $chance';
  }

  @override
  String get predictAboveTarget => 'sihist kõrgemal';

  @override
  String get predictBelowTarget => 'sihist madalamal';

  @override
  String get sendAPrediction => 'Saada ennustus';

  @override
  String get sendAnInvestment => 'Saada investeering';

  @override
  String get sendAPredictionSub => 'Saaja saab sinu valitud ennustuse';

  @override
  String get sendAnInvestmentSub => 'Saaja saab sinu valitud investeeringu';

  @override
  String get sendPickOutcomeSub => 'Vali tulemus, mille saaja saab';

  @override
  String get sendPickAmountSub => 'Kui palju saaja saab?';

  @override
  String get sendToAFriendLabel => 'Sõbrale';

  @override
  String get sendPickRowSub => 'Või investeering. Otsi turg, vali pool';

  @override
  String get chartSheetChartType => 'Graafiku tüüp';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Moment';

  @override
  String get chartGroupVolatility => 'Volatiilsus';

  @override
  String get chartGroupDisplay => 'Vaade';

  @override
  String get chartLogScaleNote => 'Sama % muutus, sama kõrgus';

  @override
  String get chartYourTrades => 'Sinu tehingud';

  @override
  String get chartYourTradesNote => 'Sinu ostud ja müügid siin';

  @override
  String get chartIndSmaNote => 'Pikaajaline trend, pöördub aeglaselt';

  @override
  String get chartIndStNote => 'Liikuv stopp, mis pöördub koos trendiga';

  @override
  String get chartIndSrsiNote => 'Kiired üleostetuse ja ülemüüdud kõikumised';

  @override
  String get chartIndAtrNote => 'Kui palju üks periood tavaliselt liigub';

  @override
  String get chartIndIchimokuNote => 'Trend ja tasemed ühes pilves';

  @override
  String get chartIndPivotNote => 'Tänased tasemed eilse põhjal';

  @override
  String get chartIndAdxNote => 'Kui tugev on trend';

  @override
  String get chartIndObvNote => 'Kas maht toetab liikumist';

  @override
  String get chartIndVp => 'Mahuprofiil';

  @override
  String get chartIndVpNote => 'Hinnad, kus kaubeldi kõige rohkem';

  @override
  String chartPriceLimit(String name) {
    return '$name on välja lülitatud: hinnale mahub neli';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name seaded';
  }

  @override
  String get chartParamLength => 'Pikkus';

  @override
  String get chartParamFast => 'Kiire';

  @override
  String get chartParamSlow => 'Aeglane';

  @override
  String get chartParamSignal => 'Signaal';

  @override
  String get chartParamMultiplier => 'Kordaja';

  @override
  String get chartParamRsiLength => 'RSI pikkus';

  @override
  String get chartParamStochLength => 'Stohhastiku pikkus';

  @override
  String get chartParamSmoothK => '%K silumine';

  @override
  String get chartParamSmoothD => '%D silumine';

  @override
  String get chartParamRows => 'Read';

  @override
  String get chartParamSmoothing => 'Silumine';

  @override
  String get chartParamConversion => 'Konversioonijoon';

  @override
  String get chartParamBase => 'Baasjoon';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Nihe';

  @override
  String get polyPeriodMatch => 'Kohtumine';

  @override
  String get polyPeriodFullGame => 'Terve mäng';

  @override
  String polyPeriodGame(int number) {
    return 'Mäng $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Kaart $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Sett $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. poolaeg';

  @override
  String get polyPeriodSecondHalf => '2. poolaeg';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. kolmandik';
  }

  @override
  String get polyPeriodFirstFive => 'Esimesed 5 vooru';

  @override
  String get polyPeriodFirstInning => '1. voor';

  @override
  String get polyLineSetHandicap => 'Settide händikäp';

  @override
  String get polyLineTotalGames => 'Mänge kokku';

  @override
  String get polyLineTotalSets => 'Sette kokku';

  @override
  String get polyLineTotalKills => 'Tapmisi kokku';

  @override
  String get polyLineTotalRounds => 'Raunde kokku';

  @override
  String get polyLineDuration => 'Kestus';

  @override
  String get polyLineTeamTotals => 'Meeskonna kogused';

  @override
  String get polyLinePlayers => 'Mängijad';

  @override
  String polyLinesNotTrading(int count) {
    return 'Veel ei kaubelda · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Selgunud · $count';
  }

  @override
  String get polySideOver => 'Üle';

  @override
  String get polySideUnder => 'Alla';

  @override
  String get sendPickCardSub => 'Vali turg, pool ja summa';

  @override
  String get sendPredictionCta => 'Saada ennustus';

  @override
  String get sendInvestmentCta => 'Saada investeering';

  @override
  String get sendPickYourFriend => 'Sinu sõber';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who saab $amount: $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side tõenäosusega $chance';
  }

  @override
  String get sendPickHowItWorks =>
      'Ta võtab selle vastu ja paigutab ühe puudutusega';

  @override
  String get shareCardPredictionForYou => 'Ennustus sulle';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, ennustus sulle';
  }

  @override
  String get slipShareEnterAmount => 'Sisesta saadetav summa';

  @override
  String slipShareMinimum(String amount) {
    return 'Saatmiseks sisesta vähemalt $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Saata saab ainult valikut Jah: $outcome. Saatmiseks vali Jah.';
  }

  @override
  String get sendPickMarketHow =>
      'Leia turg, vali pool ja summa ning puuduta saatmiseks Sali';

  @override
  String slipSendCta(String amount, String side) {
    return 'Saada $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Saata saab ainult valikut Jah: $outcome';
  }

  @override
  String get sendPickChipFriend => 'Saadad sõbrale';

  @override
  String get sendPickSearchHint => 'Otsi ennustusi ja investeeringuid';

  @override
  String get sendPickSheetTitle => 'Vali kingitus';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Vali kingitus saajale $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Saaja: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Saada $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Vali tulemus';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Ostad selle, $name saab selle';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Ostad selle sõbrale';

  @override
  String get inviteCardCaps => 'Oled kutsutud';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount soodustust';
  }

  @override
  String get inviteCardFees => 'Kute tasudelt';

  @override
  String get inviteCardJoin => 'Tule minuga Kute\'i';

  @override
  String get inviteCardUseCode => 'Kasuta liitumisel minu koodi';

  @override
  String get shareEdgeInviteWelcome => 'Tõin su siia. Pole tänu väärt.';

  @override
  String get shareEdgeInviteGroupChat => 'Sinu grupivestlus vajas seda.';

  @override
  String get shareEdgeInviteSurprised => 'Sind soovitati. Tee üllatunud nägu.';

  @override
  String get shareEdgeInviteTwice => 'Ära pane mind kaks korda küsima.';

  @override
  String get shareEdgeInviteChainLetter => 'See pole ahelkiri. Natuke parem.';

  @override
  String get shareEdgeInviteCut =>
      'Mina saan osa. Sina soodustuse. Kõik on rahul.';

  @override
  String get shareEdgeInviteFees => 'Madalamad tasud. Sama palju arvamusi.';

  @override
  String get shareEdgeInviteDog => 'Soodustus on päris. Koer ei tee väljagi.';

  @override
  String get balanceGoalShareMyLevel => 'Jaga minu taset';

  @override
  String get goalCardCaps => 'Minu tase';

  @override
  String get shareEdgeGoalNotFlex => 'Mitte kiitlemine. Lihtsalt tase.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal vaatas üle. Ikka pole muljet avaldanud.';

  @override
  String get shareEdgeGoalNoRush => 'Üks tase korraga. Pole kiiret.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Keegi ei küsinud. Jagan ikkagi.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal ütleb, et see pole midagi. Ütleb seda tihti.';

  @override
  String get shareEdgeGoalOnPurpose => 'Aeglane tõus. Meelega.';

  @override
  String get shareEdgeGoalNoTrophy => 'Karikat pole. Ainult koer ja tase.';

  @override
  String get shareEdgeGoalYourTurn => 'Sinu kord. Sal ootab.';

  @override
  String get receiveArrivesAsBitcoin => 'Saabub bitcoinina';

  @override
  String get sendEmailNoLightning => 'E-post, Lightning-aadressi pole';

  @override
  String get barNeedLightningAddress => 'Lightning-aadressi pole';

  @override
  String get orderNoticePlacingPrediction => 'Sinu ennustust tehakse';

  @override
  String get orderNoticePlacingOrder => 'Sinu tellimust esitatakse';

  @override
  String get orderNoticeWaitingMoney => 'Ootame su raha saabumist';

  @override
  String get orderNoticeConverting => 'Vahetame su dollareid';

  @override
  String get orderNoticeSettingUp => 'Seadistame su kontot';

  @override
  String get orderNoticeSending => 'Saadame su tellimust';

  @override
  String get orderNoticeConfirming => 'Kinnitatakse platvormiga';

  @override
  String get orderNoticePredictionPlaced => 'Ennustus tehtud';

  @override
  String get orderNoticeOrderPlaced => 'Tellimus esitatud';

  @override
  String get orderNoticePredictionNotPlaced => 'Ennustust ei tehtud';

  @override
  String get orderNoticeOrderNotPlaced => 'Tellimust ei esitatud';

  @override
  String get orderNoticeNotConfirmed => 'Pole veel kinnitatud';

  @override
  String get orderNoticeOpenToSee => 'Ava Kute, et näha, mis juhtus.';

  @override
  String get orderNoticeProgressChannel => 'Esitatavad tellimused';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Ennustuse või tellimuse edenemine, kui Kute on taustal.';

  @override
  String get orderNoticeResultChannel => 'Tellimuste tulemused';

  @override
  String get orderNoticeResultChannelDescription =>
      'Kas ennustus või tellimus, mis esitati ajal, kui Kute oli taustal, läks läbi.';

  @override
  String get predictionsInstant => 'Kiired';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 tund · 4 tundi';

  @override
  String get categoryFiveMinuteMarkets => '5-minutilised turud';

  @override
  String predictRoundNow(String time) {
    return 'Praegu · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Hindu veel pole';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · võit $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset üles või alla · $length';
  }

  @override
  String get standingPlacingPrediction => 'Paneme su ennustust';

  @override
  String get standingPlacingOrder => 'Paneme su korraldust';

  @override
  String get standingPlacingInvestment => 'Paneme su investeeringut';

  @override
  String get standingPredictionPlaced => 'Ennustus pandud';

  @override
  String get standingOrderPlaced => 'Korraldus pandud';

  @override
  String get standingPredictionFailed =>
      'Su ennustust ei pandud. Raha on Ennustustes, saadaval.';

  @override
  String get standingOrderFailed =>
      'Su korraldust ei pandud. Raha on Investeerimises, saadaval.';

  @override
  String get standingPredictionCancelled =>
      'Tühistatud. Raha jääb Ennustustesse, saadaval.';

  @override
  String get standingOrderCancelled =>
      'Tühistatud. Raha jääb Investeerimisse, saadaval.';

  @override
  String standingPriceMoved(String price) {
    return 'Hind liikus $price peale. Puuduta, et panna uue hinnaga.';
  }

  @override
  String get standingStagePlacing => 'Esitame';

  @override
  String get standingStageApproval => 'Vajab sinu kinnitust';

  @override
  String get activityDollarsYield => 'Dollarite tootlus';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkt $current/$total: puuduta graafikut.';
  }

  @override
  String get chartHintFinishShape =>
      'Lõpetamiseks puuduta viimast punkti uuesti.';

  @override
  String get chartToolGroupChannels => 'Kanalid';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positsioonid ja mõõtmine';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Kõik tööriistad: $group';
  }

  @override
  String get chartLineWidth => 'Joone paksus';

  @override
  String get chartFillOpacity => 'Täide';

  @override
  String get chartDrawingLabels => 'Sildid';

  @override
  String get chartTextSize => 'Teksti suurus';

  @override
  String get chartFibLevels => 'Tasemed';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Siht $price  $change';
  }

  @override
  String chartPositionStop(String price, String change) {
    return 'Stopp $price  $change';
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
      other: '$count küünalt',
      one: '1 küünal',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit jäi esitamata.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss jäi esitamata.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit ja stop-loss jäid esitamata.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Esitati ainult $placed tellimust $total-st.';
  }

  @override
  String get hlAdvPartlyFilled => 'Tellimus osaliselt täidetud';

  @override
  String get hlAdvStillOpen => 'Veel avatud';

  @override
  String get hlAdvRestStillOpen => 'Ülejäänud osa tellimusest on veel avatud.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP-tellimus peab olema vähemalt $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Sinu TWAP-tellimus kestab $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Astmeline tellimus võtab $min kuni $max tellimust.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Algus- ja lõpphind peavad erinema.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Mõlemad hinnad peavad olema praegusest hinnast madalamal.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Mõlemad hinnad peavad olema praegusest hinnast kõrgemal.';

  @override
  String get hlAdvSlPastLiquidation =>
      'See stop-loss on hinnangulisest likvideerimishinnast kaugemal, nii et positsioon võidakse enne likvideerida.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Tellimus täideti, kuid jälgivat stoppi ei esitatud, sest seda ei kinnitatud.';

  @override
  String get getAppBannerTitle => 'Laadi alla Kute äpp';

  @override
  String get getAppBannerSubtitle => 'Saadaval iPhone\'ile ja Androidile';

  @override
  String get chartPriceScale => 'Hinnaskaala';

  @override
  String get shareOpenInBrowserSafari =>
      'See leht on avatud teises rakenduses. Face ID kasutamiseks ja rahakoti hoidmiseks ava see Safaris.';

  @override
  String get shareOpenInBrowserChrome =>
      'See leht on avatud teises rakenduses. Pääsuvõtme kasutamiseks ja rahakoti hoidmiseks ava see Chrome\'is.';

  @override
  String get shareOpenInAppBody => 'Sul on Kute rakendus? Ava see seal.';

  @override
  String get shareOpenInApp => 'Ava rakenduses';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Ledgeriga sulgemine ei tühista positsiooni stop- ja take profit-ordereid: iga tühistamine vajab teie Ledgerit. Tühistage need Orderite all, et need ei sulgeks uut positsiooni.';

  @override
  String get maxChoiceDollars => 'Dollarid';

  @override
  String get maxChoiceWallet => 'Dollarid ja Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Sinu Bitcoin vahetatakse selle tehingu jaoks dollariteks.';

  @override
  String get passkeyFoundTitleOne => 'Leidsime sinu rahakoti';

  @override
  String get passkeyFoundTitleMany => 'Leidsime sinu rahakotid';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'See on salvestatud $method abil. Taasta see või loo uus rahakott.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Need on salvestatud $method abil. Taasta üks neist või loo uus rahakott.';
  }

  @override
  String get passkeyFoundRestore => 'Taasta';

  @override
  String get passkeyFoundCreateNew => 'Loo uus rahakott';

  @override
  String get passkeyFoundFindOlder => 'Otsi vanemaid rahakotte';

  @override
  String get passkeyFoundFindNewer => 'Otsi uuemaid rahakotte';

  @override
  String get passkeyReadyTitle => 'Loo oma rahakott';

  @override
  String passkeyReadyBody(String method) {
    return '$method on valmis. Kas luua rahakott selle abil?';
  }

  @override
  String get orderWaiting => 'Ootel';

  @override
  String positionCardStopChip(String price) {
    return 'Stopp $price';
  }

  @override
  String positionCardTakeProfitChip(String price) {
    return 'Take profit $price';
  }

  @override
  String waitingPolyBuyLine(String outcome, String price) {
    return 'Osta $outcome · hinnaga $price või vähem';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Müü $outcome · hinnaga $price või rohkem';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Praegu $now · täitub hinnaga $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Täitub hinnaga $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'osta hinnaga $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'müü hinnaga $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Praegu $now · $percent üle sinu hinna';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Praegu $now · $percent alla sinu hinna';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Praegu $now · sinu hinnal';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% möödas';
  }

  @override
  String get orderScreenYourPrice => 'Sinu hind';

  @override
  String get orderScreenNow => 'Praegu';

  @override
  String orderScreenAbove(String percent) {
    return '$percent kõrgem';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent madalam';
  }

  @override
  String get orderScreenFilledSoFar => 'Siiani täitunud';

  @override
  String get orderScreenChangePrice => 'Muuda hinda';

  @override
  String get orderScreenChangePriceSub => 'Lohista graafikul oma hinna joont';

  @override
  String get orderScreenCancel => 'Tühista tellimus';

  @override
  String get orderScreenEnded => 'Pole enam ootel';

  @override
  String get webMovedTitle => 'Kute Money kolis';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money asub nüüd aadressil $address. Logi seal sisse, kasutades: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money asub nüüd aadressil $address. Kirjuta oma 12 sõna üles ja logi siis nendega seal sisse.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Ava $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Sinu sisselogimine on salvestatud pääsuvõtmena sinu brauserisse või paroolihaldurisse. Hoia see pääsuvõti alles ja pääsed alati tagasi.';

  @override
  String get restoreUsePasskeyWeb => 'Kasuta oma pääsuvõtit';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute ei saanud seda rahakotti sinu pääsuvõtmega taastada. Proovi uuesti.';
}
