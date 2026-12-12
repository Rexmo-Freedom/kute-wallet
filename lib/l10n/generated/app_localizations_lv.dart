// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Tavi $amount ir kontā Investēšana. Veidlapa atkal ir parastam 1x rīkojumam.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Tavi $amount ir Dolāros. Veidlapa atkal ir parastam 1x rīkojumam.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Jūsu rīkojums no sadaļas Papildu vēl ir ceļā. Jaunu rīkojumu varēs izvietot, kad tas būs pabeigts.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Neviens rīkojums netika izvietots. Nauda ir jūsu investēšanas atlikumā.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Šis rīkojums nav tikai samazināšanai, tāpēc to nevar pārvietot, kamēr jūsu pozīcija šeit izmanto sviru vai kopīgu atlikumu. Atceliet to un izvietojiet rīkojumu tikai samazināšanai.';

  @override
  String get slipLiqDependsOnShared =>
      'Atkarīgs no citām pozīcijām, kas dala šo atlikumu';

  @override
  String get slipLiqNoteTiers =>
      'Lielas pozīcijas tiek likvidētas agrāk (platformas nodrošinājuma līmeņi).';

  @override
  String get hlExpoReductionNoBracket =>
      'Rīkojums, kas samazina šo pozīciju, tiek nosūtīts tikai samazināšanai, tāpēc tam nevar būt take profit vai stop loss. Noņemiet tos, lai to izvietotu.';

  @override
  String get hlLeverageNotAvailable => 'Svira pašlaik nav pieejama.';

  @override
  String get hlExpoAboveOffer =>
      'Šī pozīcija izmanto lielāku sviru, nekā šeit tiek piedāvāts, tāpēc to var tikai samazināt vai slēgt.';

  @override
  String get hlExpoCloseFirst =>
      'Šī pozīcija izmanto sviru vai kopīgu atlikumu. Slēdziet to pirms pretējās puses atvēršanas.';

  @override
  String get hlLeverageSettingGone =>
      'Pozīcija vai rīkojumi, kam šis rīkojums tika aprēķināts, vairs nepastāv. Pārskatiet rīkojumu vēlreiz.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Jūsu pozīcija šajā tirgū izmanto $setting. To palielina sadaļā Papildu.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Jūsu atvērtie rīkojumi šajā tirgū izmanto $setting. Jaunus rīkojumus šeit izvieto sadaļā Papildu.';
  }

  @override
  String get slipLiqNotEstimated => 'Nav novērtēts';

  @override
  String get hlExpoCrossPosition =>
      'Šī pozīcija izmanto kopīgu atlikumu, tāpēc šeit to var tikai samazināt vai slēgt.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Šis tirgus atļauj sviru līdz $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Kopīgs atlikums šim rīkojumam nav pieejams.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Jūsu pozīcija šajā tirgū izmanto $setting. Rīkojumam šeit jāizmanto tas pats.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Jūsu atvērtie rīkojumi šajā tirgū izmanto $setting. Rīkojumam šeit jāizmanto tas pats.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Neizdevās pārbaudīt šī tirgus sviru. Mēģiniet vēlreiz pēc brīža.';

  @override
  String get hlLeverageSettingChecking => 'Pārbauda šī tirgus sviru.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Ar $leverage× aptuveni $pct% kustība pret jums zaudē visu summu.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Ar kopīgu atlikumu zaudējumi šajā pozīcijā var aizņemt arī pārējo jūsu naudu sadaļā Investēšana, ne tikai šo summu.';

  @override
  String get hlLeverageLockedPosition =>
      'Noteikts ar jūsu atvērto pozīciju šajā tirgū.';

  @override
  String get hlLeverageLockedOrders =>
      'Noteikts ar jūsu atvērtajiem rīkojumiem šajā tirgū.';

  @override
  String get hlExpoLeveragedPosition =>
      'Šī pozīcija izmanto finanšu sviru, tāpēc šeit to var tikai samazināt vai slēgt.';

  @override
  String get webBiometricOfferBody =>
      'Nākamreiz atveriet Kute, neievadot PIN. Jūsu PIN joprojām darbojas.';

  @override
  String get webBiometricOfferFailed =>
      'Šajā pārlūkā to neizdevās ieslēgt. Jūsu PIN joprojām atver Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Atveriet Kute ar $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'PIN vietā izmantojiet to pašu $method kā makam. Jauna piekļuves atslēga netiek izveidota.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Vai saglabāt piekļuves atslēgu šai pārlūkprogrammai?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Ieslēdzot paroļu pārvaldniekā tiek saglabāta piekļuves atslēga šai pārlūkprogrammai. Tā atver Kute tikai šeit, un jūsu PIN joprojām darbojas.';

  @override
  String get hlExpoNothingToReduce =>
      'Šeit nav pozīcijas, ko šis rīkojums varētu samazināt.';

  @override
  String get hlRejectNoAccount =>
      'Tirdzniecībai vēl nav naudas. Pievienojiet naudu, pirms iesniedzat šo rīkojumu.';

  @override
  String get hlExpoPositionUnknown =>
      'Neizdevās pārbaudīt jūsu pozīciju šajā tirgū. Mēģiniet vēlreiz pēc brīža.';

  @override
  String get hlProtectStopBelowPrice =>
      'Iestatiet stop loss zem pašreizējās cenas, citādi tas uzreiz aizvērs pozīciju.';

  @override
  String get hlProtectStopAbovePrice =>
      'Iestatiet stop loss virs pašreizējās cenas, citādi tas uzreiz aizvērs pozīciju.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Iestatiet take profit virs pašreizējās cenas, citādi tas uzreiz aizvērs pozīciju.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Iestatiet take profit zem pašreizējās cenas, citādi tas uzreiz aizvērs pozīciju.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Iestatiet limita cenu vienādu ar aktivizēšanas cenu vai zemāku.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Iestatiet limita cenu vienādu ar aktivizēšanas cenu vai augstāku.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Šis stop ir aiz likvidācijas cenas: pozīcija tiktu likvidēta, pirms tas nostrādātu.';

  @override
  String get hlProtectLimitFillsNow =>
      'Šī cena ir aiz tirgus cenas: rīkojums tiek izpildīts uzreiz, ar augstāko taker maksu.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Aizverot visu pozīciju, tiek atcelti arī tās stop un take profit rīkojumi ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Atcelti aizsargrīkojumi';

  @override
  String get hlProtectOrdersNotCancelledRow =>
      'Joprojām atvērti aizsargrīkojumi';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Tās stop un take profit rīkojumus neizdevās atcelt. Atceliet tos sadaļā Rīkojumi, lai tie neaizvērtu jaunu pozīciju.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Jaunais stop loss ir iesniegts, bet veco neizdevās atcelt. Atceliet to sadaļā Rīkojumi.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Šai pozīcijai jau ir stop loss pie $price. Aizstājot vecais tiek atcelts tikai pēc jaunā iesniegšanas.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Šai pozīcijai jau ir stop loss rīkojumi: $count. Aizstājot vecie tiek atcelti tikai pēc jaunā iesniegšanas.';
  }

  @override
  String get hlProtectReplaceStop => 'Aizstāt';

  @override
  String get hlProtectAddStop => 'Pievienot vēl vienu';

  @override
  String get hlProtectCancelAllTitle => 'Atcelt visus rīkojumus?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Tādējādi tiek atcelti visi atvērtie rīkojumi ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Tādējādi tiek atcelti visi atvērtie rīkojumi ($count), tostarp pozīciju aizsargājošie: $stops.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Tiek atcelti arī jūsu Predictions rīkojumi.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return 'Atlikuši $left no $total';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return 'Izpildīti $percent%';
  }

  @override
  String get hlProtectTrailPending =>
      'Jūsu pēdējais trailing stop šajā tirgū vēl nav apstiprināts. Pārbaudiet atvērtos rīkojumus. Otrs rīkojums netika nosūtīts.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop pie $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Atcelt šo rīkojumu?';

  @override
  String get totalBalance => 'Kopējais atlikums';

  @override
  String get or => 'vai';

  @override
  String get recoverAccount => 'Atjaunot kontu';

  @override
  String get recoverPickWalletOne => 'Atjaunot šo maciņu?';

  @override
  String get recoverPickWalletMany => 'Izvēlies maciņu atjaunošanai';

  @override
  String get setPin => 'Iestatīt PIN';

  @override
  String get unlock => 'Atbloķēt';

  @override
  String get exchange => 'Maiņa';

  @override
  String get pay => 'Maksāt';

  @override
  String get home => 'Sākums';

  @override
  String get analytics => 'Analītika';

  @override
  String get currency => 'Valūta';

  @override
  String get language => 'Valoda';

  @override
  String get bitcoinUnit => 'Bitcoin vienība';

  @override
  String get deleteWallet => 'Dzēst maciņu';

  @override
  String get receiving => 'Saņemšana';

  @override
  String get sending => 'Sūtīšana';

  @override
  String get portuguese => 'Portugāļu';

  @override
  String get english => 'Angļu';

  @override
  String get assets => 'Aktīvi';

  @override
  String get comingSoon => 'Drīzumā';

  @override
  String get swap => 'Apmainīt';

  @override
  String get receive => 'Saņemt';

  @override
  String get fastest => 'Ātrākā';

  @override
  String get paste => 'Ielīmēt';

  @override
  String get flash => 'Zibspuldze';

  @override
  String get sent => 'Nosūtīts';

  @override
  String get received => 'Saņemts';

  @override
  String get fee => 'Maksa';

  @override
  String get allTransactions => 'Visi darījumi';

  @override
  String get confirm => 'Apstiprināt';

  @override
  String get cancel => 'Atcelt';

  @override
  String get yes => 'Jā';

  @override
  String get outgoing => 'Izejošs';

  @override
  String get incoming => 'Ienākošs';

  @override
  String get multiple => 'Vairāki';

  @override
  String get amount => 'Summa';

  @override
  String get type => 'Veids';

  @override
  String get invoice => 'Rēķins';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Autentificējies, lai atvērtu lietotni';

  @override
  String get invalidAddress => 'Nederīga adrese';

  @override
  String get transactionSent => 'Darījums nosūtīts';

  @override
  String get transactionReceived => 'Darījums saņemts';

  @override
  String get unconfirmed => 'Neapstiprināts';

  @override
  String get confirmed => 'Apstiprināts';

  @override
  String get unknown => 'Nezināms';

  @override
  String get burn => 'Sadedzināt';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get swaps => 'Maiņas';

  @override
  String get orderId => 'Rīkojuma ID';

  @override
  String get receivedAt => 'Saņemšanas laiks';

  @override
  String get sendTransaction => 'Sūtīt darījumu';

  @override
  String get status => 'Statuss';

  @override
  String get confirmations => 'Apstiprinājumi';

  @override
  String get needed => 'Nepieciešams';

  @override
  String get processing => 'Apstrādā';

  @override
  String get done => 'Gatavs';

  @override
  String get error => 'Kļūda';

  @override
  String get details => 'Detaļas';

  @override
  String get days => 'Dienas';

  @override
  String get weeks => 'Nedēļas';

  @override
  String get amountIsTooSmall => 'Summa ir pārāk maza';

  @override
  String get deleted => 'Dzēsts';

  @override
  String get delete => 'Dzēst';

  @override
  String get claimed => 'Saņemts';

  @override
  String get claim => 'Saņemt';

  @override
  String get currentBalance => 'Pašreizējais atlikums';

  @override
  String get addressCopiedToClipboard => 'Adrese nokopēta starpliktuvē';

  @override
  String get refund => 'Atmaksa';

  @override
  String get custom => 'Pielāgots';

  @override
  String get spending => 'Tēriņi';

  @override
  String get income => 'Ienākumi';

  @override
  String get words => 'vārdi';

  @override
  String get word => 'Vārds';

  @override
  String get backupWallet => 'Dublēt maciņu';

  @override
  String get verify => 'Pārbaudīt';

  @override
  String get incorrectSelectionsPleaseTryAgain =>
      'Nepareiza izvēle. Mēģini vēlreiz.';

  @override
  String get balance => 'Atlikums';

  @override
  String get today => ' šodien';

  @override
  String get skip => 'Izlaist';

  @override
  String get send => 'Sūtīt';

  @override
  String get change => 'izmaiņa';

  @override
  String get services => 'Pakalpojumi';

  @override
  String get wallets => 'Maciņi';

  @override
  String get security => 'Drošība';

  @override
  String get logout => 'Iziet';

  @override
  String get networkFee => 'Tīkla maksa';

  @override
  String get failed => 'Neizdevās';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get createWallet => 'Izveidot maciņu';

  @override
  String get dashboards => 'Paneļi';

  @override
  String get charts => 'Grafiki';

  @override
  String get history => 'vēsture';

  @override
  String get transactionDetails => 'Darījuma detaļas';

  @override
  String get date => 'Datums';

  @override
  String get pending => 'Gaida';

  @override
  String get origin => 'Izcelsme';

  @override
  String get name => 'Nosaukums';

  @override
  String get completed => 'Pabeigts';

  @override
  String get instant => 'Tūlītējs';

  @override
  String get openSupportChat => 'Atvērt atbalsta čatu';

  @override
  String get paymentId => 'Maksājuma ID';

  @override
  String get welcome => 'Sveiki,';

  @override
  String get dailyLimit => 'Dienas limits';

  @override
  String get recover => 'Atjaunot';

  @override
  String get affiliate => 'Partneris';

  @override
  String get share => 'Kopīgot';

  @override
  String get copy => 'Kopēt';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get registered => 'Reģistrēts:';

  @override
  String get submit => 'Iesniegt';

  @override
  String get affiliateCode => 'Partnera kods';

  @override
  String get close => 'Aizvērt';

  @override
  String get insufficientFunds => 'Nepietiek līdzekļu';

  @override
  String get waiting => 'Gaida';

  @override
  String get amounts => 'Summas';

  @override
  String get fees => 'Maksas';

  @override
  String get awaitingPayment => 'Gaida maksājumu';

  @override
  String get about => 'Par ';

  @override
  String get paymentReceived => 'Maksājums saņemts';

  @override
  String get totalFees => 'Kopējās maksas';

  @override
  String get confirmPin => 'Apstiprināt PIN';

  @override
  String get pinsDoNotMatch => 'PIN kodi nesakrīt';

  @override
  String get attemptsRemaining => 'atlikušie mēģinājumi';

  @override
  String get support => 'Atbalsts';

  @override
  String get price => 'Cena: ';

  @override
  String get register => 'Reģistrēties';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Lietotājvārds';

  @override
  String get payments => 'maksājumi';

  @override
  String get migrate => 'Migrēt';

  @override
  String get invalidInput => 'Nederīga ievade';

  @override
  String get warning => 'Brīdinājums';

  @override
  String get information => 'Informācija';

  @override
  String get fromAsset => 'No aktīva';

  @override
  String get toAsset => 'Uz aktīvu';

  @override
  String get providerFee => 'Pakalpojuma sniedzēja maksa';

  @override
  String get networkFee2 => 'Tīkla maksa';

  @override
  String get minAmount => 'Min. summa';

  @override
  String get price2 => 'Cena';

  @override
  String get feeRate => 'Maksas likme';

  @override
  String get loading => 'Ielādē...';

  @override
  String get buy => 'Pirkt';

  @override
  String get sell => 'Pārdot';

  @override
  String get deposit => 'Iemaksāt';

  @override
  String get serviceFee => 'Pakalpojuma maksa';

  @override
  String get store => 'Veikals';

  @override
  String get paymentStatus => 'Maksājuma statuss';

  @override
  String get paid => 'Samaksāts';

  @override
  String get asset => 'Aktīvs';

  @override
  String get recipient => 'Saņēmējs';

  @override
  String get confirmation => 'Apstiprinājums';

  @override
  String get transactionId => 'Darījuma ID';

  @override
  String get copied => 'Nokopēts';

  @override
  String get blocks => 'bloki';

  @override
  String get purchase => 'Pirkums';

  @override
  String get purchaseBitcoin => 'Pirkt Bitcoin';

  @override
  String get next => 'Tālāk';

  @override
  String get accounts => 'Konti';

  @override
  String get searchAction => 'Meklēt';

  @override
  String get all => 'VISI';

  @override
  String get confirmTransaction => 'Apstiprināt darījumu';

  @override
  String get syncing => 'Sinhronizē';

  @override
  String get online => 'Tiešsaistē';

  @override
  String get offline => 'Bezsaistē';

  @override
  String get transactions => 'Darījumi';

  @override
  String get optional => '(Neobligāti)';

  @override
  String get recipientAddress => 'Saņēmēja adrese';

  @override
  String get variation => 'Izmaiņa';

  @override
  String get chatWithSupport => 'Sazināties ar atbalstu';

  @override
  String get id => 'ID';

  @override
  String get from => 'No';

  @override
  String get to => 'Uz';

  @override
  String get paymentMethod => 'Maksājuma veids';

  @override
  String get provider => 'Pakalpojuma sniedzējs';

  @override
  String get sync => 'Sinhronizēt';

  @override
  String get min => 'Min.';

  @override
  String get max => 'Maks.';

  @override
  String get amountUseMaximum => 'Izmantot maksimumu';

  @override
  String get serviceFee2 => 'Pakalpojuma maksa';

  @override
  String get backupCompleted => 'Dublēšana pabeigta';

  @override
  String get waitingForDeposit => 'Gaida iemaksu';

  @override
  String get refundInProgress => 'Notiek atmaksa';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Derīgs līdz';

  @override
  String get coin => 'Monēta';

  @override
  String get network => 'Tīkls';

  @override
  String get address => 'Adrese';

  @override
  String get memo => 'Piezīme';

  @override
  String get networkFeeUsd => 'Tīkla maksa USD';

  @override
  String get save => 'Saglabāt';

  @override
  String get copiedToClipboard => 'Nokopēts starpliktuvē';

  @override
  String get expired => 'Beidzies';

  @override
  String get receiveAddress => 'Saņemšanas adrese';

  @override
  String get mandatory => '(Obligāti)';

  @override
  String get refreshing => 'Atsvaidzina';

  @override
  String get release => 'Atbrīvot';

  @override
  String get insufficientBalance => 'Nepietiek atlikuma';

  @override
  String get welcomeBack => 'Laipni lūdzam atpakaļ';

  @override
  String get forgotPin2 => 'Aizmirsi PIN?';

  @override
  String get biometricUnlock => 'Biometriskā atbloķēšana';

  @override
  String get createAPin => 'Izveido PIN';

  @override
  String get confirmYourPin => 'Apstiprini PIN';

  @override
  String get depositAddress => 'Iemaksas adrese';

  @override
  String get rate => 'Kurss';

  @override
  String get marketData => 'Tirgus dati';

  @override
  String get swapInitiated => 'Maiņa uzsākta';

  @override
  String get reverse => 'Apgriezt';

  @override
  String get refunded => 'Atmaksāts';

  @override
  String get comment => 'Komentārs';

  @override
  String get pleaseEnterAValidAmount => 'Ievadi derīgu summu';

  @override
  String get usernameUpdatedSuccessfully => 'Lietotājvārds atjaunināts!';

  @override
  String get editUsername => 'Rediģēt lietotājvārdu';

  @override
  String get editLightningAddress => 'Rediģēt Lightning adresi';

  @override
  String get pleaseEnterAUsername => 'Ievadi lietotājvārdu.';

  @override
  String get saveChanges => 'Saglabāt izmaiņas';

  @override
  String get usernameAlreadyExists => 'Lietotājvārds jau eksistē';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Radās kļūda. Mēģini vēlreiz.';

  @override
  String get paymentPending => 'Maksājums apstrādē';

  @override
  String get expires => 'Derīgs līdz';

  @override
  String get description => 'Apraksts';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Maksājuma hešs';

  @override
  String get sendTx => 'Sūtīt TX';

  @override
  String get verifyBackup => 'Pārbaudīt dublējumu';

  @override
  String get slow => 'Lēni';

  @override
  String get fast => 'Ātri';

  @override
  String get edit => 'Rediģēt';

  @override
  String get transactionIdCopied => 'Darījuma ID nokopēts';

  @override
  String get quoting => 'Iegūst kursu';

  @override
  String get valuation => 'Vērtība';

  @override
  String get allocation => 'Sadalījums';

  @override
  String get checking => 'Pārbauda...';

  @override
  String get comingSoon2 => 'Drīzumā';

  @override
  String get sendTo => 'Sūtīt uz';

  @override
  String get quoteExpired => 'Kursa piedāvājums beidzies';

  @override
  String get account => 'Konts';

  @override
  String get actionRequired => 'Nepieciešama darbība';

  @override
  String get activeWallet => 'Aktīvais maciņš';

  @override
  String get activity => 'Aktivitāte';

  @override
  String get addressCopied => 'Adrese nokopēta';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adrese nesakrīt! Adrese tavā Jade nesakrīt.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adrese nesakrīt! Adrese tavā Ledger nesakrīt.';

  @override
  String get addressVerifiedOnJade => 'Adrese pārbaudīta Jade';

  @override
  String get addressVerifiedOnLedger => 'Adrese pārbaudīta Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Kad ierīce paraksta darījumu, noskenē tās parādīto parakstīto QR kodu.';

  @override
  String get appPin => 'Lietotnes PIN';

  @override
  String get appearance => 'Izskats';

  @override
  String get available => 'Pieejams';

  @override
  String get avg => 'Vid.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Atpakaļ';

  @override
  String get bitcoinAddress => 'Bitcoin adrese';

  @override
  String get bitcoinNetwork => 'Bitcoin tīkls';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning un Spark';

  @override
  String get blockHeight => 'Bloka augstums';

  @override
  String get buys => 'Pirkumi';

  @override
  String get changeUnlockCode => 'Mainīt atbloķēšanas kodu';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Izvēlies, kurus maciņus iekļaut atskaitē.';

  @override
  String get claimDeposit => 'Saņemt iemaksu';

  @override
  String get clear => 'Notīrīt';

  @override
  String get confirmClaim => 'Apstiprināt saņemšanu';

  @override
  String get connectSign => 'Savienot un parakstīt';

  @override
  String get continueLabel => 'Turpināt';

  @override
  String get createdAt => 'Izveidots';

  @override
  String get creatingWallet => 'Izveido maciņu...';

  @override
  String get currentWallet => 'Pašreizējais maciņš';

  @override
  String get darkMode => 'Tumšais režīms';

  @override
  String get deselectAll => 'Noņemt atlasi';

  @override
  String get destinationNetwork => 'Mērķa tīkls';

  @override
  String get displayCurrency => 'Attēlotā valūta';

  @override
  String get electrumNode => 'Bitcoin serveris';

  @override
  String get encrypted => 'Šifrēts';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Pārliecinies, ka mezgls ir aktīvs. Nepareizi mezgli var rādīt nepareizus atlikumus.';

  @override
  String get enterAmount => 'Ievadi summu.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Ievadi $assetCode adresi';
  }

  @override
  String get enterYourPinOnTheJadeDevice => 'Ievadi PIN Jade ierīcē...';

  @override
  String get errorLoadingUtxos => 'Neizdevās ielādēt monētas';

  @override
  String get errorLoadingData => 'Kļūda, ielādējot datus';

  @override
  String get errorLoadingPriceData => 'Kļūda, ielādējot cenu datus';

  @override
  String get export => 'Eksportēt';

  @override
  String get exportPeriod => 'Periods';

  @override
  String get exportPeriodAllTime => 'Viss laiks';

  @override
  String get exportPeriodThisYear => 'Šogad';

  @override
  String get exportPeriodLastYear => 'Pagājušajā gadā';

  @override
  String get exportPeriodLast90Days => 'Pēdējās 90 dienas';

  @override
  String get exportOrientationOnly =>
      'Šī atskaite ir tikai personīgai orientācijai. Tā nav nodokļu dokuments un var būt nepilnīga vai neprecīza.';

  @override
  String get exportActivitySubtitle =>
      'PDF atskaite vai CSV izklājlapa ar tava maciņa, investēšanas un prognožu aktivitāti';

  @override
  String get exportTransactionsSheetTitle => 'Eksportēt darījumus';

  @override
  String get exported => 'Eksportēts';

  @override
  String get failedToGetAddress => 'Neizdevās iegūt adresi';

  @override
  String get failedToLoadUtxos => 'Neizdevās ielādēt monētas';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Ātrāk ir dārgāk, lēnāk ir lētāk, bet ilgāk.';

  @override
  String get feeRate2 => 'Maksas likme';

  @override
  String get hlMarketInvestCta => 'Investēt';

  @override
  String get financials => 'Finanses';

  @override
  String get createAccount => 'Izveidot kontu';

  @override
  String get startTaglineLead => 'Pārmaiņas sākas ar ';

  @override
  String get startTaglineAccent => 'tevi.';

  @override
  String get goBack => 'Atpakaļ';

  @override
  String get gotIt => 'Skaidrs';

  @override
  String get howItWorks2 => 'Kā tas darbojas';

  @override
  String get importSignedFile => 'Importēt parakstīto failu';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importē parakstīto failu atpakaļ no SD kartes.';

  @override
  String get incorrectPin => 'Nepareizs PIN';

  @override
  String get inputsOutputs => 'Ievadi / Izvadi';

  @override
  String get insufficientBalanceForFees => 'Nepietiek atlikuma maksām';

  @override
  String get invalidAddressOrAmount => 'Nederīga adrese vai summa';

  @override
  String get liquidity => 'LIKVIDITĀTE';

  @override
  String get lastUpdated => 'Pēdējoreiz atjaunināts';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Pēdējais mēģinājums. Maciņš tiks izdzēsts.';

  @override
  String get lightMode => 'Gaišais režīms';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Ielādē failu parakstīšanas ierīcē un apstiprini darījumu.';

  @override
  String get mustBe6Digits => 'Jābūt 6 cipariem';

  @override
  String get netFlow => 'Neto plūsma';

  @override
  String get networkSpeed => 'Tīkla ātrums';

  @override
  String get feeEstimateUnavailable =>
      'Maksas aprēķins nav pieejams. Mēģini vēlreiz vai iestati pielāgotu maksu.';

  @override
  String get feeRatesStale =>
      'Pašreizējās maksas likmes šobrīd nav pieejamas. Šie ir nesenie aprēķini.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Papildu';

  @override
  String customFeeActive(String rate) {
    return 'Pielāgota maksa: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monētas atlasītas',
      one: '$count monēta atlasīta',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Sūtīšanai';

  @override
  String get coinSelectionEstimatedFee => 'Aptuvenā maksa';

  @override
  String get coinSelectionEnough => 'Pietiek maksājumam un tīkla maksai.';

  @override
  String get coinSelectionNotEnough => 'Vēl nepietiek. Atlasi vairāk monētu.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automātiskā atlase izvēlas monētas tavā vietā.';

  @override
  String get coinSelectionDrainHint =>
      'Katra atlasītā monēta tiks nosūtīta pilnā apmērā.';

  @override
  String get noUtxosAvailable => 'Nav pieejamu monētu';

  @override
  String get noActiveWalletFound => 'Aktīvs maciņš nav atrasts.';

  @override
  String get noPriceDataForThisRange => 'Šim periodam nav cenu datu';

  @override
  String get noResults => 'Nav rezultātu';

  @override
  String get noTransactionSelected => 'Nav atlasīts darījums';

  @override
  String get noTransactionsToExport => 'Nav darījumu eksportam';

  @override
  String get noWalletSelected => 'Nav atlasīts maciņš';

  @override
  String get nodeId => 'Mezgla ID';

  @override
  String get notAvailable => 'Nav pieejams';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Atļauti tikai mazie burti, cipari un \"._-\".';

  @override
  String get out => 'Izejošie';

  @override
  String get overview => 'Pārskats';

  @override
  String get pasteSignedTransactionHere => 'Ielīmē parakstīto darījumu šeit...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Ielīmē parakstīto darījumu zemāk un iesniedz.';

  @override
  String get pleaseEnterAWalletName => 'Ievadi maciņa nosaukumu';

  @override
  String get pleaseEnterAnAddress => 'Ievadi adresi.';

  @override
  String get pleaseSetUpYourPinFirst => 'Vispirms iestati PIN';

  @override
  String get popular => 'Populāri';

  @override
  String get preferences => 'Preferences';

  @override
  String get preimage => 'Pirmattēls';

  @override
  String get private => 'Privāts';

  @override
  String get receiveBitcoin => 'Saņemt Bitcoin';

  @override
  String get refunding => 'Atmaksā';

  @override
  String get refundingDeposit => 'Iemaksa tiek atmaksāta';

  @override
  String get rename => 'Pārdēvēt';

  @override
  String get renameWallet => 'Pārdēvēt maciņu';

  @override
  String get requirements => 'Prasības:';

  @override
  String get scan => 'Skenēt';

  @override
  String get scanSignedQr => 'Skenēt parakstīto QR';

  @override
  String get seeAll => 'Skatīt visu';

  @override
  String get selectAll => 'Atlasīt visu';

  @override
  String get selectADateRange => 'Izvēlies datumu periodu.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Izvēlies pareizo vārdu katrai pozīcijai';

  @override
  String get sells => 'Pārdošanas';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Parakstītais darījums nesakrīt ar oriģinālu. Drošības dēļ pārraide atcelta.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Parādi šo QR kodu parakstīšanas ierīcei un ļauj tai noskenēt visus kadrus.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Paraksti darījumu ar savu ārējo rīku vai ierīci.';

  @override
  String get sparkTransfer => 'Spark pārskaitījums';

  @override
  String get split => 'Sadalīt';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Pieskaries zemāk, lai savienotu. Ja vajadzēs, tev lūgs atvērt Bitcoin lietotni.';

  @override
  String get technicalDetails => 'Tehniskās detaļas';

  @override
  String get timestamp => 'Laika zīmogs';

  @override
  String get total => 'Kopā';

  @override
  String get totalFee => 'Kopējā maksa';

  @override
  String hlYieldAvailableLine(String amount) {
    return 'Pieejams: $amount';
  }

  @override
  String get trackAddress => 'Sekot adresei';

  @override
  String get trading => 'Investēšana';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Ieslēdz Jade un iespējo Bluetooth.';

  @override
  String get txId => 'Tx ID';

  @override
  String get unclaimedDeposit => 'Nesaņemta iemaksa';

  @override
  String get verifyYourBackup => 'Pārbaudi dublējumu';

  @override
  String get verifyOnJade => 'Pārbaudīt Jade';

  @override
  String get verifyOnLedger => 'Pārbaudīt Ledger';

  @override
  String get verifying => 'Pārbauda...';

  @override
  String get viewInMempool => 'Skatīt Mempool';

  @override
  String get viewOnSparkScan => 'Skatīt Spark Scan';

  @override
  String get volume => 'Apjoms';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Maciņš izveidots';

  @override
  String get walletName => 'Maciņa nosaukums';

  @override
  String get watchOnly => 'Tikai skatīšanai';

  @override
  String get withdraw => 'Izņemt';

  @override
  String get youReceive => 'Tu saņem';

  @override
  String get youSend => 'Tu sūti';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Prognozes';

  @override
  String get enterPinToContinue => 'Ievadi PIN, lai turpinātu';

  @override
  String get verifyYourIdentity => 'Apstiprini savu identitāti';

  @override
  String get restoreSecretsTitle => 'Atjauno savus maciņus šajā tālrunī';

  @override
  String get restoreSecretsBody =>
      'Tavas drošības labad maciņa atslēga paliek vecajā tālrunī, tāpēc tā netika pārnesta kopā ar taviem datiem. Atjauno katru maciņu, lai turpinātu šeit.';

  @override
  String get restoreNeedsRecovery => 'Jāatjauno';

  @override
  String get restoreWalletRestored => 'Atjaunots';

  @override
  String get restoreEnterPhrase => 'Ievadi atkopšanas frāzi';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Šie vārdi atbilst maciņam $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Šie vārdi pieder citam maciņam. Pārbaudi tos un mēģini vēlreiz.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return 'Maciņam $walletName nav saglabātas pārbaudes. Šiem vārdiem Bitcoin tīklā ir $amount. Izmantot tos šim maciņam?';
  }

  @override
  String get restoreBalanceUnknown => 'nezināma summa';

  @override
  String get restoreAddAsNewWallet => 'Pievienot kā jaunu maciņu';

  @override
  String get restoreUseLegacyCopy => 'Izmantot saglabāto atkopšanas kopiju';

  @override
  String restoreUsePasskey(String account) {
    return 'Izmantot $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute neizdevās atjaunot šo maciņu ar $account. Mēģini vēlreiz.';
  }

  @override
  String get restoreUsePhraseInstead => 'Izmantot 12 vārdus';

  @override
  String get restoreStartFresh => 'Sākt no jauna';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Ieraksti $word, lai noņemtu visus maciņus no šī tālruņa.';
  }

  @override
  String get restoreStartFreshWord => 'DZĒST';

  @override
  String get restoreWalletsAction => 'Atjaunot maciņus';

  @override
  String get seedUnavailableBanner => 'Šis maciņš ir jāatjauno šajā tālrunī.';

  @override
  String get seedUnavailableAction => 'Atjaunot';

  @override
  String get storageUnavailableTitle =>
      'Kute šobrīd nevar piekļūt tālruņa drošajai krātuvei.';

  @override
  String get storageUnavailableBody =>
      'Tavi maciņi ir drošībā. Mēģini vēlreiz pēc brīža.';

  @override
  String get storageUnavailableRetry => 'Mēģināt vēlreiz';

  @override
  String get pinSheetLocked =>
      'Pārāk daudz nepareizu PIN. Kute pagaidām ir bloķēta.';

  @override
  String get changePinBlocked =>
      'Kute nevar mainīt PIN, kamēr kādu maciņu nevar nolasīt. Mēģini vēlāk.';

  @override
  String get backupDoneDeviceBound =>
      'Ar 12 vārdiem tu atjauno šo maciņu jaunā tālrunī. Tālruņa dublējumi un pārsūtīšana maciņa atslēgu nepārnes.';

  @override
  String get walletsShowQr => 'Rādīt QR kodu';

  @override
  String get seedHiddenWhileRecording =>
      'Atkopšanas frāze ir paslēpta, kamēr tiek ierakstīts ekrāns.';

  @override
  String get seedScreenshotWarning =>
      'Tu uzņēmi atkopšanas frāzes ekrānuzņēmumu. Izdzēs to no fotoattēliem, lai maciņš būtu drošībā.';

  @override
  String lockedForTime(String time) {
    return 'Bloķēts uz $time';
  }

  @override
  String get customFee => 'Pielāgota maksa';

  @override
  String get setLabel => 'Iestatīt';

  @override
  String get standard => 'Standarta';

  @override
  String get sendRouteDetails => 'Maršruta detaļas';

  @override
  String get sendRouteDetailsSubtitle => 'Kas pārvieto naudu un kurp tā nonāk';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset tīklā $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn => 'Kurā tīklā ir šī adrese?';

  @override
  String get sendTapToChoose => 'Pieskaries, lai izvēlētos';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Šis maciņš var sūtīt tikai Bitcoin.';

  @override
  String get sendWhereTo => 'Uz kurieni?';

  @override
  String sendNetworkFeeFor(String speed) {
    return 'Tīkla maksa: $speed';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Šo kodu var apmaksāt tikai no tava tēriņu maciņa.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Šī adrese ir citā tīklā. Tālāk izvēlies, kurā.';

  @override
  String get hwUnsignedTransactionCopied => 'Neparakstītais darījums nokopēts';

  @override
  String get hwApproveOnLedger => 'Apstiprini savā Ledger';

  @override
  String get hwApproveOnJade => 'Apstiprini savā Jade';

  @override
  String get hwOtherWaysToSign => 'Citi parakstīšanas veidi';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Saglabā neparakstītā darījuma failu SD kartē vai ierīces krātuvē.';

  @override
  String get hwSaveUnsignedTransaction => 'Saglabāt neparakstīto darījumu';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Nokopē neparakstīto darījumu un ielīmē to parakstīšanas rīkā.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopēt neparakstīto darījumu';

  @override
  String get hwNerdFormat => 'Formāts';

  @override
  String get hwNerdSize => 'Izmērs';

  @override
  String hwNerdBytes(String count) {
    return '$count baiti';
  }

  @override
  String get hwNerdFingerprint => 'Maciņa nospiedums';

  @override
  String get hwNerdUnsignedTransaction => 'Neparakstīts darījums';

  @override
  String get qrHavingTroubleScanning => 'Neizdodas noskenēt?';

  @override
  String get qrCouldNotBuild => 'Neizdevās izveidot QR kodu šim darījumam.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Šis darījums ir pārāk liels vienam QR kodam. Pārslēdz uz Animēto, un parakstīšanas ierīce pati noskenēs visus $count kadrus.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Šis darījums ir pārāk liels vienam QR kodam. Izmanto Animēto.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Tālāk tu to apstiprināsi savā ierīcē';

  @override
  String get sendPreparingTransaction => 'Sagatavo darījumu…';

  @override
  String get sendDetectedLightningPayment => 'Lightning maksājums';

  @override
  String get sendDetectedLightningAddress => 'Lightning adrese';

  @override
  String get sendVerifiedByBranta => 'Apstiprinājis Branta';

  @override
  String get sendBrantaTampered =>
      'Branta ziņo, ka šī adrese ir apmainīta. Pirms sūtīšanas pārbaudi to ar saņēmēju.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin adrese';

  @override
  String get sendDetectedSpendingWalletAddress => 'Tēriņu maciņa adrese';

  @override
  String get sendDetectedEthereumStyleAddress => 'Ethereum tipa adrese';

  @override
  String get sendDetectedSolanaAddress => 'Solana adrese';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet tagad redzams kopā ar taviem citiem maciņiem.';
  }

  @override
  String get sendCouldNotSend =>
      'Neizdevās nosūtīt. Nekas neatstāja tavu maciņu.';

  @override
  String get sendCouldNotComplete =>
      'Neizdevās pabeigt sūtīšanu. Pirms mēģini vēlreiz, pārbaudi savu aktivitāti.';

  @override
  String get sendCouldNotEstimateFee =>
      'Neizdevās aprēķināt maksu. Mēģini vēlreiz.';

  @override
  String get sendCouldNotPrepare =>
      'Neizdevās sagatavot šo maksājumu. Pārbaudi summu un adresi un mēģini vēlreiz.';

  @override
  String get scanCouldNotRead => 'Neizdevās nolasīt šo kodu. Mēģini vēlreiz.';

  @override
  String get scanSecretRefused =>
      'Šis kods izskatās pēc atkopšanas frāzes vai privātās atslēgas, nevis adreses. Glabājiet to privāti.';

  @override
  String get walletImportCouldNotImport =>
      'Neizdevās importēt šo maciņu. Mēģini vēlreiz.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Neizdevās saņemt šo izmaksu. Mēģini vēlreiz.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Neizdevās nolasīt šo failu. Izvēlies parakstītā darījuma failu un mēģini vēlreiz.';

  @override
  String get hwCouldNotSignWithJade =>
      'Neizdevās parakstīt ar Jade. Pārbaudi ierīci un mēģini vēlreiz.';

  @override
  String get jadeErrorWrongDevice =>
      'Šī Jade nav tā, kas savienota pārī ar šo maciņu. Nekas netika parakstīts. Pievieno pārī savienoto Jade vai savieno šo no jauna, atjauninot maciņa galveno nospiedumu.';

  @override
  String get medium => 'Vidēji';

  @override
  String get claimFeeWarning => 'Maksa pārsniedz pusi no iemaksas vērtības';

  @override
  String get claimFeeExceedsDeposit => 'Maksa pārsniedz iemaksas vērtību';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Augšup';

  @override
  String get downLabel => 'Lejup';

  @override
  String get backUpBannerTitle => 'Dublē savu maciņu';

  @override
  String get backUpBannerSubtitle => 'Ja pazaudēsi tālruni';

  @override
  String get backUpBannerAction => 'Dublēt';

  @override
  String get cancelOrder => 'Atcelt rīkojumu';

  @override
  String get requestRefund => 'Pieprasīt atmaksu';

  @override
  String get unspent => 'NEIZTĒRĒTS';

  @override
  String get scanQrCode => 'Skenēt QR kodu';

  @override
  String get importFile => 'Importēt failu';

  @override
  String get confirmImport => 'Apstiprināt importu';

  @override
  String get openBitcoinApp => 'Atvērt Bitcoin lietotni';

  @override
  String get addWallet => 'Pievienot kontu';

  @override
  String get recoveryPhrase => 'Atkopšanas frāze';

  @override
  String get qrError => 'QR kļūda';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metode';

  @override
  String get payout => 'Izmaksa';

  @override
  String get maxSlippage => 'Maks. cenu novirze';

  @override
  String get tapToRetry => 'Pieskaries, lai mēģinātu vēlreiz';

  @override
  String get resolved => 'Atrisināts';

  @override
  String get bid => 'Pieprasījums';

  @override
  String get ask => 'Piedāvājums';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Kļūda: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Tavs Ledger ir savienots, bet Bitcoin lietotne vēl nav atvērta.\\n\\nAtver Bitcoin lietotni savā Ledger ierīcē un pieskaries Mēģināt vēlreiz.';

  @override
  String get selectWalletType => 'Izvēlies maciņa veidu';

  @override
  String get chooseDeviceForXpub => 'Izvēlies ierīci, kas ģenerēja šo xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Savienot ar $device, izmantojot Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Noskenē Bitcoin adreses QR kodu';

  @override
  String get findBitcoinAddressToTrack =>
      'Atrodi Bitcoin adresi, kurai vēlies sekot.';

  @override
  String get tapToScanQrCode => 'Pieskaries zemāk, lai noskenētu QR kodu.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Ielīmē Bitcoin adresi no starpliktuves';

  @override
  String get searchPredictions => 'Meklēt prognozes...';

  @override
  String get labelOptional => 'Etiķete (neobligāti)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Savienot Jade';

  @override
  String get connectLedger => 'Savienot Ledger';

  @override
  String get target => 'Mērķis';

  @override
  String get attention => 'Uzmanību';

  @override
  String get sdCard => 'SD karte';

  @override
  String get utxoDust => 'Putekļi';

  @override
  String get coinMapAgeTitle => 'Vecums';

  @override
  String get coinMapAgeDay => 'Mazāk par dienu';

  @override
  String get coinMapAgeMonth => 'Mazāk par mēnesi';

  @override
  String get coinMapAgeYear => 'Mazāk par gadu';

  @override
  String get coinMapAgeOlder => 'Vairāk par gadu';

  @override
  String coinMapDustLegend(String sats) {
    return 'Putekļi zem $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Putekļu monētas';

  @override
  String get coinMapSmallCoins => 'Mazākas monētas';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count st.';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d.';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count mēn.';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count g.';
  }

  @override
  String get pinsDoNotMatchRetry => 'Nesakrita. Ievadi vēlreiz.';

  @override
  String get referrerFriendInvitedYou => 'Tevi uzaicināja draugs';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Uzaicini vēl $count draugu(s), lai nopelnītu $rate%';
  }

  @override
  String get restoreReconnectDeviceRow => 'Savieno ierīci vēlreiz';

  @override
  String get restoreAddAddressAgainRow => 'Pievieno adresi vēlreiz';

  @override
  String get restoreImportWalletAgainRow => 'Importē maciņu vēlreiz';

  @override
  String removeWalletTitle(String name) {
    return 'Noņemt $name no šī tālruņa?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Tavs bitcoin paliek ierīcē. Vari to pievienot vēlreiz jebkurā laikā.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute pārstās rādīt šo maciņu. Nekas netiek iztērēts vai pārvietots.';

  @override
  String get removeWalletTrackedBody =>
      'Kute pārstās sekot šai adresei. Nekas netiek iztērēts vai pārvietots.';

  @override
  String get removeWalletHotBody =>
      'To var atgūt tikai ar tā atkopšanas frāzi. Pārliecinies, ka tā ir pierakstīta.';

  @override
  String get removeWalletPasskeyBody =>
      'Vēlāk to var pievienot atpakaļ ar kontu, ar kuru to izveidoji.';

  @override
  String get removeWalletAction => 'Noņemt';

  @override
  String get forgotPinTitle => 'Aizmirsi PIN?';

  @override
  String get forgotPinBody =>
      'Pievieno to atpakaļ ar piekļuves atslēgu vai 12 vārdiem.';

  @override
  String get forgotPinAction => 'Noņemt un sākt no jauna';

  @override
  String get walletTypeHardware => 'Aparatūras maciņš';

  @override
  String get walletTypeViewOnly => 'Tikai skatīšanai';

  @override
  String get walletTypeTracked => 'Izsekota adrese';

  @override
  String get walletTypeBitcoin => 'Bitcoin maciņš';

  @override
  String get walletTypeKute => 'Kute maciņš';

  @override
  String get walletPublicKey => 'Maciņa publiskā atslēga';

  @override
  String get walletPublicKeyShowFull => 'Rādīt pilnu atslēgu';

  @override
  String get sparkRecoveryNote =>
      'Spark ir ātrs slānis virs Bitcoin, kur Kute glabā jūsu atlikumu. To kontrolējat tikai jūs. Parasts Bitcoin maks no šiem vārdiem šo atlikumu neparādīs. Atjaunojiet tos makā, kas atbalsta Spark, piemēram, Kute, Wallet of Satoshi vai Breez Glow.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Nekad nedalies ar šiem vārdiem. Ikviens, kam tie ir, var paņemt visu šajā maciņā.';

  @override
  String get viewOnlyWalletTitle => 'Tikai skatīšanās maciņš';

  @override
  String get seedWordsViewOnlyNote =>
      'Šis maciņš ir tikai skatīšanai. Tā atslēgas nav šajā tālrunī, tāpēc nav atkopšanas frāzes, ko parādīt.';

  @override
  String get exportCollectingActivity => 'Apkopo tavu aktivitāti';

  @override
  String get exportBuildingReport => 'Veido atskaiti';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Atbalsta informācija un tehniskās opcijas';

  @override
  String get settingsServerDefault => 'Noklusējums';

  @override
  String get settingsServerCustom => 'Pielāgots';

  @override
  String get settingsServerCustomSubtitle => 'Tavs serveris';

  @override
  String get settingsMoreServers => 'Vairāk serveru';

  @override
  String get settingsServerAddress => 'Servera adrese';

  @override
  String get settingsServerAddressExample =>
      'Piemēram, electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Ievadi servera adresi, piemēram, electrum.example.com:50002, vai https adresi.';

  @override
  String get importScanQrDescription => 'Noskenē ierīcē redzamo QR kodu';

  @override
  String get importFileDescription => 'Ielādē ierīces eksportēto failu';

  @override
  String get importPasteDescription => 'Ielīmē atslēgu šeit';

  @override
  String get importPasteHint => 'Ielīmē publisko atslēgu no ierīces';

  @override
  String get importKeyLooksGood => 'Izskatās labi';

  @override
  String get importCustomPath => 'Pielāgots';

  @override
  String get importWhereIsQr => 'Kur atrast QR kodu?';

  @override
  String get scannerKeepInFrame => 'Turi kodu kadrā';

  @override
  String get trackAddressPasteHint => 'Ielīmē Bitcoin adresi';

  @override
  String get trackAddressWatchOnlyNote =>
      'Šai adresei vari sekot, bet nevari no tās sūtīt.';

  @override
  String get trackAddressHeroTitle => 'Sekot Bitcoin adresei';

  @override
  String get trackAddressHeroSubtitle =>
      'Skati tās atlikumu un aktivitāti Kute.';

  @override
  String get settingsBackupAndRecovery => 'Dublēšana un atkopšana';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Skatīt atkopšanas frāzi';

  @override
  String get recoveryPhraseCopied =>
      'Atkopšanas frāze nokopēta. Starpliktuve tiks notīrīta pēc 60 sekundēm.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Neizdevās parādīt maciņa $walletName atkopšanas frāzi. Mēģini vēlreiz.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Neizdevās ielādēt atkopšanas frāzi. Mēģini vēlreiz.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Ievadi PIN, lai skatītu atkopšanas frāzi';

  @override
  String get recoveryPhraseInvalid =>
      'Šie vārdi neveido derīgu atkopšanas frāzi. Pārbaudi katru vārdu un mēģini vēlreiz.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Ievadi atkopšanas frāzi, lai atgūtu savu maciņu.';

  @override
  String get recoveryPhraseSectionLabel => 'Atkopšanas frāze';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Tavs maciņš netika atrasts. Mēģini vēlreiz vai piesakies ar saviem 12 vārdiem.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Šo maciņu neizdevās atvērt. Mēģini vēlreiz vai piesakies ar saviem 12 vārdiem.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Maciņš netika atrasts. Piesakies ar saviem 12 vārdiem.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Atbloķēt ar $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Iestati savu maciņu';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute izmanto $method, lai aizsargātu tavu maciņu. Nekas nav jāpieraksta.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Izmantot $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Tava pieteikšanās tiek saglabāta tavā $account. Saglabā šo kontu, un jaunā tālrunī varēsi atkal piekļūt.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple kontā';

  @override
  String get passkeyChoiceGoogleAccount => 'Google kontā';

  @override
  String get passkeyChoiceCancelled =>
      'Iestatīšana atcelta. Nekas netika izveidots.';

  @override
  String get passkeyBackupSyncing => 'Sinhronizē dublējumu…';

  @override
  String get passkeyFinishBackupTitle => 'Pabeidz šī maciņa saglabāšanu';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Saglabā nosaukumu, nekad privātās atslēgas';

  @override
  String get passkeyFinishBackupBody =>
      'Apstiprini ar savu piekļuves atslēgu, lai saglabātu šī maciņa nosaukumu un jauns tālrunis to atrastu. Tavas privātās atslēgas nekad netiek kopīgotas.';

  @override
  String get passkeyFinishBackupFailed =>
      'Šī maciņa nosaukumu neizdevās saglabāt. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get passkeyCreateNewTitle => 'Piekļuves atslēga nav atrasta';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Nekas netika izveidots. Vai izveidot jaunu piekļuves atslēgu šim makam ar $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Izveidot jaunu piekļuves atslēgu';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Neizdevās iestatīt $method. Tavs maciņš tika izveidots ar atkopšanas vārdiem.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'pirksta nospiedumu';

  @override
  String get biometricFaceUnlock => 'sejas atbloķēšanu';

  @override
  String get confirmationAddressTracked => 'Adrese pievienota';

  @override
  String get errorCopyCreateWallet =>
      'Neizdevās izveidot maciņu. Mēģini vēlreiz.';

  @override
  String get errorCopySetPin => 'Neizdevās saglabāt PIN. Mēģini vēlreiz.';

  @override
  String get errorCopyUnlock => 'Neizdevās atbloķēt Kute. Mēģini vēlreiz.';

  @override
  String get errorCopyRecoverWallet =>
      'Neizdevās atgūt šo maciņu. Pārbaudi vārdus un mēģini vēlreiz.';

  @override
  String get errorCopyImportWallet =>
      'Neizdevās pievienot šo maciņu. Mēģini vēlreiz.';

  @override
  String get errorCopyTrackAddress =>
      'Neizdevās pievienot šo adresi. Mēģini vēlreiz.';

  @override
  String get errorCopyReadFile => 'Neizdevās nolasīt šo failu. Mēģini vēlreiz.';

  @override
  String get errorCopyExport => 'Neizdevās izveidot atskaiti. Mēģini vēlreiz.';

  @override
  String get errorCopyChangePin => 'Neizdevās atjaunināt PIN. Mēģini vēlreiz.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute neizdevās saglabāt šo maciņu šajā tālrunī. Nekas netika izdzēsts. Mēģini vēlreiz.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Šis maršruts īslaicīgi nav pieejams. Mēģini vēlāk.';

  @override
  String get pleaseSetUpPINFirst => 'Vispirms iestati PIN';

  @override
  String connectingToDevice(String device) {
    return 'Savienojas ar $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Neizdevās iegūt maciņa datus.';

  @override
  String get enterPINOnJadeDevice => 'Ievadi PIN Jade ierīcē...';

  @override
  String get orderCancelled => 'Rīkojums atcelts';

  @override
  String get cannotSellTokenUnavailable =>
      'Nevar pārdot: žetona ID nav pieejams';

  @override
  String soldShares(String shares, String outcome) {
    return 'Pārdotas $shares daļas no $outcome';
  }

  @override
  String get loadingAccount => 'Ielādē kontu...';

  @override
  String get outcomeNotAvailable =>
      'Šis iznākums vēl nav pieejams tirdzniecībai.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Rīkojums veikts: $shares daļas no $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Tirdzniecība ir ierobežota reģionā, kurā, šķiet, atrodas tavs interneta savienojums. Ja tu neesi tur, pārbaudi VPN iestatījumus.';

  @override
  String get ohlcOpen => 'Atv.: ';

  @override
  String get ohlcHigh => 'Augst.: ';

  @override
  String get ohlcLow => 'Zem.: ';

  @override
  String get ohlcClose => 'Slēg.: ';

  @override
  String get ok => 'Labi';

  @override
  String get betaSurveyTitle => 'Pastāsti mums mazliet par sevi';

  @override
  String get betaSurveySubtitle =>
      'Tas palīdz mums pielāgot Kute tādiem cilvēkiem kā tu. Pilnīgi neobligāti.';

  @override
  String get betaSurveyGender => 'DZIMUMS';

  @override
  String get betaSurveyMale => 'Vīrietis';

  @override
  String get betaSurveyFemale => 'Sieviete';

  @override
  String get betaSurveyAge => 'VECUMA GRUPA';

  @override
  String get betaSurveyContinue => 'Turpināt';

  @override
  String get betaSurveySkip => 'Izlaist šo soli';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimums ir $amount vienam pasūtījumam.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimums ir $amount vienam pasūtījumam.';
  }

  @override
  String get cashAppWaitingPayment => 'Gaida tavu maksājumu';

  @override
  String get cashAppScanInvoice =>
      'Vai noskenē rēķinu ar jebkuru Lightning maciņu.';

  @override
  String get cashAppCopyInvoice => 'Kopēt rēķinu';

  @override
  String get cashAppInvoiceCopied => 'Rēķins nokopēts';

  @override
  String get cashAppWaitingForApp => 'Gaida Cash App';

  @override
  String get cashAppOpenAgain => 'Atvērt Cash App vēlreiz';

  @override
  String get cashAppRefundNote => 'Ja jau samaksāji, summa tiks atmaksāta.';

  @override
  String get cashAppPaymentWindowEnded => 'Maksājuma laiks beidzās';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Maksājuma laiks beidzās. Pārbauda galīgo statusu.';

  @override
  String get cashAppCheckStatus => 'Pārbaudīt statusu';

  @override
  String get cashAppCreateNewPurchase => 'Izveidot jaunu pirkumu';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Iepriekšējais pirkums paliek sadaļā Aktivitāte. Jau nosūtīts maksājums joprojām tiks izsekots.';

  @override
  String get cashAppCancelPurchase => 'Atcelt pirkumu';

  @override
  String get cashAppCancelPurchaseTitle => 'Atcelt šo pirkumu?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Rēķins tiek noņemts no sadaļas Aktivitāte, un no tā vairs nekas netiek gaidīts. Atcel tikai tad, ja neesi nosūtījis maksājumu Cash App. Jau nosūtīts maksājums tik un tā pienāks.';

  @override
  String get cashAppKeepPurchase => 'Paturēt';

  @override
  String get cashAppPurchaseCancelled => 'Pirkums atcelts';

  @override
  String get cashAppInvoice => 'Cash App rēķins';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin nopirkts';

  @override
  String get cashAppDollarsPurchased => 'Dolāri nopirkti';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Neizdevās iegūt saņemšanas adresi maciņam $name. Mēģini vēlreiz.';
  }

  @override
  String get openCashApp => 'Atvērt Cash App';

  @override
  String get purchaseProcessing => 'Apstrādā tavu pirkumu...';

  @override
  String get purchaseFailed => 'Pirkums neizdevās';

  @override
  String get tryAgain => 'Mēģināt vēlreiz';

  @override
  String get shareLink => 'Kopīgot';

  @override
  String get deletePayLink => 'Dzēst';

  @override
  String get receiveInto => 'Saņemt uz';

  @override
  String get receiveScanOrShareSubtitle =>
      'Noskenē vai kopīgo šo kodu, lai saņemtu maksājumu.';

  @override
  String get receiveSyncingWalletCaption =>
      'Sinhronizē maciņu. Adrese parādīsies pēc brīža.';

  @override
  String get receiveBeneficiary => 'Saņēmējs';

  @override
  String get receiveFailedToGetRate => 'Neizdevās iegūt kursu';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Tīkla kļūda. Pieskaries, lai mēģinātu vēlreiz.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Tavs Prognožu konts vēl tiek iestatīts. Mēģini vēlreiz pēc brīža.';

  @override
  String get receiveConnectionFailed => 'Savienojums neizdevās.';

  @override
  String get receiveAuthenticationFailed => 'Autentifikācija neizdevās.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Neizdevās pārbaudīt adresi Jade ierīcē.';

  @override
  String get receivePickANewHandle =>
      'Izvēlies jaunu lietotājvārdu, ar kuru cilvēki tev maksās.';

  @override
  String get receiveQrFormatUnified => 'Apvienots';

  @override
  String get receiveQrFormatBitcoinOnly => 'Tikai Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Tikai Lightning';

  @override
  String get receiveQrCodeLabel => 'QR kods';

  @override
  String get receiveCopyAndPaste => 'Kopēt un ielīmēt';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Parakstīšana tika atcelta vai neizdevās.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Pārbaudi, vai šīs detaļas sakrīt ar ierīcē redzamajām.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Sūta $amount $unit Bitcoin uz $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Izmanto QR PIN? Vispirms atbloķē Jade šeit';

  @override
  String get receiveConnecting => 'Savienojas...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Pirms apstiprināšanas pārbaudi adresi un summu Jade ekrānā.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Pirms apstiprināšanas pārbaudi adresi un summu Ledger ekrānā.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Šim izmaksas pieprasījumam nav pieejama atlikuma.';

  @override
  String get receiveLightningWithdrawal => 'Lightning izmaksa';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Šī izmaksas saite jau ir izmantota.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Šīs izmaksas saites derīgums ir beidzies.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Neizdevās sazināties ar izmaksas pakalpojumu. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Attēlā netika atrasts QR kods.';

  @override
  String get receiveCameraUnavailable => 'Kamera nav pieejama';

  @override
  String get receiveProcessing => 'Apstrādā...';

  @override
  String get receiveGallery => 'Galerija';

  @override
  String get walletsSpendingAccountSection => 'Tēriņu konts';

  @override
  String get walletsHardwareWalletsSection => 'Aparatūras maciņi';

  @override
  String get walletsWatchAnAddressSection => 'Sekot adresei';

  @override
  String get walletsBank => 'Banka';

  @override
  String get walletsBankConnectionsComingSoon => 'Banku savienojumi. Drīzumā.';

  @override
  String get walletsExchange => 'Birža';

  @override
  String get walletsExchangeImportComingSoon =>
      'Importēšana no biržas. Drīzumā.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Drīzumā.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Drīzumā.';

  @override
  String get walletsSoon => 'Drīzumā';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Neizdevās savienoties ar tavu $device.';
  }

  @override
  String get walletsConnectionFailed => 'Savienojums neizdevās';

  @override
  String get walletsAuthenticationFailed => 'Autentifikācija neizdevās';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Atbloķē Jade un atver Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Izmanto QR PIN? Vispirms atbloķē Jade šeit';

  @override
  String get walletsJadeQrAppearScan =>
      'Jade ekrānā parādīsies QR kods. Pieskaries zemāk, lai to noskenētu.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Savā $device atver Export Xpub un parādi QR kodu.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Pieskaries zemāk, lai noskenētu QR kodu no ierīces.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Ieslēdz Jade un pārliecinies, ka Bluetooth ir ieslēgts.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Pieskaries zemāk, lai savienotu. Kad Jade to pieprasa, ievadi PIN.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Pilnībā aizver Ledger Live datorā un tālrunī.';

  @override
  String get walletsTurnOnUnlockLedger =>
      'Ieslēdz un atbloķē savu Ledger ierīci.';

  @override
  String get walletsAdvanced => 'Papildu';

  @override
  String get walletsAddressType => 'Adreses veids';

  @override
  String get walletsAddressTypeHelper =>
      'Lielākā daļa mūsdienu maciņu izmanto Native SegWit. Maini to tikai tad, ja to norāda tava ierīce.';

  @override
  String get walletsDerivationPath => 'Atvasināšanas ceļš';

  @override
  String get walletsUsingCustomPathWarning =>
      'Tiek izmantots pielāgots ceļš. Pārliecinies, ka tas atbilst tavam aparatūras maciņam.';

  @override
  String get walletsConnect => 'Savienot';

  @override
  String get walletsImportXpubExplainer =>
      'Savieno ierīci, lai importētu tās publisko atslēgu. Kute var rādīt atlikumus un saņemt līdzekļus, kamēr tavas atslēgas paliek ierīcē.';

  @override
  String get walletsInvalidKeyHint =>
      'Tas vēl neizskatās pēc derīgas publiskās atslēgas';

  @override
  String get walletsInvalidAddressHint =>
      'Tas vēl neizskatās pēc derīgas Bitcoin adreses';

  @override
  String get walletsOtherWaysToImport => 'Citi importēšanas veidi';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Ieslēdz Jade un atbloķē to ar PIN.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Pārliecinies, ka Bluetooth ir ieslēgts abās ierīcēs.';

  @override
  String get walletsFixKeepJadeClose => 'Turi Jade tuvu tālrunim.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Aizver Ledger Live datorā un tālrunī.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Atbloķē Ledger un atver Bitcoin lietotni.';

  @override
  String get walletsTryAgain => 'Mēģināt vēlreiz';

  @override
  String get walletsSupportedModels => 'Atbalstītie modeļi';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Savā $device eksportē maciņu failā (SD kartē vai krātuvē).';
  }

  @override
  String get walletsTapToImportFile => 'Pieskaries zemāk, lai importētu failu.';

  @override
  String get walletsTrackedAddress => 'Izsekota adrese';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Šim maciņam nav saglabātas atkopšanas frāzes.';

  @override
  String get walletsNoAddressStored => 'Šim maciņam nav saglabātas adreses.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Droši kopīgot. Ikviens, kam tā ir, var redzēt šī maciņa atlikumu un vēsturi, bet nevar tērēt.';

  @override
  String get walletsNoXpubStored => 'Šim maciņam nav saglabāta xpub.';

  @override
  String get walletsXpubSafeToShare =>
      'Droši kopīgot tikai skatīšanās lietotnēm. Nedod piekļuvi tērēšanai.';

  @override
  String get accountName => 'Konta nosaukums';

  @override
  String get walletsCheckingYourDevice => 'Pārbauda tavu ierīci…';

  @override
  String get walletsNotAvailableOnDevice => 'Šajā ierīcē nav pieejams.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Nav atkopšanas frāzes, ko pārvaldīt.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Tā vietā tu pierakstīsi 12 vārdu atkopšanas frāzi.';

  @override
  String get walletsShown12WordsWarning =>
      'Tev tiks parādīta 12 vārdu atkopšanas frāze. Ikviens, kam tā ir, var piekļūt tavam maciņam. Pieraksti to drošā vietā.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Kopīgo savu kodu un nopelni līdz $rate no tā, ko Kute nopelna no tevis uzaicinātajiem draugiem.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Kopīgo savu kodu un nopelni daļu no tā, ko Kute nopelna no tevis uzaicinātajiem draugiem.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Es izmantoju Kute. Pievienojies ar manu saiti un saņem $discount atlaidi Kute maksām: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Es izmantoju Kute. Pievienojies ar manu saiti: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Es izmantoju Kute. Pievienojies ar manu kodu $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Es izmantoju Kute. Pievienojies ar manu kodu $code un saņem $discount atlaidi Kute maksām.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Apstiprini drauga uzaicinājumu, lai saņemtu $discount atlaidi Kute maksām.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Apstiprini drauga uzaicinājumu.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Ja tevi uzaicināja draugs, ievadi viņa kodu, lai saņemtu $discount atlaidi Kute maksām.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Ja tevi uzaicināja draugs, ievadi viņa kodu.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Uzaicini draugus un nopelni daļu no tā, ko Kute nopelna no viņiem.';

  @override
  String get accountCouldntLoadEarnData =>
      'Neizdevās ielādēt tavus Pelnīt datus';

  @override
  String get accountTryAgain => 'Mēģināt vēlreiz';

  @override
  String get accountCopyLink => 'Kopēt saiti';

  @override
  String get accountLinkCopied => 'Saite nokopēta';

  @override
  String get accountCodeCopied => 'Kods nokopēts';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Es izmantoju Kute. Pievienojies ar manu saiti un saņem $discount atlaidi Kute maksām: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Es izmantoju Kute. Pievienojies ar manu kodu $code un saņem $discount atlaidi Kute maksām.';
  }

  @override
  String get accountPendingPayout => 'Gaidāmā izmaksa';

  @override
  String get accountPaidToDate => 'Izmaksāts līdz šim';

  @override
  String get accountEarnings => 'Ienākumi';

  @override
  String get accountNotEnoughDataYet => 'Vēl nepietiek datu';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d.';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate, ja ir $count draugi';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Draugi saņem $discount atlaidi Kute maksām, kamēr viņi ir ar tevi.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Nopelni $rate no draugu maksām';
  }

  @override
  String referralHeroLine(String discount) {
    return 'Viņi saņem $discount atlaidi Kute maksām';
  }

  @override
  String get referralShareInvite => 'Kopīgot ielūgumu';

  @override
  String get referralFriendsJoined => 'Pievienojušies draugi';

  @override
  String get referralYourRate => 'Tava likme';

  @override
  String get referralTopRate => 'Tev ir augstākā likme';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count draugi',
      one: '1 draugs',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Kopīgo savu saiti';

  @override
  String get referralStepShareLine => 'Nosūti draugiem savu saiti vai kodu.';

  @override
  String get referralStepJoin => 'Viņi pievienojas un tirgojas';

  @override
  String referralStepEarn(String rate) {
    return 'Tu nopelni $rate no viņu maksām';
  }

  @override
  String get accountPayments => 'Maksājumi';

  @override
  String get accountYourFriends => 'Tavi draugi';

  @override
  String accountUserNumber(int number) {
    return 'Lietotājs #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Tev ir drauga kods?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Ievadi to, lai draugs saņemtu atzinību un tu saņemtu $discount atlaidi Kute maksām.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Ievadi to, lai draugs saņemtu atzinību.';

  @override
  String get accountCodeHint => 'KODS';

  @override
  String get accountApplyCode => 'Lietot kodu';

  @override
  String accountCodeApplied(String discount) {
    return 'Kods piemērots. Tagad tu saņem $discount atlaidi Kute maksām.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kods piemērots.';

  @override
  String get accountCodeDoesntExist => 'Šāds kods neeksistē.';

  @override
  String get accountFriendCodeAlreadySet => 'Tev jau ir iestatīts drauga kods.';

  @override
  String get accountCodeEntryClosed =>
      'Koda ievadīšana tiek slēgta pēc 7 dienām.';

  @override
  String get accountCantUseOwnCode => 'Tu nevari izmantot savu kodu.';

  @override
  String get accountSomethingWentWrong =>
      'Kaut kas nogāja greizi. Mēģini vēlreiz.';

  @override
  String get accountFollowSystemTheme => 'Sekot sistēmas motīvam';

  @override
  String get accountThemeMatchesDevice => 'Motīvs atbilst tavai ierīcei';

  @override
  String get accountPreparingExport => 'Sagatavo eksportu...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Ielādē $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Maciņš $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Neizdevās sazināties ar $input. Pārbaudi resursdatoru un portu vai izvēlies iestatītu serveri.';
  }

  @override
  String get accountWallet => 'Maciņš';

  @override
  String get accountHardwareWallets => 'Aparatūras maciņi';

  @override
  String get accountWatchOnly => 'Tikai skatīšanai';

  @override
  String get accountOpenPositions => 'Atvērtās pozīcijas';

  @override
  String get accountSpendableBalance => 'Tērējamais atlikums';

  @override
  String get betCouldNotLoadTopic =>
      'Neizdevās ielādēt šo tēmu. Pavelc, lai mēģinātu vēlreiz.';

  @override
  String get betNoOpenMarketsInTopic => 'Šajā tēmā pašlaik nav atvērtu tirgu.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimālā summa ir $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limits';

  @override
  String get betLimitPrice => 'Limita cena';

  @override
  String betMarketPrice(String price) {
    return 'Tirgus $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Var izpildīties uzreiz par tavu vai labāku cenu. Neizpildītās daļas paliek sadaļā Atvērtie rīkojumi, līdz tās tiek izpildītas vai atceltas.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Veikt $amount limitu par $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Prognozēt $side par $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Prognozēt par $amount';
  }

  @override
  String get betPredictionPlaced => 'Prognoze veikta';

  @override
  String get betCouldNotPlacePrediction => 'Neizdevās veikt prognozi';

  @override
  String get betFundsSafeRetryOrClose =>
      'Tavi līdzekļi ir drošībā. Mēģini vēlreiz vai aizver. Nekas nav iestrēdzis.';

  @override
  String get betPlacingOrder => 'Veic rīkojumu';

  @override
  String get betSendingBitcoin => 'Sūta bitcoin';

  @override
  String get betContactingPolymarket => 'Sazinās ar Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Pārslēdzies uz tēriņu maciņu';

  @override
  String get betAddSpendingWallet => 'Pievieno tēriņu maciņu';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Prognozes tiek veiktas no tava tēriņu maciņa. Tavs pašreizējais konts ir tikai parakstīšanai un nevar veikt rīkojumus.';

  @override
  String get betNeedSpendingWallet =>
      'Lai veiktu prognozes, tev vajag tēriņu maciņu. Aparatūras, tikai skatīšanās un izsekotie konti nevar parakstīt rīkojumus.';

  @override
  String get betSwitchWallet => 'Mainīt maciņu';

  @override
  String get betCreateSpendingWallet => 'Izveidot tēriņu maciņu';

  @override
  String betYesPrice(String price) {
    return 'Jā $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nē $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Veic rīkojumu...';

  @override
  String get betCurrentValue => 'Pašreizējā vērtība';

  @override
  String betPercentChance(String percent) {
    return '$percent% iespēja';
  }

  @override
  String get betShares => 'Daļas';

  @override
  String get betInvested => 'Ieguldīts';

  @override
  String betEndsDate(String date) {
    return 'Beidzas $date';
  }

  @override
  String get betNoHistoryYet => 'Vēl nav vēstures';

  @override
  String get betClosingConditions => 'Noslēgšanas nosacījumi';

  @override
  String get betMarketCategory => 'Tirgus';

  @override
  String get betLiveUpper => 'TIEŠRAIDE';

  @override
  String get betVersus => 'pret';

  @override
  String get betEndsIn => 'Beidzas pēc';

  @override
  String get betYesChance => 'Iespēja “Jā”';

  @override
  String get betAwaitingLiquidity => 'Vēl nav atvērts';

  @override
  String get betNoPricesYet => 'Vēl nav cenu';

  @override
  String get betTapMarketToPredict => 'Pieskaries tirgum, lai prognozētu';

  @override
  String get betMarketsSuffix => 'tirgi';

  @override
  String get betNo => 'Nē';

  @override
  String get betDraw => 'Neizšķirts';

  @override
  String get bet24hVolume => '24 h apjoms';

  @override
  String get betTotalVolume => 'Kopējais apjoms';

  @override
  String get betLiquidity => 'Likviditāte';

  @override
  String get betMarketInfo => 'Tirgus informācija';

  @override
  String get betLivestream => 'Tiešraide';

  @override
  String get betAbout => 'Par';

  @override
  String get betResolution => 'Noslēgums';

  @override
  String get betMarketCreated => 'Tirgus izveidots';

  @override
  String get betTradingIsOpen => 'Tirdzniecība ir atvērta';

  @override
  String get betTradingActive => 'Tirdzniecība aktīva';

  @override
  String get betBuyAndSellShares => 'Pērc un pārdod daļas';

  @override
  String get betMarketCloses => 'Tirgus slēdzas';

  @override
  String get betDateTbd => 'Datums tiks precizēts';

  @override
  String get betWinnersPaid => 'Uzvarētājiem izmaksā \$1.00 par daļu';

  @override
  String get betGroupMoneyline => 'Uzvarētājs';

  @override
  String get betGroupSpread => 'Handikaps';

  @override
  String get betGroupTotals => 'Virs/zem';

  @override
  String get betGroupProps => 'Citas prognozes';

  @override
  String get betGroupOther => 'Citi';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limita pārdošana iesniegta par $price. Neizpildītās daļas seko sadaļā Atvērtie rīkojumi.';
  }

  @override
  String get betPositionSold => 'Pozīcija pārdota';

  @override
  String get betCouldNotSell => 'Neizdevās pārdot';

  @override
  String get betSharesSafeRetryOrClose =>
      'Tavas daļas ir drošībā. Mēģini vēlreiz vai aizver. Nekas nav iestrēdzis.';

  @override
  String get betSellAt => 'Pārdot par';

  @override
  String betSharesCount(String count) {
    return '$count daļas';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Vid. $avg  ·  Tagad $now';
  }

  @override
  String get betSellingEllipsis => 'Pārdod...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Pārdot par $price · limits';
  }

  @override
  String get betPlaceLimit => 'Iestatīt limita cenu';

  @override
  String get sellNow => 'Pārdot tagad';

  @override
  String get betPositionCleared => 'Pozīcija notīrīta';

  @override
  String get predictDustSellError =>
      'Šo iznākumu vairs neviens nepērk. Tā cena faktiski ir \$0, tāpēc šīs daļas nevar pārdot. Kad tirgus noslēgsies, pozīciju varēsi notīrīt.';

  @override
  String get betAlreadyClaimedRefreshing => 'Jau saņemts. Atsvaidzina…';

  @override
  String get betClaimNothingHeld =>
      'Jau pārdots vai saņemts. Par šo prognozi vairs nav ko saņemt.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket vēl reģistrē šo rezultātu. Tavi $amount būs gatavi saņemšanai pēc dažām minūtēm.';
  }

  @override
  String get betNoPayout => 'Nav izmaksas';

  @override
  String betClaimAmount(String amount) {
    return 'Saņemt $amount';
  }

  @override
  String get betClearPosition => 'Notīrīt pozīciju';

  @override
  String get betOpenOrders => 'Atvērtie rīkojumi';

  @override
  String get betLoadingEllipsis => 'Ielādē…';

  @override
  String get betNoRestingOrders =>
      'Nav gaidošu rīkojumu.\nŠeit parādās tavi limita rīkojumi.';

  @override
  String get betCouldNotCancel => 'Neizdevās atcelt. Mēģini vēlreiz.';

  @override
  String get betBuyUpper => 'PIRKT';

  @override
  String get betSellUpper => 'PĀRDOT';

  @override
  String get betOrder => 'Rīkojums';

  @override
  String get betLimitPending => 'Limits · gaida';

  @override
  String betExecutesAt(String price) {
    return 'Izpildās par $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Pērk, kad cena nokrītas līdz $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Pērk, kad cena sasniedz $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Pārdod, kad cena paceļas līdz $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Pārdod, kad cena sasniedz $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Pirkt $count daļas · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Pārdot $count daļas · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent% izpildīts, daļēji saskaņots';
  }

  @override
  String get betRestingBuyNote =>
      'Gaida rīkojumu grāmatā. Tavās pozīcijās tas parādīsies tikai pēc izpildes.';

  @override
  String get betRestingSellNote =>
      'Gaida rīkojumu grāmatā. Tavas daļas paliek rezervētas līdz izpildei.';

  @override
  String get betRoutingToBitcoinWallet => 'Novirza uz tavu Bitcoin maciņu…';

  @override
  String betEndsCountdown(String time) {
    return 'BEIDZAS $time';
  }

  @override
  String get depositToPickerTitle => 'Iemaksāt uz';

  @override
  String get depositPickHowYouWantToPay => 'Izvēlies, kā vēlies maksāt.';

  @override
  String get homeNavConversionStarted => 'Konvertēšana sākta';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin, Lightning vai Spark adrese';

  @override
  String get sendAutoSwapFromBitcoin => 'No tava Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adrese nav atpazīta';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Lai turpinātu, izvēlies tīklu sarakstā';

  @override
  String get sendOtherCrypto => 'Cita kriptovalūta';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Kur jānonāk naudai?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Sagatavošanas laikā maciņš mainījās. Pieskaries Mēģināt vēlreiz, lai sagatavotu no jauna pašreizējam maciņam.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Šī summa ir zem tīkla minimuma on-chain darījumam. Mēģini lielāku summu vai izvēlies zemāku maksu.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Atlikums nesedz summu kopā ar tīkla maksu. Samazini summu vai pieskaries 100%, lai nosūtītu visu.';

  @override
  String get sendFeeChangedTryAgain =>
      'Kopš pārskatīšanas tīkla maksa ir mainījusies. Nekas neatstāja tavu maciņu. Mēģini vēlreiz, lai redzētu jauno summu.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Galamērķa adrese nav derīga.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Šis maciņš sūta on-chain Bitcoin. Lai maksātu ar Lightning, pārslēdzies uz tēriņu maciņu.';

  @override
  String get sendFromPickerTitle => 'Sūtīt no';

  @override
  String get sendHowMuchBitcoin => 'Cik daudz Bitcoin?';

  @override
  String get sendHowMuch => 'Cik daudz?';

  @override
  String get sendWhereShouldItLand => 'Kur tam jānonāk?';

  @override
  String get sendReview => 'Pārskatīt';

  @override
  String get sendConfirmTheDetails => 'Apstiprini detaļas.';

  @override
  String get sendSign => 'Parakstīt';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Paraksti darījumu savā ierīcē.';

  @override
  String get sendCalculatingEllipsis => 'Aprēķina…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Aktuālā cena · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Aktuālā cena · $provider · maksa $fee';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Pieejams · $balance';
  }

  @override
  String get sendEstimatedTime => 'Aptuvenais laiks';

  @override
  String get sendNetworkSpeed => 'Tīkla ātrums';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Vajag ₿$needed · ir ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Summa ir pārāk maza on-chain sūtīšanai. Palielini summu.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Summa ir zem tīkla minimuma. Palielini summu.';

  @override
  String get sendDestinationAddressIsInvalid => 'Galamērķa adrese nav derīga.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Maršrutēšanas maksa';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Šis maksājuma pieprasījums atbalsta tikai Lightning. Lai samaksātu, pārslēdzies uz maciņu ar Lightning.';

  @override
  String get sendPasteBitcoinAddress => 'Ielīmē Bitcoin adresi';

  @override
  String get sendPasteAddressOrLightning => 'Ielīmē adresi vai @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Šis maciņš sūta on-chain Bitcoin. Lai maksātu ar Lightning, pārslēdzies uz tēriņu maciņu.';

  @override
  String get sendSendingEllipsis => 'Sūta…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Līdzekļi uzreiz atstāj tavu maciņu';

  @override
  String get sendBuildingUnsignedTransaction => 'Veido neparakstītu darījumu…';

  @override
  String get sendCouldntPrepareTheTransaction => 'Neizdevās sagatavot darījumu';

  @override
  String get sendUnknownError => 'Nezināma kļūda';

  @override
  String get sendSendFailed => 'Sūtīšana neizdevās';

  @override
  String get sendReadyToSend => 'Gatavs sūtīšanai';

  @override
  String get sendSteps => 'Soļi';

  @override
  String get sendProgress => 'Progress';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Neaizver lietotni, kamēr tas tiek pabeigts.';

  @override
  String get activityTracked => 'Izsekots';

  @override
  String get activitySignerDevices => 'Parakstītāja ierīces';

  @override
  String get activityNoAccountsMatchAction =>
      'Šai darbībai neatbilst neviens konts.';

  @override
  String get activityUtxos => 'Monētas';

  @override
  String get activityBitcoinWaiting => 'Bitcoin gaida';

  @override
  String get activityTapToAddToWallet => 'Pieskaries, lai pievienotu maciņam';

  @override
  String get activityDepositWaiting => 'Iemaksa gaida';

  @override
  String get activityTapToAddToBalance =>
      'Pieskaries, lai pievienotu to atlikumam';

  @override
  String get activityAddingToBalance => 'Tiek pievienota atlikumam…';

  @override
  String depositStatusConfirming(String current) {
    return 'Tiek apstiprināta · $current no 3';
  }

  @override
  String get depositStatusWaitingFee => 'Gaida zemāku maksu';

  @override
  String get depositStatusFailed => 'Vēl neizdevās pievienot';

  @override
  String get depositAutoAfterConfirmations =>
      'Tiek pievienots automātiski, bieži dažu minūšu laikā un vēlākais pēc 3 apstiprinājumiem. No pirmā apstiprinājuma, iespējams, varēsi to saņemt ātrāk par maksu.';

  @override
  String get activityClaimNowAvailable => 'Var saņemt tagad';

  @override
  String get depositReasonFeeHigh =>
      'Pievienošanas maksa šobrīd ir neparasti augsta. Tā tiks pievienota automātiski, kad maksa samazināsies, vai vari to saņemt tagad.';

  @override
  String get depositReasonFailed => 'Vēl neizdevās pievienot. Mēģini vēlreiz.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Saņemt tagad · maksa $fee';
  }

  @override
  String get depositFeeToClaimNow => 'Maksa par saņemšanu tagad';

  @override
  String get depositWaitForLowerFee => 'Gaidīt zemāku maksu';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount gaida pievienošanu atlikumam';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Apstiprini maksu līdz $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Neizdevās pievienot tavu bitcoin';

  @override
  String get activityAddToWallet => 'Pievienot maciņam';

  @override
  String get activityArriving => 'Pienāk';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current no 3 apstiprinājumiem';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current no 3 apstiprinājumiem. Tavs bitcoin būs lietojams pēc trešā, bieži vien ātrāk.';
  }

  @override
  String get activityFeeLimit => 'Maksas limits';

  @override
  String activityUpToAmount(String amount) {
    return 'Līdz $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Tiek noteikta, kad pievieno';

  @override
  String get activityBitcoinAdded => 'Bitcoin pievienots tavam maciņam';

  @override
  String get activityBitcoinAddedPending =>
      'Var paiet dažas minūtes, līdz tas parādās atlikumā.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Lai pievienotu šo bitcoin, vajag tīkla maksu $amount, kas pārsniedz tavu limitu. Paaugstini limitu sadaļā Papildu un mēģini vēlreiz.';
  }

  @override
  String get receiveMoreOptions => 'Vairāk iespēju';

  @override
  String get investingTrailingStop => 'Slīdošais stop';

  @override
  String get receiveCreateRequest => 'Izveidot pieprasījumu';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Sūti USDC tīklā Polygon. Pēc saņemšanas tas tiek konvertēts uz bitcoin.';

  @override
  String get receiveSendUsdcOnPolygon => 'Sūti USDC tīklā Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Tiek pieņemts arī pārnestais USDC (USDC.e).';

  @override
  String get activityChangeOutput => 'Atlikums';

  @override
  String get activityNetworkFee => 'Tīkla maksa';

  @override
  String get activityOtherOutputs => 'Citi';

  @override
  String get activityNeedsAttention => 'Nepieciešama uzmanība';

  @override
  String get activityStatusCode => 'Statusa kods';

  @override
  String get activityNoLongerTracked => 'Vairs netiek izsekots';

  @override
  String get activityLegacyOrderNote =>
      'Kute vairs neatbalsta šo pakalpojuma sniedzēju, tāpēc šis pasūtījums netiek atjaunināts. Detaļās redzams pēdējais statuss, ko Kute redzēja.';

  @override
  String get activityTrackExchange => 'Sekot šai maiņai';

  @override
  String get activityViewOnBlockchain => 'Skatīt blokķēdē';

  @override
  String get searchIdlePrompt => 'Meklē darījumus, Prognozes un Investēšanu';

  @override
  String get searchInvestingMarket => 'Investēšanas tirgus';

  @override
  String get searchCryptoMarkets => 'Kriptovalūtu tirgi';

  @override
  String get activitySender => 'Sūtītājs';

  @override
  String get depositAddFailed =>
      'Neizdevās pievienot šo bitcoin tavam maciņam. Mēģini vēlreiz.';

  @override
  String get receiveRequestFailed =>
      'Neizdevās izveidot maksājuma pieprasījumu. Mēģini vēlreiz.';

  @override
  String get receiveDepositAddressFailed =>
      'Neizdevās izveidot iemaksas adresi. Mēģini vēlreiz.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Citas monētas var pienākt tikai tavā tēriņu maciņā. Pārslēdzies uz to un mēģini vēlreiz.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Šī monēta un tīkls vēl nav pieejami iemaksām. Izvēlies citu.';

  @override
  String get activityStables => 'Stabilās';

  @override
  String get activityBitcoinWallet => 'Bitcoin maciņš';

  @override
  String get activityNoBalancesYet => 'Vēl nav atlikumu';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monētas',
      one: '$count monēta',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'tiešā līnija';

  @override
  String get activityToday => 'Šodien';

  @override
  String get activityYesterday => 'Vakar';

  @override
  String activityRowBought(String name) {
    return 'Nopirkts · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Pārdots · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Uzvarēts · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Zaudēts · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Prognoze · $name';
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
    return 'Samazināts · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvidēts · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'uz: $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'no: $name';
  }

  @override
  String get activityRowDeposit => 'Iemaksa';

  @override
  String get activityRowWithdraw => 'Izmaksa';

  @override
  String get activityNoTransactionsYet => 'Vēl nav darījumu';

  @override
  String get activityDollar => 'Dolārs';

  @override
  String get activityBlock => 'Bloks';

  @override
  String get activityTxHash => 'Tx hešs';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Gaida iemaksu';

  @override
  String get activityDepositReceived => 'Iemaksa saņemta';

  @override
  String get activityApproved => 'Apstiprināts';

  @override
  String get activityProcessingEllipsis => 'Apstrādā…';

  @override
  String get usdAccountTab => 'Dolāri';

  @override
  String activityFromAmount(String amount) {
    return 'no $amount';
  }

  @override
  String get activityUnclaimed => 'Nesaņemts';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Tavs maciņš';

  @override
  String get activityReference => 'Atsauce';

  @override
  String get activityDepositNetwork => 'Iemaksas tīkls';

  @override
  String get activityReceiveNetwork => 'Saņemšanas tīkls';

  @override
  String get activityWithdrawalAddress => 'Izņemšanas adrese';

  @override
  String get activityExchangeId => 'Maiņas ID';

  @override
  String get activityInvoicePaidByCashApp => 'Rēķinu apmaksāja Cash App';

  @override
  String get activityDeliveredTo => 'Piegādāts uz';

  @override
  String get activityRefundAddress => 'Atmaksas adrese';

  @override
  String get predictionsCryptoMarkets => 'Kriptovalūtu tirgi';

  @override
  String get activitySettling => 'Norēķinās';

  @override
  String get activitySettled => 'Norēķināts';

  @override
  String activityAmountProfit(String amount) {
    return '$amount peļņa';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount zaudējums';
  }

  @override
  String get activitySharesLowercase => 'daļas';

  @override
  String get activityTrade => 'Darījums';

  @override
  String get activityOutcome => 'Iznākums';

  @override
  String get activityBacked => 'Atbalstīts';

  @override
  String get activityProfit => 'Peļņa';

  @override
  String get activityLoss => 'Zaudējums';

  @override
  String get activityValueThen => 'Vērtība tad';

  @override
  String get activityChangeSince => 'Izmaiņa kopš';

  @override
  String get activityNerdData => 'Tehniskie dati';

  @override
  String activityInputIndex(String index) {
    return 'Ievade #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Izvade #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain iemaksa';

  @override
  String get predictOrderBookUnavailable => 'Rīkojumu grāmata nav pieejama';

  @override
  String predictTradeYes(String price) {
    return 'Pirkt Jā $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Pirkt Nē $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Ziņas';

  @override
  String get predictEndDate => 'Beigu datums';

  @override
  String get predictTbd => 'Tiks precizēts';

  @override
  String get predictPayoutPerShare => '\$1.00 / daļa';

  @override
  String get predictJustNow => 'tikko';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'pirms $minutes min';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'pirms $hours h';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'pirms $days d.';
  }

  @override
  String get predictNoCommentsYet => 'Vēl nav komentāru';

  @override
  String get predictAnonymousUser => 'Anonīms';

  @override
  String get betPlacedJustNow => 'veikta tikko';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'veikta pirms $minutes min';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'veikta pirms $hours h';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'veikta pirms $days d.';
  }

  @override
  String get polyChartBought => 'Nopirkts';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change pēdējās $span';
  }

  @override
  String get betTbd => 'Tiks precizēts';

  @override
  String get betClosed => 'Slēgts';

  @override
  String get betNow => 'Tagad';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Prognožu maciņš vēl nav gatavs. Mēģini vēlreiz pēc brīža.';

  @override
  String get homeNavPredictionsBalance => 'Prognožu atlikums';

  @override
  String get homeNavMasterFingerprint => 'Galvenais nospiedums';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Ielīmē sava aparatūras maciņa 8 rakstzīmju nospiedumu. To vari atrast ierīces iestatījumos vai identitātes izvēlnē.';

  @override
  String get homeNavDerivationPath => 'Atvasināšanas ceļš';

  @override
  String get homeNavEnter8HexCharacters => 'Ievadi 8 heksadecimālās rakstzīmes';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Jābūt tieši 8 heksadecimālām rakstzīmēm (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankas konts';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Prognozes šeit nav pieejamas';

  @override
  String get hwScanningForDevices => 'Meklē ierīces...';

  @override
  String get hwNoDevicesFound => 'Ierīces netika atrastas';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atrastas $count ierīces',
      one: 'Atrasta $count ierīce',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Meklē $brand ierīces...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return '$brand ierīces netika atrastas';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Pārliecinies, ka Jade ir ieslēgts un Bluetooth ir iespējots.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Pārliecinies, ka Ledger ir atbloķēts un Bluetooth ir iespējots.';

  @override
  String get hwJadeDevice => 'Jade ierīce';

  @override
  String get hwLedgerDevice => 'Ledger ierīce';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animēts';

  @override
  String get qrModeStatic => 'Statisks';

  @override
  String get qrSingleCode => 'Viens QR kods';

  @override
  String qrDensityBytes(int bytes) {
    return 'Blīvums: $bytes baiti';
  }

  @override
  String qrFrameCount(int count) {
    return 'QR kodi: $count';
  }

  @override
  String get milestones => 'Sasniegumi';

  @override
  String get milestoneFirstSatTitle => 'Tavs pirmais sat';

  @override
  String get milestoneFirstSatSubtitle => 'Tu saņēmi savu pirmo bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Tavs atlikums pārsniedza 100 000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Tavs atlikums pārsniedza 1 000 000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Pirmais Lightning maksājums';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Tu pirmo reizi samaksāji ar Lightning.';

  @override
  String get milestoneFirstSavingsDepositTitle => 'Pirmā iemaksa uzkrājumos';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Tu veici savu pirmo iemaksu uzkrājumos.';

  @override
  String get milestoneFirstPredictionTitle => 'Pirmā prognoze';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Tu veici savu pirmo prognozi.';

  @override
  String get milestoneFirstWinTitle => 'Pirmā uzvarētā prognoze';

  @override
  String get milestoneFirstWinSubtitle => 'Tava pirmā prognoze nesa izmaksu.';

  @override
  String get accountYourCode => 'Tavs kods';

  @override
  String get revealYourRecoveryPhrase => 'Parādīt atkopšanas frāzi';

  @override
  String get recoveryPhraseTitle => 'Atkopšanas frāze';

  @override
  String get writeTheseDown => 'Pieraksti tos';

  @override
  String wordsInOrderWarning(int count) {
    return '$count vārdi secībā. Ikviens, kam tie ir, kontrolē tavu maciņu.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Esmu pierakstījis savu atkopšanas frāzi.';

  @override
  String get selectWallet => 'Izvēlies maciņu';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Neizdevās ielādēt atkopšanas frāzi.';

  @override
  String get settingsSupportAndFeedback => 'Atbalsts un atsauksmes';

  @override
  String get settingsRateTheApp => 'Novērtē lietotni';

  @override
  String get settingsLeaveAReview => 'Atstāj atsauksmi';

  @override
  String get getHelpFromKuteTeam => 'Saņem palīdzību no Kute komandas';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Atbloķē ar Face ID vai Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Kopīgot lietojuma analītiku';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Palīdzi uzlabot Kute ar datiem par to, kā lieto lietotni';

  @override
  String get settingsPickLightOrDarkBelow => 'Zemāk izvēlies gaišo vai tumšo';

  @override
  String get settingsReferralProgram => 'Ieteikumu programma';

  @override
  String get hubReferrals => 'Ieteikumi';

  @override
  String get hubReferralsSubtitle => 'Uzaicini draugus';

  @override
  String get hubSupportSubtitle => 'Saņem palīdzību';

  @override
  String get hubSettingsSubtitle => 'Drošība un vēl';

  @override
  String get settingsEarnAShareOfFees =>
      'Nopelni daļu no tā, ko Kute nopelna no taviem draugiem';

  @override
  String get settingsExportTransactions => 'Eksportēt darījumus';

  @override
  String get settingsGeneratingReport => 'Veido atskaiti';

  @override
  String get settingsDone => 'Gatavs';

  @override
  String get autoLock => 'Automātiskā bloķēšana';

  @override
  String get autoLockImmediately => 'Uzreiz';

  @override
  String get autoLockAfterOneMinute => 'Pēc 1 minūtes';

  @override
  String get autoLockAfterFiveMinutes => 'Pēc 5 minūtēm';

  @override
  String get changePinEnterCurrent => 'Ievadi pašreizējo PIN';

  @override
  String get changePinCreateNew => 'Izveido 6 ciparu PIN';

  @override
  String get changePinConfirmNew => 'Apstiprini 6 ciparu PIN';

  @override
  String get settingsCustomElectrumNode => 'Pielāgots Bitcoin serveris';

  @override
  String get maximumClaimFee => 'Maksimālā saņemšanas maksa';

  @override
  String get maximumClaimFeeExplanation =>
      'Iestati, cik daudz sats šī saņemšana drīkst maksāt. Tas ir maksas limits, nevis apstiprināšanas ātrums. Ja vajadzīgā maksa ir augstāka, saņemšana tiks apturēta.';

  @override
  String get depositActionWalletChanged =>
      'Maciņš mainījās. Atver iemaksu vēlreiz, lai turpinātu.';

  @override
  String get depositActionBusy => 'Šai iemaksai jau notiek darbība.';

  @override
  String get depositActionWalletUnavailable =>
      'Maciņš nav gatavs. Atbloķē lietotni, pagaidi brīdi un mēģini vēlreiz.';

  @override
  String get depositActionInvalidDeposit =>
      'Šo iemaksu neizdevās nolasīt. Atsvaidzini un mēģini vēlreiz.';

  @override
  String get depositActionImmature => 'Šī iemaksa vēl gaida apstiprinājumus.';

  @override
  String get depositActionRefundInProgress =>
      'Šai iemaksai jau notiek atmaksa.';

  @override
  String get depositActionInvalidFee =>
      'Maksimālajai saņemšanas maksai jābūt lielākai par nulli un mazākai par iemaksu.';

  @override
  String get depositAlreadyReceived =>
      'Šī iemaksa jau ir saņemta. Atjaunina tavu atlikumu.';

  @override
  String get depositNoLongerPending =>
      'Šī iemaksa vairs negaida. Atsvaidzina tās statusu.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Ieteikts, pamatojoties uz pēdējo cenu $sats sats, ar nelielu rezervi.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Pēdējā saņemšanas cena bija $sats sats, kas iztērētu visu šo iemaksu. Vari pagaidīt zemākas maksas vai to atmaksāt.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Tava saņemšana, iespējams, ir iesniegta. Pārbauda iemaksas statusu.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin nosūtīts';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Saņēmējs: $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Maciņš dublēts';

  @override
  String get confirmationPinUpdated => 'PIN atjaunināts';

  @override
  String get confirmationWalletRecovered => 'Maciņš atgūts';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Nosūtīts uz $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Pārvietots uz $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Apmainīts pret $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Rīkojums izpildīts';

  @override
  String get confirmationWinningsClaimed => 'Laimests saņemts';

  @override
  String get guardQuoteRejected =>
      'Mēs nevarējām pārbaudīt šo pārskaitījumu, tāpēc nekas netika nosūtīts. Mēģini vēlreiz.';

  @override
  String get guardAmountTooSmall =>
      'Šajā pārskaitījumā maksās tiktu zaudēts pārāk daudz, tāpēc nekas netika nosūtīts. Mēģini lielāku summu.';

  @override
  String get guardQuoteExpired =>
      'Šī cena vairs nav spēkā. Pārbaudi atjaunināto summu un apstiprini vēlreiz.';

  @override
  String get guardDepositTermsRejected =>
      'Iemaksas Investēšanā šobrīd nav pieejamas. Nekas netika nosūtīts.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Šo izņemšanas adresi neizdevās pārbaudīt, tāpēc nekas netika izņemts.';

  @override
  String get investingAccountNotReady =>
      'Tavs Investēšanas konts vēl nav gatavs. Vienreiz atver Investēšanu un mēģini vēlreiz.';

  @override
  String get invalidRecipientNothingSent =>
      'Nederīga saņēmēja adrese. Nekas netika nosūtīts.';

  @override
  String get walletSessionUnavailable =>
      'Šobrīd nevarējām pārbaudīt tavu maciņu, tāpēc nekas netika nosūtīts. Mēģini vēlreiz pēc brīža.';

  @override
  String get ledgerErrorLocked =>
      'Tavs Ledger ir bloķēts. Atbloķē to un mēģini vēlreiz.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Atver $app lietotni savā Ledger un mēģini vēlreiz.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Instalē $app lietotni savā Ledger ar Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Atjaunini $app lietotni savā Ledger ar Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Tu noraidīji pieprasījumu savā Ledger. Nekas netika nosūtīts.';

  @override
  String get ledgerErrorDataRejected =>
      'Tavs Ledger noraidīja šos datus. Pārbaudi maciņa adreses veidu vai lietotnes iestatījumus savā Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Šis pieprasījums ir pārāk liels tavam Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Tavs Ledger atvienojās pirms apstiprināšanas. Nekas netika nosūtīts.';

  @override
  String get ledgerErrorWrongDevice => 'Šis Ledger neatbilst šim kontam.';

  @override
  String get ledgerErrorWrongSigner =>
      'Paraksts no tava Ledger neatbilst šim kontam. Nekas netika nosūtīts.';

  @override
  String get ledgerErrorTimeout =>
      'Tavs Ledger laikus neatbildēja. Mēģini vēlreiz.';

  @override
  String get ledgerErrorBusy =>
      'Tavs Ledger vēl apstrādā citu pieprasījumu. Vispirms pabeidz to.';

  @override
  String get ledgerErrorPermission =>
      'Iestatījumos atļauj Kute piekļuvi Bluetooth, lai savienotu Ledger.';

  @override
  String get ledgerErrorUnknown =>
      'Ar tavu Ledger kaut kas nogāja greizi. Mēģini vēlreiz.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Ar tavu Ledger kaut kas nogāja greizi (kods $code). Mēģini vēlreiz.';
  }

  @override
  String get ledgerTransportLabel => 'Savienot ar';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Pārliecinies, ka Ledger ir atbloķēts un pievienots ar USB kabeli.';

  @override
  String get ledgerVenueIconsLabel => 'Darbojas ar Hyperliquid un Polymarket';

  @override
  String get ledgerConnectTitle => 'Savienot Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investēšana';

  @override
  String get ledgerTabInvestingSemantics => 'Investēšana, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Prognozes';

  @override
  String get ledgerTabPredictionsSemantics => 'Prognozes, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Izmantot šo Ledger investēšanai';

  @override
  String get ledgerPartialLoad => 'Dažus atlikumus neizdevās ielādēt';

  @override
  String get ledgerRetry => 'Mēģināt vēlreiz';

  @override
  String get ledgerBalanceUnavailable => 'Nav pieejams';

  @override
  String get ledgerInvestCta => 'Savieno Ledger, lai investētu';

  @override
  String get ledgerSetupTurnOnCta => 'Ieslēgt investēšanu';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investēšana ieslēgta';

  @override
  String get ledgerSetupBodyPlain =>
      'Tavs Ledger var glabāt arī tavus Investēšanas un Prognožu kontus. Apstiprini to vienreiz ierīcē. Pēc tam katrai investīcijai un prognozei būs vajadzīgs tavs apstiprinājums tajā.';

  @override
  String get ledgerSetupStepCheck => 'Pārbaudīt šo Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Apstiprināt Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Vienreiz apstiprini savā Ledger, lai šeit redzētu Investēšanu un Prognozes. Katrai darbībai joprojām vajag tavu apstiprinājumu ierīcē.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Vispirms ieslēdz investēšanu šim Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Pārvieto naudu starp naudas atlikumu un investēšanas atlikumu.';

  @override
  String get ledgerTransferToInvesting => 'Uz investēšanas atlikumu';

  @override
  String get ledgerTransferToCash => 'Uz naudas atlikumu';

  @override
  String get ledgerHlCash => 'Nauda';

  @override
  String get ledgerHlInvestingBalance => 'Investēšanas atlikums';

  @override
  String get ledgerActivityMergedShares => 'Apvienotas daļas';

  @override
  String get ledgerActivitySplitShares => 'Sadalītas daļas';

  @override
  String get ledgerFeeFree => 'Bez maksas';

  @override
  String get ledgerFeeRelayerNote =>
      'Kute starpnieks maksā Polygon tīkla maksu. No šīs summas nekas netiek ieturēts.';

  @override
  String get ledgerHowThisWorks => 'Kā tas darbojas';

  @override
  String get ledgerFundIntroLine =>
      'Tu apstiprini divreiz savā Ledger. Līdzekļi ir gatavi pēc tīkla apstiprinājuma, parasti stundas laikā.';

  @override
  String get ledgerPmFundIntroLine =>
      'Tu apstiprini divreiz savā Ledger tagad un vēl vienu reizi, kad bitcoin pienāk.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Tu apstiprini saņemšanas adresi un izņemšanu savā Ledger. Bitcoin pienāk pēc tīkla apstiprinājuma.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Apstiprini savu Bitcoin saņemšanas adresi un izņemšanu savā Ledger. Naudas pārvietošanai no investēšanas atlikuma var būt vajadzīgs vēl viens apstiprinājums.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin pienāk tavā Ledger pēc tīkla apstiprinājuma.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Nauda nonāk kā naudas atlikums tavā Investēšanas kontā. Tās pārvietošana uz investēšanas atlikumu ir atsevišķs solis.';

  @override
  String get ledgerArrivesAfterNetwork => 'Pienāk pēc tīkla apstiprinājuma.';

  @override
  String get ledgerSubmitPendingPlain => 'Nosūtīts. Mēs to vēl apstiprinām.';

  @override
  String get ledgerFundReviewProvider => 'Pakalpojuma sniedzējs';

  @override
  String get ledgerPmFundGasTitlePlain => 'Tīkla maksas ir segtas';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute maksā tīkla maksu par šo soli. Konvertēšanas maksa ir redzama cenas piedāvājumā pirms apstiprināšanas.';

  @override
  String get ledgerPmFundSheetGasPlain => 'Kute maksā tīkla maksu par šo soli.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin pienāk pēc tīkla apstiprinājuma. Tas var aizņemt līdz stundai.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Nosūtīts. Pienāk pēc tīkla apstiprinājuma.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger kods $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Papildu';

  @override
  String get ledgerActivityEmpty => 'Vēl nav aktivitātes';

  @override
  String get ledgerSetupStepSave => 'Saglabāt kontu';

  @override
  String get ledgerSetupCompareAddress =>
      'Salīdzini šo adresi ar to, kas redzama Ledger ekrānā. Apstiprini ierīcē tikai tad, ja tās sakrīt.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin pārbaudes pirms un pēc apstiprina, ka abus kontus glabā viens un tas pats Ledger ar to pašu paroles frāzi.';

  @override
  String get ledgerFundBalanceLabel => 'Atlikums';

  @override
  String get ledgerPositionsTitle => 'Pozīcijas';

  @override
  String get ledgerInvestingEmpty => 'Vēl nav investīciju';

  @override
  String get ledgerSideBuy => 'Pirkt';

  @override
  String get ledgerSideSell => 'Pārdot';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size par $price';
  }

  @override
  String get ledgerClaimCta => 'Savieno Ledger, lai saņemtu';

  @override
  String get ledgerSellCta => 'Savieno Ledger, lai pārdotu';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Šis Prognožu konts Kute vēl netiek atbalstīts. Tu to vari redzēt šeit, bet nevari ar to rīkoties.';

  @override
  String get ledgerPmClaimable => 'Gatavs saņemšanai';

  @override
  String get polyAwaitingResult => 'Beidzies · Rezultāts pēc dažām minūtēm';

  @override
  String get polyAwaitingWon => 'Tu uzvarēji';

  @override
  String get polyAwaitingLost => 'Beidzies · Zaudēts';

  @override
  String get polyAwaitingResultSoon => 'Beidzies · Gaida rezultātu';

  @override
  String get polyAwaitingWonSoon => 'Tu uzvarēji';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Beidzies · Rezultāts aptuveni pēc $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Beidzies · Rezultāts aptuveni pēc $hours h';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Beidzies · Rezultāts mazāk nekā pēc minūtes';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Tu uzvarēji · Saņemšanai gatavs aptuveni pēc $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Tu uzvarēji · Saņemšanai gatavs aptuveni pēc $hours h';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Tu uzvarēji · Saņemšanai gatavs mazāk nekā pēc minūtes';

  @override
  String get ledgerSetupTitle => 'Investē ar savu Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Mēģināt vēlreiz';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Paturēt tikai Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Savienojas ar tavu Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp =>
      'Atver Bitcoin lietotni savā Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Pārbauda kontu';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Atver Ethereum lietotni savā Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Pārbaudi adresi savā Ledger un apstiprini';

  @override
  String get ledgerSetupStepSaving => 'Saglabā';

  @override
  String get ledgerAppAuthReason =>
      'Apstiprini, ka tas esi tu, lai apstiprinātu ar Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Savieno savu Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Izvēlies, kā Ledger savienojas ar šo tālruni.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB kabelis';

  @override
  String get ledgerApprovalScanningTitle => 'Meklē tavu Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Ieslēdz Ledger, atbloķē to un turi tuvu tālrunim.';

  @override
  String get ledgerApprovalNoDevices => 'Ledger vēl nav atrasts';

  @override
  String get ledgerApprovalScanAgain => 'Meklēt vēlreiz';

  @override
  String get ledgerApprovalConnectingTitle => 'Savienojas';

  @override
  String get ledgerApprovalConnectingBody => 'Turi Ledger atbloķētu un tuvumā.';

  @override
  String get ledgerUnlockStep => 'Atbloķē savu Ledger';

  @override
  String get ledgerUnlockStepBody =>
      'Ievadi PIN savā Ledger un pieskaries Mēģināt vēlreiz.';

  @override
  String get ledgerOpenAppStep => 'Atver Ethereum lietotni savā Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Apstiprini savā Ledger, ja tas prasa atvērt lietotni.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Atver Ethereum lietotni savā Ledger un pieskaries Mēģināt vēlreiz.';

  @override
  String get ledgerInstallAppStep =>
      'Instalē Ethereum lietotni savā Ledger ar Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Atjaunini Ethereum lietotni savā Ledger ar Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Kad tas ir izdarīts, pieskaries Mēģināt vēlreiz.';

  @override
  String get ledgerCheckingAccountStep => 'Pārbauda kontu';

  @override
  String get ledgerCheckingAccountBody =>
      'Pārliecinās, ka šis Ledger atbilst šim kontam.';

  @override
  String get ledgerReviewTitle => 'Pārskatīt';

  @override
  String get ledgerReviewBody =>
      'Pārbaudi detaļas. Nekas nenotiek, kamēr neapstiprini savā Ledger.';

  @override
  String get ledgerReadableNote =>
      'Tavs Ledger rāda šīs detaļas. Pirms apstiprināšanas pārbaudi, vai tās sakrīt.';

  @override
  String get ledgerOpaqueNote =>
      'Tavs Ledger rāda kodu, nevis detaļas. Pirms apstiprināšanas pārbaudi detaļas šeit.';

  @override
  String get ledgerApproveStep => 'Apstiprināt Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Pārbaudi pieprasījumu savā Ledger un apstiprini to tur.';

  @override
  String get ledgerSubmittingStep => 'Iesniedz';

  @override
  String get ledgerSubmittingBody =>
      'Tavs Ledger apstiprināja. Tagad sūta pieprasījumu.';

  @override
  String get ledgerPendingStatus => 'Iesniegts. Gaida apstiprinājumu.';

  @override
  String get ledgerPendingBody =>
      'Vari šo aizvērt. Mēs turpinām pārbaudīt un nekad nesūtīsim to divreiz.';

  @override
  String get ledgerCheckStatus => 'Pārbaudīt statusu';

  @override
  String get ledgerApprovalFailedTitle => 'Nav pabeigts';

  @override
  String get ledgerApproveAgain => 'Apstiprināt vēlreiz';

  @override
  String get ledgerApprovalClose => 'Aizvērt';

  @override
  String get ledgerRejectedAfterSignature =>
      'Tu noraidīji pieprasījumu savā Ledger. Pirms mēģini vēlreiz, pārbaudi savu aktivitāti.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Tavs Ledger atvienojās pēc apstiprināšanas. Pirms mēģini vēlreiz, pārbaudi savu aktivitāti.';

  @override
  String get ledgerErrorCheckActivity =>
      'Pēc Ledger apstiprinājuma kaut kas nogāja greizi. Pirms mēģini vēlreiz, pārbaudi savu aktivitāti.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Apstiprini, ka tas esi tu, lai turpinātu.';

  @override
  String get ledgerErrorActionBlocked =>
      'Šī darbība Ledger kontiem vēl nav pieejama.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investēšana ir ierobežota reģionā, kurā, šķiet, atrodas tavs interneta savienojums. Ja tu neesi tur, pārbaudi VPN iestatījumus.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investēšana īslaicīgi nav pieejama. Mēģini vēlāk.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Šis prognožu konts Kute vēl netiek atbalstīts.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Detaļas mainījās. Pirms apstiprināšanas pārskati tās vēlreiz.';

  @override
  String get ledgerErrorNonceRejected =>
      'Pieprasījuma derīgums beidzās, pirms tas tika pieņemts. Apstiprini vēlreiz, lai mēģinātu atkal.';

  @override
  String get ledgerErrorVenueRejected =>
      'Pieprasījums netika pieņemts. Tavā kontā nekas nemainījās.';

  @override
  String get ledgerPriceUnavailable => 'Cena nav pieejama';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Pieejams: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Darbība';

  @override
  String get ledgerSummaryAmount => 'Summa';

  @override
  String get ledgerSummaryMarket => 'Tirgus';

  @override
  String get ledgerSummaryOutcome => 'Iznākums';

  @override
  String get ledgerSummaryShares => 'Daļas';

  @override
  String get ledgerSummaryMinProceeds => 'Tu saņem vismaz';

  @override
  String get ledgerSummaryDestination => 'Galamērķis';

  @override
  String get ledgerSummaryFrom => 'No';

  @override
  String get ledgerSummaryTo => 'Uz';

  @override
  String get ledgerSummarySide => 'Puse';

  @override
  String get ledgerSummarySize => 'Apjoms';

  @override
  String get ledgerSummaryLeverage => 'Svira';

  @override
  String get ledgerSummaryPriceType => 'Cena';

  @override
  String get ledgerSummaryLimitPrice => 'Sliktākā cena';

  @override
  String get ledgerSummaryFeeRate => 'Maksas likme';

  @override
  String get ledgerSummaryBuilder => 'Maksas saņēmējs';

  @override
  String get ledgerSellSlippageNote =>
      'Pārdod tagad par labāko pieejamo cenu, ne vairāk kā 5% zem pašreizējā pirkšanas piedāvājuma.';

  @override
  String get ledgerSellTooSmall => 'Šī summa ir pārāk maza pārdošanai.';

  @override
  String get ledgerSold => 'Pārdots';

  @override
  String get ledgerClaimTitle => 'Saņemt laimestu';

  @override
  String get ledgerClaimSubtitle =>
      'Katra saņemšana tiek apstiprināta tavā Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Saņemšanas tiek apstiprinātas pa vienam tirgum.';

  @override
  String get ledgerClaimNotReady =>
      'Šis rezultāts vēl nav galīgs. Mēģini vēlāk.';

  @override
  String get ledgerClaimRowSubmitted => 'Iesniegts';

  @override
  String get ledgerClaimRowPending => 'Gaida';

  @override
  String get ledgerClaimSubmitted =>
      'Saņemšana iesniegta. Līdzekļi pienāk pēc tīkla apstiprinājuma.';

  @override
  String get ledgerWithdrawTitle => 'Izņemt uz Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Nosūta tavu prognožu naudu uz tavu Ledger Bitcoin kontu.';

  @override
  String get ledgerWithdrawDestination => 'Tavs Ledger Bitcoin konts';

  @override
  String get ledgerWithdrawCta => 'Savieno Ledger, lai izņemtu';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Vispirms padari šos līdzekļus izņemamus. Tas ir atsevišķs apstiprinājums tavā Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Padarīt līdzekļus izņemamus';

  @override
  String get ledgerWithdrawNotEnough =>
      'Šajā kontā nepietiek naudas šai summai.';

  @override
  String get ledgerUnwrapSummary => 'Padarīt līdzekļus izņemamus';

  @override
  String get ledgerUnwrapDone => 'Līdzekļi ir gatavi izņemšanai';

  @override
  String get ledgerTransferTitle => 'Pārvietot līdzekļus';

  @override
  String get ledgerMoveCta => 'Savieno Ledger, lai pārvietotu';

  @override
  String get ledgerTransferDone => 'Līdzekļi pārvietoti';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investēšana ar Ledger vēl nav pieejama. Tavs Ledger rādītu kodu, nevis detaļas, tāpēc pagaidām to neieslēdzam.';

  @override
  String get depositToTrade => 'Iemaksāt, lai investētu';

  @override
  String get depositToPredict => 'Iemaksāt, lai prognozētu';

  @override
  String slipDepositIncoming(String amount) {
    return 'Iemaksa ceļā · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Tava nauda ir ceļā. Poga atbloķēsies, kad tā pienāks.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Tavs otrs rīkojums vēl tiek iesniegts. Šo varēsi iesniegt, kad tas būs pabeigts.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Tava otra prognoze vēl tiek iesniegta. Šo varēsi iesniegt, kad tā būs pabeigta.';

  @override
  String get slipDepositAddMore => 'Pievienot vēl';

  @override
  String get slipDepositFailedNote =>
      'Tava iemaksa neizdevās. Vari iemaksāt vēlreiz.';

  @override
  String get ledgerOrderStepsNote =>
      'Tavs Ledger var prasīt līdz trim apstiprinājumiem: vienreizēju maksas apstiprinājumu, sviru un rīkojumu.';

  @override
  String get ledgerOrderMarketPrice => 'Tirgus';

  @override
  String get ledgerOrderTooSmall => 'Šī summa ir zem minimālā rīkojuma apjoma.';

  @override
  String get ledgerOrderFilled => 'Izpildīts';

  @override
  String get ledgerOrderPlaced => 'Rīkojums veikts';

  @override
  String get ledgerOrderCancelled => 'Rīkojums atcelts';

  @override
  String get ledgerCancelOrderSummary => 'Atcelt rīkojumu';

  @override
  String get ledgerCancelOrderCta => 'Savieno Ledger, lai atceltu';

  @override
  String get ledgerVerifyAddressTitle => 'Pārbaudi adresi savā Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Tavs bitcoin nonāk uz šo adresi kontā $name. Apstiprini savā Ledger tikai tad, ja tas rāda to pašu adresi.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Piegādes adrese';

  @override
  String get ledgerVerifyAddressButton => 'Pārbaudīt Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Pārbaudi savu Ledger. Apstiprini tikai tad, ja adrese sakrīt.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adrese tavā Ledger nesakrīt. Nekas netika nopirkts.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Šis Ledger konts nevar parādīt savu adresi. Nekas netika nopirkts.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Apstiprini adresi savā Ledger, lai pirktu ar Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Šis pārskaitījums šobrīd nav pieejams. Nekas netika nosūtīts.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Šī pārskaitījuma minimums ir $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Šī pārskaitījuma maksimums ir $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Šī summa ir zem šī pārskaitījuma minimuma.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Šī summa pārsniedz šī pārskaitījuma maksimumu.';

  @override
  String get routeAmountLiquidity =>
      'Šī summa šobrīd ir lielāka, nekā maršruts var pieņemt. Mēģini mazāku summu.';

  @override
  String get settlementExpiredNothingSent =>
      'Šīs cenas derīgums beidzās, pirms kaut kas tika nosūtīts. Nekas neatstāja tavu kontu.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Cenas derīgums beidzās, kamēr tu apstiprināji savā Ledger. Nekas netika nosūtīts. Pārskati jauno cenu un apstiprini vēlreiz.';

  @override
  String get settlementRegistering => 'Nosūtīts. Reģistrē tavu pārskaitījumu.';

  @override
  String get settlementFundingUnknownBody =>
      'Mēs nevarējām apstiprināt, vai tavs pārskaitījums tika nosūtīts. Mēs to pārbaudām un nesūtīsim vēlreiz.';

  @override
  String get withdrawalStillSettlingBody =>
      'Tava izņemšana ir nosūtīta un vēl tiek nokārtota. Mēs to izsekojam un nesūtīsim vēlreiz.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'Iepriekšējā izņemšana vēl tiek nokārtota, tāpēc nekas jauns netika nosūtīts. Mēģini vēlreiz, kad tā būs pabeigta.';

  @override
  String get settlementBlockedPending =>
      'Iepriekšējais pārskaitījums šajā maršrutā vēl tiek pārbaudīts. Mēģini vēlreiz, kad tas būs atrisināts.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Cena mainījās, pirms kaut kas tika nosūtīts. Nekas neatstāja tavu kontu. Apstiprini vēlreiz, lai turpinātu.';

  @override
  String get ledgerFundInvestingTitle => 'Pievienot Bitcoin Investēšanai';

  @override
  String get ledgerFundInvestingSubtitle => 'No tava Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Tavs Ledger lūgs apstiprināt $count reizes: vispirms atmaksas adresi, tad Bitcoin darījumu.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Līdzekļus nevar izmantot, kamēr Bitcoin tīkls nav apstiprinājis darījumu. Tas var aizņemt stundu vai ilgāk.';

  @override
  String get ledgerFundAmountLabel => 'Sūtāmā summa';

  @override
  String get ledgerFundConnectCta => 'Savieno Ledger, lai investētu';

  @override
  String get ledgerFundApproveCta => 'Apstiprināt Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Savieno Ledger un atver Bitcoin lietotni';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Pārbaudi atmaksas adresi savā Ledger un apstiprini to';

  @override
  String get ledgerFundStepQuote => 'Iegūst cenu';

  @override
  String get ledgerFundStepPrepare => 'Sagatavo darījumu';

  @override
  String get ledgerFundStepSign =>
      'Pārbaudi summu un adresi savā Ledger un apstiprini';

  @override
  String get ledgerFundStepBroadcast => 'Sūta uz Bitcoin tīklu';

  @override
  String get ledgerFundReviewRefund => 'Atmaksas adrese';

  @override
  String get ledgerFundReviewExpires => 'Cena derīga';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Pirms apstiprināšanas pārbaudi, vai adrese un summa tavā Ledger sakrīt ar šo ekrānu.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin nosūtīts';

  @override
  String get ledgerFundSentDetail => 'Gaida apstiprinājumus.';

  @override
  String get ledgerFundInvalidAmount => 'Ievadi derīgu summu.';

  @override
  String get ledgerFundGenericError =>
      'Kaut kas nogāja greizi. Nekas netika nosūtīts. Mēģini vēlreiz.';

  @override
  String get ledgerFundQuoteFailed =>
      'Neizdevās iegūt cenu. Nekas netika nosūtīts. Mēģini vēlreiz.';

  @override
  String get ledgerFundBuildFailed =>
      'Neizdevās sagatavot šo darījumu. Nekas netika nosūtīts.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Parakstītais darījums neatbilst tam, ko pārskatīji. Nekas netika nosūtīts.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adrese tavā Ledger neatbilst šim kontam. Nekas netika nosūtīts.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Pirms līdzekļu pārvietošanas ar šo Ledger importē to vēlreiz.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Šis pārskaitījums šobrīd nav pieejams. Nekas netika nosūtīts.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Mēs nevarējām apstiprināt, vai tas tika nosūtīts. Pirms mēģini vēlreiz, pārbaudi savu Ledger kontu.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Izņemt uz Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Izņemšana uz tavu Ledger vēl nav pieejama.';

  @override
  String get ledgerWithdrawAmountLabel => 'Izņemamā summa';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Tavu atlikumu neizdevās ielādēt.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Tas ir vairāk, nekā tev ir pieejams.';

  @override
  String get ledgerWithdrawConnectCta => 'Savieno Ledger, lai izņemtu';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Pārbaudi saņemšanas adresi savā Ledger un apstiprini to';

  @override
  String get ledgerWithdrawStepSend => 'Apstiprini pārskaitījumu savā Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Tu izņem';

  @override
  String get ledgerWithdrawReviewReceive => 'Tu saņem aptuveni';

  @override
  String get ledgerWithdrawReviewTo => 'Uz tavu Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Izņemšana nosūtīta';

  @override
  String get ledgerPmFundExplainerTitle => 'Pievienot bitcoin Prognozēm';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Pirms sāc, lūk, kā tas darbojas ar tavu Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apstiprinājumi tavā Ledger',
      one: '$count apstiprinājums tavā Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Vispirms tu apstiprini bitcoin darījumu. Kad tas pienāk, tu apstiprini vēlreiz, lai līdzekļi kļūtu pieejami.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin vajag apstiprinājumus';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Tavs bitcoin pienāk pēc tīkla apstiprinājuma. Parasti tas aizņem 10 līdz 60 minūtes.';

  @override
  String get ledgerPmFundUnavailableTitle => 'Līdzekļi nav lietojami uzreiz';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Kamēr tu tos nepadari pieejamus savā Ledger, līdzekļus nevar izmantot prognozēm.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Izveidot manu prognožu kontu';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Šim Ledger vēl nav prognožu konta. Kute izveido kontu, kas piesaistīts tavam Ledger. Apstiprinājums vai maksa nav vajadzīga.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Atzīmē lodziņu augstāk, lai turpinātu.';

  @override
  String get ledgerPmExplainerContinue => 'Turpināt';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Izņemt uz tavu Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Tava pieejamā nauda tiek konvertēta uz bitcoin un nosūtīta uz Ledger adresi, ko apstiprini ierīcē.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Izņemšana uz tavu Ledger vēl nav pieejama.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Atvērtās prognozes paliek savā vietā';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Izņemt var tikai pieejamo naudu. Lai iekļautu prognozi, vispirms to pārdod vai saņem.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tev ir $count atvērtas prognozes. Tās nevar izņemt. Vispirms pārdod vai saņem tās.',
      one:
          'Tev ir $count atvērta prognoze. To nevar izņemt. Vispirms pārdod vai saņem to.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apstiprinājumi tavā Ledger',
      one: '$count apstiprinājums tavā Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Ja daļa tavas naudas tiek izmantota prognozēm, vispirms tu apstiprini tās atbrīvošanu. Pēc tam tu apstiprini pārskaitījumu.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Tavs Ledger rāda kodu';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Pienāk pēc apstiprinājumiem';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin nosūtīts';

  @override
  String get ledgerPmFundSentDetail => 'Gaida apstiprinājumus.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Konvertēšana iesniegta';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Tavi līdzekļi būs pieejami pēc tīkla apstiprinājuma.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Izņemšana nosūtīta';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Pienāk pēc Orchestra un tīkla apstiprinājuma.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Tavs Ledger tagad lūdz apstiprināt divreiz: atmaksas adresi un pēc tam bitcoin darījumu. Kad bitcoin pienāk, tu apstiprini vēlreiz, lai līdzekļi kļūtu pieejami.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Līdzekļus nevar izmantot prognozēm, kamēr bitcoin nav apstiprināts un tu tos neesi padarījis pieejamus.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Vispirms tiek izveidots tavs prognožu konts. Apstiprinājums vai maksa nav vajadzīga.';

  @override
  String get ledgerPmFundConnectCta => 'Savieno Ledger, lai turpinātu';

  @override
  String get ledgerPmFundStepPlan => 'Pārbauda tavu prognožu kontu';

  @override
  String get ledgerPmFundStepQuote =>
      'Pārbaudi atmaksas adresi savā Ledger un apstiprini to. Pēc tam mēs iegūsim cenu.';

  @override
  String get ledgerPmFundReviewAccount => 'Prognožu konts';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Kad bitcoin pienāk, padari līdzekļus pieejamus Prognozēs ar vēl vienu Ledger apstiprinājumu.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Šis prognožu konts nevar saņemt līdzekļus no tava Ledger. Nekas netika nosūtīts.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Vispirms apstiprini prognožu konta izveidi. Nekas netika nosūtīts.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Tavs prognožu konts vēl tiek veidots. Mēģini vēlreiz pēc minūtes. Nekas netika nosūtīts.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'Kāda adrese neatbilda šim Ledger. Nekas netika nosūtīts.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Mēs nevarējām nolasīt tavu prognožu kontu. Nekas netika nosūtīts. Mēģini vēlreiz.';

  @override
  String get ledgerPmMakeAvailableCta => 'Padarīt līdzekļus pieejamus';

  @override
  String get ledgerPmMakeAvailableTitle => 'Padarīt līdzekļus pieejamus';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Izmanto pienākušos līdzekļus prognozēm';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Daži līdzekļi ir pienākuši, bet vēl nav lietojami prognozēm.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Tavs bitcoin pienāca tavā prognožu kontā. Vēl viens solis to konvertē naudā, ko izmanto prognozes.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Tavs Ledger lūgs apstiprināt vienreiz. Tas rāda kodu, nevis detaļas, tāpēc vispirms pārbaudi summu šeit.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Pieejamā padarāmā summa';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Nav pienākušu līdzekļu, kas gaidītu, lai tos padarītu pieejamus.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Mēs vēl pārbaudām šo konvertēšanu. Tev nav jāapstiprina vēlreiz.';

  @override
  String get settlementOpenLedgerAccount => 'Atvērt Ledger kontu';

  @override
  String get routePausedBody =>
      'Šī darbība pagaidām ir apturēta. Tas neietekmē tavus atlikumus un gaidošos pārskaitījumus.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID šobrīd nav pieejams. Ievadi savu Kute PIN, lai turpinātu.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Tavs pirksta nospiedums šobrīd nav pieejams. Ievadi savu Kute PIN, lai turpinātu.';

  @override
  String get stepUpBiometricChanged =>
      'Šajā tālrunī Face ID ir mainīts. Ievadi savu Kute PIN, lai turpinātu.';

  @override
  String get stepUpDetailsChanged =>
      'Pēc tava apstiprinājuma mainījās summa, cena vai galamērķis. Pārbaudi detaļas un apstiprini vēlreiz.';

  @override
  String get stepUpReviewAgain => 'Pārskatīt vēlreiz';

  @override
  String stepUpReasonSend(String amount) {
    return 'Apstiprini $amount sūtīšanu';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Apstiprini prognozi $amount apmērā';
  }

  @override
  String get stepUpReasonSell => 'Apstiprini pozīcijas pārdošanu';

  @override
  String stepUpReasonOrder(String market) {
    return 'Apstiprini savu $market rīkojumu';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Apstiprini iemaksu $amount apmērā';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Apstiprini izņemšanu $amount apmērā';
  }

  @override
  String get stepUpReasonRevealSeed => 'Parādīt atkopšanas frāzi';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Pārslēgties uz $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Noņemt šo maciņu';

  @override
  String get stepUpReasonBiometrics => 'Mainīt biometrisko atbloķēšanu';

  @override
  String get removeWalletNotBackedUpTitle => 'Šis maciņš nav dublēts';

  @override
  String get removeWalletNotBackedUpBody =>
      'Ja to noņemsi bez saviem 12 vārdiem, to vairs nevarēsi atgūt.';

  @override
  String get removeWalletBackUpFirst => 'Vispirms dublēt';

  @override
  String get removeWalletAnyway => 'Tomēr noņemt';

  @override
  String get pendingIntentExpired =>
      'Tava rindā gaidošā rīkojuma derīgums beidzās. Apstiprini to vēlreiz, lai to veiktu.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apstiprini $count portfeļa rīkojumus',
      one: 'Apstiprini $count portfeļa rīkojumu',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Tava apstiprinājuma derīgums beidzās. Veic šo rīkojumu vēlreiz.';

  @override
  String get stepUpApprovalExpired =>
      'Tava apstiprinājuma derīgums beidzās. Apstiprini vēlreiz, lai turpinātu.';

  @override
  String get feeUiEstimatedFee => 'Aptuvenā maksa';

  @override
  String get feeUiYouReceiveAtLeast => 'Tu saņem vismaz';

  @override
  String get feeUiShownBeforeYouConfirm => 'Redzama pirms apstiprināšanas';

  @override
  String get feeUiIncludedInTheAmountYouReceive => 'Iekļauta summā, ko saņem';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Aptuveni. Precīzās maksas redzamas pirms apstiprināšanas.';

  @override
  String get feeUiTakenFromTheAmountYouSend => 'Ieturēta no summas, ko sūti.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute maksa ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Iekļauta tava drauga atlaide $discount.';
  }

  @override
  String get feeUiUnavailable => 'Nav pieejams';

  @override
  String get feeUiEnterAnAmount => 'Ievadi summu';

  @override
  String get feeUiCalculating => 'Aprēķina…';

  @override
  String get feeUiUnavailableRetry => 'Nav pieejams · Mēģināt vēlreiz';

  @override
  String get feeUiTotalUnavailable => 'Kopsumma nav pieejama';

  @override
  String get feeUiExchangeFeeEstimate => 'Aptuvenā maiņas maksa';

  @override
  String get feeUiKuteFee => 'Kute maksa';

  @override
  String get feeUiPolymarketFee => 'Polymarket maksa';

  @override
  String get feeUiEstimatedProceedsAfterFees => 'Aptuvenie ieņēmumi pēc maksām';

  @override
  String get feeUiConversionFeeEstimate => 'Aptuvenā konvertēšanas maksa';

  @override
  String get feeUiBridgeWithdrawalFee => 'Tilta izņemšanas maksa';

  @override
  String get feeUiNetworkFee => 'Tīkla maksa';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin tīkla maksa';

  @override
  String get feeUiShownOnLedgerBeforeSigning =>
      'Redzama Ledger pirms parakstīšanas';

  @override
  String get feeUiCoveredByRelayer => 'Sedz starpnieks';

  @override
  String get feeUiPaidFee => 'Samaksātā maksa';

  @override
  String get feeUiFeeRebate => 'Maksas atlaide';

  @override
  String get feeUiPaidTradingFee => 'Samaksātā darījuma maksa';

  @override
  String get feeUiNotReportedInActivity => 'Nav norādīta aktivitātē';

  @override
  String get feeUiProviderQuote => 'Pakalpojuma sniedzēja cena';

  @override
  String get feeUiEntryHistoryUnavailable => 'Ieejas vēsture nav pieejama';

  @override
  String get feeUiEntryCapitalUnavailable => 'Ieejas kapitāls nav pieejams';

  @override
  String get feeUiAvailableAfterSelling => 'Pieejams pēc pārdošanas';

  @override
  String get feeUiVsHoldingBitcoin => 'salīdzinot ar Bitcoin turēšanu';

  @override
  String get feeUiPositionVsHoldingBitcoin =>
      'Pozīcija salīdzinājumā ar Bitcoin turēšanu';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Aptuveni · Bitcoin dienas cenas · pirms maksām';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Pašreizējā pozīcija · Bitcoin dienas ieejas cenas · pirms maksām';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Labāk nekā Bitcoin turēšana.';

  @override
  String get feeUiBehindHoldingBitcoin => 'Sliktāk nekā Bitcoin turēšana.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Iekļauta konvertēšanā. Var tikt piemērotas arī tīkla maksas un valūtas kursa starpība.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Ja izpildīts kā taker. Maker maksas var būt zemākas.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Galīgā maksa ir atkarīga no izpildes cenas.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'No izpildītā darījuma vērtības. Galīgās maksas var atšķirties; atlaides netiek atskaitītas.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Platformas maksa atšķiras atkarībā no tirgus. Kute maksa redzama zemāk.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Ietver jebkuru Kute builder maksu.';

  @override
  String get feeUiTransferFee => 'Pārskaitījuma maksa';

  @override
  String get feeUiNotQuotedByVenue => 'Platforma nav norādījusi';

  @override
  String get coinLabelHint => 'Piešķir nosaukumu';

  @override
  String get coinBlockHeight => 'Bloka augstums';

  @override
  String get coinsEmptyHint =>
      'Monētas parādās šeit, kad maciņš ir sinhronizēts.';

  @override
  String get coinLabelsLocal =>
      'Etiķetes paliek šajā ierīcē. Atkopšanas frāze tās neatjauno.';

  @override
  String get coinLabelInheritedHint =>
      'Atstāj tukšu, lai izmantotu darījuma etiķeti.';

  @override
  String get coinLabelSaveFailed =>
      'Neizdevās saglabāt etiķeti. Mēģini vēlreiz.';

  @override
  String get coinAddTransactionLabel => 'Pievienot darījuma etiķeti';

  @override
  String get coinTransactionLabel => 'Darījuma etiķete';

  @override
  String get coinDetails => 'Monētas detaļas';

  @override
  String get coinAddLabel => 'Pievienot monētas etiķeti';

  @override
  String get coinLabel => 'Monētas etiķete';

  @override
  String get coinOutput => 'Izvade';

  @override
  String get coinSelection => 'Monētu atlase';

  @override
  String get coinSelectionAutomatic => 'Automātiski';

  @override
  String get coinSelectionHelp =>
      'Izvēlies tērējamās monētas. Atstāj visas neatlasītas, lai atlasītu automātiski.';

  @override
  String get coinSelectionInsufficient =>
      'Atlasītajām monētām jāsedz maksājums un tīkla maksa.';

  @override
  String get feeUiAddFundsToContinue => 'Pievieno līdzekļus, lai turpinātu';

  @override
  String get feeUiPriceUnavailable => 'Cena nav pieejama';

  @override
  String get feeUiEstimateUnavailable => 'Aprēķins nav pieejams';

  @override
  String get feeUiVariesByMarket => 'Atšķiras atkarībā no tirgus';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Pieejams pēc konta iestatīšanas';

  @override
  String get feeUiChooseALargerAmount => 'Izvēlies lielāku summu';

  @override
  String get feeUiShownInCashApp => 'Redzama Cash App';

  @override
  String get feeUiInsufficientBalance => 'Nepietiek atlikuma';

  @override
  String get feeUiUpdatingBalance => 'Atjaunina atlikumu';

  @override
  String get feeUiBalanceUnavailable => 'Atlikums nav pieejams';

  @override
  String get walletImportedConfirmation => 'Maciņš importēts';

  @override
  String get errorCopyGeneric => 'Kaut kas nogāja greizi. Mēģini vēlreiz.';

  @override
  String get errorCopyOffline =>
      'Šķiet, tu esi bezsaistē. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get errorCopyTimeout =>
      'Tas aizņēma pārāk ilgu laiku. Mēģini vēlreiz.';

  @override
  String get errorCopyLocked => 'Vispirms atbloķē Kute un mēģini vēlreiz.';

  @override
  String get errorCopyBusy =>
      'Tavs maciņš vēl sinhronizējas. Mēģini vēlreiz pēc brīža.';

  @override
  String get errorCopyInsufficientFunds =>
      'Nepietiek līdzekļu, lai segtu šo summu un tīkla maksu.';

  @override
  String get errorCopyInvalidInput => 'Pārbaudi ievadīto un mēģini vēlreiz.';

  @override
  String get sendAmountUnitTitle => 'Summa vienībās';

  @override
  String get sendAmountUnitSubtitle => 'Izvēlies vienību, kurā ievadīt summu.';

  @override
  String get sendUnitSats => 'Bitcoin, sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'ASV dolārs';

  @override
  String get currencyNameEur => 'Eiro';

  @override
  String get currencyNameBrl => 'Brazīlijas reāls';

  @override
  String get currencyNameGbp => 'Lielbritānijas mārciņa';

  @override
  String get currencyNameChf => 'Šveices franks';

  @override
  String get chartToolTrendLine => 'Tendences līnija';

  @override
  String get chartToolLevel => 'Horizontāls līmenis';

  @override
  String get chartToolRay => 'Stars';

  @override
  String get chartToolRectangle => 'Taisnstūris';

  @override
  String get chartToolFibonacci => 'Fibonacci korekcija';

  @override
  String get chartToolText => 'Teksta piezīme';

  @override
  String get chartToolHorizontalRay => 'Horizontāls stars';

  @override
  String get chartToolVerticalLine => 'Vertikāla līnija';

  @override
  String get chartToolExtendedLine => 'Pagarināta līnija';

  @override
  String get chartToolParallelChannel => 'Paralēlais kanāls';

  @override
  String get chartToolLongPosition => 'Garā pozīcija';

  @override
  String get chartToolShortPosition => 'Īsā pozīcija';

  @override
  String get chartToolPriceRange => 'Cenu diapazons';

  @override
  String get chartToolDateRange => 'Datumu diapazons';

  @override
  String get chartToolDateAndPriceRange => 'Datumu un cenu diapazons';

  @override
  String get chartToolsButton => 'Rīki';

  @override
  String get chartStyleTitle => 'Grafika stils';

  @override
  String get hlAdvancedChart => 'Paplašināts grafiks';

  @override
  String get optionAdvancedChartSub => 'Zīmējumi un indikatori';

  @override
  String get optionAboutMarketSub => 'Statistika un rīkojumu grāmata';

  @override
  String get optionAddMarginSub => 'Tālāk no likvidācijas';

  @override
  String get optionPositionDetailsSub => 'Lielums, ieeja un finansējums';

  @override
  String optionEndsOn(String date) {
    return 'Beidzas $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Beidzās $date';
  }

  @override
  String get optionHowItResolves => 'Kā tiek noslēgts';

  @override
  String get optionViewMarketSub => 'Grafiks un izredzes';

  @override
  String get optionPredictionDetailsSub => 'Daļas un samaksātā cena';

  @override
  String get optionProtectSellSub => 'Pārdod par savu cenu';

  @override
  String get chartStyleCandles => 'Sveces';

  @override
  String get chartStyleHollow => 'Tukšās sveces';

  @override
  String get chartStyleBars => 'Stabiņi';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Līnija';

  @override
  String get chartStyleArea => 'Laukums';

  @override
  String get chartStyleBaseline => 'Bāzes līnija';

  @override
  String get chartToolGroupLines => 'Līnijas';

  @override
  String get chartToolGroupShapes => 'Formas';

  @override
  String get chartToolGroupPositions => 'Pozīcijas';

  @override
  String get chartToolGroupMeasure => 'Mērīšana';

  @override
  String get chartToolGroupNotes => 'Piezīmes';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Pieskaries grafikam, lai novietotu: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Velc pa grafiku, lai zīmētu: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Velc rokturi, lai pielāgotu, velc līniju, lai to pārvietotu.';

  @override
  String get chartHintPickTool =>
      'Izvēlies rīku vai pieskaries zīmējumam, lai to rediģētu.';

  @override
  String get chartMoveOrderTitle => 'Pārvietot rīkojumu';

  @override
  String get chartMoveOrderCta => 'Pārvietot rīkojumu';

  @override
  String chartOrderMoved(String price) {
    return 'Rīkojums pārvietots uz $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Rīkojumu neizdevās pārvietot. Tas joprojām ir iepriekšējā vietā.';

  @override
  String get chartUndo => 'Atsaukt';

  @override
  String get chartRedo => 'Atcelt atsaukšanu';

  @override
  String get chartDelete => 'Dzēst zīmējumu';

  @override
  String get chartMagnet => 'Piesaistīt sveču cenām';

  @override
  String get chartNoteHint => 'Pievieno piezīmi šim grafikam';

  @override
  String get chartEditNote => 'Rediģēt piezīmi';

  @override
  String get chartNeutralColor => 'Neitrāla krāsa';

  @override
  String get chartUpColor => 'Zaļa';

  @override
  String get chartDownColor => 'Sarkana';

  @override
  String get chartHighlightColor => 'Dzintara';

  @override
  String get chartVolume => 'Apjoms';

  @override
  String get chartLogScale => 'Log. skala';

  @override
  String get chartVwapWindow => 'VWAP redzamajām svecēm';

  @override
  String get chartIndicators => 'Indikatori';

  @override
  String get chartInterval => 'Intervāls';

  @override
  String get chartIntervalMinute => '1 minūte';

  @override
  String get chartIntervalMinuteHint => 'Kustības tiešraidē';

  @override
  String get chartIntervalFiveMinutes => '5 minūtes';

  @override
  String get chartIntervalFiveMinutesHint => 'Šodienas svārstības';

  @override
  String get chartIntervalFifteenMinutes => '15 minūtes';

  @override
  String get chartIntervalFifteenMinutesHint => 'Pēdējā diena';

  @override
  String get chartIntervalHour => '1 stunda';

  @override
  String get chartIntervalHourHint => 'Pēdējās dienas';

  @override
  String get chartIntervalFourHours => '4 stundas';

  @override
  String get chartIntervalFourHoursHint => 'Pēdējās nedēļas';

  @override
  String get chartIntervalDay => '1 diena';

  @override
  String get chartIntervalDayHint => 'Pēdējie mēneši';

  @override
  String get chartIntervalWeek => '1 nedēļa';

  @override
  String get chartIntervalWeekHint => 'Ilgtermiņā';

  @override
  String get chartSelectTool => 'Atlasīt un rediģēt zīmējumus';

  @override
  String get chartStopDrawing => 'Beigt zīmēšanu';

  @override
  String get chartRemoveAllTitle => 'Noņemt visus zīmējumus';

  @override
  String get chartRemoveAllBody =>
      'Visi šī grafika zīmējumi tiek noņemti. Kamēr grafiks ir atvērts, ar Atsaukt tos var atjaunot.';

  @override
  String get chartRemoveAllCta => 'Noņemt visus';

  @override
  String get portfolioPerformanceUnavailable => 'Rezultāti nav pieejami';

  @override
  String get portfolioStatRealized => 'Realizētā peļņa';

  @override
  String get portfolioStatAmountPredicted => 'Prognožu summa';

  @override
  String get portfolioStatCount => 'Prognozes';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares daļas par $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Pārskatīt prognozi';

  @override
  String get ledgerBetMaxSpend => 'Maksimālais tēriņš';

  @override
  String get ledgerBetMinShares => 'Minimālās daļas pirms maksām';

  @override
  String get ledgerBetWorstPrice => 'Maksimālā cena';

  @override
  String get ledgerBetVerifyCash =>
      'Savieno Ledger, lai pārbaudītu Prognožu atlikumu un atvērtos rīkojumus.';

  @override
  String get ledgerBetCashUnavailable =>
      'Tavu Prognožu atlikumu un atvērtos rīkojumus neizdevās pārbaudīt. Mēģini vēlreiz.';

  @override
  String get ledgerBetInsufficientCash =>
      'Šī prognoze pārsniedz tavu pieejamo naudu. Vispirms veic iemaksu vai padari pienākušos līdzekļus pieejamus.';

  @override
  String get ledgerBetPending =>
      'Iepriekšējā prognoze vēl tiek apstiprināta. Pirms veic nākamo, pārbaudi tās statusu.';

  @override
  String get ledgerBetSubmitted => 'Prognoze iesniegta';

  @override
  String get ledgerBetDetailsChanged =>
      'Tirgus vai konta detaļas mainījās. Pārskati prognozi vēlreiz.';

  @override
  String get ledgerBetUnavailable =>
      'Šis Ledger konts vēl nevar veikt prognozes.';

  @override
  String get ledgerBetCheckStatus => 'Pārbaudīt prognozes statusu';

  @override
  String get chartPriceDelayed => 'Cena ar aizkavi';

  @override
  String get chartMaxLeverage => 'Maksimālā svira';

  @override
  String get chartInstrument => 'Instruments';

  @override
  String get chartYourInvestment => 'Tava investīcija';

  @override
  String get chartBoughtAt => 'Nopirkts par';

  @override
  String get chartSoldAt => 'Pārdots par';

  @override
  String get chartManage => 'Pārvaldīt';

  @override
  String get chartPositionSize => 'Pozīcijas apjoms';

  @override
  String get chartLeverage => 'Svira';

  @override
  String get chartLiquidationPrice => 'Likvidācijas cena';

  @override
  String get chartYouHold => 'Tev ir';

  @override
  String polyPosIfReaches(String side) {
    return 'Ja $side sasniegs';
  }

  @override
  String get polyPosWorthNow => 'Vērtība tagad';

  @override
  String get polyPosWorthThen => 'Vērtība tad';

  @override
  String get polyPosNow => 'Tagad';

  @override
  String polyPosIfWins(String side) {
    return 'Ja $side uzvarēs';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Iestatīt pārdošanu pie $percent%';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'kopš pirkuma par $price';
  }

  @override
  String get polyPosDragHint =>
      'Velc rādītāju, lai redzētu, cik tas būtu vērts';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent kopš $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Tava vid. $price';
  }

  @override
  String get chartNoData => 'Nav grafika datu';

  @override
  String get ledgerBetPrepared =>
      'Tēriņi iespējoti. Pārskati prognozi, lai turpinātu.';

  @override
  String get moveAddPredictions => 'Pievienot Prognozēm';

  @override
  String get moveAddInvesting => 'Pievienot Investēšanai';

  @override
  String get moveWithdrawPredictions => 'Izņemt no Prognozēm';

  @override
  String get moveWithdrawInvesting => 'Izņemt no Investēšanas';

  @override
  String get moveBuyBitcoin => 'Pirkt bitcoin';

  @override
  String get dollarDeposit => 'Iemaksa Dolāros';

  @override
  String get dollarWithdrawal => 'Dolāru izņemšana';

  @override
  String get moveSellBitcoin => 'Pārdot bitcoin';

  @override
  String get moveTransfer => 'Pārvietot naudu';

  @override
  String get moveVerb => 'Pārvietot';

  @override
  String get moveToBitcoin => 'Pārvietot uz Bitcoin';

  @override
  String get moveAdd => 'Pievienot';

  @override
  String get moveWithdraw => 'Izņemt';

  @override
  String get moveBuy => 'Pirkt';

  @override
  String get moveSell => 'Pārdot';

  @override
  String get moveFailure =>
      'Pārvietošanu neizdevās pabeigt. Pirms mēģini vēlreiz, pārbaudi tās statusu.';

  @override
  String get moveInvestingBalance => 'Tavs Investēšanas atlikums';

  @override
  String moveAmountArrived(String amount) {
    return '$amount pienāca tavā tēriņu kontā';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount nosūtīts uz $name. Gaida apstiprinājumu.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darījumi',
      one: '$count darījums',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Atļaut prognožu tēriņus';

  @override
  String get ledgerSummaryContracts => 'Atļautie līgumi';

  @override
  String get ledgerPmEnableShareTrading =>
      'Atļaut pārdošanu un laimesta saņemšanu';

  @override
  String get feeBitcoinNetwork => 'Bitcoin tīkls';

  @override
  String get feeLightningNetwork => 'Lightning maksājums';

  @override
  String get feePredictions => 'Prognožu tirdzniecība';

  @override
  String get feeConversion => 'Valūtas konvertēšana';

  @override
  String get feeApp => 'Lietotnes maksa';

  @override
  String get feeNoHistory => 'Šajā periodā nav maksu';

  @override
  String get feeTotalPaid => 'Kopējās maksas';

  @override
  String feeShareOfTotal(String share) {
    return '$share% no kopējā';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darījumi',
      one: '$count darījums',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Pēdējās $count minūtes';
  }

  @override
  String get investingMinimumOrderUnknown => 'Zem minimālā rīkojuma apjoma.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimālā summa ir $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Katram rīkojumam jābūt vismaz $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount tiks ņemts no tava Investēšanas atlikuma.';
  }

  @override
  String get investingThinMarket =>
      'Šim tirgum šobrīd ir zema likviditāte. Tu vari saņemt sliktāku cenu, nekā redzams.';

  @override
  String get investingFeeApprovalFailed =>
      'Maksas apstiprināšana netika pabeigta. Mēģini vēlreiz.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Investēšanas maksu iestatījumus neizdevās pārbaudīt. Mēģini vēlreiz.';

  @override
  String get investingViewOrders => 'Skatīt rīkojumus';

  @override
  String get investingViewPositions => 'Skatīt pozīcijas';

  @override
  String get investingBought => 'Nopirkts';

  @override
  String get investingSold => 'Pārdots';

  @override
  String get investingBalanceUpdating =>
      'Tavs atlikums tiks atjaunināts pēc brīža.';

  @override
  String get investingNoFillConfirmed => 'Izpilde nav apstiprināta';

  @override
  String get investingPartiallyClosed => 'Daļēji slēgta';

  @override
  String get investingPositionClosed => 'Pozīcija slēgta';

  @override
  String get investingAmountClosed => 'Slēgtā summa';

  @override
  String get investingExitPrice => 'Izejas cena';

  @override
  String get investingProfitBeforeCosts =>
      'Peļņa / zaudējumi (pirms maksām un finansējuma)';

  @override
  String get investingStillOpen => 'Vēl atvērta';

  @override
  String get investingOrderAccepted => 'Rīkojums veikts';

  @override
  String get investingCloseOrderAccepted => 'Slēgšanas rīkojums veikts';

  @override
  String get investingOrderPendingFill =>
      'Tavs rīkojums tika pieņemts. Tas var izpildīties pakāpeniski. To vari pārskatīt vai atcelt Investēšanā.';

  @override
  String get investingCurrentPrice => 'Pašreizējā cena';

  @override
  String get investingInsufficientBalance =>
      'Šim darījumam nepietiek atlikuma.';

  @override
  String get investingTradeRejected =>
      'Birža noraidīja šo pieprasījumu. Pirms mēģini vēlreiz, pārskati savus rīkojumus.';

  @override
  String get investingSubmissionUnknown =>
      'Birža nav apstiprinājusi rezultātu. Pirms mēģini vēlreiz, pārbaudi savus rīkojumus un atlikumu.';

  @override
  String get betConfirmingWithVenue => 'Notiek apstiprināšana ar Polymarket…';

  @override
  String get investingConfirmingWithExchange =>
      'Notiek apstiprināšana ar biržu…';

  @override
  String get investingOrderNotPlaced =>
      'Šis rīkojums netika izpildīts. Nekas netika veikts.';

  @override
  String get investingApprovalExpired =>
      'Apstiprinājuma derīgums beidzās. Pārskati darījumu un apstiprini to vēlreiz.';

  @override
  String investingLeverageCapped(int max) {
    return 'Tavā reģionā Kute ierobežo sviru līdz ${max}x.';
  }

  @override
  String get investingMarginMode => 'Maržas režīms';

  @override
  String get investingCrossMargin => 'Kopīgs atlikums';

  @override
  String get investingIsolatedMargin => 'Atsevišķs atlikums';

  @override
  String get investingReturnOnInvestment => 'Ieguldījumu atdeve';

  @override
  String get investingCollateral => 'Nodrošinājums';

  @override
  String get investingFundingPaid => 'Samaksātais finansējums';

  @override
  String get investingFundingReceived => 'Saņemtais finansējums';

  @override
  String get investingDepositsUnavailable =>
      'Iemaksas Investēšanā īslaicīgi nav pieejamas';

  @override
  String get investingWithdrawalsUnavailable =>
      'Izņemšana no Investēšanas īslaicīgi nav pieejama';

  @override
  String get betReceiptCost => 'Izmaksas';

  @override
  String get betReceiptPayout => 'Izmaksa, ja uzvarēsi';

  @override
  String get betReceiptUpdating => 'Galīgās summas tiek atjauninātas.';

  @override
  String get betViewPrediction => 'Skatīt prognozi';

  @override
  String get betSaleProceeds => 'Ieņēmumi pirms maksām';

  @override
  String get betSaleReturn => 'Aptuvenā peļņa / zaudējumi pirms maksām';

  @override
  String get betAddFundsToPredict => 'Pievieno līdzekļus, lai prognozētu';

  @override
  String get betMarketNotReady =>
      'Šis tirgus vēl nav atvērts. Mēģini vēlreiz pēc brīža.';

  @override
  String get betSaleNoBuyers =>
      'Šobrīd neviens nepērk šo iznākumu. Vari pagaidīt vai paturēt savas daļas.';

  @override
  String get betSaleTooThin =>
      'Par šo cenu nav pietiekami daudz pircēju. Mēģini mazāku summu vai pagaidi.';

  @override
  String get betSaleBalanceChanged =>
      'Tavas pieejamās daļas mainījās. Atsvaidzini pozīciju un pārskati vēlreiz.';

  @override
  String get betMarketEndedReview =>
      'Šis tirgus ir beidzies. Atsvaidzini pozīciju, lai redzētu pieejamās darbības.';

  @override
  String get betApprovalRefresh =>
      'Tavu apstiprinājumu neizdevās pārbaudīt. Pārskati darbību vēlreiz.';

  @override
  String get betActionNotCompleted =>
      'Šī darbība netika pabeigta. Pirms mēģini vēlreiz, pārbaudi atlikumu un aktivitāti.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Kripto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Akcijas';

  @override
  String get investingCommodities => 'Preces';

  @override
  String get investingIndices => 'Indeksi';

  @override
  String get investingPrelaunch => 'Pirms palaišanas';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Zema likviditāte';

  @override
  String get investingStats => 'Statistika';

  @override
  String investingAboutMarket(String name) {
    return 'Par $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Pēc pašreizējās likmes šīs pozīcijas turēšana maksā aptuveni $amount dienā.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Pēc pašreizējās likmes šai pozīcijai tiek maksāts aptuveni $amount dienā, un tas var kļūt par izmaksām.';
  }

  @override
  String get investingCancelled => 'Rīkojums atcelts';

  @override
  String get investingAllCancelled => 'Rīkojumi atcelti';

  @override
  String get investingRecurringStopped => 'Rīkojums apturēts';

  @override
  String get investingCancelUnconfirmed =>
      'Atcelšana nav apstiprināta. Pirms mēģini vēlreiz, pārbaudi atvērtos rīkojumus.';

  @override
  String get investingOrderType => 'Rīkojuma veids';

  @override
  String get investingReference => 'Rīkojuma atsauce';

  @override
  String get investingCloseRemainderNote =>
      'Tavs atlikums tiks atjaunināts pēc brīža. Pārbaudi atvērtos rīkojumus, vai nav palicis slēgšanas rīkojums.';

  @override
  String get betSalePending => 'Pārdošanas statuss gaida';

  @override
  String get betSalePendingDetail =>
      'Izpilde vēl nav apstiprināta. Pirms mēģini vēlreiz, pārbaudi pozīcijas un atvērtos rīkojumus.';

  @override
  String get betClaimUpdating =>
      'Saņemšana apstiprināta. Ieskaitītā summa tiek atjaunināta.';

  @override
  String get betClaimAdded => 'Pievienots tavam Prognožu atlikumam.';

  @override
  String get investingCancellationIncomplete =>
      'Dažus rīkojumus neizdevās identificēt. Nekas netika atcelts. Atsvaidzini rīkojumus un mēģini vēlreiz.';

  @override
  String get investingOrderCount => 'Rīkojumi';

  @override
  String get investingCancellationDetails =>
      'Jau izpildītās summas paliek tavā kontā.';

  @override
  String get betPreviousOrderChecked =>
      'Iepriekšējais rīkojums pārbaudīts. Pirms turpini, pārskati rīkojumus un atlikumu.';

  @override
  String get walletPortfolioAction => 'Portfelis';

  @override
  String get seeFullPortfolioAndActivity =>
      'Skatīt visu portfeli un aktivitāti';

  @override
  String get walletActionsWalletChanged =>
      'Maciņš mainījās. Atver darbību izvēlni vēlreiz, lai turpinātu.';

  @override
  String get ledgerBuilderReviewEach =>
      'Pārskati katru prognozi savā Ledger. Iestatīšana vai neskaidra iesniegšana aptur portfeli.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Savieno Ledger, lai pārbaudītu pieejamos līdzekļus.';

  @override
  String get builderRunPaused =>
      'Portfelis apturēts. Pirms turpini, pārskati augstāk redzamo statusu.';

  @override
  String get builderRunReviewRemaining => 'Pārskatīt atlikušās prognozes';

  @override
  String get builderRunSummary => 'Portfeļa iesniegumi';

  @override
  String get builderOrderStatusPending =>
      'Rīkojuma statuss gaida. Pirms turpini, pārbaudi tā statusu.';

  @override
  String get investingTwapPending =>
      'Tavs iepriekšējais laika rīkojums, iespējams, jau darbojas. Jauni laika rīkojumi ir bloķēti, līdz tā statuss ir zināms. Pirms turpini, pārbaudi savu Hyperliquid kontu.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Iepriekšējais laika rīkojums tika pieņemts. Jauns rīkojums netika nosūtīts. Pirms veic nākamo, pārskati savu kontu.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Iepriekšējais laika rīkojums netika pieņemts. Jauns rīkojums netika nosūtīts. Pirms mēģini vēlreiz, pārskati rīkojumu.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Iepriekšējā laika rīkojuma periods ir beidzies, un tā rezultāts netika apstiprināts. Jauns rīkojums netika nosūtīts. Pirms veic nākamo, pārbaudi izpildes savā Hyperliquid kontā.';

  @override
  String get investingTotal => 'Investēšana kopā';

  @override
  String get predictionsTotal => 'Prognozes kopā';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount atvērtajos rīkojumos';
  }

  @override
  String get portfolioTabOpen => 'Atvērtās';

  @override
  String get portfolioTabOrders => 'Rīkojumi';

  @override
  String get portfolioTabStatistics => 'Statistika';

  @override
  String get portfolioBalanceDollars => 'Dolāri';

  @override
  String get portfolioRebalance => 'Līdzsvarot';

  @override
  String get portfolioRebalanceMoving => 'Pārvieto uz USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Pārvieto uz USDB… aizņem dažas minūtes';

  @override
  String get portfolioRebalanceHeldOrders => 'Aizturēts atvērtajos rīkojumos';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Paturēts kā nodrošinājums atvērtajām pozīcijām';

  @override
  String get portfolioRebalanceBelowMinimum => 'Zem pārvietošanas minimuma';

  @override
  String get portfolioRebalanceNotNow =>
      'Pašlaik nevar pārvietot. Pieskarieties Līdzsvarot, lai mēģinātu vēlreiz.';

  @override
  String get sendMoreThanAvailable => 'Tas ir vairāk, nekā tev ir pieejams.';

  @override
  String get receiveRequestAmount => 'Pieprasīt summu';

  @override
  String get sendRecentRecipients => 'Nesenie';

  @override
  String get sendClipboardAddressFound =>
      'Starpliktuvē atrasta adrese. Izmantot to?';

  @override
  String get useIt => 'Izmantot';

  @override
  String get sendFailedTitle => 'Maksājums nav nosūtīts';

  @override
  String get scannerCameraAccessOff =>
      'Piekļuve kamerai ir izslēgta. Atver Iestatījumus, lai to atļautu.';

  @override
  String get openSettings => 'Atvērt Iestatījumus';

  @override
  String get sendChooseAccountFirst =>
      'Pirms sūtīšanas izvēlies pieejamu kontu.';

  @override
  String get sendWaitForFee => 'Pagaidi tīkla maksu un tad pārskati maksājumu.';

  @override
  String get sendFeeEstimateFailed => 'Neizdevās aprēķināt tīkla maksu.';

  @override
  String get lightningInvoiceMemo => 'Maksājums Kute lietotājam';

  @override
  String get sendEstimatedNetworkFee => 'Aptuvenā tīkla maksa';

  @override
  String get searchInvestmentsHint => 'Meklēt investīcijas';

  @override
  String get searchPredictionsHint => 'Meklēt prognozes';

  @override
  String get assetDollars => 'Dolāri';

  @override
  String get moveSourceDollarsSubtitle => 'Maksā ar savu Dolāru atlikumu';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Turi $device tuvumā un atbloķētu.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Atbloķē savu Jade';

  @override
  String get hwSignUnlockJadeBody => 'Ievadi PIN ierīcē.';

  @override
  String get hwSignReadyTitle => 'Gatavs sūtīšanai';

  @override
  String get hwSignReadyBody =>
      'Tava ierīce to parakstīja. Nekas neatstāj tavu maciņu, kamēr tu nenosūti.';

  @override
  String get hwSignSendingTitle => 'Sūta tavu maksājumu';

  @override
  String get hwSignSendingBody =>
      'Tas aizņem dažas sekundes. Turi lietotni atvērtu.';

  @override
  String get usdSendTitle => 'Sūtīt dolārus';

  @override
  String get usdSendPickCoin =>
      'Izvēlies, ko saņēmējs saņem. Tavi dolāri tiek konvertēti nosūtot.';

  @override
  String get usdSendAddressHint => 'Ielīmē saņēmēja adresi';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Tā nav $network adrese.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Galamērķi vēl ielādējas. Mēģini vēlreiz pēc brīža.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Šobrīd nav pieejamu galamērķu. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String usdSendMinimum(String amount) {
    return 'Mazākā summa, ko vari nosūtīt, ir $amount.';
  }

  @override
  String get usdSendNotEnough => 'Tev nav tik daudz dolāru.';

  @override
  String get usdSendFailed =>
      'Neizdevās nosūtīt. Tavi dolāri netika pārvietoti.';

  @override
  String get receiveOneOffTag => 'viens maksājums';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Derīgs vēl $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Novēloti depozīti var saņemt citu cenu.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Nepareiza monēta vai tīkls? Nauda var tikt zaudēta.';

  @override
  String get receiveOneOffNewAddress => 'Iegūt jaunu adresi';

  @override
  String get usdFlowStepCoin => 'Izvēlies monētu';

  @override
  String get usdSendAmountSubtitle => 'Cik dolāru tu sūti?';

  @override
  String get usdReceiveTitle => 'Saņemt dolārus';

  @override
  String get usdReceivePickCoin =>
      'Izvēlies, kas tev tiek sūtīts. Tas nonāk tavos dolāros.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Monētas vēl ielādējas. Mēģini vēlreiz pēc brīža.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Šobrīd nav pieejamu monētu. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get usdReceiveShareStep => 'Kopīgo šo';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Uz šo adresi sūti tikai $asset tīklā $network.';
  }

  @override
  String get usdReceiveCreating => 'Iestata tavu adresi.';

  @override
  String get receiveAlsoAccepts => 'Pieņem arī';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Monētas vēl ielādējas. Mēģini vēlreiz pēc brīža.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Izvēlies, kas tev tiek sūtīts. Tas pienāk kā bitcoin.';

  @override
  String get receivePickNetwork => 'Kurš tīkls?';

  @override
  String get betAdvancedSale => 'Papildu pārdošana';

  @override
  String get betSaleStatusChecked => 'Pārdošanas statuss pārbaudīts';

  @override
  String get betSaleStatusCheckedDetail =>
      'Pārskati pozīcijas un atvērtos rīkojumus, lai redzētu pārdošanas rezultātu.';

  @override
  String get betSoldConfirming => 'Pārdots · apstiprina';

  @override
  String get betSaleNotMatched =>
      'Par tavu cenu vairs nebija pircēju, tāpēc nekas netika pārdots. Tavas daļas ir drošībā.';

  @override
  String get betSaleFailedOnChain =>
      'Pārdošana tika sapārota, bet tīklā netika izpildīta. Daļas joprojām ir tavas.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Pārdotas $sold no $total daļām par $price. $remaining daļas joprojām tiek pārdotas par tavu cenu.';
  }

  @override
  String get betSaleSettlingNote =>
      'Norēķins notiek tīklā. Tavs atlikums drīz atjaunosies.';

  @override
  String get betPlacingPrediction => 'Veic prognozi…';

  @override
  String get betMatchedConfirming => 'Sapārots · apstiprina';

  @override
  String get betSettingUpWallet => 'Iestata tavu prognožu maku…';

  @override
  String get betSetupSlow =>
      'Tavs Prognožu konts vēl tiek iestatīts. Tas var aizņemt minūti. Drīz mēģini vēlreiz.';

  @override
  String get betSetupFailed =>
      'Tava Prognožu konta iestatīšanu neizdevās pabeigt. Tava nauda ir drošībā. Mēģini vēlreiz.';

  @override
  String get betVenueBalanceRefused =>
      'Šim tirgum nepietiek atlikuma vai atļaujas. Tava nauda ir drošībā. Mēģini ar mazāku summu.';

  @override
  String get betVenueSettling =>
      'Polymarket vēl norēķina iepriekšēju darījumu tavā atlikumā. Tava nauda ir drošībā. Mēģini vēlreiz pēc brīža.';

  @override
  String get betDepositStillConverting =>
      'Tavs depozīts vēl tiek sagatavots lietošanai. Mēģini vēlreiz pēc brīža.';

  @override
  String get betPreviousStillPlacing =>
      'Tava pēdējā prognoze vēl tiek iesniegta. Pēc brīža pārbaudi tās statusu.';

  @override
  String get betApprovingSpend => 'Piešķir atļauju…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Nopirktas $bought no $total daļām par $price. Par tavu cenu vairs nebija pārdevēju, tāpēc pārējais netika nopirkts.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Pārdotas $sold no $total daļām par $price. Par tavu cenu vairs nebija pircēju, tāpēc pārējais netika pārdots.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Nopirktas $bought no $total daļām par $price. Pārējais gaida par tavu cenu sadaļā Atvērtie rīkojumi.';
  }

  @override
  String get betBuyNotMatched =>
      'Par tavu cenu vairs nebija pārdevēju, tāpēc nekas netika nopirkts. Tava nauda netika iztērēta.';

  @override
  String get betBuyFailedOnChain =>
      'Prognoze tika sapārota, bet tīklā netika izpildīta. Tava nauda netika iztērēta.';

  @override
  String get sendAlsoSendsTo => 'Sūta arī uz';

  @override
  String get ledgerSellOrderType => 'Rīkojuma veids';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Šie nosacījumi ir fiksēti. Tavs Ledger pārskata un paraksta tieši šo rīkojumu.';

  @override
  String get betSharesToSell => 'Pārdodamās daļas';

  @override
  String get betPricePerShare => 'Cena par daļu';

  @override
  String get betOrderDuration => 'Ilgums';

  @override
  String get betUntilCanceled => 'Līdz atcelšanai';

  @override
  String get advancedFillsNow => 'Izpildās tūlīt';

  @override
  String get advancedRests => 'Gaida grāmatā';

  @override
  String get betLimitOrderFilled => 'Limita rīkojums izpildīts';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Nopirktas $shares $outcome daļas par $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Izvēlieties cenu ar soli $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Izvēlieties cenu no $low līdz $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Mazākais rīkojums šeit ir $count daļas.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count daļas atvērtos rīkojumos';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Pārdošanai brīvas ir tikai $count daļas. Pārējās ir jūsu atvērtajos rīkojumos.';
  }

  @override
  String get ordersCancelAllTitle => 'Atcelt visus rīkojumus?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiks noņemti $count atvērti rīkojumi:',
      one: 'Tiks noņemts 1 atvērts rīkojums:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Paturēt rīkojumus';

  @override
  String get betOrderTypeRow => 'Rīkojuma veids';

  @override
  String get betReservedRow => 'Rezervēts';

  @override
  String get betProceedsToPredictions => 'Uz Prognozēm';

  @override
  String get betYourPosition => 'Tava pozīcija';

  @override
  String get betAdvancedSaleSellingAll => 'Pārdod visu pozīciju';

  @override
  String get moveWithdrawDestinationHint =>
      'Izvēlies, kas nonāk tavā tēriņu kontā.';

  @override
  String get moveDestDollarsSubtitle => 'Uz tavu Dolāru atlikumu';

  @override
  String get moveConversionOngoing => 'Notiek konvertēšana';

  @override
  String get quotedReceiveExpired =>
      'Šīs adreses derīgums ir beidzies. Nesūti vēl vienu maksājumu. Ja jau samaksāji, pārbaudi Aktivitāti.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Paredzams saņemt $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Tavs konts mainījās. Aizver šo un sāc no jauna.';

  @override
  String get onetimeRefundAddressTitle => 'Atgriešanas adrese';

  @override
  String get optionalLabel => 'Neobligāti';

  @override
  String get quotedReceiveReturnsTo => 'Atgriežas uz';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Atgriezts uz $address tīklā $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Apstiprini $amount izņemšanu ar tīkla maksu līdz $fee. Maksimālais norakstījums: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Neizdevās pārbaudīt tīkla aktivizācijas maksu. Mēģini vēlreiz.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Tīkla aktivizācijas maksa mainījās. Pārskati šo izņemšanu vēlreiz.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Atstāj pieejamu 1 USDC tīkla aktivizācijas maksai un mēģini vēlreiz.';

  @override
  String get salProgressPreparing => 'Gatavo atbildi…';

  @override
  String get salProgressReading => 'Lasa tavu jautājumu…';

  @override
  String get salProgressConnecting => 'Savieno detaļas…';

  @override
  String get salProgressWriting => 'Liek to vārdos…';

  @override
  String get salProgressChecking => 'Pārbauda detaļas…';

  @override
  String get receiveOwnRefundAddress =>
      'Atmaksām izmanto savu maciņa adresi, kurai nav vajadzīga piezīme vai tags.';

  @override
  String get standingDepositsRefund => 'Pieprasīt atmaksu';

  @override
  String get standingDepositsRefundRequested =>
      'Atmaksa pieprasīta. Tā vēl nav nosūtīta.';

  @override
  String get standingDepositsRefundNote =>
      'Atgriez šo iemaksu uz adresi, ko kontrolē avota tīklā. Var tikt piemērotas tīkla maksas.';

  @override
  String get standingDepositsOperatorRefund =>
      'Lai atgrieztu šo iemaksu, vajag pakalpojuma sniedzēja atbalstu.';

  @override
  String get standingDepositsUnknownRefund =>
      'Atmaksas statuss tiek pārbaudīts. Neiesniedz vēl vienu pieprasījumu.';

  @override
  String get activityNeedsReturn => 'Jāatgriež';

  @override
  String get activityReturnRequested => 'Atgriešana pieprasīta';

  @override
  String get betOrderAcceptedPendingFill =>
      'Rīkojums pieņemts. Pārbaudi pozīcijas un atvērtos rīkojumus, lai redzētu izpildi.';

  @override
  String get betAccountUnavailable =>
      'Neizdevās pārbaudīt tavu Prognožu kontu. Atsvaidzini Prognozes un mēģini vēlreiz.';

  @override
  String get betConnectionUnavailable =>
      'Neizdevās sazināties ar Polymarket. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String get betConnectionSlowNotSent =>
      'Tavs savienojums ir lēns, un šis rīkojums netika izpildīts.';

  @override
  String get betFeesUnavailable =>
      'Neizdevās pārbaudīt tirdzniecības maksas. Atsvaidzini aprēķinu un mēģini vēlreiz.';

  @override
  String get betMarketUnavailable =>
      'Šis tirgus nav gatavs pieņemt šo rīkojumu. Atsvaidzini tirgu un mēģini vēlreiz.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket noraidīja rīkojuma formātu. Rīkojums netika veikts.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Par šo cenu nav pieejams pietiekami daudz daļu. Mēģini mazāku summu vai pagaidi.';

  @override
  String get betSideMismatchStopped =>
      'Rīkojums neatbilda jūsu izvēlētajai pusei, tāpēc nekas netika iesniegts. Pārbaudiet savu izvēli un mēģiniet vēlreiz.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Par šo cenu tagad var izpildīt līdz $amount. Nekas netika nopirkts. Mēģiniet šo summu vai mazāku.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Cena pārvietojās uz $price, pāri jūsu limitam $limit, tāpēc nekas netika nopirkts. Mēģiniet vēlreiz par jauno cenu.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Līdz $price par daļu';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Mēģināt vēlreiz par $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Cena pārvietojās uz $price, zem jūsu limita $limit, tāpēc nekas netika pārdots. Mēģiniet vēlreiz par jauno cenu.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investēšana un Prognozes';

  @override
  String get walletsEvmKey => 'Investēšanas un Prognožu atslēga';

  @override
  String get walletsInvestingAccount => 'Investēšanas konts';

  @override
  String get walletsInvestingAccountNote =>
      'Tavi Investēšanas līdzekļi Hyperliquid atrodas šajā adresē. Tā ir tavas Investēšanas un Prognožu atslēgas adrese. Droši kopīgot. Tā nedod piekļuvi taviem līdzekļiem.';

  @override
  String get walletsPredictionsWallet => 'Prognožu maciņš';

  @override
  String get walletsPredictionsWalletNote =>
      'Tavi Prognožu līdzekļi atrodas šajā viedajā maciņā Polymarket, ko kontrolē tava Investēšanas un Prognožu atslēga. Droši kopīgot. Tas nedod piekļuvi taviem līdzekļiem.';

  @override
  String get walletsEvmNotSetUp => 'Vēl nav iestatīts';

  @override
  String get walletsEvmFormatStandard => 'Standarta formāts';

  @override
  String get walletsEvmFormatLegacy => 'Vecāks formāts';

  @override
  String get walletsPrivateKey => 'Privātā atslēga';

  @override
  String get walletsPrivateKeyWarning =>
      'Ikviens, kam ir šī atslēga, kontrolē tavus Investēšanas un Prognožu līdzekļus. Nekad nedalies ar to.';

  @override
  String get walletsShowPrivateKey => 'Rādīt atslēgu';

  @override
  String get walletsPrivateKeyCopied =>
      'Atslēga nokopēta. Starpliktuve tiks notīrīta pēc 60 sekundēm.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Neizdevās nolasīt šo atslēgu. Mēģini vēlreiz.';

  @override
  String get settingsNotifications => 'Paziņojumi';

  @override
  String get settingsNotificationsOn => 'Ieslēgti';

  @override
  String get settingsNotificationsOffTapToTurnOn =>
      'Izslēgti · Pieskaries, lai ieslēgtu';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Izslēgti · Ieslēdz ierīces Iestatījumos';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Ieslēdz Kute paziņojumus ierīces lietotnē Iestatījumi.';

  @override
  String get buyUnavailableTitle => 'Pirkšana nav pieejama';

  @override
  String get buyUnavailableBody =>
      'Šobrīd nav pieejamu pirkšanas pakalpojumu sniedzēju.';

  @override
  String get capabilityComingSoon => 'Drīzumā.';

  @override
  String get capabilityRegionRestricted =>
      'Šī funkcija ir ierobežota reģionā, kurā, šķiet, atrodas tavs interneta savienojums. Ja tu neesi tur, pārbaudi VPN iestatījumus.';

  @override
  String get capabilityUpdateRequired =>
      'Atjaunini Kute uz jaunāko versiju, lai izmantotu šo funkciju.';

  @override
  String get capabilityDeviceRestricted =>
      'Šī funkcija šajā ierīcē nav pieejama.';

  @override
  String get capabilityAccountRestricted =>
      'Šī funkcija tavam kontam vēl nav pieejama.';

  @override
  String get capabilityCountryUnknown =>
      'Neizdevās pārbaudīt tavu reģionu ar Kute. Mēģini vēlreiz.';

  @override
  String get capabilityPolicyUnavailable =>
      'Neizdevās pārbaudīt pieejamību ar Kute. Mēģini vēlreiz.';

  @override
  String get capabilityOfflineGrace =>
      'Kute šobrīd nav sasniedzams. Saskaņā ar pēdējo pārbaudi tas joprojām ir pieejams.';

  @override
  String get capabilityUnavailable => 'Šī funkcija Kute pašlaik nav pieejama.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Svira virs ${maxLeverage}x tavā reģionā nav pieejama.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider ir ierobežots reģionā, kurā, šķiet, atrodas tavs interneta savienojums. Ja tu neesi tur, pārbaudi VPN iestatījumus.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Neizdevās pārbaudīt pieejamību ar $provider. Mēģini vēlreiz.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Tirdzniecība tavā reģionā nav pieejama.';

  @override
  String get gateNotAvailableFromConnection => 'Nav pieejams no šī savienojuma';

  @override
  String get gatePredictionsUnavailable => 'Prognozes nav pieejamas';

  @override
  String get gateInvestingUnavailable => 'Investēšana nav pieejama';

  @override
  String get capabilityRegionTitle => 'Nav pieejams tavā reģionā';

  @override
  String get capabilityNotAvailableNow => 'Pašlaik nav pieejams';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Nav pieejams: $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Ja tu neesi tur, pārbaudi VPN iestatījumus.';

  @override
  String get checkConnection => 'Pārbaudīt savienojumu';

  @override
  String get gateUnavailableTitle => 'Nav pieejams';

  @override
  String get ledgerInvestingUnavailable =>
      'Investēšana ar Ledger pašlaik nav pieejama.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Prognozes ar Ledger pašlaik nav pieejamas.';

  @override
  String get salActionUnavailable => 'Šī darbība nav pieejama.';

  @override
  String get salPredictionMarketUnavailable =>
      'Šis prognožu tirgus nav pieejams.';

  @override
  String get salMarketUnavailable => 'Šis tirgus nav pieejams.';

  @override
  String get salOpenFromOrder =>
      'Lai izmantotu šo vadīklu, atver Jautāt Sal no rīkojuma.';

  @override
  String get salCouldNotOpenMarket =>
      'Neizdevās atvērt šo tirgu. Mēģini vēlreiz.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Neatbalstīts vai nederīgs adreses formāts';

  @override
  String get errorCopyDepositTermsChanged =>
      'Iemaksas nosacījumi mainījās. Mēģini vēlreiz.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Atkārtoti lietojamās iemaksas nosacījumi mainījās. Izmanto vienreizēju iemaksas adresi.';

  @override
  String get errorCopyFeesUnavailable =>
      'Neizdevās ielādēt maksas. Mēģini vēlreiz.';

  @override
  String get errorCopyWalletNameLength =>
      'Ievadi maciņa nosaukumu līdz 60 rakstzīmēm.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Izvēlies atbalstītu Bitcoin adreses veidu.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Ievadi derīgu 12 vārdu atkopšanas frāzi.';

  @override
  String get feeUiEstimatedFees => 'Aptuvenās maksas';

  @override
  String get feeUiNetworkActivation => 'Tīkla aktivizācija';

  @override
  String get feeUiNetworkActivationUpTo => 'Tīkla aktivizācija (līdz)';

  @override
  String get feeUiFeeSettingsUnavailable => 'Maksu iestatījumi nav pieejami';

  @override
  String get fillExecutionPrice => 'Izpildes cena';

  @override
  String get fillDirection => 'Virziens';

  @override
  String get fillId => 'Izpildes ID';

  @override
  String get ledgerTotalWithdrawal => 'Kopējā izņemšana';

  @override
  String get hlFillLiquidated => 'Pozīcija likvidēta';

  @override
  String get hlFillBoughtAsset => 'Aktīvs nopirkts';

  @override
  String get hlFillSoldAsset => 'Aktīvs pārdots';

  @override
  String get hlFillOpened => 'Pozīcija atvērta';

  @override
  String get hlFillClosed => 'Pozīcija slēgta';

  @override
  String get hlFillReversed => 'Pozīcija apgriezta';

  @override
  String get hlFillAdded => 'Pozīcija palielināta';

  @override
  String get hlFillReduced => 'Pozīcija samazināta';

  @override
  String get hlFillTradeFilled => 'Darījums izpildīts';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jauni paziņojumi',
      one: '$count jauns paziņojums',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Tavi paziņojumi';

  @override
  String get notificationsLoadFailedRetry =>
      'Neizdevās ielādēt paziņojumus. Mēģināt vēlreiz';

  @override
  String get notificationsEmpty =>
      'Šeit parādās noslēgtās prognozes un slēgtie darījumi.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Neizdevās atsvaidzināt darījumus. Mēģināt vēlreiz';

  @override
  String poweredByProvider(String provider) {
    return 'Nodrošina $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Mēs cītīgi strādājam, lai $title būtu pieejams Kute. Seko līdzi!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount pienāk · iemaksa tiek apstrādāta';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount aiziet · izņemšana tiek apstrādāta';
  }

  @override
  String get btcPredictPriceToBeat => 'Pārspējamā cena';

  @override
  String get liveBadge => 'Tiešraide';

  @override
  String get addWalletCreateNew => 'Izveidot jaunu maciņu';

  @override
  String get addWalletCreateNewSubtitle =>
      'Ātra iestatīšana ikdienas tēriņiem.';

  @override
  String get addWalletRecover => 'Atgūt maciņu';

  @override
  String get addWalletRecoverSubtitle => 'Atjauno ar 12/24 atkopšanas vārdiem.';

  @override
  String get addWalletSeedSignerSubtitle => 'Bezsaistes DIY parakstītājs';

  @override
  String get addWalletKruxSubtitle => 'Atvērtā koda bezsaistes parakstītājs';

  @override
  String get addWalletOther => 'Cits maciņš';

  @override
  String get addWalletOtherSubtitle => 'QR kods, fails vai ielīmēšana';

  @override
  String get addWalletTrackSubtitle =>
      'Uzraugi jebkuru Bitcoin adresi (tikai skatīšanai).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importēt $device';
  }

  @override
  String get addWalletImportWallet => 'Importēt maciņu';

  @override
  String get btcSetupSubtitle => 'Izveido jaunu maciņu vai atjauno esošu.';

  @override
  String get btcSetupCreateSubtitle =>
      'Atsevišķs maciņš ar jaunu 12 vārdu atkopšanas frāzi.';

  @override
  String get btcSetupRecoverTitle => 'Atgūt ar 12 vārdiem';

  @override
  String get btcSetupRecoverSubtitle =>
      'Atjauno savu Bitcoin maciņu ar tā atkopšanas frāzi.';

  @override
  String get btcSetupUnlockFirst => 'Pirms maciņa pievienošanas atbloķē Kute.';

  @override
  String get btcSetupCreateFailed =>
      'Neizdevās izveidot Bitcoin maciņu. Pārbaudi nosaukumu un mēģini vēlreiz.';

  @override
  String get btcSetupCreateTitle => 'Izveidot Bitcoin maciņu';

  @override
  String get btcSetupCreateBody =>
      'Sūti un saņem Bitcoin ar atsevišķu 12 vārdu atkopšanas frāzi.';

  @override
  String get btcSetupBackupTitle => 'Dublē savus 12 vārdus';

  @override
  String get btcSetupBackupBody =>
      'Pieraksti tos drošā vietā. Tie tev būs vajadzīgi, lai atgūtu šo maciņu.';

  @override
  String get btcSetupCreateOrRecover => 'Izveidot vai atgūt ar 12 vārdiem';

  @override
  String get kuteTagline01 =>
      'Vecā sistēma netika veidota tev. Tāpēc mēs izveidojām jaunu.';

  @override
  String get kuteTagline02 =>
      'Viņi padarīja naudu sarežģītu. Mēs to padarījām vienkāršu.';

  @override
  String get kuteTagline03 =>
      'Lai veidotu labklājību, tev nav vajadzīga atļauja.';

  @override
  String get kuteTagline04 => 'Tava nauda. Tava nākotne. Tavi noteikumi.';

  @override
  String get kuteTagline05 => 'Pieder mazliet šodien. Pieder sava nākotne rīt.';

  @override
  String get kuteTagline06 => 'Beidz īrēt savu nākotni. Sāc to veidot sev.';

  @override
  String get kuteTagline07 => 'Nākotne pieder tiem, kas to veido.';

  @override
  String get kuteTagline08 => 'Tu neesi atpalicis. Tu tikai sāc.';

  @override
  String get kuteTagline09 => 'Lielas lietas sākas ar mazumiņu.';

  @override
  String get kuteTagline10 => 'Grūtākais ir sākt. Tu jau to izdarīji.';

  @override
  String get kuteTagline11 => 'Gaišākas dienas nepienāks pašas. Tu tās veido.';

  @override
  String get kuteTagline12 =>
      'Labākais laiks sākt bija vakar. Otrs labākais ir tagad.';

  @override
  String get splashTagline => 'Pārmaiņas sākas ar tevi';

  @override
  String get shareCodeTitle => 'Uzaicini draugus, pelniet kopā';

  @override
  String get shareCodeStartUsing => 'Sākt lietot Kute';

  @override
  String get shareCodeSettingUp => 'Iestata tavu kodu…';

  @override
  String get shareCodeTimedOut =>
      'Tavs kods tiek veidots. To vari atrast jebkurā laikā sadaļā Iestatījumi → Ieteikumu programma.';

  @override
  String get referrerCaptureInvalid =>
      'Neizdevās pārbaudīt tavu uzaicinājuma kodu. Ja tev tāds ir, ievadi to manuāli.';

  @override
  String get referrerCodeNotFound =>
      'Šādu kodu neizdevās atrast. Pārbaudi to vēlreiz ar draugu.';

  @override
  String get referrerCodeNetwork =>
      'Neizdevās pārbaudīt kodu. Pārbaudi savienojumu un mēģini vēlreiz.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier partnera uzaicinājums';
  }

  @override
  String get referrerGotCode => 'Tev ir drauga kods?';

  @override
  String get referrerCodeAdded => 'Kods pievienots';

  @override
  String get referrerAddLater =>
      'To vari pievienot arī vēlāk sadaļā Iestatījumi → Ieteikumu programma (7 dienu laikā).';

  @override
  String get referrerSkip => 'Izlaist, man nav koda';

  @override
  String get recoverBtcFailed =>
      'Neizdevās atgūt Bitcoin maciņu. Pārbaudi 12 vārdus un mēģini vēlreiz.';

  @override
  String get recoverOriginalAddressType => 'Sākotnējais adreses veids';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Izvēlies veidu, ko izmanto atjaunojamais maciņš.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adreses sākas ar $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Izveidots $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Atrasts šajā ierīcē. Pirms atjaunošanas pārbaudi, vai atlikums izskatās pareizs.';

  @override
  String get recoverOlderVersionSection => 'No vecākas versijas šajā tālrunī';

  @override
  String get recoverOlderVersionWallet => 'Maciņš no vecākas versijas';

  @override
  String get recoverOlderVersionNeedsPin => 'Atveras ar tās versijas PIN kodu';

  @override
  String get recoverOlderVersionIcloud => 'Saglabāts iCloud atslēgu saišķī';

  @override
  String get recoverOlderVersionEnterPin => 'Ievadiet tās versijas PIN kodu';

  @override
  String get recoverOlderVersionFailed => 'Šo kopiju neizdevās atjaunot.';

  @override
  String get restoreRescueOfferBody =>
      'Jūsu maciņu kopijas no vecākas Kute versijas vēl ir šajā tālrunī. Izmantot tās, nevis sākt no jauna?';

  @override
  String get restoreRescueOfferConfirm => 'Izmantot saglabātās kopijas';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Apstiprini, lai atvērtu $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Izveidot jaunu maciņu';

  @override
  String get btcSetupWalletNameHint => 'Maciņa nosaukums';

  @override
  String get salControlUnavailable => 'Šī vadīkla šajā ekrānā nav pieejama.';

  @override
  String get salChatWith => 'Tērzēt ar Sal';

  @override
  String get salUnavailable => 'Sal šobrīd nav pieejams.';

  @override
  String get salDisclaimer =>
      'Faktiska MI informācija. Nav investīciju padoms.';

  @override
  String get salAskQuestionHint => 'Uzdod jautājumu';

  @override
  String get salStopResponse => 'Apturēt atbildi';

  @override
  String get salSendQuestion => 'Sūtīt jautājumu';

  @override
  String get salPrivateDetailsRemoved => 'Privātā informācija noņemta';

  @override
  String get salPrivateInputBlocked =>
      'Noņem privātu informāciju, piemēram, maciņu adreses, atkopšanas frāzes, e-pasta adreses vai personīgo kontu summas, un tad uzdod vispārīgu jautājumu.';

  @override
  String get salAlreadyAccepted =>
      'Šis jautājums jau tika pieņemts. Tas neizmantoja vēl vienu jautājumu no tava dienas limita.';

  @override
  String get salResponseStopped => 'Atbilde apturēta.';

  @override
  String get salResponseStoppedEarly => 'Atbilde apturēta pirms pabeigšanas.';

  @override
  String get salResetNextDaily => 'nākamajā dienas atjaunošanā';

  @override
  String salResetAt(String time, String day, String month) {
    return '$day.$month. plkst. $time';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Tu esi izmantojis šodienas jautājumus. Tavs limits atjaunosies $reset. Tirgus joprojām vari meklēt.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'pēc aptuveni $minutes minūtēm';
  }

  @override
  String get salRetryInAMinute => 'pēc aptuveni minūtes';

  @override
  String get salRetryInAMoment => 'pēc brīža';

  @override
  String salRateLimited(String when) {
    return 'Pagaidām esi sasniedzis jautājumu limitu. Jautā vēlreiz $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Atvaino, šobrīd nevarēju to salikt kopā. Varbūt pārformulē?';

  @override
  String get salStubReceiveLightning =>
      'Kute pieskaries Saņemt un izvēlies tēriņu maciņu. Vari kopīgot tā Lightning adresi vai QR. Lai pieprasītu konkrētu summu, atver “Vairāk iespēju”, izvēlies “Pieprasīt konkrētu summu”, ievadi summu un pieskaries “Izveidot pieprasījumu”. Kopīgo pieprasījumu vai QR ar sūtītāju. Parasts Bitcoin, aparatūras vai tikai skatīšanās konts saņem on-chain; lai saņemtu ar Lightning, izvēlies tēriņu maciņu.';

  @override
  String get salStubReceiveBitcoin =>
      'Kute pieskaries Saņemt un izvēlies kontu, kuram jāsaņem Bitcoin. Kopīgo tā Bitcoin adresi vai QR ar sūtītāju. Tēriņu maciņš atbalsta arī Lightning. Parasts Bitcoin konts saņem tieši on-chain.';

  @override
  String get salStubSendBuy =>
      'Kute pieskaries Saņemt, lai saņemtu Bitcoin no cita maciņa. Lai pirktu, sākumā pieskaries Pirkums un seko Cash App pirkšanas plūsmai. Lai sūtītu, pieskaries Sūtīt, izvēlies avota kontu, ievadi summu un tad noskenē vai ielīmē saņēmēju laukā “Sūtīt uz”. Pārskati galamērķi un maksu, tad apstiprini maksājumu. Parastie Bitcoin konti sūta on-chain; tēriņu maciņš atbalsta arī Lightning. Investēšanas pozīcijas atvēršana uz bitcoin neieliek Bitcoin maciņā.';

  @override
  String get salStubWallets =>
      'Kute ir tēriņu maciņš Bitcoin un Lightning. Sadaļā Pievienot maciņu “Bitcoin maciņš” izveido atsevišķu on-chain kontu ar jaunu 12 vārdu atkopšanas frāzi vai atgūst esošu frāzi. Tā dublējums sadaļā Seeds ir redzams atsevišķi. Tikai skatīšanās konti uzrauga Bitcoin, neglabājot parakstīšanas atslēgas. Visus atkopšanas vārdus glabā privāti un ievadi tos tikai maciņa atkopšanas ekrānā, nekad Sal.';

  @override
  String get salStubLimitOrder =>
      'Limita rīkojums nosaka augstāko cenu, ko maksāsi, pērkot, vai zemāko cenu, ko pieņemsi, pārdodot. Tas var izpildīties daļēji vai palikt neizpildīts, ja tirgus nesasniedz šo cenu.';

  @override
  String get salStubLeverage =>
      'Svira rada lielāku pozīcijas apjomu nekā marža, kas to nodrošina. Tā palielina gan peļņu, gan zaudējumus. Likvidācija var notikt, kad marža vairs neatbilst tirgus uzturēšanas prasībai.';

  @override
  String get salStubFunding =>
      'Beztermiņa līgumiem nav termiņa beigu. Finansējuma maksājumi starp garajām un īsajām pozīcijām palīdz noturēt līguma cenu tuvu tā atsauces cenai. Likme un tas, kurš maksā, var mainīties.';

  @override
  String get salStubRecoveryPhrase =>
      'Atkopšanas frāze var atjaunot piekļuvi maciņam. Ikviens, kam tā ir, var spēt kontrolēt maciņu. Glabā to privāti un nekad neielīmē to Sal vai atbalsta čatā.';

  @override
  String get salStubApy =>
      'APY apraksta gada ienesīgumu, kas ietver procentu kapitalizāciju. Parādītā likme var mainīties un negarantē nākotnes ienesīgumu.';

  @override
  String get salStubPredictionMarket =>
      'Prognožu tirgū tirgo līgumus, kas saistīti ar noteiktu notikumu. Rezultātu nosaka tirgus publicētie noslēgšanas noteikumi. Cenas atspoguļo tirdzniecības aktivitāti un negarantē iznākumu.';

  @override
  String get salStubStocksPerps =>
      'Akcija nozīmē daļu uzņēmuma īpašumtiesību. Beztermiņa līgums ir atvasināts instruments bez termiņa beigām, un tam var būt finansējuma un likvidācijas risks. Ar akciju saistīts beztermiņa līgums nedod īpašumtiesības uz uzņēmuma akcijām.';

  @override
  String get salStubOffline =>
      'Sal šobrīd nevar iegūt aktuālu publisku informāciju. Mēģini vēlreiz pēc brīža. Tu joprojām vari uzdot vispārīgu jautājumu par rīkojumu veidiem, sviru vai prognožu tirgiem.';

  @override
  String get salStubLiveUnavailable => 'Aktuālā informācija nav pieejama.';

  @override
  String searchNoResultsFor(String query) {
    return 'Nav rezultātu vaicājumam “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Raksti, lai meklētu tirgus';

  @override
  String get searchMarketsHint => 'Meklēt tirgus';

  @override
  String get searchYourWallet => 'Meklēt maciņā';

  @override
  String get searchNoMatchingActivity => 'Nav atbilstošas aktivitātes';

  @override
  String searchYourPosition(String outcome) {
    return 'Tava pozīcija · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vēl $count veidi, kā tirgot $ticker',
      one: 'Vēl 1 veids, kā tirgot $ticker',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Meklē tirgus…';

  @override
  String get searchFilterAll => 'Visi';

  @override
  String get searchSearching => 'Meklē…';

  @override
  String get salViewMarket => 'Skatīt tirgu';

  @override
  String get salPredictionsMarket => 'Prognožu tirgus';

  @override
  String get salMarket => 'Tirgus';

  @override
  String get salStockLinkedInvestingMarket =>
      'Ar akcijām saistīts Investēšanas tirgus';

  @override
  String get salCryptoInvestingMarket => 'Kriptovalūtu Investēšanas tirgus';

  @override
  String get salSpotMarket => 'Spot tirgus';

  @override
  String get salStockLinkedSpotMarket => 'Ar akcijām saistīts spot tirgus';

  @override
  String get salInvestingMarket => 'Investēšanas tirgus';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Publiskā aktivitāte';

  @override
  String get salMarkPrice => 'Atzīmes cena';

  @override
  String get salResolutionRules => 'Noslēgšanas noteikumi';

  @override
  String get salStockLinkedDisclaimer =>
      'Ar akcijām saistīts produkts, nevis pamatā esošo akciju īpašumtiesības.';

  @override
  String salAsOf(String date) {
    return 'Uz $date';
  }

  @override
  String get salShowLess => 'Rādīt mazāk';

  @override
  String salShowMore(int count) {
    return 'Rādīt vēl $count';
  }

  @override
  String salTransactionDate(String date) {
    return 'Darījums: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Atklāts: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Neizdevās atvērt šo avotu.';

  @override
  String get tnPredictionWon => 'Prognoze uzvarēta';

  @override
  String get tnPredictionLost => 'Prognoze zaudēta';

  @override
  String get tnPredictionSettled => 'Prognoze noslēgta';

  @override
  String get tnPredictionBought => 'Prognoze nopirkta';

  @override
  String get tnPredictionSold => 'Prognoze pārdota';

  @override
  String get tnTradeClosedProfit => 'Darījums slēgts ar peļņu';

  @override
  String get tnTradeClosed => 'Darījums slēgts';

  @override
  String get tnClosingFill => 'Slēgšanas izpilde';

  @override
  String get tnSettlementPayout => 'Norēķina izmaksa';

  @override
  String get tnPositionCostBasis => 'Pozīcijas izmaksu bāze';

  @override
  String get tnReturnLessCost => 'Atdeve mīnus izmaksu bāze';

  @override
  String get tnProfitDetails => 'Peļņas detaļas';

  @override
  String get tnFeesMayAffect => 'Papildu maksas var ietekmēt neto peļņu';

  @override
  String get tnResult => 'Rezultāts';

  @override
  String get tnCheckClaimStatus =>
      'Atver Pozīcijas, lai pārbaudītu saņemšanas statusu';

  @override
  String get tnNetProfit => 'Neto peļņa';

  @override
  String get tnTradingPnl => 'Darījumu peļņa';

  @override
  String get tnAllTradingFees => 'Visas darījumu maksas';

  @override
  String get tnFunding => 'Saņemtais / samaksātais finansējums';

  @override
  String get tnIncludes => 'Ietver';

  @override
  String get tnIncludesAllCloses =>
      'Atvēršanu, daļējas slēgšanas un galīgo slēgšanu';

  @override
  String get tnClosedPnlExchange => 'Slēgtā peļņa (birža)';

  @override
  String get tnFillFee => 'Izpildes maksa';

  @override
  String get tnFilledSize => 'Izpildītais apjoms';

  @override
  String get tnFillPrice => 'Izpildes cena';

  @override
  String get tnAccounting => 'Uzskaite';

  @override
  String get tnSeeTradeHistory =>
      'Visas maksas un finansējumu skati darījumu vēsturē';

  @override
  String get tnClaimCredited => 'Saņemšana ieskaitīta';

  @override
  String get tnAverageFillPrice => 'Vidējā izpildes cena';

  @override
  String get tnTransaction => 'Darījums';

  @override
  String get tnFullPosition => 'Visa pozīcija';

  @override
  String get tnPrediction => 'Prognoze';

  @override
  String txValueAtTx(String value, String change) {
    return 'Vērtība darījuma brīdī: $value  ($change%)';
  }

  @override
  String get txTypeToken => 'Žetons';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain izņemšana';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Nezināms';

  @override
  String get openInvestPlacementFailed => 'Veikšana neizdevās';

  @override
  String get openInvestUpdatingPosition => 'Atjaunina pozīciju…';

  @override
  String get openInvestOpenPredictions => 'Atvērtās prognozes';

  @override
  String get openInvestPositionsUnavailable => 'Pozīcijas nav pieejamas';

  @override
  String get openInvestNoOpenPredictions => 'Nav atvērtu prognožu';

  @override
  String get openInvestNoOpenInvestments => 'Nav atvērtu investīciju';

  @override
  String openInvestHeld(String amount) {
    return '$amount turējumā';
  }

  @override
  String get walletNotFound => 'Maciņš nav atrasts';

  @override
  String get settingsSupportInfo => 'Atbalsta informācija';

  @override
  String get settingsAppVersion => 'Lietotnes versija';

  @override
  String get settingsAffiliateId => 'Lietotāja numurs';

  @override
  String get settingsAffiliateIdNotRegistered => 'Vēl nav reģistrēts';

  @override
  String get feeVendorLightningRouting => 'Lightning maršrutēšana';

  @override
  String liveSince(String time) {
    return 'kopš $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth atļauja liegta. Iespējo to Iestatījumos.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth nav pieejams. Ieslēdz Bluetooth un mēģini vēlreiz.';

  @override
  String get jadeScanFailed => 'Bluetooth meklēšana neizdevās. Mēģini vēlreiz.';

  @override
  String get jadeDisconnected =>
      'Jade atvienojās. Savieno no jauna un mēģini vēlreiz.';

  @override
  String get jadePinAuthFailed =>
      'PIN autentifikācija neizdevās. Mēģini vēlreiz.';

  @override
  String get jadeNotConnected => 'Jade nav savienots vai autentificēts';

  @override
  String get jadeCancelledOnDevice => 'Darbība tika atcelta Jade ierīcē.';

  @override
  String get jadeBadParams =>
      'Uz Jade nosūtīti nederīgi parametri. Mēģini vēlreiz.';

  @override
  String get jadeCommunicationError =>
      'Saziņas kļūda ar Jade. Savieno no jauna.';

  @override
  String get jadeLocked => 'Jade nav atbloķēts. Ievadi savu PIN.';

  @override
  String get jadeWrongPin =>
      'Ievadīts nepareizs PIN. Ņem vērā: pēc 3 neveiksmīgiem mēģinājumiem ierīce tiks atiestatīta.';

  @override
  String get jadeNotAJade =>
      'Ierīce nav Blockstream Jade. Pārbaudi savu ierīci.';

  @override
  String get jadeNotFound =>
      'Jade netika atrasts. Pārbaudi:\n1. Jade ir ieslēgts\n2. Bluetooth ir iespējots Jade un tavā tālrunī\n\nPadoms: xpub vari noskenēt arī QR režīmā.';

  @override
  String get jadePinServerUnreachable =>
      'Nevar sazināties ar PIN serveri. Pārbaudi interneta savienojumu vai izmanto QR režīmu.';

  @override
  String get jadePinServerEmpty =>
      'PIN serveris atgrieza tukšu atbildi. Pārbaudi interneta savienojumu vai mēģini QR režīmu.';

  @override
  String get jadePinServerBlockstream =>
      'Nevar sazināties ar Blockstream PIN serveri. Pārbaudi interneta savienojumu vai izmanto QR režīmu.';

  @override
  String get betConfirmedAppearing => 'Apstiprināts. Parādās tavās prognozēs…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Tava iemaksa pienāca. Kopš apstiprināšanas cenas ir mainījušās. Atver rīkojumu vēlreiz, lai to veiktu.';

  @override
  String get hlFundsTimeout => 'Līdzekļi nepienāca laikā. Mēģini vēlreiz.';

  @override
  String get betAutofireFundsTimeout =>
      'Tavi līdzekļi ir drošībā tavā Polymarket atlikumā, bet prognozi neizdevās veikt automātiski. Atver Prognozes un pieskaries, lai to veiktu vēlreiz. Tam vajadzētu notikt uzreiz.';

  @override
  String get betAutofireBookUnavailable =>
      'Neizdevās sazināties ar Polymarket, lai veiktu prognozi. Tavi līdzekļi ir drošībā tavā Polymarket atlikumā. Mēģini vēlreiz.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Iemaksas Investēšanā īslaicīgi nav pieejamas.';

  @override
  String get movePredictionsWalletNotReady => 'Prognožu maciņš vēl nav gatavs.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Prognozes šobrīd nav sasniedzamas. Nekas netika nosūtīts. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get moveDepositRouteUnavailable =>
      'Šis iemaksas maršruts īslaicīgi nav pieejams. Mēģini vēlāk.';

  @override
  String get moveWalletNotReady =>
      'Maciņš vēl nav gatavs. Mēģini vēlreiz pēc brīža.';

  @override
  String get moveSelectCurrency => 'Izvēlies valūtu';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Atver Prognozes un izvēlies Padarīt līdzekļus pieejamus, lai apstiprinātu savā Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Aptuvenās konvertēšanas izmaksas';

  @override
  String get moveNotQuoted => 'Nav norādīts';

  @override
  String get moveCashAppMayCharge => 'Cash App var iekasēt papildu maksas.';

  @override
  String get moveAvailableCaption => 'pieejams';

  @override
  String moveFeeAbout(String amount) {
    return 'Maksa aptuveni $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount no $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount uz $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankas pārskaitījumi drīzumā.';

  @override
  String get moveShownBeforeSigning => 'Redzams pirms parakstīšanas';

  @override
  String get movePurchaseFee => 'Pirkuma maksa';

  @override
  String get moveAddFunds => 'Pievienot līdzekļus';

  @override
  String get moveHintAWallet => 'maciņu';

  @override
  String moveHintTwo(String first, String second) {
    return '$first vai $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Izvēlies, no kurienes nāk nauda: $list.';
  }

  @override
  String get moveBuyFrom => 'Pirkt no';

  @override
  String get moveMoveFrom => 'Pārvietot no';

  @override
  String get moveMoveTo => 'Pārvietot uz';

  @override
  String get moveSelectedBadge => 'ATLASĪTS';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Tiešraides raunds';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset augšup vai lejup $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Mērķis $price';
  }

  @override
  String get predictPastRounds => 'Iepriekšējie raundi';

  @override
  String get predictNoOpenMarketsCategory =>
      'Šajā kategorijā pašlaik nav atvērtu tirgu';

  @override
  String predictSharesCount(String count) {
    return '$count daļas';
  }

  @override
  String predictStartsIn(String time) {
    return 'Sākas pēc $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Tiešraide · Beidzas pēc $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Beidzas pēc $time';
  }

  @override
  String get predictYesChance => 'Iespēja “Jā”';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome vadībā';
  }

  @override
  String get betSlipBalanceUpdating => 'Atjaunina atlikumu…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Pieejams $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Papildu prognoze';

  @override
  String betSlipLimitAt(String price) {
    return 'Limits · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Gaida par tavu cenu, līdz tiek izpildīts vai tu to atcel. Tas var nekad neizpildīties.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Izpildās uzreiz par pašreizējo tirgus cenu, maksājot līdz $slippage% vairāk, ja cena mainās, pirms tas tiek izpildīts.';
  }

  @override
  String get slipExpertSettings => 'Eksperta iestatījumi';

  @override
  String get betSlipEstimatedShares => 'Aptuvenās daļas';

  @override
  String get betSlipFromPredictions => 'No Prognozēm';

  @override
  String marketCardStartsIn(String time) {
    return 'Sākas pēc $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Sākas $date';
  }

  @override
  String get marketCardSoon => 'drīz';

  @override
  String get pmOrdersConnectLedger =>
      'Savieno Prognožu tirdzniecību šim Ledger, lai ielādētu rīkojumus.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Neizdevās atcelt visus rīkojumus. Mēģini vēlreiz.';

  @override
  String get ordersCancelAll => 'Atcelt visus';

  @override
  String get betHistoryTitle => 'Prognožu vēsture';

  @override
  String get betHistoryEmpty => 'Vēl nav prognožu';

  @override
  String get betHistoryEmptyBody =>
      'Šeit būs redzamas tavas veiktās, uzvarētās un zaudētās prognozes.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Nav atbilstību: $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Meklēt: $title';
  }

  @override
  String get clearRulesTitle => 'Tirgus noteikumi';

  @override
  String get clearRulesUnavailable =>
      'Pilnos noslēgšanas noteikumus šobrīd neizdevās ielādēt. Tu joprojām vari notīrīt šo pozīciju.';

  @override
  String get marketResolved => 'Tirgus noslēgts';

  @override
  String get slipDependsOnPosition => 'Atkarīgs no tavas atvērtās pozīcijas';

  @override
  String get slipEnterLimitPrice => 'Ievadi limita cenu.';

  @override
  String get slipEnterStartEndPrices => 'Ievadi sākuma un beigu cenas.';

  @override
  String get slipScaleMinOrders =>
      'Pakāpju rīkojumam vajag vismaz 2 rīkojumus.';

  @override
  String get slipTwapDurationRange =>
      'Ilgumam jābūt no 5 minūtēm līdz 7 dienām.';

  @override
  String get slipEnterTriggerPrice => 'Ievadi aktivizācijas cenu.';

  @override
  String get slipTpAboveEntry => 'Take profit jābūt virs ieejas cenas.';

  @override
  String get slipTpBelowEntry => 'Take profit jābūt zem ieejas cenas.';

  @override
  String get slipSlBelowEntry => 'Stop loss jābūt zem ieejas cenas.';

  @override
  String get slipSlAboveEntry => 'Stop loss jābūt virs ieejas cenas.';

  @override
  String get slipTrailingBelow100 => 'Ievadi slīdošo attālumu zem 100%.';

  @override
  String get slipEnterTrailingDistance => 'Ievadi slīdošo attālumu.';

  @override
  String get slipEnterActivationPrice => 'Ievadi aktivizācijas cenu.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Tev ir $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Tev nav $coin, ko pārdot.';
  }

  @override
  String get slipWaitingForPrice => 'Gaida cenu…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Papildu';
  }

  @override
  String get slipMarketOrder => 'Tirgus rīkojums';

  @override
  String get slipLimitOrder => 'Limita rīkojums';

  @override
  String get slipReduceOnly => 'Tikai samazināt';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Tikai maker';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent% maks. cenu novirze';
  }

  @override
  String get slipScaleOrder => 'Pakāpju rīkojums';

  @override
  String get slipStopLimit => 'Stop limits';

  @override
  String get slipStopMarket => 'Stop tirgus';

  @override
  String get slipTakeLimit => 'Take limits';

  @override
  String get slipTakeMarket => 'Take tirgus';

  @override
  String get slipTwapOrder => 'TWAP rīkojums';

  @override
  String get slipScale => 'Pakāpes';

  @override
  String get slipProtectPosition => 'Aizsargāt šo pozīciju';

  @override
  String get slipAttachTrailing => 'Pievienot slīdošo stop';

  @override
  String get slipTrailingExplainLong =>
      'Seko maksimumam un pārdod pozīciju, kad cena nokrītas par tavu attālumu. Tiek izvietots, tiklīdz rīkojums izpildās.';

  @override
  String get slipTrailingExplainShort =>
      'Seko minimumam un atpērk pozīciju, kad cena paceļas par tavu attālumu. Tiek izvietots, tiklīdz rīkojums izpildās.';

  @override
  String get slipPercent => 'Procenti';

  @override
  String get slipDistancePercent => 'Attālums (%)';

  @override
  String get slipDistance => 'Attālums';

  @override
  String get slipActivationPrice => 'Aktivizācijas cena';

  @override
  String get slipStartFollowingAtPrice => 'Sākt sekot pie cenas';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Rīkojums izpildījās, bet slīdošais stop netika izvietots: $reason';
  }

  @override
  String get slipCross => 'Kopīgā';

  @override
  String get slipIsolated => 'Izolētā';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Maks. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Tikai izolētā marža. Šis tirgus neatbalsta kopīgo maržu.';

  @override
  String slipHeld(String amount) {
    return 'Turējumā: $amount';
  }

  @override
  String get slipTotalMargin => 'Kopējā marža';

  @override
  String get slipStartPrice => 'Sākuma cena';

  @override
  String get slipEndPrice => 'Beigu cena';

  @override
  String get slipNumberOfOrders => 'Rīkojumu skaits';

  @override
  String get slipTwapMinutes => 'Ilgums (minūtes, min. 5)';

  @override
  String get slipRandomizeTiming => 'Nejaušs apakšrīkojumu laiks';

  @override
  String get slipTriggerPrice => 'Aktivizācijas cena';

  @override
  String get slipPostOnlyOption => 'Tikai maker (ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Tikai samazināt (nekad neatver jaunu pozīciju)';

  @override
  String get slipTimeInForce => 'Derīguma laiks';

  @override
  String get slipAttachTpSl => 'Pievienot take profit / stop loss';

  @override
  String get slipTakeProfitPrice => 'Take profit cena';

  @override
  String get slipStopLossPrice => 'Stop loss cena';

  @override
  String get slipVerbBuys => 'pērk';

  @override
  String get slipVerbSells => 'pārdod';

  @override
  String get slipVerbGoesLong => 'atver garo pozīciju';

  @override
  String get slipVerbGoesShort => 'atver īso pozīciju';

  @override
  String get slipMarginCross => 'kopīgā';

  @override
  String get slipMarginIsolated => 'izolētā';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' ar ${leverage}x sviru ($mode marža)';
  }

  @override
  String get slipReduceSentence =>
      ' Tas var tikai samazināt tavu pozīciju, nekad neatvērt jaunu.';

  @override
  String get slipTpSlSentence =>
      ' Pievienoti take profit un stop loss, kas slēdz pozīciju, kad tiek sasniegti.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb daļu $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Izpildās tagad par labāko pieejamo cenu, līdz $slippage% no pašreizējās cenas; tas $action.$extra';
  }

  @override
  String get slipTifIoc => ' Viss, kas netiek izpildīts uzreiz, tiek atcelts.';

  @override
  String get slipTifAlo =>
      ' Tas vienmēr gaida rīkojumu grāmatā (tikai maker), tāpēc maksā maker maksu.';

  @override
  String get slipTifGtc =>
      ' Tas gaida rīkojumu grāmatā, līdz tiek izpildīts vai atcelts.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Gaida pie $price un izpildās tikai par šo vai labāku cenu; tas $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Izvieto $count limita rīkojumus starp $start un $end; katrs $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Sadala rīkojumu mazos tirgus rīkojumos $minutes minūšu laikā, lai sekotu vidējai cenai; tas $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Gaida, līdz $coin cena sasniedz $trigger, tad nosūta tirgus rīkojumu, kas $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Gaida, līdz $coin cena sasniedz $trigger, tad izvieto limita rīkojumu par $limit, kas $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Fiksē peļņu: kad $coin sasniedz $trigger, tirgus rīkojums $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Fiksē peļņu: kad $coin sasniedz $trigger, limita rīkojums par $limit $action.$extra';
  }

  @override
  String get slipPositionValue => 'Pozīcijas vērtība';

  @override
  String get slipEstLiquidation => 'Aptuv. likvidācija';

  @override
  String get slipNotional => 'Nominālvērtība';

  @override
  String get slipEstEntry => 'Aptuv. ieeja';

  @override
  String get slipRange => 'Diapazons';

  @override
  String slipLegsCount(int count) {
    return 'Daļas: $count';
  }

  @override
  String get slipOver => 'Laikā';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Aktivizācija';

  @override
  String get slipLiqNoteCross =>
      'Aprēķināts no tava konta pašu kapitāla, tavas sviras un Hyperliquid uzturēšanas maržas (puse no sākotnējās maržas pie maksimālās sviras). To ietekmē citas pozīcijas, maksas un finansējums; galīgo vērtību pēc izpildes nosaka platforma.';

  @override
  String get slipLiqNoteIsolated =>
      'Aprēķināts no tavas maržas, tavas sviras un Hyperliquid uzturēšanas maržas (puse no sākotnējās maržas pie maksimālās sviras). To ietekmē maksas, finansējums un lielo pozīciju līmeņi; galīgo vērtību pēc izpildes nosaka platforma.';

  @override
  String slipWideSpread(String percent) {
    return 'Liela cenu starpība: $percent%. Tirgus rīkojumi šeit var izpildīties ievērojami tālu no vidējās cenas.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Veikt $side $coin limitu';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Veikt $count pakāpju $side rīkojumus';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Sākt TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Veikt stop rīkojumu';

  @override
  String get slipCtaTakeProfit => 'Veikt take profit';

  @override
  String get closeMarketUnavailable => 'Tirgus nav pieejams. Mēģini vēlāk.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Šim tirgum rīkojuma detaļas nav pieejamas.';

  @override
  String closeTitle(String coin) {
    return 'Slēgt $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Slēgt $percent% tagad';
  }

  @override
  String get closeMarketCta => 'Slēgt par tirgus cenu';

  @override
  String get closeLimitCta => 'Slēgt ar limitu';

  @override
  String get closeStopMarketCta => 'Slēgt ar stop tirgus';

  @override
  String get closeStopLimitCta => 'Slēgt ar stop limitu';

  @override
  String get closeTakeMarketCta => 'Slēgt ar take tirgus';

  @override
  String get closeTakeLimitCta => 'Slēgt ar take limitu';

  @override
  String get closeTwapCta => 'Slēgt ar TWAP';

  @override
  String get closeTwapMinutes => 'Ilgums (minūtes, 5–10080)';

  @override
  String get trailingClose => 'Slēgt';

  @override
  String get trailingFollowsLowBuys =>
      'Seko minimumam un pērk, kad cena paceļas par tavu slīdošo attālumu.';

  @override
  String get trailingFollowsHighSells =>
      'Seko maksimumam un pārdod, kad cena nokrītas par tavu slīdošo attālumu.';

  @override
  String get trailingDistance => 'Slīdošais attālums';

  @override
  String get trailingDistanceUsd => 'Attālums (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktivizācijas cena (USD)';

  @override
  String get trailingPlace => 'Izvietot slīdošo stop';

  @override
  String get hlOrdersEmpty =>
      'Nav gaidošu rīkojumu.\nŠeit parādās rīkojumi, kas neizpildās uzreiz.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Tikai samazināt';

  @override
  String get hlOrdersTrailingStopMarket => 'Slīdošais stop tirgus';

  @override
  String get hlNoHistoryYet => 'Vēl nav vēstures';

  @override
  String get hlClosePosition => 'Slēgt pozīciju';

  @override
  String get hlLongsPayShorts => 'Garās pozīcijas maksā īsajām';

  @override
  String get hlShortsPayLongs => 'Īsās pozīcijas maksā garajām';

  @override
  String get hlChartEntry => 'Ieeja';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Tava ieeja $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidācija $price';
  }

  @override
  String get hlPositionYouPutIn => 'Tavs ieguldījums';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x svira';
  }

  @override
  String get hlPositionNoLeverage => 'Bez sviras';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Tagad vērts $amount';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Peļņa $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Zaudējums $amount ($percent)';
  }

  @override
  String get hlChartTrail => 'Slīd.';

  @override
  String get hlChartStop => 'Stop';

  @override
  String get hlTakeProfit => 'Take profit';

  @override
  String get hlStopLoss => 'Stop loss';

  @override
  String get hlBuyLimit => 'Pirkšanas limits';

  @override
  String get hlSellLimit => 'Pārdošanas limits';

  @override
  String get hlOrderBookUnavailable => 'Rīkojumu grāmata nav pieejama';

  @override
  String get hlOrderBook => 'Rīkojumu grāmata';

  @override
  String get hlEmptyBook => 'Tukša grāmata';

  @override
  String get hlSpread => 'Starpība';

  @override
  String get hlRecentTrades => 'Nesenie darījumi';

  @override
  String get hlWaitingNextTrade => 'Gaida nākamo darījumu';

  @override
  String get hlMark => 'Atzīme';

  @override
  String get hlOpenInterest => 'Atvērtās pozīcijas';

  @override
  String get hlFunding => 'Finansējums';

  @override
  String hlChartBoughtSize(String size) {
    return 'Nopirkts $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Pārdots $size';
  }

  @override
  String get hlChartYouTraded => 'Tu šeit tirgojies';

  @override
  String get hlChartYouBought => 'Tu šeit nopirki';

  @override
  String get hlChartYouSold => 'Tu šeit pārdevi';

  @override
  String hlChartOpenedLong(String size) {
    return 'Atvērts long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Atvērts short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Pievienots long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Pievienots short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Samazināts long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Samazināts short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Slēgts long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Slēgts short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Apgriezts uz long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Apgriezts uz short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvidēts $size';
  }

  @override
  String get hlChartYouWentLong => 'Tu šeit atvēri long';

  @override
  String get hlChartYouWentShort => 'Tu šeit atvēri short';

  @override
  String get hlChartYouClosedHere => 'Tu šeit slēdzi';

  @override
  String get hlWithdrawalsUnavailable =>
      'Izņemšana īslaicīgi nav pieejama. Mēģini vēlāk.';

  @override
  String get hlNoMarketsNow => 'Šobrīd nav tirgu, ko parādīt';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin par $price';
  }

  @override
  String get ledgerSummaryOrder => 'Rīkojums';

  @override
  String get ledgerSummaryReduceOnly => 'Tikai samazināt';

  @override
  String get ledgerSummaryTrailingDistance => 'Slīdošais attālums';

  @override
  String get ledgerSummaryActivation => 'Aktivizācija';

  @override
  String get ledgerSummaryImmediately => 'Uzreiz';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Tīkla aktivizācijas maksa (maksimums)';

  @override
  String get ledgerActionMakeFundsAvailable =>
      'Padarīt līdzekļus pieejamus izņemšanai';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Izņemt uz tavu Ledger Bitcoin maciņu';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Slīdošais stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5 minūšu tirgi';

  @override
  String get builderSetAmount => 'Iestatīt summu';

  @override
  String get builderOrderNotPlaced => 'Rīkojumu neizdevās veikt.';

  @override
  String get builderBetNotPlaced => 'Prognozi neizdevās veikt.';

  @override
  String get builderMarketGone => 'Šis tirgus vairs nav pieejams.';

  @override
  String get builderStepBuild => 'Veidot portfeli';

  @override
  String get builderStepAmounts => 'Iestatīt summas';

  @override
  String get builderStepReview => 'Pārskatīt un veikt';

  @override
  String get builderClearSearch => 'Notīrīt meklēšanu';

  @override
  String get builderSearchCoinsStocks => 'Meklēt monētas un akcijas';

  @override
  String get builderNoMarketsNow => 'Šobrīd nav tirgu.';

  @override
  String get builderNoMarketsFound => 'Tirgi netika atrasti.';

  @override
  String get builderMarketsLoadFailed =>
      'Tirgus neizdevās ielādēt. Mēģini vēlāk.';

  @override
  String get builderSelectMarkets => 'Atlasīt tirgus';

  @override
  String builderContinueSelected(int count) {
    return 'Turpināt · atlasīti $count';
  }

  @override
  String get builderChooseMarkets =>
      'Izvēlies tirgus, lai veidotu savu portfeli.';

  @override
  String get builderReviewPortfolio => 'Pārskatīt portfeli';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Rediģēt summu, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Pirkt $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Noņemt tirgu';

  @override
  String builderFailedCount(int count) {
    return 'Neizdevās: $count. Skati detaļas augstāk.';
  }

  @override
  String get builderAllPlaced => 'Viss tika veikts.';

  @override
  String builderAddToContinue(String amount) {
    return 'Pievieno $amount, lai turpinātu.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Veic $done no $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done no $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Iemaksāt: $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veikt $count prognozes',
      one: 'Veikt $count prognozi',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veikt $count rīkojumus',
      one: 'Veikt $count rīkojumu',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount pieejams: $pool';
  }

  @override
  String get importEnterXpub => 'Ievadi xPub';

  @override
  String get importInvalidXpub =>
      'Nederīgs paplašinātās publiskās atslēgas formāts';

  @override
  String importAlreadyImported(String name) {
    return 'Šis maciņš jau ir importēts kā “$name”';
  }

  @override
  String get importEnterAddress => 'Ievadi Bitcoin adresi';

  @override
  String get importInvalidAddress => 'Nederīgs Bitcoin adreses formāts';

  @override
  String get pdfNotTaxShort =>
      'Nav nodokļu dokuments. Tikai personīgai orientācijai.';

  @override
  String pdfPage(String number) {
    return '$number. lapa';
  }

  @override
  String pdfPageOf(String number, String count) {
    return '$number. lapa no $count';
  }

  @override
  String get pdfTotalReceived => 'Kopā saņemts';

  @override
  String get pdfTotalSent => 'Kopā nosūtīts';

  @override
  String get pdfNetFlow => 'Neto plūsma';

  @override
  String get pdfOpeningBalance => 'Sākuma atlikums';

  @override
  String pdfBefore(String date) {
    return 'Pirms $date';
  }

  @override
  String get pdfStartOfHistory => 'Vēstures sākums';

  @override
  String get pdfClosingBalance => 'Beigu atlikums';

  @override
  String get pdfOpeningPlusNet => 'Sākuma atlikums plus neto plūsma';

  @override
  String get pdfFeesPaid => 'Samaksātās maksas';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount platformu maksas';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Investēšanas realizētā PnL';

  @override
  String get pdfPredictionsNet => 'Prognozes neto';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Pārdošanas un saņemšanas mīnus prognozes';

  @override
  String get pdfPredictionsClaimed => 'Saņemtās prognozes';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount ieguldīts prognozēs';
  }

  @override
  String get pdfLargestTransaction => 'Lielākais darījums';

  @override
  String get pdfSummary => 'Kopsavilkums';

  @override
  String get pdfSummaryDesc =>
      'Perioda kopsummas, atlikumi, maksas un realizētie rezultāti';

  @override
  String get pdfYearlyBreakdown => 'Sadalījums pa gadiem';

  @override
  String get pdfYearlyDesc => 'Gada un ceturkšņa kopsummas pa kategorijām';

  @override
  String get pdfPortfolioOverview => 'Portfeļa pārskats';

  @override
  String get pdfPortfolioDesc =>
      'Maciņu sadalījums un darījumu veidu sadalījums';

  @override
  String get pdfActivityAnalysis => 'Aktivitātes analīze';

  @override
  String get pdfActivityDesc => 'Apjoma tendences un galvenie rādītāji';

  @override
  String get pdfActivityLedger => 'Aktivitātes žurnāls';

  @override
  String get pdfLedgerDesc =>
      'Katras platformas tabulas ar visiem perioda ierakstiem';

  @override
  String get pdfActivityReport => 'Aktivitātes atskaite';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from līdz $to';
  }

  @override
  String get pdfGenerated => 'Izveidots';

  @override
  String get pdfWallets => 'Maciņi';

  @override
  String get pdfTransactions => 'Darījumi';

  @override
  String get pdfDays => 'Dienas';

  @override
  String get pdfBtcPrice => 'BTC cena';

  @override
  String get pdfExecutiveSummary => 'Kopsavilkums vadībai';

  @override
  String get pdfContents => 'Saturs';

  @override
  String pdfCoversOne(String venue) {
    return 'Ietver $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Ietver $list un $last.';
  }

  @override
  String get pdfYear => 'Gads';

  @override
  String get pdfReceived => 'Saņemts';

  @override
  String get pdfReceivedUsd => 'Saņemts (USD)';

  @override
  String get pdfSent => 'Nosūtīts';

  @override
  String get pdfSentUsd => 'Nosūtīts (USD)';

  @override
  String get pdfTxs => 'Darīj.';

  @override
  String get pdfCategory => 'Kategorija';

  @override
  String get pdfValueUsd => 'Vērtība (USD)';

  @override
  String get pdfShare => 'Daļa';

  @override
  String get pdfAnnualSummary => 'Gada kopsavilkums';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Sadalījums pa ceturkšņiem ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Sadalījums pa kategorijām';

  @override
  String get pdfNotTaxTitle => 'Nav nodokļu dokuments';

  @override
  String get pdfTaxAdvice =>
      'Par ziņošanas prasībām savā jurisdikcijā konsultējies ar kvalificētu nodokļu speciālistu. Parādītās darījumu vērtības var neatspoguļot precīzu fiat vērtību katra darījuma brīdī.';

  @override
  String get pdfNoActivity => 'Nav aktivitātes';

  @override
  String get pdfNet => 'Neto';

  @override
  String get pdfWallet => 'Maciņš';

  @override
  String pdfAsOf(String date) {
    return 'Uz $date';
  }

  @override
  String get pdfWalletAllocation => 'Maciņu sadalījums';

  @override
  String get pdfTransactionTypes => 'Darījumu veidi';

  @override
  String get pdfWalletBreakdown => 'Sadalījums pa maciņiem';

  @override
  String get pdfType => 'Veids';

  @override
  String get pdfBalance => 'Atlikums';

  @override
  String get pdfAllocation => 'Sadalījums';

  @override
  String get pdfWalletTracked => 'Izsekots';

  @override
  String get pdfWalletHardware => 'Aparatūras';

  @override
  String get pdfWalletWatchOnly => 'Tikai skatīšanai';

  @override
  String get pdfWalletStandard => 'Standarta';

  @override
  String get pdfKeyMetrics => 'Galvenie rādītāji';

  @override
  String get pdfMostActiveWallet => 'Aktīvākais maciņš';

  @override
  String get pdfMostActiveMonth => 'Aktīvākais mēnesis';

  @override
  String get pdfLargestReceive => 'Lielākā saņemšana';

  @override
  String get pdfLargestSend => 'Lielākā sūtīšana';

  @override
  String get pdfMedianTx => 'Darījuma mediānais apjoms';

  @override
  String get pdfActiveMonths => 'Aktīvie mēneši';

  @override
  String get pdfActivityByDay => 'Aktivitāte pa dienām';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from līdz $to. Maiņas un bankas pasūtījumos redzami abi aktīvi; to norēķinu pārskaitījumi redzami atsevišķi.';
  }

  @override
  String get pdfLedgerContinued => 'Aktivitātes žurnāls (turpinājums)';

  @override
  String get pdfDate => 'Datums';

  @override
  String get pdfMarket => 'Tirgus';

  @override
  String get pdfDetails => 'Detaļas';

  @override
  String get pdfAmountUsd => 'Summa (USD)';

  @override
  String get pdfAmount => 'Summa';

  @override
  String get pdfRealizedPnl => 'Realizētā PnL';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Maksa';

  @override
  String get pdfStatus => 'Statuss';

  @override
  String get pdfNoBalanceData => 'Nav atlikuma datu';

  @override
  String get pdfWeekdaysShort => 'Pr,Ot,Tr,Ce,Pk,Se,Sv';

  @override
  String get pdfVenueInvesting => 'Investēšana (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Prognozes (Polymarket)';

  @override
  String get pdfOther => 'Citi';

  @override
  String pdfRowSent(String rail) {
    return '$rail nosūtīts';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail saņemts';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider pirkums';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider maiņa';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Nesaņemta iemaksa';

  @override
  String get pdfRowBankPurchase => 'Bankas pirkums';

  @override
  String get pdfRowBankWithdrawal => 'Bankas izņemšana';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin iemaksa';

  @override
  String get pdfRowPredictionsReceived => 'Prognozes saņemts';

  @override
  String get pdfRowPredictionsDeposit => 'Prognožu iemaksa';

  @override
  String get pdfRowPredictionsWithdrawal => 'Prognožu izņemšana';

  @override
  String get pdfRowPredictionsBuy => 'Prognožu pirkums';

  @override
  String get pdfRowPredictionsSell => 'Prognožu pārdošana';

  @override
  String get pdfRowPredictionsClaim => 'Prognožu saņemšana';

  @override
  String get pdfCatExchange => 'Maiņa';

  @override
  String get pdfStatusConfirmed => 'Apstiprināts';

  @override
  String get pdfStatusPending => 'Gaida';

  @override
  String get pdfStatusUnclaimed => 'Nesaņemts';

  @override
  String get pdfStatusCompleted => 'Pabeigts';

  @override
  String get pdfStatusFilled => 'Izpildīts';

  @override
  String get pdfStatusFailed => 'Neizdevās';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izpildes',
      one: '$count izpilde',
    );
    return '$_temp0, maksas $fees';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ieraksti',
      one: '$count ieraksts',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC cena $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count darījumi',
      one: '$count darījums',
    );
    return '$_temp0';
  }

  @override
  String pdfEntriesNet(String entries, String net) {
    return '$entries, neto $net';
  }

  @override
  String get pdfDisclaimer =>
      'Šī atskaite ir tikai personīgai orientācijai. Tā nav nodokļu dokuments un var būt nepilnīga vai neprecīza.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute aktivitātes atskaite. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks.';

  @override
  String get hlBookPrice => 'Cena';

  @override
  String get hlBookSize => 'Apjoms';

  @override
  String get hl24hHigh => '24 h maks.';

  @override
  String get hl24hLow => '24 h min.';

  @override
  String get hl24hVolume => '24 h apjoms';

  @override
  String hlFundingIn(int minutes) {
    return 'pēc $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/h (≈ $annual gadā)';
  }

  @override
  String get chartIndFundingNote => 'Maksājumi starp long un short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/h (≈ $annual gadā) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Uzkrāti $value';
  }

  @override
  String get chartFundingEmpty => 'Šiem datumiem finansējuma nav';

  @override
  String get chartFundingError => 'Neizdevās ielādēt finansējumu';

  @override
  String get hlWideSpreadAck =>
      'Es saprotu, ka šim tirgum šobrīd ir ļoti liela cenu starpība.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size $minutes min laikā';
  }

  @override
  String get ledgerNoPositionsYet => 'Vēl nav pozīciju';

  @override
  String get pdfFooterTagline => 'kute. Pašuzglabāšanas Bitcoin maciņš.';

  @override
  String get psbtShareText => 'Paraksti šo darījumu';

  @override
  String get usdSendAddressUnsupported => 'Dolārus nevar nosūtīt uz šo adresi.';

  @override
  String get usdSendConvertedFromDollars => 'Konvertēts no taviem dolāriem';

  @override
  String get polyPillTrending => 'Populāri';

  @override
  String get polyPillBreaking => 'Jaunākās ziņas';

  @override
  String get polyPillNew => 'Jauni';

  @override
  String get polyPillLive => 'Tiešraide';

  @override
  String get polyPillPolitics => 'Politika';

  @override
  String get polyPillSports => 'Sports';

  @override
  String get polyPillCrypto => 'Kripto';

  @override
  String get polyPillEconomy => 'Ekonomika';

  @override
  String get polyPillWorld => 'Pasaule';

  @override
  String get polyPillMore => 'Vairāk';

  @override
  String get polySubAll => 'Visi';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 stunda';

  @override
  String get polySub4h => '4 stundas';

  @override
  String get polySubDaily => 'Dienas';

  @override
  String get polySubWeekly => 'Nedēļas';

  @override
  String get polySubMonthly => 'Mēneša';

  @override
  String get polySubYearly => 'Gada';

  @override
  String get polySubPreMarket => 'Pirms tirgus';

  @override
  String get polySubFutures => 'Nākotnes līgumi';

  @override
  String get polySubFinance => 'Finanses';

  @override
  String get polyPillEsports => 'E-sports';

  @override
  String get polyPillGeopolitics => 'Ģeopolitika';

  @override
  String get polyPillTech => 'Tehnoloģijas';

  @override
  String get polyPillCulture => 'Kultūra';

  @override
  String get polyPillWeather => 'Laikapstākļi';

  @override
  String get polyPillMentions => 'Pieminējumi';

  @override
  String get polyPillElections => 'Vēlēšanas';

  @override
  String get polyPillArt => 'Māksla';

  @override
  String get polySubTargets => 'Mērķi';

  @override
  String get polySubInstitutions => 'Institūcijas';

  @override
  String get polySubIndustry => 'Nozare';

  @override
  String get polySubProtocolMetrics => 'Protokolu rādītāji';

  @override
  String get polySubStocks => 'Akcijas';

  @override
  String get polySubEarnings => 'Peļņas pārskati';

  @override
  String get polySubIndices => 'Indeksi';

  @override
  String get polySubCommodities => 'Preces';

  @override
  String get polySubForex => 'Forex';

  @override
  String get polySubPrivates => 'Privātie uzņēmumi';

  @override
  String get polySubAcquisitions => 'Iegādes';

  @override
  String get polySubIpos => 'IPO';

  @override
  String get polySubFedRates => 'FRS likmes';

  @override
  String get polySubPredictionMarkets => 'Prognožu tirgi';

  @override
  String get polySubTreasuries => 'Valsts obligācijas';

  @override
  String get polySubKpis => 'KPI';

  @override
  String get polySubTemperature => 'Temperatūra';

  @override
  String get polySubPrecipitation => 'Nokrišņi';

  @override
  String get polySubDrought => 'Sausums';

  @override
  String get polySubGlobal => 'Globāli';

  @override
  String get polySubTornadoes => 'Tornado';

  @override
  String get polySubHurricanes => 'Viesuļvētras';

  @override
  String get polySubEarthquakes => 'Zemestrīces';

  @override
  String get polySubVolcanoes => 'Vulkāni';

  @override
  String get polySubPandemics => 'Pandēmijas';

  @override
  String get polySportSoccer => 'Futbols';

  @override
  String get polySportTennis => 'Teniss';

  @override
  String get polySportCricket => 'Krikets';

  @override
  String get polySportBasketball => 'Basketbols';

  @override
  String get polySportBaseball => 'Beisbols';

  @override
  String get polySportFootball => 'Amerikāņu futbols';

  @override
  String get polySportHockey => 'Hokejs';

  @override
  String get polySportRugby => 'Regbijs';

  @override
  String get polySportTableTennis => 'Galda teniss';

  @override
  String get polySportDarts => 'Šautriņas';

  @override
  String get polySportVolleyball => 'Volejbols';

  @override
  String get polySportHandball => 'Handbols';

  @override
  String get polySportGolf => 'Golfs';

  @override
  String get polySportCombat => 'Cīņas sporti';

  @override
  String get polySportMotorsports => 'Motorsports';

  @override
  String get polySportCycling => 'Riteņbraukšana';

  @override
  String get polySportChess => 'Šahs';

  @override
  String get polyDayTomorrow => 'Rīt';

  @override
  String get polyMoreTitle => 'Visas kategorijas';

  @override
  String get polyStatsTitle => 'Statistika';

  @override
  String get polyStatEnds => 'Beidzas';

  @override
  String get polyStatEnded => 'Beidzās';

  @override
  String get polyRulesAndResolution => 'Noteikumi un noslēgums';

  @override
  String polyCardMoveToday(String move) {
    return '$move šodien';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count vēl';
  }

  @override
  String polyCardMarkets(int count) {
    return 'Tirgi: $count';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount apj.';
  }

  @override
  String get polyCountSoFar => 'Skaits līdz šim';

  @override
  String get polyCountNow => 'Tagad';

  @override
  String get polyMapRepublican => 'Republikāņi';

  @override
  String get polyMapDemocratic => 'Demokrāti';

  @override
  String get polyMapIndependent => 'Neatkarīgie';

  @override
  String get polyMapNotRepublican => 'Ne republikāņi';

  @override
  String get polyMapNotDemocratic => 'Ne demokrāti';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikāņi vadībā $count no $total štatiem';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokrāti vadībā $count no $total štatiem';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return '“Jā” vadībā $count no $total štatiem';
  }

  @override
  String get polyMapNoMarket => 'Nav atvērta tirgus';

  @override
  String get polyMapChanceOfYes => '“Jā” iespēja';

  @override
  String get polyMapTapToBuild =>
      'Pieskaries štatiem, lai izveidotu savu karti';

  @override
  String get polyMapMostLikely => 'Visticamākā karte';

  @override
  String get polyMapYourMap => 'Tava karte';

  @override
  String get polyMapNoSuchMap => 'Šai kartei nav tirgus';

  @override
  String get polyMapBackToMostLikely => 'Atpakaļ uz visticamāko karti';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side tavā kartē';
  }

  @override
  String get polyPillWatchlist => 'Vērošanas saraksts';

  @override
  String get polyWatchlistAdd => 'Pievienot vērošanas sarakstam';

  @override
  String get polyWatchlistRemove => 'Noņemt no vērošanas saraksta';

  @override
  String get hlWatchlistCreate => 'Izveidot vērošanas sarakstu';

  @override
  String get hlWatchlistCreateHint =>
      'Izvēlieties tirgus, kuriem sekojat. Investēšana atvērsies ar tiem.';

  @override
  String get livestreamInMiniPlayer => 'Atskaņo mini atskaņotājā';

  @override
  String polyLivePossession(String team) {
    return '$team kontrolē bumbu';
  }

  @override
  String get polyMomentumTitle => 'Moments';

  @override
  String polyPressureLabel(String team) {
    return 'Spiediens: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Tikai pēc tirgus cenām: uzvaras iespēja $minutes min laikā pieauga par $points p.p., rezultātam nemainoties.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Tikai pēc tirgus cenām: uzvaras iespēja $minutes min laikā pieauga par $points p.p., rezultātam nemainoties, un arī “Virs” cena pieaug.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Iepriekšējās kartes $score';
  }

  @override
  String get polyGameMoneyline => 'Uzvarētājs';

  @override
  String get polyGameSpread => 'Handikaps';

  @override
  String get polyGameTotal => 'Kopā';

  @override
  String get polyMoreMarkets => 'Vairāk tirgu';

  @override
  String get polyGroupHalves => 'Puslaiki';

  @override
  String get polyGroupQuarters => 'Ceturtdaļas';

  @override
  String get polySubStreams => 'Tiešraides';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Kamēr spēle notiek, rīkojumi gaida $seconds s, pirms nonāk rīkojumu grāmatā.';
  }

  @override
  String get polyMarkerGoal => 'Vārti';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Rezultāts';

  @override
  String get polyMarkerCorrection => 'Rezultāts labots';

  @override
  String get polyMarkerFinal => 'Beigas';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Beigas · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'Šodien $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'Rīt $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Beidzas šodien plkst. $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Beidzas rīt plkst. $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Sākas pēc $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Puslaiks';

  @override
  String get polyMarkerSecondHalf => '2. puslaiks';

  @override
  String get polyMarkerFullTime => 'Spēles beigas';

  @override
  String polyMarkerSet(String number) {
    return '$number. sets';
  }

  @override
  String polyMarkerMap(String number) {
    return '$number. karte';
  }

  @override
  String polyMarkerMapWon(String number) {
    return '$number. karte uzvarēta';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return '$number. karte: $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (laiks aptuvens)';
  }

  @override
  String get livestreamMiniPlayer => 'Mini atskaņotājs';

  @override
  String livestreamOnHost(String host) {
    return 'Tiešraidē $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Tagad atskaņo: $title';
  }

  @override
  String get hlPillTrending => 'Populāri';

  @override
  String get hlKindAll => 'Visi';

  @override
  String get comboCombineTitle => 'Apvienot vienā prognozē';

  @override
  String get comboCombineSubtitle =>
      'Viena summa. Jāuzvar katram notikumam, lai saņemtu lielāku izmaksu.';

  @override
  String get comboStake => 'Summa';

  @override
  String get comboGettingPrice => 'Iegūst cenu';

  @override
  String get comboPaysIfAllWin => 'Izmaksā, ja uzvar visi notikumi';

  @override
  String get comboMultiplier => 'Reizinātājs';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Cena derīga $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Atsvaidzina cenu';

  @override
  String get comboGetNewPrice => 'Iegūt jaunu cenu';

  @override
  String get comboNoPrice =>
      'Šai kombinācijai šobrīd nav cenas. Mēģini citu summu vai citus notikumus.';

  @override
  String get comboPriceFailed => 'Neizdevās iegūt cenu. Mēģini vēlreiz.';

  @override
  String get comboTooManyPrices =>
      'Pieprasīts pārāk daudz cenu. Pagaidi minūti un mēģini vēlreiz.';

  @override
  String get comboPlace => 'Veikt kombināciju';

  @override
  String get comboPlaced => 'Kombinācija veikta';

  @override
  String comboPlacedBody(String amount) {
    return 'Izmaksā $amount, ja uzvar visi notikumi.';
  }

  @override
  String get comboSettling =>
      'Tava kombinācija tiek noslēgta. Mēs turpināsim pārbaudīt.';

  @override
  String get comboDeclined =>
      'Cena tika atsaukta, pirms tava kombinācija izpildījās. Nekas netika iztērēts.';

  @override
  String get comboPriceChanged =>
      'Cena mainījās. Pārbaudi jauno cenu un apstiprini vēlreiz.';

  @override
  String get comboStillSettling =>
      'Iepriekšējā kombinācija vēl tiek noslēgta. Mēģini vēlreiz pēc brīža.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombinācija · notikumi: $count';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Apstiprini kombināciju ar $count notikumiem';
  }

  @override
  String get stepUpReasonComboClose => 'Apstiprini kombinācijas slēgšanu';

  @override
  String get combosTitle => 'Kombinācijas';

  @override
  String get comboPotentialPayout => 'Iespējamā izmaksa';

  @override
  String get comboEstimatedValue => 'Aptuv. vērtība';

  @override
  String get comboEstimateNote =>
      'Aprēķins pēc notikumu cenām. Precīzā cena redzama, kad slēdz.';

  @override
  String comboLegsSettled(int settled, int total) {
    return 'Noslēgti $settled no $total notikumiem';
  }

  @override
  String get comboLegWon => 'Uzvarēts';

  @override
  String get comboLegLost => 'Zaudēts';

  @override
  String get comboLegOpen => 'Atvērts';

  @override
  String get comboLegVoid => 'Anulēts';

  @override
  String get comboLegs => 'Notikumi';

  @override
  String get comboChartEstimate => 'Aptuvenā vērtība laika gaitā';

  @override
  String get comboChartUnavailable => 'Šai kombinācijai vēl nav grafika';

  @override
  String get comboClose => 'Slēgt kombināciju';

  @override
  String comboCloseFor(String amount) {
    return 'Tu saņem $amount';
  }

  @override
  String get comboCloseExact => 'Precīza summa pēc maksām';

  @override
  String comboClosed(String amount) {
    return 'Kombinācija slēgta par $amount';
  }

  @override
  String get comboNoBuyers =>
      'Šobrīd neviens nepērk šo kombināciju. Mēģini vēlāk.';

  @override
  String comboClaim(String amount) {
    return 'Saņemt $amount';
  }

  @override
  String get comboLost => 'Šī kombinācija zaudēja';

  @override
  String get hlOrdersEndedTitle => 'Beidza Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Atcelts: nepietika maržas, lai to paturētu atvērtu.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Atcelts: tas varēja tikai samazināt pozīciju, kuras vairs nav.';

  @override
  String get hlOrderEndedSibling =>
      'Atcelts: izpildījās tā take profit vai stop loss pāra rīkojums.';

  @override
  String get hlOrderEndedOiCap =>
      'Atcelts: šis tirgus sasniedza atvērto pozīciju limitu.';

  @override
  String get hlOrderEndedDelisted =>
      'Atcelts: šis tirgus tika izslēgts no saraksta.';

  @override
  String get hlOrderEndedLiquidated => 'Atcelts: pozīcija tika likvidēta.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Atcelts: tas būtu izpildījies pret citu tavu rīkojumu.';

  @override
  String get hlOrderEndedScheduled => 'Atcelts ar ieplānotu atcelšanu.';

  @override
  String get hlOrderEndedTriggered =>
      'Aktivizēts: cena tika sasniegta, un rīkojums tika nosūtīts.';

  @override
  String get hlOrderEndedRejected => 'Hyperliquid noraidīja.';

  @override
  String get hlOrderEndedOther => 'Beidza Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin rīkojums izpildīts';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take profit aktivizēts';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop loss aktivizēts';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin aktivizācijas rīkojums nosūtīts';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Tava $coin pozīcija tika likvidēta';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin ir $distance no likvidācijas cenas ($price). Pievieno maržu vai samazini pozīciju.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin finansējums ir augsts: tava pozīcija maksā aptuveni $amount dienā.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin rīkojums: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Nākamais finansējums pēc $time: tu maksā aptuveni $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Nākamais finansējums pēc $time: tu saņem aptuveni $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin ir $distance no tavas take profit cenas ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin ir $distance no tavas stop loss cenas ($price).';
  }

  @override
  String get hlLayerPressure => 'Pirkšanas/pārdošanas spiediens';

  @override
  String get hlLayerPressureNote => 'Pirktā un pārdotā daļa pēdējās 5 minūtēs';

  @override
  String get hlLayerBigTrades => 'Lieli darījumi';

  @override
  String get hlLayerBigTradesNote =>
      'Neparasti lieli darījumi kopš grafika atvēršanas';

  @override
  String get hlLayerOi => 'Atvērto pozīciju signāls';

  @override
  String get hlLayerOiNote =>
      'Redzams pēc 10 minūtēm grafikā, kad tas strauji mainās';

  @override
  String get hlLayerCrowd => 'Prognožu līmeņi';

  @override
  String get hlLayerCrowdNote => 'Iespēja sasniegt cenu, no Prognozēm';

  @override
  String get hlLayerMacro => 'FRS un inflācijas datumi';

  @override
  String get hlLayerMacroNote =>
      'Nākamais FRS lēmums un ASV inflācijas ziņojums';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent līdz $date';
  }

  @override
  String get hlChartFedDecision => 'FRS lēmums';

  @override
  String get hlChartUsInflation => 'ASV inflācija';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Atvērtās pozīcijas pieaug: $percent $minutes min laikā';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Atvērtās pozīcijas samazinās: $percent $minutes min laikā';
  }

  @override
  String get hlMarginAdd => 'Pievienot maržu';

  @override
  String get hlMarginRemove => 'Noņemt maržu';

  @override
  String get hlMarginAddExplain =>
      'Vairāk maržas attālina likvidācijas cenu. Tā tiek ņemta no tavas pieejamās naudas.';

  @override
  String get hlMarginRemoveExplain =>
      'Mazāk maržas pietuvina likvidācijas cenu. Tā atgriežas tavā pieejamajā naudā.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Pieejams: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Var noņemt: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Svira pēc';

  @override
  String get hlMarginTooMuch => 'Tas ir vairāk, nekā vari pārvietot.';

  @override
  String get hlMarginAdded => 'Marža pievienota';

  @override
  String get hlMarginRemoved => 'Marža noņemta';

  @override
  String hlMarginStepUp(String coin) {
    return 'Mainīt maržu $coin';
  }

  @override
  String get hlPositionMoney => 'Tava nauda pozīcijā';

  @override
  String get hlIfYouCloseNow => 'Ja aizver tagad';

  @override
  String get hlMargin => 'Marža';

  @override
  String get hlPositionSizeExplain =>
      'Pozīcijas apjoms ir summa, ko kontrolē tava svira, nevis tava nauda. Aizverot tu saņem atpakaļ maržu kopā ar peļņu vai zaudējumiem.';

  @override
  String get hlLiquidation => 'Likvidācija';

  @override
  String hlLiqAway(String percent) {
    return '$percent attālumā';
  }

  @override
  String get hlNoLiquidationPrice => 'Nav likvidācijas cenas';

  @override
  String get hlMarginModeAdd => 'Pievienot';

  @override
  String get hlMarginModeRemove => 'Noņemt';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Pievienot maržu: $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Noņemt maržu: $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Pievieno šai pozīcijai $amount no tava Investēšanas atlikuma.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Izņem $amount no šīs pozīcijas atpakaļ tavā Investēšanas atlikumā.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidācijas cena mainās: $from → $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Tavs Investēšanas atlikums mainās: $from → $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Tas maina arī tavas atvērtās $coin pozīcijas sviru un maržas režīmu.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin ir sasniedzis atvērto pozīciju limitu. Rīkojumi, kas palielina pozīciju, var tikt noraidīti; samazināt vai slēgt joprojām var.';
  }

  @override
  String get hlRejectTick =>
      'Cena neatbilst šī tirgus cenu soļiem. Mēģini apaļāku cenu.';

  @override
  String get hlRejectMinNotional => 'Rīkojuma vērtībai jābūt vismaz \$10.';

  @override
  String get hlRejectReduceOnly =>
      'Šis rīkojums var tikai samazināt tavu pozīciju, bet tas to būtu palielinājis. Pozīcija, iespējams, jau ir slēgta.';

  @override
  String get hlRejectPostOnly =>
      'Tikai maker rīkojums nevar izpildīties uzreiz. Attālini cenu no tirgus cenas.';

  @override
  String get hlRejectNoLiquidity =>
      'Par šo cenu nebija neviena darījuma partnera. Mēģini vēlreiz vai atļauj lielāku cenu novirzi.';

  @override
  String get hlRejectTpsl =>
      'Take profit vai stop loss cena ir nepareizajā pusē no pašreizējās cenas.';

  @override
  String get hlRejectOiCap =>
      'Šis tirgus ir sasniedzis atvērto pozīciju limitu, tāpēc pozīcijas palielināšana ir apturēta. Tu joprojām vari samazināt vai slēgt.';

  @override
  String get hlRejectOracle => 'Šī cena ir pārāk tālu no tirgus cenas.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimums $amount';
  }

  @override
  String get salSource => 'Avots';

  @override
  String get portfolioStatVolume => 'Tirgotais apjoms';

  @override
  String get portfolioStatTrades => 'Darījumi';

  @override
  String get investingDeposit => 'Iemaksa Investēšanā';

  @override
  String get predictionsDeposit => 'Iemaksa Prognozēs';

  @override
  String get walletActionsTitle => 'Finanšu centrs';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent no kopsummas';
  }

  @override
  String get shareHeaderLabel => 'Sūtīt draugam';

  @override
  String get bragPositionAction => 'Palielies ar šo pozīciju';

  @override
  String get bragPositionActionSub => 'Kartīte ar tavu rezultātu';

  @override
  String get bragPortfolioAction => 'Palielies ar savu portfeli';

  @override
  String get bragBarLabel => 'Kopīgo un palielies';

  @override
  String get bragPortfolioBarLabel => 'Kopīgo portfeli';

  @override
  String get bragPnlBarLabel => 'Kopīgo peļņu';

  @override
  String get bragMyPnl => 'Mana peļņa';

  @override
  String bragShareText(String title, String link) {
    return '$title – Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Mans portfelis';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count vēl',
      one: '+$count vēl',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kods';

  @override
  String get bragSinceYouBought => 'Kopš pirkuma';

  @override
  String get bragAboutIt => 'Palielies';

  @override
  String get positionShareCardSub => 'Nosūti tirgu vai palielies ar rezultātu';

  @override
  String get recoverYourAccountTitle => 'Atjauno savu kontu';

  @override
  String get barNeedAmount => 'Ievadi summu';

  @override
  String get barNeedLowerAmount => 'Samazini summu';

  @override
  String get barNeedRaiseAmount => 'Palielini summu';

  @override
  String get barNeedRecipient => 'Pievieno saņēmēju';

  @override
  String get barNeedNetwork => 'Izvēlies tīklu';

  @override
  String get barNeedCoin => 'Izvēlies monētu';

  @override
  String get barNeedAddress => 'Ielīmē adresi';

  @override
  String get barNeedValidAddress => 'Pārbaudi adresi';

  @override
  String get barNeedTick => 'Atzīmē rūtiņu, lai turpinātu';

  @override
  String get barNeedPin => 'Ievadi 6 ciparu PIN';

  @override
  String get barNeedPinAgain => 'Ievadi PIN vēlreiz';

  @override
  String get barNeedPinCreate => 'Izveido';

  @override
  String get barNeedName => 'Ievadi nosaukumu';

  @override
  String get barNeedCode => 'Ievadi kodu';

  @override
  String get barNeedPhrase => 'Ievadi savus 12 vārdus';

  @override
  String get passkeyChoiceHaveWallet => 'Man jau ir maciņš';

  @override
  String get startLogIn => 'Pieteikties';

  @override
  String get logInChoiceDescription => 'Izvēlies, kā atvērsi savu maciņu.';

  @override
  String get logInWithWords => 'Izmanto savus 12 vārdus';

  @override
  String get barNeedPublicKey => 'Ielīmē publisko atslēgu';

  @override
  String get barNeedNote => 'Uzraksti piezīmi';

  @override
  String get barNeedFee => 'Izvēlies maksu';

  @override
  String get barNeedPrice => 'Iegūst cenu…';

  @override
  String get barNeedOption => 'Izvēlies variantu';

  @override
  String get barNeedWallet => 'Izvēlies maciņu';

  @override
  String get barNeedCheckAmount => 'Pārbaudi summu';

  @override
  String get barNeedWait => 'Mirkli…';

  @override
  String get searchPredictionsOrManageAi =>
      'Meklē prognozes vai pārvaldi ar MI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Meklē investīcijas vai pārvaldi ar MI';

  @override
  String get searchOrManageAi => 'Meklē vai pārvaldi ar MI';

  @override
  String get connectOwnAiTitle => 'Pievieno savu MI';

  @override
  String get connectOwnAiSubtitle =>
      'Ļauj Claude, ChatGPT vai Grok pārvaldīt tavu maciņu';

  @override
  String get financialHubAndSettings => 'Finanšu centrs un iestatījumi';

  @override
  String get portfolioStatsActive => 'Aktīvās';

  @override
  String get portfolioStatsHistoric => 'Vēsture';

  @override
  String get portfolioStatAtStake => 'Ieguldītā summa';

  @override
  String get portfolioProfitLoss => 'Peļņa';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Palielināt long pozīciju · $amount',
        'other': 'Palielināt short pozīciju · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Samazināt long pozīciju · $amount',
        'other': 'Samazināt short pozīciju · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Slēgt long pozīciju',
        'other': 'Slēgt short pozīciju',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Apgriezt uz long · $amount',
        'other': 'Apgriezt uz short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Jums ir long pozīcija: $size $coin — tas to palielina',
        'other': 'Jums ir short pozīcija: $size $coin — tas to palielina',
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
            'Jums ir long pozīcija: $size $coin — tas to samazina līdz $remaining $coin',
        'other':
            'Jums ir short pozīcija: $size $coin — tas to samazina līdz $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Jums ir long pozīcija: $size $coin — tas to slēdz',
        'other': 'Jums ir short pozīcija: $size $coin — tas to slēdz',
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
            'Jums ir long pozīcija: $size $coin — tas to slēdz un atver short pozīciju: $remainder $coin',
        'other':
            'Jums ir short pozīcija: $size $coin — tas to slēdz un atver long pozīciju: $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozīcija palielināta',
        'other': 'Short pozīcija palielināta',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozīcija samazināta · $size $coin',
        'other': 'Short pozīcija samazināta · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Long pozīcija slēgta',
        'other': 'Short pozīcija slēgta',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Apgriezta uz long · $size $coin',
        'other': 'Apgriezta uz short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Ieguldījumi kopā';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount tiek pārvietoti uz $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount atgriežas no $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount nav pieejami, kamēr līdzsvarošana nav pabeigta';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Ienāk $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Pievienot $amount Dolāriem';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimumu: $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Prognozēt minimumu: $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount par $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Pievienot $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return 'Līdz minimumam trūkst $amount';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Palielina tavu Long pozīciju',
        'other': 'Palielina tavu Short pozīciju',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · izmaksā $amount, ja uzvarēsi';
  }

  @override
  String get slipMoveFee => 'Pārvietošanas maksa';

  @override
  String get slipMoveFromDollars => 'Pārvietošana no Dolāriem';

  @override
  String get slipMoveFromBitcoin => 'Pārvietošana no Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Pārvietošana no Investēšanas';

  @override
  String get slipMoveFromPredictions => 'Pārvietošana no Prognozēm';

  @override
  String get addMoneyToInvestments => 'Pievienot naudu Dolāriem';

  @override
  String get depositFromSpendingWallet => 'Jūsu tēriņu maks';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Jūsu tēriņu maks · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Iegūstiet adresi, uz kuru sūtīt dolārus';

  @override
  String get portfolioStatOpenPnl => 'Atvērtā peļņa';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Sūtīt $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Pārvietot $amount uz $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered piegādāti · $remaining atlikuši';
  }

  @override
  String get activityPartlyDone => 'Daļēji izpildīts';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount joprojām ir kontā $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Jūsu $amount ir $balance. Pieskarieties, lai pārvietotu uz Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Jūsu $amount ir $balance. Sūtīšana neizdevās';
  }

  @override
  String get usdReceiveDepositNow => 'Iemaksāt tagad';

  @override
  String get usdReceiveFromYourWallet => 'No tava maka';

  @override
  String get usdReceiveFromAnotherWallet => 'No cita maka vai biržas';

  @override
  String get receiveAnotherCrypto => 'Cita kriptovalūta';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins un citas';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first un $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Uz tavu maku';

  @override
  String get usdWithdrawToAnotherWallet => 'Uz citu maku vai biržu';

  @override
  String get usdWithdrawNow => 'Izņemt tagad';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Pievieno $amount Dolāriem';
  }

  @override
  String get slipStepPreparingPrediction => 'Gatavojam tavu prognozi';

  @override
  String get slipStepPreparingOrder => 'Gatavojam tavu rīkojumu';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Liek $amount uz $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Atver $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Aizņem ilgāk, nekā gaidīts. Mazliet pacietības, gandrīz gatavs.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Tavi $amount ir Dolāros. Pieskaries, lai iesniegtu.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Pievienošana Dolāriem neizdevās. Tavs bitcoin atgriežas.';

  @override
  String get slipFundingPriceMoved => 'Cena mainījās pārāk ātri.';

  @override
  String get slipFundingRoundClosed =>
      'Šī kārta noslēdzās, pirms tava nauda ieradās.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Cena mainījās uz $price, kamēr tava nauda pārvietojās.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Šī kārta beidzās, kamēr tava nauda pārvietojās. Tavi $amount ir kontā Prognozes.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Tavi $amount ir kontā Prognozes. Pieskaries, lai mēģinātu vēlreiz.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Tavi $amount ir kontā Investēšana. Pieskaries, lai mēģinātu vēlreiz.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Pievieno $amount maržu pozīcijai $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Tavi $amount ir Dolāros. Pieskaries, lai pievienotu maržu.';
  }

  @override
  String get positionProtectIt => 'Aizsargā to';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Ja $market nokritīsies līdz $price, šī pozīcija tiks slēgta un tu zaudēsi $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Ja $market pakāpsies līdz $price, šī pozīcija tiks slēgta un tu zaudēsi $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Ja $outcome zaudēs, tu zaudēsi $cost; ja uzvarēs, saņemsi $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Pārvieto $amount no konta $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Pārvietoti $amount no konta $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Pārvieto $amount: $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Pārvietoti $amount: $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount no konta $source netika pārvietoti';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return 'Konta $source maršruts aizņemts, ejam caur kontu $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return 'No konta $source ejam caur kontu $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return 'Konta $source maršruts nav pieejams, ejam caur kontu $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'Summa ir par mazu tiešam ceļam no konta $source, ejam caur kontu $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Jūsu $amount ir $balance. Rīkojums neizdevās';
  }

  @override
  String get moneyStepConverting => 'Konvertē uz pUSD';

  @override
  String get moneyStepConverted => 'Konvertēts uz pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gaidām, kad pienāks viss',
      two: 'Gaidām, kad pienāks abi',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viss pienāca',
      two: 'Abi pienāca',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Pārvietojam $amount1 no $source1 un $amount2 no $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Pārvietojam $amount no $count atlikumiem';
  }

  @override
  String get moneyStepApproving => 'Apstiprina tēriņu';

  @override
  String get moneyStepApproved => 'Tēriņš apstiprināts';

  @override
  String get moneyStepConfirming => 'Apstiprina atlikumu';

  @override
  String get moneyStepConfirmed => 'Atlikums apstiprināts';

  @override
  String get moneyStepCrediting => 'Ieskaita tirdzniecības atlikumā';

  @override
  String get moneyStepCredited => 'Ieskaitīts tirdzniecības atlikumā';

  @override
  String moneyStepBuying(String amount) {
    return 'Pārvieto $amount uz Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Pārvietoti $amount uz Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Ienāk kontā Bitcoin';

  @override
  String get moneyStepArrived => 'Ienācis kontā Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Sūta $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Nosūtīts $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'Vietā $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return 'Ieradušies $count no $total';
  }

  @override
  String get moneyJourneyPlaced => 'Izvietots!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Atmaksāts uz tavu $network adresi $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Lai to pārvietotu, izmanto maku, piemēram, MetaMask, ar to pašu atkopšanas frāzi.';

  @override
  String get cctpRefundContactSupport =>
      'Lai to pārvietotu, sazinies ar atbalstu.';

  @override
  String get portfolioSectionPnlCharts => 'Peļņa';

  @override
  String get portfolioSectionBalances => 'Pozīcijas';

  @override
  String balanceChangePastWeek(String change) {
    return '$change pēdējā nedēļā';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change pēdējā mēnesī';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change pēdējos 3 mēnešos';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change pēdējā gadā';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change kopā';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change kopš $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Pēdējā nedēļā bez izmaiņām';

  @override
  String get balanceNoChangePastMonth => 'Pēdējā mēnesī bez izmaiņām';

  @override
  String get balanceNoChangePast3Months => 'Pēdējos 3 mēnešos bez izmaiņām';

  @override
  String get balanceNoChangePastYear => 'Pēdējā gadā bez izmaiņām';

  @override
  String balanceNoChangeSince(String date) {
    return 'Kopš $date bez izmaiņām';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Bez izmaiņām, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Kad jums būs bitkoini, šeit redzēsiet sava atlikuma izmaiņas laika gaitā';

  @override
  String get balanceChartEmptyDollars =>
      'Kad jums būs dolāri, šeit redzēsiet sava atlikuma izmaiņas laika gaitā';

  @override
  String get chartPeriodPastDay => 'Pēdējā diennakts';

  @override
  String get chartPeriodPastWeek => 'Pēdējā nedēļa';

  @override
  String get chartPeriodPastMonth => 'Pēdējais mēnesis';

  @override
  String get chartPeriodPast3Months => 'Pēdējie 3 mēneši';

  @override
  String get chartPeriodPastYear => 'Pēdējais gads';

  @override
  String get chartPeriodAllTime => 'Viss laiks';

  @override
  String get chartNoChange => 'Bez izmaiņām';

  @override
  String get pnlChartNoHistory => 'Tava peļņa parādīsies pēc pirmās pozīcijas.';

  @override
  String get balanceChartNoHistory =>
      'Tava atlikuma vēsture sākas ar pirmo darījumu.';

  @override
  String get pnlChartEmpty =>
      'Kad tirgosieties vai prognozēsiet, šeit redzēsiet savu peļņu';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozīcijas',
      one: '1 pozīcija',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Pieejams ieguldīšanai';

  @override
  String get portfolioNoOpenPositions => 'Nav atvērtu pozīciju';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares daļas · vid. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'ieeja $price';
  }

  @override
  String get activityOnItsWay => 'Ceļā';

  @override
  String get investingTradfi => 'Tradicionālie';

  @override
  String get purchaseShort => 'Pirkt';

  @override
  String get categoryGroupDiscover => 'Atklāj';

  @override
  String get categoryGroupMarkets => 'Tirgi';

  @override
  String get categoryGroupTopics => 'Tēmas';

  @override
  String get categoryGroupTrendingNow => 'Aktuāli tagad';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tirgi',
      one: '$count tirgus',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Aktīvākie';

  @override
  String get categoryStatToday => 'šodien';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount apj. šodien';
  }

  @override
  String categoryAllOf(String group) {
    return 'Visi: $group';
  }

  @override
  String get searchHomeMovingNow => 'Tagad kustībā';

  @override
  String get searchHomeTrendingPredictions => 'Populāras prognozes';

  @override
  String get barPickMarketGroup => 'Izvēlies tirgu grupu';

  @override
  String get barPickMarketGroupSub => 'vai palūdz Sal to atrast';

  @override
  String get barShareWithFriends => 'Sūtīt draugam';

  @override
  String get barShareMarketSub => 'Sūti tirgu vai prognozi';

  @override
  String get barSharePositionSub => 'Sūti tirgu vai savu pozīciju';

  @override
  String get shareTheMarket => 'Sūtīt tirgu';

  @override
  String get shareTheMarketSub => 'Saņēmējs saņem saiti, lai to apskatītu';

  @override
  String get shareThisPosition => 'Sūtīt šo pozīciju';

  @override
  String get shareThisPositionSub => 'Tirgus un kā tev veicas';

  @override
  String get sendThisPrediction => 'Sūtīt šo prognozi';

  @override
  String get sendThisInvestment => 'Sūtīt šo investīciju';

  @override
  String get sendThisPickSub => 'Saņēmējs iegūst tavu izvēli, gatavu veikšanai';

  @override
  String sharePickOn(String outcome, String title) {
    return '$title: $outcome';
  }

  @override
  String get portfolioInvestedLabel => 'Ieguldīts';

  @override
  String get portfolioAvailableLabel => 'Pieejams';

  @override
  String get balanceNoHistoryTitle => 'Vēl nav atlikuma vēstures';

  @override
  String get balanceNoHistorySub => 'Tā sākas ar tavu pirmo darījumu.';

  @override
  String balanceGoalLevel(int level) {
    return 'Līmenis $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Snauda';

  @override
  String get balanceLevelName1 => 'Kute Monēta';

  @override
  String get balanceLevelName2 => 'Kute Kaudzīte';

  @override
  String get balanceLevelName3 => 'Kute Pjedestāls';

  @override
  String get balanceLevelName4 => 'Kute Portfelis';

  @override
  String get balanceLevelName5 => 'Kute Seifs';

  @override
  String get balanceLevelName6 => 'Kute Tornis';

  @override
  String get balanceLevelName7 => 'Kute Stieņi';

  @override
  String get balanceLevelName8 => 'Kute Kaudze';

  @override
  String get balanceLevelName9 => 'Kute Kronis';

  @override
  String get balanceLevelName10 => 'Kute Leģenda';

  @override
  String get balanceLevelName11 => 'Ārpus Kute grafikiem';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent% līdz $goal';
  }

  @override
  String get balanceGoalsHeading => 'Mērķi';

  @override
  String get balanceGoalsTab => 'Mērķi';

  @override
  String get balanceLadderTitle => 'Līmeņi';

  @override
  String balanceLadderFrom(String amount) {
    return 'No $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Līdz $amount';
  }

  @override
  String get balanceGoalNext => 'Nākamais mērķis';

  @override
  String balanceGoalToGo(String amount) {
    return 'Vēl $amount';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Nākamais: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Pārvietot $amount uz Dolāriem';
  }

  @override
  String get balanceGoalMovePlain => 'Pārvietot uz Dolāriem';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Tu pārsniedzi $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin un dolāri kopā. Sal izliekas, ka tas nav nekas.';

  @override
  String get pnlNoHistoryTitle => 'Vēl nav peļņas';

  @override
  String get pnlByVenue => 'Pa platformām';

  @override
  String get portfolioPnlAllVenues => 'Viss';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozīcijas nav grafikā (vēsture nav pieejama)',
      one: '1 pozīcija nav grafikā (vēsture nav pieejama)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Kāpums $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Kritums $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Tu esi plusā par $amount';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Tu esi mīnusā par $amount';
  }

  @override
  String get portfolioPnlFromClosed => 'No slēgtām pozīcijām';

  @override
  String get portfolioPnlOnOpen => 'Atvērtajās pozīcijās';

  @override
  String get portfolioPnlByProduct => 'Pēc produkta';

  @override
  String get portfolioClosedPositions => 'Slēgtās pozīcijas';

  @override
  String get portfolioBrowseInvesting => 'Pārlūkot investēšanu';

  @override
  String get dollarsStartInvesting => 'Sākt investēt';

  @override
  String get activityFilterTrades => 'Darījumi';

  @override
  String get activityFilterPayouts => 'Izmaksas';

  @override
  String get activityFilterTransfers => 'Pārskaitījumi';

  @override
  String activityRowClosedLong(String coin) {
    return 'Slēgts · $coin Long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Slēgts · $coin Short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realizētā visā laikā';

  @override
  String get pnlStatUnrealisedAllTime => 'Nerealizētā visā laikā';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investēts $venue';
  }

  @override
  String get pnlStatWinRate => 'Veiksmes rādītājs';

  @override
  String get portfolioAllTime => 'Viss laiks';

  @override
  String get barWhatIsThis => 'Kas tas ir?';

  @override
  String get barReceiveExplainSub => 'Sal paskaidro, kā darbojas saņemšana';

  @override
  String get barReceiveQuestion =>
      'Paskaidro šo saņemšanas ekrānu: QR kodu, Lightning adresi, Apvienots vs Tikai Bitcoin vs Tikai Lightning un ko nozīmē “Pieņem arī”';

  @override
  String get barScannerLabel => 'Ko es varu skenēt?';

  @override
  String get barScannerQuestion =>
      'Ko es varu skenēt ar Kute skeneri: adreses, rēķinus, QR kodus, un kas notiek pēc skenēšanas?';

  @override
  String get barBackupLabel => 'Kāpēc dublēt?';

  @override
  String get barBackupQuestion =>
      'Kāpēc man jādublē savs maciņš, kas ir atkopšanas frāze un kā to droši glabāt?';

  @override
  String get barReceiptLabel => 'Kas te notika?';

  @override
  String get barReceiptQuestion =>
      'Paskaidro šo darījuma kvīti: kas tika pārvietots, maksas, statuss un ko nozīmē katra rinda';

  @override
  String get barAskSalSub => 'Jautā Sal par šo ekrānu';

  @override
  String get barMoveMoney => 'Pārvietot naudu';

  @override
  String get barMoveMoneySub => 'jautā Sal, kur to novirzīt';

  @override
  String get barAskWhatNext => 'Jautā Sal, kas notiks tālāk';

  @override
  String get barAskAboutKute => 'Jautā Sal par Kute';

  @override
  String get searchHomeRecent => 'Nesenie';

  @override
  String get searchHomeClear => 'Notīrīt';

  @override
  String get searchScopeTitle => 'Kur meklēt';

  @override
  String get searchShowMore => 'Rādīt vairāk';

  @override
  String get shareSendToAnyone => 'Sūtīt jebkuram';

  @override
  String get shareSendToAnyoneSubtitle => 'Saite, ko saņem ar Kute';

  @override
  String get shareWhoIsItFor => 'Kam tas paredzēts?';

  @override
  String get shareFirstNameHint => 'Vārds (neobligāti)';

  @override
  String get shareCreateLink => 'Izveidot saiti';

  @override
  String get shareCreatingLink => 'Veido saiti';

  @override
  String get shareCreateFailed => 'Neizdevās izveidot saiti. Mēģini vēlreiz.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, es tev nosūtīju $amount ar Kute. Saņem šeit: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Es tev nosūtīju $amount ar Kute. Saņem šeit: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, es tev nosūtīju prognozi Kute: $title: $outcome, $amount. Saņem: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Es tev nosūtīju prognozi Kute: $title: $outcome, $amount. Saņem: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, es tev nosūtīju investīciju Kute: $title: $outcome, $amount. Saņem: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Es tev nosūtīju investīciju Kute: $title: $outcome, $amount. Saņem: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Saite nosūtīta · gaida, kad $name saņems';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Saite nosūtīta · gaida saņemšanu';

  @override
  String get shareLinkClaimedReady => 'Saņemts · gatavs sūtīšanai';

  @override
  String get shareLinkPaid => 'Nosūtīts';

  @override
  String get shareLinkCancelled => 'Atcelts';

  @override
  String get shareLinkExpired => 'Beidzies';

  @override
  String get shareLinkCancel => 'Atcelt saiti';

  @override
  String get shareLinkCancelFailed => 'Neizdevās atcelt saiti. Mēģini vēlreiz.';

  @override
  String get shareLinkShareAgain => 'Kopīgot vēlreiz';

  @override
  String get sharePendingLinksTitle => 'Tavas nosūtītās saites';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name saņēma tavus $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Tavi $amount ir saņemti';
  }

  @override
  String get shareClaimedPromptBody =>
      'Nosūti tagad, lai pabeigtu. Līdzekļi atstās maciņu tikai pēc tava apstiprinājuma.';

  @override
  String get shareSendNow => 'Sūtīt tagad';

  @override
  String get shareLater => 'Vēlāk';

  @override
  String get storageWarningBackupTitle => 'Pieraksti savus 12 vārdus';

  @override
  String get storageWarningBackupBody =>
      'Šis maciņš atrodas šajā pārlūkā. Pārlūks var izdzēst vietnes datus, ja to neatver 7 dienas. Tavi 12 vārdi ir vienīgais veids, kā to atgūt.';

  @override
  String get storageWarningHomeScreenTitle => 'Pievieno Kute sākuma ekrānam';

  @override
  String get storageWarningHomeScreenBody =>
      'Sākuma ekrānā Kute saglabā savus datus, pat ja to kādu laiku neatver. Atver izvēlni Kopīgot un izvēlies Pievienot sākuma ekrānam. Tur Kute sāk bez datiem: pieskaries Pieteikties un ievadi savus 12 vārdus.';

  @override
  String get storageWarningDockTitle => 'Pievieno Kute Dock joslai';

  @override
  String get storageWarningDockBody =>
      'Safari izvēlies Fails un pēc tam Pievienot Dock. Tad Kute atveras no Dock kā atsevišķa lietotne, nošķirta no Safari. Kute sāk bez datiem: izvēlies Pieteikties un ievadi savus 12 vārdus.';

  @override
  String get shareSendFailed =>
      'Neizdevās nosūtīt. Kute jautās vēlreiz nākamajā atvēršanas reizē.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender tev atsūtīja $amount';
  }

  @override
  String get claimSomeone => 'Kāds';

  @override
  String claimMarketLine(String market) {
    return 'prognozei par $market';
  }

  @override
  String get claimButton => 'Saņemt';

  @override
  String get claimClaiming => 'Saņem';

  @override
  String get claimOnItsWay => 'Ceļā';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Tas pienāks, kad $sender atvērs Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender tev atsūtīja prognozi';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender tev atsūtīja investīciju';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Gaida, kad $sender to nosūtīs';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount ir tavos Dolāros';
  }

  @override
  String get claimPlacePrediction => 'Veikt prognozi';

  @override
  String get claimPlaceInvestment => 'Veikt investīciju';

  @override
  String get claimOpenMarket => 'Atvērt tirgu';

  @override
  String get claimAlreadyClaimed => 'Šī saite jau ir saņemta.';

  @override
  String get claimExpired => 'Šīs saites derīgums ir beidzies.';

  @override
  String get claimUnavailable => 'Šī saite nav pieejama.';

  @override
  String get claimFailed => 'Neizdevās saņemt. Mēģini vēlreiz.';

  @override
  String get claimNeedsWallet =>
      'Tavs maciņš vēl tiek sagatavots. Mēģini vēlreiz pēc brīža.';

  @override
  String get shareMarketShareLink => 'Sūtīt saiti';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Paskaties Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance% iespēja';
  }

  @override
  String get sendRecipientSearchHint => 'Vārds, tālrunis vai kripto adrese';

  @override
  String get sendRecipientSearchHintNoPhone => 'Vārds vai kripto adrese';

  @override
  String get sendMoveToYourDollars => 'Pārvietot uz taviem Dolāriem';

  @override
  String get sendMoveToYourBitcoin => 'Pārvietot uz tavu Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Saņēmējs: $name';
  }

  @override
  String get sendWhatSubtitle => 'Ko tu sūti?';

  @override
  String get sendWhatGift => 'Prognoze vai investīcija';

  @override
  String get sendDollarsTitle => 'Sūtīt dolārus';

  @override
  String sendCoinTitle(String coin) {
    return 'Sūtīt $coin';
  }

  @override
  String get sendContacts => 'Kontakti';

  @override
  String get sendToAFriend => 'Sūtīt draugam';

  @override
  String get sendToAFriendSub => 'Saņem ar Kute, maciņš nav vajadzīgs';

  @override
  String get sendDollarsToAFriend => 'Sūtīt dolārus draugam';

  @override
  String get sendSomeoneElse => 'Kāds cits';

  @override
  String get sendAllowContactsInSettings => 'Atļauj kontaktus iestatījumos';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute var rādīt tikai tevis atļautos kontaktus';

  @override
  String get sendNoContactsMatch => 'Nav atbilstošu kontaktu';

  @override
  String get sendContactsSearchHint => 'Meklēt kontaktus';

  @override
  String get sendContactsSeeYours => 'Skatīt savus kontaktus';

  @override
  String get sendContactsSeeYoursSub => 'Sūti draugiem no tālruņa kontaktiem';

  @override
  String sendLinkToPhone(String phone) {
    return 'Sūtīt saiti uz $phone';
  }

  @override
  String get sendBadgeKute => 'Izmanto Kute';

  @override
  String get sendBadgeLightning => 'Lightning adrese';

  @override
  String get usdReceiveFromYourBitcoin => 'No tava Bitcoin';

  @override
  String get receiveFromYourDollars => 'No taviem Dolāriem';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount Dolāros';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin un Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Nav $network adrese';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Sūtīt prognozi vai investīciju';

  @override
  String get sendPickMarketSub => 'Atrodi tirgu un tad izvēlies pusi';

  @override
  String get sendPickMarketSearchHint => 'Meklēt prognozēs un investēšanā';

  @override
  String get sendPickMarketNoResults => 'Nekas neatbilst';

  @override
  String get sendPickSideSub => 'Izvēlies pusi, ko saņēmējs saņems';

  @override
  String get shareSendAgainWhatsApp => 'Sūtīt vēlreiz ar WhatsApp';

  @override
  String get shareSendAgainSms => 'Sūtīt vēlreiz ar SMS';

  @override
  String get sendToLabel => 'Saņēmējs';

  @override
  String get predictionsChance => 'iespēja';

  @override
  String get actionSoon => 'Drīzumā';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Pirkt dolārus';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Šis paroļu pārvaldnieks nevar glabāt tavu Kute maciņu';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Tas neatbalsta atslēgu, kas vajadzīga Kute, tāpēc nekas netika izveidots.';

  @override
  String get passkeyPrfUseApplePasswords => 'Izmantot Apple Passwords';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Izmantot Google paroļu pārvaldnieku';

  @override
  String get passkeyPrfPickApplePasswords => 'Kad jautā, izvēlies Passwords';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Kad jautā, izvēlies Google paroļu pārvaldnieku';

  @override
  String get passkeyPrfUsePhraseInstead => 'Izmantot atkopšanas frāzi';

  @override
  String get passkeyPrfTryAgain => 'Mēģināt vēlreiz';

  @override
  String get passkeyPrfSignInTitle =>
      'Šis paroļu pārvaldnieks neatgrieza tavu Kute atslēgu';

  @override
  String get passkeyPrfSignInBody =>
      'Nekas netika mainīts. Mēģini vēlreiz un izvēlies paroļu pārvaldnieku, kurā ir tava Kute piekļuves atslēga.';

  @override
  String get passkeyPrfRestoreBody =>
      'Tas neatbalsta atslēgu, kas Kute vajadzīga tava maciņa atvēršanai. Atjauno ar savu atkopšanas frāzi.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Atjaunot ar atkopšanas frāzi';

  @override
  String get passkeyChoiceWorksWithApple => 'Darbojas ar Apple Passwords';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Darbojas ar Google paroļu pārvaldnieku';

  @override
  String get sendRecipientSendingTo => 'Sūta uz';

  @override
  String get sendRecipientChange => 'Mainīt';

  @override
  String get sendOtherContacts => 'Citi kontakti';

  @override
  String get chartSheetTitle => 'Grafiks';

  @override
  String get chartIndEmaNote => 'Īstermiņa tendence, ātri mainās';

  @override
  String get chartIndBb => 'Bollindžera joslas';

  @override
  String get chartIndBbNote => 'Cik cena parasti svārstās';

  @override
  String get chartIndRsiNote => 'Vai pirkšana vai pārdošana ir pārmērīga';

  @override
  String get chartIndMacdNote => 'Momentums pagriežas augšup vai lejup';

  @override
  String get chartIndVwapNote => 'Vidējā samaksātā cena, svērta pēc apjoma';

  @override
  String get chartIndVolumeNote => 'Cik tirgots katrā periodā';

  @override
  String get chartReset => 'Atiestatīt';

  @override
  String chartPaneLimit(String name) {
    return '$name izslēgts: zem grafika ietilpst divi';
  }

  @override
  String get chartToolCursor => 'Kursors';

  @override
  String get chartToolHorizontalLine => 'Horizontāla līnija';

  @override
  String get chartToolPriceLine => 'Cenas līnija';

  @override
  String get chartPriceLines => 'Cenas līnijas';

  @override
  String get chartPriceLineNew => 'Jauna līnija';

  @override
  String get chartPriceLineNewNote => 'Pārbauda tikai, kamēr Kute ir atvērta';

  @override
  String get chartPriceLineAbove => 'Virs cenas';

  @override
  String get chartPriceLineBelow => 'Zem cenas';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Sasniegta $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin sasniedza $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Jums ir $count cenas līnijas. Noņemiet vienu, lai pievienotu citu.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Tā ir pašreizējā cena. Izvēlieties līmeni virs vai zem tās.';

  @override
  String get chartPriceLineTooFar =>
      'Tas ir pārāk tālu no cenas. Izvēlieties tuvāku līmeni.';

  @override
  String get chartPriceLineRemoveTitle => 'Vai noņemt šo cenas līniju?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin pie $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Noņemt';

  @override
  String get chartMoreTools => 'Vairāk';

  @override
  String get chartColor => 'Krāsa';

  @override
  String get chartBlueColor => 'Zila';

  @override
  String get chartLineSolid => 'Nepārtraukta līnija';

  @override
  String get chartLineDashed => 'Svītrlīnija';

  @override
  String get chartExtendLine => 'Pagarināt pa labi';

  @override
  String get chartLock => 'Bloķēt';

  @override
  String get chartUnlock => 'Atbloķēt';

  @override
  String get chartDuplicate => 'Dublēt';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Pieskaries pirmajam punktam: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Tagad pieskaries otrajam punktam.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool paliek ieslēgts. Pieskaries tam, lai apturētu.';
  }

  @override
  String get chartHintLocked => 'Bloķēts. Atbloķē, lai pārvietotu.';

  @override
  String get chartHintPickToolKeep =>
      'Izvēlies rīku. Pieskaries divreiz, lai tas paliktu ieslēgts.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Tirgo platformā $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, ko tirgo platformā $venue, izmantojot Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, ko tirgo Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp =>
      'beztermiņa līgums uz kriptovalūtas žetonu';

  @override
  String get hlAboutKindStockPerp => 'ar akcijām saistīts beztermiņa līgums';

  @override
  String get hlAboutKindCommodityPerp => 'ar precēm saistīts beztermiņa līgums';

  @override
  String get hlAboutKindIndexPerp => 'ar indeksu saistīts beztermiņa līgums';

  @override
  String get hlAboutKindFxPerp => 'valūtu pāra beztermiņa līgums';

  @override
  String get hlAboutKindPreIpoPerp =>
      'beztermiņa līgums uz privātu uzņēmumu pirms IPO';

  @override
  String get hlAboutKindRatesPerp => 'procentu likmes beztermiņa līgums';

  @override
  String get hlAboutKindPerp => 'beztermiņa līgums';

  @override
  String get hlAboutKindSpot => 'spot žetons';

  @override
  String get hlAboutKindStockSpot => 'akcijai piesaistīts spot žetons';

  @override
  String get hlAboutKindCommoditySpot => 'precei piesaistīts spot žetons';

  @override
  String get hlAboutKindIndexSpot => 'indeksam piesaistīts spot žetons';

  @override
  String get receiptAskWhatHappened => 'Kas te notika?';

  @override
  String receiptCardOnSide(String side) {
    return 'Mana izvēle: $side';
  }

  @override
  String get receiptCardEntryChance => 'Iespēja, kad iegāju';

  @override
  String get receiptCardCashedOut => 'Izņemts';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Pārdots par $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Ne šoreiz';

  @override
  String get receiptCardPaidOut => 'Izmaksāts';

  @override
  String get receiptCardMoved => 'Pārvietots';

  @override
  String get receiptEdgeNoBank => 'Šajā maksājumā necieta neviena banka.';

  @override
  String get receiptEdgeSentNext => 'Nosūtīts. Nākamais.';

  @override
  String get receiptEdgeLanded => 'Pienāca. Nekādu veidlapu.';

  @override
  String get receiptEdgeIncoming => 'Ceļā. Pacietība ir funkcija.';

  @override
  String get receiptEdgeMoved => 'Tā pati nauda. Labāka vieta.';

  @override
  String get receiptEdgeStacked => 'Sakrāju vēl mazliet.';

  @override
  String get receiptEdgeTookSome => 'Mazliet noņēmu no galda.';

  @override
  String get receiptEdgeLockedIn => 'Izlemts. Tagad gaidām.';

  @override
  String get receiptEdgeOnRecord => 'Mana prognoze. Oficiāli.';

  @override
  String get receiptEdgeTookWin => 'Paņēmu peļņu un aizgāju.';

  @override
  String get receiptEdgeCutIt => 'Nogriezu. Ejam tālāk.';

  @override
  String get receiptEdgeInAndOut => 'Iekšā un ārā.';

  @override
  String get receiptEdgeWrongToday => 'Šodien garām. Rīt atkal.';

  @override
  String get receiptEdgeLesson => 'Mācība samaksāta pilnā apmērā.';

  @override
  String get receiptEdgeCollected => 'Paredzēju. Saņēmu.';

  @override
  String get receiptEdgeOpened => 'Iekšā. Tagad tirgus kārta.';

  @override
  String get receiptResult => 'Rezultāts';

  @override
  String get categoryFilterPrompt => 'Filtrs';

  @override
  String activityPaidFrom(String source) {
    return 'Samaksāts no: $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Samaksāts no: $first un $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Nākamais · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset augšup vai lejup · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset augšup vai lejup · $minutes min';
  }

  @override
  String get sendFrequent => 'Biežākie';

  @override
  String get sendAllContacts => 'Visi kontakti';

  @override
  String get shareCardReadyTitle => 'Tava kartīte ir gatava';

  @override
  String shareCardToday(String change) {
    return '$change šodien';
  }

  @override
  String shareCardForNamed(String name) {
    return '$name, tev';
  }

  @override
  String get shareCardForYou => 'Tev';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, ieteikums tev';
  }

  @override
  String get shareCardPickForYou => 'Ieteikums tev';

  @override
  String get shareCardInvestmentForYou => 'Ieguldījums tev';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, ieguldījums tev';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome uzvarēs';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'bitkoinos · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Saņem to Kute';

  @override
  String get shareEdgeStockEarly => 'Daži no mums pērk pirms virsrakstiem.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Kāpums $change. Lūdzu.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Es taču teicu.';
  }

  @override
  String get shareEdgeStockDiscount => 'Atlaide, nevis katastrofa.';

  @override
  String get shareEdgeStockPanic => 'Pērku, kamēr tu krīti panikā.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance saka, ka esmu priekšā laikam, nevis kļūdos.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance pūļa kļūdās.';
  }

  @override
  String get shareEdgePredictionDare => 'Izvēlies otru pusi. Uzdrošinies.';

  @override
  String get shareEdgePredictionPolitics =>
      'Aptaujas ir viedokļi. Šī ir nauda.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome vai nekas.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Tērē gudri. Vai ne.';

  @override
  String get shareEdgeMoneyFlex => 'Uzskati to par flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Bezmaksas bitkoins. Reti redzēts.';

  @override
  String get shareEdgeBragPattern => 'Nevis veiksme. Likumsakarību atpazīšana.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, kamēr tu skrollēji.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Dziļā mīnusā, joprojām tirgojos.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Rakstura rūdīšana, $amount reizē.';
  }

  @override
  String get shareEdgePatience => 'Pacietība arī ir pozīcija.';

  @override
  String shareCardChanceOf(String outcome) {
    return '$outcome: varbūtība';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount: $outcome';
  }

  @override
  String get bragMyPosition => 'Mana pozīcija';

  @override
  String get shareCardOutcomeYes => 'Jā';

  @override
  String get shareCardOutcomeNo => 'Nē';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name: $price, šodien kāpums $change';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name: $price, šodien kritums $change';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name: netiešā cena $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name: $price par barelu';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name: $price par unci';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name: $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Tirgus vērtējums: $outcome – $chance iespēja';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Tirgus vērtējums: $chance iespēja';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorīts: $outcome ($chance) vs $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorīts: $outcome ($chance)';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance iespēja uzvarēt';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance iespēja, ka tas notiks';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$outcome: $chance iespēja';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance iespēja, ka tas notiks';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$outcome: $chance iespēja';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance par „Jā”';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance par „Nē”';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance iespēja';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, draugs tev atsūtīja';
  }

  @override
  String get claimCardFromFriend => 'Draugs tev atsūtīja';

  @override
  String claimCardPickNamed(String name) {
    return '$name, draugs tev atsūtīja ieteikumu';
  }

  @override
  String get claimCardPick => 'Draugs tev atsūtīja ieteikumu';

  @override
  String get claimCardTapClaim => 'Tas ir tavs. Pieskaries „Saņemt”.';

  @override
  String get bragWonCaps => 'Es taču teicu';

  @override
  String bragWonFrom(String entry) {
    return 'Uzvara no $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Samaksāts $paid · Izmaksāts $payout';
  }

  @override
  String get bragWonAction => 'Palielies ar šo laimestu';

  @override
  String get bragEdgeWonReceipts => 'Izšķirts. Pierādījumi pielikumā.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Iekšā par $entry. Novecoja labi.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount par pareizu prognozi.';
  }

  @override
  String get challengeToggle => 'Izaicināt';

  @override
  String get challengeToggleSub => 'Izaicini izvēlēties otru pusi';

  @override
  String get challengeCaps => 'Es tevi izaicinu';

  @override
  String challengeCapsNamed(String name) {
    return '$name, es tevi izaicinu';
  }

  @override
  String get challengeCapsRecipient => 'Draugs tevi izaicina';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, izaicinājums';
  }

  @override
  String get challengeMySide => 'Mana puse';

  @override
  String get challengeFriendSide => 'Drauga puse';

  @override
  String get challengeYourSide => 'Tava puse?';

  @override
  String challengeStake(String amount) {
    return '$amount spēlei, es maksāju';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Es esmu par $side. Domā, ka kļūdos? Izvēlies otru pusi.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Es saku $side. Uzdrošināsies?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Pierādi, ka kļūdos.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Es izvēlējos $side. Tavs gājiens.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Bez saistībām. Pārbaudīju.';

  @override
  String get shareEdgeMoneyMakeItText => 'Nauda, bet kā īsziņa.';

  @override
  String get shareEdgeMoneyLowBar => 'Ātrāk nekā banka. Latiņa zema.';

  @override
  String get shareEdgeMoneyNoForms => 'Bez veidlapām. Bez pļāpām.';

  @override
  String get shareEdgeMoneyActNatural => 'Pārsteigums. Uzvedies dabiski.';

  @override
  String get shareEdgeMoneyInAdvance => 'Lūdzu. Jau iepriekš.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount, bez liekiem jautājumiem.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'Dāvana. Ne aizdevums. Laikam.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Neiztērē visu uzreiz.';

  @override
  String get shareEdgeMoneyGetUsed => 'Tikai nepierodi.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Ar mīlestību. Un mazliet ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Bankai neviens neprasīja.';

  @override
  String get shareEdgeMoneyHandlePatience => 'Bitkoins. Turēt pacietīgi.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Krāj atbildīgi.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitkoins. Bez lekcijas.';

  @override
  String get shareEdgeMoneyTinySats => 'Mazi sati. Liela atbildība.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitālie dolāri. Tie paši dolāri.';

  @override
  String get shareEdgeMoneyNoEnvelope =>
      'Kā skaidra nauda, tikai bez kartītes.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dolāri. Bez lidostas kursa.';

  @override
  String get shareEdgePickScreenshot => 'Mana prognoze. Ekrānšāviņš obligāts.';

  @override
  String get shareEdgePickSaidFirst => 'Sadaļa: es to teicu pirms visiem.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Galīgā atbilde.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Nav padoms. Tikai stingrs viedoklis.';

  @override
  String get shareEdgePickDidReading => 'Iedziļinājos. Lielākoties.';

  @override
  String get shareEdgePickToldYouSo => 'Saglabāju „es taču teicu“ brīdim.';

  @override
  String get shareEdgePickConviction => 'Pārliecība man piestāv.';

  @override
  String get shareEdgePickNotFree => 'Viedokļi ir par brīvu. Šis nav.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount saka: $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Maz drāmas. Daudz pārliecības.';

  @override
  String get shareEdgePickInsufferable => 'Ja trāpīs, tu mani nevarēsi ciest.';

  @override
  String get shareEdgePickRevolutionary => 'Izvēlos favorītu. Revolucionāri.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance piekrīt. Gudrs pūlis.';
  }

  @override
  String get shareEdgePickSafePick => 'Droša izvēle. Bet tomēr izvēle.';

  @override
  String get shareEdgePickWithOdds => 'Izvēlējos pēc izredzēm. Negaidīti.';

  @override
  String get shareEdgePickOnPurpose => 'Autsaiders. Ar nodomu.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Tikai $chance tic. Man der.';
  }

  @override
  String get shareEdgePickLongShot => 'Maz izredžu. Maz skaidrojumu.';

  @override
  String get shareEdgePickContrarian => 'Pret straumi. Ne kļūdas pēc.';

  @override
  String get shareEdgeTopicDebates => 'Debates ir troksnis. Izredzes – nē.';

  @override
  String get shareEdgeTopicCoach => 'Šodien visi ir treneri.';

  @override
  String get shareEdgeTopicVolatility => 'Svārstības iekļautas. Bez piemaksas.';

  @override
  String get shareEdgeTopicMinutes => 'Lasi protokolus. Visus.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Izvēlies pusi. Vai vienkārši vēro.';

  @override
  String get shareEdgeMarketHasOdds => 'Viedoklis par brīvu. Šim – izredzes.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Visi ir eksperti, līdz tas izšķiras.';

  @override
  String get shareEdgeMarketGroupChat => 'Grupas čats, iepazīsties: izredzes.';

  @override
  String get shareEdgeMarketHotTakes =>
      'Karsti viedokļi? Izredzes pievienotas.';

  @override
  String get shareEdgeMarketJustMarket => 'Nav padoms. Tikai tirgus.';

  @override
  String get shareEdgeMarketOddsMove => 'Izredzes mainās. Jautājums – nē.';

  @override
  String get shareEdgeMarketYourCall => 'Tu izlem. Bez spiediena.';

  @override
  String get shareEdgeMarketDiscuss => 'Apspriediet. Mierīgi.';

  @override
  String get shareEdgeMarketWhereLand => 'Un tu kurā pusē?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance saka: $side. Apspriediet.';
  }

  @override
  String get shareEdgeMarketHarder => 'Jā vai nē. Grūtāk, nekā izklausās.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Viens jautājums. Divas atbildes.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance nav garantija.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Jautājums vienkāršs. Jūtas – nē.';

  @override
  String get shareEdgeMarketLikely => 'Visticamāk nav garantēti.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return 'Vadībā $leader. Nekas nav izlemts.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance vēl nav kronēšana.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafiks: $leader. Vēsture: pagaidi.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Šodien līderis. Pajautā rīt vēlreiz.';

  @override
  String get shareEdgeMarketCrowdedField => 'Daudz kandidātu. Viena atbilde.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader: $chance. Nepārslēdz.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'Vadīt vēl nav uzvarēt.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorīts vēl nav fakts.';

  @override
  String get shareEdgeMarketUpsets => 'Pārsteigumi notiek. Favorīti arī.';

  @override
  String get shareEdgeMarketGameDecides => 'Izšķir spēle. Ne komentāri.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Izredzes laukumā nespēlē.';

  @override
  String get shareEdgeMarketScoreboard => 'Runā tagad. Rezultāts vēlāk.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Nu, pamēģini.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Es par $side. Tas ir brīdinājums.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Runāt ir lēti. Izvēlies pusi.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bail? Saprotams.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Ja vien tu nezini labāk.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return 'Es par $side. Tava kārta kļūdīties.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, un es nenožēloju.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Es ņēmu $side. Otra puse ir tava.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Pamēģini pārliecināt.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Tiksimies, kad izšķirsies.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Es par $side. Nāc ar pierādījumiem.';
  }

  @override
  String get shareEdgeStockJustChart => 'Nav padoms. Tikai grafiks.';

  @override
  String get shareEdgeStockFeelings => 'Grafikiem nerūp jūtas.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Varbūt dzirdēts?';
  }

  @override
  String get shareEdgeStockActNormal => 'Zaļa diena. Uzvedies normāli.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Nomierinies. Tikai $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Nesaku, ka zināju. Bet zināju.';

  @override
  String get shareEdgeStockTomorrow => 'Šodien augšā. Rīt nav mana problēma.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return '$name un zaļais. Ideāls pāris.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafiks augšā. Ego vietā.';

  @override
  String get shareEdgeStockDontClap => 'Neaplaudē. Vienkārši skaties.';

  @override
  String get shareEdgeStockDoubleDigits => 'Divciparu skaitlis. Atļauju.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Kāpums $change. Šortotāji, turieties.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Sarkana diena. Miers kā vienmēr.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Kritums $change. Skaties plašāk.';
  }

  @override
  String get shareEdgeStockPanicOptional =>
      'Kritumi notiek. Panika – pēc izvēles.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Kritums $change. Rakstura attīstība.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Kritums, ne sižeta pavērsiens.';

  @override
  String get shareEdgeStockStillHere => 'Šodien lejā. Joprojām šeit.';

  @override
  String get shareEdgeStockAsIntended => 'Svārstības: darbojas, kā paredzēts.';

  @override
  String get shareEdgeStockBadDay => 'Arī grafikiem ir sliktas dienas.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Kritums $change. Dziļi ieelpo.';
  }

  @override
  String get shareEdgeStockRiveting => 'Nekas nenotika. Aizraujoši.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Rāma diena. Garlaicība nenovērtēta.';

  @override
  String get shareEdgeStockSideways => 'Uz sāniem – arī virziens.';

  @override
  String get shareEdgeStockSuspicious => 'Šodien bez drāmas. Aizdomīgi.';

  @override
  String get shareEdgeStockNap => 'Grafiks nosnaudās.';

  @override
  String get shareEdgeStockPaintDry => 'Krāsa žūst. Vēroju profesionāli.';

  @override
  String get shareEdgeStockUnchanged => 'Bez izmaiņām. Bez nerviem.';

  @override
  String get shareEdgeStockShortUnbothered => 'Šortoju mierīgi.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ne viss kāpj augšā.';

  @override
  String get shareEdgeStockGravity => 'Gravitācija arī ir stratēģija.';

  @override
  String get shareEdgeStockShortHype => 'Šortoju ažiotāžu. Pieklājīgi.';

  @override
  String get shareEdgeStockShortContrarian => 'Pret straumi, ar grafiku.';

  @override
  String get shareEdgeStockFlipSide => 'Kādam jābūt otrā pusē.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Kritums $change. Kā plānots.';
  }

  @override
  String get shareEdgeStockICanWait => 'Šodien augšā. Es pagaidīšu.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Klusiņām zaļajā zonā.';

  @override
  String get shareEdgeBragGreenSuits => 'Zaļais man piestāv.';

  @override
  String get shareEdgeBragCopyMe => 'Paskaidrotu, bet tu nokopētu.';

  @override
  String get shareEdgeBragHumbleWorking => 'Pieticība? Strādāju pie tā.';

  @override
  String get shareEdgeBragNotVibes => 'Rezultāti, nevis vaibi.';

  @override
  String get shareEdgeBragMildlyPleased => 'Nepārsteidz. Mazliet priecē.';

  @override
  String get shareEdgeBragNotAPromise => 'Pagātnes rezultāti. Ne solījums.';

  @override
  String get shareEdgeBragBeforeItChanges =>
      'Ekrānšāviņš, kamēr nav mainījies.';

  @override
  String get shareEdgeBragMainCharacter => 'Galvenā varoņa enerģija.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Tagad ar mani būs grūti.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Šī ir mana mierīgā versija.';

  @override
  String get shareEdgeBragAllegedly => 'Liels skaitlis. Mazs ego. It kā.';

  @override
  String get shareEdgeBragStillAWin => 'Mazs pluss. Bet pluss.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rīga nav vienā dienā celta.';
  }

  @override
  String get shareEdgeBragModest => 'Pieticīgi. Kā es.';

  @override
  String get shareEdgeBragHumbled => 'Īslaicīga pazemība.';

  @override
  String get shareEdgeBragRedPhase => 'Sarkanais ir tikai posms.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Mīnus $amount. Mācības komplektā.';
  }

  @override
  String get shareEdgeBragNotOut => 'Kritu, bet neizkritu.';

  @override
  String get shareEdgeBragGrowth => 'Publicēju zaudējumus. Izaugsme.';

  @override
  String get shareEdgeBragHumbleEra => 'Mana pieticības ēra.';

  @override
  String get shareEdgeBragOnTheChin => 'Pieņēmu sitienu. Graciozi.';

  @override
  String get shareEdgeBragNotMyBest => 'Ne labākais. Ne pēdējais.';

  @override
  String get shareEdgeBragDignified => 'Sarkanajā zonā, bet ar cieņu.';

  @override
  String get shareEdgeBragTuition => 'Zaudējumi ir mācību maksa.';

  @override
  String get shareEdgeBragNetCalm => 'Tīrā nulle. Tīrs miers.';

  @override
  String get shareEdgeBragBalanced => 'Nulle. Ideāls līdzsvars.';

  @override
  String get shareEdgeBragDidntPanic => 'Neuzvarēju. Nezaudēju. Nepanikoju.';

  @override
  String get shareEdgeBragUndefeated => 'Nulle nekad nezaudē.';

  @override
  String get shareEdgeBragWithStyle => 'Uz sāniem, bet stilīgi.';

  @override
  String get shareEdgeBragSharedAnyway => 'Nav ko redzēt. Dalos tik un tā.';

  @override
  String get shareEdgeBragSteadyHands => 'Līdzena līnija. Stingras rokas.';

  @override
  String get shareEdgeBragBlinked => 'Tirgus pamirkšķināja. Es – nē.';

  @override
  String get shareEdgeBragEvenTemper => 'Līdzens. Kā mans raksturs.';

  @override
  String get shareEdgeBragNoDrama => 'Nulle drāmas. Nulle izmaiņu.';

  @override
  String get bragEdgeWonToldPolitely => 'Es taču teicu. Pieklājīgi.';

  @override
  String get bragEdgeWonNormal => 'Paredzēju. Uzvedīšos normāli.';

  @override
  String get bragEdgeWonMyFavour => 'Izšķīrās man par labu.';

  @override
  String get bragEdgeWonPaysSometimes => 'Taisnība atmaksājas. Dažreiz.';

  @override
  String get bragEdgeWonAgreed => 'Tirgus piekrita. Galu galā.';

  @override
  String get bragEdgeWonMySide => 'Mana puse nepievīla.';

  @override
  String get bragEdgeWonThenPayout => 'Vispirms pacietība, tad izmaksa.';

  @override
  String get bragEdgeWonNoNotes => 'Piezīmju nav.';

  @override
  String get bragEdgeWonFutureSelf => 'Ekrānšāviņš nākotnes sev.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Vispirms agri, tad pareizi.';

  @override
  String get bragEdgeWonCollecting => 'Klusiņām vācu.';

  @override
  String get bragEdgeWonNotSurprised => 'Varētu tēlot pārsteigumu. Bet nē.';

  @override
  String get receiptEdgeSentNoHold => 'Nosūtīts. Bez gaidīšanas mūzikas.';

  @override
  String get receiptEdgeSentBeforeBank => 'Izdarīts, pirms banka atvērās.';

  @override
  String get receiptEdgeSentDrama => 'Nauda kustējās. Drāma – nē.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekundes, ne darba dienas.';

  @override
  String get receiptEdgeSentThankLater => 'Nosūtīts. Pateiksies vēlāk.';

  @override
  String get receiptEdgeSentEfficient => 'Dāsni un efektīvi.';

  @override
  String get receiptEdgeSentOneTap => 'Viens pieskāriens. Bez veidlapām.';

  @override
  String get receiptEdgeSentPaidUp => 'Norēķinājos. Ejam tālāk.';

  @override
  String get receiptEdgeSentAdult => 'Nokārtots. Kā pieaugušie dara.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount aizceļoja sekundēs.';
  }

  @override
  String get receiptEdgeSentSaga => 'Naudas sūtīšana nav sāga.';

  @override
  String get receiptEdgeReceivedCasual => 'Saņēmu naudu. Nekas īpašs.';

  @override
  String get receiptEdgeReceivedNoted => 'Saņemts. Piefiksēts. Novērtēts.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return 'Plus $amount. Mierīgi.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Pienāca ātrāk par „paldies“.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Nauda ienāca. Garastāvoklis cēlās.';

  @override
  String get receiptEdgeReceivedGrace => 'Pieņemts graciozi.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Pat nevajadzēja prasīt divreiz.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Algas diena, neplānota.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Pienāca. Bez bankas pa vidu.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Pieņemu komplimentus un pārskaitījumus.';

  @override
  String get receiptEdgeIncomingAlmost => 'Gandrīz klāt. Nestāvi virs galvas.';

  @override
  String get receiptEdgeIncomingLoading => 'Ielādējas. Mierīgi.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'Ceļā. Atsvaidzināšana nepalīdzēs.';

  @override
  String get receiptEdgeIncomingNotChecking => 'Jau ceļā. Es nepārbaudu.';

  @override
  String get receiptEdgeIncomingPending => 'Procesā. Kā vairums labu lietu.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'Ienāk. Pacietības režīms ieslēgts.';

  @override
  String get receiptEdgeIncomingSnacks => 'Ceļā. Uzkodas nav iekļautas.';

  @override
  String get receiptEdgeIncomingMinute => 'Labas lietas prasa laiku.';

  @override
  String get receiptEdgeIncomingMotion => 'Nauda kustībā.';

  @override
  String get receiptEdgeIncomingWatched => 'Vērots pārskaitījums nepienāk.';

  @override
  String get receiptEdgeMovedFurniture => 'Pārbīdu mēbeles.';

  @override
  String get receiptEdgeMovedDidntLose => 'Pārcēlu. Nepazaudēju.';

  @override
  String get receiptEdgeMovedPockets => 'No kreisās kabatas labajā.';

  @override
  String get receiptEdgeMovedRelocated => 'Nauda, pārvietota.';

  @override
  String get receiptEdgeMovedNewRoom => 'Tas pats saimnieks. Jauna istaba.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Mājas uzkopšana, tikai naudai.';

  @override
  String get receiptEdgeMovedShuffle => 'Stratēģiska pārkārtošana.';

  @override
  String get receiptEdgeMovedGrownUp => 'Naudas kārtība pieaugušo līmenī.';

  @override
  String get receiptEdgeMovedOrganised => 'Sakārtots. Uz brīdi.';

  @override
  String get receiptEdgeMovedTidying => 'Tikai sakārtoju.';

  @override
  String get receiptEdgeMovedAllocating => 'Sadalu. Ļoti mierīgi.';

  @override
  String get receiptEdgeBoughtOverthink => 'Lieki nedomāju.';

  @override
  String get receiptEdgeBoughtPile => 'Papildināju kaudzīti.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Klusa krāšana.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Nevienam neteicu. Līdz šim.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Pērku, nevis ķeru brīdi.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount pārliecības.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Pirmkārt: pērc. Otrkārt: pacietība.';

  @override
  String get receiptEdgeBoughtNoise => 'Pērku. Troksni ignorēju.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Nopirku. Dzīvoju tālāk.';

  @override
  String get receiptEdgeBoughtShoes => 'Citi pērk kurpes.';

  @override
  String get receiptEdgeSoldKeptCool => 'Pārdevu daļu. Saglabāju mieru.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Apmainīts. Nenožēloju. Pagaidām.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Pārdots. Cenu vairs nepārbaudu.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviditāte iegūta.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Naudu paņēmu. Drāmu atstāju.';

  @override
  String get receiptEdgeSoldSleeping => 'Pārdots. Guļu mierīgi.';

  @override
  String get receiptEdgeSoldCashPosition => 'Skaidra nauda arī ir pozīcija.';

  @override
  String get receiptEdgeSoldDeliberately => 'Uz skaidru naudu. Apzināti.';

  @override
  String get receiptEdgeSoldPressed => '„Pārdot“ nospiests. Mierīgi.';

  @override
  String get receiptEdgeSoldLittleCash => 'Mazliet skaidras naudas nekaitēs.';

  @override
  String get receiptEdgePredictedCommitted => 'Izlēmu. Gandrīz.';

  @override
  String get receiptEdgePredictedHardPart => 'Grūtākais ir gaidīt.';

  @override
  String get receiptEdgePredictedSkin => 'Viedoklis, tagad ar savu naudu.';

  @override
  String get receiptEdgePredictedNails => 'Prognoze iesniegta. Nagus negraužu.';

  @override
  String get receiptEdgePredictedTookSide => 'Izvēlējos pusi. Saglabāju mieru.';

  @override
  String get receiptEdgePredictedJustMySide => 'Nav padoms. Tikai mana puse.';

  @override
  String get receiptEdgePredictedResolution => 'Tiksimies, kad izšķirsies.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount par $side. Tas arī viss.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Iekšā. Augšā. Ārā.';

  @override
  String get receiptEdgeUpEgo => 'Peļņu paņēmu. Ego atstāju.';

  @override
  String get receiptEdgeUpWhileGreen => 'Aizgāju, kamēr bija zaļš.';

  @override
  String get receiptEdgeUpWhenToLeave => 'Zināt, kad iet prom, arī ir prasme.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Šeit pabeigts.';
  }

  @override
  String get receiptEdgeUpBooked => 'Piefiksēju.';

  @override
  String get receiptEdgeUpNoEncore => 'Zaļa izeja. Bez bisa.';

  @override
  String get receiptEdgeUpGreed => 'Alkatība nav stratēģija.';

  @override
  String get receiptEdgeUpDiscipline => 'Aizgāju plusā. Reta disciplīna.';

  @override
  String get receiptEdgeUpWinIsWin => 'Pluss ir pluss.';

  @override
  String get receiptEdgeDownDignity => 'Nogriezu zaudējumu. Cieņu saglabāju.';

  @override
  String get receiptEdgeDownExits => 'Iziet arī ir prasme.';

  @override
  String get receiptEdgeDownQuick => 'Kļūdījos. Bet ātri.';

  @override
  String get receiptEdgeDownLessonKept => 'Ārā agri. Mācība paliek.';

  @override
  String get receiptEdgeDownStubborn => 'Labāk iziet nekā spītēties.';

  @override
  String get receiptEdgeDownTookL => 'Zaudēju. Čeku paturēju.';

  @override
  String get receiptEdgeDownNotMyDay => 'Aizvēru. Ne mana diena.';

  @override
  String get receiptEdgeDownZeroTears => 'Sarkana izeja. Nulle asaru.';

  @override
  String get receiptEdgeDownHalfSkill => 'Atzīt ir puse prasmes.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Mācību maksa samaksāta.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Turp un atpakaļ. Bez suvenīriem.';

  @override
  String get receiptEdgeFlatWiser => 'Atpakaļ sākumā. Ar pieredzi.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulles summa. Nulle stresa.';

  @override
  String get receiptEdgeFlatNoHarm => 'Nekas slikts nenotika.';

  @override
  String get receiptEdgeFlatShrugged => 'Tirgus paraustīja plecus. Es arī.';

  @override
  String get receiptEdgeFlatStory => 'Tīrais rezultāts: stāsts.';

  @override
  String get receiptEdgeLostNextQuestion => 'Nākamais jautājums.';

  @override
  String get receiptEdgeLostRudely => 'Tirgus nepiekrita. Nepieklājīgi.';

  @override
  String get receiptEdgeLostHumour => 'Vienu zaudēju. Humora izjūtu – nē.';

  @override
  String get receiptEdgeLostCompany => 'Kļūdījos, bet labā kompānijā.';

  @override
  String get receiptEdgeLostOnMe => 'Šo es uzņemos.';

  @override
  String get receiptEdgeLostConfidence =>
      'Vieglāks maks. Tā pati pašpārliecība.';

  @override
  String get receiptEdgeLostWrongly => 'Paredzēju. Nepareizi.';

  @override
  String get receiptEdgeLostGraceful => 'Zaudēt ar cieņu arī ir flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Izredzes bija izredzes.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Ejam tālāk. Jau aizgāju.';

  @override
  String get receiptEdgeLostUpLesson => 'Mīnus prognoze. Plus mācība.';

  @override
  String get receiptEdgePaidResolved => 'Izšķirts. Saņemts.';

  @override
  String get receiptEdgePaidNormal => 'Izmaksa pienāca. Uzvedos normāli.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, izmaksāts pilnā apmērā.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Algas diena par pareizu prognozi.';

  @override
  String get receiptEdgeOpenedPulse => 'Pozīcija atvērta. Pulss normāls.';

  @override
  String get receiptEdgeOpenedCalmly => 'Iegāju mierīgi. Iziešu mierīgi.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Iekšā par $price. Piefiksēts.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Iekšā. Neatsvaidzinu katru minūti.';

  @override
  String get receiptEdgeOpenedSized => 'Pārliecība, atbildīgā apmērā.';

  @override
  String get receiptEdgeOpenedJustMine => 'Nav padoms. Tikai mans darījums.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Mums ar grafiku ir vienošanās.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Mana ieeja. Mana problēma.';

  @override
  String get receiptEdgeOpenedEither => 'Der jebkurš virziens.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mana izvēle: $outcome tirgū $title. Izvēlies otru pusi vai pievienojies. $amount es maksāju: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mana izvēle: $outcome tirgū $title. Izvēlies otru pusi vai pievienojies. $amount es maksāju: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Izvēlēties otru pusi';

  @override
  String get claimChallengeSameSide => 'Tā pati puse kā draugam';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Tavs draugs ir par $outcome';
  }

  @override
  String get activityLatest => 'Jaunākie';

  @override
  String get activityEarlier => 'Agrāk';

  @override
  String polyRowLeads(String leader, String chance) {
    return 'Vadībā $leader · $chance';
  }

  @override
  String get predictAboveTarget => 'virs mērķa';

  @override
  String get predictBelowTarget => 'zem mērķa';

  @override
  String get sendAPrediction => 'Sūtīt prognozi';

  @override
  String get sendAnInvestment => 'Sūtīt investīciju';

  @override
  String get sendAPredictionSub => 'Saņēmējs saņem tevis izvēlēto prognozi';

  @override
  String get sendAnInvestmentSub => 'Saņēmējs saņem tevis izvēlēto investīciju';

  @override
  String get sendPickOutcomeSub => 'Izvēlies iznākumu, ko saņēmējs saņems';

  @override
  String get sendPickAmountSub => 'Cik saņēmējs saņems?';

  @override
  String get sendToAFriendLabel => 'Draugam';

  @override
  String get sendPickRowSub => 'Vai investīciju. Atrodi tirgu, izvēlies pusi';

  @override
  String get chartSheetChartType => 'Grafika veids';

  @override
  String get chartGroupTrend => 'Tendence';

  @override
  String get chartGroupMomentum => 'Momentums';

  @override
  String get chartGroupVolatility => 'Svārstīgums';

  @override
  String get chartGroupDisplay => 'Skats';

  @override
  String get chartLogScaleNote => 'Vienāds % kāpums, vienāds augstums';

  @override
  String get chartYourTrades => 'Tavi darījumi';

  @override
  String get chartYourTradesNote => 'Tavi pirkumi un pārdošanas šeit';

  @override
  String get chartIndSmaNote => 'Ilgtermiņa tendence, lēni mainās';

  @override
  String get chartIndStNote => 'Slīdošs stops, kas mainās līdz ar tendenci';

  @override
  String get chartIndSrsiNote =>
      'Ātras pārpirktības un pārpārdotības svārstības';

  @override
  String get chartIndAtrNote => 'Cik parasti pārvietojas viens periods';

  @override
  String get chartIndIchimokuNote => 'Tendence un līmeņi vienā mākonī';

  @override
  String get chartIndPivotNote => 'Šodienas līmeņi no vakardienas';

  @override
  String get chartIndAdxNote => 'Cik spēcīga ir tendence';

  @override
  String get chartIndObvNote => 'Vai apjoms atbalsta kustību';

  @override
  String get chartIndVp => 'Apjoma profils';

  @override
  String get chartIndVpNote => 'Cenas, kurās tirgots visvairāk';

  @override
  String chartPriceLimit(String name) {
    return '$name izslēgts: uz cenas ietilpst četri';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return '$name iestatījumi';
  }

  @override
  String get chartParamLength => 'Garums';

  @override
  String get chartParamFast => 'Ātrā';

  @override
  String get chartParamSlow => 'Lēnā';

  @override
  String get chartParamSignal => 'Signāls';

  @override
  String get chartParamMultiplier => 'Reizinātājs';

  @override
  String get chartParamRsiLength => 'RSI garums';

  @override
  String get chartParamStochLength => 'Stohastiskā garums';

  @override
  String get chartParamSmoothK => '%K izlīdzināšana';

  @override
  String get chartParamSmoothD => '%D izlīdzināšana';

  @override
  String get chartParamRows => 'Rindas';

  @override
  String get chartParamSmoothing => 'Izlīdzināšana';

  @override
  String get chartParamConversion => 'Konversijas līnija';

  @override
  String get chartParamBase => 'Bāzes līnija';

  @override
  String get chartParamSpanB => 'Span B';

  @override
  String get chartParamDisplacement => 'Nobīde';

  @override
  String get polyPeriodMatch => 'Mačs';

  @override
  String get polyPeriodFullGame => 'Visa spēle';

  @override
  String polyPeriodGame(int number) {
    return '$number. spēle';
  }

  @override
  String polyPeriodMap(int number) {
    return '$number. karte';
  }

  @override
  String polyPeriodSet(int number) {
    return '$number. sets';
  }

  @override
  String get polyPeriodFirstHalf => '1. puslaiks';

  @override
  String get polyPeriodSecondHalf => '2. puslaiks';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. periods';
  }

  @override
  String get polyPeriodFirstFive => 'Pirmie 5 iningi';

  @override
  String get polyPeriodFirstInning => '1. inings';

  @override
  String get polyLineSetHandicap => 'Setu handikaps';

  @override
  String get polyLineTotalGames => 'Kopā spēles';

  @override
  String get polyLineTotalSets => 'Kopā seti';

  @override
  String get polyLineTotalKills => 'Kopā nogalinājumi';

  @override
  String get polyLineTotalRounds => 'Kopā raundi';

  @override
  String get polyLineDuration => 'Ilgums';

  @override
  String get polyLineTeamTotals => 'Komandu kopsummas';

  @override
  String get polyLinePlayers => 'Spēlētāji';

  @override
  String polyLinesNotTrading(int count) {
    return 'Vēl netirgo · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Izšķirti · $count';
  }

  @override
  String get polySideOver => 'Virs';

  @override
  String get polySideUnder => 'Zem';

  @override
  String get sendPickCardSub => 'Izvēlies tirgu, pusi un summu';

  @override
  String get sendPredictionCta => 'Sūtīt prognozi';

  @override
  String get sendInvestmentCta => 'Sūtīt investīciju';

  @override
  String get sendPickYourFriend => 'Tavs draugs';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who saņem $amount: $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side, iespēja $chance';
  }

  @override
  String get sendPickHowItWorks => 'Saņem un ar vienu pieskārienu izvieto';

  @override
  String get shareCardPredictionForYou => 'Prognoze tev';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, prognoze tev';
  }

  @override
  String get slipShareEnterAmount => 'Ievadi sūtāmo summu';

  @override
  String slipShareMinimum(String amount) {
    return 'Lai nosūtītu, ievadi vismaz $amount';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Var nosūtīt tikai “Jā”: $outcome. Pārslēdz uz “Jā”, lai nosūtītu.';
  }

  @override
  String get sendPickMarketHow =>
      'Atrodi tirgu, izvēlies pusi un summu, tad pieskaries Sal, lai nosūtītu';

  @override
  String slipSendCta(String amount, String side) {
    return 'Sūtīt $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Var nosūtīt tikai “Jā”: $outcome';
  }

  @override
  String get sendPickChipFriend => 'Sūtīšana draugam';

  @override
  String get sendPickSearchHint => 'Meklēt prognozes un investīcijas';

  @override
  String get sendPickSheetTitle => 'Izvēlies dāvanu';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Izvēlies dāvanu saņēmējam: $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Saņēmējs: $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Sūtīt $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Izvēlies iznākumu';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Tu pērc, saņem $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Tu pērc draugam';

  @override
  String get inviteCardCaps => 'Tu esi uzaicināts';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount atlaide';
  }

  @override
  String get inviteCardFees => 'Kute maksām';

  @override
  String get inviteCardJoin => 'Pievienojies man Kute';

  @override
  String get inviteCardUseCode => 'Pievienojoties izmanto manu kodu';

  @override
  String get shareEdgeInviteWelcome => 'Es tevi šeit atvedu. Nav par ko.';

  @override
  String get shareEdgeInviteGroupChat => 'Tavai grupas sarunai to vajadzēja.';

  @override
  String get shareEdgeInviteSurprised => 'Tevi ieteica. Izliecies pārsteigts.';

  @override
  String get shareEdgeInviteTwice => 'Neliec man jautāt divreiz.';

  @override
  String get shareEdgeInviteChainLetter =>
      'Tā nav ķēdes vēstule. Mazliet labāk.';

  @override
  String get shareEdgeInviteCut => 'Es saņemu daļu. Tu atlaidi. Visiem labi.';

  @override
  String get shareEdgeInviteFees => 'Zemākas maksas. Tikpat viedokļu.';

  @override
  String get shareEdgeInviteDog => 'Atlaide ir īsta. Sunim vienalga.';

  @override
  String get balanceGoalShareMyLevel => 'Kopīgot manu līmeni';

  @override
  String get goalCardCaps => 'Mans līmenis';

  @override
  String get shareEdgeGoalNotFlex => 'Nav lielīšanās. Tikai līmenis.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal pārbaudīja. Joprojām bez iespaida.';

  @override
  String get shareEdgeGoalNoRush => 'Pa vienam līmenim. Bez steigas.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Neviens neprasīja. Tāpat kopīgoju.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal saka, ka tas ir nieks. Saka to bieži.';

  @override
  String get shareEdgeGoalOnPurpose => 'Lēns kāpums. Ar nodomu.';

  @override
  String get shareEdgeGoalNoTrophy => 'Nav trofejas. Tikai suns un līmenis.';

  @override
  String get shareEdgeGoalYourTurn => 'Tava kārta. Sal pagaidīs.';

  @override
  String get receiveArrivesAsBitcoin => 'Pienāk kā bitcoin';

  @override
  String get sendEmailNoLightning => 'E-pasts, nav Lightning adreses';

  @override
  String get barNeedLightningAddress => 'Nav Lightning adreses';

  @override
  String get orderNoticePlacingPrediction => 'Veic tavu prognozi';

  @override
  String get orderNoticePlacingOrder => 'Veic tavu rīkojumu';

  @override
  String get orderNoticeWaitingMoney => 'Gaidām, kad pienāks tava nauda';

  @override
  String get orderNoticeConverting => 'Konvertējam tavus dolārus';

  @override
  String get orderNoticeSettingUp => 'Iestatām tavu kontu';

  @override
  String get orderNoticeSending => 'Sūtām tavu rīkojumu';

  @override
  String get orderNoticeConfirming => 'Notiek apstiprināšana ar platformu';

  @override
  String get orderNoticePredictionPlaced => 'Prognoze veikta';

  @override
  String get orderNoticeOrderPlaced => 'Rīkojums veikts';

  @override
  String get orderNoticePredictionNotPlaced => 'Prognoze nav veikta';

  @override
  String get orderNoticeOrderNotPlaced => 'Rīkojums nav veikts';

  @override
  String get orderNoticeNotConfirmed => 'Vēl nav apstiprināts';

  @override
  String get orderNoticeOpenToSee => 'Atver Kute, lai redzētu, kas notika.';

  @override
  String get orderNoticeProgressChannel => 'Izpildē esoši rīkojumi';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Prognozes vai rīkojuma gaita, kamēr Kute ir fonā.';

  @override
  String get orderNoticeResultChannel => 'Rīkojumu rezultāti';

  @override
  String get orderNoticeResultChannelDescription =>
      'Vai prognoze vai rīkojums, kas veikts, kamēr Kute bija fonā, izdevās.';

  @override
  String get predictionsInstant => 'Tūlītējās';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 stunda · 4 stundas';

  @override
  String get categoryFiveMinuteMarkets => '5 minūšu tirgi';

  @override
  String predictRoundNow(String time) {
    return 'Tagad · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Cenu vēl nav';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · laimests $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset augšup vai lejup · $length';
  }

  @override
  String get standingPlacingPrediction => 'Iesniedzam tavu prognozi';

  @override
  String get standingPlacingOrder => 'Iesniedzam tavu rīkojumu';

  @override
  String get standingPlacingInvestment => 'Iesniedzam tavu investīciju';

  @override
  String get standingPredictionPlaced => 'Prognoze iesniegta';

  @override
  String get standingOrderPlaced => 'Rīkojums iesniegts';

  @override
  String get standingPredictionFailed =>
      'Tava prognoze netika iesniegta. Nauda ir Prognozēs, pieejama.';

  @override
  String get standingOrderFailed =>
      'Tavs rīkojums netika iesniegts. Nauda ir Investēšanā, pieejama.';

  @override
  String get standingPredictionCancelled =>
      'Atcelts. Nauda paliek Prognozēs, pieejama.';

  @override
  String get standingOrderCancelled =>
      'Atcelts. Nauda paliek Investēšanā, pieejama.';

  @override
  String standingPriceMoved(String price) {
    return 'Cena mainījās uz $price. Pieskaries, lai iesniegtu par jauno cenu.';
  }

  @override
  String get standingStagePlacing => 'Iesniedzam';

  @override
  String get standingStageApproval => 'Vajag tavu apstiprinājumu';

  @override
  String get activityDollarsYield => 'Dolāru ienesīgums';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkts $current no $total: pieskaries grafikam.';
  }

  @override
  String get chartHintFinishShape =>
      'Lai pabeigtu, vēlreiz pieskaries pēdējam punktam.';

  @override
  String get chartToolGroupChannels => 'Kanāli';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Pozīcijas un mērīšana';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Visi rīki: $group';
  }

  @override
  String get chartLineWidth => 'Līnijas biezums';

  @override
  String get chartFillOpacity => 'Aizpildījums';

  @override
  String get chartDrawingLabels => 'Etiķetes';

  @override
  String get chartTextSize => 'Teksta izmērs';

  @override
  String get chartFibLevels => 'Līmeņi';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Mērķis $price  $change';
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
      other: '$count sveces',
      one: '1 svece',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit netika iesniegts.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss netika iesniegts.';

  @override
  String get hlAdvTpSlNotPlaced => 'Take-profit un stop-loss netika iesniegti.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Iesniegti tikai $placed no $total rīkojumiem.';
  }

  @override
  String get hlAdvPartlyFilled => 'Rīkojums daļēji izpildīts';

  @override
  String get hlAdvStillOpen => 'Vēl atvērts';

  @override
  String get hlAdvRestStillOpen => 'Pārējā rīkojuma daļa vēl ir atvērta.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'TWAP rīkojumam jābūt vismaz $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Jūsu TWAP rīkojums darbojas $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Pakāpeniskais rīkojums pieņem no $min līdz $max rīkojumiem.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Sākuma un beigu cenai jāatšķiras.';

  @override
  String get hlAdvScaleBelowPrice => 'Abām cenām jābūt zem pašreizējās cenas.';

  @override
  String get hlAdvScaleAbovePrice => 'Abām cenām jābūt virs pašreizējās cenas.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Šis stop-loss ir aiz aplēstās likvidācijas cenas, tāpēc pozīcija var tikt likvidēta agrāk.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Rīkojums izpildīts, bet sekojošais stop netika iesniegts, jo tas netika apstiprināts.';

  @override
  String get getAppBannerTitle => 'Lejupielādē Kute lietotni';

  @override
  String get getAppBannerSubtitle => 'Pieejama iPhone un Android ierīcēm';

  @override
  String get chartPriceScale => 'Cenu skala';

  @override
  String get shareOpenInBrowserSafari =>
      'Šī lapa ir atvērta citā lietotnē. Lai izmantotu Face ID un saglabātu maku, atveriet to Safari.';

  @override
  String get shareOpenInBrowserChrome =>
      'Šī lapa ir atvērta citā lietotnē. Lai izmantotu piekļuves atslēgu un saglabātu maku, atveriet to Chrome.';

  @override
  String get shareOpenInAppBody => 'Jums ir Kute lietotne? Atveriet to tur.';

  @override
  String get shareOpenInApp => 'Atvērt lietotnē';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Aizverot ar Ledger, pozīcijas stop un take profit rīkojumi netiek atcelti: katrai atcelšanai vajadzīgs jūsu Ledger. Atceliet tos sadaļā Rīkojumi, lai tie neaizvērtu jaunu pozīciju.';

  @override
  String get maxChoiceDollars => 'Dolāri';

  @override
  String get maxChoiceWallet => 'Dolāri un Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Jūsu Bitcoin šim rīkojumam tiek apmainīts pret dolāriem.';

  @override
  String get passkeyFoundTitleOne => 'Mēs atradām tavu maciņu';

  @override
  String get passkeyFoundTitleMany => 'Mēs atradām tavus maciņus';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Tas ir saglabāts ar $method. Atjauno to vai izveido jaunu maciņu.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'Tie ir saglabāti ar $method. Atjauno vienu no tiem vai izveido jaunu maciņu.';
  }

  @override
  String get passkeyFoundRestore => 'Atjaunot';

  @override
  String get passkeyFoundCreateNew => 'Izveidot jaunu maciņu';

  @override
  String get passkeyFoundFindOlder => 'Meklēt vecākus maciņus';

  @override
  String get passkeyFoundFindNewer => 'Meklēt jaunākus maciņus';

  @override
  String get passkeyReadyTitle => 'Izveido savu maciņu';

  @override
  String passkeyReadyBody(String method) {
    return '$method ir gatavs. Vai izveidot maciņu ar to?';
  }

  @override
  String get orderWaiting => 'Gaida';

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
    return 'Pirkt $outcome · par $price vai mazāk';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Pārdot $outcome · par $price vai vairāk';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Tagad $now · izpildās par $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Izpildās par $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'pirkt par $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'pārdot par $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Tagad $now · $percent virs jūsu cenas';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Tagad $now · $percent zem jūsu cenas';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Tagad $now · jūsu cenā';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return 'Pagājuši $percent%';
  }

  @override
  String get orderScreenYourPrice => 'Jūsu cena';

  @override
  String get orderScreenNow => 'Tagad';

  @override
  String orderScreenAbove(String percent) {
    return '$percent virs';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent zem';
  }

  @override
  String get orderScreenFilledSoFar => 'Līdz šim izpildīts';

  @override
  String get orderScreenChangePrice => 'Mainīt cenu';

  @override
  String get orderScreenChangePriceSub => 'Velciet savas cenas līniju grafikā';

  @override
  String get orderScreenCancel => 'Atcelt rīkojumu';

  @override
  String get orderScreenEnded => 'Vairs negaida';

  @override
  String get webMovedTitle => 'Kute Money ir pārcēlies';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money tagad ir adresē $address. Piesakies tur, izmantojot: $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money tagad ir adresē $address. Pieraksti savus 12 vārdus un tad piesakies ar tiem tur.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Atvērt $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Tavu pieteikšanos pārlūkprogramma vai paroļu pārvaldnieks saglabā kā piekļuves atslēgu. Saglabā šo piekļuves atslēgu, un vienmēr varēsi atkal piekļūt.';

  @override
  String get restoreUsePasskeyWeb => 'Izmantot piekļuves atslēgu';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute neizdevās atjaunot šo maciņu ar tavu piekļuves atslēgu. Mēģini vēlreiz.';
}
