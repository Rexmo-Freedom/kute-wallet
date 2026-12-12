// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String slipFundingInInvestingNormalTicket(String amount) {
    return 'Dine $amount er i Investering. Formularen er tilbage til en almindelig 1x-ordre.';
  }

  @override
  String slipFundingInDollarsNormalTicket(String amount) {
    return 'Dine $amount er i Dollars. Formularen er tilbage til en almindelig 1x-ordre.';
  }

  @override
  String get slipAdvancedOrderOnItsWay =>
      'Din ordre fra Avanceret er stadig på vej. En ny ordre kan lægges, når den er færdig.';

  @override
  String get hlNoOrderMoneyInInvesting =>
      'Der blev ikke lagt nogen ordre. Pengene er i din investeringssaldo.';

  @override
  String get hlExpoMoveNotReduceOnly =>
      'Denne ordre er ikke kun-reducerende, så den kan ikke flyttes, mens din position her bruger gearing eller en fælles saldo. Annullér den, og læg en kun-reducerende ordre.';

  @override
  String get slipLiqDependsOnShared =>
      'Afhænger af de andre positioner, der deler denne saldo';

  @override
  String get slipLiqNoteTiers =>
      'Store positioner likvideres tidligere (platformens marginniveauer).';

  @override
  String get hlExpoReductionNoBracket =>
      'En ordre, der reducerer denne position, sendes som kun-reducerende, så den kan ikke have take profit eller stop loss. Fjern dem for at lægge den.';

  @override
  String get hlLeverageNotAvailable => 'Gearing er ikke tilgængelig lige nu.';

  @override
  String get hlExpoAboveOffer =>
      'Denne position bruger mere gearing, end der tilbydes her, så du kan kun reducere eller lukke den.';

  @override
  String get hlExpoCloseFirst =>
      'Denne position bruger gearing eller en fælles saldo. Luk den, før du åbner den modsatte side.';

  @override
  String get hlLeverageSettingGone =>
      'Positionen eller ordrerne, som denne ordre blev beregnet til, findes ikke længere. Gennemgå ordren igen.';

  @override
  String hlSimpleTicketPosition(String setting) {
    return 'Din position på dette marked bruger $setting. Du øger den under Avanceret.';
  }

  @override
  String hlSimpleTicketOrders(String setting) {
    return 'Dine åbne ordrer på dette marked bruger $setting. Nye ordrer her lægges under Avanceret.';
  }

  @override
  String get slipLiqNotEstimated => 'Ikke estimeret';

  @override
  String get hlExpoCrossPosition =>
      'Denne position bruger en fælles saldo, så her kan du kun reducere eller lukke den.';

  @override
  String hlLeverageAboveMarketMax(int max) {
    return 'Dette marked tillader gearing op til $max×.';
  }

  @override
  String get hlCrossMarginUnavailable =>
      'Fælles saldo er ikke tilgængelig for denne ordre.';

  @override
  String hlLeverageSetByPosition(String setting) {
    return 'Din position på dette marked bruger $setting. En ordre her skal bruge det samme.';
  }

  @override
  String hlLeverageSetByOrders(String setting) {
    return 'Dine åbne ordrer på dette marked bruger $setting. En ordre her skal bruge det samme.';
  }

  @override
  String get hlLeverageSettingUnreadable =>
      'Vi kunne ikke tjekke gearingen på dette marked. Prøv igen om lidt.';

  @override
  String get hlLeverageSettingChecking => 'Tjekker gearingen på dette marked.';

  @override
  String hlLeverageLossLine(String leverage, String pct) {
    return 'Ved $leverage× mister du hele beløbet ved en bevægelse på omkring $pct % imod dig.';
  }

  @override
  String get hlLeverageSharedLine =>
      'Med en fælles saldo kan et tab på denne position tage resten af dine penge i Investering, ikke kun dette beløb.';

  @override
  String get hlLeverageLockedPosition =>
      'Fastsat af din åbne position på dette marked.';

  @override
  String get hlLeverageLockedOrders =>
      'Fastsat af dine åbne ordrer på dette marked.';

  @override
  String get hlExpoLeveragedPosition =>
      'Denne position bruger gearing, så her kan du kun reducere eller lukke den.';

  @override
  String get webBiometricOfferBody =>
      'Åbn Kute næste gang uden at taste din pinkode. Din pinkode virker stadig.';

  @override
  String get webBiometricOfferFailed =>
      'Det kunne ikke slås til i denne browser. Din pinkode åbner stadig Kute.';

  @override
  String webBiometricOfferWalletTitle(String method) {
    return 'Åbn Kute med $method';
  }

  @override
  String webBiometricOfferWalletBody(String method) {
    return 'Brug samme $method som til din wallet i stedet for din pinkode. Der oprettes ingen ny adgangsnøgle.';
  }

  @override
  String get webBiometricBrowserPasskeyTitle =>
      'Gem en adgangsnøgle til denne browser?';

  @override
  String get webBiometricBrowserPasskeyBody =>
      'Når du slår dette til, gemmes en adgangsnøgle til denne browser i din adgangskodeadministrator. Den åbner kun Kute her, og din pinkode virker stadig.';

  @override
  String get hlExpoNothingToReduce =>
      'Der er ingen position her, som denne ordre kan reducere.';

  @override
  String get hlRejectNoAccount =>
      'Der er endnu ingen penge at handle for. Tilføj penge, før du afgiver denne ordre.';

  @override
  String get hlExpoPositionUnknown =>
      'Vi kunne ikke tjekke din position på dette marked. Prøv igen om lidt.';

  @override
  String get hlProtectStopBelowPrice =>
      'Sæt stop loss under den aktuelle pris, ellers lukker den positionen med det samme.';

  @override
  String get hlProtectStopAbovePrice =>
      'Sæt stop loss over den aktuelle pris, ellers lukker den positionen med det samme.';

  @override
  String get hlProtectTakeAbovePrice =>
      'Sæt take profit over den aktuelle pris, ellers lukker den positionen med det samme.';

  @override
  String get hlProtectTakeBelowPrice =>
      'Sæt take profit under den aktuelle pris, ellers lukker den positionen med det samme.';

  @override
  String get hlProtectLimitAtOrBelowTrigger =>
      'Sæt limitprisen på eller under udløserprisen.';

  @override
  String get hlProtectLimitAtOrAboveTrigger =>
      'Sæt limitprisen på eller over udløserprisen.';

  @override
  String get hlProtectStopPastLiquidation =>
      'Dette stop ligger forbi likvidationsprisen: positionen ville blive likvideret, før det udløses.';

  @override
  String get hlProtectLimitFillsNow =>
      'Denne pris ligger forbi markedsprisen: den udføres nu, med det højere taker-gebyr.';

  @override
  String hlProtectCloseCancelsOrders(int count) {
    return 'Lukker du det hele, annulleres også dens stop- og take profit-ordrer ($count).';
  }

  @override
  String get hlProtectOrdersCancelledRow => 'Beskyttende ordrer annulleret';

  @override
  String get hlProtectOrdersNotCancelledRow => 'Beskyttende ordrer stadig åbne';

  @override
  String get hlProtectCancelAfterCloseFailed =>
      'Dens stop- og take profit-ordrer kunne ikke annulleres. Annuller dem under Ordrer, så de ikke lukker en ny position.';

  @override
  String get hlProtectReplaceCancelFailed =>
      'Dit nye stop loss er lagt, men det gamle kunne ikke annulleres. Annuller det under Ordrer.';

  @override
  String hlProtectExistingStop(String price) {
    return 'Denne position har allerede et stop loss på $price. Erstatter du det, annulleres det gamle først, når det nye er lagt.';
  }

  @override
  String hlProtectExistingStops(int count) {
    return 'Denne position har allerede $count stop loss. Erstatter du dem, annulleres de gamle først, når det nye er lagt.';
  }

  @override
  String get hlProtectReplaceStop => 'Erstat det';

  @override
  String get hlProtectAddStop => 'Tilføj et til';

  @override
  String get hlProtectCancelAllTitle => 'Annuller alle ordrer?';

  @override
  String hlProtectCancelAllCount(int count) {
    return 'Det annullerer alle åbne ordrer ($count).';
  }

  @override
  String hlProtectCancelAllWithStops(int count, int stops) {
    return 'Det annullerer alle åbne ordrer ($count), heraf $stops, der beskytter en position.';
  }

  @override
  String get hlProtectCancelAllPredictionsToo =>
      'Dine Predictions-ordrer annulleres også.';

  @override
  String hlProtectSizeLeft(String left, String total) {
    return '$left af $total tilbage';
  }

  @override
  String hlProtectPercentFilled(String percent) {
    return '$percent % udført';
  }

  @override
  String get hlProtectTrailPending =>
      'Dit seneste trailing stop i dette marked er ikke bekræftet endnu. Tjek dine åbne ordrer. Der blev ikke sendt en ordre mere.';

  @override
  String hlProtectStopAt(String price) {
    return 'Stop på $price';
  }

  @override
  String get hlProtectCancelOrderTitle => 'Annuller denne ordre?';

  @override
  String get totalBalance => 'Samlet saldo';

  @override
  String get or => 'eller';

  @override
  String get recoverAccount => 'Gendan konto';

  @override
  String get recoverPickWalletOne => 'Gendan denne tegnebog?';

  @override
  String get recoverPickWalletMany => 'Vælg en tegnebog at gendanne';

  @override
  String get setPin => 'Vælg PIN-kode';

  @override
  String get unlock => 'Lås op';

  @override
  String get exchange => 'Veksl';

  @override
  String get pay => 'Betal';

  @override
  String get home => 'Hjem';

  @override
  String get analytics => 'Analyse';

  @override
  String get currency => 'Valuta';

  @override
  String get language => 'Sprog';

  @override
  String get bitcoinUnit => 'Bitcoin-enhed';

  @override
  String get deleteWallet => 'Slet tegnebog';

  @override
  String get receiving => 'Modtager';

  @override
  String get sending => 'Sender';

  @override
  String get portuguese => 'Portugisisk';

  @override
  String get english => 'Engelsk';

  @override
  String get assets => 'Aktiver';

  @override
  String get comingSoon => 'Kommer snart';

  @override
  String get swap => 'Byt';

  @override
  String get receive => 'Modtag';

  @override
  String get fastest => 'Hurtigst';

  @override
  String get paste => 'Indsæt';

  @override
  String get flash => 'Lys';

  @override
  String get sent => 'Sendt';

  @override
  String get received => 'Modtaget';

  @override
  String get fee => 'Gebyr';

  @override
  String get allTransactions => 'Alle transaktioner';

  @override
  String get confirm => 'Bekræft';

  @override
  String get cancel => 'Annuller';

  @override
  String get yes => 'Ja';

  @override
  String get outgoing => 'Udgående';

  @override
  String get incoming => 'Indgående';

  @override
  String get multiple => 'Flere';

  @override
  String get amount => 'Beløb';

  @override
  String get type => 'Type';

  @override
  String get invoice => 'Faktura';

  @override
  String get pleaseAuthenticateToOpenTheApp =>
      'Bekræft din identitet for at åbne appen';

  @override
  String get invalidAddress => 'Ugyldig adresse';

  @override
  String get transactionSent => 'Transaktion sendt';

  @override
  String get transactionReceived => 'Transaktion modtaget';

  @override
  String get unconfirmed => 'Ubekræftet';

  @override
  String get confirmed => 'Bekræftet';

  @override
  String get unknown => 'Ukendt';

  @override
  String get burn => 'Brænd';

  @override
  String get settings => 'Indstillinger';

  @override
  String get swaps => 'Byt';

  @override
  String get orderId => 'Ordre-ID';

  @override
  String get receivedAt => 'Modtaget';

  @override
  String get sendTransaction => 'Send transaktion';

  @override
  String get status => 'Status';

  @override
  String get confirmations => 'Bekræftelser';

  @override
  String get needed => 'Krævet';

  @override
  String get processing => 'Behandles';

  @override
  String get done => 'Færdig';

  @override
  String get error => 'Fejl';

  @override
  String get details => 'Detaljer';

  @override
  String get days => 'Dage';

  @override
  String get weeks => 'Uger';

  @override
  String get amountIsTooSmall => 'Beløbet er for lille';

  @override
  String get deleted => 'Slettet';

  @override
  String get delete => 'Slet';

  @override
  String get claimed => 'Indløst';

  @override
  String get claim => 'Indløs';

  @override
  String get currentBalance => 'Nuværende saldo';

  @override
  String get addressCopiedToClipboard => 'Adresse kopieret til udklipsholder';

  @override
  String get refund => 'Refunder';

  @override
  String get custom => 'Brugerdefineret';

  @override
  String get spending => 'Forbrug';

  @override
  String get income => 'Indtægt';

  @override
  String get words => 'ord';

  @override
  String get word => 'Ord';

  @override
  String get backupWallet => 'Tag backup af tegnebog';

  @override
  String get verify => 'Bekræft';

  @override
  String get incorrectSelectionsPleaseTryAgain => 'Forkerte valg. Prøv igen.';

  @override
  String get balance => 'Saldo';

  @override
  String get today => ' i dag';

  @override
  String get skip => 'Spring over';

  @override
  String get send => 'Send';

  @override
  String get change => 'byttepenge';

  @override
  String get services => 'Tjenester';

  @override
  String get wallets => 'Tegnebøger';

  @override
  String get security => 'Sikkerhed';

  @override
  String get logout => 'Log ud';

  @override
  String get networkFee => 'Netværksgebyr';

  @override
  String get failed => 'Mislykkedes';

  @override
  String get retry => 'Prøv igen';

  @override
  String get createWallet => 'Opret tegnebog';

  @override
  String get dashboards => 'Oversigter';

  @override
  String get charts => 'Grafer';

  @override
  String get history => 'historik';

  @override
  String get transactionDetails => 'Transaktionsdetaljer';

  @override
  String get date => 'Dato';

  @override
  String get pending => 'Afventer';

  @override
  String get origin => 'Oprindelse';

  @override
  String get name => 'Navn';

  @override
  String get completed => 'Gennemført';

  @override
  String get instant => 'Med det samme';

  @override
  String get openSupportChat => 'Åbn supportchat';

  @override
  String get paymentId => 'Betalings-ID';

  @override
  String get welcome => 'Velkommen,';

  @override
  String get dailyLimit => 'Daglig grænse';

  @override
  String get recover => 'Gendan';

  @override
  String get affiliate => 'Affiliate';

  @override
  String get share => 'Del';

  @override
  String get copy => 'Kopier';

  @override
  String get silver => 'Sølv';

  @override
  String get gold => 'Guld';

  @override
  String get registered => 'Registreret:';

  @override
  String get submit => 'Indsend';

  @override
  String get affiliateCode => 'Affiliate-kode';

  @override
  String get close => 'Luk';

  @override
  String get insufficientFunds => 'Utilstrækkelige midler';

  @override
  String get waiting => 'Venter';

  @override
  String get amounts => 'Beløb';

  @override
  String get fees => 'Gebyrer';

  @override
  String get awaitingPayment => 'Afventer betaling';

  @override
  String get about => 'Om ';

  @override
  String get paymentReceived => 'Betaling modtaget';

  @override
  String get totalFees => 'Samlede gebyrer';

  @override
  String get confirmPin => 'Bekræft PIN-kode';

  @override
  String get pinsDoNotMatch => 'PIN-koderne matcher ikke';

  @override
  String get attemptsRemaining => 'forsøg tilbage';

  @override
  String get support => 'Support';

  @override
  String get price => 'Pris: ';

  @override
  String get register => 'Registrer';

  @override
  String get bitcoin => 'Bitcoin';

  @override
  String get username => 'Brugernavn';

  @override
  String get payments => 'betalinger';

  @override
  String get migrate => 'Flyt';

  @override
  String get invalidInput => 'Ugyldigt input';

  @override
  String get warning => 'Advarsel';

  @override
  String get information => 'Information';

  @override
  String get fromAsset => 'Fra aktiv';

  @override
  String get toAsset => 'Til aktiv';

  @override
  String get providerFee => 'Udbydergebyr';

  @override
  String get networkFee2 => 'Netværksgebyr';

  @override
  String get minAmount => 'Min. beløb';

  @override
  String get price2 => 'Pris';

  @override
  String get feeRate => 'Gebyrsats';

  @override
  String get loading => 'Indlæser...';

  @override
  String get buy => 'Køb';

  @override
  String get sell => 'Sælg';

  @override
  String get deposit => 'Indbetal';

  @override
  String get serviceFee => 'Servicegebyr';

  @override
  String get store => 'Butik';

  @override
  String get paymentStatus => 'Betalingsstatus';

  @override
  String get paid => 'Betalt';

  @override
  String get asset => 'Aktiv';

  @override
  String get recipient => 'Modtager';

  @override
  String get confirmation => 'Bekræftelse';

  @override
  String get transactionId => 'Transaktions-ID';

  @override
  String get copied => 'Kopieret';

  @override
  String get blocks => 'blokke';

  @override
  String get purchase => 'Køb';

  @override
  String get purchaseBitcoin => 'Køb Bitcoin';

  @override
  String get next => 'Næste';

  @override
  String get accounts => 'Konti';

  @override
  String get searchAction => 'Søg';

  @override
  String get all => 'ALLE';

  @override
  String get confirmTransaction => 'Bekræft transaktion';

  @override
  String get syncing => 'Synkroniserer';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get transactions => 'Transaktioner';

  @override
  String get optional => '(Valgfrit)';

  @override
  String get recipientAddress => 'Modtageradresse';

  @override
  String get variation => 'Ændring';

  @override
  String get chatWithSupport => 'Chat med support';

  @override
  String get id => 'ID';

  @override
  String get from => 'Fra';

  @override
  String get to => 'Til';

  @override
  String get paymentMethod => 'Betalingsmetode';

  @override
  String get provider => 'Udbyder';

  @override
  String get sync => 'Synkroniser';

  @override
  String get min => 'Min';

  @override
  String get max => 'Maks';

  @override
  String get amountUseMaximum => 'Brug maksimum';

  @override
  String get serviceFee2 => 'Servicegebyr';

  @override
  String get backupCompleted => 'Backup gennemført';

  @override
  String get waitingForDeposit => 'Venter på indbetaling';

  @override
  String get refundInProgress => 'Refundering i gang';

  @override
  String get shift => 'Shift';

  @override
  String get expiresAt => 'Udløber';

  @override
  String get coin => 'Mønt';

  @override
  String get network => 'Netværk';

  @override
  String get address => 'Adresse';

  @override
  String get memo => 'Memo';

  @override
  String get networkFeeUsd => 'Netværksgebyr USD';

  @override
  String get save => 'Gem';

  @override
  String get copiedToClipboard => 'Kopieret til udklipsholder';

  @override
  String get expired => 'Udløbet';

  @override
  String get receiveAddress => 'Modtageadresse';

  @override
  String get mandatory => '(Påkrævet)';

  @override
  String get refreshing => 'Opdaterer';

  @override
  String get release => 'Frigiv';

  @override
  String get insufficientBalance => 'Utilstrækkelig saldo';

  @override
  String get welcomeBack => 'Velkommen tilbage';

  @override
  String get forgotPin2 => 'Glemt PIN-kode?';

  @override
  String get biometricUnlock => 'Biometrisk oplåsning';

  @override
  String get createAPin => 'Opret en PIN-kode';

  @override
  String get confirmYourPin => 'Bekræft din PIN-kode';

  @override
  String get depositAddress => 'Indbetalingsadresse';

  @override
  String get rate => 'Kurs';

  @override
  String get marketData => 'Markedsdata';

  @override
  String get swapInitiated => 'Bytte startet';

  @override
  String get reverse => 'Byt om';

  @override
  String get refunded => 'Refunderet';

  @override
  String get comment => 'Kommentar';

  @override
  String get pleaseEnterAValidAmount => 'Indtast et gyldigt beløb';

  @override
  String get usernameUpdatedSuccessfully => 'Brugernavn opdateret!';

  @override
  String get editUsername => 'Rediger brugernavn';

  @override
  String get editLightningAddress => 'Rediger Lightning-adresse';

  @override
  String get pleaseEnterAUsername => 'Indtast et brugernavn.';

  @override
  String get saveChanges => 'Gem ændringer';

  @override
  String get usernameAlreadyExists => 'Brugernavnet findes allerede';

  @override
  String get anErrorOccurredPleaseTryAgain => 'Der opstod en fejl. Prøv igen.';

  @override
  String get paymentPending => 'Betaling afventer';

  @override
  String get expires => 'Udløber';

  @override
  String get description => 'Beskrivelse';

  @override
  String get onChainTxid => 'On-chain TXID';

  @override
  String get paymentHash => 'Betalings-hash';

  @override
  String get sendTx => 'Send TX';

  @override
  String get verifyBackup => 'Bekræft backup';

  @override
  String get slow => 'Langsom';

  @override
  String get fast => 'Hurtig';

  @override
  String get edit => 'Rediger';

  @override
  String get transactionIdCopied => 'Transaktions-ID kopieret';

  @override
  String get quoting => 'Henter pris';

  @override
  String get valuation => 'Værdi';

  @override
  String get allocation => 'Fordeling';

  @override
  String get checking => 'Tjekker...';

  @override
  String get comingSoon2 => 'Kommer snart';

  @override
  String get sendTo => 'Send til';

  @override
  String get quoteExpired => 'Prisen er udløbet';

  @override
  String get account => 'Konto';

  @override
  String get actionRequired => 'Handling påkrævet';

  @override
  String get activeWallet => 'Aktiv tegnebog';

  @override
  String get activity => 'Aktivitet';

  @override
  String get addressCopied => 'Adresse kopieret';

  @override
  String get addressMismatchTheAddressOnYourJadeDoesNotMatch =>
      'Adresserne matcher ikke! Adressen på din Jade er ikke den samme.';

  @override
  String get addressMismatchTheAddressOnYourLedgerDoesNotMatch =>
      'Adresserne matcher ikke! Adressen på din Ledger er ikke den samme.';

  @override
  String get addressVerifiedOnJade => 'Adresse bekræftet på Jade';

  @override
  String get addressVerifiedOnLedger => 'Adresse bekræftet på Ledger';

  @override
  String get afterYourDeviceSignsTheTransactionScanTheSignedQrCodeItDisplays =>
      'Når din enhed har signeret transaktionen, så scan den signerede QR-kode, den viser.';

  @override
  String get appPin => 'App-PIN-kode';

  @override
  String get appearance => 'Udseende';

  @override
  String get available => 'Tilgængelig';

  @override
  String get avg => 'Gns.';

  @override
  String get btc => 'BTC';

  @override
  String get back => 'Tilbage';

  @override
  String get bitcoinAddress => 'Bitcoin-adresse';

  @override
  String get bitcoinNetwork => 'Bitcoin-netværk';

  @override
  String get bitcoinLightningSpark => 'Bitcoin, Lightning og Spark';

  @override
  String get blockHeight => 'Blokhøjde';

  @override
  String get buys => 'Køb';

  @override
  String get changeUnlockCode => 'Skift oplåsningskode';

  @override
  String get chooseWhichWalletsToIncludeInTheReport =>
      'Vælg hvilke tegnebøger der skal med i rapporten.';

  @override
  String get claimDeposit => 'Indløs indbetaling';

  @override
  String get clear => 'Ryd';

  @override
  String get confirmClaim => 'Bekræft indløsning';

  @override
  String get connectSign => 'Forbind og signer';

  @override
  String get continueLabel => 'Fortsæt';

  @override
  String get createdAt => 'Oprettet';

  @override
  String get creatingWallet => 'Opretter tegnebog...';

  @override
  String get currentWallet => 'Nuværende tegnebog';

  @override
  String get darkMode => 'Mørk tilstand';

  @override
  String get deselectAll => 'Fravælg alle';

  @override
  String get destinationNetwork => 'Destinationsnetværk';

  @override
  String get displayCurrency => 'Visningsvaluta';

  @override
  String get electrumNode => 'Bitcoin-server';

  @override
  String get encrypted => 'Krypteret';

  @override
  String get ensureTheNodeIsActiveIncorrectNodesMayShowIncorrectBalances =>
      'Sørg for, at noden er aktiv. Forkerte noder kan vise forkerte saldi.';

  @override
  String get enterAmount => 'Indtast et beløb.';

  @override
  String enterAAssetCodeAddress(String assetCode) {
    return 'Indtast en $assetCode-adresse';
  }

  @override
  String get enterYourPinOnTheJadeDevice =>
      'Indtast din PIN-kode på Jade-enheden...';

  @override
  String get errorLoadingUtxos => 'Kunne ikke indlæse mønter';

  @override
  String get errorLoadingData => 'Fejl ved indlæsning af data';

  @override
  String get errorLoadingPriceData => 'Fejl ved indlæsning af prisdata';

  @override
  String get export => 'Eksporter';

  @override
  String get exportPeriod => 'Periode';

  @override
  String get exportPeriodAllTime => 'Hele perioden';

  @override
  String get exportPeriodThisYear => 'I år';

  @override
  String get exportPeriodLastYear => 'Sidste år';

  @override
  String get exportPeriodLast90Days => 'Sidste 90 dage';

  @override
  String get exportOrientationOnly =>
      'Denne rapport er kun til personlig orientering. Den er ikke et skattedokument og kan være ufuldstændig eller unøjagtig.';

  @override
  String get exportActivitySubtitle =>
      'PDF-rapport eller CSV-regneark med aktiviteten i din tegnebog, Investering og Forudsigelser';

  @override
  String get exportTransactionsSheetTitle => 'Eksporter transaktioner';

  @override
  String get exported => 'Eksporteret';

  @override
  String get failedToGetAddress => 'Kunne ikke hente adresse';

  @override
  String get failedToLoadUtxos => 'Kunne ikke indlæse mønter';

  @override
  String get fasterIsMoreExpensiveSlowerIsCheaperButTakesLonger =>
      'Hurtigere er dyrere. Langsommere er billigere, men tager længere tid.';

  @override
  String get feeRate2 => 'Gebyrsats';

  @override
  String get hlMarketInvestCta => 'Investér';

  @override
  String get financials => 'Økonomi';

  @override
  String get createAccount => 'Opret konto';

  @override
  String get startTaglineLead => 'Forandring starter med ';

  @override
  String get startTaglineAccent => 'dig.';

  @override
  String get goBack => 'Gå tilbage';

  @override
  String get gotIt => 'Forstået';

  @override
  String get howItWorks2 => 'Sådan virker det';

  @override
  String get importSignedFile => 'Importer signeret fil';

  @override
  String get importTheSignedFileBackFromYourSdCard =>
      'Importer den signerede fil fra dit SD-kort.';

  @override
  String get incorrectPin => 'Forkert PIN-kode';

  @override
  String get inputsOutputs => 'Inputs / outputs';

  @override
  String get insufficientBalanceForFees => 'Utilstrækkelig saldo til gebyrer';

  @override
  String get invalidAddressOrAmount => 'Ugyldig adresse eller beløb';

  @override
  String get liquidity => 'LIKVIDITET';

  @override
  String get lastUpdated => 'Sidst opdateret';

  @override
  String get lastAttemptWalletWillBeErased =>
      'Sidste forsøg. Tegnebogen bliver slettet.';

  @override
  String get lightMode => 'Lys tilstand';

  @override
  String get lightningBitcoin => 'Lightning Bitcoin';

  @override
  String get loadTheFileOnYourSigningDeviceAndApproveTheTransaction =>
      'Indlæs filen på din signeringsenhed, og godkend transaktionen.';

  @override
  String get mustBe6Digits => 'Skal være 6 cifre';

  @override
  String get netFlow => 'Nettoflow';

  @override
  String get networkSpeed => 'Netværkshastighed';

  @override
  String get feeEstimateUnavailable =>
      'Gebyrestimat ikke tilgængeligt. Prøv igen, eller vælg et brugerdefineret gebyr.';

  @override
  String get feeRatesStale =>
      'Aktuelle gebyrsatser er ikke tilgængelige lige nu. Disse er nylige estimater.';

  @override
  String feeSpeedTimeRate(String time, String rate) {
    return '$time  ·  $rate sat/vB';
  }

  @override
  String get advanced => 'Avanceret';

  @override
  String customFeeActive(String rate) {
    return 'Brugerdefineret gebyr: $rate sat/vB';
  }

  @override
  String coinSelectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mønter valgt',
      one: '1 mønt valgt',
    );
    return '$_temp0';
  }

  @override
  String get coinSelectionToSend => 'Til afsendelse';

  @override
  String get coinSelectionEstimatedFee => 'Estimeret gebyr';

  @override
  String get coinSelectionEnough =>
      'Nok til at dække betalingen og netværksgebyret.';

  @override
  String get coinSelectionNotEnough => 'Ikke nok endnu. Vælg flere mønter.';

  @override
  String get coinSelectionAutomaticHint =>
      'Automatisk valg vælger mønterne for dig.';

  @override
  String get coinSelectionDrainHint => 'Hver valgt mønt bliver sendt fuldt ud.';

  @override
  String get noUtxosAvailable => 'Ingen mønter tilgængelige';

  @override
  String get noActiveWalletFound => 'Ingen aktiv tegnebog fundet.';

  @override
  String get noPriceDataForThisRange => 'Ingen prisdata for denne periode';

  @override
  String get noResults => 'Ingen resultater';

  @override
  String get noTransactionSelected => 'Ingen transaktion valgt';

  @override
  String get noTransactionsToExport => 'Ingen transaktioner at eksportere';

  @override
  String get noWalletSelected => 'Ingen tegnebog valgt';

  @override
  String get nodeId => 'Node-ID';

  @override
  String get notAvailable => 'Ikke tilgængelig';

  @override
  String get onlyLowercaseLettersNumbersAndAreAllowed2 =>
      'Kun små bogstaver, tal og \"._-\" er tilladt.';

  @override
  String get out => 'Ud';

  @override
  String get overview => 'Overblik';

  @override
  String get pasteSignedTransactionHere => 'Indsæt signeret transaktion her...';

  @override
  String get pasteTheSignedTransactionBelowAndSubmit =>
      'Indsæt den signerede transaktion nedenfor, og indsend.';

  @override
  String get pleaseEnterAWalletName => 'Indtast et navn til tegnebogen';

  @override
  String get pleaseEnterAnAddress => 'Indtast en adresse.';

  @override
  String get pleaseSetUpYourPinFirst => 'Opret først din PIN-kode';

  @override
  String get popular => 'Populære';

  @override
  String get preferences => 'Præferencer';

  @override
  String get preimage => 'Preimage';

  @override
  String get private => 'Privat';

  @override
  String get receiveBitcoin => 'Modtag Bitcoin';

  @override
  String get refunding => 'Refunderer';

  @override
  String get refundingDeposit => 'Refunderer indbetaling';

  @override
  String get rename => 'Omdøb';

  @override
  String get renameWallet => 'Omdøb tegnebog';

  @override
  String get requirements => 'Krav:';

  @override
  String get scan => 'Scan';

  @override
  String get scanSignedQr => 'Scan signeret QR';

  @override
  String get seeAll => 'Se alle';

  @override
  String get selectAll => 'Vælg alle';

  @override
  String get selectADateRange => 'Vælg en periode.';

  @override
  String get selectTheCorrectWordForEachPosition2 =>
      'Vælg det rigtige ord for hver position';

  @override
  String get sells => 'Salg';

  @override
  String get signedTransactionDoesNotMatchOriginalBroadcastAborted =>
      'Den signerede transaktion matcher ikke originalen. Afsendelsen er afbrudt af sikkerhedshensyn.';

  @override
  String get showThisQrCodeToYourSigningDeviceAndLetItScanAllFrames =>
      'Vis denne QR-kode til din signeringsenhed, og lad den scanne alle billeder.';

  @override
  String get signTheTransactionWithYourExternalToolOrDevice =>
      'Signer transaktionen med dit eksterne værktøj eller din enhed.';

  @override
  String get sparkTransfer => 'Spark-overførsel';

  @override
  String get split => 'Del op';

  @override
  String get tapBelowToConnectYouLlBePromptedToOpenTheBitcoinAppIfNeeded =>
      'Tryk nedenfor for at forbinde. Du bliver bedt om at åbne Bitcoin-appen, hvis det er nødvendigt.';

  @override
  String get technicalDetails => 'Tekniske detaljer';

  @override
  String get timestamp => 'Tidsstempel';

  @override
  String get total => 'I alt';

  @override
  String get totalFee => 'Samlet gebyr';

  @override
  String hlYieldAvailableLine(String amount) {
    return '$amount tilgængelig';
  }

  @override
  String get trackAddress => 'Følg adresse';

  @override
  String get trading => 'Investering';

  @override
  String get turnOnYourJadeAndEnableBluetooth =>
      'Tænd din Jade, og slå Bluetooth til.';

  @override
  String get txId => 'Tx-ID';

  @override
  String get unclaimedDeposit => 'Ikke-indløst indbetaling';

  @override
  String get verifyYourBackup => 'Bekræft din backup';

  @override
  String get verifyOnJade => 'Bekræft på Jade';

  @override
  String get verifyOnLedger => 'Bekræft på Ledger';

  @override
  String get verifying => 'Bekræfter...';

  @override
  String get viewInMempool => 'Vis i Mempool';

  @override
  String get viewOnSparkScan => 'Vis på Spark Scan';

  @override
  String get volume => 'Volumen';

  @override
  String get vout => 'Vout';

  @override
  String get walletCreated => 'Tegnebog oprettet';

  @override
  String get walletName => 'Tegnebogens navn';

  @override
  String get watchOnly => 'Kun visning';

  @override
  String get withdraw => 'Hæv';

  @override
  String get youReceive => 'Du modtager';

  @override
  String get youSend => 'Du sender';

  @override
  String get k10Min => '~10 min';

  @override
  String get k30Min => '~30 min';

  @override
  String get k60Min => '~60 min';

  @override
  String get predictions => 'Forudsigelser';

  @override
  String get enterPinToContinue => 'Indtast PIN-kode for at fortsætte';

  @override
  String get verifyYourIdentity => 'Bekræft din identitet';

  @override
  String get restoreSecretsTitle => 'Gendan dine tegnebøger på denne telefon';

  @override
  String get restoreSecretsBody =>
      'Din tegnebogsnøgle bliver af sikkerhedshensyn på din gamle telefon, så den flyttede ikke med dine data. Gendan hver tegnebog for at fortsætte her.';

  @override
  String get restoreNeedsRecovery => 'Skal gendannes';

  @override
  String get restoreWalletRestored => 'Gendannet';

  @override
  String get restoreEnterPhrase => 'Indtast gendannelsesfrase';

  @override
  String restorePhraseMatch(String walletName) {
    return 'Disse ord matcher $walletName.';
  }

  @override
  String get restorePhraseMismatch =>
      'Disse ord hører til en anden tegnebog. Tjek dem, og prøv igen.';

  @override
  String restorePhraseUnverified(String walletName, String amount) {
    return '$walletName har ingen gemt kontrol. Disse ord rummer $amount på Bitcoin-netværket. Vil du bruge dem til denne tegnebog?';
  }

  @override
  String get restoreBalanceUnknown => 'et ukendt beløb';

  @override
  String get restoreAddAsNewWallet => 'Tilføj som ny tegnebog';

  @override
  String get restoreUseLegacyCopy => 'Brug gemt gendannelseskopi';

  @override
  String restoreUsePasskey(String account) {
    return 'Brug din $account';
  }

  @override
  String restorePasskeyFailed(String account) {
    return 'Kute kunne ikke gendanne denne tegnebog med din $account. Prøv igen.';
  }

  @override
  String get restoreUsePhraseInstead => 'Brug dine 12 ord i stedet';

  @override
  String get restoreStartFresh => 'Start forfra';

  @override
  String restoreStartFreshConfirm(String word) {
    return 'Skriv $word for at fjerne alle tegnebøger fra denne telefon.';
  }

  @override
  String get restoreStartFreshWord => 'SLET';

  @override
  String get restoreWalletsAction => 'Gendan tegnebøger';

  @override
  String get seedUnavailableBanner =>
      'Denne tegnebog skal gendannes på denne telefon.';

  @override
  String get seedUnavailableAction => 'Gendan';

  @override
  String get storageUnavailableTitle =>
      'Kute kan ikke få adgang til telefonens sikre lager lige nu.';

  @override
  String get storageUnavailableBody =>
      'Dine tegnebøger er sikre. Prøv igen om lidt.';

  @override
  String get storageUnavailableRetry => 'Prøv igen';

  @override
  String get pinSheetLocked =>
      'For mange forkerte PIN-koder. Kute er låst indtil videre.';

  @override
  String get changePinBlocked =>
      'Kute kan ikke skifte din PIN-kode, mens en tegnebog ikke kan læses. Prøv igen senere.';

  @override
  String get backupDoneDeviceBound =>
      'Dine 12 ord er måden, du gendanner denne tegnebog på en ny telefon. Telefonbackups og overførsler tager ikke din tegnebogsnøgle med.';

  @override
  String get walletsShowQr => 'Vis QR-kode';

  @override
  String get seedHiddenWhileRecording =>
      'Din gendannelsesfrase er skjult, mens din skærm optages.';

  @override
  String get seedScreenshotWarning =>
      'Du tog et skærmbillede af din gendannelsesfrase. Slet det fra dine billeder for at holde din tegnebog sikker.';

  @override
  String lockedForTime(String time) {
    return 'Låst i $time';
  }

  @override
  String get customFee => 'Brugerdefineret gebyr';

  @override
  String get setLabel => 'Angiv';

  @override
  String get standard => 'Standard';

  @override
  String get sendRouteDetails => 'Rutedetaljer';

  @override
  String get sendRouteDetailsSubtitle =>
      'Hvem flytter pengene, og hvor de ender';

  @override
  String sendAssetOnNetwork(String asset, String network) {
    return '$asset på $network';
  }

  @override
  String get sendWhichNetworkIsThisAddressOn =>
      'Hvilket netværk er denne adresse på?';

  @override
  String get sendTapToChoose => 'Tryk for at vælge';

  @override
  String get sendThisWalletCanOnlySendBitcoin =>
      'Denne tegnebog kan kun sende Bitcoin.';

  @override
  String get sendWhereTo => 'Hvorhen?';

  @override
  String sendNetworkFeeFor(String speed) {
    return '$speed netværksgebyr';
  }

  @override
  String get scanOnlyFromSpendingWallet =>
      'Denne kode kan kun betales fra din forbrugstegnebog.';

  @override
  String get scanAddressOnAnotherNetwork =>
      'Denne adresse er på et andet netværk. Vælg hvilket næste.';

  @override
  String get hwUnsignedTransactionCopied => 'Usigneret transaktion kopieret';

  @override
  String get hwApproveOnLedger => 'Godkend på din Ledger';

  @override
  String get hwApproveOnJade => 'Godkend på din Jade';

  @override
  String get hwOtherWaysToSign => 'Andre måder at signere på';

  @override
  String get hwExportUnsignedTransactionStep =>
      'Gem den usignerede transaktionsfil på dit SD-kort eller enhedens lager.';

  @override
  String get hwSaveUnsignedTransaction => 'Gem usigneret transaktion';

  @override
  String get hwCopyUnsignedTransactionStep =>
      'Kopier den usignerede transaktion, og indsæt den i dit signeringsværktøj.';

  @override
  String get hwCopyUnsignedTransaction => 'Kopier usigneret transaktion';

  @override
  String get hwNerdFormat => 'Format';

  @override
  String get hwNerdSize => 'Størrelse';

  @override
  String hwNerdBytes(String count) {
    return '$count bytes';
  }

  @override
  String get hwNerdFingerprint => 'Tegnebogens fingeraftryk';

  @override
  String get hwNerdUnsignedTransaction => 'Usigneret transaktion';

  @override
  String get qrHavingTroubleScanning => 'Problemer med at scanne?';

  @override
  String get qrCouldNotBuild =>
      'Kunne ikke lave QR-koden til denne transaktion.';

  @override
  String qrTooLargeSwitchAnimated(String count) {
    return 'Denne transaktion er for stor til én QR-kode. Skift til Animeret, så scanner din signeringsenhed selv alle $count billeder.';
  }

  @override
  String get qrTooLargeUseAnimated =>
      'Denne transaktion er for stor til én QR-kode. Brug Animeret i stedet.';

  @override
  String get sendApproveOnYourDeviceNext =>
      'Du godkender den på din enhed bagefter';

  @override
  String get sendPreparingTransaction => 'Forbereder transaktionen…';

  @override
  String get sendDetectedLightningPayment => 'Lightning-betaling';

  @override
  String get sendDetectedLightningAddress => 'Lightning-adresse';

  @override
  String get sendVerifiedByBranta => 'Bekræftet af Branta';

  @override
  String get sendBrantaTampered =>
      'Branta siger, at denne adresse er blevet byttet ud. Tjek den med modtageren, før du sender.';

  @override
  String get sendDetectedBitcoinAddress => 'Bitcoin-adresse';

  @override
  String get sendDetectedSpendingWalletAddress =>
      'Adresse til forbrugstegnebog';

  @override
  String get sendDetectedEthereumStyleAddress => 'Adresse i Ethereum-stil';

  @override
  String get sendDetectedSolanaAddress => 'Solana-adresse';

  @override
  String walletImportedWithOthers(String wallet) {
    return '$wallet vises nu sammen med dine andre tegnebøger.';
  }

  @override
  String get sendCouldNotSend =>
      'Kunne ikke sende. Intet har forladt din tegnebog.';

  @override
  String get sendCouldNotComplete =>
      'Kunne ikke gennemføre denne afsendelse. Tjek din aktivitet, før du prøver igen.';

  @override
  String get sendCouldNotEstimateFee =>
      'Kunne ikke estimere gebyret. Prøv igen.';

  @override
  String get sendCouldNotPrepare =>
      'Kunne ikke forberede denne betaling. Tjek beløb og adresse, og prøv igen.';

  @override
  String get scanCouldNotRead => 'Kunne ikke læse koden. Prøv igen.';

  @override
  String get scanSecretRefused =>
      'Denne kode ligner en gendannelsessætning eller en privat nøgle, ikke en adresse. Hold den privat.';

  @override
  String get walletImportCouldNotImport =>
      'Kunne ikke importere denne tegnebog. Prøv igen.';

  @override
  String get receiveWithdrawalCouldNotClaim =>
      'Kunne ikke indløse denne udbetaling. Prøv igen.';

  @override
  String get hwCouldNotReadSignedFile =>
      'Kunne ikke læse filen. Vælg den signerede transaktionsfil, og prøv igen.';

  @override
  String get hwCouldNotSignWithJade =>
      'Kunne ikke signere med din Jade. Tjek enheden, og prøv igen.';

  @override
  String get jadeErrorWrongDevice =>
      'Denne Jade er ikke den, der er parret med denne tegnebog. Intet blev signeret. Forbind den parrede Jade, eller par denne igen ved at opdatere tegnebogens master-fingeraftryk.';

  @override
  String get medium => 'Middel';

  @override
  String get claimFeeWarning =>
      'Gebyret er mere end halvdelen af indbetalingens værdi';

  @override
  String get claimFeeExceedsDeposit =>
      'Gebyret overstiger indbetalingens værdi';

  @override
  String get btcUsd => 'BTC/USD';

  @override
  String get longLabel => 'Long';

  @override
  String get shortLabel => 'Short';

  @override
  String get upLabel => 'Op';

  @override
  String get downLabel => 'Ned';

  @override
  String get backUpBannerTitle => 'Tag backup af din tegnebog';

  @override
  String get backUpBannerSubtitle => 'Hvis du mister din telefon';

  @override
  String get backUpBannerAction => 'Tag backup';

  @override
  String get cancelOrder => 'Annuller ordre';

  @override
  String get requestRefund => 'Anmod om refundering';

  @override
  String get unspent => 'UBRUGT';

  @override
  String get scanQrCode => 'Scan QR-kode';

  @override
  String get importFile => 'Importer fil';

  @override
  String get confirmImport => 'Bekræft import';

  @override
  String get openBitcoinApp => 'Åbn Bitcoin-appen';

  @override
  String get addWallet => 'Tilføj konto';

  @override
  String get recoveryPhrase => 'Gendannelsesfrase';

  @override
  String get qrError => 'QR-fejl';

  @override
  String get satVb => 'sat/vB';

  @override
  String get method => 'Metode';

  @override
  String get payout => 'Udbetaling';

  @override
  String get maxSlippage => 'Maks. slippage';

  @override
  String get tapToRetry => 'Tryk for at prøve igen';

  @override
  String get resolved => 'Afgjort';

  @override
  String get bid => 'Bud';

  @override
  String get ask => 'Udbud';

  @override
  String feeAmountSats(String fee) {
    return '$fee sats';
  }

  @override
  String errorMessage(String err) {
    return 'Fejl: $err';
  }

  @override
  String get ledgerBitcoinAppNotOpenMessage =>
      'Din Ledger er forbundet, men Bitcoin-appen er ikke åben endnu.\\n\\nÅbn Bitcoin-appen på din Ledger-enhed, og tryk derefter på Prøv igen.';

  @override
  String get selectWalletType => 'Vælg tegnebogstype';

  @override
  String get chooseDeviceForXpub => 'Vælg den enhed, der genererede denne xpub';

  @override
  String connectViaBluetooth(String device) {
    return 'Forbind til $device via Bluetooth';
  }

  @override
  String get scanBitcoinAddressQr => 'Scan QR-koden til en Bitcoin-adresse';

  @override
  String get findBitcoinAddressToTrack =>
      'Find den Bitcoin-adresse, du vil følge.';

  @override
  String get tapToScanQrCode => 'Tryk nedenfor for at scanne QR-koden.';

  @override
  String get pasteBitcoinAddressFromClipboard =>
      'Indsæt en Bitcoin-adresse fra udklipsholderen';

  @override
  String get searchPredictions => 'Søg i forudsigelser...';

  @override
  String get labelOptional => 'Etiket (valgfri)';

  @override
  String get bluetooth => 'Bluetooth';

  @override
  String get connectJade => 'Forbind Jade';

  @override
  String get connectLedger => 'Forbind Ledger';

  @override
  String get target => 'Mål';

  @override
  String get attention => 'Bemærk';

  @override
  String get sdCard => 'SD-kort';

  @override
  String get utxoDust => 'Støv';

  @override
  String get coinMapAgeTitle => 'Alder';

  @override
  String get coinMapAgeDay => 'Under en dag';

  @override
  String get coinMapAgeMonth => 'Under en måned';

  @override
  String get coinMapAgeYear => 'Under et år';

  @override
  String get coinMapAgeOlder => 'Over et år';

  @override
  String coinMapDustLegend(String sats) {
    return 'Støv under $sats sats';
  }

  @override
  String get coinMapDustCoins => 'Støvmønter';

  @override
  String get coinMapSmallCoins => 'Mindre mønter';

  @override
  String coinMapAgeShortHours(int count) {
    return '$count t';
  }

  @override
  String coinMapAgeShortDays(int count) {
    return '$count d';
  }

  @override
  String coinMapAgeShortMonths(int count) {
    return '$count md';
  }

  @override
  String coinMapAgeShortYears(int count) {
    return '$count år';
  }

  @override
  String get pinsDoNotMatchRetry => 'Det matchede ikke. Indtast den igen.';

  @override
  String get referrerFriendInvitedYou => 'En ven har inviteret dig';

  @override
  String accountInviteMoreForRate(int count, String rate) {
    return 'Inviter $count venner mere for at tjene $rate %';
  }

  @override
  String get restoreReconnectDeviceRow => 'Forbind din enhed igen';

  @override
  String get restoreAddAddressAgainRow => 'Tilføj adressen igen';

  @override
  String get restoreImportWalletAgainRow => 'Importer tegnebogen igen';

  @override
  String removeWalletTitle(String name) {
    return 'Fjern $name fra denne telefon?';
  }

  @override
  String get removeWalletHardwareBody =>
      'Dine bitcoin bliver på din enhed. Du kan tilføje den igen når som helst.';

  @override
  String get removeWalletViewOnlyBody =>
      'Kute holder op med at vise denne tegnebog. Intet bliver brugt eller flyttet.';

  @override
  String get removeWalletTrackedBody =>
      'Kute holder op med at følge denne adresse. Intet bliver brugt eller flyttet.';

  @override
  String get removeWalletHotBody =>
      'Du kan kun få den tilbage med dens gendannelsesfrase. Sørg for, at du har den skrevet ned.';

  @override
  String get removeWalletPasskeyBody =>
      'Du kan tilføje den igen senere med den konto, du oprettede den med.';

  @override
  String get removeWalletAction => 'Fjern';

  @override
  String get forgotPinTitle => 'Glemt din PIN-kode?';

  @override
  String get forgotPinBody =>
      'Tilføj den igen med din adgangsnøgle eller dine 12 ord.';

  @override
  String get forgotPinAction => 'Fjern og start forfra';

  @override
  String get walletTypeHardware => 'Hardware-tegnebog';

  @override
  String get walletTypeViewOnly => 'Kun visning';

  @override
  String get walletTypeTracked => 'Fulgt adresse';

  @override
  String get walletTypeBitcoin => 'Bitcoin-tegnebog';

  @override
  String get walletTypeKute => 'Kute-tegnebog';

  @override
  String get walletPublicKey => 'Tegnebogens offentlige nøgle';

  @override
  String get walletPublicKeyShowFull => 'Vis hele nøglen';

  @override
  String get sparkRecoveryNote =>
      'Spark er et hurtigt lag oven på Bitcoin, hvor Kute holder din saldo. Kun du styrer den. En almindelig Bitcoin-wallet viser ikke saldoen ud fra disse ord. Gendan dem i en wallet, der understøtter Spark, f.eks. Kute, Wallet of Satoshi eller Glow fra Breez.';

  @override
  String get walletsNeverShareWordsPlain =>
      'Del aldrig disse ord. Alle, der har dem, kan tage alt i denne tegnebog.';

  @override
  String get viewOnlyWalletTitle => 'Tegnebog kun til visning';

  @override
  String get seedWordsViewOnlyNote =>
      'Denne tegnebog er kun til visning. Dens nøgler er ikke på denne telefon, så der er ingen gendannelsesfrase at vise.';

  @override
  String get exportCollectingActivity => 'Samler din aktivitet';

  @override
  String get exportBuildingReport => 'Laver din rapport';

  @override
  String get exportFormatPdf => 'PDF';

  @override
  String get exportFormatCsv => 'CSV';

  @override
  String get settingsAdvancedSubtitle =>
      'Supportinfo og tekniske indstillinger';

  @override
  String get settingsServerDefault => 'Standard';

  @override
  String get settingsServerCustom => 'Brugerdefineret';

  @override
  String get settingsServerCustomSubtitle => 'Din egen server';

  @override
  String get settingsMoreServers => 'Flere servere';

  @override
  String get settingsServerAddress => 'Serveradresse';

  @override
  String get settingsServerAddressExample =>
      'For eksempel electrum.example.com:50002';

  @override
  String get settingsServerFormatError =>
      'Indtast en serveradresse som electrum.example.com:50002 eller en https-adresse.';

  @override
  String get importScanQrDescription => 'Scan QR-koden, der vises på din enhed';

  @override
  String get importFileDescription =>
      'Indlæs filen, som din enhed eksporterede';

  @override
  String get importPasteDescription => 'Indsæt nøglen her';

  @override
  String get importPasteHint => 'Indsæt den offentlige nøgle fra din enhed';

  @override
  String get importKeyLooksGood => 'Ser godt ud';

  @override
  String get importCustomPath => 'Brugerdefineret';

  @override
  String get importWhereIsQr => 'Hvor finder jeg QR-koden?';

  @override
  String get scannerKeepInFrame => 'Hold koden inden for rammen';

  @override
  String get trackAddressPasteHint => 'Indsæt en Bitcoin-adresse';

  @override
  String get trackAddressWatchOnlyNote =>
      'Du kan følge denne adresse, men du kan ikke sende fra den.';

  @override
  String get trackAddressHeroTitle => 'Følg en Bitcoin-adresse';

  @override
  String get trackAddressHeroSubtitle => 'Se dens saldo og aktivitet i Kute.';

  @override
  String get settingsBackupAndRecovery => 'Backup og gendannelse';

  @override
  String get settingsBackupAndRecoverySubtitle => 'Se din gendannelsesfrase';

  @override
  String get recoveryPhraseCopied =>
      'Gendannelsesfrase kopieret. Udklipsholderen ryddes om 60 sekunder.';

  @override
  String recoveryPhraseLoadFailed(String walletName) {
    return 'Kunne ikke vise gendannelsesfrasen for $walletName. Prøv igen.';
  }

  @override
  String get recoveryPhraseLoadFailedGeneric =>
      'Kunne ikke indlæse din gendannelsesfrase. Prøv igen.';

  @override
  String get enterPinToViewRecoveryPhrase =>
      'Indtast din PIN-kode for at se gendannelsesfrasen';

  @override
  String get recoveryPhraseInvalid =>
      'Disse ord danner ikke en gyldig gendannelsesfrase. Tjek hvert ord, og prøv igen.';

  @override
  String get recoverWithRecoveryPhrase =>
      'Indtast din gendannelsesfrase for at få din tegnebog tilbage.';

  @override
  String get recoveryPhraseSectionLabel => 'Gendannelsesfrase';

  @override
  String get recoverChoicePasskeyLookupFailed =>
      'Din tegnebog kunne ikke findes. Prøv igen, eller log ind med dine 12 ord.';

  @override
  String get recoverChoicePasskeyRestoreFailed =>
      'Tegnebogen kunne ikke åbnes. Prøv igen, eller log ind med dine 12 ord.';

  @override
  String get recoverChoiceNoPasskeyWallet =>
      'Der blev ikke fundet nogen tegnebog. Log ind med dine 12 ord i stedet.';

  @override
  String passkeyChoiceTitle(String method) {
    return 'Lås op med $method';
  }

  @override
  String get passkeyChoiceTitleNoBiometrics => 'Opsæt din tegnebog';

  @override
  String passkeyChoiceSubtitle(String method) {
    return 'Kute bruger $method til at beskytte din tegnebog. Der er intet at skrive ned.';
  }

  @override
  String passkeyChoiceToggle(String method) {
    return 'Brug $method';
  }

  @override
  String passkeyChoiceFooter(String account) {
    return 'Dit login gemmes med din $account. Behold den konto, så kan du komme ind igen på en ny telefon.';
  }

  @override
  String get passkeyChoiceAppleAccount => 'Apple-konto';

  @override
  String get passkeyChoiceGoogleAccount => 'Google-konto';

  @override
  String get passkeyChoiceCancelled =>
      'Opsætning annulleret. Intet blev oprettet.';

  @override
  String get passkeyBackupSyncing => 'Synkroniserer din backup…';

  @override
  String get passkeyFinishBackupTitle =>
      'Gør gemningen af denne tegnebog færdig';

  @override
  String get passkeyFinishBackupSubtitle =>
      'Gemmer navnet, aldrig dine private nøgler';

  @override
  String get passkeyFinishBackupBody =>
      'Bekræft med din adgangsnøgle for at gemme denne tegnebogs navn, så en ny telefon kan finde den. Dine private nøgler deles aldrig.';

  @override
  String get passkeyFinishBackupFailed =>
      'Denne tegnebogs navn kunne ikke gemmes. Tjek din forbindelse, og prøv igen.';

  @override
  String get passkeyCreateNewTitle => 'Ingen adgangsnøgle fundet';

  @override
  String passkeyCreateNewBody(String method) {
    return 'Intet blev oprettet. Vil du i stedet oprette en ny adgangsnøgle til denne wallet med $method?';
  }

  @override
  String get passkeyCreateNewAction => 'Opret en ny adgangsnøgle';

  @override
  String passkeyChoiceFallbackWords(String method) {
    return 'Kunne ikke opsætte $method. Din tegnebog blev i stedet oprettet med gendannelsesord.';
  }

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'fingeraftryk';

  @override
  String get biometricFaceUnlock => 'ansigtsoplåsning';

  @override
  String get confirmationAddressTracked => 'Adresse tilføjet';

  @override
  String get errorCopyCreateWallet =>
      'Kunne ikke oprette din tegnebog. Prøv igen.';

  @override
  String get errorCopySetPin => 'Kunne ikke gemme din PIN-kode. Prøv igen.';

  @override
  String get errorCopyUnlock => 'Kunne ikke låse Kute op. Prøv igen.';

  @override
  String get errorCopyRecoverWallet =>
      'Kunne ikke gendanne denne tegnebog. Tjek ordene, og prøv igen.';

  @override
  String get errorCopyImportWallet =>
      'Kunne ikke tilføje denne tegnebog. Prøv igen.';

  @override
  String get errorCopyTrackAddress =>
      'Kunne ikke tilføje denne adresse. Prøv igen.';

  @override
  String get errorCopyReadFile => 'Kunne ikke læse filen. Prøv igen.';

  @override
  String get errorCopyExport => 'Kunne ikke lave din rapport. Prøv igen.';

  @override
  String get errorCopyChangePin =>
      'Kunne ikke opdatere din PIN-kode. Prøv igen.';

  @override
  String get restoreWriteFailedPlain =>
      'Kute kunne ikke gemme denne tegnebog på denne telefon. Intet blev slettet. Prøv igen.';

  @override
  String get swapRouteTemporarilyUnavailable =>
      'Denne rute er midlertidigt utilgængelig. Prøv igen senere.';

  @override
  String get pleaseSetUpPINFirst => 'Opret først din PIN-kode';

  @override
  String connectingToDevice(String device) {
    return 'Forbinder til $device...';
  }

  @override
  String get failedToRetrieveWalletData => 'Kunne ikke hente tegnebogsdata.';

  @override
  String get enterPINOnJadeDevice => 'Indtast din PIN-kode på Jade-enheden...';

  @override
  String get orderCancelled => 'Ordre annulleret';

  @override
  String get cannotSellTokenUnavailable =>
      'Kan ikke sælge: token-ID er ikke tilgængeligt';

  @override
  String soldShares(String shares, String outcome) {
    return 'Solgte $shares andele af $outcome';
  }

  @override
  String get loadingAccount => 'Indlæser din konto...';

  @override
  String get outcomeNotAvailable => 'Dette udfald kan ikke handles endnu.';

  @override
  String orderPlaced(String shares, String outcome) {
    return 'Ordre afgivet: $shares andele af $outcome';
  }

  @override
  String get tradingUnavailableRegion =>
      'Handel er begrænset i den region, din internetforbindelse ser ud til at være i. Hvis det ikke er der, du er, så tjek dine VPN-indstillinger.';

  @override
  String get ohlcOpen => 'Åbning: ';

  @override
  String get ohlcHigh => 'Høj: ';

  @override
  String get ohlcLow => 'Lav: ';

  @override
  String get ohlcClose => 'Lukning: ';

  @override
  String get ok => 'OK';

  @override
  String get betaSurveyTitle => 'Fortæl os lidt om dig';

  @override
  String get betaSurveySubtitle =>
      'Det hjælper os med at tilpasse Kute til folk som dig. Helt valgfrit.';

  @override
  String get betaSurveyGender => 'KØN';

  @override
  String get betaSurveyMale => 'Mand';

  @override
  String get betaSurveyFemale => 'Kvinde';

  @override
  String get betaSurveyAge => 'ALDERSGRUPPE';

  @override
  String get betaSurveyContinue => 'Fortsæt';

  @override
  String get betaSurveySkip => 'Spring dette trin over';

  @override
  String cashAppMinPerOrder(String amount) {
    return 'Minimum er $amount pr. ordre.';
  }

  @override
  String cashAppMaxPerOrder(String amount) {
    return 'Maksimum er $amount pr. ordre.';
  }

  @override
  String get cashAppWaitingPayment => 'Venter på din betaling';

  @override
  String get cashAppScanInvoice =>
      'Eller scan fakturaen med en hvilken som helst Lightning-tegnebog.';

  @override
  String get cashAppCopyInvoice => 'Kopier faktura';

  @override
  String get cashAppInvoiceCopied => 'Faktura kopieret';

  @override
  String get cashAppWaitingForApp => 'Venter på Cash App';

  @override
  String get cashAppOpenAgain => 'Åbn Cash App igen';

  @override
  String get cashAppRefundNote =>
      'Hvis du allerede har betalt, bliver beløbet refunderet.';

  @override
  String get cashAppPaymentWindowEnded => 'Betalingsvinduet er lukket';

  @override
  String get cashAppPaymentWindowEndedChecking =>
      'Betalingsvinduet er lukket. Tjekker endelig status.';

  @override
  String get cashAppCheckStatus => 'Tjek status';

  @override
  String get cashAppCreateNewPurchase => 'Opret nyt køb';

  @override
  String get cashAppPreviousPurchaseTracked =>
      'Det tidligere køb bliver i Aktivitet. En betaling, der allerede er sendt, bliver stadig fulgt.';

  @override
  String get cashAppCancelPurchase => 'Annuller køb';

  @override
  String get cashAppCancelPurchaseTitle => 'Annuller dette køb?';

  @override
  String get cashAppCancelPurchaseBody =>
      'Fakturaen fjernes fra Aktivitet, og der forventes ikke mere fra den. Annuller kun, hvis du ikke har sendt betalingen i Cash App. En betaling, der allerede er sendt, kommer stadig frem.';

  @override
  String get cashAppKeepPurchase => 'Behold';

  @override
  String get cashAppPurchaseCancelled => 'Køb annulleret';

  @override
  String get cashAppInvoice => 'Cash App-faktura';

  @override
  String get cashAppBitcoinPurchased => 'Bitcoin købt';

  @override
  String get cashAppDollarsPurchased => 'Dollar købt';

  @override
  String coldWalletAddressUnavailable(String name) {
    return 'Kunne ikke hente en modtageadresse til $name. Prøv igen.';
  }

  @override
  String get openCashApp => 'Åbn Cash App';

  @override
  String get purchaseProcessing => 'Behandler dit køb...';

  @override
  String get purchaseFailed => 'Købet mislykkedes';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get shareLink => 'Del';

  @override
  String get deletePayLink => 'Slet';

  @override
  String get receiveInto => 'Modtag på';

  @override
  String get receiveScanOrShareSubtitle =>
      'Scan eller del denne kode for at blive betalt.';

  @override
  String get receiveSyncingWalletCaption =>
      'Synkroniserer din tegnebog. Adressen vises om et øjeblik.';

  @override
  String get receiveBeneficiary => 'Modtager';

  @override
  String get receiveFailedToGetRate => 'Kunne ikke hente kurs';

  @override
  String get receiveNetworkErrorTapToRetry =>
      'Netværksfejl. Tryk for at prøve igen.';

  @override
  String get receiveUsdcWalletNotReady =>
      'Din Forudsigelser-konto er stadig ved at blive sat op. Prøv igen om lidt.';

  @override
  String get receiveConnectionFailed => 'Forbindelsen mislykkedes.';

  @override
  String get receiveAuthenticationFailed => 'Godkendelse mislykkedes.';

  @override
  String get receiveFailedToVerifyAddressOnJade =>
      'Kunne ikke bekræfte adressen på Jade.';

  @override
  String get receivePickANewHandle =>
      'Vælg et nyt brugernavn, som folk skal bruge til at betale dig.';

  @override
  String get receiveQrFormatUnified => 'Samlet';

  @override
  String get receiveQrFormatBitcoinOnly => 'Kun Bitcoin';

  @override
  String get receiveQrFormatLightningOnly => 'Kun Lightning';

  @override
  String get receiveQrCodeLabel => 'QR-kode';

  @override
  String get receiveCopyAndPaste => 'Kopier og indsæt';

  @override
  String get receiveSigningCancelledOrFailed =>
      'Signeringen blev annulleret eller mislykkedes.';

  @override
  String get receiveVerifyDetailsMatchDevice =>
      'Bekræft, at disse oplysninger matcher det, din enhed viser.';

  @override
  String receiveSendingBitcoinTo(String amount, String unit, String address) {
    return 'Sender $amount $unit Bitcoin til $address';
  }

  @override
  String get receiveUsingQrPinUnlockJade =>
      'Bruger du QR-PIN? Lås din Jade op her først';

  @override
  String get receiveConnecting => 'Forbinder...';

  @override
  String get receiveVerifyOnJadeScreenBeforeConfirming =>
      'Bekræft adressen og beløbet på din Jades skærm, før du godkender.';

  @override
  String get receiveVerifyOnLedgerScreenBeforeConfirming =>
      'Bekræft adressen og beløbet på din Ledgers skærm, før du godkender.';

  @override
  String get receiveWithdrawalNoBalance =>
      'Denne udbetalingsanmodning har ingen tilgængelig saldo.';

  @override
  String get receiveLightningWithdrawal => 'Lightning-udbetaling';

  @override
  String get receiveWithdrawalLinkAlreadyUsed =>
      'Dette udbetalingslink er allerede brugt.';

  @override
  String get receiveWithdrawalLinkExpired =>
      'Dette udbetalingslink er udløbet.';

  @override
  String get receiveWithdrawalServiceUnreachable =>
      'Kunne ikke nå udbetalingstjenesten. Tjek din forbindelse, og prøv igen.';

  @override
  String get receiveNoQrCodeFoundInImage => 'Ingen QR-kode fundet i billedet.';

  @override
  String get receiveCameraUnavailable => 'Kamera ikke tilgængeligt';

  @override
  String get receiveProcessing => 'Behandler...';

  @override
  String get receiveGallery => 'Galleri';

  @override
  String get walletsSpendingAccountSection => 'Forbrugskonto';

  @override
  String get walletsHardwareWalletsSection => 'Hardware-tegnebøger';

  @override
  String get walletsWatchAnAddressSection => 'Følg en adresse';

  @override
  String get walletsBank => 'Bank';

  @override
  String get walletsBankConnectionsComingSoon =>
      'Bankforbindelser. Kommer snart.';

  @override
  String get walletsExchange => 'Børs';

  @override
  String get walletsExchangeImportComingSoon =>
      'Import fra børs. Kommer snart.';

  @override
  String get walletsWalletConnect => 'WalletConnect';

  @override
  String get walletsWalletConnectComingSoon => 'WalletConnect. Kommer snart.';

  @override
  String get walletsNostrWalletConnect => 'Nostr Wallet Connect';

  @override
  String get walletsNostrWalletConnectComingSoon =>
      'Nostr Wallet Connect. Kommer snart.';

  @override
  String get walletsSoon => 'Snart';

  @override
  String walletsCouldntConnectToDevice(String device) {
    return 'Vi kunne ikke forbinde til din $device.';
  }

  @override
  String get walletsConnectionFailed => 'Forbindelsen mislykkedes';

  @override
  String get walletsAuthenticationFailed => 'Godkendelse mislykkedes';

  @override
  String get walletsJadeUnlockExportXpub =>
      'Lås din Jade op, og gå til Options > Wallet > Export Xpub.';

  @override
  String get walletsUsingQrPinUnlockJade =>
      'Bruger du QR-PIN? Lås din Jade op her først';

  @override
  String get walletsJadeQrAppearScan =>
      'Der vises en QR-kode på Jades skærm. Tryk nedenfor for at scanne den.';

  @override
  String walletsNavigateExportXpubQr(String device) {
    return 'Gå til Export Xpub på din $device, og vis QR-koden.';
  }

  @override
  String get walletsTapToScanQrFromDevice =>
      'Tryk nedenfor for at scanne QR-koden fra din enhed.';

  @override
  String get walletsTurnOnJadeBluetoothEnabled =>
      'Tænd din Jade, og sørg for, at Bluetooth er slået til.';

  @override
  String get walletsTapConnectEnterPinJade =>
      'Tryk nedenfor for at forbinde. Indtast din PIN-kode, når Jade beder om det.';

  @override
  String get walletsCloseLedgerLiveCompletely =>
      'Luk Ledger Live helt på din computer og telefon.';

  @override
  String get walletsTurnOnUnlockLedger => 'Tænd og lås din Ledger-enhed op.';

  @override
  String get walletsAdvanced => 'Avanceret';

  @override
  String get walletsAddressType => 'Adressetype';

  @override
  String get walletsAddressTypeHelper =>
      'De fleste moderne tegnebøger bruger Native SegWit. Skift kun dette, hvis din enhed beder dig om det.';

  @override
  String get walletsDerivationPath => 'Afledningssti';

  @override
  String get walletsUsingCustomPathWarning =>
      'Bruger brugerdefineret sti. Sørg for, at den matcher din hardware-tegnebog.';

  @override
  String get walletsConnect => 'Forbind';

  @override
  String get walletsImportXpubExplainer =>
      'Forbind din enhed for at importere dens offentlige nøgle. Kute kan vise saldi og modtage midler, mens dine nøgler bliver på enheden.';

  @override
  String get walletsInvalidKeyHint =>
      'Det ligner ikke en gyldig offentlig nøgle endnu';

  @override
  String get walletsInvalidAddressHint =>
      'Det ligner ikke en gyldig Bitcoin-adresse endnu';

  @override
  String get walletsOtherWaysToImport => 'Andre måder at importere på';

  @override
  String get walletsFixTurnOnJadeUnlockPin =>
      'Tænd din Jade, og lås den op med din PIN-kode.';

  @override
  String get walletsFixBluetoothOnBothDevices =>
      'Sørg for, at Bluetooth er slået til på begge enheder.';

  @override
  String get walletsFixKeepJadeClose => 'Hold Jade tæt på din telefon.';

  @override
  String get walletsFixCloseLedgerLive =>
      'Luk Ledger Live på din computer og telefon.';

  @override
  String get walletsFixUnlockLedgerOpenBitcoinApp =>
      'Lås din Ledger op, og åbn Bitcoin-appen.';

  @override
  String get walletsTryAgain => 'Prøv igen';

  @override
  String get walletsSupportedModels => 'Understøttede modeller';

  @override
  String walletsExportWalletToFile(String device) {
    return 'Eksporter din tegnebog til en fil (SD-kort eller lager) på din $device.';
  }

  @override
  String get walletsTapToImportFile => 'Tryk nedenfor for at importere filen.';

  @override
  String get walletsTrackedAddress => 'Fulgt adresse';

  @override
  String get walletsNoRecoveryPhraseStored =>
      'Der er ingen gendannelsesfrase gemt for denne tegnebog.';

  @override
  String get walletsNoAddressStored =>
      'Der er ingen adresse gemt for denne tegnebog.';

  @override
  String get walletsSafeToShareViewOnly =>
      'Sikker at dele. Alle med denne kan se tegnebogens saldo og historik, men kan ikke bruge midlerne.';

  @override
  String get walletsNoXpubStored =>
      'Der er ingen xpub gemt for denne tegnebog.';

  @override
  String get walletsXpubSafeToShare =>
      'Sikker at dele med apps, der kun viser. Giver ikke adgang til at bruge midlerne.';

  @override
  String get accountName => 'Kontonavn';

  @override
  String get walletsCheckingYourDevice => 'Tjekker din enhed…';

  @override
  String get walletsNotAvailableOnDevice => 'Ikke tilgængelig på denne enhed.';

  @override
  String get walletsNoRecoveryPhraseToManage =>
      'Ingen gendannelsesfrase at administrere.';

  @override
  String get walletsWriteDown12WordsInstead =>
      'Du skriver i stedet en gendannelsesfrase på 12 ord ned.';

  @override
  String get walletsShown12WordsWarning =>
      'Du får vist en gendannelsesfrase på 12 ord. Alle, der har den, kan få adgang til din tegnebog. Skriv den ned et sikkert sted.';

  @override
  String walletsShareCodeEarnDescription(String rate) {
    return 'Del din kode, og tjen op til $rate af det, Kute tjener på venner, du inviterer.';
  }

  @override
  String get walletsShareCodeEarnDescriptionNoRate =>
      'Del din kode, og få en andel af det, Kute tjener på venner, du inviterer.';

  @override
  String walletsShareTextWithLink(String link, String discount) {
    return 'Jeg bruger Kute. Tilmeld dig med mit link, og få $discount rabat på Kutes gebyrer: $link';
  }

  @override
  String walletsShareTextWithLinkNoDiscount(String link) {
    return 'Jeg bruger Kute. Tilmeld dig med mit link: $link';
  }

  @override
  String walletsShareTextWithCodeNoDiscount(String code) {
    return 'Jeg bruger Kute. Tilmeld dig med min kode $code.';
  }

  @override
  String walletsShareTextWithCode(String code, String discount) {
    return 'Jeg bruger Kute. Tilmeld dig med min kode $code, og få $discount rabat på Kutes gebyrer.';
  }

  @override
  String walletsConfirmFriendInvite(String discount) {
    return 'Bekræft din vens invitation for at få $discount rabat på Kutes gebyrer.';
  }

  @override
  String get walletsConfirmFriendInviteNoDiscount =>
      'Bekræft din vens invitation.';

  @override
  String walletsEnterFriendCodeDescription(String discount) {
    return 'Hvis en ven har inviteret dig, så indtast vedkommendes kode for at få $discount rabat på Kutes gebyrer.';
  }

  @override
  String get walletsEnterFriendCodeDescriptionNoDiscount =>
      'Hvis en ven har inviteret dig, så indtast vedkommendes kode.';

  @override
  String get accountInviteFriendsEarnShare =>
      'Inviter venner, og få en andel af det, Kute tjener på dem.';

  @override
  String get accountCouldntLoadEarnData =>
      'Kunne ikke indlæse dine Optjen-data';

  @override
  String get accountTryAgain => 'Prøv igen';

  @override
  String get accountCopyLink => 'Kopier link';

  @override
  String get accountLinkCopied => 'Link kopieret';

  @override
  String get accountCodeCopied => 'Kode kopieret';

  @override
  String accountShareTextWithLink(String link, String discount) {
    return 'Jeg bruger Kute. Tilmeld dig med mit link, og få $discount rabat på Kutes gebyrer: $link';
  }

  @override
  String accountShareTextWithCode(String code, String discount) {
    return 'Jeg bruger Kute. Tilmeld dig med min kode $code, og få $discount rabat på Kutes gebyrer.';
  }

  @override
  String get accountPendingPayout => 'Afventende udbetaling';

  @override
  String get accountPaidToDate => 'Udbetalt indtil nu';

  @override
  String get accountEarnings => 'Indtjening';

  @override
  String get accountNotEnoughDataYet => 'Ikke nok data endnu';

  @override
  String accountDaysAbbrev(int days) {
    return '$days d';
  }

  @override
  String accountRuleEarningsStep(String rate, int count) {
    return '$rate ved $count venner';
  }

  @override
  String accountRuleFriendDiscount(String discount) {
    return 'Venner får $discount rabat på Kutes gebyrer, så længe de er med dig.';
  }

  @override
  String referralHeroTitle(String rate) {
    return 'Tjen $rate af dine venners gebyrer';
  }

  @override
  String referralHeroLine(String discount) {
    return 'De får $discount rabat på Kutes gebyrer';
  }

  @override
  String get referralShareInvite => 'Del invitation';

  @override
  String get referralFriendsJoined => 'Venner, der er med';

  @override
  String get referralYourRate => 'Din andel';

  @override
  String get referralTopRate => 'Du har den højeste andel';

  @override
  String referralTierFriends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count venner',
      one: '1 ven',
    );
    return '$_temp0';
  }

  @override
  String get referralStepShare => 'Del dit link';

  @override
  String get referralStepShareLine =>
      'Send dit link eller din kode til venner.';

  @override
  String get referralStepJoin => 'De tilmelder sig og handler';

  @override
  String referralStepEarn(String rate) {
    return 'Du tjener $rate af deres gebyrer';
  }

  @override
  String get accountPayments => 'Betalinger';

  @override
  String get accountYourFriends => 'Dine venner';

  @override
  String accountUserNumber(int number) {
    return 'Bruger #$number';
  }

  @override
  String get accountGotAFriendsCode => 'Har du en vens kode?';

  @override
  String accountEnterFriendCode(String discount) {
    return 'Indtast den for at kreditere din ven og få $discount rabat på Kutes gebyrer.';
  }

  @override
  String get accountEnterFriendCodeNoDiscount =>
      'Indtast den for at kreditere din ven.';

  @override
  String get accountCodeHint => 'KODE';

  @override
  String get accountApplyCode => 'Brug kode';

  @override
  String accountCodeApplied(String discount) {
    return 'Kode anvendt. Du får nu $discount rabat på Kutes gebyrer.';
  }

  @override
  String get accountCodeAppliedNoDiscount => 'Kode anvendt.';

  @override
  String get accountCodeDoesntExist => 'Den kode findes ikke.';

  @override
  String get accountFriendCodeAlreadySet =>
      'Du har allerede angivet en vennekode.';

  @override
  String get accountCodeEntryClosed =>
      'Indtastning af kode lukker efter 7 dage.';

  @override
  String get accountCantUseOwnCode => 'Du kan ikke bruge din egen kode.';

  @override
  String get accountSomethingWentWrong => 'Noget gik galt. Prøv igen.';

  @override
  String get accountFollowSystemTheme => 'Følg systemets tema';

  @override
  String get accountThemeMatchesDevice => 'Temaet følger din enhed';

  @override
  String get accountPreparingExport => 'Forbereder eksport...';

  @override
  String accountLoadingWallet(String walletName) {
    return 'Indlæser $walletName...';
  }

  @override
  String accountWalletNumber(int number) {
    return 'Tegnebog $number';
  }

  @override
  String get accountSats => 'Sats';

  @override
  String accountCouldntReachNode(String input) {
    return 'Kunne ikke nå $input. Tjek host og port, eller vælg en forudindstillet server.';
  }

  @override
  String get accountWallet => 'Tegnebog';

  @override
  String get accountHardwareWallets => 'Hardware-tegnebøger';

  @override
  String get accountWatchOnly => 'Kun visning';

  @override
  String get accountOpenPositions => 'Åbne positioner';

  @override
  String get accountSpendableBalance => 'Disponibel saldo';

  @override
  String get betCouldNotLoadTopic =>
      'Kunne ikke indlæse dette emne. Træk for at prøve igen.';

  @override
  String get betNoOpenMarketsInTopic =>
      'Ingen åbne markeder i dette emne lige nu.';

  @override
  String betMinimumBetIs(String amount) {
    return 'Minimum er $amount.';
  }

  @override
  String get betOrderTypeSpot => 'Spot';

  @override
  String get betOrderTypeLimit => 'Limit';

  @override
  String get betLimitPrice => 'Limitpris';

  @override
  String betMarketPrice(String price) {
    return 'Marked $price';
  }

  @override
  String get betLimitRestsOnBook =>
      'Kan blive udført med det samme til din pris eller bedre. Ikke-udførte andele bliver i Åbne ordrer, indtil de udføres eller annulleres.';

  @override
  String betPlaceLimitCta(String price, String amount) {
    return 'Afgiv $amount limit til $price';
  }

  @override
  String betPredictSide(String side, String amount) {
    return 'Forudsig $side for $amount';
  }

  @override
  String betPredictAmount(String amount) {
    return 'Forudsig for $amount';
  }

  @override
  String get betPredictionPlaced => 'Forudsigelse afgivet';

  @override
  String get betCouldNotPlacePrediction => 'Kunne ikke afgive forudsigelse';

  @override
  String get betFundsSafeRetryOrClose =>
      'Dine midler er sikre. Prøv igen, eller luk. Intet sidder fast.';

  @override
  String get betPlacingOrder => 'Afgiver ordre';

  @override
  String get betSendingBitcoin => 'Sender bitcoin';

  @override
  String get betContactingPolymarket => 'Kontakter Polymarket';

  @override
  String get betSwitchToSpendingWallet => 'Skift til din forbrugstegnebog';

  @override
  String get betAddSpendingWallet => 'Tilføj en forbrugstegnebog';

  @override
  String get betSigningOnlyCantPlaceOrders =>
      'Forudsigelser afgives fra din forbrugstegnebog. Din nuværende konto kan kun signere og kan ikke afgive ordrer.';

  @override
  String get betNeedSpendingWallet =>
      'Du skal have en forbrugstegnebog for at afgive forudsigelser. Hardware-, visnings- og fulgte konti kan ikke signere ordrer.';

  @override
  String get betSwitchWallet => 'Skift tegnebog';

  @override
  String get betCreateSpendingWallet => 'Opret forbrugstegnebog';

  @override
  String betYesPrice(String price) {
    return 'Ja $price';
  }

  @override
  String betNoPrice(String price) {
    return 'Nej $price';
  }

  @override
  String get betPlacingOrderEllipsis => 'Afgiver ordre...';

  @override
  String get betCurrentValue => 'Nuværende værdi';

  @override
  String betPercentChance(String percent) {
    return '$percent % chance';
  }

  @override
  String get betShares => 'Andele';

  @override
  String get betInvested => 'Investeret';

  @override
  String betEndsDate(String date) {
    return 'Slutter $date';
  }

  @override
  String get betNoHistoryYet => 'Ingen historik endnu';

  @override
  String get betClosingConditions => 'Afslutningsbetingelser';

  @override
  String get betMarketCategory => 'Marked';

  @override
  String get betLiveUpper => 'LIVE';

  @override
  String get betVersus => 'mod';

  @override
  String get betEndsIn => 'Slutter om';

  @override
  String get betYesChance => 'Chance for ja';

  @override
  String get betAwaitingLiquidity => 'Ikke åbent endnu';

  @override
  String get betNoPricesYet => 'Ingen priser endnu';

  @override
  String get betTapMarketToPredict => 'Tryk på et marked for at forudsige';

  @override
  String get betMarketsSuffix => 'markeder';

  @override
  String get betNo => 'Nej';

  @override
  String get betDraw => 'Uafgjort';

  @override
  String get bet24hVolume => '24 t volumen';

  @override
  String get betTotalVolume => 'Samlet volumen';

  @override
  String get betLiquidity => 'Likviditet';

  @override
  String get betMarketInfo => 'Markedsinfo';

  @override
  String get betLivestream => 'Livestream';

  @override
  String get betAbout => 'Om';

  @override
  String get betResolution => 'Afgørelse';

  @override
  String get betMarketCreated => 'Marked oprettet';

  @override
  String get betTradingIsOpen => 'Handel er åben';

  @override
  String get betTradingActive => 'Handel aktiv';

  @override
  String get betBuyAndSellShares => 'Køb og sælg andele';

  @override
  String get betMarketCloses => 'Markedet lukker';

  @override
  String get betDateTbd => 'Dato ikke fastsat';

  @override
  String get betWinnersPaid => 'Vindere får 1,00 \$ pr. andel';

  @override
  String get betGroupMoneyline => 'Vinder';

  @override
  String get betGroupSpread => 'Handicap';

  @override
  String get betGroupTotals => 'Over/under';

  @override
  String get betGroupProps => 'Andre forudsigelser';

  @override
  String get betGroupOther => 'Andet';

  @override
  String betLimitSellPlaced(String price) {
    return 'Limitsalg afgivet til $price. Følg ikke-udførte andele i Åbne ordrer.';
  }

  @override
  String get betPositionSold => 'Position solgt';

  @override
  String get betCouldNotSell => 'Kunne ikke sælge';

  @override
  String get betSharesSafeRetryOrClose =>
      'Dine andele er sikre. Prøv igen, eller luk. Intet sidder fast.';

  @override
  String get betSellAt => 'Sælg til';

  @override
  String betSharesCount(String count) {
    return '$count andele';
  }

  @override
  String betAvgNowPrice(String avg, String now) {
    return 'Gns. $avg  ·  Nu $now';
  }

  @override
  String get betSellingEllipsis => 'Sælger...';

  @override
  String betPlaceLimitAtPrice(String price) {
    return 'Sælg til $price · limit';
  }

  @override
  String get betPlaceLimit => 'Angiv en limitpris';

  @override
  String get sellNow => 'Sælg nu';

  @override
  String get betPositionCleared => 'Position ryddet';

  @override
  String get predictDustSellError =>
      'Ingen køber dette udfald længere. Det handles reelt til 0 \$, så disse andele kan ikke sælges. Når markedet er afgjort, kan du rydde positionen.';

  @override
  String get betAlreadyClaimedRefreshing => 'Allerede indløst. Opdaterer…';

  @override
  String get betClaimNothingHeld =>
      'Allerede solgt eller indløst. Der er intet tilbage at indløse på denne forudsigelse.';

  @override
  String betClaimResultRecording(String amount) {
    return 'Polymarket registrerer stadig dette resultat. Dine $amount er klar til indløsning om få minutter.';
  }

  @override
  String get betNoPayout => 'Ingen udbetaling';

  @override
  String betClaimAmount(String amount) {
    return 'Indløs $amount';
  }

  @override
  String get betClearPosition => 'Ryd position';

  @override
  String get betOpenOrders => 'Åbne ordrer';

  @override
  String get betLoadingEllipsis => 'Indlæser…';

  @override
  String get betNoRestingOrders =>
      'Ingen ventende ordrer.\nLimitordrer, du afgiver, vises her.';

  @override
  String get betCouldNotCancel => 'Kunne ikke annullere. Prøv igen.';

  @override
  String get betBuyUpper => 'KØB';

  @override
  String get betSellUpper => 'SÆLG';

  @override
  String get betOrder => 'Ordre';

  @override
  String get betLimitPending => 'Limit · afventer';

  @override
  String betExecutesAt(String price) {
    return 'Udføres til $price';
  }

  @override
  String betBuysWhenPriceDrops(String price) {
    return 'Køber, når prisen falder til $price';
  }

  @override
  String betBuysWhenPriceReaches(String price) {
    return 'Køber, når prisen når $price';
  }

  @override
  String betSellsWhenPriceRises(String price) {
    return 'Sælger, når prisen stiger til $price';
  }

  @override
  String betSellsWhenPriceReaches(String price) {
    return 'Sælger, når prisen når $price';
  }

  @override
  String betBuySharesCost(String count, String cost) {
    return 'Køb $count andele · $cost';
  }

  @override
  String betSellSharesCost(String count, String cost) {
    return 'Sælg $count andele · $cost';
  }

  @override
  String betPercentFilled(String percent) {
    return '$percent % udført, delvist matchet';
  }

  @override
  String get betRestingBuyNote =>
      'Venter i ordrebogen. Den vises ikke i dine positioner, før den er udført.';

  @override
  String get betRestingSellNote =>
      'Venter i ordrebogen. Dine andele holdes tilbage, indtil den er udført.';

  @override
  String get betRoutingToBitcoinWallet => 'Sender til din Bitcoin-tegnebog…';

  @override
  String betEndsCountdown(String time) {
    return 'SLUTTER $time';
  }

  @override
  String get depositToPickerTitle => 'Indbetal til';

  @override
  String get depositPickHowYouWantToPay => 'Vælg, hvordan du vil betale.';

  @override
  String get homeNavConversionStarted => 'Omregning startet';

  @override
  String get sendBitcoinLightningOrSparkAddressHint =>
      'Bitcoin-, Lightning- eller Spark-adresse';

  @override
  String get sendAutoSwapFromBitcoin => 'Fra din Bitcoin';

  @override
  String get sendAddressNotIdentified => 'Adressen blev ikke genkendt';

  @override
  String get sendChooseANetworkFromTheSheetToContinue =>
      'Vælg et netværk i arket for at fortsætte';

  @override
  String get sendOtherCrypto => 'Anden krypto';

  @override
  String sendFeeTimeTotal(String time, String total) {
    return '$time  ·  ₿$total';
  }

  @override
  String get sendWhereShouldTheMoneyLand => 'Hvor skal pengene lande?';

  @override
  String get sendWalletChangedMidPrepare =>
      'Tegnebogen blev skiftet under forberedelsen. Tryk på Prøv igen for at bygge den på ny med den nuværende tegnebog.';

  @override
  String get sendAmountBelowNetworkMinimumOnChain =>
      'Beløbet er under netværkets minimum for en on-chain-transaktion. Prøv et større beløb, eller vælg et lavere gebyr.';

  @override
  String get sendNotEnoughBalanceCoverFee =>
      'Ikke nok saldo til at dække beløbet plus netværksgebyret. Sænk beløbet, eller tryk på 100 % for at sende alt.';

  @override
  String get sendFeeChangedTryAgain =>
      'Netværksgebyret har ændret sig, siden du gennemgik det. Intet har forladt din tegnebog. Prøv igen for at se det nye beløb.';

  @override
  String get sendTheDestinationAddressIsInvalid =>
      'Modtageradressen er ugyldig.';

  @override
  String get sendWalletCantSignLightningDestinationPicker =>
      'Denne tegnebog sender on-chain Bitcoin. Skift til din forbrugstegnebog for at betale med Lightning.';

  @override
  String get sendFromPickerTitle => 'Send fra';

  @override
  String get sendHowMuchBitcoin => 'Hvor meget Bitcoin?';

  @override
  String get sendHowMuch => 'Hvor meget?';

  @override
  String get sendWhereShouldItLand => 'Hvor skal det lande?';

  @override
  String get sendReview => 'Gennemse';

  @override
  String get sendConfirmTheDetails => 'Bekræft oplysningerne.';

  @override
  String get sendSign => 'Signer';

  @override
  String get sendSignTheTransactionOnYourDevice =>
      'Signer transaktionen på din enhed.';

  @override
  String get sendCalculatingEllipsis => 'Beregner…';

  @override
  String sendLiveQuoteProvider(String provider) {
    return 'Aktuel pris · $provider';
  }

  @override
  String sendLiveQuoteProviderWithFee(String provider, String fee) {
    return 'Aktuel pris · $provider · $fee gebyr';
  }

  @override
  String sendAvailableBalanceSubtitle(String balance) {
    return 'Tilgængelig · $balance';
  }

  @override
  String get sendEstimatedTime => 'Estimeret tid';

  @override
  String get sendNetworkSpeed => 'Netværkshastighed';

  @override
  String sendNeedHaveBalance(String needed, String available) {
    return 'Kræver ₿$needed · har ₿$available';
  }

  @override
  String get sendAmountTooSmallForOnChainSend =>
      'Beløbet er for lille til en on-chain-afsendelse. Øg beløbet.';

  @override
  String get sendAmountBelowNetworkMinimum =>
      'Beløbet er under netværkets minimum. Øg beløbet.';

  @override
  String get sendDestinationAddressIsInvalid => 'Modtageradressen er ugyldig.';

  @override
  String sendFeeSatsWithFiat(String sats, String fiat) {
    return '$sats sats · $fiat';
  }

  @override
  String get sendRoutingFee => 'Routinggebyr';

  @override
  String get sendPaymentRequestOnlySupportsLightning =>
      'Denne betalingsanmodning understøtter kun Lightning. Skift til en tegnebog, der kan bruge Lightning, for at betale.';

  @override
  String get sendPasteBitcoinAddress => 'Indsæt Bitcoin-adresse';

  @override
  String get sendPasteAddressOrLightning => 'Indsæt adresse eller @lightning';

  @override
  String get sendWalletCantSignLightningOtherNetwork =>
      'Denne tegnebog sender on-chain Bitcoin. Skift til din forbrugstegnebog for at betale med Lightning.';

  @override
  String get sendSendingEllipsis => 'Sender…';

  @override
  String get sendFundsLeaveYourWalletImmediately =>
      'Midlerne forlader din tegnebog med det samme';

  @override
  String get sendBuildingUnsignedTransaction => 'Bygger usigneret transaktion…';

  @override
  String get sendCouldntPrepareTheTransaction =>
      'Kunne ikke forberede transaktionen';

  @override
  String get sendUnknownError => 'Ukendt fejl';

  @override
  String get sendSendFailed => 'Afsendelse mislykkedes';

  @override
  String get sendReadyToSend => 'Klar til afsendelse';

  @override
  String get sendSteps => 'Trin';

  @override
  String get sendProgress => 'Fremskridt';

  @override
  String get sendDontCloseTheAppWhileThisFinishes =>
      'Luk ikke appen, mens dette bliver færdigt.';

  @override
  String get activityTracked => 'Fulgt';

  @override
  String get activitySignerDevices => 'Signeringsenheder';

  @override
  String get activityNoAccountsMatchAction =>
      'Ingen konti passer til denne handling.';

  @override
  String get activityUtxos => 'Mønter';

  @override
  String get activityBitcoinWaiting => 'Bitcoin venter';

  @override
  String get activityTapToAddToWallet => 'Tryk for at tilføje til tegnebog';

  @override
  String get activityDepositWaiting => 'Indbetaling venter';

  @override
  String get activityTapToAddToBalance =>
      'Tryk for at tilføje den til din saldo';

  @override
  String get activityAddingToBalance => 'Tilføjes til din saldo…';

  @override
  String depositStatusConfirming(String current) {
    return 'Bekræftes · $current af 3';
  }

  @override
  String get depositStatusWaitingFee => 'Venter på et lavere gebyr';

  @override
  String get depositStatusFailed => 'Kunne ikke tilføjes endnu';

  @override
  String get depositAutoAfterConfirmations =>
      'Tilføjes automatisk, ofte inden for få minutter og senest efter 3 bekræftelser. Fra første bekræftelse kan du måske hente det før, mod et gebyr.';

  @override
  String get activityClaimNowAvailable => 'Kan hentes nu';

  @override
  String get depositReasonFeeHigh =>
      'Gebyret for at tilføje den lige nu er usædvanligt højt. Den tilføjes automatisk, når gebyret falder, eller du kan indløse den nu.';

  @override
  String get depositReasonFailed => 'Den kunne ikke tilføjes endnu. Prøv igen.';

  @override
  String depositClaimNowFee(String fee) {
    return 'Indløs nu · $fee i gebyr';
  }

  @override
  String get depositFeeToClaimNow => 'Gebyr for at indløse nu';

  @override
  String get depositWaitForLowerFee => 'Vent på et lavere gebyr';

  @override
  String depositHomeWaiting(String amount) {
    return '$amount venter på at blive tilføjet til din saldo';
  }

  @override
  String stepUpReasonClaimDeposit(String fee) {
    return 'Bekræft et gebyr på op til $fee';
  }

  @override
  String get depositClaimFailedTitle => 'Din bitcoin kunne ikke tilføjes';

  @override
  String get activityAddToWallet => 'Tilføj til tegnebog';

  @override
  String get activityArriving => 'På vej';

  @override
  String activityConfirmationsOfThree(String current) {
    return '$current af 3 bekræftelser';
  }

  @override
  String activityReadyAfterConfirmations(String current) {
    return '$current af 3 bekræftelser. Dine bitcoin er klar til brug ved den tredje, ofte før.';
  }

  @override
  String get activityFeeLimit => 'Gebyrgrænse';

  @override
  String activityUpToAmount(String amount) {
    return 'Op til $amount';
  }

  @override
  String get activityFeeQuotedWhenAdded => 'Prissættes, når du tilføjer den';

  @override
  String get activityBitcoinAdded => 'Bitcoin tilføjet til din tegnebog';

  @override
  String get activityBitcoinAddedPending =>
      'Det kan tage et par minutter, før det vises i din saldo.';

  @override
  String depositAddFeeAboveLimit(String amount) {
    return 'Det kræver et netværksgebyr på $amount at tilføje disse bitcoin, hvilket er over din grænse. Hæv grænsen under Avanceret, og prøv igen.';
  }

  @override
  String get receiveMoreOptions => 'Flere muligheder';

  @override
  String get investingTrailingStop => 'Trailing stop';

  @override
  String get receiveCreateRequest => 'Opret anmodning';

  @override
  String get receiveSendUsdcOnPolygonAutoConvert =>
      'Send USDC på Polygon. Det omregnes til bitcoin, når det lander.';

  @override
  String get receiveSendUsdcOnPolygon => 'Send USDC på Polygon.';

  @override
  String get receiveBridgedUsdcAccepted =>
      'Bridged USDC (USDC.e) accepteres også.';

  @override
  String get activityChangeOutput => 'Byttepenge';

  @override
  String get activityNetworkFee => 'Netværksgebyr';

  @override
  String get activityOtherOutputs => 'Andre';

  @override
  String get activityNeedsAttention => 'Kræver opmærksomhed';

  @override
  String get activityStatusCode => 'Statuskode';

  @override
  String get activityNoLongerTracked => 'Følges ikke længere';

  @override
  String get activityLegacyOrderNote =>
      'Kute understøtter ikke længere denne udbyder, så denne ordre opdateres ikke. Detaljerne viser den seneste status, Kute så.';

  @override
  String get activityTrackExchange => 'Følg denne veksling';

  @override
  String get activityViewOnBlockchain => 'Vis på blockchainen';

  @override
  String get searchIdlePrompt =>
      'Søg i transaktioner, Forudsigelser og Investering';

  @override
  String get searchInvestingMarket => 'Investering-marked';

  @override
  String get searchCryptoMarkets => 'Kryptomarkeder';

  @override
  String get activitySender => 'Afsender';

  @override
  String get depositAddFailed =>
      'Kunne ikke tilføje disse bitcoin til din tegnebog. Prøv igen.';

  @override
  String get receiveRequestFailed =>
      'Kunne ikke oprette betalingsanmodningen. Prøv igen.';

  @override
  String get receiveDepositAddressFailed =>
      'Kunne ikke oprette en indbetalingsadresse. Prøv igen.';

  @override
  String get receiveOtherCoinsSpendingOnly =>
      'Andre mønter kan kun modtages i din forbrugstegnebog. Skift til den, og prøv igen.';

  @override
  String get receiveCoinNetworkUnavailable =>
      'Denne mønt og dette netværk er ikke tilgængelige til indbetalinger endnu. Vælg en anden.';

  @override
  String get activityStables => 'Stablecoins';

  @override
  String get activityBitcoinWallet => 'Bitcoin-tegnebog';

  @override
  String get activityNoBalancesYet => 'Ingen saldi endnu';

  @override
  String activityUtxoCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mønter',
      one: '1 mønt',
    );
    return '$_temp0';
  }

  @override
  String get activityLiveLine => 'live-linje';

  @override
  String get activityToday => 'I dag';

  @override
  String get activityYesterday => 'I går';

  @override
  String activityRowBought(String name) {
    return 'Købt · $name';
  }

  @override
  String activityRowSold(String name) {
    return 'Solgt · $name';
  }

  @override
  String activityRowWon(String name) {
    return 'Vundet · $name';
  }

  @override
  String activityRowLost(String name) {
    return 'Tabt · $name';
  }

  @override
  String activityRowPrediction(String name) {
    return 'Forudsigelse · $name';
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
    return 'Reduceret · $coin';
  }

  @override
  String activityRowLiquidated(String coin) {
    return 'Likvideret · $coin';
  }

  @override
  String activityRowTo(String name) {
    return 'til $name';
  }

  @override
  String activityRowFrom(String name) {
    return 'fra $name';
  }

  @override
  String get activityRowDeposit => 'Indbetaling';

  @override
  String get activityRowWithdraw => 'Udbetaling';

  @override
  String get activityNoTransactionsYet => 'Ingen transaktioner endnu';

  @override
  String get activityDollar => 'Dollar';

  @override
  String get activityBlock => 'Blok';

  @override
  String get activityTxHash => 'Tx-hash';

  @override
  String get activityOnChain => 'On-chain';

  @override
  String get activityAwaitingDeposit => 'Afventer indbetaling';

  @override
  String get activityDepositReceived => 'Indbetaling modtaget';

  @override
  String get activityApproved => 'Godkendt';

  @override
  String get activityProcessingEllipsis => 'Behandler…';

  @override
  String get usdAccountTab => 'Dollars';

  @override
  String activityFromAmount(String amount) {
    return 'fra $amount';
  }

  @override
  String get activityUnclaimed => 'Ikke indløst';

  @override
  String activitySwapLegs(String from, String to) {
    return '$from → $to';
  }

  @override
  String get activityYourWallet => 'Din tegnebog';

  @override
  String get activityReference => 'Reference';

  @override
  String get activityDepositNetwork => 'Indbetalingsnetværk';

  @override
  String get activityReceiveNetwork => 'Modtagenetværk';

  @override
  String get activityWithdrawalAddress => 'Udbetalingsadresse';

  @override
  String get activityExchangeId => 'Vekslings-ID';

  @override
  String get activityInvoicePaidByCashApp => 'Faktura betalt af Cash App';

  @override
  String get activityDeliveredTo => 'Leveret til';

  @override
  String get activityRefundAddress => 'Refunderingsadresse';

  @override
  String get predictionsCryptoMarkets => 'Kryptomarkeder';

  @override
  String get activitySettling => 'Afregnes';

  @override
  String get activitySettled => 'Afregnet';

  @override
  String activityAmountProfit(String amount) {
    return '$amount gevinst';
  }

  @override
  String activityAmountLoss(String amount) {
    return '$amount tab';
  }

  @override
  String get activitySharesLowercase => 'andele';

  @override
  String get activityTrade => 'Handel';

  @override
  String get activityOutcome => 'Udfald';

  @override
  String get activityBacked => 'Støttet';

  @override
  String get activityProfit => 'Gevinst';

  @override
  String get activityLoss => 'Tab';

  @override
  String get activityValueThen => 'Værdi dengang';

  @override
  String get activityChangeSince => 'Ændring siden';

  @override
  String get activityNerdData => 'Nørdedata';

  @override
  String activityInputIndex(String index) {
    return 'Input #$index';
  }

  @override
  String activityOutputIndex(String index) {
    return 'Output #$index';
  }

  @override
  String get activityOnChainDeposit => 'On-chain-indbetaling';

  @override
  String get predictOrderBookUnavailable => 'Ordrebog ikke tilgængelig';

  @override
  String predictTradeYes(String price) {
    return 'Handl Ja $price';
  }

  @override
  String predictTradeNo(String price) {
    return 'Handl Nej $price';
  }

  @override
  String get predictInfoTab => 'Info';

  @override
  String get predictNewsTab => 'Nyheder';

  @override
  String get predictEndDate => 'Slutdato';

  @override
  String get predictTbd => 'Ikke fastsat';

  @override
  String get predictPayoutPerShare => '1,00 \$ / andel';

  @override
  String get predictJustNow => 'lige nu';

  @override
  String predictMinutesAgoShort(String minutes) {
    return 'for $minutes min siden';
  }

  @override
  String predictHoursAgoShort(String hours) {
    return 'for $hours t siden';
  }

  @override
  String predictDaysAgoShort(String days) {
    return 'for $days d siden';
  }

  @override
  String get predictNoCommentsYet => 'Ingen kommentarer endnu';

  @override
  String get predictAnonymousUser => 'Anonym';

  @override
  String get betPlacedJustNow => 'afgivet lige nu';

  @override
  String betPlacedMinutesAgo(int minutes) {
    return 'afgivet for $minutes min siden';
  }

  @override
  String betPlacedHoursAgo(int hours) {
    return 'afgivet for $hours t siden';
  }

  @override
  String betPlacedDaysAgo(int days) {
    return 'afgivet for $days d siden';
  }

  @override
  String get polyChartBought => 'Købt';

  @override
  String polyChartChangePast(String change, String span) {
    return '$change seneste $span';
  }

  @override
  String get betTbd => 'Ikke fastsat';

  @override
  String get betClosed => 'Lukket';

  @override
  String get betNow => 'Nu';

  @override
  String get homeNavPredictionsWalletNotReadyYet =>
      'Forudsigelser-tegnebogen er ikke klar endnu. Prøv igen om lidt.';

  @override
  String get homeNavPredictionsBalance => 'Saldo i Forudsigelser';

  @override
  String get homeNavMasterFingerprint => 'Master-fingeraftryk';

  @override
  String get homeNavPasteYourHardwareWalletFingerprint =>
      'Indsæt din hardware-tegnebogs fingeraftryk på 8 tegn. Du kan finde det i enhedens indstillinger eller identitetsmenu.';

  @override
  String get homeNavDerivationPath => 'Afledningssti';

  @override
  String get homeNavEnter8HexCharacters => 'Indtast 8 hex-tegn';

  @override
  String get homeNavMustBeExactly8HexCharacters =>
      'Skal være præcis 8 hex-tegn (0-9, a-f)';

  @override
  String get homeNavBankAccount => 'Bankkonto';

  @override
  String get homeNavPredictionsUnavailableHere =>
      'Forudsigelser er ikke tilgængelige her';

  @override
  String get hwScanningForDevices => 'Søger efter enheder...';

  @override
  String get hwNoDevicesFound => 'Ingen enheder fundet';

  @override
  String hwDevicesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enheder fundet',
      one: '1 enhed fundet',
    );
    return '$_temp0';
  }

  @override
  String hwLookingForDevices(String brand) {
    return 'Søger efter $brand-enheder...';
  }

  @override
  String hwNoBrandDevicesFound(String brand) {
    return 'Ingen $brand-enheder fundet';
  }

  @override
  String get hwMakeSureJadeOn =>
      'Sørg for, at din Jade er tændt, og at Bluetooth er slået til.';

  @override
  String get hwMakeSureLedgerUnlocked =>
      'Sørg for, at din Ledger er låst op, og at Bluetooth er slået til.';

  @override
  String get hwJadeDevice => 'Jade-enhed';

  @override
  String get hwLedgerDevice => 'Ledger-enhed';

  @override
  String get hwUsb => 'USB';

  @override
  String get qrModeAnimated => 'Animeret';

  @override
  String get qrModeStatic => 'Statisk';

  @override
  String get qrSingleCode => 'Én QR-kode';

  @override
  String qrDensityBytes(int bytes) {
    return 'Tæthed: $bytes bytes';
  }

  @override
  String qrFrameCount(int count) {
    return '$count QR-koder';
  }

  @override
  String get milestones => 'Milepæle';

  @override
  String get milestoneFirstSatTitle => 'Din første sat';

  @override
  String get milestoneFirstSatSubtitle => 'Du modtog dine første bitcoin.';

  @override
  String get milestoneHundredKSatsTitle => '100k sats';

  @override
  String get milestoneHundredKSatsSubtitle =>
      'Din saldo har passeret 100.000 sats.';

  @override
  String get milestoneOneMSatsTitle => '1M sats';

  @override
  String get milestoneOneMSatsSubtitle =>
      'Din saldo har passeret 1.000.000 sats.';

  @override
  String get milestoneFirstLightningTitle => 'Første Lightning-betaling';

  @override
  String get milestoneFirstLightningSubtitle =>
      'Du betalte med Lightning for første gang.';

  @override
  String get milestoneFirstSavingsDepositTitle =>
      'Første opsparingsindbetaling';

  @override
  String get milestoneFirstSavingsDepositSubtitle =>
      'Du lavede din første indbetaling til opsparing.';

  @override
  String get milestoneFirstPredictionTitle => 'Første forudsigelse';

  @override
  String get milestoneFirstPredictionSubtitle =>
      'Du lavede din første forudsigelse.';

  @override
  String get milestoneFirstWinTitle => 'Første vundne forudsigelse';

  @override
  String get milestoneFirstWinSubtitle =>
      'Din første forudsigelse gav udbetaling.';

  @override
  String get accountYourCode => 'Din kode';

  @override
  String get revealYourRecoveryPhrase => 'Vis din gendannelsesfrase';

  @override
  String get recoveryPhraseTitle => 'Gendannelsesfrase';

  @override
  String get writeTheseDown => 'Skriv disse ned';

  @override
  String wordsInOrderWarning(int count) {
    return '$count ord i rækkefølge. Alle, der har dem, styrer din tegnebog.';
  }

  @override
  String get iHaveWrittenDownMyRecoveryPhrase =>
      'Jeg har skrevet min gendannelsesfrase ned.';

  @override
  String get selectWallet => 'Vælg tegnebog';

  @override
  String get couldNotLoadRecoveryPhrase =>
      'Kunne ikke indlæse din gendannelsesfrase.';

  @override
  String get settingsSupportAndFeedback => 'Support og feedback';

  @override
  String get settingsRateTheApp => 'Bedøm appen';

  @override
  String get settingsLeaveAReview => 'Skriv en anmeldelse';

  @override
  String get getHelpFromKuteTeam => 'Få hjælp fra Kute-teamet';

  @override
  String get settingsUnlockWithFaceIdOrTouchId =>
      'Lås op med Face ID eller Touch ID';

  @override
  String get settingsShareUsageAnalytics => 'Del brugsdata';

  @override
  String get settingsShareUsageAnalyticsSubtitle =>
      'Hjælp med at forbedre Kute med data om, hvordan du bruger appen';

  @override
  String get settingsPickLightOrDarkBelow => 'Vælg lys eller mørk nedenfor';

  @override
  String get settingsReferralProgram => 'Henvisningsprogram';

  @override
  String get hubReferrals => 'Henvisninger';

  @override
  String get hubReferralsSubtitle => 'Inviter venner';

  @override
  String get hubSupportSubtitle => 'Få hjælp';

  @override
  String get hubSettingsSubtitle => 'Sikkerhed og mere';

  @override
  String get settingsEarnAShareOfFees =>
      'Få en andel af det, Kute tjener på dine venner';

  @override
  String get settingsExportTransactions => 'Eksporter transaktioner';

  @override
  String get settingsGeneratingReport => 'Laver rapport';

  @override
  String get settingsDone => 'Færdig';

  @override
  String get autoLock => 'Autolås';

  @override
  String get autoLockImmediately => 'Med det samme';

  @override
  String get autoLockAfterOneMinute => 'Efter 1 minut';

  @override
  String get autoLockAfterFiveMinutes => 'Efter 5 minutter';

  @override
  String get changePinEnterCurrent => 'Indtast din nuværende PIN-kode';

  @override
  String get changePinCreateNew => 'Opret en 6-cifret PIN-kode';

  @override
  String get changePinConfirmNew => 'Bekræft din 6-cifrede PIN-kode';

  @override
  String get settingsCustomElectrumNode => 'Brugerdefineret Bitcoin-server';

  @override
  String get maximumClaimFee => 'Maks. indløsningsgebyr';

  @override
  String get maximumClaimFeeExplanation =>
      'Angiv det højeste beløb i sats, denne indløsning må koste. Det er en gebyrgrænse, ikke en bekræftelseshastighed. Hvis det krævede gebyr er højere, stopper indløsningen.';

  @override
  String get depositActionWalletChanged =>
      'Tegnebogen er skiftet. Åbn indbetalingen igen for at fortsætte.';

  @override
  String get depositActionBusy =>
      'Denne indbetaling har allerede en handling i gang.';

  @override
  String get depositActionWalletUnavailable =>
      'Tegnebogen er ikke klar. Lås appen op, vent et øjeblik, og prøv igen.';

  @override
  String get depositActionInvalidDeposit =>
      'Denne indbetaling kunne ikke læses. Opdater, og prøv igen.';

  @override
  String get depositActionImmature =>
      'Denne indbetaling venter stadig på bekræftelser.';

  @override
  String get depositActionRefundInProgress =>
      'Denne indbetaling har allerede en refundering i gang.';

  @override
  String get depositActionInvalidFee =>
      'Det maksimale indløsningsgebyr skal være over nul og mindre end indbetalingen.';

  @override
  String get depositAlreadyReceived =>
      'Denne indbetaling er allerede modtaget. Opdaterer din saldo.';

  @override
  String get depositNoLongerPending =>
      'Denne indbetaling afventer ikke længere. Opdaterer dens status.';

  @override
  String claimFeeLastQuote(String sats) {
    return 'Foreslået ud fra den seneste pris på $sats sats plus lidt ekstra margin.';
  }

  @override
  String claimFeeQuoteExceedsDeposit(String sats) {
    return 'Den seneste indløsningspris var $sats sats, hvilket ville opbruge denne indbetaling. Du kan vente på lavere gebyrer eller refundere den.';
  }

  @override
  String get depositClaimStatusUnknown =>
      'Din indløsning er muligvis indsendt. Tjekker indbetalingens status.';

  @override
  String get confirmationBitcoinSent => 'Bitcoin sendt';

  @override
  String confirmationSentToRecipient(String recipient) {
    return 'Til $recipient';
  }

  @override
  String get confirmationWalletBackedUp => 'Backup af tegnebog taget';

  @override
  String get confirmationPinUpdated => 'PIN-kode opdateret';

  @override
  String get confirmationWalletRecovered => 'Tegnebog gendannet';

  @override
  String confirmationSentToWallet(String walletName) {
    return 'Sendt til $walletName';
  }

  @override
  String confirmationMovedToWallet(String walletName) {
    return 'Flyttet til $walletName';
  }

  @override
  String confirmationSwappedToWallet(String walletName) {
    return 'Byttet til $walletName';
  }

  @override
  String get confirmationOrderFilled => 'Ordre udført';

  @override
  String get confirmationWinningsClaimed => 'Gevinst indløst';

  @override
  String get guardQuoteRejected =>
      'Vi kunne ikke bekræfte denne overførsel, så intet blev sendt. Prøv igen.';

  @override
  String get guardAmountTooSmall =>
      'Denne overførsel ville miste for meget til gebyrer, så intet blev sendt. Prøv et større beløb.';

  @override
  String get guardQuoteExpired =>
      'Denne pris er udløbet. Tjek det opdaterede beløb, og bekræft igen.';

  @override
  String get guardDepositTermsRejected =>
      'Indbetalinger til Investering er ikke tilgængelige lige nu. Intet blev sendt.';

  @override
  String get guardWithdrawDestinationRejected =>
      'Denne udbetalingsadresse kunne ikke bekræftes, så intet blev hævet.';

  @override
  String get investingAccountNotReady =>
      'Din Investering-konto er ikke klar endnu. Åbn Investering én gang, og prøv igen.';

  @override
  String get invalidRecipientNothingSent =>
      'Ugyldig modtageradresse. Intet blev sendt.';

  @override
  String get walletSessionUnavailable =>
      'Vi kunne ikke bekræfte din tegnebog lige nu, så intet blev sendt. Prøv igen om lidt.';

  @override
  String get ledgerErrorLocked =>
      'Din Ledger er låst. Lås den op, og prøv igen.';

  @override
  String ledgerErrorOpenApp(String app) {
    return 'Åbn $app-appen på din Ledger, og prøv igen.';
  }

  @override
  String ledgerErrorInstallApp(String app) {
    return 'Installer $app-appen på din Ledger med Ledger Live.';
  }

  @override
  String ledgerErrorUpdateApp(String app) {
    return 'Opdater $app-appen på din Ledger med Ledger Live.';
  }

  @override
  String get ledgerErrorRejected =>
      'Du afviste anmodningen på din Ledger. Intet blev sendt.';

  @override
  String get ledgerErrorDataRejected =>
      'Din Ledger afviste disse data. Tjek tegnebogens adressetype eller appindstillingerne på din Ledger.';

  @override
  String get ledgerErrorPayloadTooLarge =>
      'Denne anmodning er for stor til din Ledger.';

  @override
  String get ledgerErrorDisconnected =>
      'Din Ledger mistede forbindelsen før godkendelse. Intet blev sendt.';

  @override
  String get ledgerErrorWrongDevice =>
      'Denne Ledger passer ikke til denne konto.';

  @override
  String get ledgerErrorWrongSigner =>
      'Signaturen fra din Ledger passer ikke til denne konto. Intet blev sendt.';

  @override
  String get ledgerErrorTimeout => 'Din Ledger svarede ikke i tide. Prøv igen.';

  @override
  String get ledgerErrorBusy =>
      'Din Ledger er stadig i gang med en anden anmodning. Gør den færdig først.';

  @override
  String get ledgerErrorPermission =>
      'Giv Kute adgang til Bluetooth i Indstillinger for at forbinde din Ledger.';

  @override
  String get ledgerErrorUnknown => 'Noget gik galt med din Ledger. Prøv igen.';

  @override
  String ledgerErrorUnknownCode(String code) {
    return 'Noget gik galt med din Ledger (kode $code). Prøv igen.';
  }

  @override
  String get ledgerTransportLabel => 'Forbind med';

  @override
  String get ledgerMakeSureUnlockedUsb =>
      'Sørg for, at din Ledger er låst op og forbundet med et USB-kabel.';

  @override
  String get ledgerVenueIconsLabel => 'Virker med Hyperliquid og Polymarket';

  @override
  String get ledgerConnectTitle => 'Forbind Ledger';

  @override
  String get ledgerTabBitcoin => 'Bitcoin';

  @override
  String get ledgerTabInvesting => 'Investering';

  @override
  String get ledgerTabInvestingSemantics => 'Investering, Hyperliquid';

  @override
  String get ledgerTabPredictions => 'Forudsigelser';

  @override
  String get ledgerTabPredictionsSemantics => 'Forudsigelser, Polymarket';

  @override
  String get ledgerEnableInvestingTitle => 'Brug denne Ledger til investering';

  @override
  String get ledgerPartialLoad => 'Nogle saldi kunne ikke indlæses';

  @override
  String get ledgerRetry => 'Prøv igen';

  @override
  String get ledgerBalanceUnavailable => 'Ikke tilgængelig';

  @override
  String get ledgerInvestCta => 'Forbind Ledger for at investere';

  @override
  String get ledgerSetupTurnOnCta => 'Slå investering til';

  @override
  String get ledgerSetupTurnedOnTitle => 'Investering slået til';

  @override
  String get ledgerSetupBodyPlain =>
      'Din Ledger kan også rumme dine Investering- og Forudsigelser-konti. Bekræft én gang på enheden. Derefter kræver hver investering og forudsigelse din godkendelse der.';

  @override
  String get ledgerSetupStepCheck => 'Tjek denne Ledger';

  @override
  String get ledgerSetupStepConfirm => 'Bekræft på Ledger';

  @override
  String get ledgerEnableInvestingBodyPlain =>
      'Bekræft én gang på din Ledger for at se Investering og Forudsigelser her. Hver handling kræver stadig din godkendelse på enheden.';

  @override
  String get ledgerTurnOnInvestingFirst =>
      'Slå først investering til for denne Ledger.';

  @override
  String get ledgerTransferSubtitlePlain =>
      'Flyt penge mellem kontanter og din investeringssaldo.';

  @override
  String get ledgerTransferToInvesting => 'Til investeringssaldo';

  @override
  String get ledgerTransferToCash => 'Til kontanter';

  @override
  String get ledgerHlCash => 'Kontanter';

  @override
  String get ledgerHlInvestingBalance => 'Investeringssaldo';

  @override
  String get ledgerActivityMergedShares => 'Sammenlagte andele';

  @override
  String get ledgerActivitySplitShares => 'Opdelte andele';

  @override
  String get ledgerFeeFree => 'Gratis';

  @override
  String get ledgerFeeRelayerNote =>
      'Kutes relayer betaler Polygon-netværksgebyret. Intet trækkes fra dette beløb.';

  @override
  String get ledgerHowThisWorks => 'Sådan virker det';

  @override
  String get ledgerFundIntroLine =>
      'Du godkender to gange på din Ledger. Midlerne er klar, når netværket har bekræftet, normalt inden for en time.';

  @override
  String get ledgerPmFundIntroLine =>
      'Du godkender to gange på din Ledger nu og én gang mere, når dine bitcoin ankommer.';

  @override
  String get ledgerWithdrawIntroLine =>
      'Du bekræfter modtageadressen og udbetalingen på din Ledger. Bitcoin ankommer, når netværket har bekræftet.';

  @override
  String get ledgerWithdrawExplainSteps =>
      'Bekræft din Bitcoin-modtageadresse og udbetalingen på din Ledger. Det kan kræve én bekræftelse mere at flytte penge ud af din investeringssaldo.';

  @override
  String get ledgerFundArrivalPlain =>
      'Bitcoin ankommer til din Ledger, når netværket har bekræftet.';

  @override
  String get ledgerFundExplainCashSeparate =>
      'Pengene lander som kontanter på din Investering-konto. At flytte dem til din investeringssaldo er et separat trin.';

  @override
  String get ledgerArrivesAfterNetwork =>
      'Ankommer, når netværket har bekræftet.';

  @override
  String get ledgerSubmitPendingPlain =>
      'Sendt. Vi er stadig ved at bekræfte den.';

  @override
  String get ledgerFundReviewProvider => 'Udbyder';

  @override
  String get ledgerPmFundGasTitlePlain => 'Netværksgebyrer er dækket';

  @override
  String get ledgerPmFundGasBodyPlain =>
      'Kute betaler netværksgebyret for dette trin. Omregningsgebyret vises i prisen, før du godkender.';

  @override
  String get ledgerPmFundSheetGasPlain =>
      'Kute betaler netværksgebyret for dette trin.';

  @override
  String get ledgerPmWithdrawArrivalBodyPlain =>
      'Bitcoin ankommer, når netværket har bekræftet. Det kan tage op til en time.';

  @override
  String get ledgerWithdrawSentPlain =>
      'Sendt. Ankommer, når netværket har bekræftet.';

  @override
  String ledgerFailureCodeDetail(String code) {
    return 'Ledger-kode $code';
  }

  @override
  String get ledgerAdvancedTitle => 'Avanceret';

  @override
  String get ledgerActivityEmpty => 'Ingen aktivitet endnu';

  @override
  String get ledgerSetupStepSave => 'Gem kontoen';

  @override
  String get ledgerSetupCompareAddress =>
      'Sammenlign denne adresse med den på din Ledgers skærm. Godkend kun på enheden, hvis de matcher.';

  @override
  String get ledgerSetupWhyBothApps =>
      'Bitcoin-tjekket før og efter bekræfter, at den samme Ledger og passphrase rummer begge konti.';

  @override
  String get ledgerFundBalanceLabel => 'Saldo';

  @override
  String get ledgerPositionsTitle => 'Positioner';

  @override
  String get ledgerInvestingEmpty => 'Ingen investeringer endnu';

  @override
  String get ledgerSideBuy => 'Køb';

  @override
  String get ledgerSideSell => 'Sælg';

  @override
  String ledgerOrderSummary(String side, String size, String price) {
    return '$side $size til $price';
  }

  @override
  String get ledgerClaimCta => 'Forbind Ledger for at indløse';

  @override
  String get ledgerSellCta => 'Forbind Ledger for at sælge';

  @override
  String get ledgerPmLegacyReadOnly =>
      'Denne Forudsigelser-konto understøttes ikke i Kute endnu. Du kan se den her, men ikke handle med den.';

  @override
  String get ledgerPmClaimable => 'Klar til indløsning';

  @override
  String get polyAwaitingResult => 'Afsluttet · Resultat om få minutter';

  @override
  String get polyAwaitingWon => 'Du vandt';

  @override
  String get polyAwaitingLost => 'Afsluttet · Tabt';

  @override
  String get polyAwaitingResultSoon => 'Afsluttet · Venter på resultatet';

  @override
  String get polyAwaitingWonSoon => 'Du vandt';

  @override
  String polyAwaitingResultInMinutes(int minutes) {
    return 'Afsluttet · Resultat om ca. $minutes min';
  }

  @override
  String polyAwaitingResultInHours(int hours) {
    return 'Afsluttet · Resultat om ca. $hours t';
  }

  @override
  String get polyAwaitingResultUnderMinute =>
      'Afsluttet · Resultat om under et minut';

  @override
  String polyAwaitingWonInMinutes(int minutes) {
    return 'Du vandt · Klar til indløsning om ca. $minutes min';
  }

  @override
  String polyAwaitingWonInHours(int hours) {
    return 'Du vandt · Klar til indløsning om ca. $hours t';
  }

  @override
  String get polyAwaitingWonUnderMinute =>
      'Du vandt · Klar til indløsning om under et minut';

  @override
  String get ledgerSetupTitle => 'Investér med din Ledger';

  @override
  String get ledgerSetupTryAgainCta => 'Prøv igen';

  @override
  String get ledgerSetupBitcoinOnlyCta => 'Behold kun Bitcoin';

  @override
  String get ledgerSetupStepConnecting => 'Forbinder til din Ledger';

  @override
  String get ledgerSetupStepOpenBitcoinApp => 'Åbn Bitcoin-appen på din Ledger';

  @override
  String get ledgerSetupStepCheckingAccount => 'Tjekker konto';

  @override
  String get ledgerSetupStepOpenEthereumApp =>
      'Åbn Ethereum-appen på din Ledger';

  @override
  String get ledgerSetupStepApproveAddress =>
      'Tjek adressen på din Ledger, og godkend';

  @override
  String get ledgerSetupStepSaving => 'Gemmer';

  @override
  String get ledgerAppAuthReason =>
      'Bekræft, at det er dig, for at godkende med din Ledger';

  @override
  String get ledgerApprovalConnectTitle => 'Forbind din Ledger';

  @override
  String get ledgerApprovalConnectBody =>
      'Vælg, hvordan din Ledger forbindes til denne telefon.';

  @override
  String get ledgerApprovalBluetooth => 'Bluetooth';

  @override
  String get ledgerApprovalUsb => 'USB-kabel';

  @override
  String get ledgerApprovalScanningTitle => 'Leder efter din Ledger';

  @override
  String get ledgerApprovalScanningBody =>
      'Tænd din Ledger, lås den op, og hold den tæt på din telefon.';

  @override
  String get ledgerApprovalNoDevices => 'Ingen Ledger fundet endnu';

  @override
  String get ledgerApprovalScanAgain => 'Søg igen';

  @override
  String get ledgerApprovalConnectingTitle => 'Forbinder';

  @override
  String get ledgerApprovalConnectingBody =>
      'Hold din Ledger låst op og i nærheden.';

  @override
  String get ledgerUnlockStep => 'Lås din Ledger op';

  @override
  String get ledgerUnlockStepBody =>
      'Indtast din PIN-kode på Ledger, og tryk derefter på Prøv igen.';

  @override
  String get ledgerOpenAppStep => 'Åbn Ethereum-appen på din Ledger';

  @override
  String get ledgerOpenAppStepBody =>
      'Bekræft på din Ledger, hvis den beder om at åbne appen.';

  @override
  String get ledgerOpenAppRetryBody =>
      'Åbn Ethereum-appen på din Ledger, og tryk derefter på Prøv igen.';

  @override
  String get ledgerInstallAppStep =>
      'Installer Ethereum-appen på din Ledger med Ledger Live';

  @override
  String get ledgerUpdateAppStep =>
      'Opdater Ethereum-appen på din Ledger med Ledger Live';

  @override
  String get ledgerAppStoreRetryBody =>
      'Når det er gjort, så tryk på Prøv igen.';

  @override
  String get ledgerCheckingAccountStep => 'Tjekker konto';

  @override
  String get ledgerCheckingAccountBody =>
      'Sikrer, at denne Ledger passer til denne konto.';

  @override
  String get ledgerReviewTitle => 'Gennemse';

  @override
  String get ledgerReviewBody =>
      'Tjek oplysningerne. Intet sker, før du godkender på din Ledger.';

  @override
  String get ledgerReadableNote =>
      'Din Ledger viser disse oplysninger. Tjek, at de matcher, før du godkender.';

  @override
  String get ledgerOpaqueNote =>
      'Din Ledger viser en kode, ikke oplysningerne. Tjek oplysningerne her, før du godkender.';

  @override
  String get ledgerApproveStep => 'Godkend på Ledger';

  @override
  String get ledgerApproveStepBody =>
      'Tjek anmodningen på din Ledger, og godkend den der.';

  @override
  String get ledgerSubmittingStep => 'Indsender';

  @override
  String get ledgerSubmittingBody =>
      'Din Ledger har godkendt. Sender anmodningen nu.';

  @override
  String get ledgerPendingStatus => 'Indsendt. Venter på bekræftelse.';

  @override
  String get ledgerPendingBody =>
      'Du kan lukke dette. Vi bliver ved med at tjekke og sender den aldrig to gange.';

  @override
  String get ledgerCheckStatus => 'Tjek status';

  @override
  String get ledgerApprovalFailedTitle => 'Ikke gennemført';

  @override
  String get ledgerApproveAgain => 'Godkend igen';

  @override
  String get ledgerApprovalClose => 'Luk';

  @override
  String get ledgerRejectedAfterSignature =>
      'Du afviste en anmodning på din Ledger. Tjek din aktivitet, før du prøver igen.';

  @override
  String get ledgerDisconnectedAfterSignature =>
      'Din Ledger mistede forbindelsen efter godkendelse. Tjek din aktivitet, før du prøver igen.';

  @override
  String get ledgerErrorCheckActivity =>
      'Noget gik galt, efter din Ledger godkendte. Tjek din aktivitet, før du prøver igen.';

  @override
  String get ledgerErrorAppAuthDeclined =>
      'Bekræft, at det er dig, for at fortsætte.';

  @override
  String get ledgerErrorActionBlocked =>
      'Denne handling er ikke tilgængelig for Ledger-konti endnu.';

  @override
  String get ledgerErrorGeoBlocked =>
      'Investering er begrænset i den region, din internetforbindelse ser ud til at være i. Hvis det ikke er der, du er, så tjek dine VPN-indstillinger.';

  @override
  String get ledgerErrorTradingDisabled =>
      'Investering er midlertidigt utilgængelig. Prøv igen senere.';

  @override
  String get ledgerErrorAccountUnsupported =>
      'Denne Forudsigelser-konto understøttes ikke i Kute endnu.';

  @override
  String get ledgerErrorDetailsChanged =>
      'Oplysningerne er ændret. Gennemse igen, før du godkender.';

  @override
  String get ledgerErrorNonceRejected =>
      'Anmodningen udløb, før den blev accepteret. Godkend igen for at prøve igen.';

  @override
  String get ledgerErrorVenueRejected =>
      'Anmodningen blev ikke accepteret. Intet er ændret på din konto.';

  @override
  String get ledgerPriceUnavailable => 'Pris ikke tilgængelig';

  @override
  String ledgerAvailableAmount(String amount) {
    return 'Tilgængelig: $amount';
  }

  @override
  String get ledgerSummaryAction => 'Handling';

  @override
  String get ledgerSummaryAmount => 'Beløb';

  @override
  String get ledgerSummaryMarket => 'Marked';

  @override
  String get ledgerSummaryOutcome => 'Udfald';

  @override
  String get ledgerSummaryShares => 'Andele';

  @override
  String get ledgerSummaryMinProceeds => 'Du modtager mindst';

  @override
  String get ledgerSummaryDestination => 'Destination';

  @override
  String get ledgerSummaryFrom => 'Fra';

  @override
  String get ledgerSummaryTo => 'Til';

  @override
  String get ledgerSummarySide => 'Side';

  @override
  String get ledgerSummarySize => 'Størrelse';

  @override
  String get ledgerSummaryLeverage => 'Gearing';

  @override
  String get ledgerSummaryPriceType => 'Pris';

  @override
  String get ledgerSummaryLimitPrice => 'Dårligste pris';

  @override
  String get ledgerSummaryFeeRate => 'Gebyrsats';

  @override
  String get ledgerSummaryBuilder => 'Gebyrmodtager';

  @override
  String get ledgerSellSlippageNote =>
      'Sælger nu til den bedste tilgængelige pris, højst 5 % under det aktuelle bud.';

  @override
  String get ledgerSellTooSmall => 'Dette beløb er for lille til at sælge.';

  @override
  String get ledgerSold => 'Solgt';

  @override
  String get ledgerClaimTitle => 'Indløs gevinst';

  @override
  String get ledgerClaimSubtitle => 'Hver indløsning godkendes på din Ledger.';

  @override
  String get ledgerClaimOneAtATime =>
      'Indløsninger godkendes ét marked ad gangen.';

  @override
  String get ledgerClaimNotReady =>
      'Dette resultat er ikke endeligt endnu. Prøv igen senere.';

  @override
  String get ledgerClaimRowSubmitted => 'Indsendt';

  @override
  String get ledgerClaimRowPending => 'Venter';

  @override
  String get ledgerClaimSubmitted =>
      'Indløsning indsendt. Midlerne ankommer, når netværket har bekræftet.';

  @override
  String get ledgerWithdrawTitle => 'Hæv til Bitcoin';

  @override
  String get ledgerWithdrawSubtitle =>
      'Sender dine kontanter fra Forudsigelser til din Ledger Bitcoin-konto.';

  @override
  String get ledgerWithdrawDestination => 'Din Ledger Bitcoin-konto';

  @override
  String get ledgerWithdrawCta => 'Forbind Ledger for at hæve';

  @override
  String get ledgerWithdrawUnwrapFirst =>
      'Gør først disse midler klar til udbetaling. Det er en separat godkendelse på din Ledger.';

  @override
  String get ledgerWithdrawUnwrapCta => 'Gør midler klar til udbetaling';

  @override
  String get ledgerWithdrawNotEnough =>
      'Der er ikke nok kontanter på denne konto til dette beløb.';

  @override
  String get ledgerUnwrapSummary => 'Gør midler klar til udbetaling';

  @override
  String get ledgerUnwrapDone => 'Midlerne er klar til udbetaling';

  @override
  String get ledgerTransferTitle => 'Flyt midler';

  @override
  String get ledgerMoveCta => 'Forbind Ledger for at flytte';

  @override
  String get ledgerTransferDone => 'Midler flyttet';

  @override
  String get ledgerOpaqueActionsUnavailable =>
      'Investering med en Ledger er ikke tilgængelig endnu. Din Ledger ville vise en kode i stedet for oplysningerne, så vi holder det slået fra indtil videre.';

  @override
  String get depositToTrade => 'Indbetal for at investere';

  @override
  String get depositToPredict => 'Indbetal for at forudsige';

  @override
  String slipDepositIncoming(String amount) {
    return 'Indbetaling på vej · $amount';
  }

  @override
  String get slipDepositIncomingNote =>
      'Dine penge er på vej. Knappen låses op, når de er fremme.';

  @override
  String get slipOtherOrderPlacingNote =>
      'Din anden ordre er ved at blive placeret. Du kan placere denne, når den er færdig.';

  @override
  String get betOtherPredictionPlacingNote =>
      'Din anden forudsigelse er ved at blive placeret. Du kan placere denne, når den er færdig.';

  @override
  String get slipDepositAddMore => 'Tilføj mere';

  @override
  String get slipDepositFailedNote =>
      'Din indbetaling gik ikke igennem. Du kan indbetale igen.';

  @override
  String get ledgerOrderStepsNote =>
      'Din Ledger kan bede om op til tre godkendelser: en engangsgodkendelse af gebyr, gearingen og ordren.';

  @override
  String get ledgerOrderMarketPrice => 'Marked';

  @override
  String get ledgerOrderTooSmall =>
      'Dette beløb er under den mindste ordrestørrelse.';

  @override
  String get ledgerOrderFilled => 'Udført';

  @override
  String get ledgerOrderPlaced => 'Ordre afgivet';

  @override
  String get ledgerOrderCancelled => 'Ordre annulleret';

  @override
  String get ledgerCancelOrderSummary => 'Annuller ordre';

  @override
  String get ledgerCancelOrderCta => 'Forbind Ledger for at annullere';

  @override
  String get ledgerVerifyAddressTitle => 'Tjek adressen på din Ledger';

  @override
  String ledgerVerifyAddressSubtitle(String name) {
    return 'Dine bitcoin sendes til denne adresse på $name. Godkend kun på din Ledger, hvis den viser den samme adresse.';
  }

  @override
  String get ledgerVerifyAddressLabel => 'Leveringsadresse';

  @override
  String get ledgerVerifyAddressButton => 'Bekræft på Ledger';

  @override
  String get ledgerVerifyAddressWaiting =>
      'Tjek din Ledger. Godkend kun, hvis adressen matcher.';

  @override
  String get ledgerVerifyAddressMismatch =>
      'Adressen på din Ledger matcher ikke. Intet blev købt.';

  @override
  String get ledgerVerifyAddressUnavailable =>
      'Denne Ledger-konto kan ikke vise sin adresse. Intet blev købt.';

  @override
  String get ledgerCashAppAddressNotVerified =>
      'Bekræft adressen på din Ledger for at købe med Cash App.';

  @override
  String get routeUnavailableNothingSent =>
      'Denne overførsel er ikke tilgængelig lige nu. Intet blev sendt.';

  @override
  String routeAmountTooSmall(String minimum) {
    return 'Minimum for denne overførsel er $minimum.';
  }

  @override
  String routeAmountTooLarge(String maximum) {
    return 'Maksimum for denne overførsel er $maximum.';
  }

  @override
  String get routeAmountTooSmallGeneric =>
      'Dette beløb er under minimum for denne overførsel.';

  @override
  String get routeAmountTooLargeGeneric =>
      'Dette beløb er over maksimum for denne overførsel.';

  @override
  String get routeAmountLiquidity =>
      'Dette beløb er mere, end ruten kan klare lige nu. Prøv et mindre beløb.';

  @override
  String get settlementExpiredNothingSent =>
      'Denne pris udløb, før noget blev sendt. Intet har forladt din konto.';

  @override
  String get settlementLedgerExpiredDuringApproval =>
      'Prisen udløb, mens du godkendte på din Ledger. Intet blev sendt. Gennemse den nye pris, og godkend igen.';

  @override
  String get settlementRegistering => 'Sendt. Registrerer din overførsel.';

  @override
  String get settlementFundingUnknownBody =>
      'Vi kunne ikke bekræfte, om din overførsel er sendt. Vi tjekker og sender den ikke igen.';

  @override
  String get withdrawalStillSettlingBody =>
      'Din udbetaling er sendt og er stadig ved at blive afregnet. Vi følger den og sender den ikke igen.';

  @override
  String get withdrawalEarlierStillSettlingBody =>
      'En tidligere udbetaling er stadig ved at blive afregnet, så intet nyt blev sendt. Prøv igen, når den er færdig.';

  @override
  String get settlementBlockedPending =>
      'En tidligere overførsel på denne rute bliver stadig tjekket. Prøv igen, når den er afklaret.';

  @override
  String get settlementQuoteChangedConfirmAgain =>
      'Prisen ændrede sig, før noget blev sendt. Intet har forladt din konto. Bekræft igen for at fortsætte.';

  @override
  String get ledgerFundInvestingTitle => 'Tilføj Bitcoin til Investering';

  @override
  String get ledgerFundInvestingSubtitle => 'Fra din Ledger';

  @override
  String ledgerFundExplainConfirmations(int count) {
    return 'Din Ledger beder dig bekræfte $count gange: først refunderingsadressen, derefter Bitcoin-transaktionen.';
  }

  @override
  String get ledgerFundExplainUnavailable =>
      'Midlerne kan ikke bruges, før Bitcoin-netværket har bekræftet transaktionen. Det kan tage en time eller mere.';

  @override
  String get ledgerFundAmountLabel => 'Beløb at sende';

  @override
  String get ledgerFundConnectCta => 'Forbind Ledger for at investere';

  @override
  String get ledgerFundApproveCta => 'Godkend på Ledger';

  @override
  String get ledgerFundStepConnect =>
      'Forbind din Ledger, og åbn Bitcoin-appen';

  @override
  String get ledgerFundStepConfirmRefund =>
      'Tjek refunderingsadressen på din Ledger, og godkend den';

  @override
  String get ledgerFundStepQuote => 'Henter en pris';

  @override
  String get ledgerFundStepPrepare => 'Forbereder transaktionen';

  @override
  String get ledgerFundStepSign =>
      'Tjek beløbet og adressen på din Ledger, og godkend';

  @override
  String get ledgerFundStepBroadcast => 'Sender til Bitcoin-netværket';

  @override
  String get ledgerFundReviewRefund => 'Refunderingsadresse';

  @override
  String get ledgerFundReviewExpires => 'Prisen gælder i';

  @override
  String ledgerFundReviewSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get ledgerFundReviewDeviceNote =>
      'Tjek, at adressen og beløbet på din Ledger matcher denne skærm, før du godkender.';

  @override
  String get ledgerFundSentMessage => 'Bitcoin sendt';

  @override
  String get ledgerFundSentDetail => 'Venter på bekræftelser.';

  @override
  String get ledgerFundInvalidAmount => 'Indtast et gyldigt beløb.';

  @override
  String get ledgerFundGenericError =>
      'Noget gik galt. Intet blev sendt. Prøv igen.';

  @override
  String get ledgerFundQuoteFailed =>
      'Vi kunne ikke hente en pris. Intet blev sendt. Prøv igen.';

  @override
  String get ledgerFundBuildFailed =>
      'Vi kunne ikke forberede denne transaktion. Intet blev sendt.';

  @override
  String get ledgerFundSignedTxMismatch =>
      'Den signerede transaktion matcher ikke det, du gennemgik. Intet blev sendt.';

  @override
  String get ledgerFundAddressMismatch =>
      'Adressen på din Ledger passer ikke til denne konto. Intet blev sendt.';

  @override
  String get ledgerFundFingerprintMissing =>
      'Importer denne Ledger igen, før du flytter midler med den.';

  @override
  String get ledgerFundRouteUnavailable =>
      'Denne overførsel er ikke tilgængelig lige nu. Intet blev sendt.';

  @override
  String get ledgerFundOutcomeUnknown =>
      'Vi kunne ikke bekræfte, om dette blev sendt. Tjek din Ledger-konto, før du prøver igen.';

  @override
  String get ledgerWithdrawInvestingTitle => 'Hæv til Ledger Bitcoin';

  @override
  String get ledgerWithdrawNotAvailableYet =>
      'Udbetalinger til din Ledger er ikke tilgængelige endnu.';

  @override
  String get ledgerWithdrawAmountLabel => 'Beløb at hæve';

  @override
  String get ledgerWithdrawBalanceUnavailable =>
      'Din saldo kunne ikke indlæses.';

  @override
  String get ledgerWithdrawExceedsAvailable =>
      'Det er mere, end du har til rådighed.';

  @override
  String get ledgerWithdrawConnectCta => 'Forbind Ledger for at hæve';

  @override
  String get ledgerWithdrawStepConfirmRecipient =>
      'Tjek modtageadressen på din Ledger, og godkend den';

  @override
  String get ledgerWithdrawStepSend => 'Godkend overførslen på din Ledger';

  @override
  String get ledgerWithdrawReviewSend => 'Du hæver';

  @override
  String get ledgerWithdrawReviewReceive => 'Du modtager ca.';

  @override
  String get ledgerWithdrawReviewTo => 'Til din Ledger';

  @override
  String get ledgerWithdrawSentMessage => 'Udbetaling sendt';

  @override
  String get ledgerPmFundExplainerTitle => 'Tilføj bitcoin til Forudsigelser';

  @override
  String get ledgerPmFundExplainerSubtitle =>
      'Før du starter: sådan virker det med din Ledger.';

  @override
  String ledgerPmFundApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkendelser på din Ledger',
      one: '1 godkendelse på din Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmFundApprovalsBody =>
      'Først godkender du bitcoin-transaktionen. Når den er ankommet, godkender du én gang mere for at gøre midlerne tilgængelige.';

  @override
  String get ledgerPmFundConfirmationsTitle => 'Bitcoin kræver bekræftelser';

  @override
  String get ledgerPmFundConfirmationsBody =>
      'Dine bitcoin ankommer, når netværket har bekræftet dem. Det tager normalt 10 til 60 minutter.';

  @override
  String get ledgerPmFundUnavailableTitle =>
      'Midlerne kan ikke bruges med det samme';

  @override
  String get ledgerPmFundUnavailableBody =>
      'Indtil du gør dem tilgængelige på din Ledger, kan midlerne ikke bruges til forudsigelser.';

  @override
  String get ledgerPmDeployConfirmLabel => 'Opret min Forudsigelser-konto';

  @override
  String get ledgerPmDeployConfirmBody =>
      'Denne Ledger har ingen Forudsigelser-konto endnu. Kute opretter en, der er knyttet til din Ledger. Der kræves ingen godkendelse eller gebyr.';

  @override
  String get ledgerPmDeployConfirmHint =>
      'Sæt flueben i feltet ovenfor for at fortsætte.';

  @override
  String get ledgerPmExplainerContinue => 'Fortsæt';

  @override
  String get ledgerPmWithdrawExplainerTitle => 'Hæv til din Ledger';

  @override
  String get ledgerPmWithdrawExplainerSubtitle =>
      'Dine tilgængelige kontanter omregnes til bitcoin og sendes til en Ledger-adresse, du bekræfter på enheden.';

  @override
  String get ledgerPmWithdrawUnavailable =>
      'Udbetalinger til din Ledger er ikke tilgængelige endnu.';

  @override
  String get ledgerPmWithdrawPositionsTitle =>
      'Åbne forudsigelser bliver, hvor de er';

  @override
  String get ledgerPmWithdrawPositionsBody =>
      'Kun tilgængelige kontanter kan hæves. Sælg eller indløs en forudsigelse først for at tage den med.';

  @override
  String ledgerPmWithdrawPositionsOpenBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du har $count åbne forudsigelser. De kan ikke hæves. Sælg eller indløs dem først.',
      one:
          'Du har 1 åben forudsigelse. Den kan ikke hæves. Sælg eller indløs den først.',
    );
    return '$_temp0';
  }

  @override
  String ledgerPmWithdrawApprovalsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkendelser på din Ledger',
      one: '1 godkendelse på din Ledger',
    );
    return '$_temp0';
  }

  @override
  String get ledgerPmWithdrawApprovalsBody =>
      'Hvis en del af dine kontanter er i brug til forudsigelser, godkender du først at frigive dem. Derefter godkender du overførslen.';

  @override
  String get ledgerPmWithdrawOpaqueTitle => 'Din Ledger viser en kode';

  @override
  String get ledgerPmWithdrawArrivalTitle => 'Ankommer efter bekræftelser';

  @override
  String get ledgerPmFundSentHeadline => 'Bitcoin sendt';

  @override
  String get ledgerPmFundSentDetail => 'Venter på bekræftelser.';

  @override
  String get ledgerPmFundsAvailableHeadline => 'Omregning indsendt';

  @override
  String get ledgerPmFundsAvailableDetail =>
      'Dine midler er tilgængelige, når netværket har bekræftet.';

  @override
  String get ledgerPmWithdrawSentHeadline => 'Udbetaling sendt';

  @override
  String get ledgerPmWithdrawSentDetail =>
      'Ankommer, når Orchestra og netværket har bekræftet.';

  @override
  String get ledgerPmFundSheetConfirmations =>
      'Din Ledger beder dig godkende to gange nu: refunderingsadressen og derefter bitcoin-transaktionen. Når dine bitcoin er ankommet, godkender du én gang mere for at gøre midlerne tilgængelige.';

  @override
  String get ledgerPmFundSheetUnavailable =>
      'Midlerne kan ikke bruges til forudsigelser, før dine bitcoin er bekræftet, og du har gjort dem tilgængelige.';

  @override
  String get ledgerPmFundSheetDeploy =>
      'Din Forudsigelser-konto oprettes først. Der kræves ingen godkendelse eller gebyr.';

  @override
  String get ledgerPmFundConnectCta => 'Forbind Ledger for at fortsætte';

  @override
  String get ledgerPmFundStepPlan => 'Tjekker din Forudsigelser-konto';

  @override
  String get ledgerPmFundStepQuote =>
      'Tjek refunderingsadressen på din Ledger, og godkend den. Derefter henter vi en pris.';

  @override
  String get ledgerPmFundReviewAccount => 'Forudsigelser-konto';

  @override
  String get ledgerPmFundReviewNextStep =>
      'Når dine bitcoin er ankommet, så gør midlerne tilgængelige i Forudsigelser med én Ledger-godkendelse mere.';

  @override
  String get ledgerPmFundErrorAccountUnsupported =>
      'Denne Forudsigelser-konto kan ikke modtage midler fra din Ledger. Intet blev sendt.';

  @override
  String get ledgerPmFundErrorDeployNotConfirmed =>
      'Bekræft først oprettelsen af din Forudsigelser-konto. Intet blev sendt.';

  @override
  String get ledgerPmFundErrorAccountPending =>
      'Din Forudsigelser-konto er stadig ved at blive oprettet. Prøv igen om et minut. Intet blev sendt.';

  @override
  String get ledgerPmFundErrorAddressNotOwned =>
      'En adresse passede ikke til denne Ledger. Intet blev sendt.';

  @override
  String get ledgerPmFundErrorBalanceUnknown =>
      'Vi kunne ikke læse din Forudsigelser-konto. Intet blev sendt. Prøv igen.';

  @override
  String get ledgerPmMakeAvailableCta => 'Gør midler tilgængelige';

  @override
  String get ledgerPmMakeAvailableTitle => 'Gør midler tilgængelige';

  @override
  String get ledgerPmMakeAvailableSubtitle =>
      'Brug de ankomne midler til forudsigelser';

  @override
  String get ledgerPmMakeAvailableTabNote =>
      'Nogle midler er ankommet, men kan ikke bruges til forudsigelser endnu.';

  @override
  String get ledgerPmMakeAvailableBody =>
      'Dine bitcoin er ankommet til din Forudsigelser-konto. Ét trin mere omregner dem til de kontanter, forudsigelser bruger.';

  @override
  String get ledgerPmMakeAvailableApproval =>
      'Din Ledger beder dig godkende én gang. Den viser en kode, ikke oplysningerne, så tjek beløbet her først.';

  @override
  String get ledgerPmMakeAvailableAmountLabel => 'Beløb at gøre tilgængeligt';

  @override
  String get ledgerPmMakeAvailableNothing =>
      'Ingen ankomne midler venter på at blive gjort tilgængelige.';

  @override
  String get ledgerPmMakeAvailablePending =>
      'Vi tjekker stadig denne omregning. Du behøver ikke godkende den igen.';

  @override
  String get settlementOpenLedgerAccount => 'Åbn Ledger-konto';

  @override
  String get routePausedBody =>
      'Denne handling er sat på pause indtil videre. Dine saldi og ventende overførsler påvirkes ikke.';

  @override
  String get stepUpBiometricUnavailable =>
      'Face ID er ikke tilgængelig lige nu. Indtast din Kute-PIN-kode for at fortsætte.';

  @override
  String get stepUpBiometricUnavailableAndroid =>
      'Dit fingeraftryk er ikke tilgængeligt lige nu. Indtast din Kute-PIN-kode for at fortsætte.';

  @override
  String get stepUpBiometricChanged =>
      'Face ID er ændret på denne telefon. Indtast din Kute-PIN-kode for at fortsætte.';

  @override
  String get stepUpDetailsChanged =>
      'Beløbet, prisen eller destinationen ændrede sig, efter du bekræftede. Tjek oplysningerne, og bekræft igen.';

  @override
  String get stepUpReviewAgain => 'Gennemse igen';

  @override
  String stepUpReasonSend(String amount) {
    return 'Bekræft afsendelse af $amount';
  }

  @override
  String stepUpReasonBet(String amount) {
    return 'Bekræft en forudsigelse på $amount';
  }

  @override
  String get stepUpReasonSell => 'Bekræft salg af din position';

  @override
  String stepUpReasonOrder(String market) {
    return 'Bekræft din ordre på $market';
  }

  @override
  String stepUpReasonDeposit(String amount) {
    return 'Bekræft din indbetaling på $amount';
  }

  @override
  String stepUpReasonWithdraw(String amount) {
    return 'Bekræft din udbetaling på $amount';
  }

  @override
  String get stepUpReasonRevealSeed => 'Vis din gendannelsesfrase';

  @override
  String stepUpReasonSwitchWallet(String name) {
    return 'Skift til $name';
  }

  @override
  String get stepUpReasonRemoveWallet => 'Fjern denne tegnebog';

  @override
  String get stepUpReasonBiometrics => 'Skift biometrisk oplåsning';

  @override
  String get removeWalletNotBackedUpTitle =>
      'Der er ikke taget backup af denne tegnebog';

  @override
  String get removeWalletNotBackedUpBody =>
      'Hvis du fjerner den uden dine 12 ord, kan du ikke få den tilbage.';

  @override
  String get removeWalletBackUpFirst => 'Tag backup først';

  @override
  String get removeWalletAnyway => 'Fjern alligevel';

  @override
  String get pendingIntentExpired =>
      'Din ordre i kø er udløbet. Bekræft den igen for at afgive den.';

  @override
  String stepUpReasonBuilderOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bekræft dine $count porteføljeordrer',
      one: 'Bekræft din porteføljeordre',
    );
    return '$_temp0';
  }

  @override
  String get builderLegApprovalExpired =>
      'Din godkendelse er udløbet. Afgiv denne ordre igen.';

  @override
  String get stepUpApprovalExpired =>
      'Din godkendelse er udløbet. Bekræft igen for at fortsætte.';

  @override
  String get feeUiEstimatedFee => 'Estimeret gebyr';

  @override
  String get feeUiYouReceiveAtLeast => 'Du modtager mindst';

  @override
  String get feeUiShownBeforeYouConfirm => 'Vises, før du bekræfter';

  @override
  String get feeUiIncludedInTheAmountYouReceive =>
      'Indregnet i det beløb, du modtager';

  @override
  String get feeUiEstimateExactFeesShownBeforeYouConfirm =>
      'Estimat. De præcise gebyrer vises, før du bekræfter.';

  @override
  String get feeUiTakenFromTheAmountYouSend =>
      'Trækkes fra det beløb, du sender.';

  @override
  String feeUiKuteFeeWithRate(String rate) {
    return 'Kute-gebyr ($rate)';
  }

  @override
  String feeUiFriendDiscountIncluded(String discount) {
    return 'Inkluderer din vennerabat på $discount.';
  }

  @override
  String get feeUiUnavailable => 'Ikke tilgængelig';

  @override
  String get feeUiEnterAnAmount => 'Indtast et beløb';

  @override
  String get feeUiCalculating => 'Beregner…';

  @override
  String get feeUiUnavailableRetry => 'Ikke tilgængelig · Prøv igen';

  @override
  String get feeUiTotalUnavailable => 'Total ikke tilgængelig';

  @override
  String get feeUiExchangeFeeEstimate => 'Estimeret vekslingsgebyr';

  @override
  String get feeUiKuteFee => 'Kute-gebyr';

  @override
  String get feeUiPolymarketFee => 'Polymarket-gebyr';

  @override
  String get feeUiEstimatedProceedsAfterFees =>
      'Estimeret provenu efter gebyrer';

  @override
  String get feeUiConversionFeeEstimate => 'Estimeret omregningsgebyr';

  @override
  String get feeUiBridgeWithdrawalFee => 'Bridge-udbetalingsgebyr';

  @override
  String get feeUiNetworkFee => 'Netværksgebyr';

  @override
  String get feeUiBitcoinNetworkFee => 'Bitcoin-netværksgebyr';

  @override
  String get feeUiShownOnLedgerBeforeSigning => 'Vises på Ledger før signering';

  @override
  String get feeUiCoveredByRelayer => 'Dækket af relayer';

  @override
  String get feeUiPaidFee => 'Betalt gebyr';

  @override
  String get feeUiFeeRebate => 'Gebyrrabat';

  @override
  String get feeUiPaidTradingFee => 'Betalt handelsgebyr';

  @override
  String get feeUiNotReportedInActivity => 'Ikke angivet i aktivitet';

  @override
  String get feeUiProviderQuote => 'Udbyderens pris';

  @override
  String get feeUiEntryHistoryUnavailable => 'Købshistorik ikke tilgængelig';

  @override
  String get feeUiEntryCapitalUnavailable =>
      'Indskudt kapital ikke tilgængelig';

  @override
  String get feeUiAvailableAfterSelling => 'Tilgængelig efter salg';

  @override
  String get feeUiVsHoldingBitcoin => 'mod at holde Bitcoin';

  @override
  String get feeUiPositionVsHoldingBitcoin => 'Position mod at holde Bitcoin';

  @override
  String get feeUiEstimatedDailyBitcoinPricesBeforeFees =>
      'Estimeret · daglige Bitcoin-priser · før gebyrer';

  @override
  String get feeUiCurrentPositionDailyEntryBitcoinPricesBeforeFees =>
      'Nuværende position · daglige Bitcoin-købspriser · før gebyrer';

  @override
  String get feeUiAheadOfHoldingBitcoin => 'Foran at holde Bitcoin.';

  @override
  String get feeUiBehindHoldingBitcoin =>
      'Bagud i forhold til at holde Bitcoin.';

  @override
  String get feeUiIncludedInTheConversionNetworkFeesAndExchangeRateSpreadMayAlsoApply =>
      'Indregnet i omregningen. Netværksgebyrer og kursspread kan også gælde.';

  @override
  String get feeUiIfFilledAsATakerMakerFeesMayBeLower =>
      'Hvis udført som taker. Maker-gebyrer kan være lavere.';

  @override
  String get feeUiFinalFeeDependsOnTheFillPrice =>
      'Det endelige gebyr afhænger af udførelsesprisen.';

  @override
  String get feeUiOnFilledTradeValueFinalFeesMayVaryRebatesAreNotDeducted =>
      'Af den udførte handelsværdi. Endelige gebyrer kan variere. Rabatter fratrækkes ikke.';

  @override
  String get feeUiVenueFeeVariesByMarketKuteFeeShownBelow =>
      'Børsens gebyr varierer efter marked. Kute-gebyret vises nedenfor.';

  @override
  String get feeUiIncludesAnyKuteBuilderFee =>
      'Inkluderer et eventuelt Kute-builder-gebyr.';

  @override
  String get feeUiTransferFee => 'Overførselsgebyr';

  @override
  String get feeUiNotQuotedByVenue => 'Ikke oplyst af børsen';

  @override
  String get coinLabelHint => 'Giv den et navn';

  @override
  String get coinBlockHeight => 'Blokhøjde';

  @override
  String get coinsEmptyHint =>
      'Mønter vises her, når tegnebogen er synkroniseret.';

  @override
  String get coinLabelsLocal =>
      'Etiketter bliver på denne enhed. Din gendannelsesfrase gendanner dem ikke.';

  @override
  String get coinLabelInheritedHint =>
      'Lad feltet være tomt for at bruge transaktionens etiket.';

  @override
  String get coinLabelSaveFailed => 'Kunne ikke gemme etiketten. Prøv igen.';

  @override
  String get coinAddTransactionLabel => 'Giv transaktionen en etiket';

  @override
  String get coinTransactionLabel => 'Transaktionsetiket';

  @override
  String get coinDetails => 'Møntdetaljer';

  @override
  String get coinAddLabel => 'Giv mønten en etiket';

  @override
  String get coinLabel => 'Møntetiket';

  @override
  String get coinOutput => 'Output';

  @override
  String get coinSelection => 'Møntvalg';

  @override
  String get coinSelectionAutomatic => 'Automatisk';

  @override
  String get coinSelectionHelp =>
      'Vælg de mønter, der skal bruges. Lad alle være fravalgt for automatisk valg.';

  @override
  String get coinSelectionInsufficient =>
      'De valgte mønter skal dække betalingen og netværksgebyret.';

  @override
  String get feeUiAddFundsToContinue => 'Tilføj midler for at fortsætte';

  @override
  String get feeUiPriceUnavailable => 'Pris ikke tilgængelig';

  @override
  String get feeUiEstimateUnavailable => 'Estimat ikke tilgængeligt';

  @override
  String get feeUiVariesByMarket => 'Varierer efter marked';

  @override
  String get feeUiAvailableAfterAccountSetup =>
      'Tilgængelig efter kontoopsætning';

  @override
  String get feeUiChooseALargerAmount => 'Vælg et større beløb';

  @override
  String get feeUiShownInCashApp => 'Vises i Cash App';

  @override
  String get feeUiInsufficientBalance => 'Utilstrækkelig saldo';

  @override
  String get feeUiUpdatingBalance => 'Opdaterer saldo';

  @override
  String get feeUiBalanceUnavailable => 'Saldo ikke tilgængelig';

  @override
  String get walletImportedConfirmation => 'Tegnebog importeret';

  @override
  String get errorCopyGeneric => 'Noget gik galt. Prøv igen.';

  @override
  String get errorCopyOffline =>
      'Du ser ud til at være offline. Tjek din forbindelse, og prøv igen.';

  @override
  String get errorCopyTimeout => 'Det tog for lang tid. Prøv igen.';

  @override
  String get errorCopyLocked => 'Lås Kute op først, og prøv så igen.';

  @override
  String get errorCopyBusy =>
      'Din tegnebog synkroniserer stadig. Prøv igen om lidt.';

  @override
  String get errorCopyInsufficientFunds =>
      'Ikke nok midler til at dække dette beløb og netværksgebyret.';

  @override
  String get errorCopyInvalidInput =>
      'Tjek det, du har indtastet, og prøv igen.';

  @override
  String get sendAmountUnitTitle => 'Beløb i';

  @override
  String get sendAmountUnitSubtitle =>
      'Vælg den enhed, du vil indtaste beløbet i.';

  @override
  String get sendUnitSats => 'Bitcoin, i sats';

  @override
  String get sendUnitBtc => 'Bitcoin';

  @override
  String get currencyNameUsd => 'Amerikansk dollar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameBrl => 'Brasiliansk real';

  @override
  String get currencyNameGbp => 'Britisk pund';

  @override
  String get currencyNameChf => 'Schweizerfranc';

  @override
  String get chartToolTrendLine => 'Trendlinje';

  @override
  String get chartToolLevel => 'Vandret niveau';

  @override
  String get chartToolRay => 'Stråle';

  @override
  String get chartToolRectangle => 'Rektangel';

  @override
  String get chartToolFibonacci => 'Fibonacci-retracement';

  @override
  String get chartToolText => 'Tekstnote';

  @override
  String get chartToolHorizontalRay => 'Vandret stråle';

  @override
  String get chartToolVerticalLine => 'Lodret linje';

  @override
  String get chartToolExtendedLine => 'Forlænget linje';

  @override
  String get chartToolParallelChannel => 'Parallel kanal';

  @override
  String get chartToolLongPosition => 'Long-position';

  @override
  String get chartToolShortPosition => 'Short-position';

  @override
  String get chartToolPriceRange => 'Prisinterval';

  @override
  String get chartToolDateRange => 'Datointerval';

  @override
  String get chartToolDateAndPriceRange => 'Dato- og prisinterval';

  @override
  String get chartToolsButton => 'Værktøjer';

  @override
  String get chartStyleTitle => 'Grafstil';

  @override
  String get hlAdvancedChart => 'Avanceret graf';

  @override
  String get optionAdvancedChartSub => 'Tegninger og indikatorer';

  @override
  String get optionAboutMarketSub => 'Statistik og ordrebog';

  @override
  String get optionAddMarginSub => 'Længere fra likvidation';

  @override
  String get optionPositionDetailsSub => 'Størrelse, indgang og funding';

  @override
  String optionEndsOn(String date) {
    return 'Slutter $date';
  }

  @override
  String optionEndedOn(String date) {
    return 'Sluttede $date';
  }

  @override
  String get optionHowItResolves => 'Sådan afgøres det';

  @override
  String get optionViewMarketSub => 'Graf og odds';

  @override
  String get optionPredictionDetailsSub => 'Andele og betalt pris';

  @override
  String get optionProtectSellSub => 'Sælg til din pris';

  @override
  String get chartStyleCandles => 'Lys';

  @override
  String get chartStyleHollow => 'Hule lys';

  @override
  String get chartStyleBars => 'Søjler';

  @override
  String get chartStyleHeikinAshi => 'Heikin Ashi';

  @override
  String get chartStyleLine => 'Linje';

  @override
  String get chartStyleArea => 'Areal';

  @override
  String get chartStyleBaseline => 'Basislinje';

  @override
  String get chartToolGroupLines => 'Linjer';

  @override
  String get chartToolGroupShapes => 'Figurer';

  @override
  String get chartToolGroupPositions => 'Positioner';

  @override
  String get chartToolGroupMeasure => 'Mål';

  @override
  String get chartToolGroupNotes => 'Noter';

  @override
  String chartHintTapToPlace(String tool) {
    return 'Tryk på grafen for at placere: $tool';
  }

  @override
  String chartHintDragToPlace(String tool) {
    return 'Træk på grafen for at tegne: $tool';
  }

  @override
  String get chartHintAdjust =>
      'Træk i et håndtag for at justere, træk i linjen for at flytte den.';

  @override
  String get chartHintPickTool =>
      'Vælg et værktøj, eller tryk på en tegning for at redigere den.';

  @override
  String get chartMoveOrderTitle => 'Flyt ordre';

  @override
  String get chartMoveOrderCta => 'Flyt ordre';

  @override
  String chartOrderMoved(String price) {
    return 'Ordre flyttet til $price';
  }

  @override
  String get chartOrderMoveFailed =>
      'Ordren kunne ikke flyttes. Den er stadig, hvor den var.';

  @override
  String get chartUndo => 'Fortryd';

  @override
  String get chartRedo => 'Gentag';

  @override
  String get chartDelete => 'Slet tegning';

  @override
  String get chartMagnet => 'Fastgør til lyspriser';

  @override
  String get chartNoteHint => 'Tilføj en note til denne graf';

  @override
  String get chartEditNote => 'Rediger note';

  @override
  String get chartNeutralColor => 'Neutral farve';

  @override
  String get chartUpColor => 'Grøn';

  @override
  String get chartDownColor => 'Rød';

  @override
  String get chartHighlightColor => 'Rav';

  @override
  String get chartVolume => 'Volumen';

  @override
  String get chartLogScale => 'Logaritmisk skala';

  @override
  String get chartVwapWindow => 'VWAP over de viste lys';

  @override
  String get chartIndicators => 'Indikatorer';

  @override
  String get chartInterval => 'Interval';

  @override
  String get chartIntervalMinute => '1 minut';

  @override
  String get chartIntervalMinuteHint => 'Bevægelser live';

  @override
  String get chartIntervalFiveMinutes => '5 minutter';

  @override
  String get chartIntervalFiveMinutesHint => 'Dagens udsving';

  @override
  String get chartIntervalFifteenMinutes => '15 minutter';

  @override
  String get chartIntervalFifteenMinutesHint => 'Det seneste døgn';

  @override
  String get chartIntervalHour => '1 time';

  @override
  String get chartIntervalHourHint => 'De sidste par dage';

  @override
  String get chartIntervalFourHours => '4 timer';

  @override
  String get chartIntervalFourHoursHint => 'De seneste uger';

  @override
  String get chartIntervalDay => '1 dag';

  @override
  String get chartIntervalDayHint => 'De sidste måneder';

  @override
  String get chartIntervalWeek => '1 uge';

  @override
  String get chartIntervalWeekHint => 'På lang sigt';

  @override
  String get chartSelectTool => 'Vælg og rediger tegninger';

  @override
  String get chartStopDrawing => 'Stop tegning';

  @override
  String get chartRemoveAllTitle => 'Fjern alle tegninger';

  @override
  String get chartRemoveAllBody =>
      'Alle tegninger på denne graf fjernes. Fortryd bringer dem tilbage, så længe grafen er åben.';

  @override
  String get chartRemoveAllCta => 'Fjern alle';

  @override
  String get portfolioPerformanceUnavailable => 'Afkast ikke tilgængeligt';

  @override
  String get portfolioStatRealized => 'Realiserede gevinster';

  @override
  String get portfolioStatAmountPredicted => 'Beløb i forudsigelser';

  @override
  String get portfolioStatCount => 'Forudsigelser';

  @override
  String portfolioPredictionEntry(String shares, String price) {
    return '$shares andele til $price';
  }

  @override
  String get ledgerBetReviewTitle => 'Gennemse forudsigelse';

  @override
  String get ledgerBetMaxSpend => 'Maks. forbrug';

  @override
  String get ledgerBetMinShares => 'Mindste antal andele før gebyrer';

  @override
  String get ledgerBetWorstPrice => 'Maks. pris';

  @override
  String get ledgerBetVerifyCash =>
      'Forbind Ledger for at bekræfte din saldo og dine åbne ordrer i Forudsigelser.';

  @override
  String get ledgerBetCashUnavailable =>
      'Din saldo og dine åbne ordrer i Forudsigelser kunne ikke bekræftes. Prøv igen.';

  @override
  String get ledgerBetInsufficientCash =>
      'Denne forudsigelse overstiger dine tilgængelige kontanter. Indbetal, eller gør ankomne midler tilgængelige først.';

  @override
  String get ledgerBetPending =>
      'En tidligere forudsigelse er stadig ved at blive bekræftet. Tjek dens status, før du afgiver en ny.';

  @override
  String get ledgerBetSubmitted => 'Forudsigelse indsendt';

  @override
  String get ledgerBetDetailsChanged =>
      'Markedets eller kontoens oplysninger er ændret. Gennemse forudsigelsen igen.';

  @override
  String get ledgerBetUnavailable =>
      'Denne Ledger-konto kan ikke afgive forudsigelser endnu.';

  @override
  String get ledgerBetCheckStatus => 'Tjek forudsigelsens status';

  @override
  String get chartPriceDelayed => 'Forsinket pris';

  @override
  String get chartMaxLeverage => 'Maks. gearing';

  @override
  String get chartInstrument => 'Instrument';

  @override
  String get chartYourInvestment => 'Din investering';

  @override
  String get chartBoughtAt => 'Købt til';

  @override
  String get chartSoldAt => 'Solgt til';

  @override
  String get chartManage => 'Administrer';

  @override
  String get chartPositionSize => 'Positionsstørrelse';

  @override
  String get chartLeverage => 'Gearing';

  @override
  String get chartLiquidationPrice => 'Likvidationspris';

  @override
  String get chartYouHold => 'Du har';

  @override
  String polyPosIfReaches(String side) {
    return 'Hvis $side når';
  }

  @override
  String get polyPosWorthNow => 'Værd nu';

  @override
  String get polyPosWorthThen => 'Værd da';

  @override
  String get polyPosNow => 'Nu';

  @override
  String polyPosIfWins(String side) {
    return 'Hvis $side vinder';
  }

  @override
  String polyPosSetSellAt(String percent) {
    return 'Sæt et salg ved $percent %';
  }

  @override
  String polyPosSinceBoughtAt(String price) {
    return 'siden du købte til $price';
  }

  @override
  String get polyPosDragHint =>
      'Træk i nålen for at se, hvad det ville være værd';

  @override
  String polyPosChangeSince(String percent, String price) {
    return '$percent siden $price';
  }

  @override
  String polyPosYourAvg(String price) {
    return 'Dit gns. $price';
  }

  @override
  String get chartNoData => 'Ingen grafdata';

  @override
  String get ledgerBetPrepared =>
      'Forbrug slået til. Gennemse din forudsigelse for at fortsætte.';

  @override
  String get moveAddPredictions => 'Tilføj til Forudsigelser';

  @override
  String get moveAddInvesting => 'Tilføj til Investering';

  @override
  String get moveWithdrawPredictions => 'Hæv fra Forudsigelser';

  @override
  String get moveWithdrawInvesting => 'Hæv fra Investering';

  @override
  String get moveBuyBitcoin => 'Køb bitcoin';

  @override
  String get dollarDeposit => 'Indbetaling til Dollars';

  @override
  String get dollarWithdrawal => 'Dollarudbetaling';

  @override
  String get moveSellBitcoin => 'Sælg bitcoin';

  @override
  String get moveTransfer => 'Flyt penge';

  @override
  String get moveVerb => 'Flyt';

  @override
  String get moveToBitcoin => 'Flyt til Bitcoin';

  @override
  String get moveAdd => 'Tilføj';

  @override
  String get moveWithdraw => 'Hæv';

  @override
  String get moveBuy => 'Køb';

  @override
  String get moveSell => 'Sælg';

  @override
  String get moveFailure =>
      'Flytningen kunne ikke gennemføres. Tjek dens status, før du prøver igen.';

  @override
  String get moveInvestingBalance => 'Din saldo i Investering';

  @override
  String moveAmountArrived(String amount) {
    return '$amount er ankommet til din forbrugskonto';
  }

  @override
  String moveAmountSentWallet(String amount, String name) {
    return '$amount sendt til $name. Venter på bekræftelse.';
  }

  @override
  String recoveryCandidateBalance(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaktioner',
      one: '1 transaktion',
    );
    return '$amount · $_temp0';
  }

  @override
  String get ledgerBetEnableSpending => 'Tillad forbrug til forudsigelser';

  @override
  String get ledgerSummaryContracts => 'Tilladte kontrakter';

  @override
  String get ledgerPmEnableShareTrading => 'Tillad salg og indløsning';

  @override
  String get feeBitcoinNetwork => 'Bitcoin-netværk';

  @override
  String get feeLightningNetwork => 'Lightning-betaling';

  @override
  String get feePredictions => 'Handel med forudsigelser';

  @override
  String get feeConversion => 'Valutaomregning';

  @override
  String get feeApp => 'Appgebyr';

  @override
  String get feeNoHistory => 'Ingen gebyrer i denne periode';

  @override
  String get feeTotalPaid => 'Samlede gebyrer';

  @override
  String feeShareOfTotal(String share) {
    return '$share % af total';
  }

  @override
  String feeTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaktioner',
      one: '1 transaktion',
    );
    return '$_temp0';
  }

  @override
  String chartLastMinutes(int count) {
    return 'Sidste $count minutter';
  }

  @override
  String get investingMinimumOrderUnknown => 'Under minimumsordrestørrelsen.';

  @override
  String investingMinimumOrder(String amount) {
    return 'Minimum er $amount.';
  }

  @override
  String investingMinimumScaleOrder(String amount) {
    return 'Hver ordre skal være på mindst $amount.';
  }

  @override
  String investingFundingFromBalance(String amount) {
    return '$amount trækkes fra din saldo i Investering.';
  }

  @override
  String get investingThinMarket =>
      'Dette marked er tyndt lige nu. Du kan få en dårligere pris end vist.';

  @override
  String get investingFeeApprovalFailed =>
      'Godkendelsen af gebyret blev ikke gennemført. Prøv igen.';

  @override
  String get investingFeeSettingsUnavailable =>
      'Gebyrindstillingerne for Investering kunne ikke bekræftes. Prøv igen.';

  @override
  String get investingViewOrders => 'Se ordrer';

  @override
  String get investingViewPositions => 'Se positioner';

  @override
  String get investingBought => 'Købt';

  @override
  String get investingSold => 'Solgt';

  @override
  String get investingBalanceUpdating => 'Din saldo opdateres om lidt.';

  @override
  String get investingNoFillConfirmed => 'Ingen udførelse bekræftet';

  @override
  String get investingPartiallyClosed => 'Delvist lukket';

  @override
  String get investingPositionClosed => 'Position lukket';

  @override
  String get investingAmountClosed => 'Lukket beløb';

  @override
  String get investingExitPrice => 'Exitpris';

  @override
  String get investingProfitBeforeCosts =>
      'Gevinst / tab (før gebyrer og funding)';

  @override
  String get investingStillOpen => 'Stadig åben';

  @override
  String get investingOrderAccepted => 'Ordre afgivet';

  @override
  String get investingCloseOrderAccepted => 'Lukkeordre afgivet';

  @override
  String get investingOrderPendingFill =>
      'Din ordre er accepteret. Den kan blive udført over tid. Du kan gennemse eller annullere den i Investering.';

  @override
  String get investingCurrentPrice => 'Aktuel pris';

  @override
  String get investingInsufficientBalance => 'Ikke nok saldo til denne handel.';

  @override
  String get investingTradeRejected =>
      'Børsen afviste denne anmodning. Gennemse dine ordrer, før du prøver igen.';

  @override
  String get investingSubmissionUnknown =>
      'Børsen har ikke bekræftet resultatet. Tjek dine ordrer og din saldo, før du prøver igen.';

  @override
  String get betConfirmingWithVenue => 'Bekræfter med Polymarket…';

  @override
  String get investingConfirmingWithExchange => 'Bekræfter med børsen…';

  @override
  String get investingOrderNotPlaced =>
      'Ordren gik ikke igennem. Intet blev afgivet.';

  @override
  String get investingApprovalExpired =>
      'Godkendelsen er udløbet. Gennemse handlen, og godkend den igen.';

  @override
  String investingLeverageCapped(int max) {
    return 'Kute begrænser gearing til ${max}x i din region.';
  }

  @override
  String get investingMarginMode => 'Margintilstand';

  @override
  String get investingCrossMargin => 'Fælles saldo';

  @override
  String get investingIsolatedMargin => 'Separat saldo';

  @override
  String get investingReturnOnInvestment => 'Afkast';

  @override
  String get investingCollateral => 'Sikkerhed';

  @override
  String get investingFundingPaid => 'Funding betalt';

  @override
  String get investingFundingReceived => 'Funding modtaget';

  @override
  String get investingDepositsUnavailable =>
      'Indbetalinger til Investering er midlertidigt utilgængelige';

  @override
  String get investingWithdrawalsUnavailable =>
      'Udbetalinger fra Investering er midlertidigt utilgængelige';

  @override
  String get betReceiptCost => 'Pris';

  @override
  String get betReceiptPayout => 'Udbetaling, hvis du vinder';

  @override
  String get betReceiptUpdating => 'De endelige beløb opdateres.';

  @override
  String get betViewPrediction => 'Se forudsigelse';

  @override
  String get betSaleProceeds => 'Provenu før gebyrer';

  @override
  String get betSaleReturn => 'Estimeret gevinst / tab før gebyrer';

  @override
  String get betAddFundsToPredict => 'Tilføj midler for at forudsige';

  @override
  String get betMarketNotReady =>
      'Dette marked er ikke åbent endnu. Prøv igen om lidt.';

  @override
  String get betSaleNoBuyers =>
      'Ingen køber dette udfald lige nu. Du kan vente eller beholde dine andele.';

  @override
  String get betSaleTooThin =>
      'Der er ikke nok købere til denne pris. Prøv et mindre beløb, eller vent.';

  @override
  String get betSaleBalanceChanged =>
      'Dine tilgængelige andele har ændret sig. Opdater din position, og gennemse igen.';

  @override
  String get betMarketEndedReview =>
      'Dette marked er afsluttet. Opdater din position for at se de tilgængelige handlinger.';

  @override
  String get betApprovalRefresh =>
      'Din godkendelse kunne ikke bekræftes. Gennemse handlingen igen.';

  @override
  String get betActionNotCompleted =>
      'Denne handling blev ikke gennemført. Tjek din saldo og aktivitet, før du prøver igen.';

  @override
  String get investingPerps => 'Perps';

  @override
  String get investingCrypto => 'Krypto';

  @override
  String get investingSpot => 'Spot';

  @override
  String get investingStocks => 'Aktier';

  @override
  String get investingCommodities => 'Råvarer';

  @override
  String get investingIndices => 'Indeks';

  @override
  String get investingPrelaunch => 'Før lancering';

  @override
  String get investingHip3 => 'HIP-3';

  @override
  String get investingKindOwn => 'Spot';

  @override
  String get investingLowLiquidity => 'Lav likviditet';

  @override
  String get investingStats => 'Statistik';

  @override
  String investingAboutMarket(String name) {
    return 'Om $name';
  }

  @override
  String get investingKindLeveraged => 'Perp';

  @override
  String investingSlipHoldingCost(String amount) {
    return 'Det koster ca. $amount om dagen at holde denne med den nuværende sats.';
  }

  @override
  String investingSlipHoldingPaid(String amount) {
    return 'Med den nuværende sats får denne position ca. $amount om dagen, og det kan vende til en omkostning.';
  }

  @override
  String get investingCancelled => 'Ordre annulleret';

  @override
  String get investingAllCancelled => 'Ordrer annulleret';

  @override
  String get investingRecurringStopped => 'Ordre stoppet';

  @override
  String get investingCancelUnconfirmed =>
      'Annulleringen er ikke bekræftet. Tjek dine åbne ordrer, før du prøver igen.';

  @override
  String get investingOrderType => 'Ordretype';

  @override
  String get investingReference => 'Ordrereference';

  @override
  String get investingCloseRemainderNote =>
      'Din saldo opdateres om lidt. Tjek åbne ordrer for en eventuel resterende lukkeordre.';

  @override
  String get betSalePending => 'Salgsstatus afventer';

  @override
  String get betSalePendingDetail =>
      'Ingen udførelse er bekræftet endnu. Tjek dine positioner og åbne ordrer, før du prøver igen.';

  @override
  String get betClaimUpdating =>
      'Indløsning bekræftet. Det krediterede beløb opdateres.';

  @override
  String get betClaimAdded => 'Tilføjet til din saldo i Forudsigelser.';

  @override
  String get investingCancellationIncomplete =>
      'Nogle ordrer kunne ikke identificeres. Intet blev annulleret. Opdater dine ordrer, og prøv igen.';

  @override
  String get investingOrderCount => 'Ordrer';

  @override
  String get investingCancellationDetails =>
      'Beløb, der allerede er udført, bliver på din konto.';

  @override
  String get betPreviousOrderChecked =>
      'Tidligere ordre tjekket. Gennemse dine ordrer og din saldo, før du fortsætter.';

  @override
  String get walletPortfolioAction => 'Portefølje';

  @override
  String get seeFullPortfolioAndActivity =>
      'Se hele porteføljen og aktiviteten';

  @override
  String get walletActionsWalletChanged =>
      'Tegnebogen er skiftet. Åbn handlingsmenuen igen for at fortsætte.';

  @override
  String get ledgerBuilderReviewEach =>
      'Gennemse hver forudsigelse på din Ledger. Opsætning eller en usikker indsendelse sætter porteføljen på pause.';

  @override
  String get ledgerBuilderCashUnknown =>
      'Forbind din Ledger for at bekræfte tilgængelige midler.';

  @override
  String get builderRunPaused =>
      'Portefølje sat på pause. Gennemse status ovenfor, før du fortsætter.';

  @override
  String get builderRunReviewRemaining => 'Gennemse resterende forudsigelser';

  @override
  String get builderRunSummary => 'Porteføljeindsendelser';

  @override
  String get builderOrderStatusPending =>
      'Ordrestatus afventer. Tjek dens status, før du fortsætter.';

  @override
  String get investingTwapPending =>
      'Din tidligere tidsstyrede ordre kører muligvis allerede. Nye tidsstyrede ordrer er blokeret, indtil dens status er kendt. Tjek din Hyperliquid-konto, før du fortsætter.';

  @override
  String get investingTwapPreviouslyAccepted =>
      'Den tidligere tidsstyrede ordre blev accepteret. Ingen ny ordre blev sendt. Gennemse din konto, før du afgiver en ny.';

  @override
  String get investingTwapPreviouslyRejected =>
      'Den tidligere tidsstyrede ordre blev ikke accepteret. Ingen ny ordre blev sendt. Gennemse ordren, før du prøver igen.';

  @override
  String get investingTwapPreviouslyExpired =>
      'Den tidligere tidsstyrede ordres vindue er slut, og resultatet blev aldrig bekræftet. Ingen ny ordre blev sendt. Tjek din Hyperliquid-konto for udførelser, før du afgiver en ny.';

  @override
  String get investingTotal => 'Investering i alt';

  @override
  String get predictionsTotal => 'Forudsigelser i alt';

  @override
  String investingInOpenOrders(String amount) {
    return '$amount i åbne ordrer';
  }

  @override
  String get portfolioTabOpen => 'Åbne';

  @override
  String get portfolioTabOrders => 'Ordrer';

  @override
  String get portfolioTabStatistics => 'Statistik';

  @override
  String get portfolioBalanceDollars => 'Dollars';

  @override
  String get portfolioRebalance => 'Rebalancér';

  @override
  String get portfolioRebalanceMoving => 'Flytter til USDB…';

  @override
  String get portfolioRebalanceMovingMinutes =>
      'Flytter til USDB… tager et par minutter';

  @override
  String get portfolioRebalanceHeldOrders => 'Holdt af åbne ordrer';

  @override
  String get portfolioRebalanceHeldMargin =>
      'Beholdt som margin til åbne positioner';

  @override
  String get portfolioRebalanceBelowMinimum => 'Under minimum for at flytte';

  @override
  String get portfolioRebalanceNotNow =>
      'Kunne ikke flytte nu. Tryk på Rebalancér for at prøve igen.';

  @override
  String get sendMoreThanAvailable => 'Det er mere, end du har til rådighed.';

  @override
  String get receiveRequestAmount => 'Anmod om beløb';

  @override
  String get sendRecentRecipients => 'Seneste';

  @override
  String get sendClipboardAddressFound =>
      'Adresse fundet i udklipsholderen. Vil du bruge den?';

  @override
  String get useIt => 'Brug';

  @override
  String get sendFailedTitle => 'Betaling ikke sendt';

  @override
  String get scannerCameraAccessOff =>
      'Kameraadgang er slået fra. Åbn Indstillinger for at tillade den.';

  @override
  String get openSettings => 'Åbn Indstillinger';

  @override
  String get sendChooseAccountFirst =>
      'Vælg en tilgængelig konto, før du sender.';

  @override
  String get sendWaitForFee =>
      'Vent på netværksgebyret, og gennemse derefter betalingen.';

  @override
  String get sendFeeEstimateFailed => 'Kunne ikke estimere netværksgebyret.';

  @override
  String get lightningInvoiceMemo => 'Betaling til en Kute-bruger';

  @override
  String get sendEstimatedNetworkFee => 'Estimeret netværksgebyr';

  @override
  String get searchInvestmentsHint => 'Søg i investeringer';

  @override
  String get searchPredictionsHint => 'Søg i forudsigelser';

  @override
  String get assetDollars => 'Dollars';

  @override
  String get moveSourceDollarsSubtitle => 'Betal med din Dollars-saldo';

  @override
  String hwSignKeepDeviceNearby(String device) {
    return 'Hold $device i nærheden og låst op.';
  }

  @override
  String get hwSignUnlockJadeTitle => 'Lås din Jade op';

  @override
  String get hwSignUnlockJadeBody => 'Indtast din PIN-kode på enheden.';

  @override
  String get hwSignReadyTitle => 'Klar til afsendelse';

  @override
  String get hwSignReadyBody =>
      'Din enhed har signeret den. Intet forlader din tegnebog, før du sender.';

  @override
  String get hwSignSendingTitle => 'Sender din betaling';

  @override
  String get hwSignSendingBody => 'Det tager et par sekunder. Hold appen åben.';

  @override
  String get usdSendTitle => 'Send dollar';

  @override
  String get usdSendPickCoin =>
      'Vælg, hvad modtageren får. Dine dollar omregnes undervejs.';

  @override
  String get usdSendAddressHint => 'Indsæt modtagerens adresse';

  @override
  String usdSendAddressWrongNetwork(String network) {
    return 'Det er ikke en $network-adresse.';
  }

  @override
  String get usdSendRoutesUnavailable =>
      'Destinationer indlæses stadig. Prøv igen om lidt.';

  @override
  String get usdSendDestinationsUnavailable =>
      'Ingen destinationer tilgængelige lige nu. Tjek din forbindelse, og prøv igen.';

  @override
  String usdSendMinimum(String amount) {
    return 'Det mindste, du kan sende, er $amount.';
  }

  @override
  String get usdSendNotEnough => 'Du har ikke så mange dollar.';

  @override
  String get usdSendFailed => 'Kunne ikke sende. Dine dollar er ikke flyttet.';

  @override
  String get receiveOneOffTag => 'én betaling';

  @override
  String receiveOneOffExpiresIn(String time) {
    return 'Udløber om $time';
  }

  @override
  String get receiveOneOffLateDepositRepriced =>
      'Sene indbetalinger kan få en anden pris.';

  @override
  String get quotedReceiveWrongCoinWarning =>
      'Forkert mønt eller netværk? Dine penge kan gå tabt.';

  @override
  String get receiveOneOffNewAddress => 'Få en ny adresse';

  @override
  String get usdFlowStepCoin => 'Vælg en mønt';

  @override
  String get usdSendAmountSubtitle => 'Hvor mange dollar sender du?';

  @override
  String get usdReceiveTitle => 'Modtag dollar';

  @override
  String get usdReceivePickCoin =>
      'Vælg, hvad der bliver sendt til dig. Det lander i dine dollar.';

  @override
  String get usdReceiveRoutesUnavailable =>
      'Mønter indlæses stadig. Prøv igen om lidt.';

  @override
  String get usdReceiveCoinsUnavailable =>
      'Ingen mønter tilgængelige lige nu. Tjek din forbindelse, og prøv igen.';

  @override
  String get usdReceiveShareStep => 'Del dette';

  @override
  String usdReceiveShareSubtitle(String asset, String network) {
    return 'Send kun $asset på $network til denne adresse.';
  }

  @override
  String get usdReceiveCreating => 'Opsætter din adresse.';

  @override
  String get receiveAlsoAccepts => 'Accepterer også';

  @override
  String receiveAlsoAcceptsMore(int count) {
    return '+$count';
  }

  @override
  String get receiveCoinsLoading =>
      'Mønter indlæses stadig. Prøv igen om lidt.';

  @override
  String get receiveAlsoAcceptsSubtitle =>
      'Vælg, hvad der bliver sendt til dig. Det ankommer som bitcoin.';

  @override
  String get receivePickNetwork => 'Hvilket netværk?';

  @override
  String get betAdvancedSale => 'Avanceret salg';

  @override
  String get betSaleStatusChecked => 'Salgsstatus tjekket';

  @override
  String get betSaleStatusCheckedDetail =>
      'Gennemse dine positioner og åbne ordrer for at se, hvordan salget endte.';

  @override
  String get betSoldConfirming => 'Solgt · bekræftes';

  @override
  String get betSaleNotMatched =>
      'Der var ingen købere tilbage til din pris, så intet blev solgt. Dine andele er sikre.';

  @override
  String get betSaleFailedOnChain =>
      'Salget blev matchet, men gik ikke igennem på netværket. Dine andele er stadig dine.';

  @override
  String betLimitSellPartial(
      String sold, String total, String price, String remaining) {
    return 'Solgt $sold af $total andele til $price. $remaining andele er stadig til salg til din pris.';
  }

  @override
  String get betSaleSettlingNote =>
      'Afvikles på netværket. Din saldo opdateres om et øjeblik.';

  @override
  String get betPlacingPrediction => 'Afgiver forudsigelse…';

  @override
  String get betMatchedConfirming => 'Matchet · bekræftes';

  @override
  String get betSettingUpWallet => 'Opsætter din forudsigelsestegnebog…';

  @override
  String get betSetupSlow =>
      'Din Forudsigelser-konto er stadig ved at blive sat op. Det kan tage et minut. Prøv igen om lidt.';

  @override
  String get betSetupFailed =>
      'Din Forudsigelser-konto kunne ikke blive færdig med opsætningen. Dine penge er i sikkerhed. Prøv igen.';

  @override
  String get betVenueBalanceRefused =>
      'Ikke nok saldo eller godkendelse til dette marked. Dine penge er i sikkerhed. Prøv et mindre beløb.';

  @override
  String get betVenueSettling =>
      'Polymarket er stadig ved at afregne en tidligere handel på din saldo. Dine penge er i sikkerhed. Prøv igen om lidt.';

  @override
  String get betDepositStillConverting =>
      'Dit indskud er stadig ved at blive gjort klar til brug. Prøv igen om lidt.';

  @override
  String get betPreviousStillPlacing =>
      'Din seneste forudsigelse er stadig ved at blive afgivet. Tjek dens status om lidt.';

  @override
  String get betApprovingSpend => 'Godkender…';

  @override
  String betBuyPartialMarket(String bought, String total, String price) {
    return 'Købt $bought af $total andele til $price. Der var ikke flere sælgere til din pris, så resten blev ikke købt.';
  }

  @override
  String betSellPartialMarket(String sold, String total, String price) {
    return 'Solgt $sold af $total andele til $price. Der var ikke flere købere til din pris, så resten blev ikke solgt.';
  }

  @override
  String betBuyPartialLimit(String bought, String total, String price) {
    return 'Købt $bought af $total andele til $price. Resten venter til din pris i Åbne ordrer.';
  }

  @override
  String get betBuyNotMatched =>
      'Der var ingen sælgere tilbage til din pris, så intet blev købt. Dine penge blev ikke brugt.';

  @override
  String get betBuyFailedOnChain =>
      'Forudsigelsen blev matchet, men gik ikke igennem på netværket. Dine penge blev ikke brugt.';

  @override
  String get sendAlsoSendsTo => 'Sender også til';

  @override
  String get ledgerSellOrderType => 'Ordretype';

  @override
  String get ledgerSellAdvancedFixedNote =>
      'Disse vilkår er faste. Din Ledger gennemser og signerer præcis denne ordre.';

  @override
  String get betSharesToSell => 'Andele at sælge';

  @override
  String get betPricePerShare => 'Pris pr. andel';

  @override
  String get betOrderDuration => 'Varighed';

  @override
  String get betUntilCanceled => 'Indtil annulleret';

  @override
  String get advancedFillsNow => 'Udføres nu';

  @override
  String get advancedRests => 'Venter i bogen';

  @override
  String get betLimitOrderFilled => 'Limitordre udført';

  @override
  String betLimitBoughtShares(String shares, String outcome, String price) {
    return 'Købte $shares andele af $outcome til $price';
  }

  @override
  String betLimitPriceSteps(String step) {
    return 'Vælg en pris i trin på $step.';
  }

  @override
  String betLimitPriceRange(String low, String high) {
    return 'Vælg en pris fra $low til $high.';
  }

  @override
  String betLimitMinimumShares(String count) {
    return 'Den mindste ordre her er $count andele.';
  }

  @override
  String betSharesInOpenOrders(String count) {
    return '$count andele i åbne ordrer';
  }

  @override
  String betSellFreeShares(String count) {
    return 'Kun $count andele er frie at sælge. Resten ligger i dine åbne ordrer.';
  }

  @override
  String get ordersCancelAllTitle => 'Annuller alle ordrer?';

  @override
  String ordersCancelAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dette fjerner $count åbne ordrer:',
      one: 'Dette fjerner 1 åben ordre:',
    );
    return '$_temp0';
  }

  @override
  String get ordersKeep => 'Behold ordrer';

  @override
  String get betOrderTypeRow => 'Ordretype';

  @override
  String get betReservedRow => 'Reserveret';

  @override
  String get betProceedsToPredictions => 'Til Forudsigelser';

  @override
  String get betYourPosition => 'Din position';

  @override
  String get betAdvancedSaleSellingAll => 'Sælger hele din position';

  @override
  String get moveWithdrawDestinationHint =>
      'Vælg, hvad der lander på din forbrugskonto.';

  @override
  String get moveDestDollarsSubtitle => 'Til din Dollars-saldo';

  @override
  String get moveConversionOngoing => 'Omregning i gang';

  @override
  String get quotedReceiveExpired =>
      'Denne adresse er udløbet. Send ikke flere betalinger. Tjek Aktivitet, hvis du allerede har betalt.';

  @override
  String quotedReceiveExpectedOutput(String amount) {
    return 'Forventes at modtage $amount';
  }

  @override
  String get quotedReceiveWalletChanged =>
      'Din konto er ændret. Luk dette, og start forfra.';

  @override
  String get onetimeRefundAddressTitle => 'Returadresse';

  @override
  String get optionalLabel => 'Valgfrit';

  @override
  String get quotedReceiveReturnsTo => 'Returneres til';

  @override
  String activityReturnedTo(String address, String network) {
    return 'Returneret til $address på $network';
  }

  @override
  String stepUpReasonWithdrawWithSourceFee(
      String amount, String fee, String total) {
    return 'Bekræft udbetaling af $amount med op til $fee i netværksgebyr. Maksimal trækning: $total.';
  }

  @override
  String get errorCopyActivationFeeUnavailable =>
      'Kunne ikke tjekke netværkets aktiveringsgebyr. Prøv igen.';

  @override
  String get errorCopyActivationFeeChanged =>
      'Netværkets aktiveringsgebyr er ændret. Gennemse denne udbetaling igen.';

  @override
  String get errorCopyActivationFeeBalanceRequired =>
      'Lad 1 USDC være tilgængelig til netværkets aktiveringsgebyr, og prøv igen.';

  @override
  String get salProgressPreparing => 'Forbereder dit svar…';

  @override
  String get salProgressReading => 'Læser dit spørgsmål…';

  @override
  String get salProgressConnecting => 'Forbinder detaljerne…';

  @override
  String get salProgressWriting => 'Formulerer svaret…';

  @override
  String get salProgressChecking => 'Tjekker detaljerne…';

  @override
  String get receiveOwnRefundAddress =>
      'Brug din egen tegnebogsadresse, der ikke kræver memo eller tag, til refunderinger.';

  @override
  String get standingDepositsRefund => 'Anmod om refundering';

  @override
  String get standingDepositsRefundRequested =>
      'Refundering anmodet. Den er ikke sendt endnu.';

  @override
  String get standingDepositsRefundNote =>
      'Returner denne indbetaling til en adresse, du kontrollerer, på kildenetværket. Der kan være netværksgebyrer.';

  @override
  String get standingDepositsOperatorRefund =>
      'Denne indbetaling kræver hjælp fra udbyderen for at blive returneret.';

  @override
  String get standingDepositsUnknownRefund =>
      'Refunderingsstatus bliver tjekket. Send ikke en ny anmodning.';

  @override
  String get activityNeedsReturn => 'Skal returneres';

  @override
  String get activityReturnRequested => 'Returnering anmodet';

  @override
  String get betOrderAcceptedPendingFill =>
      'Ordre accepteret. Tjek dine positioner og åbne ordrer for udførelsen.';

  @override
  String get betAccountUnavailable =>
      'Kunne ikke bekræfte din Forudsigelser-konto. Opdater Forudsigelser, og prøv igen.';

  @override
  String get betConnectionUnavailable =>
      'Kunne ikke nå Polymarket. Tjek din forbindelse, og prøv igen.';

  @override
  String get betConnectionSlowNotSent =>
      'Din forbindelse er langsom, og denne ordre gik ikke igennem.';

  @override
  String get betFeesUnavailable =>
      'Kunne ikke bekræfte handelsgebyrerne. Opdater estimatet, og prøv igen.';

  @override
  String get betMarketUnavailable =>
      'Dette marked er ikke klar til at modtage denne ordre. Opdater markedet, og prøv igen.';

  @override
  String get betOrderFormatRejected =>
      'Polymarket afviste ordreformatet. Ingen ordre blev afgivet.';

  @override
  String get betBuyLiquidityUnavailable =>
      'Der er ikke nok andele tilgængelige til denne pris. Prøv et mindre beløb, eller vent.';

  @override
  String get betSideMismatchStopped =>
      'Ordren passede ikke til den side, du valgte, så intet blev placeret. Tjek dit valg, og prøv igen.';

  @override
  String betBuyFillsUpTo(String amount) {
    return 'Op til $amount kan fyldes nu til denne pris. Intet blev købt. Prøv det beløb eller mindre.';
  }

  @override
  String betBuyPriceMoved(String price, String limit) {
    return 'Prisen flyttede sig til $price, over din grænse på $limit, så intet blev købt. Prøv igen til den nye pris.';
  }

  @override
  String betSlipMaxAt(String price) {
    return 'Op til $price pr. andel';
  }

  @override
  String betRetryAtPrice(String price) {
    return 'Prøv igen til $price';
  }

  @override
  String betSellPriceMoved(String price, String limit) {
    return 'Prisen flyttede sig til $price, under din grænse på $limit, så intet blev solgt. Prøv igen til den nye pris.';
  }

  @override
  String get walletsInvestingAndPredictions => 'Investering og Forudsigelser';

  @override
  String get walletsEvmKey => 'Nøgle til Investering og Forudsigelser';

  @override
  String get walletsInvestingAccount => 'Investering-konto';

  @override
  String get walletsInvestingAccountNote =>
      'Dine midler i Investering på Hyperliquid ligger på denne adresse. Det er adressen på din nøgle til Investering og Forudsigelser. Sikker at dele. Den giver ikke adgang til dine midler.';

  @override
  String get walletsPredictionsWallet => 'Forudsigelser-tegnebog';

  @override
  String get walletsPredictionsWalletNote =>
      'Dine midler i Forudsigelser ligger i denne smart wallet på Polymarket, styret af din nøgle til Investering og Forudsigelser. Sikker at dele. Den giver ikke adgang til dine midler.';

  @override
  String get walletsEvmNotSetUp => 'Ikke opsat endnu';

  @override
  String get walletsEvmFormatStandard => 'Standardformat';

  @override
  String get walletsEvmFormatLegacy => 'Ældre format';

  @override
  String get walletsPrivateKey => 'Privat nøgle';

  @override
  String get walletsPrivateKeyWarning =>
      'Alle med denne nøgle styrer dine midler i Investering og Forudsigelser. Del den aldrig.';

  @override
  String get walletsShowPrivateKey => 'Vis nøgle';

  @override
  String get walletsPrivateKeyCopied =>
      'Nøgle kopieret. Udklipsholderen ryddes om 60 sekunder.';

  @override
  String get walletsPrivateKeyUnavailable =>
      'Kunne ikke læse denne nøgle. Prøv igen.';

  @override
  String get settingsNotifications => 'Notifikationer';

  @override
  String get settingsNotificationsOn => 'Til';

  @override
  String get settingsNotificationsOffTapToTurnOn => 'Fra · Tryk for at slå til';

  @override
  String get settingsNotificationsOffOpenSystemSettings =>
      'Fra · Slå til i enhedens Indstillinger';

  @override
  String get settingsNotificationsSystemSettingsHint =>
      'Slå notifikationer til for Kute i enhedens Indstillinger-app.';

  @override
  String get buyUnavailableTitle => 'Køb ikke tilgængeligt';

  @override
  String get buyUnavailableBody =>
      'Der er ingen købsudbydere tilgængelige i øjeblikket.';

  @override
  String get capabilityComingSoon => 'Kommer snart.';

  @override
  String get capabilityRegionRestricted =>
      'Denne funktion er begrænset i den region, din internetforbindelse ser ud til at være i. Hvis det ikke er der, du er, så tjek dine VPN-indstillinger.';

  @override
  String get capabilityUpdateRequired =>
      'Opdater Kute til den nyeste version for at bruge denne funktion.';

  @override
  String get capabilityDeviceRestricted =>
      'Denne funktion er ikke tilgængelig på denne enhed.';

  @override
  String get capabilityAccountRestricted =>
      'Denne funktion er ikke tilgængelig for din konto endnu.';

  @override
  String get capabilityCountryUnknown =>
      'Kunne ikke bekræfte din region hos Kute. Prøv igen.';

  @override
  String get capabilityPolicyUnavailable =>
      'Kunne ikke tjekke tilgængelighed hos Kute. Prøv igen.';

  @override
  String get capabilityOfflineGrace =>
      'Kute kan ikke nås lige nu. Dette er stadig tilgængeligt ud fra dit seneste tjek.';

  @override
  String get capabilityUnavailable =>
      'Denne funktion er i øjeblikket ikke tilgængelig i Kute.';

  @override
  String leverageCapExceeded(int maxLeverage) {
    return 'Gearing over ${maxLeverage}x er ikke tilgængelig i din region.';
  }

  @override
  String providerRegionRestricted(String provider) {
    return '$provider er begrænset i den region, din internetforbindelse ser ud til at være i. Hvis det ikke er der, du er, så tjek dine VPN-indstillinger.';
  }

  @override
  String providerAvailabilityUnknown(String provider) {
    return 'Kunne ikke bekræfte tilgængelighed hos $provider. Prøv igen.';
  }

  @override
  String get tradingNotAvailableInRegion =>
      'Handel er ikke tilgængelig i din region.';

  @override
  String get gateNotAvailableFromConnection =>
      'Ikke tilgængelig fra denne forbindelse';

  @override
  String get gatePredictionsUnavailable => 'Forudsigelser er ikke tilgængelige';

  @override
  String get gateInvestingUnavailable => 'Investering er ikke tilgængelig';

  @override
  String get capabilityRegionTitle => 'Ikke tilgængelig i din region';

  @override
  String get capabilityNotAvailableNow => 'Ikke tilgængelig lige nu';

  @override
  String capabilityRegionTitleNamed(String regions) {
    return 'Ikke tilgængelig i $regions';
  }

  @override
  String get capabilityRegionCheckVpn =>
      'Hvis det ikke er der, du er, så tjek dine VPN-indstillinger.';

  @override
  String get checkConnection => 'Tjek forbindelsen';

  @override
  String get gateUnavailableTitle => 'Ikke tilgængelig';

  @override
  String get ledgerInvestingUnavailable =>
      'Investering med Ledger er i øjeblikket ikke tilgængelig.';

  @override
  String get ledgerPredictionsUnavailable =>
      'Forudsigelser med Ledger er i øjeblikket ikke tilgængelige.';

  @override
  String get salActionUnavailable => 'Den handling er ikke tilgængelig.';

  @override
  String get salPredictionMarketUnavailable =>
      'Dette forudsigelsesmarked er ikke tilgængeligt.';

  @override
  String get salMarketUnavailable => 'Dette marked er ikke tilgængeligt.';

  @override
  String get salOpenFromOrder =>
      'Åbn Spørg Sal fra ordren for at bruge den funktion.';

  @override
  String get salCouldNotOpenMarket => 'Kunne ikke åbne det marked. Prøv igen.';

  @override
  String get sendUnsupportedAddressFormat =>
      'Adresseformatet er ikke understøttet eller ugyldigt';

  @override
  String get errorCopyDepositTermsChanged =>
      'Indbetalingsvilkårene er ændret. Prøv igen.';

  @override
  String get errorCopyReusableDepositTermsChanged =>
      'Vilkårene for genbrugelige indbetalinger er ændret. Brug en engangsadresse til indbetaling.';

  @override
  String get errorCopyFeesUnavailable =>
      'Kunne ikke indlæse gebyrer. Prøv igen.';

  @override
  String get errorCopyWalletNameLength =>
      'Indtast et tegnebogsnavn på op til 60 tegn.';

  @override
  String get errorCopyUnsupportedAddressType =>
      'Vælg en understøttet Bitcoin-adressetype.';

  @override
  String get errorCopyInvalidTwelveWords =>
      'Indtast en gyldig gendannelsesfrase på 12 ord.';

  @override
  String get feeUiEstimatedFees => 'Estimerede gebyrer';

  @override
  String get feeUiNetworkActivation => 'Netværksaktivering';

  @override
  String get feeUiNetworkActivationUpTo => 'Netværksaktivering (op til)';

  @override
  String get feeUiFeeSettingsUnavailable =>
      'Gebyrindstillinger ikke tilgængelige';

  @override
  String get fillExecutionPrice => 'Udførelsespris';

  @override
  String get fillDirection => 'Retning';

  @override
  String get fillId => 'Udførelses-ID';

  @override
  String get ledgerTotalWithdrawal => 'Samlet udbetaling';

  @override
  String get hlFillLiquidated => 'Position likvideret';

  @override
  String get hlFillBoughtAsset => 'Købt aktiv';

  @override
  String get hlFillSoldAsset => 'Solgt aktiv';

  @override
  String get hlFillOpened => 'Åbnede position';

  @override
  String get hlFillClosed => 'Lukkede position';

  @override
  String get hlFillReversed => 'Vendte position';

  @override
  String get hlFillAdded => 'Tilføjet til position';

  @override
  String get hlFillReduced => 'Reducerede position';

  @override
  String get hlFillTradeFilled => 'Handel udført';

  @override
  String notificationsNewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nye notifikationer',
      one: '1 ny notifikation',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSheetTitle => 'Dine notifikationer';

  @override
  String get notificationsLoadFailedRetry =>
      'Kunne ikke indlæse notifikationer. Prøv igen';

  @override
  String get notificationsEmpty =>
      'Afgjorte forudsigelser og lukkede handler vises her.';

  @override
  String get hlActivityRefreshFailedRetry =>
      'Kunne ikke opdatere handler. Prøv igen';

  @override
  String poweredByProvider(String provider) {
    return 'Drevet af $provider';
  }

  @override
  String comingSoonWorkingOn(String title) {
    return 'Vi arbejder hårdt på at bringe $title til Kute. Følg med!';
  }

  @override
  String pendingDepositArriving(String amount) {
    return '≈ $amount på vej · indbetaling behandles';
  }

  @override
  String pendingWithdrawalLeaving(String amount) {
    return '≈ $amount på vej ud · udbetaling behandles';
  }

  @override
  String get btcPredictPriceToBeat => 'Pris at slå';

  @override
  String get liveBadge => 'Live';

  @override
  String get addWalletCreateNew => 'Opret ny tegnebog';

  @override
  String get addWalletCreateNewSubtitle =>
      'Hurtig opsætning til dagligt forbrug.';

  @override
  String get addWalletRecover => 'Gendan tegnebog';

  @override
  String get addWalletRecoverSubtitle => 'Gendan med 12/24 gendannelsesord.';

  @override
  String get addWalletSeedSignerSubtitle => 'Air-gapped gør-det-selv-signer';

  @override
  String get addWalletKruxSubtitle => 'Open source air-gapped signer';

  @override
  String get addWalletOther => 'Anden tegnebog';

  @override
  String get addWalletOtherSubtitle => 'QR-kode, fil eller indsætning';

  @override
  String get addWalletTrackSubtitle =>
      'Overvåg en hvilken som helst Bitcoin-adresse (kun visning).';

  @override
  String addWalletImportDevice(String device) {
    return 'Importer $device';
  }

  @override
  String get addWalletImportWallet => 'Importer tegnebog';

  @override
  String get btcSetupSubtitle =>
      'Opret en ny tegnebog, eller gendan en, du allerede har.';

  @override
  String get btcSetupCreateSubtitle =>
      'En separat tegnebog med en ny gendannelsesfrase på 12 ord.';

  @override
  String get btcSetupRecoverTitle => 'Gendan med 12 ord';

  @override
  String get btcSetupRecoverSubtitle =>
      'Gendan din Bitcoin-tegnebog med dens gendannelsesfrase.';

  @override
  String get btcSetupUnlockFirst => 'Lås Kute op, før du tilføjer en tegnebog.';

  @override
  String get btcSetupCreateFailed =>
      'Kunne ikke oprette Bitcoin-tegnebogen. Tjek navnet, og prøv igen.';

  @override
  String get btcSetupCreateTitle => 'Opret Bitcoin-tegnebog';

  @override
  String get btcSetupCreateBody =>
      'Send og modtag Bitcoin med en separat gendannelsesfrase på 12 ord.';

  @override
  String get btcSetupBackupTitle => 'Tag backup af dine 12 ord';

  @override
  String get btcSetupBackupBody =>
      'Skriv dem ned et sikkert sted. Du skal bruge dem til at gendanne denne tegnebog.';

  @override
  String get btcSetupCreateOrRecover => 'Opret eller gendan med 12 ord';

  @override
  String get kuteTagline01 =>
      'Det gamle system blev ikke bygget til dig. Så vi byggede et nyt.';

  @override
  String get kuteTagline02 =>
      'De gjorde penge komplicerede. Vi gjorde dem enkle.';

  @override
  String get kuteTagline03 =>
      'Du behøver ikke tilladelse til at opbygge formue.';

  @override
  String get kuteTagline04 => 'Dine penge. Din fremtid. Dine vilkår.';

  @override
  String get kuteTagline05 =>
      'Ejer du lidt i dag, ejer du din fremtid i morgen.';

  @override
  String get kuteTagline06 =>
      'Stop med at leje din fremtid. Begynd at eje den.';

  @override
  String get kuteTagline07 => 'Fremtiden tilhører dem, der bygger den.';

  @override
  String get kuteTagline08 => 'Du er ikke bagud. Du er bare lige begyndt.';

  @override
  String get kuteTagline09 => 'Store ting starter småt.';

  @override
  String get kuteTagline10 =>
      'Det sværeste er at komme i gang. Det har du allerede gjort.';

  @override
  String get kuteTagline11 =>
      'Lysere dage kommer ikke af sig selv. Du bygger dem.';

  @override
  String get kuteTagline12 =>
      'Det bedste tidspunkt at starte var i går. Det næstbedste er nu.';

  @override
  String get splashTagline => 'Forandring starter med dig';

  @override
  String get shareCodeTitle => 'Inviter venner, tjen sammen';

  @override
  String get shareCodeStartUsing => 'Kom i gang med Kute';

  @override
  String get shareCodeSettingUp => 'Opsætter din kode…';

  @override
  String get shareCodeTimedOut =>
      'Din kode bliver oprettet. Du kan altid finde den i Indstillinger → Henvisningsprogram.';

  @override
  String get referrerCaptureInvalid =>
      'Vi kunne ikke bekræfte din invitationskode. Indtast den manuelt, hvis du har en.';

  @override
  String get referrerCodeNotFound =>
      'Vi kunne ikke finde den kode. Tjek den igen med din ven.';

  @override
  String get referrerCodeNetwork =>
      'Kunne ikke bekræfte koden. Tjek din forbindelse, og prøv igen.';

  @override
  String referrerPartnerInvite(String tier) {
    return '$tier-partnerinvitation';
  }

  @override
  String get referrerGotCode => 'Har du en vens kode?';

  @override
  String get referrerCodeAdded => 'Kode tilføjet';

  @override
  String get referrerAddLater =>
      'Du kan også tilføje den senere under Indstillinger → Henvisningsprogram (inden for 7 dage).';

  @override
  String get referrerSkip => 'Spring over, jeg har ingen kode';

  @override
  String get recoverBtcFailed =>
      'Kunne ikke gendanne Bitcoin-tegnebogen. Tjek de 12 ord, og prøv igen.';

  @override
  String get recoverOriginalAddressType => 'Oprindelig adressetype';

  @override
  String get recoverOriginalAddressTypeSubtitle =>
      'Vælg den type, som tegnebogen, du gendanner, brugte.';

  @override
  String recoverAddressesStartWith(String prefix) {
    return 'Adresser starter med $prefix';
  }

  @override
  String recoverPasskeyCreated(String date) {
    return 'Oprettet $date';
  }

  @override
  String get recoverFoundOnDevice =>
      'Fundet på denne enhed. Tjek, at saldoen ser rigtig ud, før du gendanner.';

  @override
  String get recoverOlderVersionSection =>
      'Fra en ældre version på denne telefon';

  @override
  String get recoverOlderVersionWallet => 'Wallet fra en ældre version';

  @override
  String get recoverOlderVersionNeedsPin =>
      'Åbnes med den PIN-kode, den version brugte';

  @override
  String get recoverOlderVersionIcloud => 'Gemt i iCloud-nøglering';

  @override
  String get recoverOlderVersionEnterPin =>
      'Indtast den PIN-kode, den version brugte';

  @override
  String get recoverOlderVersionFailed => 'Denne kopi kunne ikke gendannes.';

  @override
  String get restoreRescueOfferBody =>
      'Kopier af dine wallets fra en ældre version af Kute findes stadig på denne telefon. Vil du bruge dem i stedet for at starte forfra?';

  @override
  String get restoreRescueOfferConfirm => 'Brug de gemte kopier';

  @override
  String recoverConfirmWallet(String wallet) {
    return 'Bekræft for at åbne $wallet.';
  }

  @override
  String get btcSetupCreateTitleShort => 'Opret ny tegnebog';

  @override
  String get btcSetupWalletNameHint => 'Tegnebogens navn';

  @override
  String get salControlUnavailable =>
      'Den funktion er ikke tilgængelig på denne skærm.';

  @override
  String get salChatWith => 'Chat med Sal';

  @override
  String get salUnavailable => 'Sal er ikke tilgængelig lige nu.';

  @override
  String get salDisclaimer =>
      'Faktuel AI-information. Ikke investeringsrådgivning.';

  @override
  String get salAskQuestionHint => 'Stil et spørgsmål';

  @override
  String get salStopResponse => 'Stop svar';

  @override
  String get salSendQuestion => 'Send spørgsmål';

  @override
  String get salPrivateDetailsRemoved => 'Private oplysninger fjernet';

  @override
  String get salPrivateInputBlocked =>
      'Fjern private oplysninger som tegnebogsadresser, gendannelsesfraser, e-mailadresser eller personlige kontobeløb, og stil derefter et generelt spørgsmål.';

  @override
  String get salAlreadyAccepted =>
      'Dette spørgsmål er allerede modtaget. Det har ikke brugt et spørgsmål mere af din daglige kvote.';

  @override
  String get salResponseStopped => 'Svar stoppet.';

  @override
  String get salResponseStoppedEarly =>
      'Svaret blev stoppet, før det var færdigt.';

  @override
  String get salResetNextDaily => 'ved næste daglige nulstilling';

  @override
  String salResetAt(String time, String day, String month) {
    return 'kl. $time den $day/$month';
  }

  @override
  String salDailyLimit(String reset) {
    return 'Du har brugt dagens spørgsmål. Din kvote nulstilles $reset. Du kan stadig søge i markeder.';
  }

  @override
  String salRetryInMinutes(int minutes) {
    return 'om ca. $minutes minutter';
  }

  @override
  String get salRetryInAMinute => 'om ca. et minut';

  @override
  String get salRetryInAMoment => 'om et øjeblik';

  @override
  String salRateLimited(String when) {
    return 'Du har nået din grænse for spørgsmål indtil videre. Spørg igen $when.';
  }

  @override
  String get salCouldNotCompose =>
      'Beklager, jeg kunne ikke sætte det sammen lige nu. Vil du omformulere?';

  @override
  String get salStubReceiveLightning =>
      'Tryk på Modtag i Kute, og vælg forbrugstegnebogen. Du kan dele dens Lightning-adresse eller QR-kode. For at bede om et bestemt beløb skal du åbne “Flere muligheder”, vælge “Anmod om et bestemt beløb”, indtaste beløbet og trykke på “Opret anmodning”. Del anmodningen eller QR-koden med afsenderen. En almindelig Bitcoin-, hardware- eller visningskonto modtager on-chain. Vælg forbrugstegnebogen for at modtage via Lightning.';

  @override
  String get salStubReceiveBitcoin =>
      'Tryk på Modtag i Kute, og vælg den konto, der skal modtage Bitcoin. Del dens Bitcoin-adresse eller QR-kode med afsenderen. Forbrugstegnebogen understøtter også Lightning. En almindelig Bitcoin-konto modtager direkte on-chain.';

  @override
  String get salStubSendBuy =>
      'Tryk på Modtag i Kute for at få Bitcoin fra en anden tegnebog. For at købe skal du trykke på Køb på Hjem og følge købsforløbet med Cash App. For at sende skal du trykke på Send, vælge kildekontoen, indtaste beløbet og derefter scanne eller indsætte modtageren i “Send til”. Gennemse destination og gebyr, og bekræft derefter betalingen. Almindelige Bitcoin-konti sender on-chain. Forbrugstegnebogen understøtter også Lightning. At åbne en position på bitcoin i Investering lægger ikke Bitcoin i en tegnebog.';

  @override
  String get salStubWallets =>
      'Kute har en forbrugstegnebog til Bitcoin og Lightning. Under Tilføj tegnebog opretter “Bitcoin-tegnebog” en separat on-chain-konto med en ny gendannelsesfrase på 12 ord eller gendanner en eksisterende frase. Dens backup vises separat under Seeds. Visningskonti overvåger Bitcoin uden at gemme signeringsnøgler. Hold alle gendannelsesord private, og indtast dem kun på skærmen til gendannelse af tegnebog, aldrig i Sal.';

  @override
  String get salStubLimitOrder =>
      'En limitordre fastsætter den højeste pris, du vil betale ved køb, eller den laveste pris, du vil acceptere ved salg. Den kan blive delvist udført eller forblive uudført, hvis markedet ikke når den pris.';

  @override
  String get salStubLeverage =>
      'Gearing skaber en eksponering, der er større end den margin, der understøtter en position. Den forstørrer gevinster og tab. Likvidation kan ske, når marginen ikke længere opfylder markedets vedligeholdelseskrav.';

  @override
  String get salStubFunding =>
      'Perpetual-kontrakter har intet udløb. Funding-betalinger mellem long- og short-positioner hjælper med at holde kontraktprisen tæt på referenceprisen. Satsen, og hvem der betaler, kan ændre sig.';

  @override
  String get salStubRecoveryPhrase =>
      'En gendannelsesfrase kan gendanne adgangen til en tegnebog. Alle, der har den, kan muligvis styre tegnebogen. Hold den privat, og indsæt den aldrig i Sal eller en supportchat.';

  @override
  String get salStubApy =>
      'ÅOP beskriver et årligt afkast inklusive rentes rente. En vist sats kan ændre sig og er ingen garanti for fremtidigt afkast.';

  @override
  String get salStubPredictionMarket =>
      'Et forudsigelsesmarked handler kontrakter knyttet til en bestemt begivenhed. Markedets offentliggjorte afgørelsesregler bestemmer resultatet. Priserne afspejler handelsaktivitet og er ingen garanti for udfaldet.';

  @override
  String get salStubStocksPerps =>
      'En aktie repræsenterer ejerskab i en virksomhed. En perpetual-kontrakt er et derivat uden udløb og kan indebære funding- og likvidationsrisiko. En aktiebaseret perpetual giver ikke ejerskab af virksomhedens aktier.';

  @override
  String get salStubOffline =>
      'Sal kan ikke hente aktuel offentlig information lige nu. Prøv igen om lidt. Du kan stadig stille et generelt spørgsmål om ordretyper, gearing eller forudsigelsesmarkeder.';

  @override
  String get salStubLiveUnavailable => 'Live-information er ikke tilgængelig.';

  @override
  String searchNoResultsFor(String query) {
    return 'Ingen resultater for “$query”';
  }

  @override
  String get searchTypeToSearchMarkets => 'Skriv for at søge i markeder';

  @override
  String get searchMarketsHint => 'Søg i markeder';

  @override
  String get searchYourWallet => 'Søg i din tegnebog';

  @override
  String get searchNoMatchingActivity => 'Ingen matchende aktivitet';

  @override
  String searchYourPosition(String outcome) {
    return 'Din position · $outcome';
  }

  @override
  String searchMoreWaysToTrade(int count, String ticker) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måder mere at handle $ticker på',
      one: '1 måde mere at handle $ticker på',
    );
    return '$_temp0';
  }

  @override
  String get searchSearchingMarkets => 'Søger i markeder…';

  @override
  String get searchFilterAll => 'Alle';

  @override
  String get searchSearching => 'Søger…';

  @override
  String get salViewMarket => 'Se marked';

  @override
  String get salPredictionsMarket => 'Forudsigelser-marked';

  @override
  String get salMarket => 'Marked';

  @override
  String get salStockLinkedInvestingMarket => 'Aktiebaseret Investering-marked';

  @override
  String get salCryptoInvestingMarket => 'Krypto-marked i Investering';

  @override
  String get salSpotMarket => 'Spotmarked';

  @override
  String get salStockLinkedSpotMarket => 'Aktiebaseret spotmarked';

  @override
  String get salInvestingMarket => 'Investering-marked';

  @override
  String salSemanticsLabel(String label) {
    return 'Sal. $label';
  }

  @override
  String get salSectionPublicActivity => 'Offentlig aktivitet';

  @override
  String get salMarkPrice => 'Markpris';

  @override
  String get salResolutionRules => 'Afgørelsesregler';

  @override
  String get salStockLinkedDisclaimer =>
      'Aktiebaseret produkt, ikke ejerskab af de underliggende aktier.';

  @override
  String salAsOf(String date) {
    return 'Pr. $date';
  }

  @override
  String get salShowLess => 'Vis mindre';

  @override
  String salShowMore(int count) {
    return 'Vis $count mere';
  }

  @override
  String salTransactionDate(String date) {
    return 'Transaktion: $date';
  }

  @override
  String salDisclosedDate(String date) {
    return 'Offentliggjort: $date';
  }

  @override
  String get salCouldNotOpenSource => 'Kunne ikke åbne denne kilde.';

  @override
  String get tnPredictionWon => 'Forudsigelse vundet';

  @override
  String get tnPredictionLost => 'Forudsigelse tabt';

  @override
  String get tnPredictionSettled => 'Forudsigelse afregnet';

  @override
  String get tnPredictionBought => 'Forudsigelse købt';

  @override
  String get tnPredictionSold => 'Forudsigelse solgt';

  @override
  String get tnTradeClosedProfit => 'Handel lukket med gevinst';

  @override
  String get tnTradeClosed => 'Handel lukket';

  @override
  String get tnClosingFill => 'Lukkende udførelse';

  @override
  String get tnSettlementPayout => 'Afregningsudbetaling';

  @override
  String get tnPositionCostBasis => 'Positionens anskaffelsessum';

  @override
  String get tnReturnLessCost => 'Afkast minus anskaffelsessum';

  @override
  String get tnProfitDetails => 'Gevinstdetaljer';

  @override
  String get tnFeesMayAffect => 'Yderligere gebyrer kan påvirke nettogevinsten';

  @override
  String get tnResult => 'Resultat';

  @override
  String get tnCheckClaimStatus =>
      'Åbn Positioner for at tjekke indløsningsstatus';

  @override
  String get tnNetProfit => 'Nettogevinst';

  @override
  String get tnTradingPnl => 'Handelsgevinster';

  @override
  String get tnAllTradingFees => 'Alle handelsgebyrer';

  @override
  String get tnFunding => 'Funding modtaget / betalt';

  @override
  String get tnIncludes => 'Inkluderer';

  @override
  String get tnIncludesAllCloses =>
      'Åbning, delvise lukninger og endelig lukning';

  @override
  String get tnClosedPnlExchange => 'Lukkede gevinster (børs)';

  @override
  String get tnFillFee => 'Udførelsesgebyr';

  @override
  String get tnFilledSize => 'Udført størrelse';

  @override
  String get tnFillPrice => 'Udførelsespris';

  @override
  String get tnAccounting => 'Regnskab';

  @override
  String get tnSeeTradeHistory =>
      'Se handelshistorik for alle gebyrer og funding';

  @override
  String get tnClaimCredited => 'Indløsning krediteret';

  @override
  String get tnAverageFillPrice => 'Gennemsnitlig udførelsespris';

  @override
  String get tnTransaction => 'Transaktion';

  @override
  String get tnFullPosition => 'Hele positionen';

  @override
  String get tnPrediction => 'Forudsigelse';

  @override
  String txValueAtTx(String value, String change) {
    return 'Værdi ved tx: $value  ($change %)';
  }

  @override
  String get txTypeToken => 'Token';

  @override
  String get txTypeOnChainWithdrawal => 'On-chain-udbetaling';

  @override
  String get txTypeOnChain => 'On-chain';

  @override
  String get txTypeUnknown => 'Ukendt';

  @override
  String get openInvestPlacementFailed => 'Afgivelse mislykkedes';

  @override
  String get openInvestUpdatingPosition => 'Opdaterer position…';

  @override
  String get openInvestOpenPredictions => 'Åbne forudsigelser';

  @override
  String get openInvestPositionsUnavailable => 'Positioner ikke tilgængelige';

  @override
  String get openInvestNoOpenPredictions => 'Ingen åbne forudsigelser';

  @override
  String get openInvestNoOpenInvestments => 'Ingen åbne investeringer';

  @override
  String openInvestHeld(String amount) {
    return '$amount beholdt';
  }

  @override
  String get walletNotFound => 'Tegnebog ikke fundet';

  @override
  String get settingsSupportInfo => 'Supportinfo';

  @override
  String get settingsAppVersion => 'Appversion';

  @override
  String get settingsAffiliateId => 'Brugernummer';

  @override
  String get settingsAffiliateIdNotRegistered => 'Ikke registreret endnu';

  @override
  String get feeVendorLightningRouting => 'Lightning-routing';

  @override
  String liveSince(String time) {
    return 'siden $time';
  }

  @override
  String get jadeBluetoothPermission =>
      'Bluetooth-tilladelse nægtet. Slå den til i Indstillinger.';

  @override
  String get jadeBluetoothOff =>
      'Bluetooth er ikke tilgængelig. Slå Bluetooth til, og prøv igen.';

  @override
  String get jadeScanFailed => 'Bluetooth-søgning mislykkedes. Prøv igen.';

  @override
  String get jadeDisconnected =>
      'Jade mistede forbindelsen. Forbind igen, og prøv igen.';

  @override
  String get jadePinAuthFailed => 'PIN-godkendelse mislykkedes. Prøv igen.';

  @override
  String get jadeNotConnected => 'Jade er ikke forbundet eller godkendt';

  @override
  String get jadeCancelledOnDevice =>
      'Handlingen blev annulleret på Jade-enheden.';

  @override
  String get jadeBadParams => 'Ugyldige parametre sendt til Jade. Prøv igen.';

  @override
  String get jadeCommunicationError =>
      'Kommunikationsfejl med Jade. Forbind igen.';

  @override
  String get jadeLocked => 'Jade er ikke låst op. Indtast din PIN-kode.';

  @override
  String get jadeWrongPin =>
      'Forkert PIN-kode indtastet. Bemærk: 3 mislykkede forsøg nulstiller enheden.';

  @override
  String get jadeNotAJade =>
      'Enheden er ikke en Blockstream Jade. Tjek din enhed.';

  @override
  String get jadeNotFound =>
      'Ingen Jade fundet. Tjek:\n1. At Jade er tændt\n2. At Bluetooth er slået til på Jade og din telefon\n\nTip: Du kan også bruge QR-tilstand til at scanne din xpub.';

  @override
  String get jadePinServerUnreachable =>
      'Kan ikke nå PIN-serveren. Tjek din internetforbindelse, eller brug QR-tilstand.';

  @override
  String get jadePinServerEmpty =>
      'PIN-serveren returnerede et tomt svar. Tjek din internetforbindelse, eller prøv QR-tilstand.';

  @override
  String get jadePinServerBlockstream =>
      'Kan ikke nå Blockstreams PIN-server. Tjek din internetforbindelse, eller brug QR-tilstand i stedet.';

  @override
  String get betConfirmedAppearing =>
      'Bekræftet. Vises snart i dine forudsigelser…';

  @override
  String get hlDepositArrivedPricesMoved =>
      'Din indbetaling er ankommet. Priserne har flyttet sig, siden du bekræftede. Åbn ordren igen for at afgive den.';

  @override
  String get hlFundsTimeout => 'Midlerne ankom ikke i tide. Prøv igen.';

  @override
  String get betAutofireFundsTimeout =>
      'Dine midler er sikre i din Polymarket-saldo, men forudsigelsen kunne ikke afgives automatisk. Åbn Forudsigelser, og tryk for at afgive den igen. Det bør gå med det samme.';

  @override
  String get betAutofireBookUnavailable =>
      'Kunne ikke nå Polymarket for at afgive forudsigelsen. Dine midler er sikre i din Polymarket-saldo. Prøv igen.';

  @override
  String get moveInvestingDepositsUnavailable =>
      'Indbetalinger til Investering er midlertidigt utilgængelige.';

  @override
  String get movePredictionsWalletNotReady =>
      'Forudsigelser-tegnebogen er ikke klar endnu.';

  @override
  String get predictionsUnreachableNothingSent =>
      'Forudsigelser kan ikke nås lige nu. Intet blev sendt. Tjek din forbindelse, og prøv igen.';

  @override
  String get moveDepositRouteUnavailable =>
      'Denne indbetalingsrute er midlertidigt utilgængelig. Prøv igen senere.';

  @override
  String get moveWalletNotReady =>
      'Tegnebogen er ikke klar endnu. Prøv igen om lidt.';

  @override
  String get moveSelectCurrency => 'Vælg valuta';

  @override
  String get moveLedgerMakeFundsAvailable =>
      'Åbn Forudsigelser, og vælg Gør midler tilgængelige for at bekræfte på din Ledger.';

  @override
  String get moveEstimatedConversionCost => 'Estimeret omregningsomkostning';

  @override
  String get moveNotQuoted => 'Ikke prissat';

  @override
  String get moveCashAppMayCharge => 'Cash App kan opkræve yderligere gebyrer.';

  @override
  String get moveAvailableCaption => 'tilgængelig';

  @override
  String moveFeeAbout(String amount) {
    return 'Gebyr ca. $amount';
  }

  @override
  String moveActionWithAmount(String action, String amount) {
    return '$action $amount';
  }

  @override
  String moveAmountFrom(String amount, String source) {
    return '$amount fra $source';
  }

  @override
  String moveAmountTo(String amount, String destination) {
    return '$amount til $destination';
  }

  @override
  String get moveBankComingSoon => 'Bankoverførsler kommer snart.';

  @override
  String get moveShownBeforeSigning => 'Vises før signering';

  @override
  String get movePurchaseFee => 'Købsgebyr';

  @override
  String get moveAddFunds => 'Tilføj midler';

  @override
  String get moveHintAWallet => 'en tegnebog';

  @override
  String moveHintTwo(String first, String second) {
    return '$first eller $second';
  }

  @override
  String moveHintFrom(String list) {
    return 'Vælg, hvor pengene kommer fra: $list.';
  }

  @override
  String get moveBuyFrom => 'Køb fra';

  @override
  String get moveMoveFrom => 'Flyt fra';

  @override
  String get moveMoveTo => 'Flyt til';

  @override
  String get moveSelectedBadge => 'VALGT';

  @override
  String durationShortMinutes(int count) {
    return '$count min';
  }

  @override
  String get predictLiveRound => 'Live-runde';

  @override
  String predictUpOrDown(String asset, int minutes) {
    return '$asset op eller ned $minutes min';
  }

  @override
  String predictTargetPrice(String price) {
    return 'Mål $price';
  }

  @override
  String get predictPastRounds => 'Tidligere runder';

  @override
  String get predictNoOpenMarketsCategory =>
      'Ingen åbne markeder i denne kategori lige nu';

  @override
  String predictSharesCount(String count) {
    return '$count andele';
  }

  @override
  String predictStartsIn(String time) {
    return 'Starter om $time';
  }

  @override
  String predictLiveEndsIn(String time) {
    return 'Live · Slutter om $time';
  }

  @override
  String predictEndsIn(String time) {
    return 'Slutter om $time';
  }

  @override
  String get predictYesChance => 'Chance for ja';

  @override
  String predictOutcomeLeading(String outcome) {
    return '$outcome fører';
  }

  @override
  String get betSlipBalanceUpdating => 'Opdaterer saldo…';

  @override
  String betSlipAvailableAmount(String amount) {
    return 'Tilgængelig $amount';
  }

  @override
  String get betSlipAdvancedTitle => 'Avanceret forudsigelse';

  @override
  String betSlipLimitAt(String price) {
    return 'Limit · $price';
  }

  @override
  String get betSlipLimitExplainer =>
      'Venter til din pris, indtil den udføres, eller du annullerer den. Den bliver måske aldrig udført.';

  @override
  String betSlipMarketExplainer(String slippage) {
    return 'Udføres med det samme til den aktuelle markedspris og betaler op til $slippage % mere, hvis prisen flytter sig, før den lander.';
  }

  @override
  String get slipExpertSettings => 'Ekspertindstillinger';

  @override
  String get betSlipEstimatedShares => 'Estimerede andele';

  @override
  String get betSlipFromPredictions => 'Fra Forudsigelser';

  @override
  String marketCardStartsIn(String time) {
    return 'Starter om $time';
  }

  @override
  String marketCardStartsOn(String date) {
    return 'Starter $date';
  }

  @override
  String get marketCardSoon => 'snart';

  @override
  String get pmOrdersConnectLedger =>
      'Forbind handel i Forudsigelser for denne Ledger for at indlæse ordrer.';

  @override
  String get pmOrdersCancelAllFailed =>
      'Kunne ikke annullere alle ordrer. Prøv igen.';

  @override
  String get ordersCancelAll => 'Annuller alle';

  @override
  String get betHistoryTitle => 'Historik over forudsigelser';

  @override
  String get betHistoryEmpty => 'Ingen forudsigelser endnu';

  @override
  String get betHistoryEmptyBody =>
      'Dine afgivne, vundne og tabte forudsigelser vises her.';

  @override
  String groupNoMatchesIn(String title) {
    return 'Ingen resultater i $title';
  }

  @override
  String groupSearchIn(String title) {
    return 'Søg i $title';
  }

  @override
  String get clearRulesTitle => 'Markedsregler';

  @override
  String get clearRulesUnavailable =>
      'De fulde afgørelsesregler kunne ikke indlæses lige nu. Du kan stadig rydde denne position.';

  @override
  String get marketResolved => 'Marked afgjort';

  @override
  String get slipDependsOnPosition => 'Afhænger af din åbne position';

  @override
  String get slipEnterLimitPrice => 'Indtast en limitpris.';

  @override
  String get slipEnterStartEndPrices => 'Indtast start- og slutpriser.';

  @override
  String get slipScaleMinOrders => 'Scale kræver mindst 2 ordrer.';

  @override
  String get slipTwapDurationRange =>
      'Varigheden skal være mellem 5 minutter og 7 dage.';

  @override
  String get slipEnterTriggerPrice => 'Indtast en triggerpris.';

  @override
  String get slipTpAboveEntry => 'Take-profit skal være over indgangsprisen.';

  @override
  String get slipTpBelowEntry => 'Take-profit skal være under indgangsprisen.';

  @override
  String get slipSlBelowEntry => 'Stop-loss skal være under indgangsprisen.';

  @override
  String get slipSlAboveEntry => 'Stop-loss skal være over indgangsprisen.';

  @override
  String get slipTrailingBelow100 => 'Indtast en trailing-afstand under 100 %.';

  @override
  String get slipEnterTrailingDistance => 'Indtast en trailing-afstand.';

  @override
  String get slipEnterActivationPrice => 'Indtast en aktiveringspris.';

  @override
  String slipYouHold(String size, String coin, String value) {
    return 'Du har $size $coin ($value).';
  }

  @override
  String slipYouHoldNone(String coin) {
    return 'Du har ingen $coin at sælge.';
  }

  @override
  String get slipWaitingForPrice => 'Venter på en pris…';

  @override
  String slipAdvancedTitle(String side, String coin) {
    return '$side $coin · Avanceret';
  }

  @override
  String get slipMarketOrder => 'Markedsordre';

  @override
  String get slipLimitOrder => 'Limitordre';

  @override
  String get slipReduceOnly => 'Kun reduktion';

  @override
  String get slipTakeProfitStopLoss => 'Take profit / stop loss';

  @override
  String get slipPostOnly => 'Kun post';

  @override
  String slipMaxSlippageSummary(String percent) {
    return '$percent % maks. slippage';
  }

  @override
  String get slipScaleOrder => 'Scale-ordre';

  @override
  String get slipStopLimit => 'Stop limit';

  @override
  String get slipStopMarket => 'Stop market';

  @override
  String get slipTakeLimit => 'Take limit';

  @override
  String get slipTakeMarket => 'Take market';

  @override
  String get slipTwapOrder => 'TWAP-ordre';

  @override
  String get slipScale => 'Scale';

  @override
  String get slipProtectPosition => 'Beskyt denne position';

  @override
  String get slipAttachTrailing => 'Tilføj trailing stop';

  @override
  String get slipTrailingExplainLong =>
      'Følger toppen og sælger positionen, når prisen falder med din afstand. Afgives, så snart ordren er udført.';

  @override
  String get slipTrailingExplainShort =>
      'Følger bunden og køber positionen tilbage, når prisen stiger med din afstand. Afgives, så snart ordren er udført.';

  @override
  String get slipPercent => 'Procent';

  @override
  String get slipDistancePercent => 'Afstand (%)';

  @override
  String get slipDistance => 'Afstand';

  @override
  String get slipActivationPrice => 'Aktiveringspris';

  @override
  String get slipStartFollowingAtPrice => 'Begynd at følge ved en pris';

  @override
  String slipTrailingNotPlaced(String reason) {
    return 'Ordren blev udført, men trailing stop blev ikke afgivet: $reason';
  }

  @override
  String get slipCross => 'Cross';

  @override
  String get slipIsolated => 'Isoleret';

  @override
  String slipMaxLeverage(String leverage) {
    return 'Maks. ${leverage}x';
  }

  @override
  String get slipIsolatedOnly =>
      'Kun isoleret margin. Dette marked understøtter ikke cross-margin.';

  @override
  String slipHeld(String amount) {
    return 'Beholdt: $amount';
  }

  @override
  String get slipTotalMargin => 'Samlet margin';

  @override
  String get slipStartPrice => 'Startpris';

  @override
  String get slipEndPrice => 'Slutpris';

  @override
  String get slipNumberOfOrders => 'Antal ordrer';

  @override
  String get slipTwapMinutes => 'Varighed (minutter, min. 5)';

  @override
  String get slipRandomizeTiming => 'Tilfældig timing af delordrer';

  @override
  String get slipTriggerPrice => 'Triggerpris';

  @override
  String get slipPostOnlyOption => 'Kun post (maker, ALO)';

  @override
  String get slipReduceOnlyOption =>
      'Kun reduktion (åbner aldrig en ny position)';

  @override
  String get slipTimeInForce => 'Gyldighed';

  @override
  String get slipAttachTpSl => 'Tilføj take-profit / stop-loss';

  @override
  String get slipTakeProfitPrice => 'Take-profit-pris';

  @override
  String get slipStopLossPrice => 'Stop-loss-pris';

  @override
  String get slipVerbBuys => 'køber';

  @override
  String get slipVerbSells => 'sælger';

  @override
  String get slipVerbGoesLong => 'går long';

  @override
  String get slipVerbGoesShort => 'går short';

  @override
  String get slipMarginCross => 'cross';

  @override
  String get slipMarginIsolated => 'isoleret';

  @override
  String slipLeverageSuffix(String leverage, String mode) {
    return ' med ${leverage}x $mode-margin';
  }

  @override
  String get slipReduceSentence =>
      ' Den kan kun reducere din position, aldrig åbne en.';

  @override
  String get slipTpSlSentence =>
      ' En take-profit og en stop-loss er tilknyttet og lukker positionen, når de rammes.';

  @override
  String slipAction(String verb, String coin, String leverage) {
    return '$verb $coin$leverage';
  }

  @override
  String slipSliceAction(String verb, String coin, String leverage) {
    return '$verb en del af $coin$leverage';
  }

  @override
  String slipExplainMarket(String slippage, String action, String extra) {
    return 'Udføres nu til den bedste tilgængelige pris, op til $slippage % fra den aktuelle pris. Den $action.$extra';
  }

  @override
  String get slipTifIoc => ' Alt, der ikke udføres med det samme, annulleres.';

  @override
  String get slipTifAlo =>
      ' Den venter altid i ordrebogen (kun post), så den betaler maker-gebyret.';

  @override
  String get slipTifGtc =>
      ' Den venter i ordrebogen, indtil den udføres eller annulleres.';

  @override
  String slipExplainLimit(String price, String action, String extra) {
    return 'Venter til $price og udføres kun til den pris eller bedre. Den $action.$extra';
  }

  @override
  String slipExplainScale(
      int count, String start, String end, String action, String extra) {
    return 'Afgiver $count limitordrer fordelt mellem $start og $end. Hver $action.$extra';
  }

  @override
  String slipExplainTwap(int minutes, String action, String extra) {
    return 'Deler ordren op i små markedsordrer over $minutes minutter for at følge gennemsnitsprisen. Den $action.$extra';
  }

  @override
  String slipExplainStopMarket(
      String coin, String trigger, String action, String extra) {
    return 'Venter, indtil $coin handles til $trigger, og sender derefter en markedsordre, der $action.$extra';
  }

  @override
  String slipExplainStopLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Venter, indtil $coin handles til $trigger, og afgiver derefter en limitordre til $limit, der $action.$extra';
  }

  @override
  String slipExplainTakeMarket(
      String coin, String trigger, String action, String extra) {
    return 'Tager gevinst: når $coin når $trigger, sendes en markedsordre, der $action.$extra';
  }

  @override
  String slipExplainTakeLimit(
      String coin, String trigger, String limit, String action, String extra) {
    return 'Tager gevinst: når $coin når $trigger, afgives en limitordre til $limit, der $action.$extra';
  }

  @override
  String get slipPositionValue => 'Positionsværdi';

  @override
  String get slipEstLiquidation => 'Est. likvidation';

  @override
  String get slipNotional => 'Nominel værdi';

  @override
  String get slipEstEntry => 'Est. indgang';

  @override
  String get slipRange => 'Interval';

  @override
  String slipLegsCount(int count) {
    return '$count ben';
  }

  @override
  String get slipOver => 'Over';

  @override
  String slipMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get slipTrigger => 'Trigger';

  @override
  String get slipLiqNoteCross =>
      'Estimeret ud fra din kontos egenkapital, din gearing og Hyperliquids vedligeholdelsesmargin (halvdelen af den indledende margin ved maks. gearing). Andre positioner, gebyrer og funding flytter den. Børsen fastsætter det endelige tal efter udførelse.';

  @override
  String get slipLiqNoteIsolated =>
      'Estimeret ud fra din margin, din gearing og Hyperliquids vedligeholdelsesmargin (halvdelen af den indledende margin ved maks. gearing). Gebyrer, funding og trin for store positioner flytter den. Børsen fastsætter det endelige tal efter udførelse.';

  @override
  String slipWideSpread(String percent) {
    return 'Bredt spread: $percent %. Markedsordrer her kan blive udført mærkbart væk fra midterprisen.';
  }

  @override
  String slipCtaLimit(String side, String coin) {
    return 'Afgiv limit: $side $coin';
  }

  @override
  String slipCtaScale(int count, String side) {
    return 'Afgiv $count skalerede $side-ordrer';
  }

  @override
  String slipCtaTwap(int minutes) {
    return 'Start TWAP · $minutes min';
  }

  @override
  String get slipCtaStop => 'Afgiv stopordre';

  @override
  String get slipCtaTakeProfit => 'Afgiv take-profit';

  @override
  String get closeMarketUnavailable =>
      'Marked ikke tilgængeligt. Prøv igen senere.';

  @override
  String get closeOrderDetailsUnavailable =>
      'Ordredetaljer er ikke tilgængelige for dette marked.';

  @override
  String closeTitle(String coin) {
    return 'Luk $coin';
  }

  @override
  String closeNowPercent(int percent) {
    return 'Luk $percent % nu';
  }

  @override
  String get closeMarketCta => 'Afgiv markedslukning';

  @override
  String get closeLimitCta => 'Afgiv limitlukning';

  @override
  String get closeStopMarketCta => 'Afgiv stop market-lukning';

  @override
  String get closeStopLimitCta => 'Afgiv stop limit-lukning';

  @override
  String get closeTakeMarketCta => 'Afgiv take market-lukning';

  @override
  String get closeTakeLimitCta => 'Afgiv take limit-lukning';

  @override
  String get closeTwapCta => 'Afgiv TWAP-lukning';

  @override
  String get closeTwapMinutes => 'Varighed (minutter, 5–10080)';

  @override
  String get trailingClose => 'Luk';

  @override
  String get trailingFollowsLowBuys =>
      'Følger bunden og køber, når prisen stiger med din trailing-afstand.';

  @override
  String get trailingFollowsHighSells =>
      'Følger toppen og sælger, når prisen falder med din trailing-afstand.';

  @override
  String get trailingDistance => 'Trailing-afstand';

  @override
  String get trailingDistanceUsd => 'Afstand (USD)';

  @override
  String get trailingActivationPriceUsd => 'Aktiveringspris (USD)';

  @override
  String get trailingPlace => 'Afgiv trailing stop';

  @override
  String get hlOrdersEmpty =>
      'Ingen ventende ordrer.\nOrdrer, der ikke udføres med det samme, vises her.';

  @override
  String get hlOrdersStop => 'Stop';

  @override
  String get hlOrdersReduceOnly => 'Kun reduktion';

  @override
  String get hlOrdersTrailingStopMarket => 'Trailing stop market';

  @override
  String get hlNoHistoryYet => 'Ingen historik endnu';

  @override
  String get hlClosePosition => 'Luk position';

  @override
  String get hlLongsPayShorts => 'Longs betaler shorts';

  @override
  String get hlShortsPayLongs => 'Shorts betaler longs';

  @override
  String get hlChartEntry => 'Indgang';

  @override
  String get hlChartLiq => 'Likv.';

  @override
  String hlChartYourEntry(String price) {
    return 'Din indgang $price';
  }

  @override
  String hlChartLiquidationCaption(String price) {
    return 'Likvidation $price';
  }

  @override
  String get hlPositionYouPutIn => 'Dit indskud';

  @override
  String hlPositionLeverage(String leverage) {
    return '${leverage}x gearing';
  }

  @override
  String get hlPositionNoLeverage => 'Ingen gearing';

  @override
  String hlPositionWorthNow(String amount) {
    return 'Værd $amount nu';
  }

  @override
  String hlPositionProfit(String amount, String percent) {
    return 'Gevinst $amount ($percent)';
  }

  @override
  String hlPositionLoss(String amount, String percent) {
    return 'Tab $amount ($percent)';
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
  String get hlBuyLimit => 'Købslimit';

  @override
  String get hlSellLimit => 'Salgslimit';

  @override
  String get hlOrderBookUnavailable => 'Ordrebog ikke tilgængelig';

  @override
  String get hlOrderBook => 'Ordrebog';

  @override
  String get hlEmptyBook => 'Tom ordrebog';

  @override
  String get hlSpread => 'Spread';

  @override
  String get hlRecentTrades => 'Seneste handler';

  @override
  String get hlWaitingNextTrade => 'Venter på næste handel';

  @override
  String get hlMark => 'Mark';

  @override
  String get hlOpenInterest => 'Open interest';

  @override
  String get hlFunding => 'Funding';

  @override
  String hlChartBoughtSize(String size) {
    return 'Købte $size';
  }

  @override
  String hlChartSoldSize(String size) {
    return 'Solgte $size';
  }

  @override
  String get hlChartYouTraded => 'Du handlede her';

  @override
  String get hlChartYouBought => 'Du købte her';

  @override
  String get hlChartYouSold => 'Du solgte her';

  @override
  String hlChartOpenedLong(String size) {
    return 'Åbnede long $size';
  }

  @override
  String hlChartOpenedShort(String size) {
    return 'Åbnede short $size';
  }

  @override
  String hlChartAddedLong(String size) {
    return 'Lagde til long $size';
  }

  @override
  String hlChartAddedShort(String size) {
    return 'Lagde til short $size';
  }

  @override
  String hlChartReducedLong(String size) {
    return 'Reducerede long $size';
  }

  @override
  String hlChartReducedShort(String size) {
    return 'Reducerede short $size';
  }

  @override
  String hlChartClosedLong(String size) {
    return 'Lukkede long $size';
  }

  @override
  String hlChartClosedShort(String size) {
    return 'Lukkede short $size';
  }

  @override
  String hlChartFlippedLong(String size) {
    return 'Vendte til long $size';
  }

  @override
  String hlChartFlippedShort(String size) {
    return 'Vendte til short $size';
  }

  @override
  String hlChartLiquidatedSize(String size) {
    return 'Likvideret $size';
  }

  @override
  String get hlChartYouWentLong => 'Du gik long her';

  @override
  String get hlChartYouWentShort => 'Du gik short her';

  @override
  String get hlChartYouClosedHere => 'Du lukkede her';

  @override
  String get hlWithdrawalsUnavailable =>
      'Udbetalinger er midlertidigt utilgængelige. Prøv igen senere.';

  @override
  String get hlNoMarketsNow => 'Ingen markeder at vise lige nu';

  @override
  String hlChartFillTitle(String action, String coin, String price) {
    return '$action$coin til $price';
  }

  @override
  String get ledgerSummaryOrder => 'Ordre';

  @override
  String get ledgerSummaryReduceOnly => 'Kun reduktion';

  @override
  String get ledgerSummaryTrailingDistance => 'Trailing-afstand';

  @override
  String get ledgerSummaryActivation => 'Aktivering';

  @override
  String get ledgerSummaryImmediately => 'Med det samme';

  @override
  String get ledgerSummaryActivationFeeMax =>
      'Netværkets aktiveringsgebyr (maksimum)';

  @override
  String get ledgerActionMakeFundsAvailable => 'Gør midler klar til udbetaling';

  @override
  String get ledgerActionWithdrawToBitcoin =>
      'Hæv til din Ledger Bitcoin-tegnebog';

  @override
  String ledgerTrailingStopSubtitle(String side, String size) {
    return '$side · Trailing stop · $size';
  }

  @override
  String get ledgerFiveMinuteMarkets => '5-minutters markeder';

  @override
  String get builderSetAmount => 'Angiv beløb';

  @override
  String get builderOrderNotPlaced => 'Ordren kunne ikke afgives.';

  @override
  String get builderBetNotPlaced => 'Forudsigelsen kunne ikke afgives.';

  @override
  String get builderMarketGone => 'Dette marked er ikke længere tilgængeligt.';

  @override
  String get builderStepBuild => 'Byg portefølje';

  @override
  String get builderStepAmounts => 'Angiv beløb';

  @override
  String get builderStepReview => 'Gennemse og afgiv';

  @override
  String get builderClearSearch => 'Ryd søgning';

  @override
  String get builderSearchCoinsStocks => 'Søg i mønter og aktier';

  @override
  String get builderNoMarketsNow => 'Ingen markeder lige nu.';

  @override
  String get builderNoMarketsFound => 'Ingen markeder fundet.';

  @override
  String get builderMarketsLoadFailed =>
      'Markederne kunne ikke indlæses. Prøv igen senere.';

  @override
  String get builderSelectMarkets => 'Vælg markeder';

  @override
  String builderContinueSelected(int count) {
    return 'Fortsæt · $count valgt';
  }

  @override
  String get builderChooseMarkets =>
      'Vælg markeder for at bygge din portefølje.';

  @override
  String get builderReviewPortfolio => 'Gennemse portefølje';

  @override
  String builderEditAmountSemantics(String amount) {
    return 'Rediger beløb, $amount';
  }

  @override
  String builderBuySpot(String coin) {
    return 'Køb $coin · Spot';
  }

  @override
  String get builderRemoveMarket => 'Fjern marked';

  @override
  String builderFailedCount(int count) {
    return '$count mislykkedes. Se detaljer ovenfor.';
  }

  @override
  String get builderAllPlaced => 'Alt blev afgivet.';

  @override
  String builderAddToContinue(String amount) {
    return 'Tilføj $amount for at fortsætte.';
  }

  @override
  String builderPlacingProgress(int done, int total) {
    return 'Afgiver $done af $total';
  }

  @override
  String builderDoneOfTotal(int done, int total) {
    return '$done af $total';
  }

  @override
  String builderDepositTo(String pool) {
    return 'Indbetal til $pool';
  }

  @override
  String builderPlacePredictions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afgiv $count forudsigelser',
      one: 'Afgiv 1 forudsigelse',
    );
    return '$_temp0';
  }

  @override
  String builderPlaceOrders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afgiv $count ordrer',
      one: 'Afgiv 1 ordre',
    );
    return '$_temp0';
  }

  @override
  String builderAvailableIn(String amount, String pool) {
    return '$amount tilgængelig i $pool';
  }

  @override
  String get importEnterXpub => 'Indtast en xPub';

  @override
  String get importInvalidXpub => 'Ugyldigt format for udvidet offentlig nøgle';

  @override
  String importAlreadyImported(String name) {
    return 'Denne tegnebog er allerede importeret som \"$name\"';
  }

  @override
  String get importEnterAddress => 'Indtast en Bitcoin-adresse';

  @override
  String get importInvalidAddress => 'Ugyldigt Bitcoin-adresseformat';

  @override
  String get pdfNotTaxShort =>
      'Ikke et skattedokument. Kun til personlig orientering.';

  @override
  String pdfPage(String number) {
    return 'Side $number';
  }

  @override
  String pdfPageOf(String number, String count) {
    return 'Side $number af $count';
  }

  @override
  String get pdfTotalReceived => 'Modtaget i alt';

  @override
  String get pdfTotalSent => 'Sendt i alt';

  @override
  String get pdfNetFlow => 'Nettoflow';

  @override
  String get pdfOpeningBalance => 'Primosaldo';

  @override
  String pdfBefore(String date) {
    return 'Før $date';
  }

  @override
  String get pdfStartOfHistory => 'Start på historikken';

  @override
  String get pdfClosingBalance => 'Ultimosaldo';

  @override
  String get pdfOpeningPlusNet => 'Primo plus nettoflow';

  @override
  String get pdfFeesPaid => 'Betalte gebyrer';

  @override
  String pdfPlusVenueFees(String amount) {
    return 'Plus $amount i børsgebyrer';
  }

  @override
  String get pdfInvestingRealizedPnl => 'Realiseret P&L i Investering';

  @override
  String get pdfPredictionsNet => 'Netto i Forudsigelser';

  @override
  String get pdfSellsClaimsMinusBets =>
      'Salg og indløsninger minus forudsigelser';

  @override
  String get pdfPredictionsClaimed => 'Indløste forudsigelser';

  @override
  String pdfPlacedInBets(String amount) {
    return '$amount afgivet i forudsigelser';
  }

  @override
  String get pdfLargestTransaction => 'Største transaktion';

  @override
  String get pdfSummary => 'Oversigt';

  @override
  String get pdfSummaryDesc =>
      'Periodens totaler, saldi, gebyrer og realiserede resultater';

  @override
  String get pdfYearlyBreakdown => 'Fordeling pr. år';

  @override
  String get pdfYearlyDesc => 'Årlige og kvartalsvise totaler pr. kategori';

  @override
  String get pdfPortfolioOverview => 'Porteføljeoverblik';

  @override
  String get pdfPortfolioDesc => 'Fordeling på tegnebøger og transaktionstyper';

  @override
  String get pdfActivityAnalysis => 'Aktivitetsanalyse';

  @override
  String get pdfActivityDesc => 'Volumenmønstre og nøgletal';

  @override
  String get pdfActivityLedger => 'Aktivitetsjournal';

  @override
  String get pdfLedgerDesc =>
      'Tabeller pr. platform med alle posteringer i perioden';

  @override
  String get pdfActivityReport => 'Aktivitetsrapport';

  @override
  String pdfPeriodRange(String from, String to) {
    return '$from til $to';
  }

  @override
  String get pdfGenerated => 'Genereret';

  @override
  String get pdfWallets => 'Tegnebøger';

  @override
  String get pdfTransactions => 'Transaktioner';

  @override
  String get pdfDays => 'Dage';

  @override
  String get pdfBtcPrice => 'BTC-pris';

  @override
  String get pdfExecutiveSummary => 'Resumé';

  @override
  String get pdfContents => 'Indhold';

  @override
  String pdfCoversOne(String venue) {
    return 'Dækker $venue.';
  }

  @override
  String pdfCoversMany(String list, String last) {
    return 'Dækker $list og $last.';
  }

  @override
  String get pdfYear => 'År';

  @override
  String get pdfReceived => 'Modtaget';

  @override
  String get pdfReceivedUsd => 'Modtaget (USD)';

  @override
  String get pdfSent => 'Sendt';

  @override
  String get pdfSentUsd => 'Sendt (USD)';

  @override
  String get pdfTxs => 'Tx\'er';

  @override
  String get pdfCategory => 'Kategori';

  @override
  String get pdfValueUsd => 'Værdi (USD)';

  @override
  String get pdfShare => 'Andel';

  @override
  String get pdfAnnualSummary => 'Årsoversigt';

  @override
  String pdfQuarterlyBreakdown(String year) {
    return 'Fordeling pr. kvartal ($year)';
  }

  @override
  String get pdfCategoryBreakdown => 'Fordeling pr. kategori';

  @override
  String get pdfNotTaxTitle => 'Ikke et skattedokument';

  @override
  String get pdfTaxAdvice =>
      'Kontakt en kvalificeret skatterådgiver for vejledning om indberetningskrav i dit land. De viste transaktionsværdier afspejler muligvis ikke den præcise fiatværdi på tidspunktet for hver transaktion.';

  @override
  String get pdfNoActivity => 'Ingen aktivitet';

  @override
  String get pdfNet => 'Netto';

  @override
  String get pdfWallet => 'Tegnebog';

  @override
  String pdfAsOf(String date) {
    return 'Pr. $date';
  }

  @override
  String get pdfWalletAllocation => 'Fordeling på tegnebøger';

  @override
  String get pdfTransactionTypes => 'Transaktionstyper';

  @override
  String get pdfWalletBreakdown => 'Fordeling pr. tegnebog';

  @override
  String get pdfType => 'Type';

  @override
  String get pdfBalance => 'Saldo';

  @override
  String get pdfAllocation => 'Fordeling';

  @override
  String get pdfWalletTracked => 'Fulgt';

  @override
  String get pdfWalletHardware => 'Hardware';

  @override
  String get pdfWalletWatchOnly => 'Kun visning';

  @override
  String get pdfWalletStandard => 'Standard';

  @override
  String get pdfKeyMetrics => 'Nøgletal';

  @override
  String get pdfMostActiveWallet => 'Mest aktive tegnebog';

  @override
  String get pdfMostActiveMonth => 'Mest aktive måned';

  @override
  String get pdfLargestReceive => 'Største modtagelse';

  @override
  String get pdfLargestSend => 'Største afsendelse';

  @override
  String get pdfMedianTx => 'Median tx-størrelse';

  @override
  String get pdfActiveMonths => 'Aktive måneder';

  @override
  String get pdfActivityByDay => 'Aktivitet pr. dag';

  @override
  String pdfLedgerIntro(String from, String to) {
    return '$from til $to. Byttehandler og bankordrer viser begge aktiver. Deres afregningsoverførsler vises separat.';
  }

  @override
  String get pdfLedgerContinued => 'Aktivitetsjournal (fortsat)';

  @override
  String get pdfDate => 'Dato';

  @override
  String get pdfMarket => 'Marked';

  @override
  String get pdfDetails => 'Detaljer';

  @override
  String get pdfAmountUsd => 'Beløb (USD)';

  @override
  String get pdfAmount => 'Beløb';

  @override
  String get pdfRealizedPnl => 'Realiseret P&L';

  @override
  String get pdfFiatUsd => 'Fiat (USD)';

  @override
  String get pdfFee => 'Gebyr';

  @override
  String get pdfStatus => 'Status';

  @override
  String get pdfNoBalanceData => 'Ingen saldodata';

  @override
  String get pdfWeekdaysShort => 'man,tir,ons,tor,fre,lør,søn';

  @override
  String get pdfVenueInvesting => 'Investering (Hyperliquid)';

  @override
  String get pdfVenuePredictions => 'Forudsigelser (Polymarket)';

  @override
  String get pdfOther => 'Andet';

  @override
  String pdfRowSent(String rail) {
    return '$rail sendt';
  }

  @override
  String pdfRowReceived(String rail) {
    return '$rail modtaget';
  }

  @override
  String pdfRowPurchase(String provider) {
    return '$provider-køb';
  }

  @override
  String pdfRowSwap(String provider) {
    return '$provider-bytte';
  }

  @override
  String get pdfRowUnclaimedDeposit => 'Ikke-indløst indbetaling';

  @override
  String get pdfRowBankPurchase => 'Bankkøb';

  @override
  String get pdfRowBankWithdrawal => 'Bankudbetaling';

  @override
  String get pdfRowBitcoinDeposit => 'Bitcoin-indbetaling';

  @override
  String get pdfRowPredictionsReceived => 'Forudsigelser modtaget';

  @override
  String get pdfRowPredictionsDeposit => 'Forudsigelser indbetaling';

  @override
  String get pdfRowPredictionsWithdrawal => 'Forudsigelser udbetaling';

  @override
  String get pdfRowPredictionsBuy => 'Forudsigelser køb';

  @override
  String get pdfRowPredictionsSell => 'Forudsigelser salg';

  @override
  String get pdfRowPredictionsClaim => 'Forudsigelser indløsning';

  @override
  String get pdfCatExchange => 'Veksling';

  @override
  String get pdfStatusConfirmed => 'Bekræftet';

  @override
  String get pdfStatusPending => 'Afventer';

  @override
  String get pdfStatusUnclaimed => 'Ikke indløst';

  @override
  String get pdfStatusCompleted => 'Gennemført';

  @override
  String get pdfStatusFilled => 'Udført';

  @override
  String get pdfStatusFailed => 'Mislykkedes';

  @override
  String pdfFillsFees(int count, String fees) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count udførelser',
      one: '1 udførelse',
    );
    return '$_temp0, $fees i gebyrer';
  }

  @override
  String pdfEntriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posteringer',
      one: '1 postering',
    );
    return '$_temp0';
  }

  @override
  String pdfBtcPriceSuffix(String price) {
    return '. BTC-pris $price';
  }

  @override
  String pdfTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tx\'er',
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
      'Denne rapport er kun til personlig orientering. Den er ikke et skattedokument og kan være ufuldstændig eller unøjagtig.';

  @override
  String pdfShareSubject(String disclaimer) {
    return 'kute aktivitetsrapport. $disclaimer';
  }

  @override
  String get hlChartRangeMax => 'Maks';

  @override
  String get hlBookPrice => 'Pris';

  @override
  String get hlBookSize => 'Størrelse';

  @override
  String get hl24hHigh => '24 t høj';

  @override
  String get hl24hLow => '24 t lav';

  @override
  String get hl24hVolume => '24 t volumen';

  @override
  String hlFundingIn(int minutes) {
    return 'om $minutes min';
  }

  @override
  String hlFundingRateLine(String payer, String hourly, String annual) {
    return '$payer $hourly/t (≈ $annual årligt)';
  }

  @override
  String get chartIndFundingNote => 'Betalinger mellem long og short';

  @override
  String chartFundingNow(String hourly, String annual, String countdown) {
    return '$hourly/t (≈ $annual årligt) · $countdown';
  }

  @override
  String chartFundingCumulative(String value) {
    return 'Akkumuleret $value';
  }

  @override
  String get chartFundingEmpty => 'Ingen funding for disse datoer';

  @override
  String get chartFundingError => 'Funding kunne ikke indlæses';

  @override
  String get hlWideSpreadAck =>
      'Jeg forstår, at dette marked har et meget bredt spread lige nu.';

  @override
  String hlTwapOver(String size, int minutes) {
    return 'TWAP · $size over $minutes min';
  }

  @override
  String get ledgerNoPositionsYet => 'Ingen positioner endnu';

  @override
  String get pdfFooterTagline => 'kute. Selvforvaltet Bitcoin-tegnebog.';

  @override
  String get psbtShareText => 'Signer denne transaktion';

  @override
  String get usdSendAddressUnsupported =>
      'Dollar kan ikke sendes til denne adresse.';

  @override
  String get usdSendConvertedFromDollars => 'Omregnet fra dine dollar';

  @override
  String get polyPillTrending => 'Populært';

  @override
  String get polyPillBreaking => 'Seneste nyt';

  @override
  String get polyPillNew => 'Nyt';

  @override
  String get polyPillLive => 'Live';

  @override
  String get polyPillPolitics => 'Politik';

  @override
  String get polyPillSports => 'Sport';

  @override
  String get polyPillCrypto => 'Krypto';

  @override
  String get polyPillEconomy => 'Økonomi';

  @override
  String get polyPillWorld => 'Verden';

  @override
  String get polyPillMore => 'Mere';

  @override
  String get polySubAll => 'Alle';

  @override
  String get polySub5m => '5 min';

  @override
  String get polySub15m => '15 min';

  @override
  String get polySub1h => '1 time';

  @override
  String get polySub4h => '4 timer';

  @override
  String get polySubDaily => 'Dagligt';

  @override
  String get polySubWeekly => 'Ugentligt';

  @override
  String get polySubMonthly => 'Månedligt';

  @override
  String get polySubYearly => 'Årligt';

  @override
  String get polySubPreMarket => 'Før åbning';

  @override
  String get polySubFutures => 'Futures';

  @override
  String get polySubFinance => 'Finans';

  @override
  String get polyPillEsports => 'E-sport';

  @override
  String get polyPillGeopolitics => 'Geopolitik';

  @override
  String get polyPillTech => 'Tech';

  @override
  String get polyPillCulture => 'Kultur';

  @override
  String get polyPillWeather => 'Vejr';

  @override
  String get polyPillMentions => 'Omtaler';

  @override
  String get polyPillElections => 'Valg';

  @override
  String get polyPillArt => 'Kunst';

  @override
  String get polySubTargets => 'Mål';

  @override
  String get polySubInstitutions => 'Institutioner';

  @override
  String get polySubIndustry => 'Industri';

  @override
  String get polySubProtocolMetrics => 'Protokolmålinger';

  @override
  String get polySubStocks => 'Aktier';

  @override
  String get polySubEarnings => 'Regnskaber';

  @override
  String get polySubIndices => 'Indeks';

  @override
  String get polySubCommodities => 'Råvarer';

  @override
  String get polySubForex => 'Valuta';

  @override
  String get polySubPrivates => 'Unoterede';

  @override
  String get polySubAcquisitions => 'Opkøb';

  @override
  String get polySubIpos => 'Børsnoteringer';

  @override
  String get polySubFedRates => 'Fed-renter';

  @override
  String get polySubPredictionMarkets => 'Forudsigelsesmarkeder';

  @override
  String get polySubTreasuries => 'Statsobligationer';

  @override
  String get polySubKpis => 'KPI\'er';

  @override
  String get polySubTemperature => 'Temperatur';

  @override
  String get polySubPrecipitation => 'Nedbør';

  @override
  String get polySubDrought => 'Tørke';

  @override
  String get polySubGlobal => 'Globalt';

  @override
  String get polySubTornadoes => 'Tornadoer';

  @override
  String get polySubHurricanes => 'Orkaner';

  @override
  String get polySubEarthquakes => 'Jordskælv';

  @override
  String get polySubVolcanoes => 'Vulkaner';

  @override
  String get polySubPandemics => 'Pandemier';

  @override
  String get polySportSoccer => 'Fodbold';

  @override
  String get polySportTennis => 'Tennis';

  @override
  String get polySportCricket => 'Cricket';

  @override
  String get polySportBasketball => 'Basketball';

  @override
  String get polySportBaseball => 'Baseball';

  @override
  String get polySportFootball => 'Amerikansk fodbold';

  @override
  String get polySportHockey => 'Ishockey';

  @override
  String get polySportRugby => 'Rugby';

  @override
  String get polySportTableTennis => 'Bordtennis';

  @override
  String get polySportDarts => 'Dart';

  @override
  String get polySportVolleyball => 'Volleyball';

  @override
  String get polySportHandball => 'Håndbold';

  @override
  String get polySportGolf => 'Golf';

  @override
  String get polySportCombat => 'Kampsport';

  @override
  String get polySportMotorsports => 'Motorsport';

  @override
  String get polySportCycling => 'Cykling';

  @override
  String get polySportChess => 'Skak';

  @override
  String get polyDayTomorrow => 'I morgen';

  @override
  String get polyMoreTitle => 'Alle kategorier';

  @override
  String get polyStatsTitle => 'Statistik';

  @override
  String get polyStatEnds => 'Slutter';

  @override
  String get polyStatEnded => 'Sluttede';

  @override
  String get polyRulesAndResolution => 'Regler og afgørelse';

  @override
  String polyCardMoveToday(String move) {
    return '$move i dag';
  }

  @override
  String polyCardMoreOutcomes(int count) {
    return '+$count mere';
  }

  @override
  String polyCardMarkets(int count) {
    return '$count markeder';
  }

  @override
  String polyCardVolume(String amount) {
    return '$amount vol.';
  }

  @override
  String get polyCountSoFar => 'Antal indtil nu';

  @override
  String get polyCountNow => 'Nu';

  @override
  String get polyMapRepublican => 'Republikansk';

  @override
  String get polyMapDemocratic => 'Demokratisk';

  @override
  String get polyMapIndependent => 'Uafhængig';

  @override
  String get polyMapNotRepublican => 'Ikke republikansk';

  @override
  String get polyMapNotDemocratic => 'Ikke demokratisk';

  @override
  String polyMapRepublicansFavoured(int count, int total) {
    return 'Republikanerne fører i $count af $total stater';
  }

  @override
  String polyMapDemocratsFavoured(int count, int total) {
    return 'Demokraterne fører i $count af $total stater';
  }

  @override
  String polyMapYesLeads(int count, int total) {
    return 'Ja fører i $count af $total stater';
  }

  @override
  String get polyMapNoMarket => 'Intet åbent marked';

  @override
  String get polyMapChanceOfYes => 'Chance for Ja';

  @override
  String get polyMapTapToBuild => 'Tryk på staterne for at bygge dit kort';

  @override
  String get polyMapMostLikely => 'Mest sandsynlige kort';

  @override
  String get polyMapYourMap => 'Dit kort';

  @override
  String get polyMapNoSuchMap => 'Intet marked for dette kort';

  @override
  String get polyMapBackToMostLikely => 'Tilbage til det mest sandsynlige kort';

  @override
  String polyMapStatePick(String state, String side) {
    return '$state: $side på dit kort';
  }

  @override
  String get polyPillWatchlist => 'Overvågning';

  @override
  String get polyWatchlistAdd => 'Tilføj til overvågningsliste';

  @override
  String get polyWatchlistRemove => 'Fjern fra overvågningsliste';

  @override
  String get hlWatchlistCreate => 'Opret en overvågningsliste';

  @override
  String get hlWatchlistCreateHint =>
      'Vælg de markeder, du følger. Investering åbner på dem.';

  @override
  String get livestreamInMiniPlayer => 'Afspiller i miniafspilleren';

  @override
  String polyLivePossession(String team) {
    return '$team har bolden';
  }

  @override
  String get polyMomentumTitle => 'Momentum';

  @override
  String polyPressureLabel(String team) {
    return 'Pres: $team';
  }

  @override
  String polyPressureCaption(String points, String minutes) {
    return 'Aflæst alene ud fra markedspriserne: vinderchancen er steget $points point på $minutes min uden ændring i stillingen.';
  }

  @override
  String polyPressureCaptionTotals(String points, String minutes) {
    return 'Aflæst alene ud fra markedspriserne: vinderchancen er steget $points point på $minutes min uden ændring i stillingen, og Over-prisen stiger også.';
  }

  @override
  String polyMapsEarlier(String score) {
    return 'Tidligere maps $score';
  }

  @override
  String get polyGameMoneyline => 'Vinder';

  @override
  String get polyGameSpread => 'Spread';

  @override
  String get polyGameTotal => 'Total';

  @override
  String get polyMoreMarkets => 'Flere markeder';

  @override
  String get polyGroupHalves => 'Halvlege';

  @override
  String get polyGroupQuarters => 'Perioder';

  @override
  String get polySubStreams => 'Streams';

  @override
  String polyGameInPlayDelay(String seconds) {
    return 'Mens kampen er live, venter ordrer $seconds s, før de når ordrebogen.';
  }

  @override
  String get polyMarkerGoal => 'Mål';

  @override
  String get polyMarkerTouchdown => 'TD';

  @override
  String get polyMarkerFieldGoal => 'FG';

  @override
  String get polyMarkerScore => 'Score';

  @override
  String get polyMarkerCorrection => 'Stilling rettet';

  @override
  String get polyMarkerFinal => 'Slut';

  @override
  String polyMarkerFinalOn(String date) {
    return 'Slut · $date';
  }

  @override
  String polyKickoffToday(String time) {
    return 'I dag $time';
  }

  @override
  String polyKickoffTomorrow(String time) {
    return 'I morgen $time';
  }

  @override
  String polyPosEndsTodayAt(String time) {
    return 'Slutter i dag kl. $time';
  }

  @override
  String polyPosEndsTomorrowAt(String time) {
    return 'Slutter i morgen kl. $time';
  }

  @override
  String polyKickoffStartsInMinutes(int minutes) {
    return 'Starter om $minutes min';
  }

  @override
  String get polyMarkerHalfTime => 'Pause';

  @override
  String get polyMarkerSecondHalf => '2. halvleg';

  @override
  String get polyMarkerFullTime => 'Slutfløjt';

  @override
  String polyMarkerSet(String number) {
    return 'Sæt $number';
  }

  @override
  String polyMarkerMap(String number) {
    return 'Map $number';
  }

  @override
  String polyMarkerMapWon(String number) {
    return 'Map $number vundet';
  }

  @override
  String polyMarkerMapWonBy(String number, String team) {
    return 'Map $number til $team';
  }

  @override
  String polyMarkerApprox(String label) {
    return '$label (omtrentligt tidspunkt)';
  }

  @override
  String get livestreamMiniPlayer => 'Miniafspiller';

  @override
  String livestreamOnHost(String host) {
    return 'Live på $host';
  }

  @override
  String livestreamNowPlaying(String title) {
    return 'Afspiller nu: $title';
  }

  @override
  String get hlPillTrending => 'Populært';

  @override
  String get hlKindAll => 'Alle';

  @override
  String get comboCombineTitle => 'Saml i én forudsigelse';

  @override
  String get comboCombineSubtitle =>
      'Ét beløb. Alle ben skal vinde for en større udbetaling.';

  @override
  String get comboStake => 'Beløb';

  @override
  String get comboGettingPrice => 'Henter en pris';

  @override
  String get comboPaysIfAllWin => 'Udbetaler, hvis alle ben vinder';

  @override
  String get comboMultiplier => 'Multiplikator';

  @override
  String comboPriceValidFor(int seconds) {
    return 'Prisen gælder i $seconds s';
  }

  @override
  String get comboRefreshingPrice => 'Opdaterer prisen';

  @override
  String get comboGetNewPrice => 'Hent en ny pris';

  @override
  String get comboNoPrice =>
      'Ingen pris for denne kombination lige nu. Prøv et andet beløb eller andre ben.';

  @override
  String get comboPriceFailed => 'Kunne ikke hente en pris. Prøv igen.';

  @override
  String get comboTooManyPrices =>
      'For mange prisforespørgsler. Vent et minut, og prøv igen.';

  @override
  String get comboPlace => 'Afgiv kombination';

  @override
  String get comboPlaced => 'Kombination afgivet';

  @override
  String comboPlacedBody(String amount) {
    return 'Udbetaler $amount, hvis alle ben vinder.';
  }

  @override
  String get comboSettling =>
      'Din kombination afregnes. Vi bliver ved med at tjekke.';

  @override
  String get comboDeclined =>
      'Prisen blev trukket tilbage, før din kombination blev udført. Intet blev brugt.';

  @override
  String get comboPriceChanged =>
      'Prisen er ændret. Tjek den nye pris, og bekræft igen.';

  @override
  String get comboStillSettling =>
      'En tidligere kombination afregnes stadig. Prøv igen om lidt.';

  @override
  String comboLegsLabel(int count) {
    return 'Kombination · $count ben';
  }

  @override
  String stepUpReasonCombo(int count) {
    return 'Bekræft din kombination med $count ben';
  }

  @override
  String get stepUpReasonComboClose => 'Bekræft lukning af din kombination';

  @override
  String get combosTitle => 'Kombinationer';

  @override
  String get comboPotentialPayout => 'Mulig udbetaling';

  @override
  String get comboEstimatedValue => 'Est. værdi';

  @override
  String get comboEstimateNote =>
      'Estimat ud fra benenes priser. Den præcise pris vises, når du lukker.';

  @override
  String comboLegsSettled(int settled, int total) {
    return '$settled af $total ben afregnet';
  }

  @override
  String get comboLegWon => 'Vundet';

  @override
  String get comboLegLost => 'Tabt';

  @override
  String get comboLegOpen => 'Åben';

  @override
  String get comboLegVoid => 'Annulleret';

  @override
  String get comboLegs => 'Ben';

  @override
  String get comboChartEstimate => 'Estimeret værdi over tid';

  @override
  String get comboChartUnavailable => 'Ingen graf for denne kombination endnu';

  @override
  String get comboClose => 'Luk kombination';

  @override
  String comboCloseFor(String amount) {
    return 'Du modtager $amount';
  }

  @override
  String get comboCloseExact => 'Præcist beløb efter gebyrer';

  @override
  String comboClosed(String amount) {
    return 'Kombination lukket for $amount';
  }

  @override
  String get comboNoBuyers =>
      'Ingen køber denne kombination lige nu. Prøv igen senere.';

  @override
  String comboClaim(String amount) {
    return 'Indløs $amount';
  }

  @override
  String get comboLost => 'Denne kombination tabte';

  @override
  String get hlOrdersEndedTitle => 'Afsluttet af Hyperliquid';

  @override
  String get hlOrderEndedMargin =>
      'Annulleret: der var ikke nok margin til at holde den åben.';

  @override
  String get hlOrderEndedReduceOnly =>
      'Annulleret: den kunne kun reducere en position, der ikke længere findes.';

  @override
  String get hlOrderEndedSibling =>
      'Annulleret: den tilknyttede take-profit eller stop-loss blev udført.';

  @override
  String get hlOrderEndedOiCap =>
      'Annulleret: dette marked har nået sin grænse for open interest.';

  @override
  String get hlOrderEndedDelisted => 'Annulleret: dette marked er afnoteret.';

  @override
  String get hlOrderEndedLiquidated =>
      'Annulleret: positionen blev likvideret.';

  @override
  String get hlOrderEndedSelfTrade =>
      'Annulleret: den ville have handlet mod en af dine andre ordrer.';

  @override
  String get hlOrderEndedScheduled => 'Annulleret af en planlagt annullering.';

  @override
  String get hlOrderEndedTriggered =>
      'Udløst: prisen blev nået, og ordren blev sendt.';

  @override
  String get hlOrderEndedRejected => 'Afvist af Hyperliquid.';

  @override
  String get hlOrderEndedOther => 'Afsluttet af Hyperliquid.';

  @override
  String hlBannerFilled(String coin) {
    return '$coin-ordre udført';
  }

  @override
  String hlBannerTakeProfit(String coin) {
    return '$coin take-profit udløst';
  }

  @override
  String hlBannerStopLoss(String coin) {
    return '$coin stop-loss udløst';
  }

  @override
  String hlBannerTriggered(String coin) {
    return '$coin triggerordre sendt';
  }

  @override
  String hlBannerLiquidated(String coin) {
    return 'Din $coin-position blev likvideret';
  }

  @override
  String hlBannerLiquidationRisk(String coin, String distance, String price) {
    return '$coin er $distance fra sin likvidationspris ($price). Tilføj margin, eller reducer positionen.';
  }

  @override
  String hlBannerFunding(String coin, String amount) {
    return '$coin-funding er høj: din position betaler ca. $amount om dagen.';
  }

  @override
  String hlBannerOrderCancelled(String coin, String reason) {
    return '$coin-ordre: $reason';
  }

  @override
  String hlNextFundingPay(String time, String amount) {
    return 'Næste funding om $time: du betaler ca. $amount';
  }

  @override
  String hlNextFundingReceive(String time, String amount) {
    return 'Næste funding om $time: du modtager ca. $amount';
  }

  @override
  String hlMinutesShort(int count) {
    return '$count min';
  }

  @override
  String hlBannerTakeProfitNear(String coin, String distance, String price) {
    return '$coin er $distance fra din take-profit-pris ($price).';
  }

  @override
  String hlBannerStopLossNear(String coin, String distance, String price) {
    return '$coin er $distance fra din stop-loss-pris ($price).';
  }

  @override
  String get hlLayerPressure => 'Købs-/salgspres';

  @override
  String get hlLayerPressureNote => 'Andel købt og solgt de seneste 5 minutter';

  @override
  String get hlLayerBigTrades => 'Store handler';

  @override
  String get hlLayerBigTradesNote =>
      'Usædvanligt store handler, siden du åbnede grafen';

  @override
  String get hlLayerOi => 'Open interest-signal';

  @override
  String get hlLayerOiNote =>
      'Vises efter 10 minutter på grafen, når den bevæger sig kraftigt';

  @override
  String get hlLayerCrowd => 'Niveauer fra Forudsigelser';

  @override
  String get hlLayerCrowdNote => 'Chancen for at nå en pris, fra Forudsigelser';

  @override
  String get hlLayerMacro => 'Fed- og inflationsdatoer';

  @override
  String get hlLayerMacroNote =>
      'Næste Fed-beslutning og amerikanske inflationstal';

  @override
  String hlChartCrowdLevel(String percent, String date) {
    return '$percent inden $date';
  }

  @override
  String get hlChartFedDecision => 'Fed-beslutning';

  @override
  String get hlChartUsInflation => 'USA-inflation';

  @override
  String hlChartOiRising(String percent, int minutes) {
    return 'Open interest stiger: $percent på $minutes min';
  }

  @override
  String hlChartOiFalling(String percent, int minutes) {
    return 'Open interest falder: $percent på $minutes min';
  }

  @override
  String get hlMarginAdd => 'Tilføj margin';

  @override
  String get hlMarginRemove => 'Fjern margin';

  @override
  String get hlMarginAddExplain =>
      'Mere margin flytter likvidationsprisen længere væk. Den tages fra dine tilgængelige kontanter.';

  @override
  String get hlMarginRemoveExplain =>
      'Mindre margin flytter likvidationsprisen tættere på. Den går tilbage til dine tilgængelige kontanter.';

  @override
  String hlMarginCanAdd(String amount) {
    return 'Tilgængelig: $amount';
  }

  @override
  String hlMarginCanRemove(String amount) {
    return 'Kan fjernes: $amount';
  }

  @override
  String get hlMarginLeverageAfter => 'Gearing efter';

  @override
  String get hlMarginTooMuch => 'Det er mere, end du kan flytte.';

  @override
  String get hlMarginAdded => 'Margin tilføjet';

  @override
  String get hlMarginRemoved => 'Margin fjernet';

  @override
  String hlMarginStepUp(String coin) {
    return 'Skift margin på $coin';
  }

  @override
  String get hlPositionMoney => 'Dine penge i positionen';

  @override
  String get hlIfYouCloseNow => 'Hvis du lukker nu';

  @override
  String get hlMargin => 'Margin';

  @override
  String get hlPositionSizeExplain =>
      'Positionsstørrelsen er det beløb, din gearing styrer, ikke dine penge. Når du lukker, får du din margin tilbage plus gevinsten eller tabet.';

  @override
  String get hlLiquidation => 'Likvidation';

  @override
  String hlLiqAway(String percent) {
    return '$percent væk';
  }

  @override
  String get hlNoLiquidationPrice => 'Ingen likvidationspris';

  @override
  String get hlMarginModeAdd => 'Tilføj';

  @override
  String get hlMarginModeRemove => 'Fjern';

  @override
  String hlMarginAddTitle(String coin) {
    return 'Tilføj margin til $coin';
  }

  @override
  String hlMarginRemoveTitle(String coin) {
    return 'Fjern margin fra $coin';
  }

  @override
  String hlMarginAddSummary(String amount) {
    return 'Tilføjer $amount fra din saldo i Investering til denne position.';
  }

  @override
  String hlMarginRemoveSummary(String amount) {
    return 'Tager $amount ud af denne position og tilbage til din saldo i Investering.';
  }

  @override
  String hlMarginLiqMoves(String from, String to) {
    return 'Likvidationsprisen flytter fra $from til $to.';
  }

  @override
  String hlMarginCashMoves(String from, String to) {
    return 'Din saldo i Investering går fra $from til $to.';
  }

  @override
  String hlSlipChangesPosition(String coin) {
    return 'Dette ændrer også gearingen og margintilstanden for din åbne $coin-position.';
  }

  @override
  String hlSlipOiCapWarning(String coin) {
    return '$coin er ved sin grænse for open interest. Ordrer, der øger en position, kan blive afvist. Reduktion eller lukning virker stadig.';
  }

  @override
  String get hlRejectTick =>
      'Prisen passer ikke til dette markeds pristrin. Prøv en rundere pris.';

  @override
  String get hlRejectMinNotional => 'Ordrer skal være på mindst 10 \$.';

  @override
  String get hlRejectReduceOnly =>
      'Denne ordre kan kun reducere din position, og den ville have øget den. Positionen er måske allerede lukket.';

  @override
  String get hlRejectPostOnly =>
      'En post-only-ordre kan ikke handle med det samme. Flyt prisen væk fra markedet.';

  @override
  String get hlRejectNoLiquidity =>
      'Der var ingen at handle med til den pris. Prøv igen, eller tillad mere slippage.';

  @override
  String get hlRejectTpsl =>
      'Take-profit- eller stop-loss-prisen er på den forkerte side af den aktuelle pris.';

  @override
  String get hlRejectOiCap =>
      'Dette marked er ved sin grænse for open interest, så det er sat på pause at øge en position. Du kan stadig reducere eller lukke.';

  @override
  String get hlRejectOracle => 'Den pris er for langt fra markedsprisen.';

  @override
  String amountMinimumInline(String amount) {
    return 'Minimum $amount';
  }

  @override
  String get salSource => 'Kilde';

  @override
  String get portfolioStatVolume => 'Handlet volumen';

  @override
  String get portfolioStatTrades => 'Handler';

  @override
  String get investingDeposit => 'Indbetaling til Investering';

  @override
  String get predictionsDeposit => 'Indbetaling til Forudsigelser';

  @override
  String get walletActionsTitle => 'Økonomisk overblik';

  @override
  String portfolioCategoryShare(String percent) {
    return '$percent af det samlede';
  }

  @override
  String get shareHeaderLabel => 'Send til en ven';

  @override
  String get bragPositionAction => 'Prål med denne position';

  @override
  String get bragPositionActionSub => 'Et kort med dit resultat';

  @override
  String get bragPortfolioAction => 'Prål med din portefølje';

  @override
  String get bragBarLabel => 'Del og prål';

  @override
  String get bragPortfolioBarLabel => 'Del porteføljen';

  @override
  String get bragPnlBarLabel => 'Del gevinster';

  @override
  String get bragMyPnl => 'Mine gevinster';

  @override
  String bragShareText(String title, String link) {
    return '$title på Kute $link';
  }

  @override
  String get bragMyPortfolio => 'Min portefølje';

  @override
  String bragHoldingsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count mere',
      one: '+$count mere',
    );
    return '$_temp0';
  }

  @override
  String get bragCodeLabel => 'Kode';

  @override
  String get bragSinceYouBought => 'Siden køb';

  @override
  String get bragAboutIt => 'Prål med det';

  @override
  String get positionShareCardSub =>
      'Send markedet, eller vis dit resultat frem';

  @override
  String get recoverYourAccountTitle => 'Gendan din konto';

  @override
  String get barNeedAmount => 'Indtast et beløb';

  @override
  String get barNeedLowerAmount => 'Sænk beløbet';

  @override
  String get barNeedRaiseAmount => 'Hæv beløbet';

  @override
  String get barNeedRecipient => 'Tilføj en modtager';

  @override
  String get barNeedNetwork => 'Vælg et netværk';

  @override
  String get barNeedCoin => 'Vælg en mønt';

  @override
  String get barNeedAddress => 'Indsæt en adresse';

  @override
  String get barNeedValidAddress => 'Tjek adressen';

  @override
  String get barNeedTick => 'Sæt flueben for at fortsætte';

  @override
  String get barNeedPin => 'Indtast din 6-cifrede PIN-kode';

  @override
  String get barNeedPinAgain => 'Indtast PIN-koden igen';

  @override
  String get barNeedPinCreate => 'Opret';

  @override
  String get barNeedName => 'Indtast et navn';

  @override
  String get barNeedCode => 'Indtast en kode';

  @override
  String get barNeedPhrase => 'Indtast dine 12 ord';

  @override
  String get passkeyChoiceHaveWallet => 'Jeg har allerede en tegnebog';

  @override
  String get startLogIn => 'Log ind';

  @override
  String get logInChoiceDescription => 'Vælg, hvordan du åbner din tegnebog.';

  @override
  String get logInWithWords => 'Brug dine 12 ord';

  @override
  String get barNeedPublicKey => 'Indsæt en offentlig nøgle';

  @override
  String get barNeedNote => 'Skriv en note';

  @override
  String get barNeedFee => 'Vælg et gebyr';

  @override
  String get barNeedPrice => 'Henter en pris…';

  @override
  String get barNeedOption => 'Vælg en mulighed';

  @override
  String get barNeedWallet => 'Vælg en tegnebog';

  @override
  String get barNeedCheckAmount => 'Tjek beløbet';

  @override
  String get barNeedWait => 'Et øjeblik…';

  @override
  String get searchPredictionsOrManageAi =>
      'Søg forudsigelser eller styr med AI';

  @override
  String get searchInvestmentsOrManageAi =>
      'Søg investeringer eller styr med AI';

  @override
  String get searchOrManageAi => 'Søg eller styr med AI';

  @override
  String get connectOwnAiTitle => 'Forbind din egen AI';

  @override
  String get connectOwnAiSubtitle =>
      'Lad Claude, ChatGPT eller Grok styre din tegnebog';

  @override
  String get financialHubAndSettings => 'Økonomisk overblik og indstillinger';

  @override
  String get portfolioStatsActive => 'Aktive';

  @override
  String get portfolioStatsHistoric => 'Historik';

  @override
  String get portfolioStatAtStake => 'Beløb på spil';

  @override
  String get portfolioProfitLoss => 'Gevinster';

  @override
  String slipCtaAddTo(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Øg long · $amount',
        'other': 'Øg short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaReduce(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reducer long · $amount',
        'other': 'Reducer short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaClose(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Luk long',
        'other': 'Luk short',
      },
    );
    return '$_temp0';
  }

  @override
  String slipCtaFlip(String side, String amount) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vend til long · $amount',
        'other': 'Vend til short · $amount',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionAdds(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du har en long på $size $coin — dette øger den',
        'other': 'Du har en short på $size $coin — dette øger den',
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
            'Du har en long på $size $coin — dette reducerer den til $remaining $coin',
        'other':
            'Du har en short på $size $coin — dette reducerer den til $remaining $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String slipPositionCloses(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Du har en long på $size $coin — dette lukker den',
        'other': 'Du har en short på $size $coin — dette lukker den',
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
            'Du har en long på $size $coin — dette lukker den og åbner en short på $remainder $coin',
        'other':
            'Du har en short på $size $coin — dette lukker den og åbner en long på $remainder $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptAddedTo(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Øget long',
        'other': 'Øget short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptReduced(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Reduceret long · $size $coin',
        'other': 'Reduceret short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptClosed(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Lukket long',
        'other': 'Lukket short',
      },
    );
    return '$_temp0';
  }

  @override
  String hlReceiptFlipped(String side, String size, String coin) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Vendt til long · $size $coin',
        'other': 'Vendt til short · $size $coin',
      },
    );
    return '$_temp0';
  }

  @override
  String get investmentsTotal => 'Investeringer i alt';

  @override
  String oneBalanceMovingTo(String amount, String venue) {
    return '$amount flyttes til $venue';
  }

  @override
  String oneBalanceComingBack(String amount, String venue) {
    return '$amount på vej tilbage fra $venue';
  }

  @override
  String oneBalanceWaitingToWithdraw(String amount) {
    return '$amount utilgængelige, indtil udligningen er færdig';
  }

  @override
  String oneBalanceIncoming(String amount) {
    return 'Indgående $amount';
  }

  @override
  String slipAddToInvestments(String amount) {
    return 'Tilføj $amount til Dollars';
  }

  @override
  String slipCtaSideCoin(String side, String coin) {
    return '$side $coin';
  }

  @override
  String slipCtaSideMinimum(String side, String coin) {
    return '$side minimum på $coin';
  }

  @override
  String slipCtaSideAmount(String side, String amount) {
    return '$side $amount';
  }

  @override
  String betPlaceOnSide(String side) {
    return 'Forudsig minimum på $side';
  }

  @override
  String betAmountOnSide(String amount, String side) {
    return '$amount på $side';
  }

  @override
  String slipAddThenOrder(String amount, String order) {
    return 'Tilføj $amount · $order';
  }

  @override
  String slipShortOfMinimum(String amount) {
    return '$amount under minimum';
  }

  @override
  String slipAddsToYourPosition(String side) {
    String _temp0 = intl.Intl.selectLogic(
      side,
      {
        'long': 'Øger din Long',
        'other': 'Øger din Short',
      },
    );
    return '$_temp0';
  }

  @override
  String betSlipPaysIfYouWin(String side, String amount) {
    return '$side · udbetaler $amount, hvis du vinder';
  }

  @override
  String get slipMoveFee => 'Flyttegebyr';

  @override
  String get slipMoveFromDollars => 'Flyt fra Dollars';

  @override
  String get slipMoveFromBitcoin => 'Flyt fra Bitcoin';

  @override
  String get slipMoveFromInvesting => 'Flyt fra Investering';

  @override
  String get slipMoveFromPredictions => 'Flyt fra Forudsigelser';

  @override
  String get addMoneyToInvestments => 'Tilføj penge til Dollars';

  @override
  String get depositFromSpendingWallet => 'Din forbrugspung';

  @override
  String depositFromSpendingWalletWithBalance(String amount) {
    return 'Din forbrugspung · $amount';
  }

  @override
  String get depositFromAnotherWalletSubtitle =>
      'Få en adresse at sende dollars til';

  @override
  String get portfolioStatOpenPnl => 'Åbne gevinster';

  @override
  String multiMoveSendTitle(String amount) {
    return 'Send $amount';
  }

  @override
  String multiMoveTitle(String amount, String destination) {
    return 'Flyt $amount til $destination';
  }

  @override
  String multiMoveDeliveredRemaining(String delivered, String remaining) {
    return '$delivered leveret · $remaining tilbage';
  }

  @override
  String get activityPartlyDone => 'Delvist gennemført';

  @override
  String multiMoveStillIn(String amount, String place) {
    return '$amount er stadig i $place';
  }

  @override
  String multiMovePurchaseWaiting(String amount, String balance) {
    return 'Dine $amount er i $balance. Tryk for at flytte dem til Bitcoin';
  }

  @override
  String multiMoveSendWaiting(String amount, String balance) {
    return 'Dine $amount er i $balance. Afsendelsen blev ikke gennemført';
  }

  @override
  String get usdReceiveDepositNow => 'Indsæt nu';

  @override
  String get usdReceiveFromYourWallet => 'Fra din wallet';

  @override
  String get usdReceiveFromAnotherWallet => 'Fra en anden wallet eller børs';

  @override
  String get receiveAnotherCrypto => 'Anden krypto';

  @override
  String anotherCryptoCoinsAndMore(String coins) {
    return '$coins og flere';
  }

  @override
  String anotherCryptoCoinsPair(String first, String second) {
    return '$first og $second';
  }

  @override
  String get usdWithdrawToYourWallet => 'Til din wallet';

  @override
  String get usdWithdrawToAnotherWallet => 'Til en anden wallet eller børs';

  @override
  String get usdWithdrawNow => 'Hæv nu';

  @override
  String slipStepAddingToInvestments(String amount) {
    return 'Tilføjer $amount til Dollars';
  }

  @override
  String get slipStepPreparingPrediction => 'Gør din forudsigelse klar';

  @override
  String get slipStepPreparingOrder => 'Gør din ordre klar';

  @override
  String slipStepPlacingBet(String amount, String side) {
    return 'Placerer $amount på $side';
  }

  @override
  String slipStepOpeningOrder(String amount, String side, String market) {
    return 'Åbner $amount $side $market';
  }

  @override
  String get slipStepTakingLonger =>
      'Det tager længere tid end ventet. Vent lidt, vi er næsten færdige.';

  @override
  String slipFundingReadyToPlace(String amount) {
    return 'Dine $amount er i Dollars. Tryk for at placere.';
  }

  @override
  String get slipFundingBitcoinBack =>
      'Tilføjelsen til Dollars gik ikke igennem. Din bitcoin er på vej tilbage.';

  @override
  String get slipFundingPriceMoved => 'Prisen ændrede sig for hurtigt.';

  @override
  String get slipFundingRoundClosed =>
      'Denne runde lukkede, før dine penge nåede frem.';

  @override
  String slipFundingRoundPriceMoved(String price) {
    return 'Prisen ændrede sig til $price, mens dine penge var på vej.';
  }

  @override
  String slipFundingRoundEnded(String amount) {
    return 'Denne runde sluttede, mens dine penge var på vej. Dine $amount er i Forudsigelser.';
  }

  @override
  String slipFundingInPredictions(String amount) {
    return 'Dine $amount er i Forudsigelser. Tryk for at prøve igen.';
  }

  @override
  String slipFundingInInvesting(String amount) {
    return 'Dine $amount er i Investering. Tryk for at prøve igen.';
  }

  @override
  String hlMarginStepAdding(String amount, String coin) {
    return 'Tilføjer $amount margin til $coin';
  }

  @override
  String hlMarginFundingReady(String amount) {
    return 'Dine $amount er i Dollars. Tryk for at tilføje margin.';
  }

  @override
  String get positionProtectIt => 'Beskyt den';

  @override
  String hlRiskLiquidationLong(String market, String price, String amount) {
    return 'Hvis $market falder til $price, lukkes positionen, og du taber $amount.';
  }

  @override
  String hlRiskLiquidationShort(String market, String price, String amount) {
    return 'Hvis $market stiger til $price, lukkes positionen, og du taber $amount.';
  }

  @override
  String polyRiskOutcome(String outcome, String cost, String payout) {
    return 'Hvis $outcome taber, mister du $cost; hvis det vinder, får du $payout.';
  }

  @override
  String moneyStepMovingFrom(String amount, String source) {
    return 'Flytter $amount fra $source';
  }

  @override
  String moneyStepMovedFrom(String amount, String source) {
    return 'Flyttede $amount fra $source';
  }

  @override
  String moneyStepMovingFromTo(
      String amount, String source, String destination) {
    return 'Flytter $amount fra $source → $destination';
  }

  @override
  String moneyStepMovedFromTo(
      String amount, String source, String destination) {
    return 'Flyttede $amount fra $source → $destination';
  }

  @override
  String moneyStepMoveFailed(String amount, String source) {
    return '$amount fra $source blev ikke flyttet';
  }

  @override
  String moneyStepFellBack(String source, String via) {
    return '$source-ruten er optaget, går via $via';
  }

  @override
  String moneyStepViaDollars(String source, String via) {
    return '$source går via $via';
  }

  @override
  String moneyStepRouteUnavailable(String source, String via) {
    return '$source-ruten er ikke tilgængelig, går via $via';
  }

  @override
  String moneyStepTooSmallDirect(String source, String via) {
    return 'For lidt til at gå direkte fra $source, går via $via';
  }

  @override
  String multiMoveOrderWaiting(String amount, String balance) {
    return 'Dine $amount er i $balance. Ordren blev ikke gennemført';
  }

  @override
  String get moneyStepConverting => 'Konverterer til pUSD';

  @override
  String get moneyStepConverted => 'Konverteret til pUSD';

  @override
  String moneyStepGathering(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Venter på, at det hele ankommer',
      two: 'Venter på, at begge ankommer',
    );
    return '$_temp0';
  }

  @override
  String moneyStepGathered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Det hele er ankommet',
      two: 'Begge er ankommet',
    );
    return '$_temp0';
  }

  @override
  String moneyStepMovingTwo(
      String amount1, String source1, String amount2, String source2) {
    return 'Flytter $amount1 fra $source1 og $amount2 fra $source2';
  }

  @override
  String moneyStepMovingMany(String amount, int count) {
    return 'Flytter $amount fra $count saldi';
  }

  @override
  String get moneyStepApproving => 'Godkender forbrug';

  @override
  String get moneyStepApproved => 'Forbrug godkendt';

  @override
  String get moneyStepConfirming => 'Bekræfter saldo';

  @override
  String get moneyStepConfirmed => 'Saldo bekræftet';

  @override
  String get moneyStepCrediting => 'Krediterer til handelssaldo';

  @override
  String get moneyStepCredited => 'Krediteret til handelssaldo';

  @override
  String moneyStepBuying(String amount) {
    return 'Flytter $amount til Bitcoin';
  }

  @override
  String moneyStepBought(String amount) {
    return 'Flyttede $amount til Bitcoin';
  }

  @override
  String get moneyStepArriving => 'Ankommer i Bitcoin';

  @override
  String get moneyStepArrived => 'Ankommet i Bitcoin';

  @override
  String moneyStepSending(String amount) {
    return 'Sender $amount';
  }

  @override
  String moneyStepSent(String amount) {
    return 'Sendte $amount';
  }

  @override
  String moneyStepCompact(String source, String destination, String amount) {
    return '$source → $destination · $amount';
  }

  @override
  String moneyJourneyAt(String place) {
    return 'I $place';
  }

  @override
  String moneyJourneyArrived(int count, int total) {
    return '$count af $total ankommet';
  }

  @override
  String get moneyJourneyPlaced => 'Placeret!';

  @override
  String cctpRefundReturnedTo(String network, String address) {
    return 'Refunderet til din $network-adresse $address.';
  }

  @override
  String get cctpRefundMoveWithWallet =>
      'Brug en wallet som MetaMask med den samme gendannelsesfrase for at flytte dem.';

  @override
  String get cctpRefundContactSupport => 'Kontakt support for at flytte dem.';

  @override
  String get portfolioSectionPnlCharts => 'Gevinster';

  @override
  String get portfolioSectionBalances => 'Positioner';

  @override
  String balanceChangePastWeek(String change) {
    return '$change den seneste uge';
  }

  @override
  String balanceChangePastMonth(String change) {
    return '$change den seneste måned';
  }

  @override
  String balanceChangePast3Months(String change) {
    return '$change de seneste 3 måneder';
  }

  @override
  String balanceChangePastYear(String change) {
    return '$change det seneste år';
  }

  @override
  String balanceChangeAllTime(String change) {
    return '$change i alt';
  }

  @override
  String balanceChangeSince(String change, String date) {
    return '$change siden $date';
  }

  @override
  String balanceChangeBetween(String change, String start, String end) {
    return '$change, $start – $end';
  }

  @override
  String get balanceNoChangePastWeek => 'Ingen ændring den seneste uge';

  @override
  String get balanceNoChangePastMonth => 'Ingen ændring den seneste måned';

  @override
  String get balanceNoChangePast3Months => 'Ingen ændring de seneste 3 måneder';

  @override
  String get balanceNoChangePastYear => 'Ingen ændring det seneste år';

  @override
  String balanceNoChangeSince(String date) {
    return 'Ingen ændring siden $date';
  }

  @override
  String balanceNoChangeBetween(String start, String end) {
    return 'Ingen ændring, $start – $end';
  }

  @override
  String get balanceChartEmptyBitcoin =>
      'Din saldo over tid vises her, når du har bitcoin';

  @override
  String get balanceChartEmptyDollars =>
      'Din saldo over tid vises her, når du har dollars';

  @override
  String get chartPeriodPastDay => 'Seneste døgn';

  @override
  String get chartPeriodPastWeek => 'Seneste uge';

  @override
  String get chartPeriodPastMonth => 'Seneste måned';

  @override
  String get chartPeriodPast3Months => 'Seneste 3 måneder';

  @override
  String get chartPeriodPastYear => 'Seneste år';

  @override
  String get chartPeriodAllTime => 'Hele perioden';

  @override
  String get chartNoChange => 'Ingen ændring';

  @override
  String get pnlChartNoHistory =>
      'Dine gevinster vises efter din første position.';

  @override
  String get balanceChartNoHistory =>
      'Din saldohistorik starter med din første transaktion.';

  @override
  String get pnlChartEmpty =>
      'Dine gevinster vises her, når du handler eller forudsiger';

  @override
  String portfolioPositionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positioner',
      one: '1 position',
    );
    return '$_temp0';
  }

  @override
  String get portfolioBuyingPower => 'Tilgængeligt til investering';

  @override
  String get portfolioNoOpenPositions => 'Ingen åbne positioner';

  @override
  String portfolioRowShares(String shares, String price) {
    return '$shares andele · gns. $price';
  }

  @override
  String portfolioRowEntry(String price) {
    return 'indgang $price';
  }

  @override
  String get activityOnItsWay => 'På vej';

  @override
  String get investingTradfi => 'Traditionelle';

  @override
  String get purchaseShort => 'Køb';

  @override
  String get categoryGroupDiscover => 'Opdag';

  @override
  String get categoryGroupMarkets => 'Markeder';

  @override
  String get categoryGroupTopics => 'Emner';

  @override
  String get categoryGroupTrendingNow => 'Populært nu';

  @override
  String categoryStatMarkets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count markeder',
      one: '1 marked',
    );
    return '$_temp0';
  }

  @override
  String get categoryStatMostActive => 'Mest aktive';

  @override
  String get categoryStatToday => 'i dag';

  @override
  String categoryStatVolToday(String amount) {
    return '$amount vol. i dag';
  }

  @override
  String categoryAllOf(String group) {
    return 'Alt i $group';
  }

  @override
  String get searchHomeMovingNow => 'Bevæger sig nu';

  @override
  String get searchHomeTrendingPredictions => 'Populære forudsigelser';

  @override
  String get barPickMarketGroup => 'Vælg en markedsgruppe';

  @override
  String get barPickMarketGroupSub => 'eller bed Sal om at finde en';

  @override
  String get barShareWithFriends => 'Send til en ven';

  @override
  String get barShareMarketSub => 'Send markedet eller en forudsigelse';

  @override
  String get barSharePositionSub => 'Send markedet eller din position';

  @override
  String get shareTheMarket => 'Send markedet';

  @override
  String get shareTheMarketSub => 'De får et link til at se det';

  @override
  String get shareThisPosition => 'Send denne position';

  @override
  String get shareThisPositionSub => 'Markedet og hvordan det går dig';

  @override
  String get sendThisPrediction => 'Send denne forudsigelse';

  @override
  String get sendThisInvestment => 'Send denne investering';

  @override
  String get sendThisPickSub => 'De får dit valg, klar til at placere';

  @override
  String sharePickOn(String outcome, String title) {
    return '$outcome på $title';
  }

  @override
  String get portfolioInvestedLabel => 'Investeret';

  @override
  String get portfolioAvailableLabel => 'Tilgængelig';

  @override
  String get balanceNoHistoryTitle => 'Ingen saldohistorik endnu';

  @override
  String get balanceNoHistorySub => 'Den starter med din første transaktion.';

  @override
  String balanceGoalLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get balanceLevelName0 => 'Kute Lur';

  @override
  String get balanceLevelName1 => 'Kute Mønt';

  @override
  String get balanceLevelName2 => 'Kute Stak';

  @override
  String get balanceLevelName3 => 'Kute Podie';

  @override
  String get balanceLevelName4 => 'Kute Mappe';

  @override
  String get balanceLevelName5 => 'Kute Boks';

  @override
  String get balanceLevelName6 => 'Kute Tårn';

  @override
  String get balanceLevelName7 => 'Kute Barrer';

  @override
  String get balanceLevelName8 => 'Kute Bunke';

  @override
  String get balanceLevelName9 => 'Kute Krone';

  @override
  String get balanceLevelName10 => 'Kute Legende';

  @override
  String get balanceLevelName11 => 'Uden for Kute-graferne';

  @override
  String balanceGoalProgress(int percent, String goal) {
    return '$percent % til $goal';
  }

  @override
  String get balanceGoalsHeading => 'Mål';

  @override
  String get balanceGoalsTab => 'Mål';

  @override
  String get balanceLadderTitle => 'Niveauer';

  @override
  String balanceLadderFrom(String amount) {
    return 'Fra $amount';
  }

  @override
  String balanceLadderUnder(String amount) {
    return 'Under $amount';
  }

  @override
  String get balanceGoalNext => 'Næste mål';

  @override
  String balanceGoalToGo(String amount) {
    return '$amount tilbage';
  }

  @override
  String balanceGoalChartLabel(String goal) {
    return 'Næste: $goal';
  }

  @override
  String balanceGoalMove(String amount) {
    return 'Flyt $amount til Dollars';
  }

  @override
  String get balanceGoalMovePlain => 'Flyt til Dollars';

  @override
  String balanceMilestonePassed(String amount) {
    return 'Du passerede $amount';
  }

  @override
  String get balanceMilestonePassedLine =>
      'Bitcoin og dollars samlet. Sal lader, som om det ingenting er.';

  @override
  String get pnlNoHistoryTitle => 'Ingen gevinster endnu';

  @override
  String get pnlByVenue => 'Efter platform';

  @override
  String get portfolioPnlAllVenues => 'Alle';

  @override
  String portfolioOpenPnlNotCharted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positioner er ikke i grafen (ingen historik)',
      one: '1 position er ikke i grafen (ingen historik)',
    );
    return '$_temp0';
  }

  @override
  String portfolioHeroUp(String amount) {
    return 'Op $amount';
  }

  @override
  String portfolioHeroDown(String amount) {
    return 'Ned $amount';
  }

  @override
  String portfolioPnlYoureUp(String amount) {
    return 'Du er $amount i plus';
  }

  @override
  String portfolioPnlYoureDown(String amount) {
    return 'Du er $amount i minus';
  }

  @override
  String get portfolioPnlFromClosed => 'Fra lukkede positioner';

  @override
  String get portfolioPnlOnOpen => 'På åbne positioner';

  @override
  String get portfolioPnlByProduct => 'Efter produkt';

  @override
  String get portfolioClosedPositions => 'Lukkede positioner';

  @override
  String get portfolioBrowseInvesting => 'Udforsk Investering';

  @override
  String get dollarsStartInvesting => 'Begynd at investere';

  @override
  String get activityFilterTrades => 'Handler';

  @override
  String get activityFilterPayouts => 'Udbetalinger';

  @override
  String get activityFilterTransfers => 'Overførsler';

  @override
  String activityRowClosedLong(String coin) {
    return 'Lukket · $coin long';
  }

  @override
  String activityRowClosedShort(String coin) {
    return 'Lukket · $coin short';
  }

  @override
  String get pnlStatRealisedAllTime => 'Realiseret i alt';

  @override
  String get pnlStatUnrealisedAllTime => 'Urealiseret i alt';

  @override
  String portfolioInvestedInVenue(String venue) {
    return 'Investeret i $venue';
  }

  @override
  String get pnlStatWinRate => 'Gevinstrate';

  @override
  String get portfolioAllTime => 'Hele perioden';

  @override
  String get barWhatIsThis => 'Hvad er det her?';

  @override
  String get barReceiveExplainSub =>
      'Sal forklarer, hvordan modtagelse fungerer';

  @override
  String get barReceiveQuestion =>
      'Forklar denne modtageskærm: QR-koden, Lightning-adressen, Samlet vs Kun Bitcoin vs Kun Lightning, og hvad »Accepterer også« betyder';

  @override
  String get barScannerLabel => 'Hvad kan jeg scanne?';

  @override
  String get barScannerQuestion =>
      'Hvad kan jeg scanne med Kutes scanner: adresser, fakturaer, QR-koder, og hvad sker der efter en scanning?';

  @override
  String get barBackupLabel => 'Hvorfor sikkerhedskopiere?';

  @override
  String get barBackupQuestion =>
      'Hvorfor skal jeg sikkerhedskopiere min tegnebog, hvad er gendannelsesfrasen, og hvordan opbevarer jeg den sikkert?';

  @override
  String get barReceiptLabel => 'Hvad skete der her?';

  @override
  String get barReceiptQuestion =>
      'Forklar denne transaktionskvittering: hvad der blev flyttet, gebyrerne, status og hvad hver linje betyder';

  @override
  String get barAskSalSub => 'Spørg Sal om denne skærm';

  @override
  String get barMoveMoney => 'Flyt penge';

  @override
  String get barMoveMoneySub => 'spørg Sal, hvor de skal hen';

  @override
  String get barAskWhatNext => 'Spørg Sal, hvad der sker nu';

  @override
  String get barAskAboutKute => 'Spørg Sal om Kute';

  @override
  String get searchHomeRecent => 'Seneste';

  @override
  String get searchHomeClear => 'Ryd';

  @override
  String get searchScopeTitle => 'Søg i';

  @override
  String get searchShowMore => 'Vis flere';

  @override
  String get shareSendToAnyone => 'Send til hvem som helst';

  @override
  String get shareSendToAnyoneSubtitle => 'Et link, de indløser med Kute';

  @override
  String get shareWhoIsItFor => 'Hvem er det til?';

  @override
  String get shareFirstNameHint => 'Fornavn (valgfrit)';

  @override
  String get shareCreateLink => 'Opret link';

  @override
  String get shareCreatingLink => 'Opretter link';

  @override
  String get shareCreateFailed => 'Kunne ikke oprette linket. Prøv igen.';

  @override
  String shareAmountInBitcoin(String amount) {
    return '$amount i Bitcoin';
  }

  @override
  String shareMessageNamed(String name, String amount, String url) {
    return '$name, jeg har sendt dig $amount med Kute. Indløs det her: $url';
  }

  @override
  String shareMessageUnnamed(String amount, String url) {
    return 'Jeg har sendt dig $amount med Kute. Indløs det her: $url';
  }

  @override
  String shareMessagePredictionNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, jeg har sendt dig en forudsigelse på Kute: $outcome på $title, $amount. Indløs den: $url';
  }

  @override
  String shareMessagePredictionUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Jeg har sendt dig en forudsigelse på Kute: $outcome på $title, $amount. Indløs den: $url';
  }

  @override
  String shareMessageInvestmentNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, jeg har sendt dig en investering på Kute: $outcome på $title, $amount. Indløs den: $url';
  }

  @override
  String shareMessageInvestmentUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Jeg har sendt dig en investering på Kute: $outcome på $title, $amount. Indløs den: $url';
  }

  @override
  String shareLinkSentWaiting(String name) {
    return 'Link sendt · venter på, at $name indløser';
  }

  @override
  String get shareLinkSentWaitingUnnamed => 'Link sendt · venter på indløsning';

  @override
  String get shareLinkClaimedReady => 'Indløst · klar til at sende';

  @override
  String get shareLinkPaid => 'Sendt';

  @override
  String get shareLinkCancelled => 'Annulleret';

  @override
  String get shareLinkExpired => 'Udløbet';

  @override
  String get shareLinkCancel => 'Annuller link';

  @override
  String get shareLinkCancelFailed => 'Kunne ikke annullere linket. Prøv igen.';

  @override
  String get shareLinkShareAgain => 'Del igen';

  @override
  String get sharePendingLinksTitle => 'Links, du har sendt';

  @override
  String shareClaimedPromptTitle(String name, String amount) {
    return '$name har indløst dine $amount';
  }

  @override
  String shareClaimedPromptTitleUnnamed(String amount) {
    return 'Dine $amount er indløst';
  }

  @override
  String get shareClaimedPromptBody =>
      'Send det nu for at afslutte. Det forlader først din tegnebog, når du bekræfter.';

  @override
  String get shareSendNow => 'Send nu';

  @override
  String get shareLater => 'Senere';

  @override
  String get storageWarningBackupTitle => 'Skriv dine 12 ord ned';

  @override
  String get storageWarningBackupBody =>
      'Denne tegnebog ligger i denne browser. Browseren kan slette et websteds data, hvis du ikke åbner det i 7 dage. Dine 12 ord er den eneste måde at få den tilbage på.';

  @override
  String get storageWarningHomeScreenTitle => 'Føj Kute til din hjemmeskærm';

  @override
  String get storageWarningHomeScreenBody =>
      'På hjemmeskærmen beholder Kute sine data, selv når du ikke åbner den i et stykke tid. Åbn Del-menuen, og vælg Føj til hjemmeskærm. Kute starter tom der: tryk på Log ind, og indtast dine 12 ord.';

  @override
  String get storageWarningDockTitle => 'Føj Kute til din Dock';

  @override
  String get storageWarningDockBody =>
      'I Safari skal du vælge Arkiv og derefter Føj til Dock. Så åbner Kute fra din Dock som sin egen app, adskilt fra Safari. Den starter tom: vælg Log ind, og indtast dine 12 ord.';

  @override
  String get shareSendFailed =>
      'Kunne ikke sende. Kute spørger igen, næste gang appen åbnes.';

  @override
  String claimTitle(String sender, String amount) {
    return '$sender har sendt dig $amount';
  }

  @override
  String get claimSomeone => 'Nogen';

  @override
  String claimMarketLine(String market) {
    return 'til en forudsigelse på $market';
  }

  @override
  String get claimButton => 'Indløs';

  @override
  String get claimClaiming => 'Indløser';

  @override
  String get claimOnItsWay => 'På vej';

  @override
  String claimArrivesWhenOpens(String sender) {
    return 'Det kommer, når $sender åbner Kute.';
  }

  @override
  String claimSentPrediction(String sender) {
    return '$sender har sendt dig en forudsigelse';
  }

  @override
  String claimSentInvestment(String sender) {
    return '$sender har sendt dig en investering';
  }

  @override
  String claimPickAmount(String outcome, String amount) {
    return '$outcome · $amount';
  }

  @override
  String claimWaitingForSender(String sender) {
    return 'Venter på, at $sender sender det';
  }

  @override
  String claimArrivedInDollars(String amount) {
    return '$amount er i dine Dollar';
  }

  @override
  String get claimPlacePrediction => 'Afgiv forudsigelsen';

  @override
  String get claimPlaceInvestment => 'Placer investeringen';

  @override
  String get claimOpenMarket => 'Åbn markedet';

  @override
  String get claimAlreadyClaimed => 'Dette link er allerede indløst.';

  @override
  String get claimExpired => 'Dette link er udløbet.';

  @override
  String get claimUnavailable => 'Dette link er ikke tilgængeligt.';

  @override
  String get claimFailed => 'Kunne ikke indløse. Prøv igen.';

  @override
  String get claimNeedsWallet =>
      'Din tegnebog er ved at blive gjort klar. Prøv igen om lidt.';

  @override
  String get shareMarketShareLink => 'Send linket';

  @override
  String shareMarketLookAt(String title, String link) {
    return 'Se det her på Kute: $title $link';
  }

  @override
  String shareMarketChance(String chance) {
    return '$chance % chance';
  }

  @override
  String get sendRecipientSearchHint => 'Navn, telefon eller kryptoadresse';

  @override
  String get sendRecipientSearchHintNoPhone => 'Navn eller kryptoadresse';

  @override
  String get sendMoveToYourDollars => 'Flyt til dine Dollars';

  @override
  String get sendMoveToYourBitcoin => 'Flyt til din Bitcoin';

  @override
  String sendWhatTitle(String name) {
    return 'Send til $name';
  }

  @override
  String get sendWhatSubtitle => 'Hvad sender du?';

  @override
  String get sendWhatGift => 'En forudsigelse eller investering';

  @override
  String get sendDollarsTitle => 'Send dollar';

  @override
  String sendCoinTitle(String coin) {
    return 'Send $coin';
  }

  @override
  String get sendContacts => 'Kontakter';

  @override
  String get sendToAFriend => 'Send til en ven';

  @override
  String get sendToAFriendSub =>
      'De indløser det med Kute, ingen tegnebog nødvendig';

  @override
  String get sendDollarsToAFriend => 'Send dollars til en ven';

  @override
  String get sendSomeoneElse => 'En anden';

  @override
  String get sendAllowContactsInSettings => 'Tillad kontakter i Indstillinger';

  @override
  String get sendAllowContactsInSettingsSub =>
      'Kute kan kun vise kontakter, du tillader';

  @override
  String get sendNoContactsMatch => 'Ingen kontakter matcher';

  @override
  String get sendContactsSearchHint => 'Søg i kontakter';

  @override
  String get sendContactsSeeYours => 'Se dine kontakter';

  @override
  String get sendContactsSeeYoursSub => 'Send til venner fra din telefonbog';

  @override
  String sendLinkToPhone(String phone) {
    return 'Send et link til $phone';
  }

  @override
  String get sendBadgeKute => 'På Kute';

  @override
  String get sendBadgeLightning => 'Lightning-adresse';

  @override
  String get usdReceiveFromYourBitcoin => 'Fra din Bitcoin';

  @override
  String get receiveFromYourDollars => 'Fra dine Dollars';

  @override
  String usdDollarsBalanceLine(String amount) {
    return '$amount i Dollars';
  }

  @override
  String get receiveBitcoinAndLightning => 'Bitcoin og Lightning';

  @override
  String get sendRailBitcoinOnchain => 'Bitcoin · on-chain';

  @override
  String get sendRailLightning => 'Lightning';

  @override
  String get sendRailSpark => 'Spark';

  @override
  String usdSendNotNetworkAddress(String network) {
    return 'Ikke en $network-adresse';
  }

  @override
  String usdSendResolvedRail(String network, String asset) {
    return '$network · $asset';
  }

  @override
  String get sendPickMarket => 'Send en forudsigelse eller investering';

  @override
  String get sendPickMarketSub => 'Søg et marked, og vælg så siden';

  @override
  String get sendPickMarketSearchHint => 'Søg i forudsigelser og investering';

  @override
  String get sendPickMarketNoResults => 'Intet matcher';

  @override
  String get sendPickSideSub => 'Vælg den side, de får';

  @override
  String get shareSendAgainWhatsApp => 'Send igen via WhatsApp';

  @override
  String get shareSendAgainSms => 'Send igen via sms';

  @override
  String get sendToLabel => 'Send til';

  @override
  String get predictionsChance => 'chance';

  @override
  String get actionSoon => 'Snart';

  @override
  String get sendDollarsCaption => '\$ · stocks · ₿';

  @override
  String get buyDollarsAction => 'Køb dollars';

  @override
  String get passkeyPrfUnsupportedTitle =>
      'Denne adgangskodeadministrator kan ikke rumme din Kute-tegnebog';

  @override
  String get passkeyPrfUnsupportedBody =>
      'Den understøtter ikke den nøgle, Kute skal bruge, så intet blev oprettet.';

  @override
  String get passkeyPrfUseApplePasswords => 'Brug Apple Adgangskoder';

  @override
  String get passkeyPrfUseGooglePasswordManager =>
      'Brug Google Adgangskodeadministrator';

  @override
  String get passkeyPrfPickApplePasswords =>
      'Vælg Adgangskoder, når du bliver spurgt';

  @override
  String get passkeyPrfPickGooglePasswordManager =>
      'Vælg Google Adgangskodeadministrator, når du bliver spurgt';

  @override
  String get passkeyPrfUsePhraseInstead => 'Brug en gendannelsesfrase i stedet';

  @override
  String get passkeyPrfTryAgain => 'Prøv igen';

  @override
  String get passkeyPrfSignInTitle =>
      'Denne adgangskodeadministrator returnerede ikke din Kute-nøgle';

  @override
  String get passkeyPrfSignInBody =>
      'Intet blev ændret. Prøv igen, og vælg den adgangskodeadministrator, der har din Kute-adgangsnøgle.';

  @override
  String get passkeyPrfRestoreBody =>
      'Den understøtter ikke den nøgle, Kute skal bruge for at åbne din tegnebog. Gendan med din gendannelsesfrase i stedet.';

  @override
  String get passkeyPrfRestoreWithPhrase => 'Gendan med din gendannelsesfrase';

  @override
  String get passkeyChoiceWorksWithApple => 'Virker med Apple Adgangskoder';

  @override
  String get passkeyChoiceWorksWithGoogle =>
      'Virker med Google Adgangskodeadministrator';

  @override
  String get sendRecipientSendingTo => 'Sender til';

  @override
  String get sendRecipientChange => 'Skift';

  @override
  String get sendOtherContacts => 'Andre kontakter';

  @override
  String get chartSheetTitle => 'Graf';

  @override
  String get chartIndEmaNote => 'Kortsigtet trend, vender hurtigt';

  @override
  String get chartIndBb => 'Bollinger-bånd';

  @override
  String get chartIndBbNote => 'Hvor meget prisen typisk svinger';

  @override
  String get chartIndRsiNote => 'Om køb eller salg er overdrevet';

  @override
  String get chartIndMacdNote => 'Momentum, der vender op eller ned';

  @override
  String get chartIndVwapNote => 'Gennemsnitspris betalt, vægtet efter volumen';

  @override
  String get chartIndVolumeNote => 'Hvor meget der blev handlet i hver periode';

  @override
  String get chartReset => 'Nulstil';

  @override
  String chartPaneLimit(String name) {
    return '$name er slået fra: der er plads til to under grafen';
  }

  @override
  String get chartToolCursor => 'Markør';

  @override
  String get chartToolHorizontalLine => 'Vandret linje';

  @override
  String get chartToolPriceLine => 'Prislinje';

  @override
  String get chartPriceLines => 'Prislinjer';

  @override
  String get chartPriceLineNew => 'Ny linje';

  @override
  String get chartPriceLineNewNote => 'Tjekkes kun, mens Kute er åben';

  @override
  String get chartPriceLineAbove => 'Over prisen';

  @override
  String get chartPriceLineBelow => 'Under prisen';

  @override
  String chartPriceLineReachedOn(String when) {
    return 'Nået $when';
  }

  @override
  String chartPriceLineReachedToast(String coin, String price) {
    return '$coin nåede $price';
  }

  @override
  String chartPriceLineLimit(int count) {
    return 'Du har $count prislinjer. Fjern en for at tilføje en ny.';
  }

  @override
  String get chartPriceLineAtPrice =>
      'Det er prisen nu. Vælg et niveau over eller under den.';

  @override
  String get chartPriceLineTooFar =>
      'Det er for langt fra prisen. Vælg et tættere niveau.';

  @override
  String get chartPriceLineRemoveTitle => 'Fjern denne prislinje?';

  @override
  String chartPriceLineRemoveBody(String coin, String price) {
    return '$coin ved $price';
  }

  @override
  String get chartPriceLineRemoveCta => 'Fjern';

  @override
  String get chartMoreTools => 'Mere';

  @override
  String get chartColor => 'Farve';

  @override
  String get chartBlueColor => 'Blå';

  @override
  String get chartLineSolid => 'Fuld linje';

  @override
  String get chartLineDashed => 'Stiplet linje';

  @override
  String get chartExtendLine => 'Forlæng til højre';

  @override
  String get chartLock => 'Lås';

  @override
  String get chartUnlock => 'Lås op';

  @override
  String get chartDuplicate => 'Dupliker';

  @override
  String chartHintTapFirstPoint(String tool) {
    return 'Tryk på det første punkt: $tool';
  }

  @override
  String get chartHintTapSecondPoint => 'Tryk nu på det andet punkt.';

  @override
  String chartHintToolKept(String tool) {
    return '$tool forbliver valgt. Tryk på det for at stoppe.';
  }

  @override
  String get chartHintLocked => 'Låst. Lås op for at flytte den.';

  @override
  String get chartHintPickToolKeep =>
      'Vælg et værktøj. Dobbelttryk for at beholde det valgt.';

  @override
  String hlAboutTradedOn(String venue, String kind) {
    return 'Handles på $venue · $kind';
  }

  @override
  String hlAboutMarketLabel(String name, String ticker) {
    return '$name ($ticker)';
  }

  @override
  String hlAboutFallbackBuilder(String market, String kind, String venue) {
    return '$market · $kind, der handles på $venue via Hyperliquid.';
  }

  @override
  String hlAboutFallbackMain(String market, String kind) {
    return '$market · $kind, der handles på Hyperliquid.';
  }

  @override
  String get hlAboutKindCryptoPerp => 'en perpetual på en kryptotoken';

  @override
  String get hlAboutKindStockPerp => 'en aktiebaseret perpetual';

  @override
  String get hlAboutKindCommodityPerp => 'en råvarebaseret perpetual';

  @override
  String get hlAboutKindIndexPerp => 'en indeksbaseret perpetual';

  @override
  String get hlAboutKindFxPerp => 'en perpetual på et valutapar';

  @override
  String get hlAboutKindPreIpoPerp =>
      'en perpetual på et privat selskab før dets IPO';

  @override
  String get hlAboutKindRatesPerp => 'en rente-perpetual';

  @override
  String get hlAboutKindPerp => 'en perpetual';

  @override
  String get hlAboutKindSpot => 'en spot-token';

  @override
  String get hlAboutKindStockSpot => 'en spot-token, der følger en aktie';

  @override
  String get hlAboutKindCommoditySpot => 'en spot-token, der følger en råvare';

  @override
  String get hlAboutKindIndexSpot => 'en spot-token, der følger et indeks';

  @override
  String get receiptAskWhatHappened => 'Hvad skete der her?';

  @override
  String receiptCardOnSide(String side) {
    return 'Jeg er på $side';
  }

  @override
  String get receiptCardEntryChance => 'Chance, da jeg gik ind';

  @override
  String get receiptCardCashedOut => 'Indkasseret';

  @override
  String receiptCardSoldFor(String amount) {
    return 'Solgt for $amount';
  }

  @override
  String get receiptCardNotThisTime => 'Ikke denne gang';

  @override
  String get receiptCardPaidOut => 'Udbetalt';

  @override
  String get receiptCardMoved => 'Flyttet';

  @override
  String get receiptEdgeNoBank =>
      'Ingen banker kom til skade ved denne betaling.';

  @override
  String get receiptEdgeSentNext => 'Sendt. Næste.';

  @override
  String get receiptEdgeLanded => 'Landet. Ingen formularer udfyldt.';

  @override
  String get receiptEdgeIncoming =>
      'Den er på vej. Tålmodighed er en funktion.';

  @override
  String get receiptEdgeMoved => 'Samme penge. Bedre sted.';

  @override
  String get receiptEdgeStacked => 'Stablet lidt mere.';

  @override
  String get receiptEdgeTookSome => 'Tog lidt af bordet.';

  @override
  String get receiptEdgeLockedIn => 'Låst. Nu venter vi.';

  @override
  String get receiptEdgeOnRecord => 'Min vurdering. Officielt.';

  @override
  String get receiptEdgeTookWin => 'Tog gevinsten og gik.';

  @override
  String get receiptEdgeCutIt => 'Skar den. Videre.';

  @override
  String get receiptEdgeInAndOut => 'Ind og ud.';

  @override
  String get receiptEdgeWrongToday => 'Forkert i dag. Tilbage i morgen.';

  @override
  String get receiptEdgeLesson => 'Lektien er betalt fuldt ud.';

  @override
  String get receiptEdgeCollected => 'Forudså det. Hentede det.';

  @override
  String get receiptEdgeOpened => 'Inde. Nu er det op til markedet.';

  @override
  String get receiptResult => 'Resultat';

  @override
  String get categoryFilterPrompt => 'Filter';

  @override
  String activityPaidFrom(String source) {
    return 'Betalt fra $source';
  }

  @override
  String activityPaidFromBoth(String first, String second) {
    return 'Betalt fra $first og $second';
  }

  @override
  String predictNextWindow(String time) {
    return 'Næste · $time';
  }

  @override
  String predictRoundWindow(String asset, String start, String end) {
    return '$asset op eller ned · $start–$end';
  }

  @override
  String predictUpOrDownCompact(String asset, int minutes) {
    return '$asset op eller ned · $minutes min';
  }

  @override
  String get sendFrequent => 'Hyppige';

  @override
  String get sendAllContacts => 'Alle kontakter';

  @override
  String get shareCardReadyTitle => 'Dit kort er klar';

  @override
  String shareCardToday(String change) {
    return '$change i dag';
  }

  @override
  String shareCardForNamed(String name) {
    return 'Til $name';
  }

  @override
  String get shareCardForYou => 'Til dig';

  @override
  String shareCardPickForNamed(String name) {
    return '$name, et tip til dig';
  }

  @override
  String get shareCardPickForYou => 'Et tip til dig';

  @override
  String get shareCardInvestmentForYou => 'En investering til dig';

  @override
  String shareCardInvestmentForNamed(String name) {
    return '$name, en investering til dig';
  }

  @override
  String shareCardPositionInvest(String side, String asset) {
    return '$side $asset';
  }

  @override
  String shareCardOutcomeToWin(String outcome) {
    return '$outcome vinder';
  }

  @override
  String shareCardInBitcoin(String amount) {
    return 'i bitcoin · $amount';
  }

  @override
  String get shareCardClaimOnKute => 'Indløs det på Kute';

  @override
  String get shareEdgeStockEarly => 'Nogle af os køber før overskrifterne.';

  @override
  String shareEdgeStockWelcome(String change) {
    return 'Op $change. Selv tak.';
  }

  @override
  String shareEdgeStockToldYou(String name) {
    return '$name. Hvad sagde jeg.';
  }

  @override
  String get shareEdgeStockDiscount => 'Udsalg, ikke katastrofe.';

  @override
  String get shareEdgeStockPanic => 'Køber, mens du går i panik.';

  @override
  String shareEdgePredictionEarly(String chance) {
    return '$chance siger, jeg er tidligt ude, ikke forkert på den.';
  }

  @override
  String shareEdgePredictionCrowd(String chance) {
    return '$chance af flokken tager fejl.';
  }

  @override
  String get shareEdgePredictionDare => 'Tag den anden side. Bare prøv.';

  @override
  String get shareEdgePredictionPolitics =>
      'Meningsmålinger er holdninger. Det her er penge.';

  @override
  String shareEdgePredictionSports(String outcome) {
    return '$outcome eller intet.';
  }

  @override
  String get shareEdgeMoneyWisely => 'Brug dem klogt. Eller lad være.';

  @override
  String get shareEdgeMoneyFlex => 'Se det som et flex.';

  @override
  String get shareEdgeMoneyBitcoin => 'Gratis bitcoin. Sjældent syn.';

  @override
  String get shareEdgeBragPattern => 'Ikke held. Mønstergenkendelse.';

  @override
  String shareEdgeBragScrolling(String amount) {
    return '$amount, mens du scrollede.';
  }

  @override
  String get shareEdgeBragStillTrading => 'Langt nede, handler stadig.';

  @override
  String shareEdgeBragCharacter(String amount) {
    return 'Karakteropbygning, $amount ad gangen.';
  }

  @override
  String get shareEdgePatience => 'Tålmodighed er også en position.';

  @override
  String shareCardChanceOf(String outcome) {
    return 'Chance for $outcome';
  }

  @override
  String shareCardAmountOn(String amount, String outcome) {
    return '$amount på $outcome';
  }

  @override
  String get bragMyPosition => 'Min position';

  @override
  String get shareCardOutcomeYes => 'Ja';

  @override
  String get shareCardOutcomeNo => 'Nej';

  @override
  String shareCardHeadlineUp(String name, String price, String change) {
    return '$name står i $price, op $change i dag';
  }

  @override
  String shareCardHeadlineDown(String name, String price, String change) {
    return '$name står i $price, ned $change i dag';
  }

  @override
  String shareCardHeadlineIs(String name, String price) {
    return '$name står i $price';
  }

  @override
  String shareCardHeadlinePreIpo(String name, String price) {
    return '$name handles til implicit $price';
  }

  @override
  String shareCardHeadlineBarrel(String name, String price) {
    return '$name til $price pr. tønde';
  }

  @override
  String shareCardHeadlineOunce(String name, String price) {
    return '$name til $price pr. ounce';
  }

  @override
  String shareCardHeadlineAt(String name, String price) {
    return '$name til $price';
  }

  @override
  String shareCardHeadlinePoliticsNamed(String outcome, String chance) {
    return 'Markederne giver $outcome $chance chance';
  }

  @override
  String shareCardHeadlinePoliticsBinary(String chance) {
    return 'Markederne giver det $chance chance';
  }

  @override
  String shareCardHeadlineSportsVs(
      String outcome, String chance, String opponent) {
    return 'Favorit: $outcome med $chance mod $opponent';
  }

  @override
  String shareCardHeadlineSportsFav(String outcome, String chance) {
    return 'Favorit: $outcome med $chance';
  }

  @override
  String shareCardHeadlineSportsToWin(String outcome, String chance) {
    return '$outcome: $chance for sejr';
  }

  @override
  String shareCardHeadlineCryptoBinary(String chance) {
    return '$chance odds for, at det sker';
  }

  @override
  String shareCardHeadlineCryptoNamed(String chance, String outcome) {
    return '$chance odds på $outcome';
  }

  @override
  String shareCardHeadlineEconomyBinary(String chance) {
    return '$chance chance for, at det sker';
  }

  @override
  String shareCardHeadlineEconomyNamed(String chance, String outcome) {
    return '$chance chance for $outcome';
  }

  @override
  String shareCardHeadlineSayYes(String chance) {
    return '$chance siger ja';
  }

  @override
  String shareCardHeadlineSayNo(String chance) {
    return '$chance siger nej';
  }

  @override
  String shareCardHeadlineFallback(String outcome, String chance) {
    return '$outcome: $chance chance';
  }

  @override
  String claimCardFromFriendNamed(String name) {
    return '$name, en ven har sendt dig';
  }

  @override
  String get claimCardFromFriend => 'En ven har sendt dig';

  @override
  String claimCardPickNamed(String name) {
    return '$name, en ven har sendt dig et tip';
  }

  @override
  String get claimCardPick => 'En ven har sendt dig et tip';

  @override
  String get claimCardTapClaim => 'De er dine. Tryk på Indløs.';

  @override
  String get bragWonCaps => 'Sagde det jo';

  @override
  String bragWonFrom(String entry) {
    return 'Vundet fra $entry';
  }

  @override
  String bragWonPaidPayout(String paid, String payout) {
    return 'Betalt $paid · Udbetalt $payout';
  }

  @override
  String get bragWonAction => 'Prål med denne gevinst';

  @override
  String get bragEdgeWonReceipts => 'Afgjort. Kvitteringen er vedlagt.';

  @override
  String bragEdgeWonAgedWell(String entry) {
    return 'Inde ved $entry. Holdt hele vejen.';
  }

  @override
  String bragEdgeWonRight(String amount) {
    return '$amount for at have ret.';
  }

  @override
  String get challengeToggle => 'Udfordr dem';

  @override
  String get challengeToggleSub => 'Udfordr dem til at tage den anden side';

  @override
  String get challengeCaps => 'Jeg udfordrer dig';

  @override
  String challengeCapsNamed(String name) {
    return '$name, jeg udfordrer dig';
  }

  @override
  String get challengeCapsRecipient => 'En ven udfordrer dig';

  @override
  String challengeCapsRecipientNamed(String name) {
    return '$name, en udfordring';
  }

  @override
  String get challengeMySide => 'Min side';

  @override
  String get challengeFriendSide => 'Vennens side';

  @override
  String get challengeYourSide => 'Din side?';

  @override
  String challengeStake(String amount) {
    return '$amount at spille for, giver jeg';
  }

  @override
  String challengeEdgeWrong(String side) {
    return 'Jeg er på $side. Tager jeg fejl? Tag den anden side.';
  }

  @override
  String challengeEdgeFight(String side) {
    return 'Jeg siger $side. Tør du tage den?';
  }

  @override
  String challengeEdgeProve(String side) {
    return '$side. Bevis, at jeg tager fejl.';
  }

  @override
  String challengeEdgeMove(String side) {
    return 'Jeg valgte $side. Din tur.';
  }

  @override
  String get shareEdgeMoneyNoStrings => 'Ingen bindinger. Jeg har tjekket.';

  @override
  String get shareEdgeMoneyMakeItText => 'Penge, men som en sms.';

  @override
  String get shareEdgeMoneyLowBar => 'Hurtigere end banken. Lav overligger.';

  @override
  String get shareEdgeMoneyNoForms => 'Ingen blanketter. Ingen småsnak.';

  @override
  String get shareEdgeMoneyActNatural => 'Overraskelse. Lad som ingenting.';

  @override
  String get shareEdgeMoneyInAdvance => 'Selv tak, på forskud.';

  @override
  String shareEdgeMoneyNoQuestions(String amount) {
    return '$amount. Ingen spørgsmål.';
  }

  @override
  String get shareEdgeMoneyNotALoan => 'En gave. Ikke et lån. Formentlig.';

  @override
  String get shareEdgeMoneyAllAtOnce => 'Brug ikke det hele på én gang.';

  @override
  String get shareEdgeMoneyGetUsed => 'Væn dig ikke til det.';

  @override
  String get shareEdgeMoneyLittleEgo => 'Sendt med kærlighed. Og lidt ego.';

  @override
  String get shareEdgeMoneyNoBank => 'Ingen bank blev spurgt til råds.';

  @override
  String get shareEdgeMoneyHandlePatience =>
      'Bitcoin. Håndteres med tålmodighed.';

  @override
  String get shareEdgeMoneyStackResponsibly => 'Stabl ansvarligt.';

  @override
  String get shareEdgeMoneyNoLecture => 'Bitcoin. Ingen belæring medfølger.';

  @override
  String get shareEdgeMoneyTinySats => 'Små sats. Stort ansvar.';

  @override
  String get shareEdgeMoneySameDollars => 'Digitale dollar. Samme dollar.';

  @override
  String get shareEdgeMoneyNoEnvelope => 'Kontanter, minus kuverten.';

  @override
  String get shareEdgeMoneyNoExchange => 'Dollar. Uden lufthavnskurs.';

  @override
  String get shareEdgePickScreenshot => 'Mit bud. Tag et screenshot.';

  @override
  String get shareEdgePickSaidFirst => 'Arkiveret under: sagde det først.';

  @override
  String shareEdgePickFinalAnswer(String side) {
    return '$side. Endeligt svar.';
  }

  @override
  String get shareEdgePickStrongOpinion =>
      'Ikke et råd. Bare en stærk holdning.';

  @override
  String get shareEdgePickDidReading => 'Jeg har læst på lektien. Næsten.';

  @override
  String get shareEdgePickToldYouSo => 'Gemmer den til hvad-sagde-jeg.';

  @override
  String get shareEdgePickConviction => 'Overbevisning klæder mig.';

  @override
  String get shareEdgePickNotFree => 'Meninger er gratis. Den her er ikke.';

  @override
  String shareEdgePickAmountSays(String amount, String side) {
    return '$amount siger $side.';
  }

  @override
  String get shareEdgePickLowDrama => 'Lavt drama. Høj overbevisning.';

  @override
  String get shareEdgePickInsufferable => 'Går den hjem, bliver jeg ulidelig.';

  @override
  String get shareEdgePickRevolutionary => 'Valgte favoritten. Banebrydende.';

  @override
  String shareEdgePickSmartCrowd(String chance) {
    return '$chance er enige. Klog flok.';
  }

  @override
  String get shareEdgePickSafePick => 'Sikkert valg. Stadig et valg.';

  @override
  String get shareEdgePickWithOdds => 'Fulgte oddsene. Chokerende.';

  @override
  String get shareEdgePickOnPurpose => 'Underdog. Med vilje.';

  @override
  String shareEdgePickOnlySee(String chance) {
    return 'Kun $chance ser det. Fint med mig.';
  }

  @override
  String get shareEdgePickLongShot => 'Langskud. Kort forklaring.';

  @override
  String get shareEdgePickContrarian => 'Mod strømmen, ikke forvirret.';

  @override
  String get shareEdgeTopicDebates => 'Debatter er støj. Odds er ikke.';

  @override
  String get shareEdgeTopicCoach => 'Alle er landstræner i dag.';

  @override
  String get shareEdgeTopicVolatility => 'Volatilitet medfølger. Gratis.';

  @override
  String get shareEdgeTopicMinutes => 'Læs referaterne. Alle sammen.';

  @override
  String get shareEdgeMarketPickOrWatch => 'Vælg side. Eller bare se med.';

  @override
  String get shareEdgeMarketHasOdds => 'Meninger er gratis. Den her har odds.';

  @override
  String get shareEdgeMarketUntilResolves =>
      'Alle er eksperter, til det afgøres.';

  @override
  String get shareEdgeMarketGroupChat => 'Gruppechat, mød oddsene.';

  @override
  String get shareEdgeMarketHotTakes => 'Hot takes velkomne. Odds vedlagt.';

  @override
  String get shareEdgeMarketJustMarket => 'Ikke et råd. Bare markedet.';

  @override
  String get shareEdgeMarketOddsMove => 'Odds skifter. Spørgsmålet står fast.';

  @override
  String get shareEdgeMarketYourCall => 'Dit valg. Intet pres.';

  @override
  String get shareEdgeMarketDiscuss => 'Diskutér. Roligt.';

  @override
  String get shareEdgeMarketWhereLand => 'Hvor lander du?';

  @override
  String shareEdgeMarketSayDiscuss(String chance, String side) {
    return '$chance siger $side. Diskutér.';
  }

  @override
  String get shareEdgeMarketHarder => 'Ja eller nej. Sværere, end det lyder.';

  @override
  String get shareEdgeMarketTwoAnswers => 'Ét spørgsmål. To svar.';

  @override
  String shareEdgeMarketNotGuarantee(String chance) {
    return '$chance er ingen garanti.';
  }

  @override
  String get shareEdgeMarketFeelings => 'Enkelt spørgsmål. Blandede følelser.';

  @override
  String get shareEdgeMarketLikely => 'Sandsynligt er ikke sikkert.';

  @override
  String shareEdgeMarketLeads(String leader) {
    return '$leader fører. Intet er afgjort.';
  }

  @override
  String shareEdgeMarketCoronation(String chance) {
    return '$chance er ingen kroning.';
  }

  @override
  String shareEdgeMarketHistoryWait(String leader) {
    return 'Grafen: $leader. Historien: vent lidt.';
  }

  @override
  String get shareEdgeMarketAskTomorrow =>
      'Førende i dag. Spørg igen i morgen.';

  @override
  String get shareEdgeMarketCrowdedField => 'Mange i feltet. Ét svar.';

  @override
  String shareEdgeMarketStayTuned(String leader, String chance) {
    return '$leader på $chance. Fortsættelse følger.';
  }

  @override
  String get shareEdgeMarketLeadingNotWinning => 'At føre er ikke at vinde.';

  @override
  String get shareEdgeMarketNotSureThing => 'Favorit, ikke en sikker sag.';

  @override
  String get shareEdgeMarketUpsets => 'Overraskelser sker. Favoritter også.';

  @override
  String get shareEdgeMarketGameDecides =>
      'Kampen afgør. Ikke kommentarfeltet.';

  @override
  String get shareEdgeMarketOddsDontPlay => 'Odds står ikke på banen.';

  @override
  String get shareEdgeMarketScoreboard => 'Snak nu. Resultattavle senere.';

  @override
  String challengeEdgeComeAtMe(String side) {
    return '$side. Kom bare an.';
  }

  @override
  String challengeEdgeOnNotice(String side) {
    return 'Jeg er på $side. Du er advaret.';
  }

  @override
  String challengeEdgeTalkCheap(String side) {
    return '$side. Snak er gratis. Vælg side.';
  }

  @override
  String challengeEdgeScared(String side) {
    return '$side. Bange? Forståeligt.';
  }

  @override
  String challengeEdgeKnowBetter(String side) {
    return '$side. Medmindre du ved bedre.';
  }

  @override
  String challengeEdgeTurnWrong(String side) {
    return '$side her. Din tur til at tage fejl.';
  }

  @override
  String challengeEdgeNotSorry(String side) {
    return '$side, og jeg undskylder ikke.';
  }

  @override
  String challengeEdgeAllYours(String side) {
    return 'Jeg tog $side. Du får den anden.';
  }

  @override
  String challengeEdgeConvince(String side) {
    return '$side. Overbevis mig om andet.';
  }

  @override
  String challengeEdgeSeeYou(String side) {
    return '$side. Vi ses ved afgørelsen.';
  }

  @override
  String challengeEdgeReceipts(String side) {
    return 'Jeg er på $side. Kom med beviser.';
  }

  @override
  String get shareEdgeStockJustChart => 'Ikke et råd. Bare en graf.';

  @override
  String get shareEdgeStockFeelings => 'Grafer er ligeglade med følelser.';

  @override
  String shareEdgeStockHeardOfIt(String name) {
    return '$name. Du har nok hørt om den.';
  }

  @override
  String get shareEdgeStockActNormal => 'Grøn dag. Opfør dig normalt.';

  @override
  String shareEdgeStockJustChange(String change) {
    return 'Slap af. Det er kun $change.';
  }

  @override
  String get shareEdgeStockIKnew => 'Siger ikke, jeg vidste det. Men ja.';

  @override
  String get shareEdgeStockTomorrow => 'Op i dag. I morgen? Ikke mit problem.';

  @override
  String shareEdgeStockGreenLooks(String name) {
    return 'Grøn klæder $name.';
  }

  @override
  String get shareEdgeStockEgoSteady => 'Grafen op. Egoet stabilt.';

  @override
  String get shareEdgeStockDontClap => 'Ingen klapsalver. Bare kig.';

  @override
  String get shareEdgeStockDoubleDigits => 'Tocifret. Det tillader jeg.';

  @override
  String shareEdgeStockCheckShorts(String change) {
    return 'Op $change. Se lige til shortsælgerne.';
  }

  @override
  String get shareEdgeStockCalmAsEver => 'Rød dag. Rolig som altid.';

  @override
  String shareEdgeStockZoomOut(String change) {
    return 'Ned $change. Zoom ud.';
  }

  @override
  String get shareEdgeStockPanicOptional => 'Dyk sker. Panik er valgfri.';

  @override
  String shareEdgeStockCharacterArc(String change) {
    return 'Ned $change. Karakterudvikling.';
  }

  @override
  String get shareEdgeStockPlotTwist => 'Et dyk, ikke et plottwist.';

  @override
  String get shareEdgeStockStillHere => 'Ned i dag. Stadig her.';

  @override
  String get shareEdgeStockAsIntended => 'Volatilitet: virker efter hensigten.';

  @override
  String get shareEdgeStockBadDay => 'Alle grafer har en dårlig dag.';

  @override
  String shareEdgeStockDeepBreaths(String change) {
    return 'Ned $change. Træk vejret dybt.';
  }

  @override
  String get shareEdgeStockRiveting => 'Intet skete. Fængslende.';

  @override
  String get shareEdgeStockBoringUnderrated =>
      'Flad dag. Kedeligt er undervurderet.';

  @override
  String get shareEdgeStockSideways => 'Sidelæns er også en retning.';

  @override
  String get shareEdgeStockSuspicious => 'Intet drama i dag. Mistænkeligt.';

  @override
  String get shareEdgeStockNap => 'Grafen tog en lur.';

  @override
  String get shareEdgeStockPaintDry => 'Ser maling tørre. Professionelt.';

  @override
  String get shareEdgeStockUnchanged => 'Uændret. Uanfægtet.';

  @override
  String get shareEdgeStockShortUnbothered => 'Short og uanfægtet.';

  @override
  String get shareEdgeStockNotEverythingUp => 'Ikke alt går op.';

  @override
  String get shareEdgeStockGravity => 'Tyngdekraft er også en strategi.';

  @override
  String get shareEdgeStockShortHype => 'Shorter hypen. Høfligt.';

  @override
  String get shareEdgeStockShortContrarian => 'Mod strømmen, med en graf.';

  @override
  String get shareEdgeStockFlipSide => 'Nogen skal tage den anden side.';

  @override
  String shareEdgeStockAsPlanned(String change) {
    return 'Ned $change. Som planlagt.';
  }

  @override
  String get shareEdgeStockICanWait => 'Op i dag. Jeg kan vente.';

  @override
  String get shareEdgeBragQuietlyGreen => 'Stille og roligt i plus.';

  @override
  String get shareEdgeBragGreenSuits => 'Grøn klæder mig.';

  @override
  String get shareEdgeBragCopyMe => 'Forklaring? Så kopierer du mig.';

  @override
  String get shareEdgeBragHumbleWorking => 'Ydmyg? Jeg arbejder på det.';

  @override
  String get shareEdgeBragNotVibes => 'Resultater, ikke vibes.';

  @override
  String get shareEdgeBragMildlyPleased => 'Ikke overrasket. Mildt tilfreds.';

  @override
  String get shareEdgeBragNotAPromise => 'Tidligere resultater. Intet løfte.';

  @override
  String get shareEdgeBragBeforeItChanges => 'Screenshot, før det ændrer sig.';

  @override
  String get shareEdgeBragMainCharacter => 'Hovedrolle-energi.';

  @override
  String shareEdgeBragUnbearable(String amount) {
    return '$amount. Nu bliver jeg ulidelig.';
  }

  @override
  String get shareEdgeBragBeingCalm => 'Sådan ser jeg rolig ud.';

  @override
  String get shareEdgeBragAllegedly => 'Stort tal. Lille ego. Angiveligt.';

  @override
  String get shareEdgeBragStillAWin => 'Lille sejr. Stadig en sejr.';

  @override
  String shareEdgeBragRome(String amount) {
    return '$amount. Rom tog også tid.';
  }

  @override
  String get shareEdgeBragModest => 'Beskedent. Ligesom mig.';

  @override
  String get shareEdgeBragHumbled => 'Midlertidigt ydmyget.';

  @override
  String get shareEdgeBragRedPhase => 'Rød er en fase.';

  @override
  String shareEdgeBragLessons(String amount) {
    return 'Nede $amount. Lærdom medfølger.';
  }

  @override
  String get shareEdgeBragNotOut => 'Nede, ikke ude.';

  @override
  String get shareEdgeBragGrowth => 'Deler mine tab. Personlig vækst.';

  @override
  String get shareEdgeBragHumbleEra => 'Det her er min ydmyge æra.';

  @override
  String get shareEdgeBragOnTheChin => 'Tog den på hagen. Med stil.';

  @override
  String get shareEdgeBragNotMyBest => 'Ikke min bedste. Ikke min sidste.';

  @override
  String get shareEdgeBragDignified => 'Rød, men med værdighed.';

  @override
  String get shareEdgeBragTuition => 'Tab er lærepenge.';

  @override
  String get shareEdgeBragNetCalm => 'Netto nul. Netto ro.';

  @override
  String get shareEdgeBragBalanced => 'Fladt. Perfekt balanceret.';

  @override
  String get shareEdgeBragDidntPanic => 'Ingen sejr. Intet tab. Ingen panik.';

  @override
  String get shareEdgeBragUndefeated => 'Break-even er ubesejret.';

  @override
  String get shareEdgeBragWithStyle => 'Sidelæns, med stil.';

  @override
  String get shareEdgeBragSharedAnyway => 'Intet at se. Delt alligevel.';

  @override
  String get shareEdgeBragSteadyHands => 'Flad linje. Rolige hænder.';

  @override
  String get shareEdgeBragBlinked => 'Markedet blinkede. Ikke mig.';

  @override
  String get shareEdgeBragEvenTemper => 'I ligevægt. Ligesom mig.';

  @override
  String get shareEdgeBragNoDrama => 'Nul drama. Nul ændring.';

  @override
  String get bragEdgeWonToldPolitely => 'Hvad sagde jeg. Høfligt.';

  @override
  String get bragEdgeWonNormal => 'Jeg havde ret. Jeg tager det roligt.';

  @override
  String get bragEdgeWonMyFavour => 'Afgjort til min fordel.';

  @override
  String get bragEdgeWonPaysSometimes => 'At have ret lønner sig. Somme tider.';

  @override
  String get bragEdgeWonAgreed => 'Markedet var enigt. Til sidst.';

  @override
  String get bragEdgeWonMySide => 'Min side leverede.';

  @override
  String get bragEdgeWonThenPayout => 'Tålmodighed, så udbetaling.';

  @override
  String get bragEdgeWonNoNotes => 'Intet at tilføje.';

  @override
  String get bragEdgeWonFutureSelf => 'Screenshot til mit fremtidige jeg.';

  @override
  String get bragEdgeWonEarlyThenRight => 'Tidligt ude. Så havde jeg ret.';

  @override
  String get bragEdgeWonCollecting => 'Henter stille og roligt.';

  @override
  String get bragEdgeWonNotSurprised => 'Overrasket? Jeg kunne lade som om.';

  @override
  String get receiptEdgeSentNoHold => 'Sendt. Ingen ventemusik.';

  @override
  String get receiptEdgeSentBeforeBank => 'Klaret, før banken åbnede.';

  @override
  String get receiptEdgeSentDrama => 'Penge flyttet. Drama udeblev.';

  @override
  String get receiptEdgeSentBusinessDays => 'Sekunder, ikke bankdage.';

  @override
  String get receiptEdgeSentThankLater => 'Sendt. Tak mig senere.';

  @override
  String get receiptEdgeSentEfficient => 'Gavmild og effektiv.';

  @override
  String get receiptEdgeSentOneTap => 'Ét tryk. Ingen formularer.';

  @override
  String get receiptEdgeSentPaidUp => 'Betalt. Videre.';

  @override
  String get receiptEdgeSentAdult => 'Gjort op. Som en voksen.';

  @override
  String receiptEdgeSentGone(String amount) {
    return '$amount, væk på sekunder.';
  }

  @override
  String get receiptEdgeSentSaga => 'At sende penge er ingen føljeton.';

  @override
  String get receiptEdgeReceivedCasual => 'Fik penge. Lader som ingenting.';

  @override
  String get receiptEdgeReceivedNoted => 'Modtaget. Noteret. Værdsat.';

  @override
  String receiptEdgeReceivedRicher(String amount) {
    return '$amount rigere. Uanfægtet.';
  }

  @override
  String get receiptEdgeReceivedThankYou => 'Landede før takkebeskeden.';

  @override
  String get receiptEdgeReceivedMoodUp => 'Penge ind. Humør op.';

  @override
  String get receiptEdgeReceivedGrace => 'Modtaget med ynde.';

  @override
  String get receiptEdgeReceivedAskTwice => 'Skulle ikke engang rykke.';

  @override
  String get receiptEdgeReceivedUnscheduled => 'Lønningsdag, uplanlagt.';

  @override
  String get receiptEdgeReceivedNoMiddle => 'Ankommet. Ingen bank imellem.';

  @override
  String get receiptEdgeReceivedCompliments =>
      'Modtager komplimenter. Og penge.';

  @override
  String get receiptEdgeIncomingAlmost => 'Næsten fremme. Lad være at stirre.';

  @override
  String get receiptEdgeIncomingLoading => 'Indlæser. Bevar roen.';

  @override
  String get receiptEdgeIncomingRefreshing =>
      'På vej. Opdatering hjælper ikke.';

  @override
  String get receiptEdgeIncomingNotChecking =>
      'Den er på vej. Jeg tjekker ikke.';

  @override
  String get receiptEdgeIncomingPending => 'Afventer. Som de fleste gode ting.';

  @override
  String get receiptEdgeIncomingPatienceMode =>
      'På vej ind. Tålmodighed slået til.';

  @override
  String get receiptEdgeIncomingSnacks => 'Undervejs. Snacks medfølger ikke.';

  @override
  String get receiptEdgeIncomingMinute => 'Gode ting tager lidt tid.';

  @override
  String get receiptEdgeIncomingMotion => 'Penge i bevægelse.';

  @override
  String get receiptEdgeIncomingWatched => 'Kigger du, lander den aldrig.';

  @override
  String get receiptEdgeMovedFurniture => 'Flytter rundt på møblerne.';

  @override
  String get receiptEdgeMovedDidntLose => 'Flyttet. Ikke tabt.';

  @override
  String get receiptEdgeMovedPockets => 'Venstre lomme, højre lomme.';

  @override
  String get receiptEdgeMovedRelocated => 'Penge, omplaceret.';

  @override
  String get receiptEdgeMovedNewRoom => 'Samme ejer. Nyt rum.';

  @override
  String get receiptEdgeMovedHousekeeping => 'Hovedrengøring, bare for penge.';

  @override
  String get receiptEdgeMovedShuffle => 'En strategisk rokade.';

  @override
  String get receiptEdgeMovedGrownUp => 'Flytter penge som en voksen.';

  @override
  String get receiptEdgeMovedOrganised => 'Styr på det. For en stund.';

  @override
  String get receiptEdgeMovedTidying => 'Rydder bare op.';

  @override
  String get receiptEdgeMovedAllocating => 'Allokerer. Meget roligt.';

  @override
  String get receiptEdgeBoughtOverthink => 'Overtænkte det ikke.';

  @override
  String get receiptEdgeBoughtPile => 'Lagt i bunken.';

  @override
  String get receiptEdgeBoughtAccumulation => 'Stille akkumulering.';

  @override
  String get receiptEdgeBoughtToldNoOne => 'Sagde det ikke til nogen. Før nu.';

  @override
  String get receiptEdgeBoughtNotTiming => 'Køber, uden at time det.';

  @override
  String receiptEdgeBoughtConviction(String amount) {
    return '$amount ren overbevisning.';
  }

  @override
  String get receiptEdgeBoughtPatience => 'Trin et: køb. Trin to: tålmodighed.';

  @override
  String get receiptEdgeBoughtNoise => 'Køber. Ignorerer støjen.';

  @override
  String get receiptEdgeBoughtBackToDay => 'Købt. Tilbage til min dag.';

  @override
  String get receiptEdgeBoughtShoes => 'Nogle køber sko.';

  @override
  String get receiptEdgeSoldKeptCool => 'Solgte lidt. Holdt hovedet koldt.';

  @override
  String get receiptEdgeSoldNoRegrets => 'Vekslet. Fortryder intet. Endnu.';

  @override
  String get receiptEdgeSoldDidntCheck => 'Solgt. Tjekker ikke kursen igen.';

  @override
  String get receiptEdgeSoldLiquidity => 'Likviditet: sikret.';

  @override
  String get receiptEdgeSoldLeftDrama => 'Tog pengene. Efterlod dramaet.';

  @override
  String get receiptEdgeSoldSleeping => 'Solgt. Sover fint.';

  @override
  String get receiptEdgeSoldCashPosition => 'Kontanter er også en position.';

  @override
  String get receiptEdgeSoldDeliberately => 'Gik i kontanter. Med vilje.';

  @override
  String get receiptEdgeSoldPressed => 'Salgsknappen: trykket. Roligt.';

  @override
  String get receiptEdgeSoldLittleCash => 'Lidt kontanter har aldrig skadet.';

  @override
  String get receiptEdgePredictedCommitted => 'Helt med. Næsten.';

  @override
  String get receiptEdgePredictedHardPart => 'Det svære er at vente.';

  @override
  String get receiptEdgePredictedSkin => 'En holdning, nu med penge bag.';

  @override
  String get receiptEdgePredictedNails => 'Afgivet. Neglene intakte.';

  @override
  String get receiptEdgePredictedTookSide =>
      'Valgte side. Holdt hovedet koldt.';

  @override
  String get receiptEdgePredictedJustMySide => 'Ikke et råd. Bare min side.';

  @override
  String get receiptEdgePredictedResolution => 'Vi ses ved afgørelsen.';

  @override
  String receiptEdgePredictedThatsThePost(String amount, String side) {
    return '$amount på $side. Det var opslaget.';
  }

  @override
  String get receiptEdgeUpInUpOut => 'Ind. Op. Ud.';

  @override
  String get receiptEdgeUpEgo => 'Gevinst hjemtaget. Ego efterladt.';

  @override
  String get receiptEdgeUpWhileGreen => 'Gik, mens den var grøn.';

  @override
  String get receiptEdgeUpWhenToLeave => 'At gå i tide er en kunst.';

  @override
  String receiptEdgeUpDoneHere(String amount) {
    return '$amount. Tak for i dag.';
  }

  @override
  String get receiptEdgeUpBooked => 'Bogført.';

  @override
  String get receiptEdgeUpNoEncore => 'Grøn exit. Intet ekstranummer.';

  @override
  String get receiptEdgeUpGreed => 'Grådighed er ikke en strategi.';

  @override
  String get receiptEdgeUpDiscipline => 'Gik ud i plus. Sjælden disciplin.';

  @override
  String get receiptEdgeUpWinIsWin => 'En sejr er en sejr.';

  @override
  String get receiptEdgeDownDignity => 'Tog tabet. Beholdt værdigheden.';

  @override
  String get receiptEdgeDownExits => 'At komme ud er også en kunst.';

  @override
  String get receiptEdgeDownQuick => 'Forkert, og hurtigt ude.';

  @override
  String get receiptEdgeDownLessonKept => 'Ude i tide. Lektien beholdt.';

  @override
  String get receiptEdgeDownStubborn => 'Hellere ude end stædig.';

  @override
  String get receiptEdgeDownTookL => 'Tog tabet. Gemte kvitteringen.';

  @override
  String get receiptEdgeDownNotMyDay => 'Lukket. Ikke min dag.';

  @override
  String get receiptEdgeDownZeroTears => 'Rød exit. Nul tårer.';

  @override
  String get receiptEdgeDownHalfSkill => 'Erkendelse er halvdelen af kunsten.';

  @override
  String receiptEdgeDownTuition(String amount) {
    return '$amount. Lærepenge betalt.';
  }

  @override
  String get receiptEdgeFlatRoundTrip => 'Tur-retur. Ingen souvenirs.';

  @override
  String get receiptEdgeFlatWiser => 'Tilbage ved start. Bare klogere.';

  @override
  String get receiptEdgeFlatZeroStress => 'Nulsum. Nul stress.';

  @override
  String get receiptEdgeFlatNoHarm => 'Ingen skade sket.';

  @override
  String get receiptEdgeFlatShrugged => 'Markedet trak på skuldrene. Jeg med.';

  @override
  String get receiptEdgeFlatStory => 'Nettoresultat: en historie.';

  @override
  String get receiptEdgeLostNextQuestion => 'Næste spørgsmål.';

  @override
  String get receiptEdgeLostRudely => 'Markedet var uenigt. Uhøfligt.';

  @override
  String get receiptEdgeLostHumour => 'Tabte én. Beholdt humoren.';

  @override
  String get receiptEdgeLostCompany => 'Forkert, men i godt selskab.';

  @override
  String get receiptEdgeLostOnMe => 'Den tager jeg på mig.';

  @override
  String get receiptEdgeLostConfidence => 'Lettere pung. Samme selvtillid.';

  @override
  String get receiptEdgeLostWrongly => 'Forudså det. Forkert.';

  @override
  String get receiptEdgeLostGraceful => 'At tabe med stil er et flex.';

  @override
  String get receiptEdgeLostOddsWereOdds => 'Odds er odds.';

  @override
  String get receiptEdgeLostAlreadyMoved => 'Videre. Allerede videre.';

  @override
  String get receiptEdgeLostUpLesson => 'En forudsigelse ned. En lektie op.';

  @override
  String get receiptEdgePaidResolved => 'Afgjort. Modtaget.';

  @override
  String get receiptEdgePaidNormal => 'Udbetalt. Opfører mig normalt.';

  @override
  String receiptEdgePaidInFull(String amount) {
    return '$amount, betalt fuldt ud.';
  }

  @override
  String get receiptEdgePaidCourtesy => 'Lønningsdag. Fordi jeg havde ret.';

  @override
  String get receiptEdgeOpenedPulse => 'Position åben. Puls normal.';

  @override
  String get receiptEdgeOpenedCalmly => 'Gik roligt ind. Går roligt ud.';

  @override
  String receiptEdgeOpenedInAt(String price) {
    return 'Inde ved $price. Noteret.';
  }

  @override
  String get receiptEdgeOpenedNotRefreshing =>
      'Inde. Opdaterer ikke hvert minut.';

  @override
  String get receiptEdgeOpenedSized => 'Overbevisning, ansvarligt doseret.';

  @override
  String get receiptEdgeOpenedJustMine => 'Ikke et råd. Bare min handel.';

  @override
  String get receiptEdgeOpenedUnderstanding => 'Grafen og jeg har en aftale.';

  @override
  String get receiptEdgeOpenedMyProblem => 'Min entry. Mit problem.';

  @override
  String get receiptEdgeOpenedEither => 'Klar til begge retninger.';

  @override
  String shareMessageChallengeNamed(
      String name, String outcome, String title, String amount, String url) {
    return '$name, mit valg: $outcome på $title. Tag den anden side eller hop med. $amount giver jeg: $url';
  }

  @override
  String shareMessageChallengeUnnamed(
      String outcome, String title, String amount, String url) {
    return 'Mit valg: $outcome på $title. Tag den anden side eller hop med. $amount giver jeg: $url';
  }

  @override
  String get claimChallengeOtherSide => 'Tag den anden side';

  @override
  String get claimChallengeSameSide => 'Samme side som din ven';

  @override
  String claimChallengeFriendOn(String outcome) {
    return 'Din ven er på $outcome';
  }

  @override
  String get activityLatest => 'Seneste';

  @override
  String get activityEarlier => 'Tidligere';

  @override
  String polyRowLeads(String leader, String chance) {
    return '$leader fører · $chance';
  }

  @override
  String get predictAboveTarget => 'over målet';

  @override
  String get predictBelowTarget => 'under målet';

  @override
  String get sendAPrediction => 'Send en forudsigelse';

  @override
  String get sendAnInvestment => 'Send en investering';

  @override
  String get sendAPredictionSub => 'De får den forudsigelse, du vælger';

  @override
  String get sendAnInvestmentSub => 'De får den investering, du vælger';

  @override
  String get sendPickOutcomeSub => 'Vælg det udfald, de får';

  @override
  String get sendPickAmountSub => 'Hvor meget får de?';

  @override
  String get sendToAFriendLabel => 'Til en ven';

  @override
  String get sendPickRowSub => 'Eller en investering. Søg et marked, vælg side';

  @override
  String get chartSheetChartType => 'Diagramtype';

  @override
  String get chartGroupTrend => 'Trend';

  @override
  String get chartGroupMomentum => 'Momentum';

  @override
  String get chartGroupVolatility => 'Volatilitet';

  @override
  String get chartGroupDisplay => 'Visning';

  @override
  String get chartLogScaleNote => 'Samme % bevægelse, samme højde';

  @override
  String get chartYourTrades => 'Dine handler';

  @override
  String get chartYourTradesNote => 'Dine køb og salg på dette marked';

  @override
  String get chartIndSmaNote => 'Langsigtet trend, vender langsomt';

  @override
  String get chartIndStNote => 'Et trailing stop, der vender med trenden';

  @override
  String get chartIndSrsiNote => 'Hurtige udsving mellem overkøbt og oversolgt';

  @override
  String get chartIndAtrNote => 'Hvor langt en periode typisk bevæger sig';

  @override
  String get chartIndIchimokuNote => 'Trend og niveauer i én sky';

  @override
  String get chartIndPivotNote => 'Dagens niveauer ud fra i går';

  @override
  String get chartIndAdxNote => 'Hvor stærk trenden er';

  @override
  String get chartIndObvNote => 'Om volumen understøtter bevægelsen';

  @override
  String get chartIndVp => 'Volumenprofil';

  @override
  String get chartIndVpNote => 'Priser, hvor der blev handlet mest';

  @override
  String chartPriceLimit(String name) {
    return '$name er slået fra: der er plads til fire på prisen';
  }

  @override
  String chartIndSettingsTitle(String name) {
    return 'Indstillinger for $name';
  }

  @override
  String get chartParamLength => 'Længde';

  @override
  String get chartParamFast => 'Hurtig';

  @override
  String get chartParamSlow => 'Langsom';

  @override
  String get chartParamSignal => 'Signal';

  @override
  String get chartParamMultiplier => 'Multiplikator';

  @override
  String get chartParamRsiLength => 'RSI-længde';

  @override
  String get chartParamStochLength => 'Stokastisk længde';

  @override
  String get chartParamSmoothK => '%K-udjævning';

  @override
  String get chartParamSmoothD => '%D-udjævning';

  @override
  String get chartParamRows => 'Rækker';

  @override
  String get chartParamSmoothing => 'Udjævning';

  @override
  String get chartParamConversion => 'Konverteringslinje';

  @override
  String get chartParamBase => 'Basislinje';

  @override
  String get chartParamSpanB => 'Spænd B';

  @override
  String get chartParamDisplacement => 'Forskydning';

  @override
  String get polyPeriodMatch => 'Kamp';

  @override
  String get polyPeriodFullGame => 'Hele kampen';

  @override
  String polyPeriodGame(int number) {
    return 'Spil $number';
  }

  @override
  String polyPeriodMap(int number) {
    return 'Map $number';
  }

  @override
  String polyPeriodSet(int number) {
    return 'Sæt $number';
  }

  @override
  String get polyPeriodFirstHalf => '1. halvleg';

  @override
  String get polyPeriodSecondHalf => '2. halvleg';

  @override
  String polyPeriodQuarter(int number) {
    return 'Q$number';
  }

  @override
  String polyPeriodPeriod(int number) {
    return '$number. periode';
  }

  @override
  String get polyPeriodFirstFive => 'Første 5 innings';

  @override
  String get polyPeriodFirstInning => '1. inning';

  @override
  String get polyLineSetHandicap => 'Sæthandicap';

  @override
  String get polyLineTotalGames => 'Samlede spil';

  @override
  String get polyLineTotalSets => 'Samlede sæt';

  @override
  String get polyLineTotalKills => 'Samlede kills';

  @override
  String get polyLineTotalRounds => 'Samlede runder';

  @override
  String get polyLineDuration => 'Varighed';

  @override
  String get polyLineTeamTotals => 'Holdtotaler';

  @override
  String get polyLinePlayers => 'Spillere';

  @override
  String polyLinesNotTrading(int count) {
    return 'Handles ikke endnu · $count';
  }

  @override
  String polyLinesSettled(int count) {
    return 'Afgjort · $count';
  }

  @override
  String get polySideOver => 'Over';

  @override
  String get polySideUnder => 'Under';

  @override
  String get sendPickCardSub => 'Vælg et marked, en side og et beløb';

  @override
  String get sendPredictionCta => 'Send forudsigelse';

  @override
  String get sendInvestmentCta => 'Send investering';

  @override
  String get sendPickYourFriend => 'Din ven';

  @override
  String sendPickGets(String who, String amount, String market, String side) {
    return '$who får $amount på $market — $side';
  }

  @override
  String sendPickSideAtChance(String side, String chance) {
    return '$side til $chance';
  }

  @override
  String get sendPickHowItWorks =>
      'De indløser den og placerer den med ét tryk';

  @override
  String get shareCardPredictionForYou => 'En forudsigelse til dig';

  @override
  String shareCardPredictionForNamed(String name) {
    return '$name, en forudsigelse til dig';
  }

  @override
  String get slipShareEnterAmount => 'Indtast et beløb at sende';

  @override
  String slipShareMinimum(String amount) {
    return 'Indtast mindst $amount for at sende';
  }

  @override
  String slipShareYesOnly(String outcome) {
    return 'Kun Ja på $outcome kan sendes. Skift til Ja for at sende den.';
  }

  @override
  String get sendPickMarketHow =>
      'Find et marked, vælg side og beløb, og tryk så på Sal for at sende';

  @override
  String slipSendCta(String amount, String side) {
    return 'Send $amount · $side';
  }

  @override
  String slipSendYesOnly(String outcome) {
    return 'Kun Ja på $outcome kan sendes';
  }

  @override
  String get sendPickChipFriend => 'Sendes til en ven';

  @override
  String get sendPickSearchHint => 'Søg forudsigelser og investeringer';

  @override
  String get sendPickSheetTitle => 'Vælg en gave';

  @override
  String sendPickSheetTitleNamed(String name) {
    return 'Vælg en gave til $name';
  }

  @override
  String sendPickChipForNamed(String name) {
    return 'Til $name';
  }

  @override
  String sendPickTradeSide(String side) {
    return 'Send $side';
  }

  @override
  String get sendPickBarPickOutcome => 'Vælg et udfald';

  @override
  String sendPickBarBuyingFor(String name) {
    return 'Du køber den til $name';
  }

  @override
  String get sendPickBarBuyingForFriend => 'Du køber den til en ven';

  @override
  String get inviteCardCaps => 'Du er inviteret';

  @override
  String inviteCardDiscount(String discount) {
    return '$discount rabat';
  }

  @override
  String get inviteCardFees => 'på Kute-gebyrer';

  @override
  String get inviteCardJoin => 'Kom med på Kute';

  @override
  String get inviteCardUseCode => 'Brug min kode, når du tilmelder dig';

  @override
  String get shareEdgeInviteWelcome => 'Jeg fik dig herhen. Selv tak.';

  @override
  String get shareEdgeInviteGroupChat =>
      'Din gruppechat havde brug for det her.';

  @override
  String get shareEdgeInviteSurprised =>
      'Du er blevet henvist. Spil overrasket.';

  @override
  String get shareEdgeInviteTwice => 'Få mig ikke til at spørge to gange.';

  @override
  String get shareEdgeInviteChainLetter => 'Ikke et kædebrev. Lidt bedre.';

  @override
  String get shareEdgeInviteCut =>
      'Jeg får en bid. Du får rabat. Alle er okay.';

  @override
  String get shareEdgeInviteFees => 'Lavere gebyrer. Samme antal meninger.';

  @override
  String get shareEdgeInviteDog => 'Rabatten er ægte. Hunden er upåvirket.';

  @override
  String get balanceGoalShareMyLevel => 'Del mit niveau';

  @override
  String get goalCardCaps => 'Mit niveau';

  @override
  String get shareEdgeGoalNotFlex => 'Ikke for at prale. Bare et niveau.';

  @override
  String get shareEdgeGoalUnimpressed =>
      'Sal har tjekket. Stadig ikke imponeret.';

  @override
  String get shareEdgeGoalNoRush => 'Ét niveau ad gangen. Ingen hast.';

  @override
  String get shareEdgeGoalNobodyAsked => 'Ingen spurgte. Jeg deler alligevel.';

  @override
  String get shareEdgeGoalSaysNothing =>
      'Sal siger, det ingenting er. Det siger Sal tit.';

  @override
  String get shareEdgeGoalOnPurpose => 'Langsom stigning. Med vilje.';

  @override
  String get shareEdgeGoalNoTrophy => 'Intet trofæ. Bare en hund og et niveau.';

  @override
  String get shareEdgeGoalYourTurn => 'Din tur. Sal venter.';

  @override
  String get receiveArrivesAsBitcoin => 'Ankommer som bitcoin';

  @override
  String get sendEmailNoLightning => 'E-mail, ingen Lightning-adresse';

  @override
  String get barNeedLightningAddress => 'Ingen Lightning-adresse';

  @override
  String get orderNoticePlacingPrediction => 'Din forudsigelse afgives';

  @override
  String get orderNoticePlacingOrder => 'Din ordre afgives';

  @override
  String get orderNoticeWaitingMoney => 'Venter på, at dine penge ankommer';

  @override
  String get orderNoticeConverting => 'Veksler dine dollars';

  @override
  String get orderNoticeSettingUp => 'Opsætter din konto';

  @override
  String get orderNoticeSending => 'Sender din ordre';

  @override
  String get orderNoticeConfirming => 'Bekræfter med platformen';

  @override
  String get orderNoticePredictionPlaced => 'Forudsigelse afgivet';

  @override
  String get orderNoticeOrderPlaced => 'Ordre afgivet';

  @override
  String get orderNoticePredictionNotPlaced => 'Forudsigelse ikke afgivet';

  @override
  String get orderNoticeOrderNotPlaced => 'Ordre ikke afgivet';

  @override
  String get orderNoticeNotConfirmed => 'Ikke bekræftet endnu';

  @override
  String get orderNoticeOpenToSee => 'Åbn Kute for at se, hvad der skete.';

  @override
  String get orderNoticeProgressChannel => 'Ordrer, der afgives';

  @override
  String get orderNoticeProgressChannelDescription =>
      'Fremgangen for en forudsigelse eller ordre, mens Kute er i baggrunden.';

  @override
  String get orderNoticeResultChannel => 'Ordreresultater';

  @override
  String get orderNoticeResultChannelDescription =>
      'Om en forudsigelse eller ordre afgivet, mens Kute var i baggrunden, gik igennem.';

  @override
  String get predictionsInstant => 'Lynhurtige';

  @override
  String get categoryInstantLengths => '5 min · 15 min · 1 time · 4 timer';

  @override
  String get categoryFiveMinuteMarkets => '5-minutters markeder';

  @override
  String predictRoundNow(String time) {
    return 'Nu · $time';
  }

  @override
  String get predictRoundNoPricesYet => 'Ingen priser endnu';

  @override
  String predictQuickWin(String amount, String payout) {
    return '$amount · gevinst $payout';
  }

  @override
  String predictUpOrDownLength(String asset, String length) {
    return '$asset op eller ned · $length';
  }

  @override
  String get standingPlacingPrediction => 'Placerer din forudsigelse';

  @override
  String get standingPlacingOrder => 'Placerer din ordre';

  @override
  String get standingPlacingInvestment => 'Placerer din investering';

  @override
  String get standingPredictionPlaced => 'Forudsigelse placeret';

  @override
  String get standingOrderPlaced => 'Ordre placeret';

  @override
  String get standingPredictionFailed =>
      'Din forudsigelse blev ikke placeret. Pengene er i Forudsigelser, tilgængelige.';

  @override
  String get standingOrderFailed =>
      'Din ordre blev ikke placeret. Pengene er i Investering, tilgængelige.';

  @override
  String get standingPredictionCancelled =>
      'Annulleret. Pengene bliver i Forudsigelser, tilgængelige.';

  @override
  String get standingOrderCancelled =>
      'Annulleret. Pengene bliver i Investering, tilgængelige.';

  @override
  String standingPriceMoved(String price) {
    return 'Prisen gik til $price. Tryk for at placere til den nye pris.';
  }

  @override
  String get standingStagePlacing => 'Placerer';

  @override
  String get standingStageApproval => 'Kræver din godkendelse';

  @override
  String get activityDollarsYield => 'Afkast på Dollars';

  @override
  String chartHintPointOf(int current, int total) {
    return 'Punkt $current af $total: tryk på grafen.';
  }

  @override
  String get chartHintFinishShape =>
      'Tryk på det sidste punkt igen for at afslutte.';

  @override
  String get chartToolGroupChannels => 'Kanaler';

  @override
  String get chartToolGroupFibonacci => 'Fibonacci';

  @override
  String get chartToolGroupPositionsMeasure => 'Positioner og mål';

  @override
  String chartToolGroupShowAll(String group) {
    return 'Alle værktøjer: $group';
  }

  @override
  String get chartLineWidth => 'Linjebredde';

  @override
  String get chartFillOpacity => 'Fyld';

  @override
  String get chartDrawingLabels => 'Etiketter';

  @override
  String get chartTextSize => 'Tekststørrelse';

  @override
  String get chartFibLevels => 'Niveauer';

  @override
  String chartPositionTarget(String price, String change) {
    return 'Mål $price  $change';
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
      other: '$count lys',
      one: '1 lys',
    );
    return '$_temp0 · $duration';
  }

  @override
  String get hlAdvTpNotPlaced => 'Take-profit blev ikke placeret.';

  @override
  String get hlAdvSlNotPlaced => 'Stop-loss blev ikke placeret.';

  @override
  String get hlAdvTpSlNotPlaced =>
      'Take-profit og stop-loss blev ikke placeret.';

  @override
  String hlAdvScaleLegsPlaced(int placed, int total) {
    return 'Kun $placed af $total ordrer blev placeret.';
  }

  @override
  String get hlAdvPartlyFilled => 'Ordren er delvist udført';

  @override
  String get hlAdvStillOpen => 'Stadig åben';

  @override
  String get hlAdvRestStillOpen => 'Resten af ordren er stadig åben.';

  @override
  String hlAdvTwapMinimum(String amount) {
    return 'En TWAP-ordre skal være på mindst $amount.';
  }

  @override
  String hlAdvTwapRunning(int minutes) {
    return 'Din TWAP-ordre kører i $minutes min.';
  }

  @override
  String hlAdvScaleCountRange(int min, int max) {
    return 'Skala tager $min til $max ordrer.';
  }

  @override
  String get hlAdvScaleSamePrice => 'Start- og slutpris skal være forskellige.';

  @override
  String get hlAdvScaleBelowPrice =>
      'Begge priser skal være under den aktuelle pris.';

  @override
  String get hlAdvScaleAbovePrice =>
      'Begge priser skal være over den aktuelle pris.';

  @override
  String get hlAdvSlPastLiquidation =>
      'Dette stop-loss ligger efter den anslåede likvidationspris, så positionen kan blive likvideret først.';

  @override
  String get hlAdvTrailingNotApproved =>
      'Ordren blev udført, men trailing stop blev ikke placeret, fordi det ikke blev godkendt.';

  @override
  String get getAppBannerTitle => 'Hent Kute-appen';

  @override
  String get getAppBannerSubtitle => 'Fås til iPhone og Android';

  @override
  String get chartPriceScale => 'Prisskala';

  @override
  String get shareOpenInBrowserSafari =>
      'Denne side er åbnet i en anden app. Åbn den i Safari for at bruge Face ID og beholde din wallet.';

  @override
  String get shareOpenInBrowserChrome =>
      'Denne side er åbnet i en anden app. Åbn den i Chrome for at bruge en adgangsnøgle og beholde din wallet.';

  @override
  String get shareOpenInAppBody => 'Har du Kute-appen? Åbn det der.';

  @override
  String get shareOpenInApp => 'Åbn i appen';

  @override
  String get hlLeftLedgerStopsOpen =>
      'Lukning med en Ledger annullerer ikke positionens stop- og take profit-ordrer: hver annullering kræver din Ledger. Annuller dem under Ordrer, så de ikke lukker en ny position.';

  @override
  String get maxChoiceDollars => 'Dollars';

  @override
  String get maxChoiceWallet => 'Dollars og Bitcoin';

  @override
  String get maxChoiceWalletNote =>
      'Din Bitcoin veksles til dollars til denne ordre.';

  @override
  String get passkeyFoundTitleOne => 'Vi fandt din tegnebog';

  @override
  String get passkeyFoundTitleMany => 'Vi fandt dine tegnebøger';

  @override
  String passkeyFoundBodyOne(String method) {
    return 'Den er gemt med $method. Gendan den, eller opret en ny tegnebog.';
  }

  @override
  String passkeyFoundBodyMany(String method) {
    return 'De er gemt med $method. Gendan en af dem, eller opret en ny tegnebog.';
  }

  @override
  String get passkeyFoundRestore => 'Gendan';

  @override
  String get passkeyFoundCreateNew => 'Opret en ny tegnebog';

  @override
  String get passkeyFoundFindOlder => 'Find ældre tegnebøger';

  @override
  String get passkeyFoundFindNewer => 'Find nyere tegnebøger';

  @override
  String get passkeyReadyTitle => 'Opret din tegnebog';

  @override
  String passkeyReadyBody(String method) {
    return '$method er klar. Vil du oprette din tegnebog med den?';
  }

  @override
  String get orderWaiting => 'Venter';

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
    return 'Køb $outcome · til $price eller mindre';
  }

  @override
  String waitingPolySellLine(String outcome, String price) {
    return 'Sælg $outcome · til $price eller mere';
  }

  @override
  String waitingNowFillsAt(String now, String price) {
    return 'Nu $now · udføres til $price';
  }

  @override
  String waitingFillsAt(String price) {
    return 'Udføres til $price';
  }

  @override
  String waitingBuyAt(String price) {
    return 'køb til $price';
  }

  @override
  String waitingSellAt(String price) {
    return 'sælg til $price';
  }

  @override
  String waitingNowAbove(String now, String percent) {
    return 'Nu $now · $percent over din pris';
  }

  @override
  String waitingNowBelow(String now, String percent) {
    return 'Nu $now · $percent under din pris';
  }

  @override
  String waitingNowAtPrice(String now) {
    return 'Nu $now · på din pris';
  }

  @override
  String waitingTwapElapsed(String percent) {
    return '$percent% forløbet';
  }

  @override
  String get orderScreenYourPrice => 'Din pris';

  @override
  String get orderScreenNow => 'Nu';

  @override
  String orderScreenAbove(String percent) {
    return '$percent over';
  }

  @override
  String orderScreenBelow(String percent) {
    return '$percent under';
  }

  @override
  String get orderScreenFilledSoFar => 'Udført indtil nu';

  @override
  String get orderScreenChangePrice => 'Ændr pris';

  @override
  String get orderScreenChangePriceSub => 'Træk din prislinje på grafen';

  @override
  String get orderScreenCancel => 'Annuller ordre';

  @override
  String get orderScreenEnded => 'Venter ikke længere';

  @override
  String get webMovedTitle => 'Kute Money er flyttet';

  @override
  String webMovedBodyPasskey(String address, String method) {
    return 'Kute Money ligger nu på $address. Log ind der med $method.';
  }

  @override
  String webMovedBodyPhrase(String address) {
    return 'Kute Money ligger nu på $address. Skriv dine 12 ord ned, og log så ind der med dem.';
  }

  @override
  String webMovedOpen(String address) {
    return 'Åbn $address';
  }

  @override
  String get passkeyChoiceFooterWeb =>
      'Dit login gemmes som en adgangsnøgle af din browser eller adgangskodeadministrator. Behold den adgangsnøgle, så kan du altid komme ind igen.';

  @override
  String get restoreUsePasskeyWeb => 'Brug din adgangsnøgle';

  @override
  String get restorePasskeyFailedWeb =>
      'Kute kunne ikke gendanne denne tegnebog med din adgangsnøgle. Prøv igen.';
}
